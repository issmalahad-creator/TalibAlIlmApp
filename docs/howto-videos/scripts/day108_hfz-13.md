# Day 108 · HFZ-13 · جلسة موجّهة: اختر وقتك / Guided session: pick your time

Amharic title: የተመራ ክፍለ ጊዜ፦ ጊዜዎን ይምረጡ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** عندك نصف ساعة أو ربع ساعة؟ الجلسة الموجّهة توزّعها لك.
- **English:** Half an hour or a quarter? The guided session splits it for you.
- **Amharic (needs native check):** ግማሽ ሰዓት ወይስ ሩብ ሰዓት አለዎት? የተመራው ክፍለ ጊዜ ይከፋፍልልዎታል።

## Before recording

- Start on «جلسة اليوم». The split follows the level in «رحلتي»; with no journey yet it uses the beginner split, which is fine.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | عندك نصف ساعة؟ أو ربع ساعة فقط؟ الجلسة الموجّهة توزّعها لك. | Half an hour? Or just a quarter? The guided session splits it for you. |
| 0:06–0:13 | في «جلسة اليوم» اضغط «جلسة موجّهة بالوقت». السؤال: «كم دقيقة لديك اليوم؟». | In Today's session click “Time-Guided Session”. The question: “How many minutes do you have today?” |
| 0:13–0:21 | والتوزيع اقتراح ينظّم وقتك، لا مؤقّت صارم يحاسبك بالثانية. | The split is a suggestion to organize your time, not a strict timer counting every second. |
| 0:21–0:29 | الخيارات من خمس عشرة دقيقة إلى ستين، والمختار ثلاثون. اضغط «45 د». | The options go from fifteen to sixty minutes, with thirty selected. Click “45 min”. |
| 0:29–0:38 | تحتها خمس مراحل بدقائقها: «مراجعة سريعة»، و«حفظ جديد»، و«تكرار»، و«تسميع»، و«فهم». | Below are five phases with their minutes: Quick review, New memorization, Repetition, Recitation test and Understanding. |
| 0:38–0:47 | والنسب تتبع مستواك في «رحلتي»: المبتدئ يأخذ وقتًا أطول للحفظ، والمتقدم للمراجعة والتسميع. | The shares follow your level in My journey: a beginner gets more time to memorize, an advanced student more for review and recitation. |
| 0:47–0:54 | اضغط «15 د»: المراحل الخمس باقية، لكن دقائقها تقصر. | Click “15 min”: all five phases stay, but their minutes shrink. |
| 0:54–1:00 | ثم «ابدأ الجلسة». غدًا: المراحل والتقييم. | Then “Start the session”. Tomorrow: the phases and the reflection. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Today's session «جلسة اليوم» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:07 | Today's session | button «جلسة موجّهة بالوقت» | click | text: جلسة موجّهة بالوقت | 1.5 s |  |
| 3 | 0:09 | Guided session «جلسة موجّهة» | «كم دقيقة لديك اليوم؟» | wait_for | text: كم دقيقة لديك اليوم؟ | 4.0 s |  |
| 4 | 0:14 | Guided session | grey hint under the question | hover | text: سنوزّع وقتك | 7.0 s |  |
| 5 | 0:22 | Guided session | chip «30 د» (selected) | hover | text: 30 د | 3.0 s |  |
| 6 | 0:26 | Guided session | chip «45 د» | click | text: 45 د | 3.0 s |  |
| 7 | 0:30 | Guided session | phase list (five rows with minutes) | hover | text: مراجعة سريعة | 8.0 s |  |
| 8 | 0:39 | Guided session | phase list | hover | text: تسميع | 8.0 s |  |
| 9 | 0:48 | Guided session | chip «15 د» | click | text: 15 د | 5.0 s | All five rows stay; minutes drop. |
| 10 | 0:55 | Guided session | button «ابدأ الجلسة» | click | text: ابدأ الجلسة | 1.5 s | Phase 1 page opens (tomorrow's video). |
| 11 | 0:57 | Guided session › phase 1 | (hold) | wait |  | 3.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | وقتك يُوزَّع على مراحل | Your time, split into phases | ጊዜዎ በደረጃዎች ይከፋፈላል |
| 0:06–0:13 | «جلسة موجّهة بالوقت» | “Time-Guided Session” | «በጊዜ የተመራ ክፍለ ጊዜ» |
| 0:13–0:21 | اقتراح، لا مؤقّت صارم | A suggestion, not a strict timer | ጥቆማ እንጂ ጥብቅ ሰዓት ቆጣሪ አይደለም |
| 0:21–0:29 | 15 • 20 • 30 • 45 • 60 دقيقة | 15 • 20 • 30 • 45 • 60 minutes | 15 • 20 • 30 • 45 • 60 ደቂቃ |
| 0:29–0:38 | خمس مراحل بدقائقها | Five phases with minutes | አምስት ደረጃዎች ከደቂቃቸው ጋር |
| 0:38–0:47 | النسب حسب مستواك | Shares follow your level | ድርሻው በደረጃዎ ይወሰናል |
| 0:47–0:54 | «15 د»: نفس المراحل، دقائق أقل | “15 min”: same phases, fewer minutes | «15 ደ»፦ ያው ደረጃዎች፣ ጥቂት ደቂቃዎች |
| 0:54–1:00 | غدًا: المراحل والتقييم | Tomorrow: phases and reflection | ነገ፦ ደረጃዎችና ግምገማ |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P21 (Low): the suggested time is only text; there is no countdown.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Phases never drop out: computeSessionPlan always returns all five; a shorter time only shrinks their minutes.

Code: lib/screens/guided_session_screen.dart (_selectedMinutes = 30, chips [15, 20, 30, 45, 60], gs_how_long, gs_how_long_hint, gs_min_short, gs_phase_*, gs_start; level from JourneyPlanRepository, default beginner); lib/data/session_time_budget.dart (_ratiosByLevel, five phases always returned).
