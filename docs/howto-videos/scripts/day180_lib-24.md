# Day 180 · LIB-24 · أدوات الكتاب الكامل في القارئ / Offline-book reader extras

Amharic title: በአንባቢው ውስጥ የሙሉ መጽሐፍ መሣሪያዎች (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تنقل من كتاب؟ انسخ الإحالة الصحيحة بضغطة واحدة.
- **English:** Quoting a book? Copy the right reference in one press.
- **Amharic (needs native check):** ከመጽሐፍ እየጠቀሱ ነው? ትክክለኛውን ማጣቀሻ በአንድ ንክኪ ይቅዱ።

## Before recording

- Windows: side menu → «الكتب الكاملة بلا إنترنت» → «مدارج السالكين» → «افتح الكتاب» → «بدء القراءة». The reader is open on a text page (outside the library tab strip, so the app bar is at the top).
- Do not click «افتح الصفحة في المكتبة الشاملة» on the Lenovo during the take: it opens the browser over the app. The script only points at it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تنقل من كتاب؟ انسخ الإحالة الصحيحة بضغطة واحدة. | Quoting a book? Copy the right reference in one press. |
| 0:06–0:13 | في كتاب من الكتب الكاملة اضغط النقاط الثلاث في الأعلى. تظهر عناصر خاصة بهذه الكتب. | In one of the full books, press the three dots at the top. Items made for these books appear. |
| 0:13–0:21 | اختر «انسخ الإحالة (الكتاب، ج/ص)»: تُنسخ بالجزء والصفحة المطبوعين، وتظهر «نُسخت الإحالة». | Choose “Copy citation (book, vol./p.)”: it copies the printed volume and page, and “Citation copied” shows. |
| 0:21–0:30 | ثم «عن الطبعة والمصدر»: المؤلف، ومصدر النص، وتنبيه أن الأرقام أرقام الطبعة المطبوعة. اضغط «إغلاق». | Then “About the edition and source”: the author, where the text comes from, and a note that numbers follow the printed edition. Press Close. |
| 0:30–0:38 | و«افتح الصفحة في المكتبة الشاملة» يفتح الصفحة نفسها في المتصفح لتقارنها بالأصل. | “Open this page on al-Maktaba al-Shamela” opens the same page in the browser to compare it. |
| 0:38–0:46 | و«شجرة الكتاب» يفتح فهرس الكتاب شجرةً، على الفرع الذي فيه صفحتك. | “The book's tree” opens the contents as a tree, at the branch that holds your page. |
| 0:46–0:54 | وفي فصول «مدارج السالكين» و«زاد المعاد» زر «اقرأ هذا الموضع في الكتاب كاملًا» يوصلك إلى هنا. | In the Madarij and Zad chapter screens, “Read this passage in the full book” brings you here. |
| 0:54–1:00 | غدًا: «تبويبات المكتبة على ويندوز». | Tomorrow: Windows library tabs. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Reader «مدارج السالكين» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Reader | ⋮ button (left end of the app bar) | click | name: عرض القائمة (fallback [-512, 28] px from top-right) | 2.0 s | Menu: «ملاحظة على هذه الصفحة», «الوضع الليلي», «شجرة الكتاب», «انسخ الإحالة (الكتاب، ج/ص)», «افتح الصفحة في المكتبة الشاملة», «عن الطبعة والمصدر», «حجم الخط». Accessible name of ⋮ comes from Flutter's Arabic strings; check it in the dry run. |
| 3 | 0:09 | Reader › ⋮ menu | the four full-book items | hover | text: شجرة الكتاب | 3.5 s |  |
| 4 | 0:13 | Reader › ⋮ menu | «انسخ الإحالة (الكتاب، ج/ص)» | click | text: انسخ الإحالة | 5.0 s | Snackbar «نُسخت الإحالة». |
| 5 | 0:21 | Reader | ⋮ button | click | name: عرض القائمة (fallback [-512, 28] px from top-right) | 1.0 s |  |
| 6 | 0:22.5 | Reader › ⋮ menu | «عن الطبعة والمصدر» | click | text: عن الطبعة والمصدر | 1.0 s |  |
| 7 | 0:24 | Dialog (book title) | author line, provenance, offline note | hover | text: الكتاب كاملًا على جهازك | 4.0 s |  |
| 8 | 0:28.5 | Dialog | button «إغلاق» | click | text: إغلاق | 1.0 s |  |
| 9 | 0:30 | Reader | ⋮ button | click | name: عرض القائمة (fallback [-512, 28] px from top-right) | 1.0 s |  |
| 10 | 0:31.5 | Reader › ⋮ menu | «افتح الصفحة في المكتبة الشاملة» | hover | text: افتح الصفحة في المكتبة الشاملة | 6.0 s | Hover only; clicking opens the browser. |
| 11 | 0:38 | Reader › ⋮ menu | «شجرة الكتاب» | click | text: شجرة الكتاب | 7.0 s | The book tree opens on the branch that holds this page. |
| 12 | 0:46 | Book tree | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 13 | 0:47.5 | Reader | page text | hover | fraction: [0.5, 0.45] | 12.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | انسخ الإحالة بضغطة | Copy the reference in one press | ማጣቀሻውን በአንድ ንክኪ ይቅዱ |
| 0:06–0:13 | النقاط الثلاث ← أدوات الكتاب الكامل | Three dots → full-book tools | ሦስት ነጥቦች → የሙሉ መጽሐፍ መሣሪያዎች |
| 0:13–0:21 | «نُسخت الإحالة» | “Citation copied” | «ማጣቀሻው ተቀድቷል» |
| 0:21–0:30 | «عن الطبعة والمصدر» | “About the edition and source” | «ስለ እትሙና ምንጩ» |
| 0:30–0:38 | قارن بالأصل في المكتبة الشاملة | Compare with the original on Shamela | ከመጀመሪያው ጋር በሻሚላ ያነጻጽሩ |
| 0:38–0:46 | «شجرة الكتاب» على فرع صفحتك | “The book's tree” at your page's branch | «የመጽሐፉ ዛፍ» በገጽዎ ቅርንጫፍ ላይ |
| 0:46–0:54 | «اقرأ هذا الموضع في الكتاب كاملًا» | “Read this passage in the full book” | «ይህን ቦታ በሙሉ መጽሐፉ ውስጥ አንብብ» |
| 0:54–1:00 | غدًا: تبويبات المكتبة | Tomorrow: library tabs | ነገ፦ የቤተ መጻሕፍት ትሮች |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P8 (Low): the reader's search and bookmark icons have no tooltip.
- LIB-P9 (Low): «ت …هـ» in the edition dialog is hardcoded Arabic.

## Windows vs Android

Same menu on both; on Windows «افتح الصفحة في المكتبة الشاملة» opens the default browser.

## Changed from the syllabus after checking the code

- Dropped the «في التشجيرات:» chips: page_links.json has no entry for the three offline books (8370, 21713, 4445), so they never show on these pages.
- The ⋮ menu order is: page note, night mode, book tree, copy citation, open in Shamela, about the edition, text size.
- The citation copies «title، author، edition، جN/صN» from the printed volume and page.

Code: lib/screens/turath_reader_screen.dart:745-828 (PopupMenuButton items, bk_book_tree, bk_copy_citation, bk_open_in_shamela, bk_about_edition), :1069-1096 (_copyCitation, _showProvenance with dl_close), :182-194 (_openBookTree focus), :163-171 (_loadTreeLinks); lib/repositories/page_links_repository.dart (keys «bookId:pg»; none for offline books); lib/widgets/full_book_link.dart (bk_read_full_book).
