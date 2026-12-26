import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../config/app_version.dart';

/// A newer version of the app than the one running.
class AppUpdate {
  final String version;

  /// «What's new», by language code. May be empty.
  final Map<String, String> notes;

  const AppUpdate(this.version, this.notes);

  String? notesFor(String lang) => notes[lang] ?? notes['ar'];
}

enum UpdateStatus { available, upToDate, offline }

/// Tells the student when a newer version is on GitHub (Ismail 2026-12-26).
/// Same code for Android and Windows.
///
/// One small file on our GitHub page, [manifestUrl], names the newest version:
/// `{"version": "1.0.1", "notes": {"ar": "…", "en": "…"}}`. It is a page file
/// and not the GitHub API on purpose: the API allows 60 calls an hour per
/// address, and many phones share one address on mobile networks.
///
/// The links are constants here. Nothing read from the file is ever opened.
class AppUpdateService {
  AppUpdateService({this.client, DateTime Function()? now}) : _now = now ?? DateTime.now;

  static const siteUrl = 'https://issmalahad-creator.github.io/tak-social/';
  static const manifestUrl = '${siteUrl}version.json';

  static const _lastCheckKey = 'app_update_last_check';
  static const _laterVersionKey = 'app_update_later_version';
  static const _laterAtKey = 'app_update_later_at';
  static const checkEvery = Duration(hours: 20);
  static const remindAfter = Duration(days: 3);
  static const _maxBytes = 20000;

  /// Tests pass a fake one.
  final http.Client? client;
  final DateTime Function() _now;

  static String downloadUrl({required bool desktop}) => '$siteUrl${desktop ? 'windows/' : 'android/'}';

  /// Asked by the student: always checks now.
  Future<(UpdateStatus, AppUpdate?)> check() async {
    final latest = await _fetch();
    if (latest == null) return (UpdateStatus.offline, null);
    return isNewer(latest.version, kAppVersion) ? (UpdateStatus.available, latest) : (UpdateStatus.upToDate, null);
  }

  /// At launch: at most once a day, silent when offline, and quiet for a few
  /// days after «later» unless an even newer version comes out.
  Future<AppUpdate?> checkQuietly() async {
    final prefs = await SharedPreferences.getInstance();
    final now = _now();
    if (_within(prefs.getInt(_lastCheckKey), now, checkEvery)) return null;
    final latest = await _fetch();
    if (latest == null) return null; // offline: try again next launch
    await prefs.setInt(_lastCheckKey, now.millisecondsSinceEpoch);
    if (!isNewer(latest.version, kAppVersion)) return null;
    final postponed = prefs.getString(_laterVersionKey) == latest.version;
    return postponed && _within(prefs.getInt(_laterAtKey), now, remindAfter) ? null : latest;
  }

  Future<void> remindLater(AppUpdate update) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_laterVersionKey, update.version);
    await prefs.setInt(_laterAtKey, _now().millisecondsSinceEpoch);
  }

  static bool _within(int? millis, DateTime now, Duration span) {
    if (millis == null) return false;
    final past = now.difference(DateTime.fromMillisecondsSinceEpoch(millis));
    return !past.isNegative && past < span;
  }

  Future<AppUpdate?> _fetch() async {
    final c = client ?? http.Client();
    try {
      final resp = await c.get(Uri.parse(manifestUrl)).timeout(const Duration(seconds: 10));
      if (resp.statusCode != 200 || resp.bodyBytes.length > _maxBytes) return null;
      return _parse(jsonDecode(utf8.decode(resp.bodyBytes)));
    } catch (_) {
      return null;
    } finally {
      if (client == null) c.close();
    }
  }

  static AppUpdate? _parse(Object? json) {
    if (json is! Map) return null;
    final version = json['version'], notes = json['notes'];
    if (version is! String || _parts(version) == null) return null;
    return AppUpdate(version, {
      if (notes is Map)
        for (final MapEntry(:key, :value) in notes.entries)
          if (value is String) '$key': value,
    });
  }

  static List<int>? _parts(String v) {
    if (!RegExp(r'^\d{1,6}(\.\d{1,6}){0,3}$').hasMatch(v)) return null;
    return v.split('.').map(int.parse).toList();
  }

  /// 1.0.10 is newer than 1.0.9; anything unreadable is never newer.
  static bool isNewer(String candidate, String current) {
    final a = _parts(candidate), b = _parts(current);
    if (a == null || b == null) return false;
    for (var i = 0; i < 4; i++) {
      final x = i < a.length ? a[i] : 0, y = i < b.length ? b[i] : 0;
      if (x != y) return x > y;
    }
    return false;
  }
}
