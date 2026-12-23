# Day 116 · HFZ-21 · أستاذ التحفيظ: قائمة الطلاب / Hifz teacher: build your class list

Amharic title: የሂፍዝ መምህር፦ የተማሪዎች ዝርዝር (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تدرّس حلقة تحفيظ؟ احفظ طلابك وتقدّمهم في قائمة واحدة.
- **English:** Teaching a hifz circle? Keep your students and their progress in one list.
- **Amharic (needs native check):** የሂፍዝ ክፍል ያስተምራሉ? ተማሪዎችዎንና እድገታቸውን በአንድ ዝርዝር ይያዙ።

## Before recording

- Seed three test students in «أستاذ التحفيظ» before recording (for example «عبد الله», «يوسف», «مريم», each with a short progress line), so the fourth one makes the search box appear. Leave «رقم ولي الأمر» empty: no phone numbers on camera.
- Start on the Mushaf home. «أستاذ التحفيظ» is not in the side menu search (HFZ-P15): it is a tile in «ملفي والإعدادات»; find how far to scroll to it in the dry run.
- Dry run the export once: the Windows share dialog must open for «قائمة_الطلاب.xlsx» (HFZ-P5). Afterwards delete the test student «أحمد» if a clean list is needed for retakes (day 117 uses it).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | تدرّس حلقة تحفيظ؟ احفظ طلابك وتقدّمهم في قائمة واحدة. | Teaching a hifz circle? Keep your students and their progress in one list. |
| 0:07–0:15 | افتح «ملفي والإعدادات» من القائمة، ثم بطاقة «أستاذ التحفيظ». بلا طلاب ترى: اضغط + لإضافة طالب. | Open Profile & settings from the menu, then the Hifz Teacher tile. With no students it says: tap + to add one. |
| 0:15–0:24 | اضغط الزر المستدير +. في «طالب جديد»: اسم الطالب، ورقم ولي الأمر، وعمره، وتقدّمه. | Click the round + button. In “New student”: the name, the guardian's phone, the age and the progress. |
| 0:24–0:32 | اكتب الاسم والعمر والتقدم، ثم «إضافة». يظهر الطالب ببطاقة فيها تقدّمه. | Type the name, age and progress, then “Add”. The student appears on a card with the progress. |
| 0:32–0:39 | بعد ثلاثة طلاب يظهر مربع «ابحث باسم الطالب...». اكتب جزءًا من الاسم لتصفية القائمة. | After three students a search box appears. Type part of a name to filter the list. |
| 0:39–0:47 | زر المشاركة في الأعلى «تصدير كل الطلاب (Excel)» يجهّز ملف «قائمة الطلاب» وتفتح نافذة المشاركة. | The share button at the top, “Export all students (Excel)”, prepares the class list file and opens the share window. |
| 0:47–0:56 | وللحذف اسحب البطاقة جانبًا. يسألك التطبيق أولًا باسم الطالب، فاضغط «إلغاء» إن لم ترد الحذف. | To delete, drag a card sideways. The app asks first, naming the student; click “Cancel” if you don't want to delete. |
| 0:56–1:02 | غدًا: ملف الطالب وخاناته. | Tomorrow: the student's file and its fields. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.5 s |  |
| 2 | 0:07 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:08.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:09.5 | Side menu › search | search box | type `ملفي والإعدادات` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:11 | Side menu › search | result «ملفي والإعدادات» | click | text: ملفي والإعدادات | 1.5 s | Menu closes and the section opens. |
| 6 | 0:12 | Profile «ملفي والإعدادات» | tile «أستاذ التحفيظ» | click | text: أستاذ التحفيظ | 2.0 s | Scroll the profile page down first (mouse wheel) if the tile grid is below the fold; set this in the dry run. |
| 7 | 0:16 | Hifz teacher «أستاذ التحفيظ» | round + button (bottom left) | click | offset_from_bottom_left_px: [44, -44] | 1.5 s | The FAB has no label or tooltip; check its position in the dry run (RTL puts it bottom-left). |
| 8 | 0:18.5 | Dialog «طالب جديد» | field «اسم الطالب» | type `أحمد` | text: اسم الطالب | 1.5 s | Click the field, then type. «رقم ولي الأمر» stays empty. |
| 9 | 0:24.5 | Dialog «طالب جديد» | field «عمر الطالب» | type `10` | text: عمر الطالب | 1.0 s |  |
| 10 | 0:26.5 | Dialog «طالب جديد» | field «التقدم (كم جزء / أين وصل في القاعدة)» | type `جزء عمّ كاملًا` | text: التقدم (كم جزء | 2.0 s |  |
| 11 | 0:29 | Dialog «طالب جديد» | button «إضافة» | click | text: إضافة | 3.0 s | Card «أحمد — جزء عمّ كاملًا» joins the list; the search box appears above it. |
| 12 | 0:33.5 | Hifz teacher | search box «ابحث باسم الطالب...» | type `أح` | text: ابحث باسم الطالب... | 5.0 s | Only «أحمد» stays; leave the filter on. |
| 13 | 0:40 | Hifz teacher | share icon «تصدير كل الطلاب (Excel)» (app bar) | click | name: تصدير كل الطلاب (Excel) | 5.0 s | Spinner, then the Windows share dialog with «قائمة_الطلاب.xlsx». Don't pick a target. |
| 14 | 0:45.5 | Windows share dialog | close it | key `Escape` | focused:  | 1.5 s |  |
| 15 | 0:48 | Hifz teacher | card «أحمد» (the only one shown): click-and-drag to the right | drag {'to_fraction': [0.95, 0.2], 'seconds': 0.8} | fraction: [0.5, 0.2] | 2.0 s | Drag horizontally along the card's own row; confirm its y in the dry run. A red bar with a bin shows, then the dialog «حذف الطالب» names «أحمد». |
| 16 | 0:51.5 | Dialog «حذف الطالب» | button «إلغاء» | click | text: إلغاء | 10.5 s | The card slides back; nothing is deleted. Hold to the end. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | طلابك وتقدّمهم في قائمة | Your students and progress in one list | ተማሪዎችዎና እድገታቸው በዝርዝር |
| 0:07–0:15 | «ملفي والإعدادات» ← «أستاذ التحفيظ» | Profile & settings → Hifz Teacher | መገለጫና ቅንብሮች → የሂፍዝ መምህር |
| 0:15–0:24 | + ← «طالب جديد» | + → “New student” | + → «አዲስ ተማሪ» |
| 0:24–0:32 | الاسم • العمر • التقدم ← «إضافة» | Name • age • progress → Add | ስም • ዕድሜ • እድገት → ጨምር |
| 0:32–0:39 | أكثر من 3؟ مربع بحث | More than 3? A search box | ከ3 በላይ? የፍለጋ ሳጥን |
| 0:39–0:47 | تصدير Excel لكل الطلاب | Excel export of all students | የሁሉም ተማሪዎች Excel |
| 0:47–0:56 | اسحب للحذف • يسأل أولًا | Drag to delete • it asks first | ለመሰረዝ ይጎትቱ • መጀመሪያ ይጠይቃል |
| 0:56–1:02 | غدًا: ملف الطالب | Tomorrow: the student's file | ነገ፦ የተማሪው ፋይል |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P3 (High): one swipe deleted a student and all their notes — fixed in PR #16 (merged): it now asks first.
- HFZ-P15 (Low): «أستاذ التحفيظ» is not in the side menu or its search.
- HFZ-P5 (Medium): the Excel file can only be shared, not saved to a folder.
- HFZ-P13 (Medium): Excel headers and the file name are Arabic only.

## Windows vs Android

On Windows the swipe is a click-and-drag to the right; Android swipes. Export opens the Windows share dialog vs the phone share sheet. Number keypads for age and phone are Android-only.

## Changed from the syllabus after checking the code

- PR #16 (merged): swiping no longer deletes at once; the dialog «حذف الطالب» asks first and names the student, so the video cancels it.
- The guardian's phone field is left empty: no phone numbers on camera.
- Friday check: draft PRs #14 and #25 don't touch the teacher screens; re-check the tile's place in «ملفي والإعدادات» if HFZ-P15 (menu entry) lands, and the export step if HFZ-P5 (save to a folder) lands.
- Three students are seeded in prep so the search box (shown only with more than 3) can appear after adding the fourth; the empty-list message is narrated.

Code: lib/screens/hifz_teacher_screen.dart (_studentDialog hz_new_student, hz_student_name, hz_guardian_phone, hz_student_age, hz_progress_field, add; empty name adds nothing; hz_no_students; search shown when > 3, hz_search_student; Dismissible endToStart with confirmDismiss → hz_delete_student / hz_delete_student_body; hz_export_all; hz_no_progress); lib/widgets/delete_confirm.dart (cancel_action, delete_action); lib/screens/profile_screen.dart (teacher_hifz tile); lib/services/hifz_export_service.dart (قائمة_الطلاب.xlsx).
