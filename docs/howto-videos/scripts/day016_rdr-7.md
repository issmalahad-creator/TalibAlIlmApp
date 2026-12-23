# Day 16 · RDR-7 · الفهرس / The Index

Amharic title: ማውጫው (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** السور والأجزاء والأرباع كلها في فهرس واحد.
- **English:** Every surah, juzʼ and quarter in one index.
- **Amharic (needs native check):** ሁሉም ሱራዎች፣ ጁዝኦች እና ሩቦች በአንድ ማውጫ።

## Before recording

- Mushaf home in Arabic on page 293 (al-Kahf), bars showing.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | السور والأجزاء والأرباع كلها في فهرس واحد. | Every surah, juzʼ and quarter in one index. |
| 0:06–0:14 | افتح «قائمة المصحف»، وتحت «المصحف» اضغط «الفهرس». يفتح على السورة التي تقرؤها، مظلّلة بالذهبي. | Open the “Mushaf menu” and, under “Mushaf”, tap “Index”. It opens on the surah you're reading, shaded gold. |
| 0:14–0:23 | في كل سطر: رقم السورة، واسمها بخط المصحف، ومكية أو مدنية مع عدد آياتها، ورسم الكعبة أو القبة، وأول صفحة. | Each row: the surah number, its name in Mushaf script, Meccan or Medinan with its ayah count, a Kaaba or dome drawing, and its first page. |
| 0:23–0:30 | اضغط تبويب «الأجزاء»: ثلاثون جزءًا، مع صفحة بداية كل جزء. | Tap the “Ajzāʼ” tab: thirty ajzāʼ, each with its starting page. |
| 0:30–0:38 | وفي «الأرباع» مئتان وأربعون ربعًا، ولكل ربع جزؤه والسورة والآية التي يبدأ بها. | In “Quarters” there are two hundred and forty, each with its juzʼ and the surah and ayah where it starts. |
| 0:38–0:46 | اضغط أي سطر، فيُغلق الفهرس وينتقل المصحف إلى موضعه. | Tap any row: the Index closes and the Mushaf goes to that place. |
| 0:46–0:54 | وفي أعلى الفهرس زر البحث، وبجانبه زر الرجوع. | At the top of the Index is the search button, with the back button beside it. |
| 0:54–1:00 | غدًا: البحث في المصحف. | Tomorrow: searching the Quran. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 293 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | Mushaf menu | row «الفهرس» (section «المصحف») | click | text: الفهرس | 1.5 s |  |
| 4 | 0:10 | Index «الفهرس» | tab «السور» | wait_for | text: السور | 2.0 s |  |
| 5 | 0:12 | Index › السور | row «الكهف» (gold background, bookmark icon) | hover | text: الكهف | 10.0 s | Move along the row: number, name, «مكية · آياتها ١١٠», Kaaba drawing, page ٢٩٣. |
| 6 | 0:23 | Index | tab «الأجزاء» | click | text: الأجزاء | 1.5 s |  |
| 7 | 0:25 | Index › الأجزاء | list | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 4.0 s |  |
| 8 | 0:30 | Index | tab «الأرباع» | click | text: الأرباع | 1.5 s |  |
| 9 | 0:32 | Index › الأرباع | rows «الحزب ١», «¼ الحزب ١» … with juzʼ, surah and ayah | hover | fraction: [0.5, 0.35] | 6.0 s |  |
| 10 | 0:39 | Index › الأرباع | row «½ الحزب ١» | click | text: ½ الحزب ١ | 3.0 s | Index closes; the reader jumps to that quarter's page. |
| 11 | 0:43 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.0 s |  |
| 12 | 0:44 | Mushaf menu | row «الفهرس» | click | text: الفهرس | 2.0 s |  |
| 13 | 0:46 | Index | search square button (tooltip «البحث») | hover | name: البحث (fallback [-447, 33] px from top-right) | 4.0 s |  |
| 14 | 0:50 | Index | back square button «←» (left end) | hover | offset_from_top_left_px: [39, 33] | 2.0 s | No tooltip; use the position. |
| 15 | 0:52 | Index | back square button | click | offset_from_top_left_px: [39, 33] | 2.0 s |  |
| 16 | 0:54 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الفهرس: السور • الأجزاء • الأرباع | Index: surahs • ajzāʼ • quarters | ማውጫ፦ ሱራዎች • ጁዝኦች • ሩቦች |
| 0:06–0:14 | ☰ ← «الفهرس» — السورة الحالية بالذهبي | ☰ → “Index” — current surah in gold | ☰ → «ማውጫ» — የአሁኑ ሱራ በወርቅ ቀለም |
| 0:14–0:23 | رقم • اسم • مكية/مدنية • آياتها • أول صفحة | Number • name • Meccan/Medinan • ayat • first page | ቁጥር • ስም • መካዊ/መዲናዊ • አንቀጾች • የመጀመሪያ ገጽ |
| 0:23–0:30 | «الأجزاء»: ٣٠ جزءًا | “Ajzāʼ”: 30 parts | «ጁዝኦች»፦ 30 ክፍሎች |
| 0:30–0:38 | «الأرباع»: ٢٤٠ ربعًا | “Quarters”: 240 quarters | «ሩቦች»፦ 240 ሩቦች |
| 0:38–0:46 | اضغط سطرًا للانتقال | Tap a row to go there | ለመሄድ መስመር ይንኩ |
| 0:46–0:54 | 🔍 البحث • ← الرجوع | 🔍 Search • ← Back | 🔍 ፍለጋ • ← ተመለስ |
| 0:54–1:00 | غدًا: البحث في المصحف | Tomorrow: searching the Quran | ነገ፦ በቁርኣን ውስጥ መፈለግ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P16 (Low): the «الأجزاء» rows show Western digits («الجزء 12») while the rest uses Arabic-Indic.
- RDR-P22 (Improvement): a quarter row opens its page but does not light up the ayah.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Reached from ☰, whose tooltip is «قائمة المصحف» with draft PR #24.
- The index's back button has no tooltip; the script uses its position.

Code: lib/screens/mushaf_index_screen.dart (title mushaf_index_surahs, MushafSquareButton search tooltip search_action + back no tooltip, MushafSegmented index_tab_surahs / index_tab_juz / index_tab_quarters, _surahRow surah_meccan/surah_medinan · surah_ayat_count, RevelationIcon, _quarterList ¼ ½ ¾); lib/screens/mushaf_semantic_reader_screen.dart (_openMenu header mushaf_section_mushaf, _openIndex).
