# Day 159 · LIB-3 · تصفح الأقسام / Browse by category

Amharic title: በምድብ ማሰስ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أربعون قسمًا، من العقيدة إلى الطب. تصفّح المكتبة بموضوعاتها.
- **English:** Forty categories, from creed to medicine. Browse the library by subject.
- **Amharic (needs native check):** አርባ ምድቦች፣ ከዓቂዳ እስከ ሕክምና። ቤተ መጻሕፍቱን በርዕሰ ጉዳይ ያስሱ።

## Before recording

- Start on «المكتبة التراثية» with an empty search box. Internet on: the library catalogue, book pages and online search come from turath.io.
- First open of a category may show «فهرس المكتبة قيد التحضير…» while the catalogue syncs; open it once before recording.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | أربعون قسمًا، من العقيدة إلى الطب. تصفّح المكتبة بموضوعاتها. | Forty categories, from creed to medicine. Browse the library by subject. |
| 0:06–0:14 | اضغط بطاقة «الأقسام». بجانب كل قسم عدد كتبه، وفوق القائمة تاريخ هذه الأعداد. | Press the Categories card. Beside each category is its number of books, and above the list, the date of these counts. |
| 0:14–0:21 | اكتب في «ابحث في الأقسام...» جزءًا من الاسم، فتقصر القائمة. | Type part of a name in “Search categories”, and the list shortens. |
| 0:21–0:29 | اضغط «العقيدة»: تفتح كتبه، وفوقها «عدد الكتب». | Press “Creed”: its books open, with the book count above them. |
| 0:29–0:37 | انزل في القائمة: تُحمَّل الكتب التالية وحدها، ثلاثين في كل مرة. | Scroll down: the next books load by themselves, thirty at a time. |
| 0:37–0:45 | شريحة «لها PDF فقط» تُبقي الكتب التي لها نسخة PDF، ويتغيّر العدّاد إلى «لها PDF». | The “PDF only” chip keeps books that have a PDF copy, and the counter changes to “With PDF”. |
| 0:45–0:57 | ومربع «ابحث داخل هذا القسم...» يبحث في نصوص كتبه فقط، ويكتب «نتائج داخل» القسم. وزر ✕ يمسحه. | The “Search within this category” box searches only its books' text, and shows “Results within” the category. The ✕ clears it. |
| 0:57–1:04 | غدًا: صفحة الكتاب. | Tomorrow: a book's page. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Heritage Library | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Heritage Library | tile «الأقسام» | click | text: تصفح المكتبة عبر أقسامها الأربعين كاملة | 2.0 s |  |
| 3 | 0:09 | Categories «الأقسام» | list with counts and «الأعداد بتاريخ 2026-08-29» | hover | text: الأعداد بتاريخ | 2.0 s |  |
| 4 | 0:11 | Categories | category list | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 1.5 s |  |
| 5 | 0:13 | Categories | category list | scroll {'direction': 'up', 'clicks': 6} | fraction: [0.5, 0.6] | 1.0 s |  |
| 6 | 0:15 | Categories | box «ابحث في الأقسام...» | type `عقيد` | text: ابحث في الأقسام | 5.0 s | Typing «عقيد» (not the full name) keeps the result find unique. The list shows «العقيدة». |
| 7 | 0:22 | Categories | row «العقيدة» | click | text: العقيدة | 2.0 s |  |
| 8 | 0:24 | Category «العقيدة» | counter «عدد الكتب: N» | hover | text: عدد الكتب | 4.5 s |  |
| 9 | 0:29 | Category «العقيدة» | book list | scroll {'direction': 'down', 'clicks': 15} | fraction: [0.5, 0.65] | 5.0 s | A spinner at the bottom, then 30 more books. |
| 10 | 0:35 | Category «العقيدة» | book list | scroll {'direction': 'up', 'clicks': 20} | fraction: [0.5, 0.65] | 1.5 s |  |
| 11 | 0:37 | Category «العقيدة» | chip «لها PDF فقط» | click | text: لها PDF فقط | 4.0 s | Counter becomes «لها PDF: x / N». |
| 12 | 0:42 | Category «العقيدة» | chip «لها PDF فقط» | click | text: لها PDF فقط | 2.5 s | Off again. |
| 13 | 0:45 | Category «العقيدة» | box «ابحث داخل هذا القسم...» | type `التوحيد` | text: ابحث داخل هذا القسم | 6.0 s | Label «نتائج داخل — العقيدة»; result cards with «ص N». |
| 14 | 0:52 | Category «العقيدة» › search | ✕ at the left end of the box | click | offset_from_top_left_px: [42, 142] | 2.0 s | No tooltip; check the position in the dry run. |
| 15 | 0:55 | Category «العقيدة» | (hold) | wait |  | 9.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | 40 قسمًا | 40 categories | 40 ምድቦች |
| 0:06–0:14 | «الأقسام»: عدد كتب كل قسم | “Categories”: book count for each | «ምድቦች»፦ የእያንዳንዱ የመጻሕፍት ብዛት |
| 0:14–0:21 | «ابحث في الأقسام...» | “Search categories...” | «ምድቦችን ፈልግ...» |
| 0:21–0:29 | «العقيدة» ← «عدد الكتب» | “Creed” → “Books:” | «ዓቂዳ» → «መጻሕፍት፦» |
| 0:29–0:37 | تُحمَّل 30 كتابًا كل مرة | 30 books load at a time | በአንድ ጊዜ 30 መጻሕፍት ይጫናሉ |
| 0:37–0:45 | «لها PDF فقط» ← «لها PDF: x / N» | “PDF only” → “With PDF: x / N” | «PDF ብቻ» → «ከPDF ጋር፦ x / N» |
| 0:45–0:57 | «ابحث داخل هذا القسم...» • ✕ يمسح | “Search within this category...” • ✕ clears | «በዚህ ምድብ ውስጥ ይፈልጉ...» • ✕ ያጸዳል |
| 0:57–1:04 | غدًا: صفحة الكتاب | Tomorrow: a book's page | ነገ፦ የመጽሐፍ ገጽ |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P7 (Medium): «لها PDF فقط» and the PDF icon lead nowhere: no screen opens the PDF. Narration only says the filter keeps them.
- LIB-P3 (Medium): on a catalogue error these screens can spin forever with no retry.
- LIB-P9 (Low): «ص» in results is hardcoded Arabic.

## Windows vs Android

Same on both. Windows: mouse wheel to scroll and load more.

## Changed from the syllabus after checking the code

- Category filter typed as «عقيد» so the click on «العقيدة» doesn't land on the search box.
- Snapshot date shown is «الأعداد بتاريخ 2026-08-29» (turath_categories.dart) until the catalogue sync replaces the counts.

Code: lib/screens/turath_categories_screen.dart (turath_categories_search_hint, snapshot label); lib/data/turath_categories.dart (40 categories, snapshot date); lib/screens/turath_topic_books_screen.dart (_onQueryChanged, suffix ✕, FilterChip turath_pdf_only_filter, _countLabel).
