# Day 168 · LIB-12 · فتح التظليل وتغيير لونه / Open and recolour a highlight

Amharic title: ድምቀትን መክፈት እና ቀለሙን መቀየር (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كل تظليل بطاقة صغيرة: افتحها لتراجعه أو تغيّر لونه.
- **English:** Every highlight is a small card: open it to review it or change its colour.
- **Amharic (needs native check):** እያንዳንዱ ድምቀት ትንሽ ካርድ ነው፦ ለመገምገም ወይም ቀለሙን ለመቀየር ይክፈቱት።

## Before recording

- Start in the reader of the day-160 book, opened as library › «الأقسام» › «العقيدة» › first book › «بدء القراءة», so four Esc presses lead back to the library home. Internet on: the library catalogue, book pages and online search come from turath.io.
- Reader on page 12. The green highlight from day 166 has no note and is the FIRST chip in the marks bar (it sits highest on the page).
- Keep it blue with its note at the end: day 169 edits its range.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كل تظليل بطاقة صغيرة: افتحها لتراجعه أو تغيّر لونه. | Every highlight is a small card: open it to review it or change its colour. |
| 0:06–0:13 | اضغط على النص المظلَّل، أو على شريحته فوق النص. | Click the highlighted text, or its chip above the text. |
| 0:13–0:22 | تفتح ورقة «علامة دراسة»: نوع العلامة، مثل «للحفظ والمراجعة»، ثم النص نفسه، ثم الملاحظة أو «لا توجد ملاحظة بعد». | A “Study mark” sheet opens: its type, like “To memorise and review”, the text itself, then the note or “No note yet”. |
| 0:22–0:31 | تحت «تغيير اللون» اضغط النقطة الزرقاء: تُغلق الورقة، ويصير التظليل أزرق، ونوعه «شرح». | Under “Change colour” press the blue dot: the sheet closes, the highlight turns blue, its type “Explanation”. |
| 0:31–0:40 | افتحه مرة أخرى واضغط «تعديل الملاحظة». اكتب ملاحظتك، ثم «حفظ». | Open it again and press “Edit note”. Write your note, then “Save”. |
| 0:40–0:48 | افتح الورقة من جديد: ملاحظتك ظاهرة تحت النص. | Open the sheet once more: your note shows under the text. |
| 0:48–0:56 | وفيها أيضًا «تعديل النطاق» و«حذف التظليل»، وهما درس الغد. | It also has “Edit range” and “Delete highlight”, tomorrow's lesson. |
| 0:56–1:02 | غدًا: تعديل النطاق والحذف. | Tomorrow: editing the range and deleting. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Reader, page 12 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Reader | the green highlighted sentence | click | fraction: [0.62, 0.3] | 1.5 s | A plain click on a highlight opens it. If it doesn't, click its chip. |
| 3 | 0:09.5 | Sheet «علامة دراسة» | sheet header | wait_for | text: علامة دراسة | 3.0 s |  |
| 4 | 0:14 | Sheet «علامة دراسة» | type «للحفظ والمراجعة» | hover | text: للحفظ والمراجعة | 3.0 s |  |
| 5 | 0:17.5 | Sheet «علامة دراسة» | «لا توجد ملاحظة بعد» | hover | text: لا توجد ملاحظة بعد | 4.0 s |  |
| 6 | 0:23 | Sheet «علامة دراسة» | label «تغيير اللون» | hover | text: تغيير اللون | 2.0 s |  |
| 7 | 0:26 | Sheet «علامة دراسة» | blue dot (second from the right in the row) | click | fraction: [0.83, 0.7] | 4.0 s | Sheet closes; highlight turns blue. The colour dots have no names (LIB-P22): in RTL they run, from the right, yellow «فائدة», blue «شرح», green «للحفظ والمراجعة», red «مهم جدًا», purple «سؤال / إشكال». Calibrate the position in the dry run. |
| 8 | 0:32 | Reader | first chip of the marks bar (now blue) | click | fraction: [0.84, 0.165] | 1.5 s |  |
| 9 | 0:34 | Sheet «علامة دراسة» | button «تعديل الملاحظة» | click | text: تعديل الملاحظة | 1.0 s |  |
| 10 | 0:35.5 | Dialog «تعديل الملاحظة» | note box (focused) | type `راجع شرح هذه المسألة في الباب السابق` | focused:  | 2.5 s |  |
| 11 | 0:38.5 | Dialog «تعديل الملاحظة» | button «حفظ» | click | text: حفظ | 2.0 s |  |
| 12 | 0:41 | Reader | first chip | click | fraction: [0.84, 0.165] | 1.0 s |  |
| 13 | 0:42.5 | Sheet «علامة دراسة» | the saved note under the text | hover | text: راجع شرح هذه المسألة | 5.0 s |  |
| 14 | 0:49 | Sheet «علامة دراسة» | button «تعديل النطاق» | hover | text: تعديل النطاق | 3.0 s |  |
| 15 | 0:52.5 | Sheet «علامة دراسة» | button «حذف التظليل» (do not press) | hover | text: حذف التظليل | 3.0 s |  |
| 16 | 0:56.5 | Sheet «علامة دراسة» | dim area above the sheet | click | fraction: [0.5, 0.2] | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | التظليل بطاقة تُفتح | A highlight opens as a card | ድምቀት እንደ ካርድ ይከፈታል |
| 0:06–0:13 | اضغط النص أو شريحته | Click the text or its chip | ጽሑፉን ወይም ቺፑን ይጫኑ |
| 0:13–0:22 | «علامة دراسة»: النوع • النص • الملاحظة | “Study mark”: type • text • note | «የጥናት ምልክት»፦ ዓይነት • ጽሑፍ • ማስታወሻ |
| 0:22–0:31 | «تغيير اللون» ← أزرق = «شرح» | “Change colour” → blue = “Explanation” | «ቀለም ቀይር» → ሰማያዊ = «ማብራሪያ» |
| 0:31–0:40 | «تعديل الملاحظة» ← «حفظ» | “Edit note” → “Save” | «ማስታወሻ አርትዕ» → «አስቀምጥ» |
| 0:40–0:48 | ملاحظتك تحت النص | Your note under the text | ማስታወሻዎ ከጽሑፉ በታች |
| 0:48–0:56 | «تعديل النطاق» • «حذف التظليل» | “Edit range” • “Delete highlight” | «ክልል አርትዕ» • «ድምቀት ሰርዝ» |
| 0:56–1:02 | غدًا: تعديل النطاق والحذف | Tomorrow: edit range and delete | ነገ፦ ክልል ማርትዕ እና መሰረዝ |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P5 (Medium): «حذف التظليل» deletes at once, with no confirm and no undo (not pressed today).
- LIB-P22 (Improvement): the colour dots in the sheet have no tooltip either.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Friday check: LIB-P5 (Medium) may add a confirm or «تراجع» to «حذف التظليل» in this sheet; it is only hovered here.

Code: lib/screens/turath_reader_screen.dart (_openAnnotationSheet: turath_annotation_sheet_title, _annotationTypeLabel, turath_annotation_no_note, turath_annotation_change_color → recolorAnnotation, turath_annotation_edit_note → _editAnnotationNote save_action, turath_annotation_edit_range, turath_annotation_delete); lib/widgets/annotated_page_text.dart (tap on a highlight → onTapHighlight; PageMarksBar chips).
