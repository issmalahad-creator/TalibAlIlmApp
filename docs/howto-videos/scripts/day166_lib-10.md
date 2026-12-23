# Day 166 · LIB-10 · التظليل بلمسة واحدة / Highlight with one tap

Amharic title: በአንድ ንክኪ ማድመቅ (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ظلّل الجملة المهمّة بلمسة واحدة، وتُحفظ فورًا.
- **English:** Highlight an important sentence with one tap, and it's saved at once.
- **Amharic (needs native check):** አስፈላጊውን ዓረፍተ ነገር በአንድ ንክኪ ያድምቁ፣ ወዲያውኑም ይቀመጣል።

## Before recording

- Start in the reader of the day-160 book, opened as library › «الأقسام» › «العقيدة» › first book › «بدء القراءة», so four Esc presses lead back to the library home. Internet on: the library catalogue, book pages and online search come from turath.io.
- Reader on page 12, no highlights on the page yet, pen colour yellow (the pen button bottom-left is amber).
- Dry run: pick a line around 30 % from the top that holds one short sentence, and set the drag ends so the selection stops at its full stop.
- Keep the green highlight at the end: days 168-169 use it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ظلّل الجملة المهمّة بلمسة واحدة، وتُحفظ فورًا. | Highlight an important sentence with one tap, and it's saved at once. |
| 0:06–0:14 | حدّد جملة: على الهاتف اضغط مطوّلًا على كلمة واسحب المقبضين. وعلى ويندوز اسحب بالفأرة، ثم انقر بالزر الأيمن. | Select a sentence: on the phone, long-press a word and drag the handles. On Windows, drag with the mouse, then right-click. |
| 0:14–0:22 | يظهر شريط صغير: خمس نقاط ملوّنة، ثم ملاحظة ونسخ ونشر. | A small bar appears: five coloured dots, then note, copy and share. |
| 0:22–0:30 | اضغط النقطة الصفراء: ظُلّل النص وحُفظ، وتظهر رسالة «ظُلِّل وحُفظ» ومعها «تراجع». | Press the yellow dot: the text is highlighted and saved, and “Highlighted and saved” appears with “Undo”. |
| 0:30–0:37 | اضغط «تراجع» فيزول التظليل. ثم حدّد الجملة نفسها، واختر النقطة الخضراء. | Press Undo and the highlight goes. Then select the same sentence and choose the green dot. |
| 0:37–0:45 | فوق النص تظهر شريحة صغيرة: نقطة باللون وأول كلمات التظليل. هذه علامات الصفحة. | Above the text a small chip appears: a dot in the colour and the first words. These are the page's marks. |
| 0:45–0:56 | ولكل لون معنى: الأصفر «فائدة»، والأزرق «شرح»، والأخضر «للحفظ والمراجعة»، والأحمر «مهم جدًا»، والبنفسجي «سؤال / إشكال». | Each colour has a meaning: yellow Benefit, blue Explanation, green To memorise and review, red Very important, purple Question. |
| 0:56–1:01 | والتطبيق يتذكّر آخر لون استعملته. | And the app remembers the last colour you used. |
| 1:01–1:06 | غدًا: الملاحظة والنسخ والمشاركة. | Tomorrow: note, copy and share. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Reader, page 12 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Reader | one sentence of the text (mouse drag, right to left) | drag {'to_fraction': [0.3, 0.3], 'seconds': 1.2} | fraction: [0.95, 0.3] | 1.5 s | Calibrate the ends in the dry run. |
| 3 | 0:10.5 | Reader (text selected) | inside the selection | right_click | fraction: [0.62, 0.3] | 3.0 s | Windows shows the colour bar only on right-click (LIB-P13). On the phone it appears by itself. |
| 4 | 0:15 | Reader › colour bar | the five dots | hover | fraction: [0.62, 0.36] | 7.0 s | Then the «أضف ملاحظة» / «نسخ» / «نشر» icons at its left end. The colour dots have no names (LIB-P22): in RTL they run, from the right, yellow «فائدة», blue «شرح», green «للحفظ والمراجعة», red «مهم جدًا», purple «سؤال / إشكال». Calibrate the position in the dry run. |
| 5 | 0:23 | Reader › colour bar | yellow dot (rightmost) | click | fraction: [0.74, 0.36] | 0.5 s | The colour dots have no names (LIB-P22): in RTL they run, from the right, yellow «فائدة», blue «شرح», green «للحفظ والمراجعة», red «مهم جدًا», purple «سؤال / إشكال». Calibrate the position in the dry run. |
| 6 | 0:24 | Reader | snackbar «ظُلِّل وحُفظ» with «تراجع» | wait_for | text: ظُلِّل وحُفظ | 1.0 s | The snackbar stays 3 s: press «تراجع» within it. |
| 7 | 0:26 | Reader | snackbar action «تراجع» | click | text: تراجع | 2.5 s | Highlight disappears. If the 3 s ran out, highlight again and press «تراجع» sooner. |
| 8 | 0:31 | Reader | same sentence | drag {'to_fraction': [0.3, 0.3], 'seconds': 1.2} | fraction: [0.95, 0.3] | 1.0 s |  |
| 9 | 0:33 | Reader (text selected) | inside the selection | right_click | fraction: [0.62, 0.3] | 1.5 s |  |
| 10 | 0:35 | Reader › colour bar | green dot (third from the right) | click | fraction: [0.62, 0.36] | 2.0 s | The colour dots have no names (LIB-P22): in RTL they run, from the right, yellow «فائدة», blue «شرح», green «للحفظ والمراجعة», red «مهم جدًا», purple «سؤال / إشكال». Calibrate the position in the dry run. |
| 11 | 0:38 | Reader | new chip above the text (green dot + first words) | hover | fraction: [0.84, 0.165] | 6.0 s |  |
| 12 | 0:46 | Reader | another line (only to show the dots again) | drag {'to_fraction': [0.45, 0.42], 'seconds': 1.0} | fraction: [0.95, 0.42] | 1.0 s |  |
| 13 | 0:48 | Reader (text selected) | inside the selection | right_click | fraction: [0.7, 0.42] | 1.0 s |  |
| 14 | 0:49.5 | Reader › colour bar | dots, right to left, as the narration names them | hover | fraction: [0.62, 0.48] | 6.0 s | Hover only. The colour dots have no names (LIB-P22): in RTL they run, from the right, yellow «فائدة», blue «شرح», green «للحفظ والمراجعة», red «مهم جدًا», purple «سؤال / إشكال». Calibrate the position in the dry run. |
| 15 | 0:57 | Reader › colour bar | the bold heading (outside the bar: closes it without a highlight) | click | fraction: [0.5, 0.13] | 1.5 s | Not Esc: in the library shell Esc goes back a screen. |
| 16 | 0:59 | Reader | pen button bottom-left (now green: last colour used) | hover | name: قلم التظليل | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | التظليل بلمسة واحدة | One-tap highlighting | በአንድ ንክኪ ማድመቅ |
| 0:06–0:14 | حدّد ← ويندوز: الزر الأيمن | Select → Windows: right-click | ይምረጡ → ዊንዶውስ፦ የቀኝ ጠቅታ |
| 0:14–0:22 | خمس نقاط • ملاحظة • نسخ • نشر | Five dots • note • copy • share | አምስት ነጥቦች • ማስታወሻ • ቅዳ • አጋራ |
| 0:22–0:30 | الأصفر ← «ظُلِّل وحُفظ» | Yellow → “Highlighted and saved” | ቢጫ → «ደመቀ እና ተቀመጠ» |
| 0:30–0:37 | «تراجع» ثم الأخضر | “Undo”, then green | «ቀልብስ»፣ ከዚያ አረንጓዴ |
| 0:37–0:45 | شريحة فوق النص = علامة الصفحة | Chip above the text = page mark | ከጽሑፉ በላይ ያለ ቺፕ = የገጹ ምልክት |
| 0:45–0:56 | فائدة • شرح • للحفظ • مهم جدًا • سؤال | Benefit • Explain • Memorise • Important • Question | ጥቅም • ማብራሪያ • ለማስታወስ • በጣም አስፈላጊ • ጥያቄ |
| 0:56–1:01 | آخر لون محفوظ | Last colour remembered | የመጨረሻው ቀለም ይታወሳል |
| 1:01–1:06 | غدًا: ملاحظة ونسخ ومشاركة | Tomorrow: note, copy, share | ነገ፦ ማስታወሻ፣ መቅዳት፣ ማጋራት |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P13 (Medium): on Windows the colour bar shows only on right-click of the selection; share and the voice's diacritiser also need checks.
- LIB-P22 (Improvement): the five dots have no tooltip or label, so the colours' meanings are not shown on screen.

## Windows vs Android

Windows: drag with the mouse, then right-click inside the selection for the bar; no vibration. Phone: long-press and handles, the bar appears by itself with a light vibration.

## Changed from the syllabus after checking the code

- On Windows the bar is opened by right-clicking the selection; the step is scripted that way.
- The colour bar is closed by clicking the heading, not Esc (Esc leaves the reader inside the library shell).
- The «فائدة» colour is amber-yellow on screen (AppColors.studyAnnotation benefit #D97706).
- Friday check: LIB-P13 (Medium) may make the bar appear by itself after a mouse selection (drop the right-clicks) and LIB-P22 may give the dots names (switch their finds to name).

Code: lib/screens/turath_reader_screen.dart (contextMenuBuilder → _QuickHighlightBar: StudyAnnotationColors.all dots, turath_add_note_action / copy_action / share_action; _quickHighlight → turath_highlight_saved + undo_action, 3 s; _setPenColor pref; PageMarksBar via _pageMarks); lib/models/turath_models.dart (StudyAnnotationColors order); lib/theme/app_theme.dart (studyAnnotationColors); lib/widgets/annotated_page_text.dart (PageMarksBar).
