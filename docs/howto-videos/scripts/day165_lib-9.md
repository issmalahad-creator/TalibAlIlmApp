# Day 165 · LIB-9 · البحث داخل الكتاب / Search inside one book

Amharic title: በአንድ መጽሐፍ ውስጥ መፈለግ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تبحث عن كلمة في كتاب طويل؟ ابحث داخله وحده.
- **English:** Looking for a word in a long book? Search inside that book alone.
- **Amharic (needs native check):** በረጅም መጽሐፍ ውስጥ ቃል ይፈልጋሉ? በዚያ መጽሐፍ ውስጥ ብቻ ይፈልጉ።

## Before recording

- Start in the reader of the day-160 book, opened as library › «الأقسام» › «العقيدة» › first book › «بدء القراءة», so four Esc presses lead back to the library home. Internet on: the library catalogue, book pages and online search come from turath.io.
- Reader on page 12. Dry run: check that «الإيمان» gives results in this book; if not, use another word from page 12.
- Afterwards press Esc until you are back in the reader on page 12 (day 166 starts there).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تبحث عن كلمة في كتاب طويل؟ ابحث داخله وحده. | Looking for a word in a long book? Search inside that book alone. |
| 0:06–0:12 | في القارئ اضغط العدسة، أول أيقونة بجانب العنوان. المؤشّر جاهز في المربّع. | In the reader, press the magnifier, the first icon beside the title. The cursor is already in the box. |
| 0:12–0:20 | اكتب كلمة، مثل «الإيمان». بعد لحظة تظهر المقاطع التي فيها الكلمة، ولكل مقطع رقم صفحته. | Type a word, like “faith”. A moment later the passages with it appear, each with its page number. |
| 0:20–0:28 | وفي الكتب المحمّلة بلا إنترنت تُلوَّن الكلمة، ويظهر الجزء والصفحة وعنوان الباب. | In books downloaded for offline use the word is coloured, with volume, page and chapter heading. |
| 0:28–0:36 | اضغط نتيجة، فيفتح القارئ على صفحتها. | Click a result and the reader opens on its page. |
| 0:36–0:44 | ارجع إلى البحث، واضغط «Enter» في المربّع: تفتح أول نتيجة مباشرة. | Go back to the search and press Enter in the box: the first result opens straight away. |
| 0:44–0:53 | وعلى ويندوز: «Ctrl+F» في القارئ تفتح هذه الشاشة، و«Tab» تنتقل بين النتائج. | On Windows: Ctrl+F in the reader opens this screen, and Tab moves through the results. |
| 0:53–1:00 | غدًا: التظليل بلمسة واحدة. | Tomorrow: highlighting with one tap. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Reader, page 12 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Reader | magnifier icon (fourth from the left in the app bar, no tooltip) | click | offset_from_top_left_px: [168, 74] | 1.5 s |  |
| 3 | 0:09 | Book search (title = book name) | box «بحث داخل الكتاب» | wait_for | text: بحث داخل الكتاب | 2.0 s | Cursor already in the box. |
| 4 | 0:13 | Book search | search box | type `الإيمان` | focused:  | 4.0 s | Results come 0.5 s after the last key. |
| 5 | 0:21 | Book search | first result card | hover | fraction: [0.5, 0.24] | 3.0 s |  |
| 6 | 0:24.5 | Book search | its page line «ص N» | hover | fraction: [0.8, 0.28] | 3.0 s | Offline books show the coloured match, «ج/ص» and the heading instead. |
| 7 | 0:29 | Book search | first result card | click | fraction: [0.5, 0.24] | 6.0 s | Reader opens on that page. |
| 8 | 0:37 | Reader (result page) | keyboard Esc (back to the search) | key `Escape` |  | 1.5 s |  |
| 9 | 0:39 | Book search | search box (still holds «الإيمان») | click | fraction: [0.5, 0.152] | 1.0 s |  |
| 10 | 0:41 | Book search | keyboard Enter | key `Enter` |  | 2.5 s | First result opens. |
| 11 | 0:44 | Reader (first result) | keyboard Esc | key `Escape` |  | 1.0 s |  |
| 12 | 0:45.5 | Book search | keyboard Esc (back to page 12) | key `Escape` |  | 1.5 s |  |
| 13 | 0:47.5 | Reader, page 12 | keyboard Ctrl+F | key `Ctrl+F` |  | 2.0 s | A fresh search screen opens. |
| 14 | 0:50 | Book search | search box | type `الإيمان` | focused:  | 1.5 s |  |
| 15 | 0:52 | Book search | keyboard Tab (to the first result) | key `Tab` |  | 1.0 s |  |
| 16 | 0:53.5 | Book search | keyboard Tab (next result) | key `Tab` |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ابحث داخل كتاب واحد | Search inside one book | በአንድ መጽሐፍ ውስጥ ይፈልጉ |
| 0:06–0:12 | العدسة ← «بحث داخل الكتاب» | Magnifier → “Search Inside This Book” | ማጉያ → «በዚህ መጽሐፍ ውስጥ ፈልግ» |
| 0:12–0:20 | اكتب كلمة ← مقاطع و«ص N» | Type a word → passages and “p. N” | ቃል ይጻፉ → ክፍሎች እና «ገጽ N» |
| 0:20–0:28 | بلا إنترنت: الكلمة ملوّنة + ج/ص | Offline: word coloured + vol/page | ያለ ኢንተርኔት፦ ቃሉ ቀለም + ቅጽ/ገጽ |
| 0:28–0:36 | اضغط النتيجة ← صفحتها | Click a result → its page | ውጤቱን ይጫኑ → ገጹ |
| 0:36–0:44 | «Enter» ← أول نتيجة | Enter → first result | Enter → የመጀመሪያው ውጤት |
| 0:44–0:53 | ويندوز: Ctrl+F • Tab | Windows: Ctrl+F • Tab | ዊንዶውስ፦ Ctrl+F • Tab |
| 0:53–1:00 | غدًا: التظليل بلمسة واحدة | Tomorrow: one-tap highlighting | ነገ፦ በአንድ ንክኪ ማድመቅ |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P14 (Low): in online books a slow answer to an older query can replace the newer results.
- LIB-P9 (Low): «ص» in the results is hardcoded Arabic.
- LIB-P8 (Low): the reader's magnifier has no tooltip; found by position.

## Windows vs Android

Same on both. Windows also: Ctrl+F from the reader, Enter for the first result, Tab through the results.

## Changed from the syllabus after checking the code

- The magnifier is the fourth icon from the LEFT in RTL (after ⋮, headphones and bookmark).

Code: lib/screens/turath_book_search_screen.dart (autofocus, _onQueryChanged 500 ms, _runSearch offline FTS first then _repo.search, onSubmitted → first result, OfflineHitList, «ص N» subtitle); lib/screens/turath_reader_screen.dart (_openBookSearch); lib/widgets/reading_keys.dart (Ctrl+F).
