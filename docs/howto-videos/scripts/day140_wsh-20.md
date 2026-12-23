# Day 140 · WSH-20 · تقييمي الأسبوعي / Weekly assessment

Amharic title: ሳምንታዊ ግምገማዬ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** مرة في الأسبوع، انظر إلى صلاتك كلها في صفحة واحدة.
- **English:** Once a week, see all your prayers on one page.
- **Amharic (needs native check):** በሳምንት አንድ ጊዜ፣ ሁሉንም ሶላቶችዎን በአንድ ገጽ ይመልከቱ።

## Before recording

- Arabic UI, Mushaf home. «رفيق الصلاة» opens from the menu search («رفيق الصلاة»); its screen title is «إقامة الصلاة» (WSH-P16). Use a test profile: a logged prayer can be changed but never cleared (WSH-P24).
- Start on «إقامة الصلاة». For a grid with colour, log prayers on at least three days of the current week (Saturday to Friday) before recording, including one «صليتها متأخرًا».
- This week's stars empty (they are kept per week).
- Star positions are fractions of the 540×960 window (the stars have no labels); confirm in a dry run.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | مرة في الأسبوع، انظر إلى صلاتك كلها في صفحة واحدة. | Once a week, see all your prayers on one page. |
| 0:06–0:13 | في «إقامة الصلاة» اضغط أيقونة الرسم البياني في الأعلى: «تقييمي الأسبوعي». | In Establishing the prayer, tap the bar-chart icon at the top: “My weekly assessment”. |
| 0:13–0:21 | أول سطر يعدّ ما صليته هذا الأسبوع في وقته أو جماعة، من مجموع صلوات الأسبوع. | The first line counts what you prayed this week on time or in congregation, out of the week's prayers. |
| 0:21–0:31 | وتحته «أسبوعك بالتفصيل»: الصلوات الخمس في سبعة أيام من السبت. الأخضر في الوقت، والذهبي متأخر، والرمادي لم تُصلَّ، والفارغ لم يُسجَّل. | Below it, “Your week in detail”: five prayers over seven days from Saturday. Green on time, gold late, grey missed, blank not logged. |
| 0:31–0:38 | ثم «قيّم نفسك بصدق — لا أحد سيراها سواك»: سبعة جوانب، لكل منها خمس نجوم. | Then “Rate yourself honestly — no one else will see it”: seven aspects, five stars each. |
| 0:38–0:47 | المحافظة، والوقت، والجماعة، والخشوع، والسنن الرواتب، وأذكار الصلاة، وفهم ما تقرأ. اضغط النجمة التي تناسبك. | Keeping the prayers, timing, congregation, focus, the regular sunnah prayers, the prayer's adhkar, and understanding what you recite. Tap the star that fits. |
| 0:47–0:54 | اخرج وارجع: نجومك محفوظة لهذا الأسبوع، وتبدأ فارغة في الأسبوع القادم. | Leave and come back: your stars are kept for this week, and start empty next week. |
| 0:54–1:00 | غدًا: مكتبة الصلاة وقصصها ومصادرها. | Tomorrow: the prayer library, its stories and resources. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Prayer companion «إقامة الصلاة» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | Prayer companion | bar-chart icon «تقييمي الأسبوعي» (app bar, left end) | hover | name: تقييمي الأسبوعي | 2.5 s |  |
| 3 | 0:09.5 | Prayer companion | bar-chart icon «تقييمي الأسبوعي» | click | name: تقييمي الأسبوعي | 2.5 s |  |
| 4 | 0:13 | Weekly assessment «تقييمي الأسبوعي» | green line «صليت N من 35 صلاة هذا الأسبوع (في وقتها أو جماعة)» | hover | text: صلاة هذا الأسبوع | 8.0 s |  |
| 5 | 0:21 | Weekly assessment | grid «أسبوعك بالتفصيل» (days across, prayers down) | hover | text: أسبوعك بالتفصيل | 10.0 s |  |
| 6 | 0:31 | Weekly assessment | list | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 1.0 s |  |
| 7 | 0:32.5 | Weekly assessment | line «قيّم نفسك بصدق — لا أحد سيراها سواك» | hover | text: قيّم نفسك بصدق | 5.5 s |  |
| 8 | 0:38.5 | Weekly assessment | 4th star of «المحافظة على الصلوات» (first card) | click | fraction: [0.76, 0.5] | 2.0 s | Stars run right to left: star 1 at the right. Each star ≈ 26 px wide. |
| 9 | 0:41 | Weekly assessment | 3rd star of «الصلاة في الوقت» (second card) | click | fraction: [0.81, 0.61] | 2.0 s |  |
| 10 | 0:43.5 | Weekly assessment | 5th star of «الجماعة» (third card) | click | fraction: [0.71, 0.72] | 3.5 s |  |
| 11 | 0:47 | Weekly assessment | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 12 | 0:48.5 | Prayer companion | bar-chart icon «تقييمي الأسبوعي» | click | name: تقييمي الأسبوعي | 1.5 s |  |
| 13 | 0:50.5 | Weekly assessment | list | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 1.0 s |  |
| 14 | 0:52 | Weekly assessment | the stars just set (still there) | hover | text: المحافظة على الصلوات | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | صلاتك كلها في صفحة | All your prayers on one page | ሁሉም ሶላቶችዎ በአንድ ገጽ |
| 0:06–0:13 | 📊 «تقييمي الأسبوعي» | 📊 “My weekly assessment” | 📊 «ሳምንታዊ ግምገማዬ» |
| 0:13–0:21 | في الوقت أو جماعة، من المجموع | On time or in congregation, out of all | በወቅቱ ወይም በጀማዓ፣ ከጠቅላላው |
| 0:21–0:31 | أخضر • ذهبي • رمادي • فارغ | Green • gold • grey • blank | አረንጓዴ • ወርቃማ • ግራጫ • ባዶ |
| 0:31–0:38 | سبعة جوانب × خمس نجوم | Seven aspects × five stars | ሰባት ገጽታዎች × አምስት ኮከቦች |
| 0:38–0:47 | اضغط النجمة التي تناسبك | Tap the star that fits | የሚስማማዎትን ኮከብ ይንኩ |
| 0:47–0:54 | محفوظة لهذا الأسبوع | Kept for this week | ለዚህ ሳምንት ይቀመጣል |
| 0:54–1:00 | غدًا: مكتبة الصلاة | Tomorrow: the prayer library | ነገ፦ የሶላት ቤተ መጻሕፍት |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P24 (Low): only today can be logged, so past days of the week stay blank unless you logged them on the day.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Colours from the code: green = on time or in congregation, gold = late, grey = missed, blank = not recorded (the syllabus called grey 'not recorded').
- The first line reads «صليت N من 35 صلاة هذا الأسبوع (في وقتها أو جماعة)»: 35 is always 7 × 5; the week starts on Saturday.
- Dimension names from the code: «المحافظة على الصلوات», «الصلاة في الوقت», «الجماعة», «الخشوع», «السنن الرواتب», «أذكار الصلاة», «فهم ما تقرأ».

Code: lib/screens/salah_assessment_screen.dart (_dimensionLabelKeys dim_*, _dayLabelKeys Saturday→Friday, _statusColor, weekly_progress_prefix/middle/suffix, week_in_detail_header, rate_yourself_honestly_subtitle, star IconButtons _setRating); lib/repositories/salah_repository.dart (currentWeekStart Saturday, weeklyCompletionCount 7×5, weeklyGrid).
