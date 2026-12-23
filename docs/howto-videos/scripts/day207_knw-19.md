# Day 207 · KNW-19 · زاد المعاد / Zad al-Ma'ad: chapters and the full book

Amharic title: ዛድ አል-መዓድ፦ ምዕራፎችና ሙሉ መጽሐፉ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اقرأ فصول السيرة من زاد المعاد، وانتقل منها إلى الكتاب كاملًا.
- **English:** Read the Seerah chapters of Zad al-Ma'ad, and jump from them into the full book.
- **Amharic (needs native check):** የዛድ አል-መዓድን የሲራ ምዕራፎች ያንብቡ፤ ከዚያም ወደ ሙሉ መጽሐፉ ይሻገሩ።

Sources:
- No text is read aloud. The chapter shown is «فصل في نسبه صلى الله عليه وسلم» from the app's volume 1 text, assets/fiqh_seerah/zad_almaad_vol1.json (chapter 3); its full-book page comes from assets/books/books_catalog.json (key zad, excerpt_anchors[2] = 36).

## Before recording

- App open on the Mushaf home, Arabic.
- Test profile with no Zad chapter read: «قرأته» cannot be undone (KNW-P7).
- Internet on, or the offline pack of «زاد المعاد» on the device, so the full-book reader opens at once.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اقرأ فصول السيرة من زاد المعاد، وانتقل منها إلى الكتاب كاملًا. | Read the Seerah chapters of Zad al-Ma'ad, and jump from them into the full book. |
| 0:06–0:13 | افتح «كل الأقسام»، واكتب «زاد المعاد»، ثم افتح القسم. | Open “All sections”, type “Zad al-Ma'ad”, then open the section. |
| 0:13–0:21 | في الأعلى سطر التقدّم: كم فصلًا قرأت من المجلد الأول، وبقية المجلدات تُضاف تباعًا. | At the top is the progress line: how many chapters of volume one you have read; the other volumes are added over time. |
| 0:21–0:28 | اضغط فصلًا، مثل «فصل في نسبه». فوق النص تنبيه: تعليق ابن عثيمين لم يُضَف بعد. | Tap a chapter, such as the one on his lineage. Above the text is a note: Ibn Uthaymin's commentary isn't added yet. |
| 0:28–0:37 | تحت النص زر «اقرأ هذا الموضع في الكتاب كاملًا»: يفتح الكتاب كله على صفحة هذا الفصل. | Under the text is “Read this passage in the full book”: it opens the whole book at this chapter's page. |
| 0:37–0:45 | ارجع، ثم اضغط «قرأته»: يتغيّر إلى «قرأت هذا الفصل». | Go back, then tap “I read it”: it changes to “You read this chapter”. |
| 0:45–0:53 | ارجع إلى القائمة: أمام الفصل علامة خضراء، والعدّاد زاد واحدًا. | Back in the list, the chapter has a green check and the counter has gone up by one. |
| 0:53–1:00 | غدًا: مدارج السالكين، كتاب للمستوى المتقدم. | Tomorrow: Madarij al-Salikin, a book for the advanced level. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `زاد المعاد` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10.5 | Side menu › search | result «زاد المعاد» | click | text: زاد المعاد | 1.5 s | Menu closes and the section opens. |
| 6 | 0:13 | Zad «زاد المعاد» | progress line «0 من 65 فصلًا — المجلد الأول (السيرة)…» | hover | text: المجلد الأول | 7.0 s |  |
| 7 | 0:21 | Zad | chapter «فصل في نسبه صلى الله عليه وسلم» (third row) | click | text: فصل في نسبه | 2.0 s |  |
| 8 | 0:23.5 | Zad chapter | note «نص ابن القيم الأصلي — تعليق ابن عثيمين على هذا الفصل لم يُضَف بعد» | hover | text: تعليق ابن عثيمين | 4.0 s |  |
| 9 | 0:28 | Zad chapter | chapter text | scroll {'direction': 'down', 'clicks': 15} | fraction: [0.5, 0.6] | 2.0 s | Scroll to the end of the text, where the two buttons are. |
| 10 | 0:30.5 | Zad chapter | button «اقرأ هذا الموضع في الكتاب كاملًا» | click | text: اقرأ هذا الموضع في الكتاب كاملًا | 5.5 s | Turath reader opens on page 36 of «زاد المعاد». |
| 11 | 0:37 | Turath reader «زاد المعاد» | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 12 | 0:39 | Zad chapter | button «قرأته» | click | text: قرأته | 1.5 s | Permanent (KNW-P7). |
| 13 | 0:41 | Zad chapter | line «قرأت هذا الفصل 🌱» | hover | text: قرأت هذا الفصل | 4.0 s |  |
| 14 | 0:45 | Zad chapter | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 15 | 0:47 | Zad «زاد المعاد» | chapter row with the green check, and «1 من 65 فصلًا» | hover | text: فصل في نسبه | 6.0 s |  |
| 16 | 0:53 | Zad | (hold) | wait |  | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | زاد المعاد: السيرة والكتاب كاملًا | Zad al-Ma'ad: Seerah and the full book | ዛድ አል-መዓድ፦ ሲራና ሙሉ መጽሐፉ |
| 0:06–0:13 | «كل الأقسام» ← «زاد المعاد» | “All sections” → “Zad al-Ma'ad” | «ሁሉም ክፍሎች» → «ዛድ አል-መዓድ» |
| 0:13–0:21 | التقدّم في المجلد الأول | Progress in volume one | በመጀመሪያው ቅጽ ያለ እድገት |
| 0:21–0:28 | تعليق ابن عثيمين لم يُضَف بعد | Ibn Uthaymin's commentary not added yet | የኢብኑ ዑሠይሚን ማብራሪያ ገና አልተጨመረም |
| 0:28–0:37 | «اقرأ هذا الموضع في الكتاب كاملًا» | “Read this passage in the full book” | «ይህንን ክፍል በሙሉ መጽሐፉ ውስጥ ያንብቡ» |
| 0:37–0:45 | «قرأته» ← «قرأت هذا الفصل 🌱» | “I read it” → “You read this chapter 🌱” | «አነበብኩት» → «ይህን ምዕራፍ አንብበሃል 🌱» |
| 0:45–0:53 | علامة خضراء والعدّاد +١ | Green check, counter +1 | አረንጓዴ ምልክት፣ ቆጣሪ +1 |
| 0:53–1:00 | غدًا: مدارج السالكين | Tomorrow: Madarij al-Salikin | ነገ፦ መዳሪጅ አስ-ሳሊኪን |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P7 (Medium): «قرأته» can't be undone.
- KNW-P8 (Medium): the app-bar title «زاد المعاد» is hardcoded Arabic.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Volume 1 has 65 chapters; the progress line reads «{n} من 65 فصلًا — المجلد الأول (السيرة)، وبقية المجلدات تُضاف تباعًا».
- Every chapter currently shows the «تعليق ابن عثيمين … لم يُضَف بعد» note (has_uthaymeen_commentary is 0 for all).
- Filmed on chapter 3 «فصل في نسبه صلى الله عليه وسلم»; chapters 1 and 2 are short introductions.

Code: lib/screens/zad_almaad_screen.dart (x_zad_progress, chapter ListTile → push, _load on return); lib/screens/zad_almaad_chapter_screen.dart (x_zad_no_commentary, FullBookLink for volume 1, _markRead, x_read_it / x_read_chapter); lib/widgets/books/full_book_link.dart (bk_read_full_book → TurathReaderScreen); lib/services/books/offline_book_store.dart (byKey); lib/services/quran_import_service.dart:_importZadAlMaad; assets/books/books_catalog.json (zad excerpt_anchors).
