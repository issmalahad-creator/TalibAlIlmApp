# Day 224 · STR-15 · محاسبة الوقت والتقدّم / Time, progress, tasks and Hifz cards

Amharic title: የጊዜ ተጠያቂነትና እድገት (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** في النصف السفلي من الرئيسية ملخّص يومك وشهرك في نظرة واحدة.
- **English:** The lower half of Home sums up your day and month at a glance.
- **Amharic (needs native check):** የመነሻ ገጹ የታችኛው ግማሽ ዕለትዎንና ወርዎን በአንድ እይታ ያጠቃልላል።

## Before recording

- Start layout «الرئيسية» (tabbed Home with the bottom bar «الرئيسية · الأنشطة · الأهداف · الكتاب · المزيد»): side menu → «ملفي والإعدادات» → start screen, as in day 9. Switch back to the Mushaf start after the tabbed days (223-233).
- Never choose a mosque on this profile, so the «مسجدي» card stays hidden. The Home shortcut grid's last tile is the mosques section, which is on hold: keep it out of frame (see the steps) or blur it in the edit.
- Home tab, Arabic. Seed: one monthly goal (e.g. 2 of 5), one task for today with no checklist, one activity this month, a few memorized surahs, and some time logged in «محاسبة الوقت».
- Record before 20:00, so the evening card «انتهت رحلة اليوم» does not push the layout (it is only mentioned).
- Untick the demo task afterwards.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | في النصف السفلي من الرئيسية ملخّص يومك وشهرك في نظرة واحدة. | The lower half of Home sums up your day and month at a glance. |
| 0:06–0:15 | بطاقة «محاسبة الوقت» فيها أربع خانات: «اليوم» و«الأسبوع» و«الشهر» و«السنة»، مع ما بقي من كل منها. | The Time Accountability card has four boxes: Today, Week, Month and Year, with what is left of each. |
| 0:15–0:23 | وتحتها دائرة «تقدم شهر» لأهدافك: كم أكملت وكم بقي. وبعد الثامنة مساءً تظهر بطاقة «انتهت رحلة اليوم». | Below it, the month progress ring for your goals: done and remaining. After 8 pm a card, Today's journey has ended, appears too. |
| 0:23–0:31 | تحت «مهام اليوم» ضع علامة على مهمة لتُنجزها، أو اضغط «إضافة مهمة لليوم» إن لم تكن لديك مهام. | Under Today's Tasks, tick a task to complete it, or tap Add a task for today if you have none. |
| 0:31–0:37 | ثم «آخر الأنشطة»: ما سجّلته هذا الشهر. | Then Recent Activities: what you logged this month. |
| 0:37–0:46 | بطاقة «حفظ القرآن» تعرض عدد السور المحفوظة من مئة وأربع عشرة. اضغطها لتفتح الحفظ، ثم ارجع. | The Quran Memorization card shows how many of the 114 surahs you hold. Tap it to open Hifz, then go back. |
| 0:46–0:54 | وبطاقة «المراجعة» تخبرك كم صفحة تنتظرك اليوم. وعلى الهاتف اسحب الصفحة إلى الأسفل لتحديثها. | The Review card tells you how many pages are due today. On the phone, pull the page down to refresh it. |
| 0:54–1:00 | غدًا: كيف تنشئ مهمة بتاريخ ووقت وتذكير. | Tomorrow: creating a task with a date, time and reminder. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Home «الرئيسية» | page | scroll {'direction': 'down', 'clicks': 25} | fraction: [0.5, 0.6] | 3.0 s | One fast scroll past the shortcut grid (blur the mosques tile in the edit if it flashes by). Stop with «محاسبة الوقت» at the top. |
| 2 | 0:06 | Home | card «محاسبة الوقت» | hover | text: محاسبة الوقت | 2.0 s |  |
| 3 | 0:08 | Home | tiles «اليوم», «الأسبوع», «الشهر», «السنة» | hover | text: الأسبوع | 6.0 s | Hover only: tapping the card opens «محاسبة الوقت», a later video. |
| 4 | 0:15 | Home | page | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 1.0 s |  |
| 5 | 0:16 | Home | card «تقدم شهر …» | hover | text: تقدم شهر | 7.0 s |  |
| 6 | 0:23 | Home | «مهام اليوم» section | hover | text: مهام اليوم | 3.0 s |  |
| 7 | 0:26 | Home | checkbox of the first task | click | offset_from_top_right_px: [-44, 0] | 5.0 s | Position the dry run: the checkbox sits at the start (right) of the first task row under «مهام اليوم». The title gets struck through. |
| 8 | 0:31 | Home | «آخر الأنشطة» | hover | text: آخر الأنشطة | 5.0 s |  |
| 9 | 0:37 | Home | page | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 1.0 s |  |
| 10 | 0:38 | Home | card «حفظ القرآن» | hover | text: حفظ القرآن | 3.0 s |  |
| 11 | 0:41 | Home | card «حفظ القرآن» | click | text: حفظ القرآن | 3.0 s | «الحفظ» opens. |
| 12 | 0:44 | Hifz «الحفظ» | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 13 | 0:46 | Home | card «المراجعة» | hover | text: المراجعة | 8.0 s | No pull-to-refresh with the mouse (STR-P8); narration explains it for the phone. |
| 14 | 0:54 | Home | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ملخّص يومك وشهرك | Your day and month at a glance | ዕለትዎና ወርዎ በአንድ እይታ |
| 0:06–0:15 | اليوم • الأسبوع • الشهر • السنة | Today • Week • Month • Year | ዛሬ • ሳምንት • ወር • ዓመት |
| 0:15–0:23 | «تقدم شهر …»: مكتملة ومتبقية | Month progress: done and remaining | የወር እድገት፦ የተጠናቀቀና የቀረ |
| 0:23–0:31 | «مهام اليوم»: علّم المهمة المنجزة | Today's Tasks: tick what you finished | «የዛሬ ተግባራት»፦ የጨረሱትን ምልክት ያድርጉ |
| 0:31–0:37 | «آخر الأنشطة» | Recent Activities | «የቅርብ ጊዜ እንቅስቃሴዎች» |
| 0:37–0:46 | «حفظ القرآن»: N من 114 سورة | Quran Memorization: N of 114 surahs | «የቁርኣን ሒፍዝ»፦ ከ114 ሱራዎች N |
| 0:46–0:54 | «المراجعة» • اسحب للتحديث على الهاتف | Review • pull to refresh on the phone | «ክለሳ» • በስልክ ለማደስ ወደ ታች ይጎትቱ |
| 0:54–1:00 | غدًا: إنشاء مهمة | Tomorrow: creating a task | ነገ፦ ተግባር መፍጠር |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P8 (Medium): a mouse can't pull to refresh on Windows, so Home can't be refreshed that way on the PC.
- STR-P2 (High): Home could stay on its loading skeleton if one read failed — fixed in draft PR #20.
- STR-P4 (Medium): Home's «مهام اليوم» didn't refresh after the Tasks screen — fixed in draft PR #20.

## Windows vs Android

Pull-to-refresh needs a touch drag; on Windows, switch tabs and back to reload Home.

## Changed from the syllabus after checking the code

- «محاسبة الوقت» is not a switch: it shows the four periods «اليوم / الأسبوع / الشهر / السنة» side by side, each with «باقي …» and hours; tapping the card opens the time screen.
- The Hifz card reads «حفظ القرآن» and «N من 114 سورة (x%)»; PR #20 changes only the Quran hero card's badge to surahs, not this card.
- «إضافة مهمة لليوم» shows only when there are no tasks today; the demo has one task, so the narration names it as the empty-state option.

Code: lib/screens/home_screen.dart (TimeAccountabilityDashboard, _EndOfDayCompanionCard, _ProgressCard month_progress_label, today_tasks_label/add_task_today, recent_activities_label, _HifzCard, _ReviewCard, RefreshIndicator); lib/widgets/time_accountability_dashboard.dart.
