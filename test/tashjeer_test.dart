import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/models/tashjeer.dart';
import 'package:talib_alilm_app/screens/knowledge/tashjeer_screen.dart';

/// المشجَّرات (docs/quran/TASHJEER_LIBRARY.md T1/T2): one tree format, built
/// from the matn's own divisions — every node the author's words verbatim
/// with the printed page. First tree: نخبة الفكر.
void main() {
  Map<String, dynamic> read(String path) => jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

  late TashjeerTree nukhba;
  setUpAll(() => nukhba = TashjeerTree.fromJson(read('assets/knowledge_trees/tashjeer_nukhba.json')));

  test('index lists every built tree, with its asset and node count', () {
    final index = (read('assets/knowledge_trees/tashjeer_index.json')['trees'] as List).cast<Map<String, dynamic>>();
    expect(index.map((r) => r['id']), contains('nukhba'));
    for (final r in index) {
      final e = TashjeerIndexEntry.fromJson(r);
      expect(File(e.asset).existsSync(), isTrue, reason: e.asset);
      expect(TashjeerTree.fromJson(read(e.asset)).byId.length, e.nodes);
    }
  });

  test('نخبة الفكر: one root, every node quoted from the matn with its page', () {
    expect(nukhba.root.id, 'nukhba');
    expect(nukhba.byId.length, greaterThanOrEqualTo(60));
    expect(nukhba.sources.keys, ['src:nukhbat_al_fikr']);
    for (final n in nukhba.byId.values) {
      expect(n.quote.trim(), isNotEmpty, reason: n.id);
      expect(n.locator, matches(RegExp(r'^ص \d+$')), reason: n.id);
      expect(nukhba.sources, contains(n.sourceRefId));
      // The edition's long bracketed notes are the commentary, not the matn.
      for (final m in RegExp(r'\[([^\]]*)\]').allMatches(n.quote)) {
        expect(m.group(1)!.trim().split(RegExp(r'\s+')).length, lessThanOrEqualTo(2), reason: n.id);
      }
    }
    // Ibn Hajar's own order: the khabar by number of chains, then accepted /
    // rejected, the isnad, the forms of transmission, the names, the close.
    expect(nukhba.root.children.map((c) => c.id), ['turuq', 'qabul_radd', 'isnad', 'ada', 'ruwat', 'khatima']);
    expect(nukhba.byId['turuq']!.children.map((c) => c.title), ['المتواتر', 'المشهور', 'العزيز', 'الغريب']);
    expect(nukhba.byId['mutawatir']!.quote, startsWith('فالأول: المتواتر المفيد للعلم اليقيني'));
    expect(nukhba.byId['mardud']!.children.map((c) => c.id), ['saqt', 'tan']);
    expect(nukhba.byId['tan']!.children.length, 8);
  });

  test('العقيدة الواسطية: the editor footnotes and their numbers never reach a quote', () {
    final w = TashjeerTree.fromJson(read('assets/knowledge_trees/tashjeer_wasitiyya.json'));
    expect(w.root.quote, startsWith('فهذا اعتقاد الفرقة الناجية المنصورة'));
    expect(w.byId.length, greaterThanOrEqualTo(35));
    for (final n in w.byId.values) {
      expect(n.locator, matches(RegExp(r'^ص \d+$')), reason: n.id);
      expect(n.quote, isNot(contains('_____')), reason: n.id);
      expect(n.quote, isNot(matches(RegExp(r'\([٠-٩]+\)'))), reason: n.id); // «(١)» = a footnote number
    }
    // The five doors of «الوسط», in his order, the sentence whole across pages 13–16.
    expect(w.byId['wasat']!.children.map((c) => c.title),
        ['في صفات الله', 'في أفعال الله', 'في وعيد الله', 'في أسماء الإيمان والدين', 'في أصحاب رسول الله ﷺ']);
    expect(w.byId['qadar']!.children.map((c) => c.id), ['daraja1', 'daraja2', 'afal_ibad']);
  });

  test('الورقات: the Juwayni’s own list of abwab is the tree; whole rules, no false «…»', () {
    final w = TashjeerTree.fromJson(read('assets/knowledge_trees/tashjeer_waraqat.json'));
    expect(w.byId['abwab']!.quote, startsWith('وأبواب أصُول الْفِقْه أَقسَام الْكَلَام'));
    // His list: 15 items, «صفة المفتي والمستفتي» one of them — the matn treats
    // each in its own passage, so the tree has 16 doors.
    expect(w.byId['abwab']!.children.length, 16);
    expect(w.byId['ahkam']!.children.map((c) => c.title), ['الواجب', 'المندوب', 'المباح', 'المحظور', 'المكروه', 'الصحيح', 'الباطل']);
    // The edition ends no rule with a full stop: a whole rule must not read as clipped.
    for (final n in w.byId.values) {
      expect(n.quote, isNot(endsWith('…')), reason: n.id);
      expect(n.locator, matches(RegExp(r'^ص \d+$')), reason: n.id);
    }
  });

  test('الآجرومية: in Ibn Ajurrum’s order; the edition’s note numbers are gone', () {
    final w = TashjeerTree.fromJson(read('assets/knowledge_trees/tashjeer_ajurrumiyya.json'));
    expect(w.root.quote, startsWith('الكلامُ: هو اللفظُ المُرَكَّبُ المُفيدُ بالوَضْع'));
    expect(w.root.children.map((c) => c.id), ['kalam', 'irab', 'murabat', 'afal', 'marfuat', 'mansubat', 'makhfudat']);
    expect(w.byId['irab']!.children.map((c) => c.title), ['الرفع وعلاماته', 'النصب وعلاماته', 'الخفض وعلاماته', 'الجزم وعلاماته']);
    expect(w.byId['nasb']!.children.length, 5);
    for (final n in w.byId.values) {
      // «أنواع١:» — a variant-reading note number — must not reach the matn.
      expect(n.quote, isNot(matches(RegExp(r'[ء-ْ][٠-٩]'))), reason: n.id);
      expect(n.locator, matches(RegExp(r'^ص \d+$')), reason: n.id);
    }
  });

  test('the view draws three levels; deeper branches are counted, not drawn', () {
    final v = TashjeerView.of(nukhba.root);
    var maxDepth = 0, drawn = 0, hidden = 0;
    void walk(TashjeerView n) {
      drawn++;
      hidden += n.hidden;
      if (n.depth > maxDepth) maxDepth = n.depth;
      n.children.forEach(walk);
    }

    walk(v);
    expect(maxDepth, 2);
    expect(drawn + hidden, nukhba.byId.length);
    // Opening a branch makes it the trunk.
    final tan = TashjeerView.of(nukhba.byId['tan']!);
    expect(tan.depth, 0);
    expect(tan.parentId, isNull);
    expect(nukhba.pathTo('mudraj_matn').map((n) => n.id), ['nukhba', 'qabul_radd', 'mardud', 'tan', 'mukhalafa', 'mudraj_matn']);
  });

  test('a malformed tree fails loudly', () {
    expect(
      () => TashjeerTree.fromJson({
        'id': 'x', 'title': 'x', 'science': 'x', 'sources': [],
        'nodes': [
          {'id': 'a', 'parent': null, 'title': 'a', 'quote': 'q', 'locator': 'ص 1', 'source_ref_id': 's'},
          {'id': 'b', 'parent': null, 'title': 'b', 'quote': 'q', 'locator': 'ص 1', 'source_ref_id': 's'},
        ],
      }),
      throwsFormatException,
    );
  });

  testWidgets('the screen: tap a node → its words, the book, the page; a deep branch opens on its own', (t) async {
    await t.binding.setSurfaceSize(const Size(420, 900));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await t.pumpWidget(MaterialApp(home: TashjeerScreen(asset: 'unused', tree: nukhba)));
    await t.pump(const Duration(seconds: 3));
    expect(find.text('المقبول والمردود'), findsOneWidget);
    await t.tap(find.text('المقبول والمردود'));
    for (var i = 0; i < 10; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    expect(find.byKey(const ValueKey('tsj_quote')), findsOneWidget);
    expect(find.textContaining('ص 721'), findsOneWidget);
    await t.tap(find.byKey(const ValueKey('tsj_open_branch')));
    for (var i = 0; i < 20; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    // The branch is now the trunk: its grandchildren are drawn.
    expect(find.text('السقط من الإسناد'), findsOneWidget);
    expect(t.takeException(), isNull);
  });
}
