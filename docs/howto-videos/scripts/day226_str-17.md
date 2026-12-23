# Day 226 · STR-17 · قائمة المهام / Tasks list: complete, edit, delete

Amharic title: የተግባራት ዝርዝር፦ ማጠናቀቅ፣ ማስተካከል፣ መሰረዝ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كل مهامك في صفحة واحدة: أنجز، وعدّل، واحذف.
- **English:** All your tasks on one page: complete, edit, delete.
- **Amharic (needs native check):** ሁሉም ተግባራትዎ በአንድ ገጽ፦ ያጠናቅቁ፣ ያስተካክሉ፣ ይሰርዙ።

## Before recording

- Start layout «الرئيسية» (tabbed Home with the bottom bar «الرئيسية · الأنشطة · الأهداف · الكتاب · المزيد»): side menu → «ملفي والإعدادات» → start screen, as in day 9. Switch back to the Mushaf start after the tabbed days (223-233).
- Home tab, Arabic, scrolled so «مهام اليوم» and «عرض الكل» are in view.
- Seed: today's task «مراجعة درس التوحيد» with two checklist points and a time with reminder on (from day 225), and a task for tomorrow «زيارة المكتبة» with no checklist.
- Afterwards the demo task is ticked and «زيارة المكتبة» is deleted; nothing else to reset.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:05 | كل مهامك في صفحة واحدة: أنجز، وعدّل، واحذف. | All your tasks on one page: complete, edit, delete. |
| 0:05–0:13 | بجانب «مهام اليوم» اضغط «عرض الكل»، فتُفتح صفحة «المهام» بقسمين: «اليوم» و«القادمة». | Next to Today's Tasks, tap View All. The Tasks page opens with two sections: Today and Upcoming. |
| 0:13–0:20 | تحت كل مهمة تاريخها ووقتها، وجرس إن كان لها تذكير، وعدد نقاط التحقق المنجزة. | Under each task: its date and time, a bell if it has a reminder, and how many checklist points are done. |
| 0:20–0:31 | ضع علامة على مهمة لها قائمة تحقق: تظهر نافذة «راجع النقاط التالية قبل إكمال المهمة». علّم النقاط ثم اضغط «تم — إكمال المهمة». | Tick a task that has a checklist: a window asks you to review the points first. Tick them, then tap Done — Complete Task. |
| 0:31–0:41 | لتعديل مهمة اضغط عليها: تُفتح «تعديل مهمة». غيّر العنوان ثم اضغط «حفظ التعديلات». | To edit a task, tap it: Edit Task opens. Change the title, then tap Save Changes. |
| 0:41–0:51 | وللحذف افتح المهمة واضغط أيقونة سلة المهملات في الأعلى، ثم أكّد «حذف» في نافذة «حذف المهمة». | To delete, open the task and press the bin icon at the top, then confirm Delete in the Delete Task window. |
| 0:51–0:56 | وزر «مهمة جديدة» في الأسفل يضيف مهمة أخرى. | The New Task button at the bottom adds another task. |
| 0:56–1:02 | غدًا: الأنشطة الدعوية والعلمية، إضافة وتعديل وحذف. | Tomorrow: logging teaching and da'wah activities. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Home «الرئيسية» | (hold) | wait |  | 5.0 s |  |
| 2 | 0:05 | Home | «عرض الكل» next to «مهام اليوم» | click | text: عرض الكل | 3.0 s | «المهام» opens. |
| 3 | 0:08 | Tasks «المهام» | section titles «اليوم» and «القادمة» | hover | text: القادمة | 5.0 s |  |
| 4 | 0:13 | Tasks | subtitle of «مراجعة درس التوحيد» (🔔, «0/2 نقطة تحقق») | hover | text: نقطة تحقق | 7.0 s |  |
| 5 | 0:20 | Tasks | checkbox of «مراجعة درس التوحيد» | click | offset_from_top_right_px: [-44, 112] | 3.0 s | Checkbox at the start (right) of the first card; check the position in the dry run. The checklist dialog opens. |
| 6 | 0:23 | Checklist dialog | point «قراءة الشرح» | click | text: قراءة الشرح | 1.5 s |  |
| 7 | 0:25 | Checklist dialog | point «حل الأسئلة» | click | text: حل الأسئلة | 2.5 s |  |
| 8 | 0:28 | Checklist dialog | «تم — إكمال المهمة» | click | text: تم — إكمال المهمة | 3.0 s | Task struck through; «2/2 نقطة تحقق». |
| 9 | 0:31 | Tasks | task «زيارة المكتبة» under «القادمة» | click | text: زيارة المكتبة | 2.0 s | «تعديل مهمة» opens. |
| 10 | 0:33 | Edit task «تعديل مهمة» | field «عنوان المهمة» | type `زيارة المكتبة بعد العصر` | text: زيارة المكتبة | 4.0 s | Typing replaces the field's text. |
| 11 | 0:38 | Edit task | «حفظ التعديلات» | click | text: حفظ التعديلات | 3.0 s |  |
| 12 | 0:41 | Tasks | task «زيارة المكتبة بعد العصر» | click | text: زيارة المكتبة بعد العصر | 2.0 s |  |
| 13 | 0:43 | Edit task | bin icon (app bar, top-left in Arabic) | click | offset_from_top_left_px: [28, 28] | 2.0 s | The icon has no tooltip; use the position. Dialog «حذف المهمة» opens. |
| 14 | 0:46 | Delete dialog «حذف المهمة» | «حذف» | click | text: حذف | 5.0 s | Click the filled button «حذف», not the title «حذف المهمة» (match the whole word). Back on «المهام». |
| 15 | 0:51 | Tasks | button «مهمة جديدة» (bottom) | hover | text: مهمة جديدة | 5.0 s |  |
| 16 | 0:56 | Tasks | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:05 | المهام: أنجز، عدّل، احذف | Tasks: complete, edit, delete | ተግባራት፦ ያጠናቅቁ፣ ያስተካክሉ፣ ይሰርዙ |
| 0:05–0:13 | «عرض الكل» → «اليوم» و«القادمة» | View All → Today and Upcoming | «ሁሉንም አሳይ» → «ዛሬ» እና «የሚመጡ» |
| 0:13–0:20 | التاريخ • الوقت • 🔔 • 0/2 نقطة تحقق | Date • time • 🔔 • 0/2 checkpoints | ቀን • ሰዓት • 🔔 • 0/2 ነጥቦች |
| 0:20–0:31 | راجع النقاط ثم «تم — إكمال المهمة» | Review the points, then Done — Complete Task | ነጥቦቹን ይከልሱ፣ ከዚያ «ተጠናቅቋል» |
| 0:31–0:41 | اضغط المهمة ← «حفظ التعديلات» | Tap the task → Save Changes | ተግባሩን ይንኩ → «ለውጦችን አስቀምጥ» |
| 0:41–0:51 | سلة المهملات ← «حذف» | Bin icon → Delete | የቆሻሻ ማጠራቀሚያ → «ሰርዝ» |
| 0:51–0:56 | «مهمة جديدة» | New Task | «አዲስ ተግባር» |
| 0:56–1:02 | غدًا: الأنشطة | Tomorrow: activities | ነገ፦ እንቅስቃሴዎች |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P4 (Medium): Home's «مهام اليوم» kept old ticks after this screen — fixed in draft PR #20 (Home reloads whatever the Tasks screen returns).
- STR-P13 (Low): checklist done marks are kept by position; removing a middle point shifts them.
- STR-P26 (Improvement): delete asks first but has no undo.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The bin icon has no tooltip, so the step uses its position.
- «تم — إكمال المهمة» works even if not every point is ticked; ticked points are saved with the task.
- With draft PR #20, Home's task list refreshes when you come back from «المهام».

Code: lib/screens/daily_tasks_screen.dart (_toggleComplete, _showCompletionChecklist, today_label/upcoming_label, subtitle 🔔 and checklist_points_suffix, FAB new_task_title); lib/screens/add_task_screen.dart (_delete premium modal delete_task_title, edit_task_title, save_changes_action).
