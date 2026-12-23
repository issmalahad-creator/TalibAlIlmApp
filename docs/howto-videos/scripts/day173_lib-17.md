# Day 173 · LIB-17 · دفتر كتاب واحد وخريطة الفوائد / Notebook for one book, re-anchor and benefits map

Amharic title: የአንድ መጽሐፍ ደብተር እና የጥቅሞች ካርታ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** راجع فوائد كتاب واحد، وانظر إليها مجتمعة في خريطة.
- **English:** Review one book's benefits, and see them together on a map.
- **Amharic (needs native check):** የአንድ መጽሐፍ ጥቅሞችን ይገምግሙ፣ በካርታ ላይም በአንድ ላይ ይመልከቷቸው።

## Before recording

- Start on the book page of the day-160 book (library › «الأقسام» › «العقيدة» › first book). Internet on: the library catalogue, book pages and online search come from turath.io.
- It holds the marks from days 166-171, so the row «فوائدي في هذا الكتاب (N)» shows.
- A card marked «· تغيّر موضعها» appears only when the book's text changed after you highlighted; it can't be staged, so the narration describes it and the steps only hover a card. If one does show in the dry run, hover it at t=22.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | راجع فوائد كتاب واحد، وانظر إليها مجتمعة في خريطة. | Review one book's benefits, and see them together on a map. |
| 0:06–0:14 | في صفحة الكتاب يظهر سطر «فوائدي في هذا الكتاب» ومعه عددها، ما دام فيه علامات. | On the book page there's a row “My notes in this book” with their count, as long as it has marks. |
| 0:14–0:21 | اضغطه: الدفتر نفسه، لكن لهذا الكتاب وحده، وعنوانه اسم الكتاب. | Click it: the same notebook, for this book alone, titled with the book's name. |
| 0:21–0:31 | وإن تغيّر نص الصفحة بعد أن ظلّلت، تجد على البطاقة «تغيّر موضعها» وزرّ «أعد ربطها». | If the page's text changed after you highlighted, the card says “position changed” with a “Re-anchor” button. |
| 0:31–0:39 | يفتح الزرّ القارئ مع شريط التحديد، كما في «تعديل النطاق»: حدّد النص الصحيح، ثم «تحديث النطاق». | The button opens the reader with the selection strip, as in Edit range: select the right text, then Update range. |
| 0:39–0:46 | الآن اضغط أيقونة «خريطة الفوائد» في أعلى الدفتر. | Now press the “Benefits map” icon at the top of the notebook. |
| 0:46–0:55 | في الأعلى: «الإجمالي» و«مع ملاحظة» و«تغيّر موضعها»، وتحتها فوائدك حسب اللون والكتاب والمؤلف. | At the top: Total, With a note, and Position changed; below, your benefits by colour, book and author. |
| 0:55–1:00 | وزرّ «تصدير» في الأسفل يشاركها نصًّا. | And the Export button at the bottom shares them as text. |
| 1:00–1:04 | غدًا: الاستماع إلى الكتاب. | Tomorrow: listening to the book. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Book page (title = book name) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Book page | row «فوائدي في هذا الكتاب (N)» | hover | text: فوائدي في هذا الكتاب | 6.0 s |  |
| 3 | 0:14 | Book page | row «فوائدي في هذا الكتاب (N)» | click | text: فوائدي في هذا الكتاب | 1.5 s |  |
| 4 | 0:16 | Study notebook (title = book name) | search box | wait_for | text: ابحث في فوائدك | 2.0 s |  |
| 5 | 0:18.5 | Study notebook (this book) | title (book name) and the first card | hover | fraction: [0.5, 0.3] | 3.0 s |  |
| 6 | 0:22 | Study notebook (this book) | a card (or the «· تغيّر موضعها» card if one shows) | hover | fraction: [0.5, 0.45] | 8.0 s | «أعد ربطها» is not pressed: no orphan mark can be staged. |
| 7 | 0:31 | Study notebook (this book) | the card's source line | hover | fraction: [0.6, 0.52] | 7.0 s |  |
| 8 | 0:40 | Study notebook (this book) | insights icon «خريطة الفوائد» (top left) | click | name: خريطة الفوائد | 1.5 s |  |
| 9 | 0:42.5 | Benefits map «خريطة الفوائد — book» | tile «الإجمالي» | wait_for | text: الإجمالي | 2.5 s |  |
| 10 | 0:46 | Benefits map | tile «الإجمالي» | hover | text: الإجمالي | 2.0 s |  |
| 11 | 0:48.5 | Benefits map | tile «مع ملاحظة» | hover | text: مع ملاحظة | 2.0 s |  |
| 12 | 0:51 | Benefits map | tile «تغيّر موضعها» | hover | text: تغيّر موضعها | 2.0 s |  |
| 13 | 0:53 | Benefits map | section «حسب اللون» | hover | text: حسب اللون | 2.0 s |  |
| 14 | 0:56 | Benefits map | button «تصدير» (bottom; hover only, it opens sharing) | hover | text: تصدير | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | فوائد كتاب واحد | One book's benefits | የአንድ መጽሐፍ ጥቅሞች |
| 0:06–0:14 | «فوائدي في هذا الكتاب (N)» | “My notes in this book (N)” | «በዚህ መጽሐፍ ያሉ ማስታወሻዎቼ (N)» |
| 0:14–0:21 | الدفتر لهذا الكتاب وحده | The notebook for this book only | ለዚህ መጽሐፍ ብቻ ደብተሩ |
| 0:21–0:31 | «تغيّر موضعها» • «أعد ربطها» | “Position changed” • “Re-anchor” | «ቦታው ተቀይሯል» • «እንደገና አገናኝ» |
| 0:31–0:39 | حدّد من جديد ← «تحديث النطاق» | Select again → “Update range” | እንደገና ይምረጡ → «ክልል አዘምን» |
| 0:39–0:46 | أيقونة «خريطة الفوائد» | “Benefits map” icon | የ«ጥቅሞች ካርታ» አዶ |
| 0:46–0:55 | الإجمالي • مع ملاحظة • حسب اللون… | Total • with note • by colour… | ጠቅላላ • ከማስታወሻ ጋር • በቀለም… |
| 0:55–1:00 | «تصدير» ← نصّ للمشاركة | “Export” → text to share | «ላክ» → ለማጋራት ጽሑፍ |
| 1:00–1:04 | غدًا: الاستماع إلى الكتاب | Tomorrow: listen to the book | ነገ፦ መጽሐፉን ማዳመጥ |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P12 (Low): on Windows, entries opened from the side pane open inside the narrow pane (not used here).

## Windows vs Android

Same on both. «تصدير» opens the system share (Windows share window / Android share sheet).

## Changed from the syllabus after checking the code

- «أعد ربطها» is described, not pressed: an orphan mark («تغيّر موضعها») only appears when the book's text changes and can't be staged for the video.
- The map's export is the floating button «تصدير» at the bottom; it is only hovered.

Code: lib/screens/turath_book_screen.dart (turath_my_notes_in_book ($_noteCount) → TurathStudyNotebookScreen bookId/bookTitle); lib/screens/turath_study_notebook_screen.dart (study_map_title action, _EntryCard turath_annotation_orphan + turath_reanchor_action → editRangeAnnotationId); lib/screens/study_benefits_map_screen.dart (study_map_total / with_note / orphans tiles, by_color / by_category / by_book / by_author sections, FAB study_map_export_action → Share.share).
