# Day 209 · KNW-21 · باب الأدب / Good manners lessons

Amharic title: የሥነ-ምግባር ትምህርቶች (needs native check)

Length: about 56 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** درس قصير في الأخلاق، وعمل واحد تطبّقه اليوم.
- **English:** A short lesson in good character, and one thing to do today.
- **Amharic (needs native check):** አጭር የሥነ-ምግባር ትምህርት፣ ዛሬ የሚተገብሩት አንድ ተግባር።

Sources:
- Lesson read aloud: the «الصدق» card, the app's own lesson text in lib/data/adab_lessons_seed.dart (adabLessonsSeed[1]). The file says these lessons are written in the app's own words, not quotations of a hadith; the narration reads it as the app's advice, not as a hadith.

## Before recording

- App open on the Mushaf home, Arabic.
- Nothing to seed or reset: the screen is read-only.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | درس قصير في الأخلاق، وعمل واحد تطبّقه اليوم. | A short lesson in good character, and one thing to do today. |
| 0:06–0:13 | افتح «كل الأقسام»، واكتب «الأدب»، ثم افتح «باب الأدب». | Open “All sections”, type “manners”, then open “Good manners”. |
| 0:13–0:21 | القسم الأول «حسن الخلق والأدب»: بطاقات قصيرة، على كل بطاقة وسم بموضوعها. | The first part, “Good character and manners”: short cards, each tagged with its theme. |
| 0:21–0:29 | حسن الخلق، الصدق، بر الوالدين، صلة الرحم، وغيرها. كل درس سطر واحد فيه عمل محدّد. | Good character, truthfulness, kindness to parents, ties of kinship, and more. Each lesson is one line with a clear action. |
| 0:29–0:37 | مثلًا بطاقة الصدق تقول: التزم الصدق اليوم في أمر قد يكون فيه إغراء للكذب، ولو كان صغيرًا. | For example, the truthfulness card says: be truthful today in something where lying is tempting, even if it is small. |
| 0:37–0:45 | انزل إلى القسم الثاني «قيمة القرب من القرآن»: دروس عن الورد والمراجعة والتدبّر. | Scroll down to the second part, “The value of closeness to the Quran”: lessons on the daily wird, review and reflection. |
| 0:45–0:51 | لا أزرار هنا ولا علامات. اختر بطاقة واحدة، واعمل بها اليوم. | There are no buttons or marks here. Pick one card, and act on it today. |
| 0:51–0:56 | غدًا: تدريب الرِّفق، وتكليف اليوم. | Tomorrow: training gentleness, and today's practice. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `الأدب` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10.5 | Side menu › search | result «باب الأدب» | click | text: باب الأدب | 1.5 s | Menu closes and the section opens. |
| 6 | 0:13 | Good manners «باب الأدب» | heading «حسن الخلق والأدب» | hover | text: حسن الخلق والأدب | 3.0 s |  |
| 7 | 0:16.5 | Good manners | first card's tag «حسن الخلق» | hover | fraction: [0.8, 0.24] | 4.0 s | Green tag at the top-right of the first card; adjust in the dry run. |
| 8 | 0:21 | Good manners | tags «الصدق», «بر الوالدين», «صلة الرحم» | hover | text: بر الوالدين | 4.0 s |  |
| 9 | 0:25.5 | Good manners | tag «صلة الرحم» | hover | text: صلة الرحم | 3.0 s |  |
| 10 | 0:29 | Good manners | card «الصدق» (lesson text) | hover | text: التزم الصدق اليوم | 7.5 s |  |
| 11 | 0:37 | Good manners | lesson list | scroll {'direction': 'down', 'clicks': 12} | fraction: [0.5, 0.6] | 2.0 s |  |
| 12 | 0:39.5 | Good manners | heading «قيمة القرب من القرآن» | hover | text: قيمة القرب من القرآن | 3.0 s |  |
| 13 | 0:43 | Good manners | tag «المداومة على الورد» | hover | text: المداومة على الورد | 3.0 s |  |
| 14 | 0:46.5 | Good manners | lesson list | scroll {'direction': 'up', 'clicks': 12} | fraction: [0.5, 0.6] | 2.0 s |  |
| 15 | 0:49 | Good manners | (hold) | wait |  | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | درس قصير وعمل لليوم | A short lesson, one action for today | አጭር ትምህርት፣ ለዛሬ አንድ ተግባር |
| 0:06–0:13 | «كل الأقسام» ← «باب الأدب» | “All sections” → “Good manners” | «ሁሉም ክፍሎች» → «የሥነ-ምግባር ክፍል» |
| 0:13–0:21 | «حسن الخلق والأدب» | “Good character and manners” | «መልካም ሥነ-ምግባርና አደብ» |
| 0:21–0:29 | لكل بطاقة موضوع وعمل | Each card: a theme and an action | እያንዳንዱ ካርድ፦ ርዕስና ተግባር |
| 0:29–0:37 | مثال: بطاقة «الصدق» | Example: the “Truthfulness” card | ምሳሌ፦ የ«እውነተኝነት» ካርድ |
| 0:37–0:45 | «قيمة القرب من القرآن» | “The value of closeness to the Quran” | «ለቁርኣን የመቅረብ ዋጋ» |
| 0:45–0:51 | اختر بطاقة واعمل بها | Pick a card and act on it | አንድ ካርድ መርጠው ይተግብሩት |
| 0:51–0:56 | غدًا: تدريب الرِّفق | Tomorrow: training gentleness | ነገ፦ የርኅራኄ ልምምድ |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- 12 lessons under «حسن الخلق والأدب» (themes include «حسن الخلق», «الصدق», «بر الوالدين», «صلة الرحم», «حسن الجوار», «كظم الغيظ») and 6 under «قيمة القرب من القرآن».
- Lesson text and theme tags are Arabic only, in every app language (content in data/adab_lessons_seed.dart has no translations).

Code: lib/screens/adab_screen.dart (x_adab_title, x_adab_khuluq, x_adab_quran, _LessonCard theme tag + lessonText); lib/data/adab_lessons_seed.dart (adabLessonsSeed, quranVirtueLessonsSeed); lib/services/app_feature_registry.dart (adab names).
