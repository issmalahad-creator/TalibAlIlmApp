# Day 169 · LIB-13 · تعديل النطاق والحذف / Fix a highlight's range or delete it

Amharic title: የድምቀትን ክልል ማስተካከል ወይም መሰረዝ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ظلّلت كلمة زائدة أو نقصتك كلمة؟ صحّح النطاق بدل أن تبدأ من جديد.
- **English:** Highlighted one word too many, or one too few? Fix the range instead of starting over.
- **Amharic (needs native check):** አንድ ቃል በልጦ ወይም ጎድሎ አደመቁ? እንደገና ከመጀመር ይልቅ ክልሉን ያስተካክሉ።

## Before recording

- Start in the reader of the day-160 book, opened as library › «الأقسام» › «العقيدة» › first book › «بدء القراءة», so four Esc presses lead back to the library home. Internet on: the library catalogue, book pages and online search come from turath.io.
- Reader on page 12 with the blue highlight from day 168 (first chip).
- Before recording, highlight one spare phrase in purple «سؤال / إشكال» low on the page (around 72 %, below day 167's three lines): it is the one deleted.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ظلّلت كلمة زائدة أو نقصتك كلمة؟ صحّح النطاق بدل أن تبدأ من جديد. | Highlighted one word too many, or one too few? Fix the range instead of starting over. |
| 0:06–0:14 | افتح التظليل الأزرق، واضغط «تعديل النطاق». | Open the blue highlight and press “Edit range”. |
| 0:14–0:22 | يظهر شريط أعلى الصفحة: «حدّد النص الجديد لهذا التظليل»، ومعه «إلغاء». | A strip appears at the top of the page: “Select the new text for this highlight”, with “Cancel”. |
| 0:22–0:31 | حدّد النص الصحيح، ثم من قائمة التحديد اختر «تحديث النطاق». على ويندوز تفتح القائمة بالزر الأيمن. | Select the right text, then choose “Update range” from the selection menu. On Windows, right-click for the menu. |
| 0:31–0:38 | تظهر رسالة «تم تحديث نطاق التظليل»، ويتحرّك اللون إلى النص الجديد، وتبقى ملاحظتك. | “Highlight range updated” appears, the colour moves to the new text, and your note stays. |
| 0:38–0:47 | وللحذف: افتح التظليل البنفسجي، واضغط «حذف التظليل». يختفي فورًا. | To delete: open the purple highlight and press “Delete highlight”. It's gone at once. |
| 0:47–0:54 | انتبه: لا يسألك التطبيق قبل الحذف، فاضغطه وأنت متأكّد. | Careful: the app doesn't ask before deleting, so press it only when you're sure. |
| 0:54–1:00 | غدًا: قلم التظليل. | Tomorrow: the highlighter pen. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Reader, page 12 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Reader | first chip (the blue highlight) | click | fraction: [0.84, 0.165] | 1.5 s |  |
| 3 | 0:09.5 | Sheet «علامة دراسة» | button «تعديل النطاق» | click | text: تعديل النطاق | 2.0 s |  |
| 4 | 0:12.5 | Reader (edit-range mode) | strip «حدّد النص الجديد لهذا التظليل…» | wait_for | text: حدّد النص الجديد | 2.0 s | The blue highlight pulses while you choose. |
| 5 | 0:15 | Reader (edit-range mode) | the strip text | hover | text: حدّد النص الجديد | 4.0 s |  |
| 6 | 0:19.5 | Reader (edit-range mode) | «إلغاء» on the strip (do not press) | hover | text: إلغاء | 2.5 s |  |
| 7 | 0:23 | Reader (edit-range mode) | the same sentence plus the next few words | drag {'to_fraction': [0.25, 0.36], 'seconds': 1.4} | fraction: [0.95, 0.33] | 1.0 s | The strip pushes the text down ~6 %; calibrate in the dry run. |
| 8 | 0:26 | Reader (text selected) | inside the selection | right_click | fraction: [0.6, 0.34] | 1.5 s | Menu: the system items plus «تحديث النطاق». |
| 9 | 0:28 | Reader › selection menu | item «تحديث النطاق» | click | text: تحديث النطاق | 1.0 s | The strip text also contains «تحديث النطاق»: take the menu item. |
| 10 | 0:30 | Reader | message «تم تحديث نطاق التظليل» | wait_for | text: تم تحديث نطاق التظليل | 2.0 s |  |
| 11 | 0:33 | Reader | the blue highlight on its new range | hover | fraction: [0.6, 0.3] | 5.0 s |  |
| 12 | 0:39 | Reader | the purple highlighted phrase (low on the page) | click | fraction: [0.6, 0.72] | 1.5 s | Or its chip, the LAST one in the marks bar (page 12 also holds day 167's note highlight). |
| 13 | 0:41.5 | Sheet «علامة دراسة» (type «سؤال / إشكال») | button «حذف التظليل» | hover | text: حذف التظليل | 2.0 s |  |
| 14 | 0:44 | Sheet «علامة دراسة» | button «حذف التظليل» | click | text: حذف التظليل | 2.0 s | Sheet closes; the purple highlight and its chip are gone. |
| 15 | 0:47 | Reader | where the purple highlight was | hover | fraction: [0.6, 0.72] | 12.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | صحّح النطاق، لا تبدأ من جديد | Fix the range, don't start over | ክልሉን ያስተካክሉ፣ እንደገና አይጀምሩ |
| 0:06–0:14 | افتحه ← «تعديل النطاق» | Open it → “Edit range” | ይክፈቱት → «ክልል አርትዕ» |
| 0:14–0:22 | شريط: حدّد النص الجديد • «إلغاء» | Strip: select the new text • “Cancel” | አሞሌ፦ አዲሱን ጽሑፍ ይምረጡ • «ሰርዝ» |
| 0:22–0:31 | حدّد ← «تحديث النطاق» | Select → “Update range” | ይምረጡ → «ክልል አዘምን» |
| 0:31–0:38 | «تم تحديث نطاق التظليل» | “Highlight range updated” | «የድምቀቱ ክልል ተዘምኗል» |
| 0:38–0:47 | «حذف التظليل» ← يختفي | “Delete highlight” → gone | «ድምቀት ሰርዝ» → ጠፋ |
| 0:47–0:54 | لا تأكيد قبل الحذف | No confirm before deleting | ከመሰረዝ በፊት ማረጋገጫ የለም |
| 0:54–1:00 | غدًا: قلم التظليل | Tomorrow: the highlighter pen | ነገ፦ የማድመቂያ ብዕር |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P5 (Medium): «حذف التظليل» deletes at once, with no confirm and no undo.
- LIB-P13 (Medium): on Windows the selection menu with «تحديث النطاق» needs a right-click.

## Windows vs Android

Windows: right-click the new selection for «تحديث النطاق». Phone: the menu appears by itself after the selection.

## Changed from the syllabus after checking the code

- Friday check: LIB-P5 (Medium) may add a confirm dialog or a «تراجع» snackbar to «حذف التظليل»: then change step 44 and the 47-54 warning line.
- Friday check: LIB-P13 (Medium) may show the menu without a right-click; drop step 26 then.

Code: lib/screens/turath_reader_screen.dart (turath_annotation_edit_range → _editRangeId; edit banner turath_edit_range_banner + cancel_action; contextMenuBuilder with _editRangeId → turath_update_range_action → _confirmEditRange → turath_range_updated_toast; turath_annotation_delete → deleteAnnotation); lib/repositories/turath_repository.dart (updateAnnotationRange keeps the note).
