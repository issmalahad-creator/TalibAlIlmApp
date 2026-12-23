# Day 53 · QTL-19 · ورد اليوم / Today's wird checklist

Amharic title: የዛሬ ዊርድ ዝርዝር (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** قرآن وأذكار واستغفار وقراءة، في قائمة يومية واحدة.
- **English:** Quran, adhkar, istighfar and a reading, in one daily list.
- **Amharic (needs native check):** ቁርኣን፣ አዝካር፣ ኢስቲግፋርና ንባብ፣ በአንድ ዕለታዊ ዝርዝር።

## Before recording

- Mushaf home in Arabic. «ورد اليوم» set to «الورد المقترح» (pick it before recording if another path is saved).
- No istighfar counted today (record early in the day, before any tap), so the counter starts at «0 / 100».
- The choice is saved: this video leaves «مسار السلوك مع ابن القيّم» selected; day 54 starts from it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | قرآن وأذكار واستغفار وقراءة، في قائمة يومية واحدة. | Quran, adhkar, istighfar and a reading, in one daily list. |
| 0:06–0:13 | من «كل الأقسام» افتح «الورد والختمة»، فتظهر صفحة «ورد اليوم». | From “All sections”, open “Wird and khatma”; the “Today's wird” page appears. |
| 0:13–0:21 | في الأعلى «اختر وردك» وتحته وصف الورد، والافتراضي «الورد المقترح». | At the top is “Choose your wird” with its description below; the default is “Suggested wird”. |
| 0:21–0:29 | افتح القائمة: مسار التدبّر مع ابن كثير، ومسارا العقيدة، ومسار السلوك مع ابن القيّم. | Open the list: a reflection path with Ibn Kathir, two creed paths, and a conduct path with Ibn al-Qayyim. |
| 0:29–0:36 | وكل مسار يقول بوضوح إنه من تجميع التطبيق، لا وردٌ منسوب للإمام. نختار مسار السلوك. | Each path says plainly it is the app's own compilation, not a wird attributed to the scholar. We choose the conduct path. |
| 0:36–0:44 | اضغط «الاستغفار» مع كل استغفار: يرتفع العدّاد من مئة، ويكتمل البند عند المئة. | Tap “Istighfar” with each one: the counter rises out of a hundred, and the item completes at a hundred. |
| 0:44–0:51 | و«ورد القرآن اليومي» يفتح المصحف، وعند رجوعك تتحدّث القائمة بحالة اليوم. | “Daily Quran portion” opens the Mushaf, and when you return the list updates with today's state. |
| 0:51–0:57 | وبند القراءة يفتح «مدارج السالكين» مباشرة. | The reading item opens Madarij as-Salikin directly. |
| 0:57–1:02 | غدًا: البحث في القرآن مع التفسير. | Tomorrow: searching the Quran with tafsir. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.8 s |  |
| 4 | 0:08 | Side menu › search | search box | type `الورد` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10 | Side menu › search | result «الورد والختمة» | click | text: الورد والختمة | 1.5 s | Menu closes; «ورد اليوم» opens. |
| 6 | 0:13 | Today's wird «ورد اليوم» | dropdown «اختر وردك» and the description box | hover | text: اختر وردك | 8.0 s |  |
| 7 | 0:21 | Today's wird | dropdown «الورد المقترح» | click | text: الورد المقترح | 8.0 s | Five items: «الورد المقترح», «مسار تدبّر مع ابن كثير», «مسار العقيدة مع ابن عثيمين», «مسار السلوك مع ابن القيّم», «مسار العقيدة مع ابن تيمية». |
| 8 | 0:29 | Wird list | item «مسار السلوك مع ابن القيّم» | click | text: مسار السلوك مع ابن القيّم | 2.0 s |  |
| 9 | 0:31 | Today's wird | description «ورد من تجميع التطبيق…» | hover | text: ورد من تجميع التطبيق | 5.0 s |  |
| 10 | 0:36 | Today's wird | item «الاستغفار» | click | text: الاستغفار | 1.5 s |  |
| 11 | 0:38 | Today's wird | item «الاستغفار» | click | text: الاستغفار | 1.5 s |  |
| 12 | 0:40 | Today's wird | item «الاستغفار» | click | text: الاستغفار | 1.5 s | Counter «3 / 100». |
| 13 | 0:44 | Today's wird | item «ورد القرآن اليومي» | click | text: ورد القرآن اليومي | 3.0 s | A Mushaf reader opens on top. |
| 14 | 0:47 | Mushaf | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 4.0 s | If the reader shows no back arrow, press Escape. The list reloads. |
| 15 | 0:51 | Today's wird | item «قراءة مقطع من مدارج السالكين» | click | text: قراءة مقطع من مدارج السالكين | 3.0 s |  |
| 16 | 0:54 | Madarij «مدارج السالكين» | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | قائمة يومية واحدة | One daily list | አንድ ዕለታዊ ዝርዝር |
| 0:06–0:13 | «الورد والختمة» ← «ورد اليوم» | “Wird and khatma” → “Today's wird” | «ዊርድና ኸትማ» → «የዛሬ ዊርድ» |
| 0:13–0:21 | «اختر وردك» • «الورد المقترح» | “Choose your wird” • “Suggested wird” | «ዊርድዎን ይምረጡ» • «የተጠቆመ ዊርድ» |
| 0:21–0:29 | ابن كثير • العقيدة • ابن القيّم | Ibn Kathir • creed • Ibn al-Qayyim | ኢብኑ ከሢር • ዐቂዳ • ኢብኑል ቀይም |
| 0:29–0:36 | من تجميع التطبيق | The app's own compilation | የመተግበሪያው ስብስብ |
| 0:36–0:44 | «الاستغفار» • n / 100 | “Istighfar” • n / 100 | «ኢስቲግፋር» • n / 100 |
| 0:44–0:51 | «ورد القرآن اليومي» ← المصحف | “Daily Quran portion” → the Mushaf | «ዕለታዊ የቁርኣን ድርሻ» → ሙስሐፉ |
| 0:51–0:57 | القراءة ← «مدارج السالكين» | Reading → Madarij as-Salikin | ንባብ → «መዳሪጁ ሳሊኪን» |
| 0:57–1:02 | غدًا: البحث مع التفسير | Tomorrow: search with tafsir | ነገ፦ ከተፍሲር ጋር መፈለግ |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P15 (Low): the wird templates are hardcoded Arabic.
- QTL-P14 (Medium): the Ibn Kathir path's reading item can never be marked done (day 54).

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- There are five templates, not four: «مسار العقيدة مع ابن تيمية» is the fifth.
- The side-menu entry is «الورد والختمة»; the page title is «ورد اليوم».

Code: lib/screens/wird_screen.dart (_load :45-67, _selectTemplate :69-72, _incrementIstighfar :74-81, _openItem :83-96, UI :98-137, counter «n / 100» :180); lib/data/wird_templates.dart (templates :42-97); lib/services/app_feature_registry.dart (wird :114).
