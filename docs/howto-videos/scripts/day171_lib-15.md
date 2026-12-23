# Day 171 · LIB-15 · ملاحظة على هذه الصفحة / A note on the whole page

Amharic title: በዚህ ገጽ ላይ ማስታወሻ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** بعض الفوائد تخصّ الصفحة كلها، لا جملة واحدة منها.
- **English:** Some benefits belong to the whole page, not to one sentence on it.
- **Amharic (needs native check):** አንዳንድ ጥቅሞች የገጹ በሙሉ ናቸው፣ የአንድ ዓረፍተ ነገር ብቻ አይደሉም።

## Before recording

- Start in the reader of the day-160 book, opened as library › «الأقسام» › «العقيدة» › first book › «بدء القراءة», so four Esc presses lead back to the library home. Internet on: the library catalogue, book pages and online search come from turath.io.
- Reader on page 13 with day 170's red highlights; no page note on page 13 yet (the ⋮ item shows no number).
- Dry run: check that the empty-«حفظ» message «اكتب نص الملاحظة أولًا» is visible above the sheet; if it hides behind the sheet, cut that narration line in the edit.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | بعض الفوائد تخصّ الصفحة كلها، لا جملة واحدة منها. | Some benefits belong to the whole page, not to one sentence on it. |
| 0:06–0:13 | اضغط النقاط الثلاث، ثم «ملاحظة على هذه الصفحة». | Press the three dots, then “Note on this page”. |
| 0:13–0:21 | تظهر ورقة فيها اسم الكتاب ورقم الصفحة، وتحت «اختر لونًا» الألوان الخمسة. | A sheet shows the book's name and page number, and under “Pick a colour” the five colours. |
| 0:21–0:28 | لو ضغطت «حفظ» والحقل فارغ، ينبّهك التطبيق: «اكتب نص الملاحظة أولًا». | If you press Save with the field empty, the app reminds you: “Write the note text first”. |
| 0:28–0:36 | اختر الأخضر، واكتب ملاحظتك تحت «الملاحظة»، ثم «حفظ». | Pick green, write your note under “Note”, then Save. |
| 0:36–0:44 | فوق النص تظهر شريحة جديدة للملاحظة. وفي قائمة النقاط الثلاث رقم صغير بعدد ملاحظات الصفحة. | A new chip for the note appears above the text. And the three-dot menu shows a small number: the page's notes. |
| 0:44–0:53 | اضغط الشريحة: تفتح ورقة التظليل نفسها، لتغيّر اللون أو تعدّل الملاحظة أو تحذفها، بلا «تعديل النطاق». | Click the chip: the same highlight sheet opens, to recolour, edit or delete the note, without “Edit range”. |
| 0:53–1:02 | غدًا: «دفتر الفوائد»، حيث تجتمع علاماتك كلها. | Tomorrow: the Study notebook, where all your marks come together. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Reader, page 13 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Reader | ⋮ menu | click | offset_from_top_left_px: [24, 74] | 1.0 s |  |
| 3 | 0:09 | Reader › ⋮ menu | item «ملاحظة على هذه الصفحة» | click | text: ملاحظة على هذه الصفحة | 3.0 s | Sheet opens: «book · ص 13», «اختر لونًا» and the five dots. |
| 4 | 0:14 | Sheet «ملاحظة على هذه الصفحة» | line «book · ص 13» | hover | text: · ص 13 | 7.0 s | Then the eye moves to «اختر لونًا» and the dots. |
| 5 | 0:22 | Sheet «ملاحظة على هذه الصفحة» | button «حفظ» (field still empty) | click | text: حفظ | 1.0 s |  |
| 6 | 0:23.5 | Sheet | message «اكتب نص الملاحظة أولًا» | wait_for | text: اكتب نص الملاحظة أولًا | 4.0 s |  |
| 7 | 0:29 | Sheet «ملاحظة على هذه الصفحة» | green dot (third from the right) | click | fraction: [0.72, 0.62] | 1.0 s | The chosen dot gets a dark ring. The colour dots have no names (LIB-P22): in RTL they run, from the right, yellow «فائدة», blue «شرح», green «للحفظ والمراجعة», red «مهم جدًا», purple «سؤال / إشكال». Calibrate the position in the dry run. |
| 8 | 0:31 | Sheet «ملاحظة على هذه الصفحة» | field under «الملاحظة» (hint «اكتب ملاحظتك هنا...») | click | text: اكتب ملاحظتك هنا | 0.5 s |  |
| 9 | 0:32 | Sheet «ملاحظة على هذه الصفحة» | note field | type `خلاصة الصفحة: ثلاث مسائل أعود إليها` | focused:  | 2.0 s |  |
| 10 | 0:34.5 | Sheet «ملاحظة على هذه الصفحة» | button «حفظ» | click | text: حفظ | 1.5 s |  |
| 11 | 0:37 | Reader | new chip «خلاصة الصفحة…» above the text | hover | text: خلاصة الصفحة | 2.5 s |  |
| 12 | 0:40 | Reader | ⋮ menu (item «ملاحظة على هذه الصفحة» now shows badge 1) | click | offset_from_top_left_px: [24, 74] | 3.0 s |  |
| 13 | 0:43.5 | Reader › ⋮ menu | empty area outside the menu (closes it) | click | fraction: [0.6, 0.75] | 1.0 s |  |
| 14 | 0:45 | Reader | chip «خلاصة الصفحة…» | click | text: خلاصة الصفحة | 1.5 s |  |
| 15 | 0:47 | Sheet «علامة دراسة» | buttons «تعديل الملاحظة» and «حذف التظليل» (no «تعديل النطاق») | hover | text: تعديل الملاحظة | 5.5 s | «حذف التظليل» under them: hover only. |
| 16 | 0:53 | Sheet «علامة دراسة» | dim area above the sheet | click | fraction: [0.5, 0.2] | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ملاحظة للصفحة كلها | A note for the whole page | ለገጹ በሙሉ ማስታወሻ |
| 0:06–0:13 | ⋮ ← «ملاحظة على هذه الصفحة» | ⋮ → “Note on this page” | ⋮ → «በዚህ ገጽ ላይ ማስታወሻ» |
| 0:13–0:21 | الكتاب · «ص N» • «اختر لونًا» | Book · “p. N” • “Pick a colour” | መጽሐፍ · «ገጽ N» • «ቀለም ይምረጡ» |
| 0:21–0:28 | فارغ؟ «اكتب نص الملاحظة أولًا» | Empty? “Write the note text first” | ባዶ? «መጀመሪያ የማስታወሻውን ጽሑፍ ይጻፉ» |
| 0:28–0:36 | لون ← نص ← «حفظ» | Colour → text → “Save” | ቀለም → ጽሑፍ → «አስቀምጥ» |
| 0:36–0:44 | شريحة جديدة • رقم على ⋮ | New chip • a number on ⋮ | አዲስ ቺፕ • በ⋮ ላይ ቁጥር |
| 0:44–0:53 | الشريحة ← اللون • التعديل • الحذف | Chip → colour • edit • delete | ቺፕ → ቀለም • ማርትዕ • መሰረዝ |
| 0:53–1:02 | غدًا: «دفتر الفوائد» | Tomorrow: the Study notebook | ነገ፦ «የጥናት ማስታወሻ ደብተር» |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P5 (Medium): deleting a page note from this sheet has no confirm and no undo (not pressed today).

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The sheet shows «book · ص N» on one line; the default colour is yellow «فائدة» until you pick another.
- Friday check: LIB-P5 (Medium) may add a confirm or «تراجع» to «حذف التظليل» in this sheet (only hovered here).

Code: lib/screens/turath_reader_screen.dart (⋮ item turath_page_note_action with Badge _pageNotes.length; _openPageNoteSheet: turath_page_short, turath_highlight_pick_color, turath_page_note_body_label, turath_note_hint, turath_page_note_empty, save_action → addPageNote; _pageMarks label = note body; _openAnnotationSheet hides edit range when isPageLevel).
