# Day 99 · HFZ-4 · ورد اليوم / Start the plan and read today's portion

Amharic title: ዕቅዱን ይጀምሩና የዛሬውን ክፍል ያንብቡ (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ابدأ الخطة، فيصير لكل يوم ورده.
- **English:** Start the plan, and every day gets its own portion.
- **Amharic (needs native check):** ዕቅዱን ይጀምሩ፣ እያንዳንዱ ቀን የራሱ ክፍል ይኖረዋል።

## Before recording

- Build with draft PR #25 (which includes PR #14) until both are merged: these days show «الحفظ» with one memorization record. Base data for days 96-103: in «الحفظ» tick the 22 short surahs «الضحى» … «الناس» and choose «حفظ قديم» in each dialog (their pages join review as established old hifz).
- «جدول الحفظ» open on the chooser with «من الناس» and «19 شهرًا» chosen (end of day 98), switch on.
- Reset after the take: press «غيّر الخطة» (clears the plan at once).
- On day 1 the card shows «الجديد (السبق)» and, because old hifz is in review, «المنزل»; «الربط» and «مراجعة القريب (السبقي)» appear from the following days.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ابدأ الخطة، فيصير لكل يوم ورده. | Start the plan, and every day gets its own portion. |
| 0:06–0:13 | بعد اختيار الاتجاه والمدة اضغط «ابدأ الخطة اليوم». | After choosing the direction and length, press “Start the plan today”. |
| 0:13–0:20 | في الأعلى اسم خطتك واتجاهها، و«اليوم 1 من» عدد أيامها. | At the top, your plan's name and direction, and “Day 1 of” its number of days. |
| 0:20–0:30 | بطاقة «ورد اليوم» بدقائقها: «الجديد» بآياته وأسطره، و«الربط»، و«مراجعة القريب»، و«المنزل». | The “Today's portion” card with its minutes: the new portion's ayat and lines, the link, recent review, and the old review. |
| 0:30–0:37 | وفي أيام المراجعة والأسبوع يحلّ سطر واحد محلّ الجديد. | On review and weekly days, a single line takes the new portion's place. |
| 0:37–0:45 | تحتها جداول، كل جدول ثلاثون يومًا. اليوم بلون أخضر، وأيام المراجعة بلون بنّي. | Below are tables of thirty days each. Today is tinted green, and review days are brown. |
| 0:45–0:52 | وزر «احفظها الآن ٣×٣» يفتح حفظ صفحة اليوم مباشرة. | The “Memorize it now 3×3” button opens today's page session straight away. |
| 0:52–1:01 | وإن تأخرت تظهر بطاقة «متأخر» بزرّين: «أدرِك الموعد نفسه» أو «ابدأ من اليوم بالمدة نفسها». | If you fall behind, a “behind” card appears with two buttons: keep the same end date, or start from today. |
| 1:01–1:06 | غدًا: حفظ الصفحة، الاستماع. | Tomorrow: memorizing a page, listening. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Hifz schedule (chooser) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | Hifz schedule | button «ابدأ الخطة اليوم» | hover | text: ابدأ الخطة اليوم | 2.5 s | Greyed until the estimates finish. |
| 3 | 0:09.5 | Hifz schedule | button «ابدأ الخطة اليوم» | click | text: ابدأ الخطة اليوم | 3.0 s | Plan view opens. |
| 4 | 0:13 | Hifz schedule (plan) | line «19 شهرًا · من الناس» | hover | text: 19 شهرًا · | 3.5 s |  |
| 5 | 0:16.5 | Hifz schedule (plan) | line «اليوم 1 من …» | hover | text: اليوم 1 من | 3.5 s |  |
| 6 | 0:20 | Hifz schedule (plan) | card «ورد اليوم» with «≈ … دقيقة» | hover | text: ورد اليوم | 3.0 s |  |
| 7 | 0:23 | Hifz schedule (plan) | track «الجديد (السبق)» (range · «… سطرًا») | hover | text: الجديد (السبق) | 4.0 s |  |
| 8 | 0:27 | Hifz schedule (plan) | track «المنزل» | hover | text: المنزل | 3.0 s |  |
| 9 | 0:30 | Hifz schedule (plan) | (hold) | wait |  | 7.0 s |  |
| 10 | 0:37 | Hifz schedule (plan) | list | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 2.0 s |  |
| 11 | 0:39 | Hifz schedule (plan) | table «الجدول 1» (open, today's row green) | hover | text: الجدول 1 | 2.0 s |  |
| 12 | 0:41.5 | Hifz schedule (plan) | table «الجدول 2» | click | text: الجدول 2 | 2.0 s | Expands; brown rows are review and weekly days. |
| 13 | 0:43.5 | Hifz schedule (plan) | table «الجدول 2» | click | text: الجدول 2 | 1.0 s |  |
| 14 | 0:45 | Hifz schedule (plan) | list | scroll {'direction': 'up', 'clicks': 4} | fraction: [0.5, 0.5] | 1.5 s |  |
| 15 | 0:47 | Hifz schedule (plan) | button «احفظها الآن ٣×٣» | hover | text: احفظها الآن ٣×٣ | 5.0 s | Hover only; the session is days 100-101. |
| 16 | 0:52 | Hifz schedule (plan) | (hold) | wait |  | 14.0 s | The behind card is narrated only: it needs a plan that started on an earlier day. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | لكل يوم ورده | Every day has its portion | እያንዳንዱ ቀን ክፍሉ አለው |
| 0:06–0:13 | «ابدأ الخطة اليوم» | “Start the plan today” | «ዕቅዱን ዛሬ ይጀምሩ» |
| 0:13–0:20 | «اليوم 1 من …» | “Day 1 of …” | «ቀን 1 ከ…» |
| 0:20–0:30 | الجديد • الربط • القريب • المنزل | New • link • recent • old | አዲስ • ማገናኛ • የቅርብ • የቆየ |
| 0:30–0:37 | يوم مراجعة: سطر واحد | Review day: one line | የክለሳ ቀን፦ አንድ መስመር |
| 0:37–0:45 | «الجدول 1»، «الجدول 2» … | “Table 1”, “Table 2” … | «ሰንጠረዥ 1»፣ «ሰንጠረዥ 2» … |
| 0:45–0:52 | «احفظها الآن ٣×٣» | “Memorize it now 3×3” | «አሁን ይሸምድዱት 3×3» |
| 0:52–1:01 | متأخر؟ أدرِك الموعد أو ابدأ من اليوم | Behind? Keep the date or restart today | ወደኋላ? ቀኑን ይያዙ ወይም ከዛሬ ይጀምሩ |
| 1:01–1:06 | غدًا: حفظ الصفحة — الاستماع | Tomorrow: page hifz — listening | ነገ፦ የገጽ ሂፍዝ — ማዳመጥ |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P6 (Medium): «غيّر الخطة» (top right) clears the plan in one click, with no confirmation.
- HFZ-P8 (Medium): the schedule went by the calendar only — fixed in draft PR #25 (behind card, re-plan, finished pages counted).

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Draft PR #25 adds the card «متأخر {n} ورد عن الخطة» with «يُحسب من الصفحات التي حفظتها فعلًا…» and the buttons «أدرِك الموعد نفسه» / «ابدأ من اليوم بالمدة نفسها»; it is narrated, not filmed (it cannot show on day 1).
- Draft PR #25: coming back from «احفظها الآن ٣×٣» reloads the plan, so a finished page counts at once.
- «غيّر الخطة» is not pressed on camera (HFZ-P6); it is the reset step in prep.
- Friday check: PR #25 open, and HFZ-P6 (Medium) may get a confirm dialog — re-check the plan view, the behind card and «غيّر الخطة» before recording.

Code: PR #25 head d304112: lib/screens/hifz_schedule_screen.dart (_startPlan, _planView hs_day_of, _behindCard hs_behind / hs_behind_body / hs_catch_up / hs_restart_today, _replan, _todayCard hs_today, hs_minutes, hs_track_sabaq, hs_lines, hs_memorize_now, hs_track_rabt, hs_track_sabqi, hs_track_manzil, _table hs_table, _changePlan hs_change).
