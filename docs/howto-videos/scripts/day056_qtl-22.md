# Day 56 · QTL-22 · القاعدة النورانية / Noorani Qaida: the lesson list

Amharic title: ኑራኒያ ቃዒዳ፦ የትምህርቶቹ ዝርዝር (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** القرآن يبدأ بالحروف، والقاعدة النورانية تعلّمك قراءته خطوة خطوة.
- **English:** Reading the Quran starts with letters, and the Noorani Qaida teaches it step by step.
- **Amharic (needs native check):** ቁርኣንን ማንበብ በፊደላት ይጀምራል፤ ኑራኒያ ቃዒዳ ደረጃ በደረጃ ያስተምራል።

## Before recording

- Mushaf home, Arabic UI.
- Fresh Qaida progress so the card reads «0 من 9» and lesson 1 has the green border. Progress is kept as qaida_q01…q09 rows in arabic_curriculum_progress inside %APPDATA%\com.sunnahinstitute\talib_alilm_app\databases\talib_alilm.db: back up that file before days 56–57 and restore it after day 57.
- No Qaida sounds are recorded yet (assets/qaida/audio holds only a README), so no 🔊 count shows on the cards. That is expected.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | القرآن يبدأ بالحروف، والقاعدة النورانية تعلّمك قراءته خطوة خطوة. | Reading the Quran starts with letters, and the Noorani Qaida teaches it step by step. |
| 0:06–0:14 | افتح «كل الأقسام»، واكتب «القاعدة» في مربع البحث، ثم اضغط «القاعدة النورانية». | Open “All sections”, type “Qaida” in the search box, then tap “Noorani Qaida”. |
| 0:14–0:22 | في الأعلى سطر يشرح الطريق: من الحرف المفرد إلى الشدّة، في تسعة دروس. | At the top, one line explains the path: from the single letter to the shadda, in nine lessons. |
| 0:22–0:30 | وتحته شريط التقدّم، وبجانبه عدد الدروس التي أتممتها، مثل «0 من 9». | Below it is the progress bar, with the number of lessons you've finished beside it, like “0 of 9”. |
| 0:30–0:39 | كل درس بطاقة: رقمه، واسمه، وعدد خاناته، وأمثلة من حروفه على اليسار. | Each lesson is a card: its number, its name, how many cells it has, and sample letters on the left. |
| 0:39–0:46 | الدرس الذي ينتظرك محاط بإطار أخضر، والدرس المكتمل يحمل علامة ✓ بدل رقمه. | The lesson waiting for you has a green border, and a finished lesson shows ✓ instead of its number. |
| 0:46–0:54 | والدروس بالترتيب: الحروف المفردة، ثم الحركات والتنوين والمدّ، حتى السكون والشدّة. | The lessons go in order: single letters, then short vowels, tanween and madd, up to sukoon and shadda. |
| 0:54–1:00 | اضغط الدرس الأول لتفتحه. وغدًا: درس القاعدة من الداخل. | Tap the first lesson to open it. Tomorrow: inside a Qaida lesson. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.2 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `القاعدة` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10.5 | Side menu › search | result «القاعدة النورانية» | click | text: القاعدة النورانية | 1.5 s | Menu closes; «القاعدة النورانية» opens. |
| 6 | 0:14 | Qaida «القاعدة النورانية» | intro line «تعلّم قراءة القرآن خطوة خطوة…» | hover | text: تعلّم قراءة القرآن خطوة خطوة | 7.0 s |  |
| 7 | 0:22 | Qaida | progress bar and «0 من 9» | hover | text: من 9 | 7.5 s |  |
| 8 | 0:30 | Qaida | lesson 1 card title «الحروف المفردة» | hover | text: الحروف المفردة | 4.0 s |  |
| 9 | 0:34 | Qaida | lesson 1 sample letters (left end of the card) | hover | fraction: [0.16, 0.25] | 4.5 s | Sample letters «ا  ب  ت» in Mushaf script. |
| 10 | 0:39 | Qaida | lesson 1 number circle (green border around the card) | hover | fraction: [0.9, 0.25] | 6.5 s |  |
| 11 | 0:46 | Qaida | lesson list | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 3.0 s |  |
| 12 | 0:50 | Qaida | lesson 9 card «الشدّة» | hover | text: الشدّة | 2.5 s |  |
| 13 | 0:53 | Qaida | lesson list | scroll {'direction': 'up', 'clicks': 6} | fraction: [0.5, 0.6] | 1.5 s |  |
| 14 | 0:55 | Qaida | lesson 1 card «الحروف المفردة» | click | text: الحروف المفردة | 1.5 s | Lesson screen «الدرس 1 · الحروف المفردة» opens. |
| 15 | 0:57 | Qaida lesson | app bar title | wait_for | text: الدرس 1 | 3.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | القاعدة النورانية: القراءة خطوة خطوة | Noorani Qaida: reading step by step | ኑራኒያ ቃዒዳ፦ ደረጃ በደረጃ ማንበብ |
| 0:06–0:14 | ابحث عن «القاعدة» في القائمة | Search the menu for “Qaida” | በምናሌው «ቃዒዳ» ይፈልጉ |
| 0:14–0:22 | من الحرف المفرد إلى الشدّة | From the single letter to the shadda | ከነጠላ ፊደል እስከ ሸዳ |
| 0:22–0:30 | شريط التقدّم: «0 من 9» | Progress bar: “0 of 9” | የሂደት አሞሌ፦ «ከ9 0» |
| 0:30–0:39 | رقم • اسم • عدد الخانات • أمثلة | Number • name • cells • samples | ቁጥር • ስም • ሳጥኖች • ምሳሌዎች |
| 0:39–0:46 | الإطار الأخضر: درسك التالي | Green border: your next lesson | አረንጓዴ ጠርዝ፦ ቀጣዩ ትምህርትዎ |
| 0:46–0:54 | تسعة دروس بالترتيب | Nine lessons in order | ዘጠኝ ትምህርቶች በቅደም ተከተል |
| 0:54–1:00 | غدًا: درس القاعدة | Tomorrow: a Qaida lesson | ነገ፦ የቃዒዳ ትምህርት |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P16 (Medium): no Qaida sound is recorded yet, so no card shows a 🔊 count and every lesson says its sounds are not recorded.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- No 🔊 count is shown on any card today, because no sounds exist (QTL-P16); the narration doesn't promise it.
- The menu search finds the section by «القاعدة» (one of its keywords) as well as by its full name.

Code: lib/screens/qaida/qaida_home_screen.dart (qaida_sub, _ProgressLine cur_n_of_m, _LessonCard: check icon when done, green 1.6 border when isNext, qaida_items_n, sample letters); assets/qaida/qaida_lessons.json (9 lessons); basic_translations.dart qaida_q01…q09_title; lib/services/app_feature_registry.dart (qaida keywords).
