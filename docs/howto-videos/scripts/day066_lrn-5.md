# Day 66 · LRN-5 · تعلّم هذا والإعراب التفاعلي / Learn this / Interactive iʿrāb buttons

Amharic title: «ይህን ተማር» እና መስተጋባራዊ ኢዕራብ (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** من كلمة واحدة طريقان للتعمّق: درس عن قاعدتها، أو إعراب آيتها كلها.
- **English:** From one word, two ways to go deeper: a lesson on its rule, or the iʿrāb of its whole ayah.
- **Amharic (needs native check):** ከአንድ ቃል ሁለት የጥልቀት መንገዶች፦ ስለ ደንቡ ትምህርት፣ ወይም የሙሉ አንቀጹ ኢዕራብ።

Sources:
- Al-Fātiḥa 1:2, word «ٱلۡحَمۡدُ» — named, not recited (assets/mushaf/mushaf_layout.json.gz, page 1). Its lesson is concept:nahw:mubtada_khabar «المبتدأ والخبر» in assets/quran_learning/prototype.json.

## Before recording

- Mushaf home on page 1 (Al-Fatiha): press Ctrl+G, type 1, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- Internet not needed.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | من كلمة واحدة طريقان للتعمّق: درس عن قاعدتها، أو إعراب آيتها كلها. | From one word, two ways to go deeper: a lesson on its rule, or the iʿrāb of its whole ayah. |
| 0:06–0:13 | اضغط «الحمد». في أسفل البطاقة زرّان: «تعلّم هذا» الذهبي، و«الإعراب التفاعلي». | Tap “al-ḥamdu”. At the bottom of the card are two buttons: the gold “Learn this”, and “Interactive iʿrāb”. |
| 0:13–0:20 | يبقى الزرّان رماديين لحظةً حتى تنتهي البطاقة من التحميل، ثم يصبحان جاهزين. | They stay grey for a moment while the card loads, then they're ready. |
| 0:20–0:28 | اضغط «الإعراب التفاعلي»: تُغلق البطاقة، وتنفتح شاشة إعراب الآية، والكلمة محدّدة. | Tap “Interactive iʿrāb”: the card closes and the ayah's iʿrāb screen opens, with the word selected. |
| 0:28–0:35 | اضغط «رجوع» إلى المصحف، ثم اضغط «الحمد» مرة أخرى. | Press Back to the Mushaf, then tap “al-ḥamdu” again. |
| 0:35–0:43 | اضغط «تعلّم هذا». لهذه الكلمة درس مرتبط، فينفتح درس «المبتدأ والخبر». | Tap “Learn this”. This word has a linked lesson, so “Subject and predicate” opens. |
| 0:43–0:51 | وإن لم يكن للكلمة درس بعد، يفتح الزر شاشة الإعراب نفسها بدلًا منه. | If a word has no lesson yet, the button opens the same iʿrāb screen instead. |
| 0:51–0:58 | وغدًا: الدرس العلمي، وزر «طبّق ما تعلمت في القرآن». | Tomorrow: the lesson, and the “Apply what you learned in the Quran” button. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 1 | word «ٱلۡحَمۡدُ» | click | fraction: [0.66, 0.44] | 1.0 s |  |
| 3 | 0:07.5 | Word card | gold button «تعلّم هذا» (bottom bar) | hover | text: تعلّم هذا | 3.0 s |  |
| 4 | 0:10.5 | Word card | text button «الإعراب التفاعلي» (bottom bar) | hover | text: الإعراب التفاعلي | 9.0 s | Both are disabled until the card's facts load (usually under a second). |
| 5 | 0:20 | Word card | «الإعراب التفاعلي» | click | text: الإعراب التفاعلي | 1.5 s |  |
| 6 | 0:22 | «إعراب الآية — الفاتحة 2» | app-bar title | wait_for | text: إعراب الآية — الفاتحة 2 | 6.0 s | The «ٱلۡحَمۡدُ» chip is the selected (green) one. |
| 7 | 0:28 | iʿrāb screen | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.5 s |  |
| 8 | 0:31 | Mushaf, page 1 | word «ٱلۡحَمۡدُ» | click | fraction: [0.66, 0.44] | 4.0 s |  |
| 9 | 0:35 | Word card | «تعلّم هذا» | click | text: تعلّم هذا | 1.5 s |  |
| 10 | 0:37 | Lesson «المبتدأ والخبر» | app-bar title | wait_for | text: المبتدأ والخبر | 6.0 s |  |
| 11 | 0:43 | Lesson «المبتدأ والخبر» | (hold on the lesson) | wait |  | 8.0 s |  |
| 12 | 0:51 | Lesson | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s | Back returns to the word card (it stays open under the lesson). |
| 13 | 0:53.5 | Word card | page area above the card | click | fraction: [0.5, 0.14] | 4.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | طريقان للتعمّق من كلمة | Two ways deeper from one word | ከአንድ ቃል ሁለት የጥልቀት መንገዶች |
| 0:06–0:13 | «تعلّم هذا» • «الإعراب التفاعلي» | “Learn this” • “Interactive iʿrāb” | «ይህን ተማር» • «መስተጋባራዊ ኢዕራብ» |
| 0:13–0:20 | ينتظران انتهاء التحميل | They wait for the card to load | ካርዱ እስኪጭን ይጠብቃሉ |
| 0:20–0:28 | «إعراب الآية — الفاتحة 2» | “Iʿrāb of the ayah — Al-Fātiḥa 2” | «የአንቀጹ ኢዕራብ — አል-ፋቲሓ 2» |
| 0:28–0:35 | «رجوع» ثم «الحمد» مجددًا | Back, then “al-ḥamdu” again | «ተመለስ»፣ ከዚያ «አል-ሐምዱ» እንደገና |
| 0:35–0:43 | درس «المبتدأ والخبر» | Lesson: “Subject and predicate” | ትምህርት፦ «ባለቤትና ተሳቢ» |
| 0:43–0:51 | لا درس؟ شاشة الإعراب | No lesson? The iʿrāb screen | ትምህርት የለም? የኢዕራብ ማያ |
| 0:51–0:58 | غدًا: الدرس العلمي | Tomorrow: the lesson | ነገ፦ ትምህርቱ |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P5 (Medium): if a word's concept is missing, «تعلّم هذا» opens a lesson screen that spins forever.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The iʿrāb screen's title is «إعراب الآية — الفاتحة 2» (with a dash), checked in irab_view_screen.dart.
- After «تعلّم هذا», Back returns to the word card, not the Mushaf: the card stays open under the lesson.
- Friday check: LRN-P5 (Medium) — once fixed, a missing concept shows a message and a button back to the iʿrāb view; the narration at 43–51 s stays true.

Code: lib/screens/quran_learning/knowledge_surface.dart (_actionBar enabled: r != null, ql_learn_this / ql_interactive_irab; _learn: conceptId → LearningLessonScreen else IrabViewScreen; _openIrab after pop); irab_view_screen.dart app-bar title ql_irab_title — surah ayah; assets/quran_learning/prototype.json nahw:1:2:1 concept_id concept:nahw:mubtada_khabar.
