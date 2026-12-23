# Day 227 · STR-18 · الأنشطة / Activities: add, edit, delete

Amharic title: እንቅስቃሴዎች፦ መጨመር፣ ማስተካከል፣ መሰረዝ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** درسٌ ألقيته أو جولة دعوية؟ سجّلها هنا شهرًا بشهر.
- **English:** Gave a lesson or went on a da'wah visit? Log it here, month by month.
- **Amharic (needs native check):** ትምህርት ሰጥተዋል ወይስ የዳዕዋ ጉብኝት አድርገዋል? እዚህ በየወሩ ይመዝግቡት።

## Before recording

- Start layout «الرئيسية» (tabbed Home with the bottom bar «الرئيسية · الأنشطة · الأهداف · الكتاب · المزيد»): side menu → «ملفي والإعدادات» → start screen, as in day 9. Switch back to the Mushaf start after the tabbed days (223-233).
- Home tab open, Arabic. «الأنشطة» tab may be empty or have older items this month.
- Draft PR #16 merged (swipe shows «تراجع»). Without it, the swipe deletes at once.
- Swipe with the mouse: press on the card and drag it sideways (Dismissible accepts mouse drags). Practise in the dry run.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | درسٌ ألقيته أو جولة دعوية؟ سجّلها هنا شهرًا بشهر. | Gave a lesson or went on a da'wah visit? Log it here, month by month. |
| 0:06–0:13 | اضغط تبويب «الأنشطة» في الأسفل، ثم زر «إضافة نشاط». | Tap the Activities tab at the bottom, then the Add Activity button. |
| 0:13–0:21 | من «نوع النشاط» اختر: درس علمي، أو محاضرة، أو خطبة، أو جولة دعوية، أو مسلم جديد. | From Activity Type choose: a lesson, a lecture, a sermon, a da'wah visit, or a new Muslim. |
| 0:21–0:30 | سطر التاريخ يقبل يومًا من الستين يومًا الماضية. ثم اكتب «العنوان / الوصف»، و«عدد المستفيدين» للدروس والمحاضرات. | The date row takes any day in the last sixty days. Then fill Title / Description, and the number of beneficiaries for lessons and lectures. |
| 0:30–0:36 | اضغط «إضافة»: يظهر النشاط في قائمة الشهر. | Tap Add: the activity shows in this month's list. |
| 0:36–0:44 | اضغط النشاط لتعديله، غيّر ما تريد، ثم «حفظ التعديلات». | Tap the activity to edit it, change what you need, then Save Changes. |
| 0:44–0:54 | ولحذفه اسحبه إلى الجانب. تظهر رسالة فيها «تراجع» لبضع ثوانٍ إن أخطأت. | To delete it, swipe it sideways. A message with Undo shows for a few seconds in case it was a mistake. |
| 0:54–1:02 | غدًا: الأهداف الشهرية وكيف تعدّ تقدّمك. | Tomorrow: monthly goals and counting your progress. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Home «الرئيسية» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Home | bottom tab «الأنشطة» | click | text: الأنشطة | 3.0 s | Bottom bar, second item. Title «أنشطة {الشهر}». |
| 3 | 0:10 | Activities «أنشطة …» | button «إضافة نشاط» | click | text: إضافة نشاط | 3.0 s |  |
| 4 | 0:13 | Add activity «إضافة نشاط» | dropdown «نوع النشاط» | click | text: نوع النشاط | 4.0 s | List of six types opens. |
| 5 | 0:18 | Add activity › type list | option «درس علمي» | click | text: درس علمي | 3.0 s |  |
| 6 | 0:21 | Add activity | row «التاريخ الهجري: …» | hover | text: التاريخ الهجري | 3.0 s | Hover only; keep today. |
| 7 | 0:24 | Add activity | field «العنوان / الوصف» | click | text: العنوان / الوصف | 0.5 s |  |
| 8 | 0:25 | Add activity | field «العنوان / الوصف» | type `درس في الأربعين النووية` | focused:  | 2.0 s |  |
| 9 | 0:27 | Add activity | field «عدد المستفيدين (تقريبي)» | click | text: عدد المستفيدين | 0.5 s |  |
| 10 | 0:28 | Add activity | field «عدد المستفيدين (تقريبي)» | type `25` | focused:  | 2.0 s |  |
| 11 | 0:30 | Add activity | button «إضافة» | click | text: إضافة | 5.0 s | Match the button «إضافة» exactly, not the title «إضافة نشاط». Back on the list. |
| 12 | 0:36 | Activities | item «درس في الأربعين النووية» | click | text: درس في الأربعين النووية | 2.0 s | «تعديل نشاط» opens. |
| 13 | 0:38 | Edit activity «تعديل نشاط» | field «عدد المستفيدين (تقريبي)» | type `30` | text: 25 | 3.0 s |  |
| 14 | 0:41 | Edit activity | «حفظ التعديلات» | click | text: حفظ التعديلات | 3.0 s |  |
| 15 | 0:44 | Activities | item «درس في الأربعين النووية» | drag {'dx': -320, 'dy': 0, 'duration_s': 0.6} | text: درس في الأربعين النووية | 4.0 s | Press and drag the card sideways; a red bin shows under it. With PR #16 a SnackBar «حُذف النشاط» with «تراجع» appears. |
| 16 | 0:48 | Activities | SnackBar «تراجع» | click | text: تراجع | 6.0 s | Brings the item back, so the demo keeps its data. |
| 17 | 0:54 | Activities | (hold) | wait |  | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | سجّل أنشطتك شهرًا بشهر | Log your activities month by month | እንቅስቃሴዎችዎን በየወሩ ይመዝግቡ |
| 0:06–0:13 | «الأنشطة» ← «إضافة نشاط» | Activities → Add Activity | «እንቅስቃሴዎች» → «እንቅስቃሴ ጨምር» |
| 0:13–0:21 | «نوع النشاط» | Activity Type | «የእንቅስቃሴ ዓይነት» |
| 0:21–0:30 | التاريخ (60 يومًا) • العنوان • المستفيدون | Date (60 days) • title • beneficiaries | ቀን (60 ቀናት) • ርዕስ • ተጠቃሚዎች |
| 0:30–0:36 | «إضافة» | Add | «ጨምር» |
| 0:36–0:44 | اضغط للتعديل ← «حفظ التعديلات» | Tap to edit → Save Changes | ለማስተካከል ይንኩ → «ለውጦችን አስቀምጥ» |
| 0:44–0:54 | اسحب للحذف • «تراجع» لبضع ثوانٍ | Swipe to delete • Undo for a few seconds | ለመሰረዝ ያንሸራትቱ • «መልስ» ለጥቂት ሰከንዶች |
| 0:54–1:02 | غدًا: الأهداف | Tomorrow: goals | ነገ፦ ግቦች |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P6 (Medium): swipe deleted an activity at once with no undo — fixed in draft PR #16 («حُذف النشاط» with «تراجع»).
- STR-P10 (Low): activity type names are fixed Arabic text, even in other app languages.
- STR-P18 (Low): in the tabbed layout, opening «الأنشطة» from the side menu pushes a second copy; use the bottom tab.

## Windows vs Android

Swipe with a finger on Android; on Windows drag the card with the mouse or touch-pad.

## Changed from the syllabus after checking the code

- Draft PR #16: the swipe now shows «حُذف النشاط» with «تراجع» for about 5 seconds; the delete happens only if Undo isn't pressed. The syllabus said no undo.
- Save button on the add page is «إضافة»; «عدد المستفيدين (تقريبي)» shows only for «درس علمي» and «محاضرة / موعظة».
- For «مسلم جديد» the text field is labelled differently (name_details_label).

Code: lib/screens/activities_screen.dart (activities_title_word + month, Dismissible L69-79, FAB add_activity_title); lib/screens/add_activity_screen.dart (activity_type_label, date -60 d, title_desc_label, beneficiaries_count_label, notes_optional_label, add / save_changes_action); lib/models/activity_entry.dart (labels); pr_ui_changes.txt PR #16.
