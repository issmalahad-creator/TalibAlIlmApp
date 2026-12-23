# Day 139 · WSH-19 · تسجيل صلوات اليوم / Logging today's prayers

Amharic title: የዛሬን ሶላቶች መመዝገብ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** سجّل صلواتك بصدق؛ هذا السجل لك وحدك.
- **English:** Log your prayers honestly; this record is for you alone.
- **Amharic (needs native check):** ሶላቶችዎን በታማኝነት ይመዝግቡ፤ ይህ መዝገብ ለእርስዎ ብቻ ነው።

## Before recording

- Arabic UI, Mushaf home. «رفيق الصلاة» opens from the menu search («رفيق الصلاة»); its screen title is «إقامة الصلاة» (WSH-P16). Use a test profile: a logged prayer can be changed but never cleared (WSH-P24).
- Record on a day when no prayer is logged yet, so all five rows read «لم يُسجَّل بعد».
- The daily lesson in «مهمة اليوم» changes every day; it is shown, not read aloud.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | سجّل صلواتك بصدق؛ هذا السجل لك وحدك. | Log your prayers honestly; this record is for you alone. |
| 0:06–0:13 | افتح «رفيق الصلاة» من القائمة. تُفتح الصفحة بعنوان «إقامة الصلاة». | Open Prayer companion from the menu. The page opens titled “Establishing the prayer”. |
| 0:13–0:21 | في الأعلى «مهمة اليوم»: درس قصير يتغيّر كل يوم، وتحته رابط «عرض المكتبة كاملة». | At the top, “Today's mission”: a short lesson that changes daily, with a “View the whole library” link. |
| 0:21–0:29 | وتحته «صلواتي اليوم»: الصلوات الخمس، وبجانب كل منها «لم يُسجَّل بعد». | Below it, “My prayers today”: the five prayers, each marked “Not recorded yet”. |
| 0:29–0:38 | اضغط «الفجر»، فيسألك: «الفجر — هل صليت؟». اختر: في وقتها، أو جماعة، أو متأخرًا، أو «لم أصلها». | Tap Fajr and it asks, “Fajr — did you pray?”. Choose on time, in congregation, late, or “I didn't pray it”. |
| 0:38–0:45 | يصير السطر أخضر، مع أيقونة اختيارك واسمه. | The row turns green, with your choice's icon and name. |
| 0:45–0:54 | أخطأت؟ اضغط السطر نفسه واختر غيره. ولا عقاب ولا لوم هنا: «سجّل بصدق، هذا لك أنت». | Made a mistake? Tap the same row and choose again. No penalty, no blame here: “Log honestly, this is for you”. |
| 0:54–1:00 | غدًا: تقييمي الأسبوعي. | Tomorrow: my weekly assessment. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08 | Side menu › search | search box | type `رفيق الصلاة` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 5 | 0:09 | Side menu › search | result «رفيق الصلاة» | click | text: رفيق الصلاة | 1.5 s | Menu closes; «إقامة الصلاة» opens. |
| 6 | 0:11 | Prayer companion «إقامة الصلاة» | card «مهمة اليوم» with today's lesson | hover | text: مهمة اليوم | 5.0 s |  |
| 7 | 0:16.5 | Prayer companion | link «عرض المكتبة كاملة» (hover only) | hover | text: عرض المكتبة كاملة | 4.0 s |  |
| 8 | 0:21 | Prayer companion | list | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 1.0 s | So «صلواتي اليوم» and all five rows are in view. |
| 9 | 0:22.5 | Prayer companion | header «صلواتي اليوم» and the five rows | hover | text: صلواتي اليوم | 6.0 s |  |
| 10 | 0:30 | Prayer companion | row «الفجر» (its «لم يُسجَّل بعد» label: the first on screen) | click | text: لم يُسجَّل بعد | 1.0 s | The first «لم يُسجَّل بعد» is the Fajr row; the label is inside the row's tap area. Avoid a «الفجر» text find: the lesson text above may contain it. |
| 11 | 0:31.5 | Sheet «الفجر — هل صليت؟» | four choices | wait_for | text: هل صليت؟ | 5.0 s |  |
| 12 | 0:37 | Sheet «الفجر — هل صليت؟» | choice «صليتها في وقتها» | click | text: صليتها في وقتها | 7.0 s | Row turns green: check icon and «صليتها في وقتها». |
| 13 | 0:45 | Prayer companion | row «الظهر» (now the first «لم يُسجَّل بعد») | click | text: لم يُسجَّل بعد | 1.0 s |  |
| 14 | 0:46.5 | Sheet «الظهر — هل صليت؟» | choice «صليتها في وقتها» | click | text: صليتها في وقتها | 2.0 s |  |
| 15 | 0:49 | Prayer companion | row «الظهر» again (now reads «صليتها في وقتها»; the second such row) | click | fraction: [0.5, 0.62] | 1.0 s | Dhuhr is the second row under «صلواتي اليوم»; confirm the position in the dry run. |
| 16 | 0:50.5 | Sheet «الظهر — هل صليت؟» | choice «صليتها جماعة» | click | text: صليتها جماعة | 9.5 s | Row now shows the group icon and «صليتها جماعة». |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | سجّل بصدق — لك وحدك | Log honestly — for you alone | በታማኝነት ይመዝግቡ — ለእርስዎ ብቻ |
| 0:06–0:13 | «رفيق الصلاة» ← «إقامة الصلاة» | “Prayer companion” → “Establishing the prayer” | «የሶላት ጓደኛ» → «ሶላትን ማቆም» |
| 0:13–0:21 | «مهمة اليوم» • «عرض المكتبة كاملة» | “Today's mission” • “View the whole library” | «የዛሬ ተልዕኮ» • «ሙሉ ቤተ መጻሕፍቱን አሳይ» |
| 0:21–0:29 | «صلواتي اليوم» • «لم يُسجَّل بعد» | “My prayers today” • “Not recorded yet” | «የዛሬ ሶላቶቼ» • «ገና አልተመዘገበም» |
| 0:29–0:38 | في وقتها • جماعة • متأخرًا • «لم أصلها» | On time • congregation • late • “Didn't pray” | በወቅቱ • በጀማዓ • ዘግይቶ • «አልሰገድኩም» |
| 0:38–0:45 | السطر يخضرّ مع اختيارك | The row turns green with your choice | መስመሩ ከምርጫዎ ጋር አረንጓዴ ይሆናል |
| 0:45–0:54 | اضغط مرة أخرى لتغيّره | Tap again to change it | ለመለወጥ እንደገና ይንኩ |
| 0:54–1:00 | غدًا: تقييمي الأسبوعي | Tomorrow: my weekly assessment | ነገ፦ ሳምንታዊ ግምገማዬ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P24 (Low): a logged prayer can be changed but not cleared, and only today can be logged (no yesterday).
- WSH-P16 (Low): menu «رفيق الصلاة», screen «إقامة الصلاة».
- WSH-P25 (Low): the daily lesson is Arabic-only in other languages.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The hint under «صلواتي اليوم» reads «سجّل بصدق — هذا لك أنت، لا حكم عليك من أحد»; quoted in the narration.
- The change demo re-logs «الظهر» (on time → in congregation), so no false missed prayer is recorded.

Code: lib/screens/salah_tracker_screen.dart (_pickStatus sheet prayer_status_question_suffix, _statusLabelKeys, rows not_recorded_yet_label, todays_prayers_header, log_honestly_subtitle, _TodaysMissionCard todays_mission_label + view_full_library_action); lib/repositories/salah_repository.dart (statusesForToday, setStatus).
