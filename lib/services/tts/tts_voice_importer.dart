/// Adds a Piper voice to the reader from two files on this device — the
/// voice's `.onnx` model and its `.onnx.json` config — with no app rebuild
/// (2026-12-17). This is how Ismail's own voice comes in once it is trained
/// (docs/audio-reader/MY_VOICE_PLAN_2026-11-13.md, stage V5 → V6), and how
/// any other Piper voice is tried before it is built into the app.
///
/// What it does, all on the device, nothing sent anywhere:
/// 1. reads the config and refuses a voice that is not Arabic espeak-based
///    (the reader's text rules and the bundled espeak data are Arabic);
/// 2. copies the model into the app's own voices folder;
/// 3. adds the ONNX metadata sherpa_onnx needs when the export lacks it
///    (without it the engine exits the whole app — the same fix as
///    tool/patch_tts_model_metadata.py, done here in Dart);
/// 4. writes `tokens.txt` from the config's `phoneme_id_map`.
/// The caller then reads one short sentence with it before saving it, and
/// removes the folder again if that fails.
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tts_voice_registry.dart';

class TtsVoiceImportException implements Exception {
  const TtsVoiceImportException(this.code);

  /// `not_arabic`, `not_piper`, `bad_model` — mapped to a message by the UI.
  final String code;
  @override
  String toString() => 'TtsVoiceImportException($code)';
}

/// The parts of a Piper `.onnx.json` the reader uses.
class PiperVoiceConfig {
  const PiperVoiceConfig({
    required this.espeakVoice,
    required this.sampleRate,
    required this.phonemeIdMap,
    required this.languageName,
    required this.numSpeakers,
    required this.lengthScale,
    required this.noiseScale,
    required this.noiseW,
    required this.name,
    required this.quality,
  });

  final String espeakVoice;
  final int sampleRate;
  final Map<String, int> phonemeIdMap;
  final String languageName;
  final int numSpeakers;
  final double lengthScale;
  final double noiseScale;
  final double noiseW;
  final String name;
  final String quality;

  static PiperVoiceConfig parse(
    String jsonText, {
    String fallbackName = 'voice',
  }) {
    final Object? decoded;
    try {
      decoded = jsonDecode(jsonText);
    } catch (_) {
      throw const TtsVoiceImportException('not_piper');
    }
    if (decoded is! Map<String, Object?>) {
      throw const TtsVoiceImportException('not_piper');
    }
    final espeak = decoded['espeak'];
    final audio = decoded['audio'];
    final map = decoded['phoneme_id_map'];
    if (espeak is! Map || audio is! Map || map is! Map || map.isEmpty) {
      throw const TtsVoiceImportException('not_piper');
    }
    final phonemeType = decoded['phoneme_type'];
    if (phonemeType != null && phonemeType != 'espeak') {
      throw const TtsVoiceImportException('not_piper');
    }
    final voice = '${espeak['voice'] ?? ''}';
    if (voice != 'ar' && !voice.startsWith('ar-') && !voice.startsWith('ar_')) {
      throw const TtsVoiceImportException('not_arabic');
    }
    final ids = <String, int>{};
    map.forEach((k, v) {
      if (v is List && v.isNotEmpty && v.first is num) {
        ids['$k'] = (v.first as num).toInt();
      }
    });
    if (ids.isEmpty) throw const TtsVoiceImportException('not_piper');
    final inference = decoded['inference'] is Map
        ? decoded['inference'] as Map
        : const {};
    final language = decoded['language'] is Map
        ? decoded['language'] as Map
        : const {};
    final dataset = '${decoded['dataset'] ?? ''}'.trim();
    double num0(Object? v, double d) => v is num ? v.toDouble() : d;
    return PiperVoiceConfig(
      espeakVoice: voice,
      sampleRate: (audio['sample_rate'] as num?)?.toInt() ?? 22050,
      phonemeIdMap: ids,
      languageName: '${language['name_english'] ?? 'Arabic'}',
      numSpeakers: (decoded['num_speakers'] as num?)?.toInt() ?? 1,
      lengthScale: num0(inference['length_scale'], 1.0),
      noiseScale: num0(inference['noise_scale'], 0.667),
      noiseW: num0(inference['noise_w'], 0.8),
      name: dataset.isEmpty ? fallbackName : dataset,
      quality: '${audio['quality'] ?? ''}',
    );
  }

  /// The metadata sherpa_onnx reads from a Piper model (same keys and
  /// values as tool/patch_tts_model_metadata.py).
  Map<String, String> get onnxMetadata => {
    'model_type': 'vits',
    'comment': 'piper',
    'version': '1',
    'model_author': 'piper',
    'language': languageName,
    'voice': espeakVoice,
    'has_espeak': '1',
    'n_speakers': '$numSpeakers',
    'sample_rate': '$sampleRate',
    'noise_scale': '$noiseScale',
    'noise_scale_w': '$noiseW',
    'length_scale': '$lengthScale',
  };
}

/// `tokens.txt` in the layout sherpa_onnx reads for Piper voices: one
/// `symbol id` per line, ordered by id. The space symbol gives the line
/// `"  id"`, which sherpa_onnx reads back as the space token.
String buildTokensTxt(Map<String, int> phonemeIdMap) {
  final entries = phonemeIdMap.entries.toList()
    ..sort((a, b) => a.value.compareTo(b.value));
  final b = StringBuffer();
  for (final e in entries) {
    if (e.key.contains('\n')) continue;
    b.write('${e.key} ${e.value}\n');
  }
  return b.toString();
}

void _writeVarint(BytesBuilder out, int value) {
  var v = value;
  while (v >= 0x80) {
    out.addByte((v & 0x7F) | 0x80);
    v >>= 7;
  }
  out.addByte(v);
}

/// ModelProto field 14 (`metadata_props`) entries, ready to append at the
/// end of an ONNX file — protobuf merges repeated fields wherever they
/// appear, so appending is the same as what `onnx.save` writes.
Uint8List encodeOnnxMetadataProps(Map<String, String> props) {
  final out = BytesBuilder();
  props.forEach((key, value) {
    final k = utf8.encode(key);
    final v = utf8.encode(value);
    final entry = BytesBuilder();
    entry.addByte(0x0A);
    _writeVarint(entry, k.length);
    entry.add(k);
    entry.addByte(0x12);
    _writeVarint(entry, v.length);
    entry.add(v);
    final bytes = entry.toBytes();
    out.addByte(0x72); // field 14, length-delimited
    _writeVarint(out, bytes.length);
    out.add(bytes);
  });
  return out.toBytes();
}

/// Keys already present in an ONNX model's `metadata_props`. Walks only the
/// top-level fields and jumps over the (large) graph without reading it.
Future<Set<String>> readOnnxMetadataKeys(File model) async {
  final raf = await model.open();
  try {
    final length = await raf.length();
    final keys = <String>{};

    Future<int> readVarint() async {
      var result = 0, shift = 0;
      while (true) {
        final b = await raf.readByte();
        if (b < 0) throw const TtsVoiceImportException('bad_model');
        result |= (b & 0x7F) << shift;
        if (b & 0x80 == 0) return result;
        shift += 7;
        if (shift > 63) throw const TtsVoiceImportException('bad_model');
      }
    }

    while (await raf.position() < length) {
      final tag = await readVarint();
      final field = tag >> 3;
      switch (tag & 7) {
        case 0:
          await readVarint();
        case 1:
          await raf.setPosition(await raf.position() + 8);
        case 5:
          await raf.setPosition(await raf.position() + 4);
        case 2:
          final len = await readVarint();
          final at = await raf.position();
          if (len < 0 || at + len > length) {
            throw const TtsVoiceImportException('bad_model');
          }
          if (field == 14 && len < 1 << 20) {
            final key = _entryKey(await raf.read(len));
            if (key != null) keys.add(key);
          }
          await raf.setPosition(at + len);
        default:
          throw const TtsVoiceImportException('bad_model');
      }
    }
    return keys;
  } finally {
    await raf.close();
  }
}

String? _entryKey(Uint8List entry) {
  var i = 0;
  int varint() {
    var r = 0, s = 0;
    while (i < entry.length) {
      final b = entry[i++];
      r |= (b & 0x7F) << s;
      if (b & 0x80 == 0) return r;
      s += 7;
    }
    return -1;
  }

  while (i < entry.length) {
    final tag = varint();
    if (tag < 0 || tag & 7 != 2) return null;
    final len = varint();
    if (len < 0 || i + len > entry.length) return null;
    if (tag >> 3 == 1) {
      return utf8.decode(entry.sublist(i, i + len), allowMalformed: true);
    }
    i += len;
  }
  return null;
}

class TtsVoiceImporter {
  const TtsVoiceImporter._();

  /// Prepares the voice in its own folder and returns it — NOT yet saved to
  /// the voice list (the caller tries it first, then calls
  /// `TtsVoiceRegistry.addImported`, or [discard] when it fails).
  static Future<TtsVoiceOption> prepare({
    required File model,
    required File config,
  }) async {
    final stem = p.basenameWithoutExtension(
      p.basenameWithoutExtension(model.path),
    );
    final parsed = PiperVoiceConfig.parse(
      await config.readAsString(),
      fallbackName: stem,
    );
    final existingKeys = await readOnnxMetadataKeys(model);

    final slug = stem.toLowerCase().replaceAll(RegExp(r'[^a-z0-9_-]+'), '_');
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final support = await getApplicationSupportDirectory();
    final dir = Directory(
      p.join(support.path, 'tts_voices', 'imported_${slug}_$stamp'),
    );
    await dir.create(recursive: true);
    try {
      final target = File(p.join(dir.path, 'model.onnx'));
      await model.copy(target.path);
      final missing = Map.of(parsed.onnxMetadata)
        ..removeWhere((k, _) => existingKeys.contains(k));
      if (missing.isNotEmpty) {
        final raf = await target.open(mode: FileMode.append);
        try {
          await raf.writeFrom(encodeOnnxMetadataProps(missing));
        } finally {
          await raf.close();
        }
      }
      await File(
        p.join(dir.path, 'tokens.txt'),
      ).writeAsString(buildTokensTxt(parsed.phonemeIdMap), flush: true);
      final quality = parsed.quality.isEmpty ? '' : ' (${parsed.quality})';
      return TtsVoiceOption(
        voiceId: 'imported:${slug}_$stamp',
        displayName: '${parsed.name}$quality',
        modelAssetPath: '',
        configAssetPath: '',
        tokensAssetPath: '',
        espeakDataAssetDir: TtsVoiceRegistry.defaultVoice.espeakDataAssetDir,
        espeakDataFiles: TtsVoiceRegistry.defaultVoice.espeakDataFiles,
        source: TtsVoiceSource.userRecorded,
        localDir: dir.path,
        lengthScale: parsed.lengthScale,
        noiseScale: parsed.noiseScale,
        noiseScaleW: parsed.noiseW,
      );
    } catch (_) {
      await discard(dir.path);
      rethrow;
    }
  }

  /// Removes a voice folder this importer created (only under tts_voices/).
  static Future<void> discard(String dirPath) async {
    final support = await getApplicationSupportDirectory();
    final root = p.join(support.path, 'tts_voices');
    if (!p.isWithin(root, dirPath)) return;
    final dir = Directory(dirPath);
    if (await dir.exists()) await dir.delete(recursive: true);
  }
}
