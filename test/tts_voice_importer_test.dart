import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/services/tts/tts_voice_importer.dart';

String _config({String voice = 'ar', String? phonemeType = 'espeak'}) =>
    jsonEncode({
      'audio': {'sample_rate': 22050, 'quality': 'medium'},
      'espeak': {'voice': voice},
      'inference': {'noise_scale': 0.6, 'length_scale': 1.1, 'noise_w': 0.7},
      'phoneme_type': ?phonemeType,
      'num_speakers': 1,
      'language': {'name_english': 'Arabic'},
      'dataset': 'ismail',
      'phoneme_id_map': {
        '_': [0],
        '^': [1],
        r'$': [2],
        ' ': [3],
        'a': [14],
      },
    });

void main() {
  group('PiperVoiceConfig.parse', () {
    test('reads an Arabic Piper voice', () {
      final c = PiperVoiceConfig.parse(_config());
      expect(c.espeakVoice, 'ar');
      expect(c.sampleRate, 22050);
      expect(c.name, 'ismail');
      expect(c.lengthScale, 1.1);
      expect(c.noiseW, 0.7);
      expect(c.phonemeIdMap['a'], 14);
      expect(c.onnxMetadata['has_espeak'], '1');
      expect(c.onnxMetadata['voice'], 'ar');
    });

    test('refuses a voice in another language', () {
      expect(
        () => PiperVoiceConfig.parse(_config(voice: 'en-us')),
        throwsA(
          isA<TtsVoiceImportException>().having(
            (e) => e.code,
            'code',
            'not_arabic',
          ),
        ),
      );
    });

    test('refuses files that are not a Piper config', () {
      expect(
        () => PiperVoiceConfig.parse('not json'),
        throwsA(isA<TtsVoiceImportException>()),
      );
      expect(
        () => PiperVoiceConfig.parse('{"a":1}'),
        throwsA(isA<TtsVoiceImportException>()),
      );
      expect(
        () => PiperVoiceConfig.parse(_config(phonemeType: 'text')),
        throwsA(isA<TtsVoiceImportException>()),
      );
    });
  });

  test('buildTokensTxt writes symbol id lines ordered by id', () {
    final c = PiperVoiceConfig.parse(_config());
    expect(buildTokensTxt(c.phonemeIdMap), '_ 0\n^ 1\n\$ 2\n  3\na 14\n');
  });

  test('metadata appended to an ONNX file is read back', () async {
    final dir = await Directory.systemTemp.createTemp('onnx_meta');
    try {
      final file = File('${dir.path}/model.onnx');
      // ir_version = 7 (field 1 varint), then a fake graph (field 7, bytes).
      await file.writeAsBytes([0x08, 0x07, 0x3A, 0x03, 0x01, 0x02, 0x03]);
      expect(await readOnnxMetadataKeys(file), isEmpty);
      await file.writeAsBytes(
        encodeOnnxMetadataProps({'sample_rate': '22050', 'comment': 'piper'}),
        mode: FileMode.append,
      );
      expect(await readOnnxMetadataKeys(file), {'sample_rate', 'comment'});
    } finally {
      await dir.delete(recursive: true);
    }
  });

  test('a file that is not protobuf is refused', () async {
    final dir = await Directory.systemTemp.createTemp('onnx_bad');
    try {
      final file = File('${dir.path}/model.onnx');
      await file.writeAsBytes([0x0F, 0xFF, 0xFF]);
      await expectLater(
        () => readOnnxMetadataKeys(file),
        throwsA(isA<TtsVoiceImportException>()),
      );
    } finally {
      await dir.delete(recursive: true);
    }
  });
}
