import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/theme/app_theme.dart';

/// «رحمه الله» and 18 more honorific signs showed as empty
/// boxes in heritage books: no bundled font had them.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> load(String family, String path) =>
      (FontLoader(family)..addFont(Future.value(ByteData.sublistView(File(path).readAsBytesSync())))).load();

  double width(String text, {List<String>? fallback}) {
    final tp = TextPainter(
      text: TextSpan(text: text, style: TextStyle(fontFamily: 'Amiri', fontFamilyFallback: fallback, fontSize: 20)),
      textDirection: TextDirection.rtl,
    )..layout();
    return tp.width;
  }

  test('every honorific sign is drawn by the fallback font', () async {
    await load('Amiri', 'assets/fonts/Amiri-Regular.ttf');
    await load('HonorificSigns', 'assets/fonts/HonorificSigns.ttf');
    final missing = width(String.fromCharCode(0xFD40));
    for (final c in [for (var c = 0xFD40; c <= 0xFD4F; c++) c, 0xFDCF, 0xFDFE, 0xFDFF]) {
      final sign = String.fromCharCode(c);
      expect(width(sign), missing, reason: 'Amiri has no U+${c.toRadixString(16)}');
      expect(width(sign, fallback: kArabicFallbackFonts), isNot(closeTo(missing, 0.01)),
          reason: 'U+${c.toRadixString(16)} still missing');
    }
    // Ordinary Arabic keeps its own font, so layout and highlights don't move.
    const ordinary = 'محمد بن صالح العثيمين ﷺ';
    expect(width(ordinary, fallback: kArabicFallbackFonts), width(ordinary));
  });

  testWidgets('the theme gives the fallback to text that names its own font', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: buildAppTheme(),
      home: const Scaffold(body: Text('x', style: TextStyle(fontFamily: 'Amiri'))),
    ));
    final style = tester.widget<RichText>(find.byType(RichText)).text.style!;
    expect(style.fontFamily, 'Amiri');
    expect(style.fontFamilyFallback, kArabicFallbackFonts);
  });

  test('pubspec declares the font the theme names', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    for (final f in kArabicFallbackFonts) {
      expect(pubspec, contains('- family: $f'));
    }
  });
}
