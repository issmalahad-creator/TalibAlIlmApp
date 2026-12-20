# Day 5 · STR-5 · بطاقة «اليوم» / The Today card in the menu

Amharic title: በምናሌው ውስጥ ያለው የ«ዛሬ» ካርድ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master ec84118. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ماذا أفعل الآن؟ بطاقة «اليوم» تجيبك بضغطة واحدة.
- **English:** What should I do now? The Today card answers in one tap.
- **Amharic (needs native check):** አሁን ምን ላድርግ? የ«ዛሬ» ካርድ በአንድ ንክኪ ይመልስልዎታል።

## Before recording

- So the prayer line shows: open «كل الأقسام» → «العبادة» → «مواقيت الصلاة» → «اختر مدينتك» → «أديس أبابا» once, before recording. (On Windows there is usually no GPS, and the card never asks for location itself.)
- Optional, for more lines: a medicine due within 24 hours (علاجاتي), a hifz plan (جدول الحفظ), pages due for review, or an open most-important task for today in «مُحرّك الحياة». Do this on a test profile if you don't want demo data in your own.
- If the prayer line turns orange (20 minutes or less to the prayer), that's expected and fine to record.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ماذا أفعل الآن؟ بطاقة «اليوم» تجيبك بضغطة واحدة. | What should I do now? The Today card answers in one tap. |
| 0:06–0:13 | افتح القائمة من زر «كل الأقسام». أول ما تراه تحت مربع البحث بطاقة «اليوم». | Open the menu with the “All sections” button. Right under the search box is the Today card. |
| 0:13–0:23 | سطر الصلاة القادمة: اسمها ووقتها، والوقت المتبقي بجانبها. وإذا بقيت عشرون دقيقة أو أقل صار السطر برتقاليًا. | The next-prayer line: its name and time, with the time left beside it. With twenty minutes or less to go, the line turns orange. |
| 0:23–0:33 | وتظهر أسطر أخرى عند الحاجة فقط: جرعة الدواء القادمة، وورد الحفظ من خطتك، والصفحات التي تنتظر المراجعة، وأهم مهمة لليوم. | Other lines appear only when they apply: your next medicine dose, today's hifz from your plan, pages waiting for review, and today's most important task. |
| 0:33–0:41 | كل سطر يفتح مكانه. اضغط سطر الصلاة، فتفتح شاشة «أوقات الصلاة». | Each line opens its place. Tap the prayer line and the Prayer Times screen opens. |
| 0:41–0:48 | ارجع، وافتح القائمة من جديد: البطاقة تُحدَّث في كل مرة تفتحها. | Go back and open the menu again: the card refreshes every time you open it. |
| 0:48–0:55 | وإن لم يكن شيء ينتظرك ترى: «لا شيء ينتظرك الآن — بارك الله في وقتك». | When nothing is waiting, it says: “Nothing waiting for you right now — may Allah bless your time.” |
| 0:55–1:00 | سطر الصلاة يحتاج مدينتك: اخترها مرة واحدة من «أوقات الصلاة». | The prayer line needs your city: choose it once in Prayer Times. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:08 | Side menu | card «اليوم» under «ابحث عن قسم…» | hover | text: اليوم | 4.0 s | The lines load within about 3 s of opening. |
| 4 | 0:13 | Side menu › اليوم | prayer line (clock icon, prayer name and time, countdown on the left) | hover | fraction_in_drawer: [0.5, 0.2] | 9.0 s |  |
| 5 | 0:23 | Side menu › اليوم | other lines, if any | hover | fraction_in_drawer: [0.5, 0.26] | 9.0 s | If only the prayer line is there, keep the pointer still on the card. |
| 6 | 0:35 | Side menu › اليوم | prayer line | click | fraction_in_drawer: [0.5, 0.2] | 1.5 s | Menu closes and «أوقات الصلاة» opens. |
| 7 | 0:37 | Prayer times «أوقات الصلاة» | app bar title | wait_for | text: أوقات الصلاة | 3.0 s |  |
| 8 | 0:41 | Prayer times | back arrow (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s | Accessible name comes from Flutter's Arabic Material strings; check it in the dry run. |
| 9 | 0:43 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 10 | 0:45 | Side menu | card «اليوم» | hover | text: اليوم | 10.0 s |  |
| 11 | 0:55 | Side menu | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | بطاقة «اليوم»: ماذا ينتظرك الآن | The Today card: what's waiting for you now | የ«ዛሬ» ካርድ፦ አሁን የሚጠብቅዎት |
| 0:06–0:13 | تحت مربع البحث في «كل الأقسام» | Under the search box in “All sections” | በ«ሁሉም ክፍሎች» ውስጥ ከፍለጋ ሳጥኑ በታች |
| 0:13–0:23 | الصلاة القادمة ووقتها — برتقالي قبلها بـ ٢٠ دقيقة | Next prayer and its time — orange in the last 20 minutes | ቀጣዩ ሶላትና ሰዓቱ — በመጨረሻ 20 ደቂቃዎች ብርቱካናማ ይሆናል |
| 0:23–0:33 | الدواء • ورد الحفظ • المراجعة • أهم مهمة | Medicine • Today's hifz • Reviews due • Top task | መድኃኒት • የዛሬ ሐፍዝ • ክለሳ • ዋና ተግባር |
| 0:33–0:41 | كل سطر يفتح مكانه | Each line opens its place | እያንዳንዱ መስመር የራሱን ቦታ ይከፍታል |
| 0:41–0:48 | تُحدَّث كلما فتحت القائمة | Refreshes each time you open the menu | ምናሌውን በከፈቱ ቁጥር ይታደሳል |
| 0:48–0:55 | «لا شيء ينتظرك الآن — بارك الله في وقتك.» | “Nothing waiting for you right now — may Allah bless your time.” | «አሁን የሚጠብቅህ ነገር የለም — አላህ ጊዜህን ይባርክ።» |
| 0:55–1:00 | اختر مدينتك مرة من «أوقات الصلاة» | Choose your city once in Prayer Times | ከተማዎን አንድ ጊዜ በ«የጸሎት ሰዓቶች» ይምረጡ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P16 (Low): the menu calls this section «مواقيت الصلاة» but the screen title reads «أوقات الصلاة». The narration uses the screen's title.
- STR-P1 (High): notifications don't fire on Windows, so the medicine line can show a dose whose alarm never rings on the PC. Not shown in this video.

## Windows vs Android

Same card on both. On Android the prayer line can use GPS if location permission was given elsewhere; on Windows set the city by hand.

## Changed from the syllabus after checking the code

- The prayer line needs a saved city or an existing location fix; the card never asks for location. Added the city prep step.
- Medicine line turns orange 15 minutes before a pending dose (the 20-minute rule is the prayer line's).
- The fifth line is the first open most-important task from «مُحرّك الحياة» for today.
- The syllabus also tapped the review line; skipped here because it needs memorized pages due. Kept to the prayer line.

Code: lib/widgets/today_card.dart (3 s timeout per source; prayer urgent ≤ 20 min; medicine urgent ≤ 15 min when pending; today_nothing); lib/services/location_service.dart (mayAskPermission: false, manual location); lib/widgets/location_problem_view.dart (loc_choose_city); lib/data/major_cities.dart (أديس أبابا).
