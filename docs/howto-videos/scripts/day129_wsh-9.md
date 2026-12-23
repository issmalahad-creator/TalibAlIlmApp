# Day 129 · WSH-9 · صفحة الأذكار / The adhkar home

Amharic title: የአዝካር መነሻ ገጽ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كل ذكر ودعاء في حصن المسلم مرتّب في صفحة واحدة.
- **English:** Every dhikr and dua of Hisn al-Muslim, arranged on one page.
- **Amharic (needs native check):** የሒስኑል ሙስሊም ዚክርና ዱዓ በሙሉ በአንድ ገጽ ተደራጅቷል።

## Before recording

- Arabic UI, Mushaf home. Open «الأذكار» from the menu search («الأذكار»); the screen's own title reads «حصن المسلم» (WSH-P16).
- So one card shows the done mark: earlier the same day open «دعاء لبس الثوب» (one dhikr, one count) and click it once until «ما شاء الله» shows, then «تم». It then shows ✓ and 🔥 1.
- Don't open any other daily card today before recording, so the rest show the empty circle.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كل ذكر ودعاء في حصن المسلم مرتّب في صفحة واحدة. | Every dhikr and dua of Hisn al-Muslim, arranged on one page. |
| 0:06–0:13 | افتح «الأذكار» من القائمة. تُفتح الصفحة بعنوان «حصن المسلم». | Open Adhkar from the menu. The page opens with the title Hisn al-Muslim. |
| 0:13–0:23 | في الأعلى «عبادتك اليوم»: أذكار يومك من الاستيقاظ إلى النوم. بجانب كل بطاقة الوقت التقريبي لقراءتها. | At the top, “Your worship today”: your day's adhkar from waking to sleep. Each card shows roughly how long it takes. |
| 0:23–0:31 | ما أتممته اليوم تظهر عليه علامة صح، وشعلة بعدد الأيام المتتالية. | What you finished today gets a check mark, and a flame with your run of days. |
| 0:31–0:38 | وتحتها بطاقة «الرقية الشرعية»: كل بند فيها بمصدره، ولها درسان قريبًا. | Below them, the Ruqya card: every item with its source. It gets two lessons soon. |
| 0:38–0:47 | انزل: «أذكارك»، ثم «أدعية»، ثم «مناسبات وأعمال» مقسّمة إلى السفر والجنازة والحج والطعام. | Scroll down: “Your adhkar”, then “Duas”, then “Occasions”, split into travel, funerals, Hajj and food. |
| 0:47–0:54 | وفي الآخر «أخرى»: فضائل وآداب عامة. اضغط أي سطر ليُفتح. | Last comes “Other”: general virtues and manners. Tap any row to open it. |
| 0:54–1:00 | غدًا: كيف تقرأ الذكر وتعدّه. | Tomorrow: how to read a dhikr and count it. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08 | Side menu › search | search box | type `الأذكار` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 5 | 0:09 | Side menu › search | result «الأذكار» | click | text: الأذكار | 1.5 s | Menu closes; «حصن المسلم» opens. |
| 6 | 0:11 | Adhkar «حصن المسلم» | app bar title «حصن المسلم» | wait_for | text: عبادتك اليوم | 2.0 s |  |
| 7 | 0:14 | Adhkar | first daily card «أذكار الاستيقاظ من النوم» with «⏱ ~N دقائق» | hover | text: أذكار الاستيقاظ من النوم | 9.0 s |  |
| 8 | 0:24 | Adhkar | card «دعاء لبس الثوب» (✓ and 🔥 1) | hover | text: دعاء لبس الثوب | 6.0 s |  |
| 9 | 0:31 | Adhkar | list | scroll {'direction': 'down', 'clicks': 8} | fraction: [0.5, 0.6] | 1.0 s | Past the 17 daily cards, until the Ruqya card shows. |
| 10 | 0:33 | Adhkar | card «الرقية الشرعية» (subtitle «رقية صحيحة، كل بند بمصدره») | hover | text: رقية صحيحة، كل بند بمصدره | 5.0 s | Hover only; Ruqya has its own videos (days 135-136). |
| 11 | 0:38 | Adhkar | list | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 2.5 s | Header «أذكارك» passes. |
| 12 | 0:41 | Adhkar | list | scroll {'direction': 'down', 'clicks': 12} | fraction: [0.5, 0.6] | 2.5 s | «أدعية» passes. |
| 13 | 0:44 | Adhkar | header «مناسبات وأعمال» and its sub-heads | wait_for | text: مناسبات وأعمال | 3.0 s | If it is not on screen yet, scroll a few more clicks. Sub-heads: «السفر», «الجنازة والمرض», «الحج والعمرة», «الطعام والصيام». |
| 14 | 0:47 | Adhkar | list | scroll {'direction': 'down', 'clicks': 30} | fraction: [0.5, 0.6] | 3.0 s | To the end: header «أخرى». |
| 15 | 0:51 | Adhkar | header «أخرى» and its hint | hover | text: فضائل وآداب عامة | 3.0 s |  |
| 16 | 0:54 | Adhkar | list back to the top | scroll {'direction': 'up', 'clicks': 80} | fraction: [0.5, 0.6] | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | حصن المسلم في صفحة واحدة | Hisn al-Muslim on one page | ሒስኑል ሙስሊም በአንድ ገጽ |
| 0:06–0:13 | «الأذكار» ← «حصن المسلم» | “Adhkar” → “Hisn al-Muslim” | «አዝካር» → «ሒስኑል ሙስሊም» |
| 0:13–0:23 | «عبادتك اليوم» • ⏱ الوقت التقريبي | “Your worship today” • ⏱ time needed | «የዛሬ ዒባዳዎ» • ⏱ የሚወስደው ጊዜ |
| 0:23–0:31 | ✓ أتممته اليوم • 🔥 أيام متتالية | ✓ done today • 🔥 days in a row | ✓ ዛሬ ተጠናቋል • 🔥 ተከታታይ ቀናት |
| 0:31–0:38 | «الرقية الشرعية»: كل بند بمصدره | “Ruqya”: every item sourced | «ሩቅያ»፦ እያንዳንዱ ከምንጩ ጋር |
| 0:38–0:47 | أذكارك • أدعية • مناسبات وأعمال | Your adhkar • Duas • Occasions | አዝካርዎ • ዱዓዎች • አጋጣሚዎች |
| 0:47–0:54 | «أخرى» • اضغط أي سطر | “Other” • tap any row | «ሌሎች» • ማንኛውንም መስመር ይንኩ |
| 0:54–1:00 | غدًا: قراءة الذكر وعدّه | Tomorrow: reading and counting | ነገ፦ ዚክርን ማንበብና መቁጠር |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P16 (Low): the menu says «الأذكار» but the screen title is «حصن المسلم». Narration names both.
- WSH-P25 (Low): category titles stay Arabic in the English UI, and the row chevron points the wrong way in left-to-right.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Section «مناسبات وأعمال» sub-heads are «السفر», «الجنازة والمرض», «الحج والعمرة», «الطعام والصيام» (code labels), and «أخرى» has the hint «فضائل وآداب عامة، ليست أذكارًا أو أدعية بعينها».
- The 🔥 badge shows only once a card has a run of at least one day; prep finishes one short card first.
- The video ends by scrolling back up instead of opening a row (tomorrow's video opens one).

Code: lib/screens/adhkar_screen.dart (build: ad_today core cards, ruqya Card feat_ruqya/ruqya_intro_title, ad_dhikr, ad_dua, ad_occasions + _occasionLabels, ad_other; _CoreCard check_circle, ad_minutes, 🔥 streak); assets/adhkar/hisn_almuslim.json (17 is_daily_core categories); lib/services/app_feature_registry.dart adhkar.
