# Day 94 · LRN-33 · خريطة الفوائد / Benefits map and export

Amharic title: የጥቅሞች ካርታና ወደ ውጭ መላክ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كل ما لوّنته في الكتب، في خريطة واحدة.
- **English:** Everything you highlighted in books, on one map.
- **Amharic (needs native check):** በመጻሕፍት ያቀለሙት ሁሉ፣ በአንድ ካርታ።

## Before recording

- Seed highlights before recording: in two Turath books (for example زاد المستقنع and بلوغ المرام), about 8 highlights using all five colours, one of them with a note.
- On Windows «مكتبة التراث» opens the desktop library (tabs); the card «دفتر الفوائد» is on the library page in the first tab. Scroll to it in the dry run.
- Do not press «تصدير» for real on Windows during the take: the Windows share dialog would cover the app (dry run it once to see that it opens). Hover only.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كل ما لوّنته في الكتب، في خريطة واحدة. | Everything you highlighted in books, on one map. |
| 0:06–0:13 | افتح «مكتبة التراث»، ثم بطاقة «دفتر الفوائد». | Open the Turath library, then the “Benefits notebook” card. |
| 0:13–0:20 | في أعلى الدفتر أيقونة «خريطة الفوائد». اضغطها. | At the top of the notebook is the “Benefits map” icon. Press it. |
| 0:20–0:28 | ثلاث خانات: «الإجمالي»، و«مع ملاحظة»، و«تغيّر موضعها» إن تغيّر نص الصفحة. | Three tiles: “Total”, “With a note”, and “Moved” when a page's text changed. |
| 0:28–0:37 | ثم أشرطة «حسب اللون»: فائدة، شرح، للحفظ والمراجعة، مهم جدًا، سؤال أو إشكال. | Then bars “By colour”: benefit, explanation, to memorize, very important, question. |
| 0:37–0:44 | وتحتها «حسب التصنيف» و«حسب الكتاب» و«حسب المؤلف». | Below them “By category”, “By book” and “By author”. |
| 0:44–0:51 | وزر «تصدير» يجمعها نصًّا واحدًا ويفتح نافذة المشاركة. | The “Export” button gathers them into one text and opens the share window. |
| 0:51–0:55 | وإن لم تلوّن شيئًا بعد ترى «لا فوائد بعد». | If you haven't highlighted anything yet, you see “No benefits yet”. |
| 0:55–1:00 | غدًا: كتابان جنبًا إلى جنب. | Tomorrow: two books side by side. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu | search box | type `مكتبة التراث` | focused:  | 1.5 s | Type at a human pace; one result «مكتبة التراث» shows. |
| 5 | 0:10.5 | Side menu | result «مكتبة التراث» | click | text: مكتبة التراث | 1.5 s | Menu closes and the section opens. |
| 6 | 0:12 | Desktop library (tab 1) | card «دفتر الفوائد» | click | text: دفتر الفوائد | 2.0 s | Scroll first if the card is below the fold (dry run). |
| 7 | 0:14 | Benefits notebook «دفتر الفوائد» | icon (tooltip «خريطة الفوائد»), app bar | hover | name: خريطة الفوائد | 2.5 s |  |
| 8 | 0:17 | Benefits notebook | icon «خريطة الفوائد» | click | name: خريطة الفوائد | 3.0 s |  |
| 9 | 0:20 | Benefits map «خريطة الفوائد» | tile «الإجمالي» | hover | text: الإجمالي | 2.5 s |  |
| 10 | 0:22.5 | Benefits map | tile «مع ملاحظة» | hover | text: مع ملاحظة | 2.5 s |  |
| 11 | 0:25 | Benefits map | tile «تغيّر موضعها» | hover | text: تغيّر موضعها | 3.0 s |  |
| 12 | 0:28 | Benefits map | section «حسب اللون» (bars) | hover | text: حسب اللون | 9.0 s |  |
| 13 | 0:37 | Benefits map | list | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.55] | 3.0 s |  |
| 14 | 0:40 | Benefits map | section «حسب الكتاب» | hover | text: حسب الكتاب | 4.0 s |  |
| 15 | 0:44 | Benefits map | floating button «تصدير» | hover | text: تصدير | 11.0 s | Hover only (see prep). |
| 16 | 0:55 | Benefits map | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل فوائدك في خريطة | All your benefits on one map | ጥቅሞችዎ ሁሉ በአንድ ካርታ |
| 0:06–0:13 | «مكتبة التراث» ← «دفتر الفوائد» | Turath library → Benefits notebook | የቱራስ ቤተ መጻሕፍት → የጥቅሞች ማስታወሻ |
| 0:13–0:20 | أيقونة «خريطة الفوائد» | The “Benefits map” icon | የ«ጥቅሞች ካርታ» ምልክት |
| 0:20–0:28 | الإجمالي • مع ملاحظة • تغيّر موضعها | Total • with a note • moved | ጠቅላላ • ከማስታወሻ ጋር • የተቀየረ ቦታ |
| 0:28–0:37 | «حسب اللون»: خمسة ألوان | “By colour”: five colours | «በቀለም»፦ አምስት ቀለሞች |
| 0:37–0:44 | حسب التصنيف • الكتاب • المؤلف | By category • book • author | በምድብ • በመጽሐፍ • በደራሲ |
| 0:44–0:51 | «تصدير» ← نافذة المشاركة | “Export” → share window | «ላክ» → የማጋሪያ መስኮት |
| 0:51–0:55 | «لا فوائد بعد» | “No benefits yet” | «ገና ጥቅም የለም» |
| 0:55–1:00 | غدًا: كتابان جنبًا إلى جنب | Tomorrow: two books side by side | ነገ፦ ሁለት መጻሕፍት ጎን ለጎን |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P4 (Medium): opened from one book's notebook, the title names the book but the tiles and bars still count every book.

## Windows vs Android

Android opens the phone share sheet; Windows opens the Windows share dialog (not filmed). On Windows the library is the tabbed desktop library.

## Changed from the syllabus after checking the code

- The code has five colours, not six: «سؤال / إشكال» is one colour.
- On Windows «مكتبة التراث» opens the desktop library shell; the notebook card is on its first tab's page.
- «تصدير» is a floating button at the bottom, hovered only.
- Friday check: LRN-P4 (Medium) is still open; if it gets fixed, the book-scoped map's numbers change — re-check the tiles before recording.

Code: lib/screens/study_benefits_map_screen.dart (study_map_title, _summaryRow study_map_total / with_note / orphans, _colorLabelKeys turath_annotation_type_*, study_map_by_category / book / author, FAB study_map_export_action, study_map_empty, study_map_nothing_to_export); lib/screens/turath_study_notebook_screen.dart:108 (insights icon tooltip study_map_title); lib/screens/turath_library_screen.dart:156 (card); lib/screens/desktop/desktop_library_screen.dart:13 (turathLibraryEntry).
