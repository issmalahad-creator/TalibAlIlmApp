# Day 98 · HFZ-3 · اختر خطة الحفظ / Choose a hifz plan

Amharic title: የሂፍዝ ዕቅድ ይምረጡ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كم صفحة جديدة تحفظ يوميًا؟ اختر مدتك فيُحسب لك الجدول.
- **English:** How many new pages a day? Choose your length and the schedule is worked out for you.
- **Amharic (needs native check):** በቀን ስንት አዲስ ገጽ? ርዝመትዎን ይምረጡ፣ ፕሮግራሙ ይሰላልዎታል።

## Before recording

- Build with draft PR #25 (which includes PR #14) until both are merged: these days show «الحفظ» with one memorization record. Base data for days 96-103: in «الحفظ» tick the 22 short surahs «الضحى» … «الناس» and choose «حفظ قديم» in each dialog (their pages join review as established old hifz).
- No plan saved: if «جدول الحفظ» opens on a plan, press «غيّر الخطة» before recording (it clears the plan at once, HFZ-P6).
- Mushaf home, Arabic UI.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كم صفحة جديدة تحفظ يوميًا؟ اختر مدتك فيُحسب لك الجدول. | How many new pages a day? Choose your length and the schedule is worked out for you. |
| 0:06–0:13 | من «كل الأقسام» ابحث عن «جدول الحفظ» وافتحه. | From “All sections”, search for “memorization schedule” and open it. |
| 0:13–0:21 | أولًا «من أين تبدأ؟»: «عمّ وتبارك ثم الفاتحة»، أو «من الناس»، أو «من الفاتحة». | First, “Where do you start?”: Amma and Tabarak then Al-Fatiha, from An-Nas, or from Al-Fatiha. |
| 0:21–0:28 | اختر «من الناس». تدور الأرقام لحظةً، فالخطة تُحسب من أسطر المصحف الحقيقية. | Choose “From An-Nas”. The numbers spin a moment: the plan is worked out from the mushaf's real lines. |
| 0:28–0:36 | ولأنك علّمت سورًا، يظهر مفتاح «لا تُعِد ما حفظتُه». يبقى مفعّلًا فتُتخطّى سورك وصفحاتك. | Because you ticked surahs, a switch “Don't repeat what I memorized” appears. Left on, your surahs and pages are skipped. |
| 0:36–0:45 | ثم «اختر مدة الخطة»: خمس بطاقات من ستة أشهر إلى سبعة وعشرين شهرًا، والقصيرتان لمن تفرّغ تمامًا. | Then “Choose the plan length”: five cards from six to twenty-seven months; the two shortest are for full-time students. |
| 0:45–0:52 | في كل بطاقة: كم صفحة جديدة يوميًا، وكم ساعة يأخذ اليوم في آخر الخطة. | Each card shows new pages a day, and how many hours a day takes at the end of the plan. |
| 0:52–0:59 | اضغط «19 شهرًا». يتلوّن إطارها بالأخضر وتظهر علامة الاختيار. | Click “19 months”. Its border turns green and a check mark appears. |
| 0:59–1:04 | غدًا: نبدأ الخطة ونقرأ ورد اليوم. | Tomorrow: we start the plan and read today's portion. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu | search box | type `جدول الحفظ` | focused:  | 1.5 s | Type at a human pace; one result «جدول الحفظ» shows. |
| 5 | 0:10.5 | Side menu | result «جدول الحفظ» | click | text: جدول الحفظ | 1.5 s | Menu closes and the section opens. |
| 6 | 0:13 | Hifz schedule «جدول الحفظ» | heading «من أين تبدأ؟» | hover | text: من أين تبدأ؟ | 2.5 s |  |
| 7 | 0:15.5 | Hifz schedule | chip «عمّ وتبارك ثم الفاتحة» (selected) | hover | text: عمّ وتبارك ثم الفاتحة | 2.5 s |  |
| 8 | 0:21.5 | Hifz schedule | chip «من الناس» | click | text: من الناس | 5.0 s | Small spinners replace the card numbers, then new numbers. |
| 9 | 0:28 | Hifz schedule | switch «لا تُعِد ما حفظتُه (… سورة)» | hover | text: لا تُعِد ما حفظتُه | 8.0 s | Leave it on. |
| 10 | 0:36 | Hifz schedule | list | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 2.0 s |  |
| 11 | 0:38 | Hifz schedule | card «6 أشهر» with «قصوى» and «لا تصلح إلا لمن تفرّغ للحفظ تمامًا.» | hover | text: لا تصلح إلا لمن تفرّغ | 4.0 s |  |
| 12 | 0:42 | Hifz schedule | card «سنتان» («مريحة», selected) | hover | text: سنتان | 3.0 s |  |
| 13 | 0:45 | Hifz schedule | line «≈ … صفحة جديدة يوميًا · ≈ … ساعة في آخرها» | hover | text: صفحة جديدة يوميًا | 7.0 s |  |
| 14 | 0:52.5 | Hifz schedule | card «19 شهرًا» («متوسطة») | click | text: 19 شهرًا | 3.0 s | Thick green border and a check icon. |
| 15 | 0:56 | Hifz schedule | list | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 2.0 s | Shows «ابدأ الخطة اليوم» and the grey note at the bottom; don't press it (day 99). |
| 16 | 0:58.5 | Hifz schedule | (hold) | wait |  | 5.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | خطة حفظ على قدرك | A hifz plan that fits you | ለእርስዎ የሚስማማ የሂፍዝ ዕቅድ |
| 0:06–0:13 | ابحث: «جدول الحفظ» | Search: “Hifz schedule” | ይፈልጉ፦ «የሂፍዝ ፕሮግራም» |
| 0:13–0:21 | «من أين تبدأ؟»: ثلاثة اتجاهات | “Where do you start?”: three ways | «ከየት ይጀምራሉ?»፦ ሦስት መንገዶች |
| 0:21–0:28 | «من الناس» ← تُحسب من جديد | “From An-Nas” → recalculated | «ከአን-ናስ» → እንደገና ይሰላል |
| 0:28–0:36 | «لا تُعِد ما حفظتُه» | “Don't repeat what I memorized” | «የሸመደድኩትን አትድገም» |
| 0:36–0:45 | ٦ إلى ٢٧ شهرًا • «قصوى» للمتفرّغ | 6 to 27 months • “Maximum” is full-time | ከ6 እስከ 27 ወር • «ከፍተኛ» ለሙሉ ጊዜ |
| 0:45–0:52 | صفحات يوميًا • ساعات في آخرها | Pages a day • hours at the end | ገጾች በቀን • ሰዓታት በመጨረሻው |
| 0:52–0:59 | «19 شهرًا» ✓ | “19 months” ✓ | «19 ወራት» ✓ |
| 0:59–1:04 | غدًا: ورد اليوم | Tomorrow: today's portion | ነገ፦ የዛሬው ክፍል |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P9 (Low): changing chips or the switch quickly can leave the numbers of an older choice on the cards.
- HFZ-P8 (Medium): the plan skipped only ticked surahs, not pages done in the 3×3 session — fixed in draft PR #25 (memorized pages are skipped too).

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Draft PR #25: the switch «لا تُعِد ما حفظتُه» now also skips pages already in review, not only ticked surahs (the {n} still counts surahs).
- The switch is only toggled in narration, not on camera, to avoid HFZ-P9's stale numbers in the take.
- Friday check: PR #25 open — after merge re-check the estimates on the cards and that the switch still shows «({n} سورة)».

Code: PR #25 head d304112: lib/screens/hifz_schedule_screen.dart (_chooser hs_direction, hs_dir_hybrid / reverse / mushaf, hs_skip_memorized, hs_choose, _timelineCard hs_tl_months6…27, hs_pace_*, hs_per_day, hs_fulltime_warning, hs_start, hs_honest_note; _refreshEstimates with memorizedPages); lib/services/hifz/schedule_generator.dart:38 (HifzTimeline).
