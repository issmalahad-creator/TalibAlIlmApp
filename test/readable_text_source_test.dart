import 'package:flutter_test/flutter_test.dart';
import 'package:talib_alilm_app/services/tts/text_sources/readable_text_source.dart';

void main() {
  group('splitIntoPlayableParagraphs', () {
    test('short lines pass through unchanged (trailing pause added — no terminal punctuation)', () {
      // إضافة "،" لمقطع بلا ترقيم نهائي (2026-09-18، بحث حقيقي: rhasspy/piper
      // #349 — نص بلا نقطة نهاية يُقرأ بلا وقفة، قد يُسمَع كـ"ابتلاع" الكلمة
      // الأخيرة رغم نطقها كاملة).
      final result = splitIntoPlayableParagraphs('بسم الله الرحمن الرحيم\nالمقدمة');
      expect(result, ['بسم الله الرحمن الرحيم،', 'المقدمة،']);
    });

    test('strips isolated quote/bracket marks that crash espeak-ng as bogus words', () {
      // خلل حقيقي حدث على الجهاز (2026-09-19): علامة اقتباس معزولة بمسافات
      // (نمط شائع في التراث حول مصطلح مُقتبَس) أسقطت التطبيق بتعطّل أصلي في
      // محرك قاموس espeak-ng (`LookupDict2`، عنوان عطل ثابت 0x87) — وُجِد
      // بالتشخيص الفعلي (.claude/skills/native-crash-diagnosis)، غير مرتبط
      // بترميز HTML كما ظُنَّ أولًا.
      final result = splitIntoPlayableParagraphs('أطلق السلف على العقيدة اسم " السنة "');
      expect(result, ['أطلق السلف على العقيدة اسم السنة،']);
    });

    test('strips the ornate Quranic-verse quotation brackets ﴿ ﴾', () {
      // خلل حقيقي رابع عشر (2026-09-19)، أثبت عبر النص الفعلي المُرسَل
      // للتوليد على بناء master بعد الدمج: قوسا الاقتباس القرآني الزخرفيان
      // (لا إدخال لهما في جدول أصوات espeak-ng — عنوان عطل عشوائي ضخم، نفس
      // فئة خلل ﷺ). زخرفة بصرية بحتة تُحاط بها الآيات، تُحذَف كليًا.
      // 2026-12-23: the verse between them is not read aloud either (the
      // computer voice never recites the Quran); it is spoken as «آيةٌ كريمة».
      final result = splitIntoPlayableParagraphs('قال الله تعالى: ﴿قُلْ إِنْ كُنْتُمْ﴾');
      expect(result, ['قال الله تعالى: آيةٌ كريمة،']);
    });

    test('never reads a quoted verse aloud, in ﴿ ﴾ or { }, and keeps the rest', () {
      final ornate = splitIntoPlayableParagraphs('قال تعالى: ﴿إِنَّ مَعَ الْعُسْرِ يُسْرًا﴾ وفي هذا بشارة.');
      expect(ornate, ['قال تعالى: آيةٌ كريمة وفي هذا بشارة.']);
      final braces = splitIntoPlayableParagraphs('ودليله قوله تعالى: {وَأَقِيمُوا الصَّلَاةَ} فهذا أمر.');
      expect(braces, ['ودليله قوله تعالى: آيةٌ كريمة فهذا أمر.']);
      for (final p in [...ornate, ...braces]) {
        expect(p, isNot(contains('يُسْرًا')));
        expect(p, isNot(contains('الصَّلَاةَ')));
      }
    });

    test('a verse whose closing bracket is missing stops at the line end', () {
      final result = splitIntoPlayableParagraphs('قال تعالى: ﴿وَاعْتَصِمُوا بِحَبْلِ اللَّهِ\nوهذا تفسيرها.');
      expect(result.join(' '), isNot(contains('وَاعْتَصِمُوا')));
      expect(result.join(' '), contains('وهذا تفسيرها.'));
    });

    test('expands the ﷺ honorific ligature instead of dropping it', () {
      // خلل حقيقي ثانٍ حدث على الجهاز (2026-09-19) بعد إصلاح علامات
      // الاقتباس: رمز واحد "ﷺ" (U+FDFA) أسقط التطبيق بتعطّل من نمط مختلف
      // تمامًا (عنوان عشوائي ضخم لا صغيرًا كالمرات السابقة) — على الأرجح
      // لا يملك espeak-ng إدخالًا له في جدول الأصوات إطلاقًا. يُستبدَل
      // بالعبارة المنطوقة الكاملة، لا يُحذَف (حذفه يُسقِط معنى الصلاة).
      final result = splitIntoPlayableParagraphs('محمد بن عبد الله ﷺ والذي ما ترك خيرًا');
      expect(result, ['محمد بن عبد الله صلى الله عليه وسلم والذي ما ترك خيرًا،']);
    });

    test('reads every honorific sign as its official Unicode meaning', () {
      const meanings = {
        0xFDFB: 'جل جلاله',
        0xFD40: 'رحمه الله',
        0xFD41: 'رضي الله عنه',
        0xFD42: 'رضي الله عنها',
        0xFD43: 'رضي الله عنهم',
        0xFD44: 'رضي الله عنهما',
        0xFD45: 'رضي الله عنهن',
        0xFD46: 'صلى الله عليه وآله',
        0xFD47: 'عليه السلام',
        0xFD48: 'عليهم السلام',
        0xFD49: 'عليهما السلام',
        0xFD4A: 'عليه الصلاة والسلام',
        0xFD4B: 'قدس سره',
        0xFD4C: 'صلى الله عليه وآله وسلم',
        0xFD4D: 'عليها السلام',
        0xFD4E: 'تبارك وتعالى',
        0xFD4F: 'رحمهم الله',
        0xFDCF: 'سلامه علينا',
        0xFDFE: 'سبحانه وتعالى',
        0xFDFF: 'عز وجل',
      };
      meanings.forEach((code, words) {
        expect(splitIntoPlayableParagraphs('قال ${String.fromCharCode(code)} كلمة'), ['قال $words كلمة،'],
            reason: 'U+${code.toRadixString(16)}');
      });
    });

    test('strips isolated ASCII punctuation tokens but keeps embedded ones', () {
      // خلل حقيقي ثالث حدث على الجهاز (2026-09-19): فاصلة لاتينية `,`
      // معزولة بمسافات أسقطت التطبيق (عنوان عطل 0x2f، نفس نمط علامات
      // الاقتباس المعزولة). "3.5" يجب ألا يتأثر — النقطة متّصلة بالرقم لا
      // معزولة.
      final result = splitIntoPlayableParagraphs('كلمة أولى , كلمة ثانية والرقم 3.5 صحيح');
      expect(result, ['كلمة أولى كلمة ثانية والرقم 3.5 صحيح،']);
    });

    test('strips a Latin punctuation mark glued to Arabic punctuation (no ASCII space between them)', () {
      // خلل حقيقي رابع حدث على الجهاز (2026-09-19)، بعد إصلاح الفاصلة
      // المعزولة **بمسافات**: نفس عنوان العطل الصغير (0x93) تكرّر رغم ذلك
      // الإصلاح — الفاصلة هذه المرة كانت ملاصقة لفاصلة عربية (لا مسافة
      // ASCII بينهما)، فتخطّاها التقسيم بالمسافة القديم بالكامل. الإصلاح
      // الجذري: الاعتماد على عدم مجاورة حرف/رقم (`\p{L}`/`\p{N}`) بدل
      // مسافة ASCII كتعريف لـ"معزول".
      final result = splitIntoPlayableParagraphs('كلمة أولى،, كلمة ثانية');
      expect(result, ['كلمة أولى، كلمة ثانية،']);
    });

    test('drops a fill-in-the-blank line (underscores only) instead of sending it to TTS', () {
      // خلل حقيقي ثامن حدث على الجهاز (2026-09-19)، أُثبِت بطباعة النص
      // الفعلي المُرسَل للتوليد (لا تخمين): فقرة "_________" (فراغ تعبئة
      // في كتاب تمارين) أسقطت كراشًا — الشرطة السفلية مستثناة عمدًا من
      // إسقاط الترقيم المعزول (استخدام عنونة مشروع)، فتبقى فاصلة الوقفة
      // التلقائية المضافة لاحقًا "الكلمة" الوحيدة الفعلية في الفقرة من
      // منظور espeak-ng، فتُسقِط نفس خلل TranslateWord. الإصلاح: أي سطر
      // بلا حرف أو رقم إطلاقًا يُسقَط قبل إضافة وقفة، لا معنى لقراءته.
      final result = splitIntoPlayableParagraphs('كلمة قبلها\n_________\nكلمة بعدها');
      expect(result, ['كلمة قبلها،', 'كلمة بعدها،']);
    });

    test('a line of pure punctuation/dashes with no letters or digits is dropped', () {
      final result = splitIntoPlayableParagraphs('نص\n----\n***\nنص آخر');
      expect(result, ['نص،', 'نص آخر،']);
    });

    test('replaces "/" with a space even between digits, never leaves it as-is', () {
      // خلل حقيقي تاسع حدث على الجهاز (2026-09-19)، أرقام لاتينية معزولة
      // بمسافات ("2 / 645 647", مرجع حاشية) — عنوان عطل صغير 0x30، أثبت
      // بتسجيل النص الفعلي المُرسَل للتوليد.
      final result = splitIntoPlayableParagraphs('السنة لابن أبي عاصم 2 / 645 647');
      expect(result, ['السنة لابن أبي عاصم 2 645 647،']);
    });

    test('replaces "/" glued directly to Arabic-Indic digits (no spaces at all)', () {
      // خلل حقيقي عاشر مختلف تمامًا (2026-09-19)، أرقام هندية عربية ملاصقة
      // مباشرة لـ"/" بلا أي مسافة ("٢/٦٤٥") — عنوان عطل عشوائي ضخم، نفس
      // فئة خلل الرموز التوافقية `ﷺ` لا فئة القاموس الصغيرة. أثبت بتسجيل
      // النص الفعلي المُرسَل للتوليد، لا تخمينًا.
      final result = splitIntoPlayableParagraphs('كتاب السنة لابن أبي عاصم ٢/٦٤٥ ٦٤٧');
      expect(result, ['كتاب السنة لابن أبي عاصم ٢ ٦٤٥ ٦٤٧،']);
    });

    test('strips invisible bidi format marks (LRM/RLM) around digits', () {
      // خلل حقيقي حادي عشر (2026-09-19)، أثبت بتسجيل النص الفعلي: عنوان
      // كتاب من صفحة بيانات كتاب مصوَّر جديد "العنوان: البداية والنهاية
      // ‎١١١١‏" — أرقام هندية عربية محاطة بعلامتَي LRM (U+200E) وRLM
      // (U+200F) غير مرئيتين. عنوان عطل عشوائي ضخم، نفس فئة خلل "/" مع
      // الأرقام الهندية العربية.
      final result = splitIntoPlayableParagraphs('العنوان: البداية والنهاية ‎١١١١‏');
      expect(result, ['العنوان: البداية والنهاية ١١١١،']);
    });

    test('neutralizes a leading decimal point (no digit before it) but keeps real decimals like 3.5', () {
      // خلل حقيقي ثاني عشر (2026-09-19)، أثبت عبر طباعة espeak نفسها
      // (word_start=[.5778145 ]): رقم فاكس مقطوع OCR بدأ بنقطة بلا رقم
      // قبلها إطلاقًا — عنوان عطل عشوائي ضخم.
      final result = splitIntoPlayableParagraphs('تلفاكس: .5778145 والرقم 3.5 صحيح');
      expect(result, ['تلفاكس: 5778145 والرقم 3.5 صحيح،']);
    });

    test('strips an isolated en dash / em dash (typographic, not the ASCII hyphen)', () {
      // خلل حقيقي ثالث عشر (2026-09-19)، أثبت عبر طباعة espeak نفسها:
      // شرطة إنجليزية طويلة "–" (EN DASH، U+2013) معزولة بمسافات، مستخدَمة
      // كفاصلة اعتراضية أسلوبية لا كعنونة عربية — عنوان عطل صغير (فئة
      // القاموس). لا علاقة لها بالشرطة العادية '-' المستثناة عمدًا (تلك
      // لاستخدام عنونة عربي مشروع، انظر اختبار "- أ -" أدناه).
      final result = splitIntoPlayableParagraphs('وكان – كما يقول الشهرستاني – صحيحًا');
      expect(result, ['وكان كما يقول الشهرستاني صحيحًا،']);
    });

    test('empty input returns empty list', () {
      expect(splitIntoPlayableParagraphs(''), isEmpty);
    });

    test('blank lines are dropped', () {
      final result = splitIntoPlayableParagraphs('سطر أول\n\n\nسطر ثانٍ');
      expect(result, ['سطر أول،', 'سطر ثانٍ،']);
    });

    test('lines already ending in punctuation are left unchanged', () {
      final result = splitIntoPlayableParagraphs('هل هذا صحيح؟\nنعم، هذا صحيح.');
      expect(result, ['هل هذا صحيح؟', 'نعم، هذا صحيح.']);
    });

    test('long line splits at sentence boundaries, no chunk exceeds the max', () {
      final sentence = 'الحمد لله رب العالمين والصلاة والسلام على أشرف الأنبياء والمرسلين';
      final longLine = List.filled(6, sentence).join('. ');
      expect(longLine.length, greaterThan(kMaxParagraphChars));

      final result = splitIntoPlayableParagraphs(longLine);

      expect(result.length, greaterThan(1));
      for (final chunk in result) {
        expect(chunk.length, lessThanOrEqualTo(kMaxParagraphChars));
      }
      // لا فقدان محتوى — إعادة التجميع (بمسافة واحدة) يجب أن يحوي نفس الكلمات.
      expect(result.join(' ').replaceAll(RegExp(r'\s+'), ' '), contains('الحمد لله رب العالمين'));
    });

    test('long line with no punctuation still splits, not sent whole', () {
      final noPunctuation = 'كلمة' * 200; // بلا أي علامة ترقيم إطلاقًا
      final result = splitIntoPlayableParagraphs(noPunctuation);
      expect(result.length, greaterThan(1));
      for (final chunk in result) {
        // +1: فاصلة الوقفة المُضافة تلقائيًا لمقطع بلا ترقيم قد تتجاوز الحد
        // بحرف واحد فقط — هامش مقبول (الحد أصلًا تقريبي لأغراض زمن الاستجابة،
        // لا قيد تقني صارم).
        expect(chunk.length, lessThanOrEqualTo(kMaxParagraphChars + 1));
      }
    });

    test('long line with words but no punctuation splits at word boundaries — no word is cut in half', () {
      // خلل حقيقي أبلغ عنه إسماعيل على جهازه الحقيقي (2026-09-18): "الصوت
      // يبلع بعض الأحرف" — سببه قصّ حرفي صارم كان يقع أحيانًا في منتصف
      // كلمة، وكل قطعة تُولَّد كاستدعاء TTS مستقلّ فتخرج مبتورة الصوت.
      final words = List.generate(100, (i) => 'كلمة$i');
      final longLine = words.join(' ');
      expect(longLine.length, greaterThan(kMaxParagraphChars));

      final result = splitIntoPlayableParagraphs(longLine);

      expect(result.length, greaterThan(1));
      // إزالة فاصلة الوقفة المُضافة تلقائيًا لكل مقطع قبل مقارنة الكلمات —
      // هذا الاختبار يتحقّق فقط من سلامة تقسيم الكلمات، لا من الترقيم.
      final reconstructedWords = result
          .map((chunk) => chunk.endsWith('،') ? chunk.substring(0, chunk.length - 1) : chunk)
          .expand((chunk) => chunk.split(' '))
          .toList();
      expect(reconstructedWords, words);
    });

    test('short chunks are not dropped by trimming', () {
      final result = splitIntoPlayableParagraphs('- أ -');
      expect(result, ['- أ -،']);
    });
  });

  group('Arabic PDF text («مكتبتي» listening)', () {
    test('presentation forms become base letters', () {
      // «العلم» as a PDF stores it: initial alef, lam, medial ain, lam, final meem.
      const pdf = 'ﺍﻟﻌﻠﻢ';
      expect(normalizeArabicPresentationForms(pdf), 'العلم');
      expect(normalizeArabicPresentationForms('ﻻ'), 'لا'); // lam-alef ligature
      expect(normalizeArabicPresentationForms('العلم'), 'العلم'); // untouched
    });

    test('a line stored in visual order is put back, digits kept', () {
      const mirrored = 'ملعلا بلط يف باتكلا 12 ةحفص';
      expect(fixVisualOrderArabic(mirrored), 'صفحة 12 الكتاب في طلب العلم');
      // Ordinary text is left alone.
      const normal = 'العلم قبل القول والعمل';
      expect(fixVisualOrderArabic(normal), normal);
    });

    test('allow-list: nothing outside letters, digits and pause marks reaches the engine', () {
      final out = splitIntoPlayableParagraphs('قال ★ العلم ☼ نور ¶ § ™ والجهل ظلام').join();
      expect(out, isNot(matches(RegExp(r'[★☼¶§™]'))));
      expect(out, contains('العلم'));
      expect(out, contains('نور'));
    });

    test('a whole PDF line in presentation forms comes out readable', () {
      const pdf = 'ﺍﻟﻌﻠﻢ ﻧﻮﺭ';
      expect(splitIntoPlayableParagraphs(pdf), ['العلم نور،']);
    });
  });
}

