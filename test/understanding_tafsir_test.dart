import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/repositories/understanding_repository.dart';

/// The understanding step shows the tafsir of the memorized page itself, not
/// the opening ayat of its surah.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  late Database db;
  setUpAll(() async {
    DatabaseHelper.databaseName = 'talib_understanding_test.db';
    final f = File(p.join('.dart_tool', 'sqflite_common_ffi', 'databases', DatabaseHelper.databaseName));
    if (f.existsSync()) f.deleteSync();
    db = await DatabaseHelper.instance.database;
    await db.delete('memorization_units');
    await db.delete('tafsir_entries');
    Future<void> entry(int s, int from, int to, [String source = 'almukhtasar']) => db.insert(
        'tafsir_entries', {'surah': s, 'ayah_from': from, 'ayah_to': to, 'source': source, 'text': '$s:$from-$to $source'});
    for (var a = 1; a <= 60; a++) {
      await entry(2, a, a);
    }
    await entry(2, 28, 31, 'grouped');
    await entry(2, 38, 40, 'grouped');
    for (final s in [80, 81, 82]) {
      for (var a = 1; a <= 42; a++) {
        await entry(s, a, a);
      }
    }
    await db.insert('memorization_units', {'id': 6, 'surah_start': 2, 'ayah_start': 30, 'surah_end': 2, 'ayah_end': 37, 'juz_number': 1});
    await db.insert('memorization_units', {'id': 586, 'surah_start': 80, 'ayah_start': 41, 'surah_end': 82, 'ayah_end': 2, 'juz_number': 30});
  });

  Future<List<String>> refs(int unit, [String source = 'almukhtasar']) async =>
      [for (final r in await UnderstandingRepository().tafsirForUnit(unit, source)) '${r['surah']}:${r['ayah_from']}'];

  test('a page in the middle of a long surah gets its own ayat only', () async {
    expect(await refs(6), [for (var a = 30; a <= 37; a++) '2:$a']);
  });

  test('a page across surahs: end of the first, all of the middle, start of the last', () async {
    expect(await refs(586), ['80:41', '80:42', for (var a = 1; a <= 42; a++) '81:$a', '82:1', '82:2']);
  });

  test('an entry covering several ayat counts when it overlaps the page', () async {
    expect(await refs(6, 'grouped'), ['2:28']);
  });
}
