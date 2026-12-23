# Day 228 · STR-19 · الأهداف / Goals

Amharic title: ግቦች (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** حدّد هدفًا لهذا الشهر برقم، وشاهد الشريط يمتلئ.
- **English:** Set a goal for this month with a number, and watch the bar fill.
- **Amharic (needs native check):** ለዚህ ወር ግብ በቁጥር ያስቀምጡ፣ አሞሌውም ሲሞላ ይመልከቱ።

## Before recording

- Start layout «الرئيسية» (tabbed Home with the bottom bar «الرئيسية · الأنشطة · الأهداف · الكتاب · المزيد»): side menu → «ملفي والإعدادات» → start screen, as in day 9. Switch back to the Mushaf start after the tabbed days (223-233).
- Home tab, Arabic. Draft PR #16 merged (goal swipe shows «تراجع»); PR #26 gives the + button its solid green look.
- Delete the demo goal afterwards if you don't want it on Home's month ring.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | حدّد هدفًا لهذا الشهر برقم، وشاهد الشريط يمتلئ. | Set a goal for this month with a number, and watch the bar fill. |
| 0:06–0:13 | اضغط تبويب «الأهداف»، ثم الزر الأخضر + في الأسفل: تُفتح نافذة «هدف جديد». | Tap the Goals tab, then the green + button at the bottom: the New Goal window opens. |
| 0:13–0:21 | اكتب «عنوان الهدف»: قراءة كتاب، وفي «الرقم المستهدف» اكتب خمسة، ثم «إضافة». | Type the goal title, read a book, put five as the target number, then Add. |
| 0:21–0:29 | كلما أنجزت خطوة اضغط + الصغيرة بجانب الهدف: يزيد العدد ويمتلئ الشريط. | Each time you finish a step, tap the small + beside the goal: the count rises and the bar fills. |
| 0:29–0:38 | اضغط الهدف نفسه لتعديله: العنوان، والرقم المستهدف، و«المُنجز حتى الآن»، ثم «حفظ». | Tap the goal itself to edit it: title, target, and Completed So Far, then Save. |
| 0:38–0:46 | ولحذفه اسحبه إلى الجانب، ومعك «تراجع» لبضع ثوانٍ إن غيّرت رأيك. | To delete it, swipe it sideways, with Undo for a few seconds if you change your mind. |
| 0:46–0:52 | وتظهر أهدافك في دائرة «تقدم شهر» على الرئيسية. | Your goals also feed the month progress ring on Home. |
| 0:52–0:58 | غدًا: تبويب «الكتاب» وكتب الشهر. | Tomorrow: the Book tab and the month's books. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Home «الرئيسية» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Home | bottom tab «الأهداف» | click | text: الأهداف | 2.5 s | Title «الأهداف {الشهر}». |
| 3 | 0:09 | Goals «الأهداف …» | floating + button (bottom-left in Arabic) | click | offset_from_bottom_left_px: [44, -44] | 3.0 s | No tooltip on this button; use the position. Sheet «هدف جديد» opens. |
| 4 | 0:13 | New goal sheet «هدف جديد» | field «عنوان الهدف» | click | text: عنوان الهدف | 0.5 s |  |
| 5 | 0:14 | New goal sheet | field «عنوان الهدف» | type `قراءة كتاب` | focused:  | 2.0 s |  |
| 6 | 0:16 | New goal sheet | field «الرقم المستهدف» | click | text: الرقم المستهدف | 0.5 s |  |
| 7 | 0:17 | New goal sheet | field «الرقم المستهدف» | type `5` | focused:  | 1.5 s |  |
| 8 | 0:19 | New goal sheet | «إضافة» | click | text: إضافة | 2.0 s | Goal card «قراءة كتاب» with «0/5». |
| 9 | 0:22 | Goals | small + beside the goal (add_circle icon) | click | offset_from_top_left_px: [36, 118] | 2.0 s | No tooltip (STR-P12); position from the dry run. Becomes «1/5». |
| 10 | 0:24 | Goals | small + beside the goal | click | offset_from_top_left_px: [36, 118] | 5.0 s | «2/5»; the bar fills. |
| 11 | 0:29 | Goals | goal «قراءة كتاب» | click | text: قراءة كتاب | 2.0 s | Sheet «تعديل الهدف» with «المُنجز حتى الآن». |
| 12 | 0:31 | Edit goal sheet «تعديل الهدف» | field «المُنجز حتى الآن» | hover | text: المُنجز حتى الآن | 4.0 s |  |
| 13 | 0:35 | Edit goal sheet | «حفظ» | click | text: حفظ | 3.0 s |  |
| 14 | 0:38 | Goals | goal card «قراءة كتاب» | drag {'dx': -320, 'dy': 0, 'duration_s': 0.6} | text: قراءة كتاب | 3.0 s | SnackBar «حُذف الهدف» with «تراجع» (PR #16). |
| 15 | 0:41 | Goals | SnackBar «تراجع» | click | text: تراجع | 5.0 s | Goal comes back. |
| 16 | 0:46 | Goals | bottom tab «الرئيسية» | click | text: الرئيسية | 1.5 s |  |
| 17 | 0:48 | Home | page | scroll {'direction': 'down', 'clicks': 28} | fraction: [0.5, 0.6] | 4.0 s | Stop on «تقدم شهر …». Blur the mosques tile in the edit if it flashes by. |
| 18 | 0:52 | Home | card «تقدم شهر …» | hover | text: تقدم شهر | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | هدف شهري برقم | A monthly goal with a number | ወርሃዊ ግብ በቁጥር |
| 0:06–0:13 | «الأهداف» ← + ← «هدف جديد» | Goals → + → New Goal | «ግቦች» → + → «አዲስ ግብ» |
| 0:13–0:21 | العنوان • الرقم المستهدف • «إضافة» | Title • target • Add | ርዕስ • የታለመ ቁጥር • «ጨምር» |
| 0:21–0:29 | + الصغيرة: خطوة منجزة | Small +: one step done | ትንሹ +፦ አንድ ደረጃ ተጠናቀቀ |
| 0:29–0:38 | اضغط الهدف ← «المُنجز حتى الآن» ← «حفظ» | Tap the goal → Completed So Far → Save | ግቡን ይንኩ → «እስካሁን የተጠናቀቀ» → «አስቀምጥ» |
| 0:38–0:46 | اسحب للحذف • «تراجع» | Swipe to delete • Undo | ለመሰረዝ ያንሸራትቱ • «መልስ» |
| 0:46–0:52 | دائرة «تقدم شهر» على الرئيسية | The month ring on Home | በመነሻ ገጽ ላይ የወር ክበብ |
| 0:52–0:58 | غدًا: تبويب «الكتاب» | Tomorrow: the Book tab | ነገ፦ የ«መጽሐፍ» ትር |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P6 (Medium): swipe deleted a goal at once — fixed in draft PR #16 («حُذف الهدف» with «تراجع»).
- STR-P12 (Low): a goal with an empty title is silently dropped, and the small + has no tooltip.

## Windows vs Android

Swipe with a finger on Android; on Windows drag the card with the mouse or touch-pad.

## Changed from the syllabus after checking the code

- Draft PR #16 adds undo to the goal swipe.
- The new-goal sheet's button is «إضافة»; the edit sheet's is «حفظ» and adds the field «المُنجز حتى الآن».
- Draft PR #26 restyles the floating + in solid brand green.

Code: lib/screens/goals_screen.dart (_goalDialog premium modal new_goal_title/edit_goal_title, goal_title_label, goal_target_label, goal_current_label, add/save; _incrementGoal; Dismissible L152-162; FAB); pr_ui_changes.txt PR #16, #26.
