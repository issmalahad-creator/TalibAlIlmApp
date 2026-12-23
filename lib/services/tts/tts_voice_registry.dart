/// سجلّ أصوات القارئ الصوتي (`docs/audio-reader/TEXT_SOURCE_ADAPTERS.md` §5).
///
/// نفس نمط `reciterId` الموجود أصلًا في `QuranAudioProviderRegistry`
/// (lib/services/quran_audio_engine.dart) — مفتاح نصّي بسيط يُحلّ عبر سجلّ،
/// لا نمط جديد. اليوم صوت واحد فقط، لكن أي صوت مستقبلي (احترافي أو صوت
/// إسماعيل نفسه، طالما صُدِّر لصيغة Piper VITS ONNX متوافقة مع sherpa_onnx)
/// يدخل كصف جديد هنا فقط — بلا تعديل في محرك التوليد أو التخزين المؤقت.
library;

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

enum TtsVoiceSource { bundled, userRecorded, professional }

class TtsVoiceOption {
  const TtsVoiceOption({
    required this.voiceId,
    required this.displayName,
    required this.modelAssetPath,
    required this.configAssetPath,
    required this.tokensAssetPath,
    required this.espeakDataAssetDir,
    required this.espeakDataFiles,
    required this.source,
    this.assetVersion = '1',
    this.packId,
    this.localDir,
    this.licence = '',
    this.qualityNote = '',
    this.lengthScale = 1.0,
    this.noiseScale = 0.667,
    this.noiseScaleW = 0.8,
  });

  /// مفتاح فريد، مثال: 'piper:ar_JO-kareem-medium'.
  final String voiceId;

  /// يُعرَض لاحقًا في واجهة "اختيار القارئ" (لم تُبنَ بعد).
  final String displayName;

  final String modelAssetPath;
  final String configAssetPath;
  final String tokensAssetPath;

  /// مجلد بيانات espeak-ng (الحد الأدنى: العربية فقط + الملفات المشتركة،
  /// ~1.2 ميجابايت — لا كل اللغات، تحقّق مباشر: 19 ميجابايت لكل اللغات
  /// مقابل 1.2 للعربية وحدها).
  final String espeakDataAssetDir;
  final List<String> espeakDataFiles;

  final TtsVoiceSource source;

  /// يُرفَع يدويًا كلما تغيّر محتوى الأصول (نموذج مُصحَّح، ملف صوت مضاف،
  /// إلخ) — يُستخدَم في `TtsEngine._ensureVoiceExtracted` للتحقّق من حاجة
  /// إعادة الاستخراج بلا تحميل الأصل الكامل (63 م.ب) في الذاكرة فقط
  /// لمقارنة حجمه. **ارفعه عند أي تعديل على ملفات assets/tts/**.
  final String assetVersion;

  /// Content pack holding [modelAssetPath] when this build doesn't bundle it.
  final String? packId;

  /// A voice added from files on this device (2026-12-17): the folder that
  /// already holds its `model.onnx` + `tokens.txt` (`TtsVoiceImporter`).
  /// Null for voices that ship with the app. The espeak data is still taken
  /// from the app's own assets, so an added voice is only its model.
  final String? localDir;

  /// Shown in the voice picker: the licence the voice is published under, and
  /// an honest one-line note on how it sounds (2026-12-17).
  final String licence;
  final String qualityNote;

  /// Piper's own inference settings from the voice's `.onnx.json`
  /// (`inference.length_scale / noise_scale / noise_w`). They shape the
  /// speaking pace and how lively the voice sounds; each voice keeps the
  /// values it was trained with.
  final double lengthScale;
  final double noiseScale;
  final double noiseScaleW;

  bool get isImported => localDir != null;

  Map<String, Object?> toJson() => {
    'voiceId': voiceId,
    'displayName': displayName,
    'localDir': localDir,
    'licence': licence,
    'qualityNote': qualityNote,
    'lengthScale': lengthScale,
    'noiseScale': noiseScale,
    'noiseScaleW': noiseScaleW,
    'source': source.name,
    'assetVersion': assetVersion,
  };

  /// An added voice, read back from the saved list. Its espeak data comes
  /// from the bundled Kareem voice's asset folder (same Arabic rules).
  static TtsVoiceOption importedFromJson(Map<String, Object?> j) => TtsVoiceOption(
    voiceId: j['voiceId']! as String,
    displayName: j['displayName']! as String,
    modelAssetPath: '',
    configAssetPath: '',
    tokensAssetPath: '',
    espeakDataAssetDir: TtsVoiceRegistry.defaultVoice.espeakDataAssetDir,
    espeakDataFiles: TtsVoiceRegistry.defaultVoice.espeakDataFiles,
    source: TtsVoiceSource.values.firstWhere(
      (s) => s.name == j['source'],
      orElse: () => TtsVoiceSource.userRecorded,
    ),
    assetVersion: (j['assetVersion'] as String?) ?? '1',
    localDir: j['localDir']! as String,
    licence: (j['licence'] as String?) ?? '',
    qualityNote: (j['qualityNote'] as String?) ?? '',
    lengthScale: (j['lengthScale'] as num?)?.toDouble() ?? 1.0,
    noiseScale: (j['noiseScale'] as num?)?.toDouble() ?? 0.667,
    noiseScaleW: (j['noiseScaleW'] as num?)?.toDouble() ?? 0.8,
  );
}

class TtsVoiceRegistry {
  const TtsVoiceRegistry._();

  static const TtsVoiceOption _kareemMedium = TtsVoiceOption(
    voiceId: 'piper:ar_JO-kareem-medium',
    displayName: 'كريم (عربي أردني)',
    // Content pack `voice.kareem` (S7, Ismail 2026-09-29): bundled in the full
    // build, a one-time 63 MB download in lite — the rest (tokens, espeak
    // data, 1.2 MB) stays bundled in both.
    modelAssetPath: 'assets/tts/packs/ar_JO-kareem-medium.onnx',
    packId: 'voice.kareem',
    configAssetPath: 'assets/tts/ar_JO-kareem-medium.onnx.json',
    tokensAssetPath: 'assets/tts/tokens.txt',
    espeakDataAssetDir: 'assets/tts/espeak-ng-data',
    // القائمة صريحة (لا مسح مجلد وقت التشغيل) — نفس أسلوب bundled assets
    // الثابت أصلًا في هذا المشروع (pubspec.yaml يُدرِج كل ملف بيانات صراحة).
    espeakDataFiles: [
      'ar_dict',
      'intonations',
      'phondata',
      'phondata-manifest',
      'phonindex',
      'phontab',
      // تعريف صوت "ar" الفعلي (اسم + رمز اللغة + قواعد النبر) — بلا هذا
      // الملف يفشل espeak-ng بصمت في "تعيين" الصوت رغم وجود القاموس
      // الصوتي، اكتُشِف فقط بالتحقّق الفعلي على جهاز حقيقي (2026-09-18).
      'lang/sem/ar',
    ],
    source: TtsVoiceSource.bundled,
    licence: 'MIT (rhasspy/piper-voices)',
    qualityNote: 'صوت رجل واضح، يعمل بلا إنترنت على Windows وAndroid',
    // From ar_JO-kareem-medium.onnx.json `inference` — the values the voice
    // was trained with (the same ones the engine used by default before).
    lengthScale: 1.0,
    noiseScale: 0.667,
    noiseScaleW: 0.8,
    // '2': بعد رقعة البيانات الوصفية (sample_rate إلخ) + إضافة lang/sem/ar
    // (2026-09-18) — كلاهما غيّر محتوى الأصول الفعلي دون تغيير voiceId.
    assetVersion: '2',
  );

  /// Voices built into the app. Kareem is the only free Arabic voice today
  /// that has a clear licence for use inside an app AND runs offline on both
  /// Windows and Android (survey 2026-12-17 in docs/audio-reader/VOICES.md).
  static const List<TtsVoiceOption> builtInVoices = [_kareemMedium];

  static List<TtsVoiceOption> _imported = const [];

  /// Built-in voices, then voices added from files on this device. Call
  /// [loadImported] once before relying on the added ones.
  static List<TtsVoiceOption> get availableVoices => [...builtInVoices, ..._imported];

  static TtsVoiceOption get defaultVoice => _kareemMedium;

  static TtsVoiceOption byId(String voiceId) => availableVoices.firstWhere(
    (v) => v.voiceId == voiceId,
    orElse: () => defaultVoice,
  );

  static const _importedKey = 'audio_reader_imported_voices';
  static const _preferredKey = 'audio_reader_voice';

  /// Reads the list of added voices (cheap: a short JSON string).
  static Future<void> loadImported() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_importedKey);
    if (raw == null || raw.isEmpty) {
      _imported = const [];
      return;
    }
    try {
      final list = (jsonDecode(raw) as List).cast<Map<String, Object?>>();
      _imported = [for (final j in list) TtsVoiceOption.importedFromJson(j)];
    } catch (_) {
      _imported = const [];
    }
  }

  static Future<void> _saveImported() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_importedKey, jsonEncode([for (final v in _imported) v.toJson()]));
  }

  /// Adds (or replaces, same id) a voice that `TtsVoiceImporter` prepared.
  static Future<void> addImported(TtsVoiceOption voice) async {
    _imported = [..._imported.where((v) => v.voiceId != voice.voiceId), voice];
    await _saveImported();
  }

  /// Takes an added voice off the list. Its folder is removed by the caller.
  static Future<void> removeImported(String voiceId) async {
    _imported = _imported.where((v) => v.voiceId != voiceId).toList();
    await _saveImported();
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString(_preferredKey) == voiceId) await prefs.remove(_preferredKey);
  }

  /// The voice the reader last used (picked in the reader's voice menu), or
  /// the default when none was picked or it was removed.
  static Future<TtsVoiceOption> preferredVoice() async {
    await loadImported();
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getString(_preferredKey);
    return id == null ? defaultVoice : byId(id);
  }

  static Future<void> setPreferredVoice(String voiceId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_preferredKey, voiceId);
  }
}
