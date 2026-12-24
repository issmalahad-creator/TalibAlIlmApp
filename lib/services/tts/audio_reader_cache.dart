/// طبقة التخزين المؤقت للفقرات المُولَّدة صوتيًا — المرحلة 3 من
/// docs/audio-reader/TODO.md. مفتاح التخزين المؤقت
/// `"${voiceId}:${sourceId}:${unitIndex}:${paragraphIndex}"` كما حدَّدته
/// `TEXT_SOURCE_ADAPTERS.md` §2/§5 — مُطبَّق هنا كمسار مجلَّدات بدل سلسلة
/// نصية واحدة (Windows/بعض أنظمة الملفات لا تقبل ':' في اسم ملف).
library;

import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class AudioReaderCache {
  /// v2 (2026-11-13): paragraphs are diacritized before the voice reads them
  /// (`arabic_diacritizer.dart`), so audio made before that is dropped once.
  /// v3 (2026-12-17): chunks are cut and joined differently (printed lines
  /// rejoined, pauses by punctuation) — the cache key is the paragraph's
  /// position, not its text, so v2 audio would no longer match its paragraph.
  /// v4 (2026-12-24): Quran verses are no longer read aloud. Audio made
  /// before that still holds them, and its paragraphs stand elsewhere.
  static bool _legacyCleared = false;

  static const _legacyDirs = ['audio_reader_cache', 'audio_reader_cache_v2', 'audio_reader_cache_v3'];

  Future<Directory> _rootDir() async {
    final supportDir = await getApplicationSupportDirectory();
    if (!_legacyCleared) {
      _legacyCleared = true;
      for (final name in _legacyDirs) {
        final legacy = Directory(p.join(supportDir.path, name));
        try {
          if (await legacy.exists()) await legacy.delete(recursive: true);
        } catch (_) {}
      }
    }
    return Directory(p.join(supportDir.path, 'audio_reader_cache_v4'));
  }

  Future<File> _fileFor({
    required String voiceId,
    required String sourceId,
    required int unitIndex,
    required int paragraphIndex,
  }) async {
    final root = await _rootDir();
    return File(
      p.join(root.path, _sanitize(voiceId), _sanitize(sourceId), '${unitIndex}_$paragraphIndex.wav'),
    );
  }

  /// آخر استخدام يُحدَّث ضمنيًا عبر `read`/`write` (وقت تعديل الملف نفسه —
  /// لا حاجة لعمود/سجل منفصل لهذا الغرض البسيط).
  Future<File?> read({
    required String voiceId,
    required String sourceId,
    required int unitIndex,
    required int paragraphIndex,
  }) async {
    final file = await _fileFor(voiceId: voiceId, sourceId: sourceId, unitIndex: unitIndex, paragraphIndex: paragraphIndex);
    if (!await file.exists() || await file.length() == 0) return null;
    // إعادة كتابة وقت التعديل الحالي تُبقي هذا الملف "حديثًا" لسياسة الإخلاء
    // أدناه دون إعادة توليد الصوت أو نسخ محتواه.
    // Windows refuses this while a player has the file open, and the reader's
    // second player holds the next paragraph open: the sound is still good.
    try {
      await file.setLastModified(DateTime.now());
    } on FileSystemException {
      // The date only matters for eviction.
    }
    return file;
  }

  Future<File> write({
    required String voiceId,
    required String sourceId,
    required int unitIndex,
    required int paragraphIndex,
    required Uint8List wavBytes,
  }) async {
    final file = await _fileFor(voiceId: voiceId, sourceId: sourceId, unitIndex: unitIndex, paragraphIndex: paragraphIndex);
    await file.parent.create(recursive: true);
    await file.writeAsBytes(wavBytes, flush: true);
    return file;
  }

  /// سياسة إخلاء بسيطة (§3.3): الاحتفاظ بآخر [keepBooks] كتب نشطة فقط لكل
  /// صوت — "نشط" يُقاس بأحدث وقت تعديل ملف داخل مجلد الكتاب (`sourceId`).
  /// حذف مجلد كتاب كامل، لا حذف انتقائي لفقرات مفردة داخله.
  Future<void> evictExceptRecentBooks({required String voiceId, int keepBooks = 2}) async {
    final root = await _rootDir();
    final voiceDir = Directory(p.join(root.path, _sanitize(voiceId)));
    if (!await voiceDir.exists()) return;

    final bookDirs = await voiceDir.list().where((e) => e is Directory).cast<Directory>().toList();
    if (bookDirs.length <= keepBooks) return;

    final withLatestMtime = <Directory, DateTime>{};
    for (final dir in bookDirs) {
      var latest = DateTime.fromMillisecondsSinceEpoch(0);
      await for (final entity in dir.list()) {
        if (entity is! File) continue;
        final stat = await entity.stat();
        if (stat.modified.isAfter(latest)) latest = stat.modified;
      }
      withLatestMtime[dir] = latest;
    }

    final sorted = withLatestMtime.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    for (final entry in sorted.skip(keepBooks)) {
      await _deleteWhatIsFree(entry.key);
    }
  }

  /// حجم كامل مجلد الكاش الصوتي بالبايت — لعرضه للمستخدم قبل مسحه (طلب
  /// إسماعيل 2026-09-18: "زر حذف التراكم"). يعبر كل الأصوات/الكتب، لا صوت
  /// واحد فقط.
  Future<int> totalSizeBytes() async {
    final root = await _rootDir();
    if (!await root.exists()) return 0;
    var total = 0;
    await for (final entity in root.list(recursive: true)) {
      if (entity is File) total += await entity.length();
    }
    return total;
  }

  /// يمسح كامل الكاش الصوتي (كل الأصوات/الكتب) — إجراء المستخدم اليدوي
  /// الصريح، لا سياسة إخلاء تلقائية. الصوت المُستخرَج نفسه (tts_voices) لا
  /// يُمسّ، فقط ملفات WAV المولَّدة القابلة لإعادة التوليد.
  Future<void> clearAll() async {
    final root = await _rootDir();
    if (await root.exists()) await _deleteWhatIsFree(root);
  }

  /// Deletes [dir], leaving only files a player has open (Windows refuses to
  /// delete those); they go with the next clearing or eviction.
  Future<void> _deleteWhatIsFree(Directory dir) async {
    try {
      await dir.delete(recursive: true);
      return;
    } on FileSystemException {
      if (!await dir.exists()) return;
    }
    for (final entity in await dir.list().toList()) {
      if (entity is Directory) {
        await _deleteWhatIsFree(entity);
      } else {
        try {
          await entity.delete();
        } on FileSystemException {
          // Playing right now.
        }
      }
    }
  }

  static String _sanitize(String key) => key.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
}
