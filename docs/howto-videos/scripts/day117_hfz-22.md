# Day 117 · HFZ-22 · ملف الطالب / Student details, extra fields and Excel

Amharic title: የተማሪው ፋይል (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** لكل طالب ملفه: بياناته، وخانات تضيفها أنت، وورقة Excel لولي أمره.
- **English:** Each student has a file: details, fields you add yourself, and an Excel sheet for the parent.
- **Amharic (needs native check):** እያንዳንዱ ተማሪ ፋይል አለው፦ መረጃ፣ እርስዎ የሚጨምሩት መስክ፣ ለወላጅ የExcel ሉህ።

## Before recording

- Test student «أحمد» from day 116 (age 10, progress «جزء عمّ كاملًا», no phone, no extra fields). Start on «أستاذ التحفيظ».
- Dry run the export: the Windows share dialog must open for «طالب_أحمد.xlsx».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | لكل طالب ملفه: بياناته، وخانات تضيفها أنت، وورقة Excel لولي أمره. | Each student has a file: details, fields you add yourself, and an Excel sheet for the parent. |
| 0:07–0:14 | اضغط بطاقة الطالب. في الأعلى: رقم ولي الأمر، والعمر، والتقدم، وتاريخ الإضافة بالهجري. | Click the student's card. At the top: guardian's phone, age, progress, and the Hijri date added. |
| 0:14–0:23 | اضغط القلم «تعديل البيانات». غيّر التقدم مثلًا إلى جزء عمّ وتبارك، ثم «حفظ». | Click the pencil, “Edit details”. Change the progress, for example to Juz' Amma and Tabarak, then “Save”. |
| 0:23–0:32 | اضغط «إضافة خانة» في الأسفل: عنوان وملاحظة، مثل الحضور: غاب يوم الأحد. ثم «إضافة». | Click “Add field” at the bottom: a title and a note, like Attendance: absent on Sunday. Then “Add”. |
| 0:32–0:38 | اضغط الخانة نفسها لتعديلها متى شئت. | Click the field itself to edit it any time. |
| 0:38–0:46 | وسلة المهملات تحذفها، مع «تراجع» لخمس ثوانٍ إن غيّرت رأيك. | The bin deletes it, with “Undo” for five seconds if you change your mind. |
| 0:46–0:55 | زر المشاركة «تصدير Excel» يجهّز ورقة هذا الطالب وحده، لترسلها إلى ولي أمره. | The share button, “Export to Excel”, prepares this student's own sheet, to send to the parent. |
| 0:55–1:00 | غدًا: «شهاداتي». | Tomorrow: My certificates. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Hifz teacher «أستاذ التحفيظ» | (hold) | wait |  | 7.0 s |  |
| 2 | 0:07 | Hifz teacher | card «أحمد» | click | text: أحمد | 1.5 s |  |
| 3 | 0:09 | Student «أحمد» | info card (رقم ولي الأمر، العمر، التقدم، التاريخ) | hover | text: التاريخ | 5.0 s |  |
| 4 | 0:14.5 | Student | pencil «تعديل البيانات» (app bar) | click | name: تعديل البيانات | 1.5 s |  |
| 5 | 0:17 | Dialog «تعديل بيانات الطالب» | progress field (text «جزء عمّ كاملًا») | type `جزء عمّ وتبارك` | text: جزء عمّ كاملًا | 3.0 s | Replaces the field's text (click it, Ctrl+A, then type, if the runner doesn't replace). |
| 6 | 0:20.5 | Dialog «تعديل بيانات الطالب» | button «حفظ» | click | text: حفظ | 2.5 s |  |
| 7 | 0:23.5 | Student | button «إضافة خانة» (bottom) | click | text: إضافة خانة | 1.5 s |  |
| 8 | 0:25.5 | Dialog «إضافة خانة» | field «العنوان» | type `الحضور` | text: العنوان | 1.5 s |  |
| 9 | 0:27.5 | Dialog «إضافة خانة» | field «الملاحظة» | type `غاب يوم الأحد` | text: الملاحظة | 2.0 s |  |
| 10 | 0:30 | Dialog «إضافة خانة» | button «إضافة» | click | text: إضافة | 2.0 s | «إضافة خانة» behind the dialog also contains «إضافة»; click the dialog's button. |
| 11 | 0:32.5 | Student | field card «الحضور» | hover | text: الحضور | 5.0 s | Hover only; a click opens «تعديل الخانة». |
| 12 | 0:38.5 | Student | bin on the field card «الحضور» | click | fraction: [0.1, 0.52] | 2.0 s | Unlabeled icon at the card's left end; check its position in the dry run. Snackbar «حُذفت الخانة» with «تراجع». |
| 13 | 0:41 | Student | «تراجع» in the snackbar | click | text: تراجع | 4.0 s | The field comes back. |
| 14 | 0:46.5 | Student | share icon «تصدير Excel» (app bar) | click | name: تصدير Excel | 5.0 s | Windows share dialog with «طالب_أحمد.xlsx». Don't pick a target. |
| 15 | 0:52 | Windows share dialog | close it | key `Escape` | focused:  | 3.0 s |  |
| 16 | 0:55 | Student | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | ملف لكل طالب | A file for each student | ለእያንዳንዱ ተማሪ ፋይል |
| 0:07–0:14 | ولي الأمر • العمر • التقدم • التاريخ | Guardian • age • progress • date | አሳዳጊ • ዕድሜ • እድገት • ቀን |
| 0:14–0:23 | «تعديل البيانات» ← «حفظ» | “Edit details” → Save | «መረጃ አርትዕ» → አስቀምጥ |
| 0:23–0:32 | «إضافة خانة»: عنوان + ملاحظة | “Add field”: title + note | «መስክ ጨምር»፦ ርዕስ + ማስታወሻ |
| 0:32–0:38 | اضغط الخانة لتعديلها | Click a field to edit it | ለማረም መስኩን ይጫኑ |
| 0:38–0:46 | حذف مع «تراجع» 5 ثوانٍ | Delete with 5-second “Undo” | ሰርዝ ከ5 ሰከንድ «ተመለስ» ጋር |
| 0:46–0:55 | «تصدير Excel» لهذا الطالب | “Export to Excel” for this student | ለዚህ ተማሪ «ወደ Excel ላክ» |
| 0:55–1:00 | غدًا: «شهاداتي» | Tomorrow: My certificates | ነገ፦ «የምስክር ወረቀቶቼ» |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P3 (High): the field bin deleted at once — fixed in PR #16 (merged): «حُذفت الخانة» with «تراجع» for 5 s.
- HFZ-P5 (Medium): the Excel sheet can only be shared, not saved.
- HFZ-P13 (Medium): Excel headers and the file name are Arabic only.

## Windows vs Android

Same as day 116 for sharing: Windows share dialog vs the phone share sheet.

## Changed from the syllabus after checking the code

- PR #16 (merged): deleting a field shows «حُذفت الخانة» with «تراجع»; the student page also has a «حذف الطالب» button in the app bar that asks first (not clicked).
- Editing a field card («تعديل الخانة») is narrated, not done, to keep time.
- Friday check: not changed by draft PRs #14/#25; re-check the export step if HFZ-P5 (save instead of share) lands.

Code: lib/screens/hifz_student_detail_screen.dart (_editStudentInfo hz_edit_student, save_action; _fieldDialog hz_add_field / hz_edit_field, hz_field_title, hz_field_note, add; _deleteField showUndoSnackBar field_deleted_undo; app bar tooltips hz_export_excel, hz_edit_details, hz_delete_student; info rows hz_guardian_phone, hz_age, hz_progress, date_label; hz_extra_fields, hz_no_extra_fields); lib/widgets/delete_confirm.dart (undo_action); lib/services/hifz_export_service.dart (طالب_<name>.xlsx, hz_export_failed).
