import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:talib_alilm_app/db/database_helper.dart';
import 'package:talib_alilm_app/models/turath_models.dart';
import 'package:talib_alilm_app/repositories/turath_repository.dart';
import 'package:talib_alilm_app/screens/knowledge/mizan_screen.dart';

/// «ميزان الكلام» §9-٣ through the real store: a weighing becomes a Turath
/// page note on Ibn Rajab's page and shows in the unified study notebook.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  setUpAll(() async {
    DatabaseHelper.databaseName = 'talib_mizan_note_test.db';
    final f = File(p.join('.dart_tool', 'sqflite_common_ffi', 'databases', DatabaseHelper.databaseName));
    if (f.existsSync()) {
      try {
        f.deleteSync();
      } catch (_) {}
    }
    await DatabaseHelper.instance.database;
  });

  test('saveMizanNote files a «سؤال» page note that the notebook lists', () async {
    await saveMizanNote(const MizanNote(
      bookId: 10443,
      pg: 1266,
      volume: '3',
      bookName: 'جامع العلوم والحكم',
      author: 'ابن رجب',
      body: '⚖️ ميزان الكلام: لو أنكم توكلون — أصل في التوكل\nقال المتحدث: «…»',
    ));
    final repo = TurathRepository();
    final notes = await repo.pageNotesForPage(10443, 1266);
    expect(notes, hasLength(1));
    expect(notes.single.colorKey, StudyAnnotationColors.question);
    expect(notes.single.sourceKind, 'page_note');
    expect(notes.single.noteBody, startsWith('⚖️ ميزان الكلام'));
    final entries = await repo.notebookEntries(bookId: 10443);
    expect(entries, isNotEmpty);
  });
}
