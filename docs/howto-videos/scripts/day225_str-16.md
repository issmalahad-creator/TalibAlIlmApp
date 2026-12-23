# Day 225 · STR-16 · إنشاء مهمة / Create a task

Amharic title: ተግባር መፍጠር (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** مهمة لها تاريخ ووقت، وقائمة تراجعها قبل أن تقول: أنجزتها.
- **English:** A task with a date, a time, and a list you check before you say: done.
- **Amharic (needs native check):** ቀንና ሰዓት ያለው ተግባር፣ ‹ጨረስኩ› ከማለትዎ በፊት የሚፈትሹት ዝርዝር ያለው።

## Before recording

- Start layout «الرئيسية» (tabbed Home with the bottom bar «الرئيسية · الأنشطة · الأهداف · الكتاب · المزيد»): side menu → «ملفي والإعدادات» → start screen, as in day 9. Switch back to the Mushaf start after the tabbed days (223-233).
- Home tab, Arabic, with NO task for today, so «إضافة مهمة لليوم» shows under «مهام اليوم». Scroll Home so that row is in view before recording.
- Arabic keyboard layout available (or paste the text). The reminder switch is shown but does not fire on Windows (STR-P1).
- Keep the task: day 226 uses it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | مهمة لها تاريخ ووقت، وقائمة تراجعها قبل أن تقول: أنجزتها. | A task with a date, a time, and a list you check before you say: done. |
| 0:06–0:12 | تحت «مهام اليوم» اضغط «إضافة مهمة لليوم»، فتُفتح صفحة «مهمة جديدة». | Under Today's Tasks, tap Add a task for today. The New Task page opens. |
| 0:12–0:19 | اكتب في «عنوان المهمة»: مراجعة درس التوحيد. | In Task Title, type: review the Tawhid lesson. |
| 0:19–0:27 | سطر «التاريخ الهجري» يحمل تاريخ اليوم. اضغطه لتختار يومًا آخر من التقويم، ثم «حسنًا». | The Hijri Date row holds today's date. Tap it to choose another day on the calendar, then OK. |
| 0:27–0:35 | اضغط «بدون وقت محدد» واختر الوقت. عندها يظهر مفتاح «تذكير عبر إشعار»، ففعّله. | Tap No time set and choose a time. A Notification Reminder switch appears; turn it on. |
| 0:35–0:46 | وتحت «قائمة التحقق عند الإكمال» اضغط «إضافة نقطة تحقق» مرتين، واكتب نقطتين تتأكد منهما. | Under the completion checklist, tap Add Checklist Item twice and type two points to check. |
| 0:46–0:54 | اضغط «إضافة المهمة»: تعود إلى الرئيسية، والمهمة تحت «مهام اليوم». | Tap Add Task: you're back on Home, with the task under Today's Tasks. |
| 0:54–1:02 | غدًا: قائمة المهام، وكيف تُكمل المهمة وتعدّلها وتحذفها. | Tomorrow: the task list, and how to complete, edit and delete a task. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Home «الرئيسية» (scrolled to «مهام اليوم») | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Home | «إضافة مهمة لليوم» | click | text: إضافة مهمة لليوم | 3.0 s | «مهمة جديدة» opens. |
| 3 | 0:12 | New task «مهمة جديدة» | field «عنوان المهمة» | click | text: عنوان المهمة | 0.5 s |  |
| 4 | 0:13 | New task | field «عنوان المهمة» | type `مراجعة درس التوحيد` | focused:  | 4.0 s |  |
| 5 | 0:19 | New task | row «التاريخ الهجري: …» | click | text: التاريخ الهجري | 2.5 s | Material date picker opens (Gregorian, for picking only). |
| 6 | 0:22 | Date picker | day grid (today is selected) | hover | fraction: [0.5, 0.5] | 2.0 s | Hover only and keep today selected, so the task appears on Home at the end. |
| 7 | 0:24 | Date picker | OK «حسنًا» | click | text: حسنًا | 3.0 s | Flutter's Arabic OK label; check it in the dry run. |
| 8 | 0:27 | New task | row «بدون وقت محدد» | click | text: بدون وقت محدد | 2.0 s | Time picker opens at the current time. |
| 9 | 0:29 | Time picker | OK «حسنًا» | click | text: حسنًا | 2.0 s | Accept the current time (or click an hour on the dial first). Row becomes «الوقت: …». |
| 10 | 0:31 | New task | switch «تذكير عبر إشعار» | click | text: تذكير عبر إشعار | 4.0 s |  |
| 11 | 0:35 | New task | «إضافة نقطة تحقق» | click | text: إضافة نقطة تحقق | 1.0 s |  |
| 12 | 0:36 | New task | «إضافة نقطة تحقق» | click | text: إضافة نقطة تحقق | 1.0 s | Two boxes «تأكد من...». |
| 13 | 0:38 | New task | first box «تأكد من...» | click | text: تأكد من... | 0.5 s |  |
| 14 | 0:39 | New task | first checklist box | type `قراءة الشرح` | focused:  | 2.5 s |  |
| 15 | 0:42 | New task | second box «تأكد من...» | click | text: تأكد من... | 0.5 s |  |
| 16 | 0:43 | New task | second checklist box | type `حل الأسئلة` | focused:  | 3.0 s |  |
| 17 | 0:47 | New task | button «إضافة المهمة» | click | text: إضافة المهمة | 3.0 s | Back on Home; the task shows under «مهام اليوم» (if the date is today). |
| 18 | 0:54 | Home | (hold) | wait |  | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | مهمة بتاريخ ووقت وقائمة تحقق | A task with a date, time and checklist | ቀን፣ ሰዓትና የማረጋገጫ ዝርዝር ያለው ተግባር |
| 0:06–0:12 | «إضافة مهمة لليوم» | Add a task for today | «ለዛሬ ተግባር ጨምር» |
| 0:12–0:19 | «عنوان المهمة» | Task Title | «የተግባር ርዕስ» |
| 0:19–0:27 | اختر اليوم من التقويم | Pick the day on the calendar | ቀኑን ከቀን መቁጠሪያው ይምረጡ |
| 0:27–0:35 | الوقت ثم «تذكير عبر إشعار» | Time, then Notification Reminder | ሰዓት፣ ከዚያ «በማሳወቂያ ማስታወሻ» |
| 0:35–0:46 | «إضافة نقطة تحقق» × 2 | Add Checklist Item × 2 | «የማረጋገጫ ነጥብ ጨምር» × 2 |
| 0:46–0:54 | «إضافة المهمة» | Add Task | «ተግባር ጨምር» |
| 0:54–1:02 | غدًا: قائمة المهام | Tomorrow: the task list | ነገ፦ የተግባራት ዝርዝር |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P1 (High): the reminder never fires on Windows (notifications only start on Android).
- STR-P13 (Low): removing a checklist point from the middle shifts the done ticks onto the wrong points.

## Windows vs Android

The reminder switch shows on both but only fires on Android.

## Changed from the syllabus after checking the code

- «تذكير عبر إشعار» appears only after a time is picked, so the time comes first.
- The date row reads «التاريخ الهجري: …» and opens a Gregorian Material calendar (5 days back to a year ahead), confirmed with «حسنًا».
- The demo opens the calendar but keeps today, so the task shows on Home; a later date would put it under «القادمة» in the Tasks list.

Code: lib/screens/add_task_screen.dart (_pickDate showDatePicker -5 d/+365 d; _pickTime; SwitchListTile only when _pickedTime != null; checklist fields checklist_item_hint; add_task_action); lib/screens/home_screen.dart (add_task_today shown when _todayTasks is empty).
