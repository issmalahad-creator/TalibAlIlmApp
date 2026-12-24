/// الواجهة الموحَّدة التي تجعل أي نظام كتب "قابلًا للاستماع" — طبقة الصوت لا
/// تتعامل مع تراث أو مكتبتي مباشرة، فقط مع هذا العقد.
/// `docs/audio-reader/TEXT_SOURCE_ADAPTERS.md` §1.
library;

import 'arabic_presentation_forms.dart';
import 'quran_verse_matcher.dart';

abstract class ReadableTextSource {
  /// مثال: 'turath:137' أو 'library:bookKey'. مفتاح فريد يدخل في مفتاح
  /// التخزين المؤقت المستقبلي (§2 من نفس الملف).
  String get sourceId;

  /// لعرضه في واجهة القارئ الصوتي (لم تُبنَ بعد — المرحلة 4).
  String get title;

  /// نص الوحدة (صفحة عادةً) مجزَّأ لفقرات جاهزة للتوليد فقرة فقرة.
  Future<List<String>> paragraphsForUnit(int unitIndex);

  /// عدد الصفحات/الوحدات الكلي في هذا الكتاب.
  Future<int> get totalUnits;

  /// يُقرَأ من مصدر التتبّع الأصلي لهذا النظام — لا جدول جديد.
  Future<int?> get lastReadUnit;

  /// يُكتَب لنفس مصدر التتبّع الأصلي لهذا النظام.
  Future<void> saveLastListenedUnit(int unitIndex);

  /// Frees what the source holds (a PDFium document for «مكتبتي») when the
  /// listening sheet closes — native memory the Dart GC does not see.
  Future<void> close();
}

final RegExp _speakableContentPattern = RegExp(r'[\p{L}\p{N}]', unicode: true);

/// سطر بلا أي حرف أو رقم إطلاقًا — فراغ تعبئة شائع في كتب التمارين/الأسئلة
/// (مثال: "_________" مكان إجابة متروكة) لا معنى لقراءته صوتيًا، بل هو
/// خطر فعليًا: **ثامن كراش حقيقي وُجِد** (2026-09-19) عبر طباعة النص
/// الفعلي المُرسَل للتوليد (لا تخمين): الفقرة "_________،" (تسع شرطات
/// سفلية ثم فاصلة الوقفة التلقائية أدناه) أسقطت التطبيق — الشرطة السفلية
/// مستثناة عمدًا من [_isolatedAsciiPunctuationPattern] (استخدام عنونة
/// عربي مشروع)، فتبقى فاصلة الوقفة "،" **الكلمة الوحيدة فعليًا** في
/// الفقرة من منظور espeak-ng (كل ما حولها رموز لا حروف)، فتُسقِط نفس خلل
/// `TranslateWord` (عنوان عطل صغير `0x92`) رغم أنها عربية لا لاتينية. لا
/// إصلاح ممكن على مستوى الرمز المعزول نفسه هنا (فاصلة الوقفة ضرورية لكل
/// فقرة أخرى) — الإصلاح الجذري إسقاط الفقرة كاملةً قبل إضافة الوقفة، بما
/// أنه لا يوجد فيها أي شيء فعلي لنطقه أصلًا.
bool _hasSpeakableContent(String line) => _speakableContentPattern.hasMatch(line);

/// حد أقصى تقريبي لطول الفقرة الواحدة المُرسَلة للتوليد — فقرة أطول تُقسَّم
/// عند حدود الجمل (§4 من AUDIO_100_ROADMAP.md: فقرات أقصر = زمن انتظار أول
/// صوت أقلّ، ومدة أقصر لاستدعاء `generate()` المتزامن داخل العزلة الخلفية).
///
/// خُفِّض من 280 إلى 130 (2026-09-19) بعد قياس فعلي حي على الجهاز: توليد
/// فقرة 280 حرفًا استغرق حتى 26 ثانية (~100-130ms/حرف على هذا الجهاز) —
/// توقف محسوس فعليًا بين الفقرات لأن التوليد أبطأ تقريبًا من سرعة القراءة
/// الطبيعية، لا مجرد سوء توقيت في التحميل المسبق. خفض الحد إلى النصف
/// تقريبًا يخفّض أسوأ توقف محتمل للنصف (~13 ثانية) دون أي مساس ببنية
/// العزلة/التشغيل نفسها — تغيير رقم واحد فقط، قابل للتراجع فورًا. الحل
/// الجذري الحقيقي (تشغيل الصوت أولًا بأول أثناء التوليد، لا بعد اكتماله)
/// مؤجَّل عمدًا لمشروع منفصل مخصَّص (انظر tag `golden-stable-2026-09-19`)
/// لأنه يغيّر بنية التشغيل والعزلة نفسها، لا مجرد رقم.
const int kMaxParagraphChars = 130;

/// يُقسِّم نصًا خامًا (صفحة/وحدة) إلى فقرات قابلة للتوليد: أولًا عند أسطر
/// فارغة (بنية الفقرات الطبيعية للنص)، ثم أي فقرة أطول من [kMaxParagraphChars]
/// تُقسَّم إضافيًا عند علامات نهاية الجملة العربية بدل إرسالها كاملة لاستدعاء
/// توليد واحد طويل. مشترك بين كل منفِّذي `ReadableTextSource` — منطق تقسيم
/// واحد، لا تكرار لكل مصدر.
///
/// Every source passes [quran], so verses are left out whether or not the
/// book marks them; without it only the marked ones are.
List<String> splitIntoPlayableParagraphs(String normalizedText, {QuranVerseMatcher? quran}) {
  if (normalizedText.isEmpty) return const [];

  final logical = _stripBidiFormatChars(normalizedText);
  var text = _expandHonorificLigatures(replaceQuotedQuranVerses(logical, quran: quran));
  final readable = fixVisualOrderArabic(normalizeArabicPresentationForms(text));
  // Some PDFs store letters as shapes, or lines back to front: their verses
  // can only be recognised once that is undone.
  text = readable == text ? text : replaceQuotedQuranVerses(readable, quran: quran);

  final sanitized = _stripTtsUnsafeMarks(
    _stripIsolatedAsciiPunctuationTokens(
      _neutralizeLeadingDecimalPoint(
        _replaceForwardSlash(
          keepTtsSafeChars(
            normalizeArabicLetterVariants(text),
          ),
        ),
      ),
    ),
  );
  final lines = reflowWrappedLines(sanitized)
      .split('\n')
      .map((p) => p.trim())
      .where((p) => p.isNotEmpty && _hasSpeakableContent(p));

  final result = <String>[];
  for (final line in lines) {
    if (line.length <= kMaxParagraphChars) {
      result.add(_ensureTrailingPause(line));
      continue;
    }
    result.addAll(_splitLongLine(line));
  }
  return result;
}

/// What the reader says in place of a Quran verse quoted inside a book.
const String kQuotedVerseSpoken = 'آيةٌ كريمة';

/// A verse quoted inside a book, between the ornate brackets ﴿ ﴾ or, as many
/// heritage books mark them, between { }. Up to 1500 characters, so a stray
/// bracket can't swallow a whole page.
final RegExp _quotedVersePattern = RegExp(r'﴿[^﴿﴾]{0,1500}﴾|\{[^{}]{0,1500}\}');

/// An opening ﴿ whose closing bracket never comes (page cut, OCR loss): the
/// rest of that line is taken as the verse.
final RegExp _openVerseToLineEnd = RegExp(r'﴿[^\n]*');

final RegExp _letter = RegExp(r'\p{L}', unicode: true);

/// Esmel's rule: the computer voice never recites the Quran. Before
/// 2026-12-23 the book reader only dropped the ﴿ ﴾ brackets and read the
/// verse between them aloud (found on the Lenovo, in a heritage book). Each
/// quoted verse is now spoken as «آيةٌ كريمة», and the student reads or
/// listens to it from a real reciter in the Mushaf.
///
/// The brackets alone are not enough: of 150 real heritage pages, about 45
/// print verses in quotation marks, in round brackets or with no mark at all,
/// and some begin with the end of a verse from the page before. So [quran]
/// compares the words themselves with the Quran.
String replaceQuotedQuranVerses(String text, {QuranVerseMatcher? quran}) {
  final closed = <VerseSpan>[
    for (final m in _quotedVersePattern.allMatches(text)) (start: m.start, end: m.end),
  ];
  bool covered(int i) => closed.any((s) => s.start <= i && i < s.end);
  final open = [
    for (final m in _openVerseToLineEnd.allMatches(text))
      if (!covered(m.start)) (start: m.start, end: m.end),
  ];
  final spans = [...closed, ...open];

  if (quran != null) {
    // The first closing bracket with no opening one ends a verse that began
    // on the page before.
    final close = text.indexOf(RegExp('[﴾}]'));
    if (close != -1 && !covered(close)) {
      final start = quran.tailStart(text, close);
      if (start != null) spans.add((start: start, end: close + 1));
    }
    // Between the marked verses. A bracket that is never closed may hold a
    // verse longer than its line, so the search starts again from there.
    void search(int from, int to, {bool startsWithVerse = false}) {
      for (final s in quran.find(text.substring(from, to), startsWithVerse: startsWithVerse)) {
        spans.add((start: from + s.start, end: from + s.end));
      }
    }

    final stops = [...closed, for (final o in open) (start: o.start, end: o.start)]
      ..sort((a, b) => a.start.compareTo(b.start));
    var from = 0;
    var afterOpen = false;
    for (final s in stops) {
      search(from, s.start, startsWithVerse: afterOpen);
      from = s.end;
      afterOpen = s.end == s.start;
    }
    search(from, text.length, startsWithVerse: afterOpen);
  }
  if (spans.isEmpty) return text.replaceAll('﴾', '');

  spans.sort((a, b) => a.start.compareTo(b.start));
  final out = StringBuffer();
  var end = 0;
  for (final s in spans) {
    if (s.end <= end) continue;
    // Verse after verse, with only a number or a bracket between: said once.
    final between = s.start > end ? text.substring(end, s.start) : '';
    if (end == 0 || _letter.hasMatch(between)) {
      out.write('$between $kQuotedVerseSpoken ');
    }
    end = s.end;
  }
  out.write(text.substring(end));
  return out.toString().replaceAll('﴾', '');
}

/// رموز تحكّم اتجاه ثنائي (bidi) غير مرئية إطلاقًا — مثل LRM (U+200E) وRLM
/// (U+200F) — شائعة في نصوص PDF/عناوين كتب مؤلَّفة بأدوات تُدرِجها تلقائيًا
/// لضبط اتجاه العرض بين عربي ولاتيني. **حادي عشر كراش حقيقي** (2026-09-19)،
/// أثبت بتسجيل النص الفعلي المُرسَل للتوليد، لا تخمينًا: "العنوان: البداية
/// والنهاية ‎١١١١‏،" (عنوان كتاب من صفحة بيانات كتاب مصوَّر جديد) — أرقام
/// هندية عربية محاطة بعلامتَي LRM/RLM غير مرئيتين — عنوان عطل عشوائي ضخم
/// (نفس فئة خلل "/" مع الأرقام الهندية العربية وخلل الرموز التوافقية `ﷺ`،
/// لا فئة القاموس الصغيرة). تُحذَف هذه الرموز **أولًا قبل أي معالجة أخرى**
/// في الأنبوب — لا قيمة صوتية لها (غير مرئية أصلًا)، ووجودها بين حرفين/
/// رقمين قد يُخفي "عزلة" فعلية عن كل الفحوص اللاحقة في هذا الملف لو بقيت
/// (كما حدث هنا تمامًا: الأرقام لم تُعتبَر "معزولة" لأن حرفًا حقيقيًا
/// يسبقها ظاهريًا، بينما LRM/RLM بينهما وبين الحرف فعليًا).
final RegExp _bidiFormatCharsPattern = RegExp(r'\p{Cf}', unicode: true);

String _stripBidiFormatChars(String text) {
  if (!_bidiFormatCharsPattern.hasMatch(text)) return text;
  return text.replaceAll(_bidiFormatCharsPattern, '');
}

/// علامات اقتباس/قوسين زخرفية لا قيمة صوتية لها — TTS لا يحتاج نطقها أصلًا.
/// حين تصبح "كلمة" معزولة بمسافات على الجانبين (نمط شائع جدًا في كتب
/// التراث حول مصطلح مُقتبَس، مثل اسم "السنة") تُسقِط خلل حقيقي في محرك
/// قاموس espeak-ng (`LookupDict2`) — عنوان عطل ثابت `0x87` تكرّر عبر عدة
/// نصوص حقيقية مختلفة تمامًا، وُجِد بالتشخيص الفعلي
/// (`.claude/skills/native-crash-diagnosis`)، وليس مرتبطًا بترميز HTML كما
/// ظُنَّ أولًا (ذاك كان يُنتِج نفس النمط: علامة اقتباس معزولة). تُحذَف
/// كليًا (لا تُستبدَل بمسافة) — النص المعروض للقارئ في الشاشة لا يتأثر،
/// هذا التنظيف مخصَّص لمسار TTS فقط (`normalizePageText` المُستخدَم للعرض
/// منفصل تمامًا).
///
/// **رابع عشر كراش حقيقي** (2026-09-19)، أثبت بتسجيل النص الفعلي: قوسا
/// الاقتباس القرآني الزخرفيان "﴿" (U+FD3E) و"﴾" (U+FD3F) — يحيطان بآية
/// قرآنية ("قال الله تعالى: ﴿قُلْ إِنْ كُنْتُمْ تُحِبُّونَ اللَّهَ...")
/// — عنوان عطل عشوائي ضخم، **نفس فئة خلل الرموز التوافقية `ﷺ`** (لا
/// إدخال في جدول أصوات espeak-ng)، لا فئة القاموس الصغيرة لعلامات
/// الاقتباس أعلاه. أُضيفا هنا رغم اختلاف فئة العطل لأن المعالجة الصحيحة
/// واحدة: حذف كلي غير مشروط بالعزلة — زخرفة بصرية بحتة تُحيط بالآية، لا
/// قيمة صوتية لها إطلاقًا، خلافًا لرموز الألقاب الدينية في
/// [_honorificLigatures] التي تُستبدَل بعبارة منطوقة لأنها تحمل معنًى.
const _ttsUnsafeMarks = ['"', '“', '”', '«', '»', '[', ']', '﴿', '﴾'];

/// علامات ترقيم لاتينية (ASCII) — على الأرجح آثار OCR/تحويل نص — تُسقِط
/// نفس خلل espeak-ng حين تظهر **معزولة** كـ"كلمة" مستقلة. خلافًا لعلامات
/// الاقتباس/الأقواس في [_ttsUnsafeMarks] — هذه لا تُحذَف أينما وُجِدت، بل
/// فقط حين تكون معزولة، لأن بعضها له معنى حقيقي متّصل بكلمة أو رقم (مثل
/// "3.5" أو "well-known") لا يجب المساس به.
///
// لا '-'/'_' هنا عمدًا: شرطة معزولة نمط عنونة/تعداد عربي مشروع وحقيقي
// (مثال: "- أ -" كعنوان فرعي مرقَّم بحرف) — لا دليل تعطّل عليها.
///
/// **تصحيح جذري (2026-09-19)، محاولتان حقيقيتان**: (١) فاصلة لاتينية `,`
/// معزولة **بمسافات ASCII** أسقطت التطبيق أول مرة (عنوان عطل `0x2f`) —
/// أُصلِحت بتقسيم كل سطر على المسافة وإسقاط أي "كلمة" تتكوّن بالكامل من
/// هذه الرموز. (٢) نفس الخلل تكرّر (عنوان عطل `0x93`) رغم ذلك الإصلاح:
/// الفاصلة هذه المرة لم تكن محاطة بمسافة ASCII، بل ملاصقة لرمز ترقيم آخر
/// (عربي على الأرجح) — فتخطّاها التقسيم بالمسافة بالكامل رغم كونها
/// "معزولة" فعليًا من منظور espeak-ng، الذي يعتبر أي رمز غير حرفي (عربيًا
/// كان أم لاتينيًا) حدًّا لكلمة، لا المسافة ASCII تحديدًا. التعريف
/// الصحيح إذن: أي رمز من هذه المجموعة غير ملاصق لحرف/رقم (بأي لغة، عبر
/// `\p{L}`/`\p{N}`) على أي من الجانبين، بغضّ النظر عمّا يجاوره تحديدًا.
/// Lookaround بحرف واحد ثابت الطول على كل جانب لا خطر تراجع
/// (backtracking) منه حتى على صفحات OCR طويلة.
///
/// لا '/' هنا — انظر [_replaceForwardSlash]: أُخرِجَت من هذه المجموعة
/// لأن "العزلة" وحدها ثبت أنها معيار غير كافٍ لها تحديدًا (دليل مباشر:
/// انظر تعليق تلك الدالة).
///
/// **ثالث عشر كراش حقيقي** (2026-09-19)، أثبت عبر طباعة espeak نفسها
/// (`word_start=[– كما يقول الشهرستاني ]`): شرطة إنجليزية طويلة "–" (EN
/// DASH، U+2013 — رمز طباعي **مختلف تمامًا** عن الشرطة العادية '-'
/// المستثناة أعلاه) معزولة بمسافات، استُخدِمت هنا كفاصلة اعتراضية أسلوبية
/// («وكان – كما يقول الشهرستاني – ...») لا كعلامة عنونة/تعداد عربي — عنوان
/// عطل صغير (نفس فئة القاموس). أُضيفت هي وشقيقتها EM DASH (U+2014، نفس
/// الاستخدام الاعتراضي شائع) هنا، لا إلى استثناء '-'/'_' أعلاه: ذاك
/// الاستثناء خاص بالشرطة القصيرة ASCII ('-') لاستخدامها المشروع كعنونة
/// عربية، لا ينطبق على هذين الرمزين الطباعيين المختلفين تمامًا شكلًا
/// واستخدامًا.
final RegExp _isolatedAsciiPunctuationPattern = RegExp(
  r'(?<![\p{L}\p{N}])[,.;:!?(){}<>=*\\|~^+–—](?![\p{L}\p{N}])',
  unicode: true,
);
final RegExp _repeatedSpaces = RegExp(' {2,}');

String _stripIsolatedAsciiPunctuationTokens(String text) {
  if (!_isolatedAsciiPunctuationPattern.hasMatch(text)) return text;
  return text.replaceAll(_isolatedAsciiPunctuationPattern, '').replaceAll(_repeatedSpaces, ' ');
}

/// نقطة عشرية "تفتتح" رقمًا بلا جزء صحيح قبلها (مثل ".5778145") — نمط
/// شائع في نصوص OCR لصفحات معلومات الناشر (أرقام هواتف/فاكس مقطوعة
/// الصياغة). **ثاني عشر كراش حقيقي** (2026-09-19)، أثبت عبر طباعة espeak
/// نفسها (`word_start=[.5778145 ]`) — النقطة تبدأ "كلمة" كاملة من منظور
/// espeak بلا أي رقم قبلها إطلاقًا، خلافًا لعشرية حقيقية مثل "3.5" (رقم
/// على الجانبين، آمنة ومحفوظة). عنوان عطل عشوائي ضخم — نفس فئة خلل "/"
/// مع الأرقام وخلل رموز الاتجاه، لا فئة القاموس الصغيرة. لا مساس بنقطة
/// نهاية جملة عادية (حرف قبلها، لا شيء بعدها) — تلك آمنة تمامًا وشائعة
/// جدًا؛ فقط حين تكون النقطة بلا رقم قبلها ويليها رقم مباشرة تُستبدَل
/// بمسافة.
final RegExp _leadingDecimalPointPattern = RegExp(r'(?<![\p{N}])\.(?=[\p{N}])', unicode: true);

String _neutralizeLeadingDecimalPoint(String text) {
  if (!text.contains('.')) return text;
  return text.replaceAll(_leadingDecimalPointPattern, ' ').replaceAll(_repeatedSpaces, ' ');
}

/// الشرطة المائلة "/" — شائعة كفاصل في مراجع الحواشي (رقم الجزء/الصفحة،
/// مثل "٢/٦٤٥") — تُستبدَل دائمًا بمسافة، **بصرف النظر عن عزلتها**، خلافًا
/// لبقية [_isolatedAsciiPunctuationPattern]. دليلان حقيقيان مختلفان تمامًا
/// (2026-09-19)، كلاهما عبر تسجيل النص الفعلي المُرسَل فعلًا: (١) "2 / 645
/// 647" (أرقام لاتينية معزولة **بمسافات** — كان يجب أن يُسقِطها فحص العزلة
/// أعلاه، ومع ذلك أسقطت كراشًا بعنوان عطل صغير 0x30؛ الأرجح تلوّث حالة
/// espeak-ng الداخلية من رمز آخر أسبق في نفس الفقرة، لا فشل في هذا الفحص
/// نفسه). (٢) "٢/٦٤٥" (أرقام **هندية عربية** ملاصقة لها مباشرة بلا مسافات
/// — عنوان عطل عشوائي ضخم، **نفس فئة خلل الرموز التوافقية `ﷺ`** تمامًا لا
/// فئة القاموس الصغيرة؛ الأرجح أن معالجة الأرقام الداخلية في هذا الإصدار
/// من espeak-ng تفترض مدى ASCII الرقمي ولا تتعرّف على الأرقام الهندية
/// العربية بجانب "/"). الدليلان معًا يثبتان أن "/" غير آمنة إطلاقًا في هذا
/// النص المرجعي الكثيف بالحواشي، بصرف النظر عن نوع الأرقام حولها أو وجود
/// مسافات — ولا قيمة مسموعة حقيقية لها لمستمع أصلًا (فاصل حاشية مرجعية،
/// لا معنى نحويًا). استبدال بمسافة، لا حذف صرف، لتفادي التصاق رقمين في
/// رقم واحد مضلِّل (مثل "٢٦٤٥" بدل "٢" و"٦٤٥" منفصلين).
String _replaceForwardSlash(String text) {
  if (!text.contains('/')) return text;
  return text.replaceAll('/', ' ').replaceAll(_repeatedSpaces, ' ');
}

/// رموز تشكيلية (ligatures) بحرف واحد لألقاب/عبارات دينية شائعة — لا علاقة
/// لها بخلل قاموس espeak-ng السابق (نمط عطل مختلف تمامًا: عنوان عشوائي ضخم
/// لا `0x87` الصغير المتكرر). حالتان حقيقيتان مختلفتان وُجِدتا 2026-09-19
/// بنفس الآلية بالضبط: «ﷺ» بعد اسم النبي ﷺ، ثم «﵀» بعد اسم الشيخ ابن باز
/// رحمه الله في ترجمة مؤلف — على الأرجح لا يملك جدول تحويل الأصوات في
/// espeak-ng إدخالًا لكتلة Unicode "Arabic Presentation Forms-A" التوافقية
/// هذه إطلاقًا. بما أن هذا نمط متكرر (تراجم علماء تحوي أدعية مشابهة كثيرة)
/// أُضيفت المجموعة الشائعة كاملة استباقًا لا فقط الحالتين المُكتشَفتين.
/// تُستبدَل بالعبارة الكاملة المنطوقة، لا تُحذَف — حذفها يُسقِط معنًى
/// مقصودًا (الصلاة على النبي، الترحّم، إلخ)، لا مجرد زخرفة كعلامات الاقتباس.
const _honorificLigatures = {
  'ﷺ': ' صلى الله عليه وسلم ', // U+FDFA
  'ﷻ': ' جل جلاله ', // U+FDFB
  '﷽': ' بسم الله الرحمن الرحيم ', // U+FDFD
  'ﷲ': ' الله ', // U+FDF2
  'ﷳ': ' أكبر ', // U+FDF3 (أكبر)
  'ﷴ': ' محمد ', // U+FDF4
  'ﷵ': ' صلعم ', // U+FDF5 (اختصار الصلاة والسلام)
  'ﷶ': ' رسول ', // U+FDF6
  'ﷷ': ' عليه ', // U+FDF7
  'ﷸ': ' وسلم ', // U+FDF8
  'ﷹ': ' صلى ', // U+FDF9
  // من هنا: المعنى من اسم الرمز الرسمي في Unicode — القائمة السابقة كانت
  // مُزاحة (﵁ «رضي الله عنه» كان يُقرأ «رحمها الله»).
  '﵀': ' رحمه الله ', // U+FD40
  '﵁': ' رضي الله عنه ', // U+FD41
  '﵂': ' رضي الله عنها ', // U+FD42
  '﵃': ' رضي الله عنهم ', // U+FD43
  '﵄': ' رضي الله عنهما ', // U+FD44
  '﵅': ' رضي الله عنهن ', // U+FD45
  '﵆': ' صلى الله عليه وآله ', // U+FD46
  '﵇': ' عليه السلام ', // U+FD47
  '﵈': ' عليهم السلام ', // U+FD48
  '﵉': ' عليهما السلام ', // U+FD49
  '﵊': ' عليه الصلاة والسلام ', // U+FD4A
  '﵋': ' قدس سره ', // U+FD4B
  '﵌': ' صلى الله عليه وآله وسلم ', // U+FD4C
  '﵍': ' عليها السلام ', // U+FD4D
  '﵎': ' تبارك وتعالى ', // U+FD4E
  '﵏': ' رحمهم الله ', // U+FD4F
  '﷏': ' سلامه علينا ', // U+FDCF
  '﷾': ' سبحانه وتعالى ', // U+FDFE
  '﷿': ' عز وجل ', // U+FDFF
};

String _expandHonorificLigatures(String text) {
  if (!_honorificLigatures.keys.any(text.contains)) return text;
  var s = text;
  _honorificLigatures.forEach((ligature, expansion) {
    s = s.replaceAll(ligature, expansion);
  });
  return s;
}

String _stripTtsUnsafeMarks(String text) {
  var s = text;
  for (final mark in _ttsUnsafeMarks) {
    s = s.replaceAll(mark, '');
  }
  while (s.contains('  ')) {
    s = s.replaceAll('  ', ' ');
  }
  return s;
}

/// علامات ترقيم يعتمد عليها Piper/VITS فعليًا لتوليد وقفة طبيعية في نهاية
/// المقطع — بحث حقيقي (GitHub rhasspy/piper #349: نص بلا نقطة نهاية يُقرأ
/// كجملة واحدة متصلة بلا وقفة). أي مقطع يُرسَل للتوليد بلا إحداها ينتهي
/// صوتيًا بشكل مفاجئ/مبتور، قد يُسمَع كـ"ابتلاع" آخر كلمة رغم أن النموذج
/// نطقها كاملة فعليًا — المشكلة في غياب الوقفة بعدها لا في النطق نفسه.
// لا '"'/'"'/'»' هنا — [_stripTtsUnsafeMarks] يحذفها قبل وصول أي سطر إلى
// هذا الفحص، فلن تكون آخر حرف في نص وصل إلى هنا أبدًا.
const _terminalPunctuation = ['.', '،', '؛', '!', '؟', ':', ')'];

/// يضيف فاصلة عربية "،" لأي مقطع لا ينتهي أصلًا بعلامة ترقيم معروفة —
/// يحدث هذا حين يُقطَع مقطع في منتصف جملة أطول (المسار الاحتياطي في
/// [_splitLongLine]، أو حتى فقرة مصدر لا تنتهي بترقيم أصلًا). فاصلة لا نقطة
/// لأن المقطع فعليًا "يستمر" (ليس نهاية جملة حقيقية) — إشارة صوتية ونصية
/// صحيحة دلاليًا، لا مجرد حيلة تقنية.
String _ensureTrailingPause(String text) {
  if (text.isEmpty) return text;
  if (_terminalPunctuation.contains(text[text.length - 1])) return text;
  return '$text،';
}

/// يُقسِّم سطرًا طويلًا عند أول علامة نهاية جملة بعد تجاوز الحد، لا عند حد
/// حرفي صارم — يحافظ على جمل كاملة صالحة للنطق، لا قطعًا عشوائيًا في المنتصف.
List<String> _splitLongLine(String line) {
  final chunks = <String>[];
  var start = 0;

  while (start < line.length) {
    if (line.length - start <= kMaxParagraphChars) {
      chunks.add(_ensureTrailingPause(line.substring(start).trim()));
      break;
    }

    var cut = _bestCut(line, start);
    // لا علامة نهاية جملة مناسبة ضمن النطاق؟ قصّ عند آخر مسافة قبل الحد
    // الأقصى بدل قصّ حرفي صارم قد يقع في منتصف كلمة — كل قطعة تُولَّد
    // كاستدعاء TTS مستقلّ، فقصّ كلمة نصفين يُنتِج "ابتلاع حروف" حقيقي عند
    // حدود القطع (النموذج لا يملك بقية أصوات الكلمة، خلل حقيقي أبلغ عنه
    // إسماعيل على جهازه الحقيقي 2026-09-18). لا مسافة قريبة كافية؟ اقصّ عند
    // الحد نفسه فقط كملاذ أخير (كلمة واحدة أطول من الحد بأكمله — نادر جدًا).
    if (cut == -1) {
      final limit = start + kMaxParagraphChars;
      final lastSpace = line.lastIndexOf(' ', limit);
      cut = (lastSpace > start) ? lastSpace : limit;
    }

    chunks.add(_ensureTrailingPause(line.substring(start, cut).trim()));
    start = cut;
  }

  return chunks.where((c) => c.isNotEmpty).toList();
}

/// Where to end the next chunk of a long line (2026-12-17, «القراءة سلسة»).
/// The old rule took the EARLIEST comma after the half-way mark, so a
/// sentence was often cut at a weak comma while a full stop sat a few words
/// later — the voice then dropped its pitch mid-sentence. Now, inside the
/// window (start + 35% of the limit … start + limit), the LAST strong stop
/// (. ! ؟ ? ؛ :) wins, then the last comma (، ,). -1 = none → caller cuts at
/// the last space.
int _bestCut(String line, int start) {
  final from = start + (kMaxParagraphChars * 0.35).round();
  final to = start + kMaxParagraphChars; // the ender itself must sit before this
  int lastOf(List<String> marks) {
    var best = -1;
    for (final m in marks) {
      final idx = line.lastIndexOf('$m ', to - 1);
      if (idx >= from && idx > best) best = idx;
    }
    return best == -1 ? -1 : best + 2;
  }

  final strong = lastOf(const ['.', '!', '؟', '?', '؛', ':']);
  if (strong != -1) return strong;
  return lastOf(const ['،', ',']);
}

/// Printed books (PDF text in «مكتبتي», OCR pages) break every sentence at
/// the edge of the page: one sentence comes out as three or four short
/// "lines". Each line used to become its own voice chunk with a forced
/// pause — the reading sounded choppy, a breath every few words. This joins
/// the lines of one printed paragraph back into running text before
/// chunking (2026-12-17).
///
/// Only inside a block of 3+ lines (blank lines separate blocks) whose
/// widest line looks like a printed line (30–110 characters — real
/// paragraphs in «تراث» are longer and stay as they are). A line is joined
/// to the next when it is nearly full (≥ 60% of the widest) and does not
/// already end a sentence. Short lines — headings, the last line of a
/// paragraph — keep their break.
String reflowWrappedLines(String text) {
  if (!text.contains('\n')) return text;
  final out = <String>[];
  var block = <String>[];

  void flush() {
    if (block.isEmpty) return;
    out.addAll(_reflowBlock(block));
    block = <String>[];
  }

  for (final raw in text.split('\n')) {
    if (raw.trim().isEmpty) {
      flush();
      out.add('');
    } else {
      block.add(raw.trim());
    }
  }
  flush();
  return out.join('\n');
}

const _sentenceEndings = ['.', '!', '؟', '?', '؛', ':'];

List<String> _reflowBlock(List<String> lines) {
  if (lines.length < 3) return lines;
  final widest = lines.map((l) => l.length).reduce((a, b) => a > b ? a : b);
  if (widest < 30 || widest > 110) return lines;
  final joinAt = widest * 0.6;
  final result = <String>[];
  var current = lines.first;
  for (var i = 1; i < lines.length; i++) {
    final prevLine = lines[i - 1];
    final next = lines[i];
    final endsSentence = _sentenceEndings.any(prevLine.endsWith);
    if (prevLine.length >= joinAt && !endsSentence && _hasSpeakableContent(next)) {
      current = '$current $next';
    } else {
      result.add(current);
      current = next;
    }
  }
  result.add(current);
  return result;
}

/// Letters and marks the voice knows under another code point. Before
/// 2026-12-17 [keepTtsSafeChars] turned each of them into a SPACE — inside
/// the word: «الـعـلـم» (tatweel) was read as five broken pieces, «ٱلرَّحْمَٰنِ»
/// (Quranic alef wasla) lost its first letter, Persian/Urdu ی ک were dropped,
/// and Quranic pause signs (ۚ ۖ ۗ) split words. Now: tatweel and Quranic
/// annotation signs are removed (no sound of their own), letter variants are
/// mapped to the standard Arabic letter, and a separate hamza/madda mark is
/// joined to its letter.
String normalizeArabicLetterVariants(String text) {
  if (!_letterVariantsPattern.hasMatch(text)) return text;
  final t = text
      .replaceAll('\u0627\u0654', '\u0623') // alef + hamza above → أ
      .replaceAll('\u0627\u0655', '\u0625') // alef + hamza below → إ
      .replaceAll('\u0627\u0653', '\u0622') // alef + madda → آ
      .replaceAll('\u0648\u0654', '\u0624') // waw + hamza → ؤ
      .replaceAll('\u064A\u0654', '\u0626') // ya + hamza → ئ
      .replaceAll('\u0649\u0654', '\u0626') // alef maqsura + hamza → ئ
      .replaceAll('\u0627\u0674', '\u0623'); // alef + high hamza → أ
  final b = StringBuffer();
  for (final r in t.runes) {
    final mapped = _letterVariantMap[r];
    if (mapped != null) {
      b.write(mapped);
    } else if (r == 0x0640 || (r >= 0x0653 && r <= 0x065F) || (r >= 0x06D6 && r <= 0x06ED)) {
      // tatweel, leftover combining marks, Quranic annotation signs: no sound.
    } else {
      b.writeCharCode(r);
    }
  }
  return b.toString();
}

final RegExp _letterVariantsPattern = RegExp('[\u0640\u0653-\u065F\u0671-\u0673\u0674\u06A9\u06AA\u06AF\u06C0-\u06C3\u06CC\u06D0\u06D2\u06D5-\u06ED\u06F0-\u06F9]');

const Map<int, String> _letterVariantMap = {
  0x0671: 'ا', // ٱ alef wasla
  0x0672: 'أ',
  0x0673: 'إ',
  0x0674: 'ء',
  0x06A9: 'ك', // ک
  0x06AA: 'ك',
  0x06AF: 'ك', // گ (closest letter the voice has)
  0x06C0: 'ه', // ۀ
  0x06C1: 'ه', // ہ
  0x06C2: 'ه',
  0x06C3: 'ة',
  0x06CC: 'ي', // ی
  0x06D0: 'ي',
  0x06D2: 'ي', // ے
  0x06D5: 'ه', // ە
  // Persian/Urdu digits → Arabic-Indic digits the voice reads.
  0x06F0: '٠', 0x06F1: '١', 0x06F2: '٢', 0x06F3: '٣', 0x06F4: '٤',
  0x06F5: '٥', 0x06F6: '٦', 0x06F7: '٧', 0x06F8: '٨', 0x06F9: '٩',
};

/// Arabic PDFs (book scans with a text layer, «مكتبتي») often store each
/// joined glyph as a Presentation Form (FB50–FDFF / FE70–FEFF) instead of the
/// base letter. espeak-ng/Piper know only base letters: left as is they are
/// read as noise («الاستماع متلخبط») or reach the same native crash class
/// as the other marks this file strips. Mapped from Unicode NFKC
/// ([kArabicPresentationForms], generated — never hand-typed).
String normalizeArabicPresentationForms(String text) {
  if (!text.runes.any((r) => (r >= 0xFB50 && r <= 0xFDFF) || (r >= 0xFE70 && r <= 0xFEFF))) return text;
  final b = StringBuffer();
  for (final r in text.runes) {
    final m = kArabicPresentationForms[r];
    if (m != null) {
      b.write(m);
    } else if (r >= 0xFE70 && r <= 0xFEFF) {
      // An unmapped form in the B block (e.g. U+FEFF BOM) carries no letter.
    } else {
      b.writeCharCode(r);
    }
  }
  return b.toString();
}

/// Some PDFs keep Arabic in VISUAL order (each line stored left-to-right), so
/// extracted words come out mirrored: «ملعلا» for «العلم». Detected per line,
/// never guessed: the definite article «ال» starts many Arabic words; mirrored,
/// it shows up as «لا» ending them. A line whose mirrored count clearly wins
/// (≥ 2 and more than the forward count) is reversed back, keeping digit and
/// Latin runs in their own order.
String fixVisualOrderArabic(String text) {
  if (!text.contains('ال') && !text.contains('لا')) return text;
  return text.split('\n').map(_fixVisualLine).join('\n');
}

final RegExp _arabicWord = RegExp(r'[ء-يً-ْٰ]+');
final RegExp _ltrRun = RegExp(r'[0-9A-Za-z٠-٩]+');

String _fixVisualLine(String line) {
  var forward = 0, mirrored = 0;
  for (final m in _arabicWord.allMatches(line)) {
    final w = m.group(0)!;
    if (w.length < 4) continue;
    if (w.startsWith('ال')) forward++;
    if (w.endsWith('لا')) mirrored++;
  }
  if (mirrored < 2 || mirrored <= forward) return line;
  final reversed = String.fromCharCodes(line.runes.toList().reversed);
  // Digits/Latin were reversed with the line — put each run back.
  return reversed.replaceAllMapped(_ltrRun, (m) => String.fromCharCodes(m.group(0)!.runes.toList().reversed));
}

/// Last gate before the voice engine — an ALLOW list, not another block
/// list. Every crash recorded in this file was one more character the engine
/// did not know; anything that is not an Arabic letter/ḥaraka, a digit, a
/// Latin letter, whitespace or punctuation the engine pauses on becomes a
/// space, so a new odd character can never reach `generate()` again.
String keepTtsSafeChars(String text) => text.replaceAll(_ttsUnsafeChar, ' ');

final RegExp _ttsUnsafeChar = RegExp(
  r'[^ء-غف-يً-ْٰ٠-٩۰-۹0-9A-Za-z\s.،؛!؟:()\-,?/]',
);
