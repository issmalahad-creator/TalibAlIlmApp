import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../data/quran_surahs.dart';
import 'quran_audio/quran_audio_provider_registry.dart';

/// Selective per-ayah download/cache for Quran recitation audio — Ismail's
/// explicit "لا تحمل آلاف الملفات، تنزيل انتقائي فقط" instruction. Mirrors
/// `DownloadedFileService`'s exact established pattern (same
/// `getApplicationDocumentsDirectory()` + lazily-created subfolder
/// convention, same cache-first `File.exists()` check before fetching) —
/// deliberately no separate DB table tracking what's downloaded: checking
/// the filesystem directly can never drift out of sync with itself, same
/// philosophy as `CurriculumRepository`'s "no separate progress table."
class QuranAudioDownloadService {
  /// Where downloads live — overridable in tests (no path_provider there).
  static Future<Directory> Function()? rootOverride;

  Future<Directory> _dir(String reciterId) async {
    final root = rootOverride;
    if (root != null) {
      final d = Directory('${(await root()).path}/quran_audio/$reciterId');
      if (!await d.exists()) await d.create(recursive: true);
      return d;
    }
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory('${docs.path}/quran_audio/$reciterId');
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  Future<File> _fileFor(String reciterId, int surah, int ayah) async {
    final dir = await _dir(reciterId);
    final s = surah.toString().padLeft(3, '0');
    final a = ayah.toString().padLeft(3, '0');
    return File('${dir.path}/$s$a.mp3');
  }

  Future<bool> isAyahDownloaded(String reciterId, int surah, int ayah) async => (await _fileFor(reciterId, surah, ayah)).exists();

  /// The local file if this ayah is already cached, without downloading it —
  /// used by `QuranAudioEngine` to prefer a local file over streaming.
  Future<File?> localFileIfExists(String reciterId, int surah, int ayah) async {
    final file = await _fileFor(reciterId, surah, ayah);
    return await file.exists() ? file : null;
  }

  /// Downloads one ayah if not already cached; returns null (not throws) on
  /// any failure — network errors, a provider with no URL for this
  /// reciter/ayah, a bad HTTP status — since a single missed ayah in a
  /// range download shouldn't abort the whole batch.
  Future<File?> ensureAyahDownloaded(String reciterId, int surah, int ayah) async {
    final file = await _fileFor(reciterId, surah, ayah);
    if (await file.exists()) return file;
    final url = QuranAudioProviderRegistry.ayahAudioUrl(reciterId: reciterId, surah: surah, ayah: ayah);
    if (url == null) return null;
    try {
      final resp = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 30));
      if (resp.statusCode != 200) return null;
      await file.writeAsBytes(resp.bodyBytes, flush: true);
      return file;
    } catch (_) {
      return null;
    }
  }

  /// Downloads a whole (surah, ayah) → (surah, ayah) range, one ayah at a
  /// time — crosses surah boundaries when `surahTo != surahFrom` (Mushaf
  /// pages don't always align to surah boundaries, same reason
  /// `MemorizationUnit` tracks `surahStart`/`surahEnd` separately).
  /// Returns how many ayat could not be downloaded (0 = all there).
  Future<int> downloadRange({
    required String reciterId,
    required int surahFrom,
    required int ayahFrom,
    required int surahTo,
    required int ayahTo,
    void Function(int done, int total)? onProgress,
    bool Function()? cancelled,
    int workers = 4,
  }) async {
    final pairs = _ayahsInRange(surahFrom, ayahFrom, surahTo, ayahTo);
    var next = 0, done = 0, failed = 0;
    // A few downloads at once — one at a time makes a long surah crawl.
    Future<void> worker() async {
      while (next < pairs.length && !(cancelled?.call() ?? false)) {
        final pair = pairs[next++];
        if (await ensureAyahDownloaded(reciterId, pair.$1, pair.$2) == null) failed++;
        done++;
        onProgress?.call(done, pairs.length);
      }
    }

    await Future.wait([for (var i = 0; i < workers; i++) worker()]);
    return failed;
  }

  /// What is on the device for this reciter, per surah: (ayat, bytes) —
  /// read from one directory listing, never a per-ayah probe.
  Future<Map<int, (int, int)>> downloadedBySurah(String reciterId) async {
    final dir = await _dir(reciterId);
    final out = <int, (int, int)>{};
    await for (final e in dir.list()) {
      if (e is! File) continue;
      final name = e.uri.pathSegments.last;
      final m = RegExp(r'^(\d{3})(\d{3})\.mp3$').firstMatch(name);
      if (m == null) continue;
      final surah = int.parse(m.group(1)!);
      final len = await e.length();
      final prev = out[surah] ?? (0, 0);
      out[surah] = (prev.$1 + 1, prev.$2 + len);
    }
    return out;
  }

  Future<void> deleteSurah(String reciterId, int surah) async {
    final n = quranSurahs.firstWhere((x) => x.number == surah).ayahCount;
    await deleteRange(reciterId: reciterId, surahFrom: surah, ayahFrom: 1, surahTo: surah, ayahTo: n);
  }

  Future<int> downloadedAyahCount({required String reciterId, required int surahFrom, required int ayahFrom, required int surahTo, required int ayahTo}) async {
    final pairs = _ayahsInRange(surahFrom, ayahFrom, surahTo, ayahTo);
    var count = 0;
    for (final pair in pairs) {
      if (await isAyahDownloaded(reciterId, pair.$1, pair.$2)) count++;
    }
    return count;
  }

  Future<int> totalSizeBytes({required String reciterId, required int surahFrom, required int ayahFrom, required int surahTo, required int ayahTo}) async {
    final pairs = _ayahsInRange(surahFrom, ayahFrom, surahTo, ayahTo);
    var total = 0;
    for (final pair in pairs) {
      final file = await _fileFor(reciterId, pair.$1, pair.$2);
      if (await file.exists()) total += await file.length();
    }
    return total;
  }

  Future<void> deleteRange({required String reciterId, required int surahFrom, required int ayahFrom, required int surahTo, required int ayahTo}) async {
    final pairs = _ayahsInRange(surahFrom, ayahFrom, surahTo, ayahTo);
    for (final pair in pairs) {
      final file = await _fileFor(reciterId, pair.$1, pair.$2);
      if (await file.exists()) await file.delete();
    }
  }

  List<(int, int)> _ayahsInRange(int surahFrom, int ayahFrom, int surahTo, int ayahTo) {
    final pairs = <(int, int)>[];
    for (var s = surahFrom; s <= surahTo; s++) {
      final surah = quranSurahs.firstWhere((x) => x.number == s);
      final startAyah = s == surahFrom ? ayahFrom : 1;
      final endAyah = s == surahTo ? ayahTo : surah.ayahCount;
      for (var a = startAyah; a <= endAyah; a++) {
        pairs.add((s, a));
      }
    }
    return pairs;
  }
}
