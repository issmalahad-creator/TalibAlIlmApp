# Day 178 · LIB-22 · الكتب الكاملة بلا إنترنت / Full books offline

Amharic title: ሙሉ መጻሕፍት ያለ ኢንተርኔት (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ثلاثة كتب كاملة على جهازك، تقرؤها بلا إنترنت.
- **English:** Three whole books on your device, readable with no internet.
- **Amharic (needs native check):** ሦስት ሙሉ መጻሕፍት በመሣሪያዎ ላይ፣ ያለ ኢንተርኔት የሚነበቡ።

## Before recording

- Full build (books bundled), Mushaf home, Arabic. Wi-Fi may be off to make the point.
- Open «مدارج السالكين» → «شجرة الكتاب» once before recording, so the tree opens quickly on camera.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ثلاثة كتب كاملة على جهازك، تقرؤها بلا إنترنت. | Three whole books on your device, readable with no internet. |
| 0:06–0:13 | افتح القائمة واكتب «الكتب الكاملة»، ثم اضغط «الكتب الكاملة بلا إنترنت». | Open the menu, type “full books”, then press Full books offline. |
| 0:13–0:22 | لكل كتاب بطاقة: العنوان، والمؤلف وسنة وفاته، وعدد المجلدات والصفحات، ثم الطبعة. | Each book has a card: title, author and year of death, volumes and pages, then the edition. |
| 0:22–0:30 | اضغط «افتح الكتاب» في «مدارج السالكين»: تفتح صفحة الكتاب المعتادة، وفيها «بدء القراءة». | Press “Open the book” on Madarij al-Salikin: the usual book page opens, with “Start reading”. |
| 0:30–0:37 | ارجع واضغط «شجرة الكتاب»: فهرس الكتاب مرسومًا شجرة. | Go back and press “The book's tree”: the book's contents drawn as a tree. |
| 0:37–0:46 | اضغط عنوانًا له فروع فتظهر بطاقته، وفيها «افتح هذا الفرع» و«اقرأ الموضع في الكتاب». | Press a heading that has branches and its card appears, with “Open this branch” and “Read it in the book”. |
| 0:46–0:54 | وفي النسخة الخفيفة يظهر للكتاب غير المحمَّل حجمه وزر تحميله، أو «هذا الكتاب غير متاح بعد». | In the lite install a book not yet downloaded shows its size and a download button, or “This book is not available yet”. |
| 0:54–1:00 | غدًا: «البحث في الكتب كلها». | Tomorrow: Search across all the books. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.2 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.2 | Side menu › search | search box | type `الكتب الكاملة` | focused:  | 1.2 s | Type at a human pace, or paste. |
| 5 | 0:10 | Side menu › search | result «الكتب الكاملة بلا إنترنت» | click | text: الكتب الكاملة بلا إنترنت | 1.5 s | Click the result row in the list, not the text typed in the box. |
| 6 | 0:13 | Full books «الكتب الكاملة بلا إنترنت» | first card (مدارج السالكين): title, author line, edition | hover | text: مدارج السالكين بين منازل | 8.0 s |  |
| 7 | 0:22 | Full books | button «افتح الكتاب» on the first card | click | text: افتح الكتاب | 2.0 s | The first match is the Madarij card. |
| 8 | 0:25 | Book page «مدارج السالكين» | button «بدء القراءة» | hover | text: بدء القراءة | 4.0 s |  |
| 9 | 0:30 | Book page | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 10 | 0:31.5 | Full books | button «شجرة الكتاب» on the first card | click | text: شجرة الكتاب | 4.0 s | The paper-map tree of the book's headings opens. |
| 11 | 0:37 | Book tree | a heading box with ⊕ (has branches), one column left of the trunk | click | fraction: [0.55, 0.35] | 2.0 s | A heading with nothing under it opens the reader at once instead; if that happens, go back and pick a box with ⊕. |
| 12 | 0:40 | Book tree › heading sheet | buttons «افتح هذا الفرع» / «اقرأ الموضع في الكتاب» | hover | text: افتح هذا الفرع | 5.0 s |  |
| 13 | 0:45.5 | Book tree › heading sheet | close the sheet | key `Escape` | focused:  | 1.0 s |  |
| 14 | 0:47 | Book tree | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 15 | 0:48.5 | Full books | card list (lite install note) | hover | fraction: [0.5, 0.6] | 11.0 s | On the full build every card has both buttons; narration explains the lite install. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ثلاثة كتب كاملة بلا إنترنت | Three whole books, offline | ሦስት ሙሉ መጻሕፍት፣ ያለ ኢንተርኔት |
| 0:06–0:13 | القائمة ← «الكتب الكاملة بلا إنترنت» | Menu → Full books offline | ምናሌ → ሙሉ መጻሕፍት ያለ ኢንተርኔት |
| 0:13–0:22 | العنوان • المؤلف • المجلدات • الطبعة | Title • Author • Volumes • Edition | ርዕስ • ደራሲ • ቅጾች • እትም |
| 0:22–0:30 | «افتح الكتاب» ← صفحة الكتاب | “Open the book” → the book page | «መጽሐፉን ክፈት» → የመጽሐፉ ገጽ |
| 0:30–0:37 | «شجرة الكتاب»: الفهرس شجرةً | “The book's tree”: contents as a tree | «የመጽሐፉ ዛፍ»፦ ማውጫው እንደ ዛፍ |
| 0:37–0:46 | «افتح هذا الفرع» • «اقرأ الموضع في الكتاب» | “Open this branch” • “Read it in the book” | «ይህን ቅርንጫፍ ክፈት» • «በመጽሐፉ ውስጥ አንብብ» |
| 0:46–0:54 | النسخة الخفيفة: الحجم وزر التحميل | Lite install: size and download button | ቀላል ጭነት፦ መጠንና የማውረጃ ቁልፍ |
| 0:54–1:00 | غدًا: «البحث في الكتب كلها» | Tomorrow: Search across all the books | ነገ፦ በሁሉም መጻሕፍት ውስጥ መፈለግ |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P4 (Medium): an empty or failed catalogue spins forever, and pack listeners are never removed.
- LIB-P18 (Low): opened from the side menu on Windows, this screen opens outside the library tab strip.
- LIB-P9 (Low): «ت …هـ» in the author line is hardcoded Arabic.

## Windows vs Android

Same on both; on Windows, opened from the side menu, it is outside the library tab strip.

## Changed from the syllabus after checking the code

- In the book tree a heading with no branches opens the reader directly; a heading with branches opens a sheet with «افتح هذا الفرع» and «اقرأ الموضع في الكتاب».
- The full build ships all three books, so the pack card of the lite install is explained, not shown.

Code: lib/screens/offline_books_screen.dart:61-78 (_load: catalogue, availability, packs), :121-130 (_openBook, _openTree), :219-273 (_bookList: bk_volumes, bk_pages, bk_book_tree, bk_open_book, bk_not_available); assets/books/books_catalog.json; lib/screens/knowledge/tashjeer_screen.dart:140-160 (_isBook, _tap, _read), :164-218 (sheet buttons).
