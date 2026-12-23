# Day 154 · WSH-34 · ملخّص الأسبوع والتقدّم / Weekly summary and progress

Amharic title: የሳምንቱ ማጠቃለያና እድገት (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** انظر إلى أسبوعك، ثم إلى رحلتك كلها، في شاشتين.
- **English:** Look back at your week, then at your whole journey, in two screens.
- **Amharic (needs native check):** ሳምንትዎን፣ ከዚያም ጉዞዎን በሙሉ በሁለት ገጾች ይመልከቱ።

## Before recording

- Life Engine with a plan built from «أضف من الاقتراحات» (all packs except «😴 النوم المبكر», so one pack is left to add in day 153) and at least 7 days of ticked blocks, so the weekly and progress screens have data. Use a test profile if you don't want demo data in your own.
- Start on «مُحرّك الحياة». At least one day note this week makes «ملاحظات الأسبوع» show a card.
- The cycle review («مراجعة الدورة») only opens by itself after 90 days; it is mentioned, not shown.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | انظر إلى أسبوعك، ثم إلى رحلتك كلها، في شاشتين. | Look back at your week, then at your whole journey, in two screens. |
| 0:06–0:15 | اضغط أيقونة الأسبوع: أعمدة الأيام السبعة، ونسبة «إنجاز الأسبوع»، و«مقارنةً بالأسبوع السابق». | Press the week icon: bars for the seven days, “This week's completion”, and “vs. the previous week”. |
| 0:15–0:24 | تحتها زخم كل محور، ثم «الأقوى» و«يحتاج انتباهًا»، ثم «ملاحظات الأسبوع» التي كتبتها. | Below: each pillar's momentum, then “Strongest” and “Needs attention”, then the week's notes you wrote. |
| 0:24–0:30 | وزر «اكتب ملاحظة اليوم» يفتح ملاحظتك مباشرة من هنا. | The “Write today's note” button opens your note straight from here. |
| 0:30–0:40 | ارجع واضغط أيقونة «التقدّم»: أربع نوافذ، «اليوم» و«آخر 7» و«آخر 30» و«منذ البدء»، وسلسلة أيامك المتتابعة. | Go back and press the Progress icon: four windows, Today, Last 7, Last 30 and Since start, and your streak of days in a row. |
| 0:40–0:48 | ثم «كل يوم منذ البداية»: خريطة ملوّنة لأيامك، و«زخم المحاور» مع تنبيه «يتراجع» لما ضعف. | Then “Every day since the start”: a coloured map of your days, and pillar momentum, with “slipping” on the weak ones. |
| 0:48–0:56 | وبعد كل تسعين يومًا تفتح «مراجعة الدورة» وحدها: تكتب تأمّلك، ثم «ابدأ الدورة» التالية. | Every ninety days, “Cycle review” opens by itself: write your reflection, then start the next cycle. |
| 0:56–1:02 | غدًا: «وقتي» ومحاسبة الساعات. | Tomorrow: “My time” and accounting for your hours. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Life Engine | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Life Engine | week icon «ملخّص الأسبوع» (third from the left) | click | name: ملخّص الأسبوع | 1.5 s |  |
| 3 | 0:08 | Weekly summary «ملخّص الأسبوع» | seven day bars | hover | fraction: [0.5, 0.2] | 3.0 s |  |
| 4 | 0:11 | Weekly summary | «إنجاز الأسبوع» % and «مقارنةً بالأسبوع السابق» | hover | text: إنجاز الأسبوع | 4.0 s |  |
| 5 | 0:15 | Weekly summary | page | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 2.0 s |  |
| 6 | 0:18 | Weekly summary | cards «الأقوى» / «يحتاج انتباهًا» | hover | text: الأقوى | 3.0 s |  |
| 7 | 0:21 | Weekly summary | page | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 3.0 s | «ملاحظات الأسبوع» cards, then the button. |
| 8 | 0:25 | Weekly summary | button «اكتب ملاحظة اليوم» | hover | text: اكتب ملاحظة اليوم | 4.0 s | Hover only (day 151 showed the note sheet). |
| 9 | 0:30 | Weekly summary | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 10 | 0:31.5 | Life Engine | insights icon «التقدّم» (second from the left) | click | name: التقدّم | 1.5 s |  |
| 11 | 0:33 | Progress «التقدّم» | four window tiles «اليوم / آخر 7 / آخر 30 / منذ البدء» | hover | text: آخر 7 | 3.5 s |  |
| 12 | 0:37 | Progress | streak card «🔥 N يومًا متتابعًا» | hover | text: يومًا متتابعًا | 3.0 s |  |
| 13 | 0:40 | Progress | heatmap «كل يوم منذ البداية» | hover | text: كل يوم منذ البداية | 3.0 s |  |
| 14 | 0:43 | Progress | page | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 2.0 s |  |
| 15 | 0:45 | Progress | «زخم المحاور (آخر 7 أيام)» rows | hover | text: زخم المحاور | 11.0 s | A slipping pillar shows «⚠ يتراجع» and a red bar, if any. |
| 16 | 0:56 | Progress | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | أسبوعك ورحلتك في شاشتين | Your week and your journey, two screens | ሳምንትዎና ጉዞዎ በሁለት ገጾች |
| 0:06–0:15 | «ملخّص الأسبوع»: الأيام • الإنجاز • المقارنة | “Weekly summary”: days • completion • comparison | «የሳምንቱ ማጠቃለያ»፦ ቀናት • ማጠናቀቅ • ንጽጽር |
| 0:15–0:24 | الزخم • «الأقوى» • «يحتاج انتباهًا» • الملاحظات | Momentum • “Strongest” • “Needs attention” • notes | ፍጥነት • «በጣም ጠንካራው» • «ትኩረት ይፈልጋል» • ማስታወሻዎች |
| 0:24–0:30 | «اكتب ملاحظة اليوم» | “Write today's note” | «የዛሬን ማስታወሻ ጻፍ» |
| 0:30–0:40 | «التقدّم»: اليوم • 7 • 30 • منذ البدء | “Progress”: Today • 7 • 30 • Since start | «እድገት»፦ ዛሬ • 7 • 30 • ከጅምሩ |
| 0:40–0:48 | خريطة الأيام • «⚠ يتراجع» | Day map • “⚠ slipping” | የቀናት ካርታ • «⚠ እየቀነሰ» |
| 0:48–0:56 | كل 90 يومًا: «مراجعة الدورة» | Every 90 days: “Cycle review” | በየ90 ቀኑ፦ «የዑደት ግምገማ» |
| 0:56–1:02 | غدًا: «وقتي» | Tomorrow: “My time” | ነገ፦ «ጊዜዬ» |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P23 (Low): on the Life Engine's pillar strip a name without an emoji loses its first word. The weekly and progress rows use the same strip-off rule («replaceFirst»), so check names in the dry run.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The weekly summary also has «زخم المحاور (آخر 7 أيام)» between the headline and «الأقوى».
- The streak card adds «يوم سماح واحد كل أسبوع — خطأ واحد لا يُصفّرها» and the day number of the plan.

Code: lib/screens/life_plan_screen.dart (actions: life_week_title, life_progress_title; _maybePromptCycleReview); lib/screens/life_weekly_review_screen.dart (_weekBars, _headline, _callouts, _reflectButton); lib/screens/life_progress_screen.dart (_windowsRow, _streakCard, _heatmap, _momentumRow life_slipping); lib/screens/life_cycle_review_screen.dart (_finish, life_cycle_start_next); life_plan_repository.dart cycle_len 90.
