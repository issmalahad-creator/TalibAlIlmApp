import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/models/mushaf_layout.dart';
import 'package:talib_alilm_app/widgets/mushaf_page_view.dart';

/// Phase 79 `79-mushaf` / خطة القارئ الموحّد — the Rendering + Interaction
/// Layer in isolation: the single page-level hit-test resolves a tap to a
/// word body or a verse-end medallion (never proximity), with a plain
/// [MushafPageLayout] and no database.
MushafPageLayout _layout() => MushafPageLayout(
      page: 3,
      rect: const MushafBox(0, 0, kMushafViewBoxWidth, kMushafViewBoxHeight),
      viewBoxWidth: kMushafViewBoxWidth,
      viewBoxHeight: kMushafViewBoxHeight,
      lines: const [MushafLineInfo(1, 'text'), MushafLineInfo(2, 'text')],
      words: const [
        MushafWord(
          page: 3, line: 1, wordOrder: 1, surah: 2, ayah: 6, wordIndex: 1,
          type: MushafWordType.text, textUthmani: 'إِنَّ', textImlaey: 'إن',
          box: MushafBox(300, 40, 40, 20),
        ),
        MushafWord(
          page: 3, line: 1, wordOrder: 2, surah: 2, ayah: 6, wordIndex: 2,
          type: MushafWordType.text, textUthmani: 'ٱلَّذِينَ', textImlaey: 'الذين',
          box: MushafBox(240, 40, 50, 20),
        ),
        MushafWord(
          page: 3, line: 2, wordOrder: 3, surah: 2, ayah: 7, wordIndex: 1,
          type: MushafWordType.text, textUthmani: 'خَتَمَ', textImlaey: 'ختم',
          box: MushafBox(300, 80, 40, 20),
        ),
      ],
      ayaMarks: const [
        MushafAyaMark(
          page: 3, line: 1, surah: 2, ayah: 6,
          box: MushafBox(220, 42, 14, 16),
        ),
      ],
      markers: const [],
    );

/// Mirror of [MushafPageView]'s fit transform: fit the page's own `rect`
/// (`md-page-inner data-rect`) + a 9%-of-width margin, centred in the
/// viewport. Maps a point in source viewBox units to the widget's local
/// coordinates for a viewport of [size].
Offset _toWidget(MushafPageLayout l, Size size, Offset vb) {
  final r = l.rect!;
  const pad0 = 0.09;
  final pad = pad0 * r.w;
  final cx = r.x - pad, cy = r.y - pad, cw = r.w + 2 * pad, ch = r.h + 2 * pad;
  final scale =
      (size.width / cw) < (size.height / ch) ? size.width / cw : size.height / ch;
  final dx = (size.width - cw * scale) / 2 - cx * scale;
  final dy = (size.height - ch * scale) / 2 - cy * scale;
  return Offset(dx + vb.dx * scale, dy + vb.dy * scale);
}

const _size = Size(kMushafViewBoxWidth, kMushafViewBoxHeight);

void main() {
  testWidgets('tap on a word body fires onWordTap with its identity',
      (tester) async {
    MushafWord? tappedWord;
    MushafAyaMark? tappedMark;

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: kMushafViewBoxWidth,
            height: kMushafViewBoxHeight,
            child: MushafPageView(
              layout: _layout(),
              onWordTap: (w) => tappedWord = w,
              onAyaMarkTap: (m) => tappedMark = m,
            ),
          ),
        ),
      ),
    ));

    // centre of word 3 (surah 2 ayah 7): box (300,80,40,20) -> viewBox (320, 90)
    final topLeft = tester.getTopLeft(find.byType(MushafPageView));
    await tester.tapAt(topLeft + _toWidget(_layout(), _size, const Offset(320, 90)));
    await tester.pump();

    expect(tappedWord, isNotNull);
    expect(tappedWord!.wordOrder, 3);
    expect(tappedWord!.surah, 2);
    expect(tappedWord!.ayah, 7);
    expect(tappedMark, isNull); // a word tap is never an ayah tap
  });

  testWidgets('tap on a verse-end medallion fires onAyaMarkTap, not onWordTap',
      (tester) async {
    MushafWord? tappedWord;
    MushafAyaMark? tappedMark;

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: kMushafViewBoxWidth,
          height: kMushafViewBoxHeight,
          child: MushafPageView(
            layout: _layout(),
            onWordTap: (w) => tappedWord = w,
            onAyaMarkTap: (m) => tappedMark = m,
          ),
        ),
      ),
    ));

    final topLeft = tester.getTopLeft(find.byType(MushafPageView));
    // centre of the mark box (220,42,14,16) -> viewBox (227, 50)
    await tester.tapAt(topLeft + _toWidget(_layout(), _size, const Offset(227, 50)));
    await tester.pump();

    expect(tappedMark, isNotNull);
    expect(tappedMark!.surah, 2);
    expect(tappedMark!.ayah, 6);
    expect(tappedWord, isNull);
  });

  testWidgets('long-press on a word fires onWordLongPress', (tester) async {
    MushafWord? longPressed;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: kMushafViewBoxWidth,
          height: kMushafViewBoxHeight,
          child: MushafPageView(
            layout: _layout(),
            onWordLongPress: (w) => longPressed = w,
          ),
        ),
      ),
    ));

    final topLeft = tester.getTopLeft(find.byType(MushafPageView));
    // centre of word 1 (surah 2 ayah 6): box (300,40,40,20) -> viewBox (320, 50)
    await tester.longPressAt(topLeft + _toWidget(_layout(), _size, const Offset(320, 50)));
    await tester.pump();

    expect(longPressed, isNotNull);
    expect(longPressed!.surah, 2);
    expect(longPressed!.ayah, 6);
    expect(longPressed!.wordIndex, 1);
  });

  testWidgets(
      'long-press on a word or a medallion fires onAyahLongPress with the '
      'whole ayah and its on-screen rect', (tester) async {
    final hits = <(int, int, Rect)>[];
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: kMushafViewBoxWidth,
          height: kMushafViewBoxHeight,
          child: MushafPageView(
            layout: _layout(),
            onAyahLongPress: (s, a, r) => hits.add((s, a, r)),
          ),
        ),
      ),
    ));
    final topLeft = tester.getTopLeft(find.byType(MushafPageView));

    // word 2 of 2:6 (box 240,40,50,20) → ayah 2:6
    await tester.longPressAt(topLeft + _toWidget(_layout(), _size, const Offset(265, 50)));
    await tester.pump();
    // the 2:6 medallion (box 220,42,14,16) → ayah 2:6 too
    await tester.longPressAt(topLeft + _toWidget(_layout(), _size, const Offset(227, 50)));
    await tester.pump();
    // 2:7 on the second line
    await tester.longPressAt(topLeft + _toWidget(_layout(), _size, const Offset(320, 90)));
    await tester.pump();

    expect([for (final h in hits) (h.$1, h.$2)], [(2, 6), (2, 6), (2, 7)]);
    // the 2:6 rect covers both of its words, in global coordinates
    final r = hits.first.$3;
    expect(r.contains(topLeft + _toWidget(_layout(), _size, const Offset(320, 50))), isTrue);
    expect(r.contains(topLeft + _toWidget(_layout(), _size, const Offset(265, 50))), isTrue);
  });

  test('long-press in the gap between words / past the line end finds the '
      'nearest word on that line — never another line, never far away', () {
    final l = _layout();
    // between 2:6 word 2 (240..290) and word 1 (300..340), line 1
    expect(l.wordForLongPress(295, 50)?.wordIndex, isNotNull);
    expect(l.wordForLongPress(295, 50)?.ayah, 6);
    // just past the line's right end
    expect(l.wordForLongPress(355, 50)?.wordIndex, 1);
    // line 2, left of خَتَمَ → 2:7
    expect(l.wordForLongPress(280, 90)?.ayah, 7);
    // between the lines' bands (y 66): nothing — no guessing a line
    expect(l.wordForLongPress(320, 70), isNull);
    // far from any word on the line
    expect(l.wordForLongPress(100, 50), isNull);
  });

  testWidgets('a tap in empty space resolves to nothing', (tester) async {
    var tapped = false;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: kMushafViewBoxWidth,
          height: kMushafViewBoxHeight,
          child: MushafPageView(
            layout: _layout(),
            onWordTap: (_) => tapped = true,
          ),
        ),
      ),
    ));
    final topLeft = tester.getTopLeft(find.byType(MushafPageView));
    // viewBox (250, 15) — above every word box (y >= 40), still on-screen
    await tester.tapAt(topLeft + _toWidget(_layout(), _size, const Offset(250, 15)));
    await tester.pump();
    expect(tapped, isFalse);
  });

  testWidgets('selectedAyah / selectedWord paint the Selection Layer',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: kMushafViewBoxWidth,
          height: kMushafViewBoxHeight,
          child: MushafPageView(
            layout: _layout(),
            selectedAyah: (surah: 2, ayah: 6),
            selectedWord: _layout().words.first,
          ),
        ),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(CustomPaint), findsWidgets);
    // ayah 2:6 is all on line 1 -> ayahBoxes returns 1 box
    expect(_layout().ayahBoxes(2, 6).length, 1);
  });
}
