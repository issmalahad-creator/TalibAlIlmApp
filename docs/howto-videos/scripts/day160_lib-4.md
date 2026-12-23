# Day 160 · LIB-4 · صفحة الكتاب / A book's page

Amharic title: የመጽሐፍ ገጽ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** قبل أن تقرأ: صفحة الكتاب تخبرك عنه، وتعيدك إلى حيث توقفت.
- **English:** Before you read: the book's page tells you about it and takes you back to where you stopped.
- **Amharic (needs native check):** ከማንበብዎ በፊት፦ የመጽሐፉ ገጽ ስለ እሱ ይነግርዎታል፣ ካቆሙበትም ይመልስዎታል።

## Before recording

- Start on category «العقيدة» (end of day 159), search box empty. Internet on: the library catalogue, book pages and online search come from turath.io.
- Use the first book of the list; open it once before recording so «آخر قراءة: صفحة N» shows (read a page or two, then go back).
- Leave the book favourited at the end: day 176 shows it under «المفضلة».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | قبل أن تقرأ: صفحة الكتاب تخبرك عنه، وتعيدك إلى حيث توقفت. | Before you read: the book's page tells you about it and takes you back to where you stopped. |
| 0:06–0:13 | اضغط كتابًا من القائمة: تظهر أيقونته، واسمه، وزر كبير «بدء القراءة». | Click a book in the list: its icon, its name, and a big “Start Reading” button. |
| 0:13–0:20 | وإن قرأت فيه من قبل، تجد تحته: «آخر قراءة: صفحة» ورقمها. | If you read it before, you'll find underneath: “Last read: page” and its number. |
| 0:20–0:27 | ثم «الفهرس» و«بحث داخل الكتاب»، ولكل منهما درس قادم. | Then “Table of Contents” and “Search Inside This Book”, each with its own lesson soon. |
| 0:27–0:36 | أيقونة العلامة في أعلى اليسار تحفظ الكتاب كله في «المفضلة». اضغطها فتمتلئ، واضغطها مرة أخرى لإزالته. | The bookmark icon at the top left saves the whole book to Favorites. Press it and it fills; press again to remove it. |
| 0:36–0:45 | انزل إلى «عن الكتاب» لتقرأ بياناته، وفي الأسفل: «المحتوى من مكتبة turath.io». | Scroll to “About This Book” for its details, and at the bottom: “Content from the turath.io library”. |
| 0:45–0:54 | اضغط «بدء القراءة»: يفتح القارئ على آخر صفحة قرأتها، أو على أول باب في كتاب جديد. | Press “Start Reading”: the reader opens at the last page you read, or at the first chapter of a new book. |
| 0:54–1:00 | غدًا: الفهرس. | Tomorrow: the table of contents. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Category «العقيدة» | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Category «العقيدة» | first book in the list | click | fraction: [0.5, 0.31] | 2.0 s | Same book as in the prep. |
| 3 | 0:09 | Book page (title = book name) | button «بدء القراءة» | wait_for | text: بدء القراءة | 3.0 s |  |
| 4 | 0:12 | Book page | icon, name and «بدء القراءة» | hover | text: بدء القراءة | 2.0 s |  |
| 5 | 0:14 | Book page | line «آخر قراءة: صفحة N» | hover | text: آخر قراءة | 6.0 s |  |
| 6 | 0:21 | Book page | row «الفهرس» | hover | text: الفهرس | 2.5 s |  |
| 7 | 0:24 | Book page | row «بحث داخل الكتاب» | hover | text: بحث داخل الكتاب | 3.0 s |  |
| 8 | 0:28 | Book page | bookmark outline icon (top-left of the app bar, no tooltip) | click | offset_from_top_left_px: [28, 74] | 3.0 s | Icon fills. |
| 9 | 0:32 | Book page | bookmark icon | click | offset_from_top_left_px: [28, 74] | 1.5 s | Empties again (removed). |
| 10 | 0:34 | Book page | bookmark icon | click | offset_from_top_left_px: [28, 74] | 1.5 s | Filled again; keep it for day 176. |
| 11 | 0:37 | Book page | page | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 1.5 s |  |
| 12 | 0:39 | Book page | «عن الكتاب» and «المحتوى من مكتبة turath.io» | hover | text: عن الكتاب | 5.0 s | Some books have no info; then only the attribution line shows. |
| 13 | 0:45 | Book page | page | scroll {'direction': 'up', 'clicks': 6} | fraction: [0.5, 0.6] | 1.0 s |  |
| 14 | 0:47 | Book page | button «بدء القراءة» | click | text: بدء القراءة | 2.0 s |  |
| 15 | 0:49 | Reader (title = book name) | page text | wait |  | 11.0 s | Opens at the last-read page. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | صفحة الكتاب قبل القراءة | The book page, before reading | ከማንበብ በፊት የመጽሐፉ ገጽ |
| 0:06–0:13 | الأيقونة • الاسم • «بدء القراءة» | Icon • name • “Start Reading” | አዶ • ስም • «ማንበብ ጀምር» |
| 0:13–0:20 | «آخر قراءة: صفحة N» | “Last read: page N” | «መጨረሻ የተነበበ፦ ገጽ N» |
| 0:20–0:27 | «الفهرس» • «بحث داخل الكتاب» | “Table of Contents” • “Search Inside This Book” | «ማውጫ» • «በዚህ መጽሐፍ ውስጥ ፈልግ» |
| 0:27–0:36 | العلامة: الكتاب كله في «المفضلة» | Bookmark: the whole book to “Favorites” | ዕልባት፦ መጽሐፉን በሙሉ ወደ «ተወዳጆች» |
| 0:36–0:45 | «عن الكتاب» • turath.io | “About This Book” • turath.io | «ስለ መጽሐፉ» • turath.io |
| 0:45–0:54 | «بدء القراءة» ← آخر صفحة | “Start Reading” → your last page | «ማንበብ ጀምር» → የመጨረሻ ገጽዎ |
| 0:54–1:00 | غدًا: الفهرس | Tomorrow: the table of contents | ነገ፦ ማውጫ |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P8 (Low): the bookmark icon has no tooltip, so Windows hover shows nothing; it is found by position.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The bookmark icon is at the top LEFT in RTL (app-bar actions), 46 px lower on Windows because of the library tab strip.
- «الفهرس» shows only when the book has an index.

Code: lib/screens/turath_book_screen.dart (_toggleFavorite, _startReading, turath_last_read_label, turath_index_action, turath_search_in_book_action, turath_my_notes_in_book, turath_about_book_label, turath_source_attribution).
