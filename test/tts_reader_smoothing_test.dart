import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/services/tts/text_sources/readable_text_source.dart';
import 'package:talib_alilm_app/services/tts/tts_audio_shaping.dart';

void main() {
  group('reflowWrappedLines', () {
    test('joins a paragraph that a PDF wrapped into full lines', () {
      const text =
          'هذا سطر طويل من فقرة واحدة في الكتاب يكمل\n'
          'في السطر الذي بعده بلا نقطة في آخره ثم\n'
          'ينتهي الكلام هنا.';
      expect(
        reflowWrappedLines(text),
        'هذا سطر طويل من فقرة واحدة في الكتاب يكمل '
        'في السطر الذي بعده بلا نقطة في آخره ثم '
        'ينتهي الكلام هنا.',
      );
    });

    test('keeps short lines (headings) and sentence ends as breaks', () {
      const text =
          'المقدمة\n'
          'هذا سطر طويل من فقرة واحدة في الكتاب انتهى.\n'
          'وهذا سطر طويل آخر يبدأ جملة جديدة في الكتاب';
      expect(reflowWrappedLines(text).split('\n'), [
        'المقدمة',
        'هذا سطر طويل من فقرة واحدة في الكتاب انتهى.',
        'وهذا سطر طويل آخر يبدأ جملة جديدة في الكتاب',
      ]);
    });

    test('leaves two-line blocks and blank-line separators alone', () {
      expect(
        reflowWrappedLines('سطر أول طويل نوعا ما في الكتاب\nسطر ثان'),
        'سطر أول طويل نوعا ما في الكتاب\nسطر ثان',
      );
      expect(reflowWrappedLines('أ\n\nب'), 'أ\n\nب');
    });
  });

  group('normalizeArabicLetterVariants', () {
    test('drops tatweel instead of splitting the word', () {
      expect(normalizeArabicLetterVariants('الـعـلـم'), 'العلم');
    });

    test(
      'maps alef wasla and Persian/Urdu letters to letters the voice knows',
      () {
        expect(normalizeArabicLetterVariants('ٱلرحمن'), 'الرحمن');
        expect(normalizeArabicLetterVariants('کتاب'), 'كتاب');
        expect(normalizeArabicLetterVariants('فی'), 'في');
        expect(normalizeArabicLetterVariants('۱۲'), '١٢');
      },
    );

    test(
      'joins a separate hamza mark to its letter and removes Quranic pause signs',
      () {
        expect(normalizeArabicLetterVariants('\u0627\u0654حمد'), 'أحمد');
        expect(normalizeArabicLetterVariants('ربك\u06D6 فاعلم'), 'ربك فاعلم');
      },
    );

    test('keeps ordinary vowel marks', () {
      expect(normalizeArabicLetterVariants('قُلْ'), 'قُلْ');
    });
  });

  group('splitIntoPlayableParagraphs smoothing', () {
    test('a wrapped paragraph becomes one chunk, not one per line', () {
      final chunks = splitIntoPlayableParagraphs(
        'هذا سطر طويل من فقرة واحدة في الكتاب يكمل\n'
        'في السطر الذي بعده بلا نقطة في آخره ثم\n'
        'ينتهي الكلام هنا.',
      );
      expect(chunks, hasLength(1));
    });

    test('a long line is cut after a sentence end when there is one', () {
      final first = 'كلمة ' * 12; // ~60 chars
      final line = '${first.trim()}. ${'ثم كلام آخر يطول ' * 8}';
      final chunks = splitIntoPlayableParagraphs(line);
      expect(chunks.length, greaterThan(1));
      expect(chunks.first.endsWith('.'), isTrue);
      for (final c in chunks) {
        expect(c.length, lessThanOrEqualTo(kMaxParagraphChars + 2));
      }
    });
  });

  group('audio shaping', () {
    test('pause grows with the strength of the last mark', () {
      expect(trailingPauseMs('جملة.'), greaterThan(trailingPauseMs('جملة؛')));
      expect(trailingPauseMs('جملة؛'), greaterThan(trailingPauseMs('جملة،')));
      expect(trailingPauseMs('جملة،'), greaterThan(trailingPauseMs('جملة')));
      expect(trailingPauseMs(''), 0);
    });

    test('trims long silence, fades the edges and appends the pause', () {
      const rate = 1000;
      final samples = Float32List(3000); // 1 s silence, 1 s tone, 1 s silence
      for (var i = 1000; i < 2000; i++) {
        samples[i] = i.isEven ? 0.5 : -0.5;
      }
      final out = shapeChunkAudio(samples, sampleRate: rate, pauseMs: 200);
      // ~1 s of voice + small kept edges + 200 ms pause, far less than 3 s.
      expect(out.length, inInclusiveRange(1150, 1350));
      expect(out.first.abs(), lessThan(0.01));
      expect(out.last, 0);
      expect(out.sublist(out.length - 200).every((s) => s == 0), isTrue);
    });

    test('all-silent audio is kept as it is, never emptied', () {
      final out = shapeChunkAudio(
        Float32List(5000),
        sampleRate: 1000,
        pauseMs: 100,
      );
      expect(out.length, 5000);
    });
  });
}
