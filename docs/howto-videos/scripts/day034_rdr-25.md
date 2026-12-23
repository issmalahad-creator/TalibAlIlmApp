# Day 34 · RDR-25 · جولة في القائمة: التحميل والمعرفة / Menu tour: downloads and knowledge

Amharic title: የምናሌ ጉብኝት፦ ማውረድና ዕውቀት (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** استمع دون إنترنت، وتصفّح موضوعات القرآن، من القائمة نفسها.
- **English:** Listen offline and browse the Quran's topics, from the same menu.
- **Amharic (needs native check):** ያለ ኢንተርኔት ያዳምጡ፣ የቁርኣንን ርዕሶች ይቃኙ፣ ከዚሁ ምናሌ።

## Before recording

- Mushaf home in Arabic on page 2, top bar showing, listening bar closed.
- Close the listening bar after recording (headphones button).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | استمع دون إنترنت، وتصفّح موضوعات القرآن، من القائمة نفسها. | Listen offline and browse the Quran's topics, from the same menu. |
| 0:06–0:14 | افتح قائمة المصحف، وتحت «الخصائص» اضغط «الاستماع للآية»: يظهر شريط الاستماع أسفل الصفحة. | Open the Mushaf menu and, under “Features”, press “Listen to ayah”: the listening bar appears under the page. |
| 0:14–0:22 | هو الشريط نفسه الذي يفتحه زر السماعة في الأعلى، وشرحناه في درس سابق. | It's the same bar the headphones button opens, covered in an earlier lesson. |
| 0:22–0:30 | ومن القائمة أيضًا «تحميل التلاوات»: تحمّل قارئًا لسور تختارها، لتستمع دون إنترنت. | Also in the menu, “Download recitations”: download a reciter for surahs you choose, to listen offline. |
| 0:30–0:38 | انزل في القائمة إلى «فهرس الموضوعات القرآنية»: ابحث عن موضوع لتجد آياته. | Scroll down the menu to “Quran topic index”: search a topic to find its ayat. |
| 0:38–0:46 | وتحته «تشجير السور»: شجرة مقاطع السورة التي تقرؤها الآن. | Below it, “Surah trees”: a tree of the sections of the surah you're reading. |
| 0:46–0:55 | و«عن المصادر»: من أين جاءت نصوص التطبيق وبياناته وتراخيصها. | And “About the sources”: where the app's texts and data come from, and their licences. |
| 0:55–1:02 | بهذا يتم جزء المصحف. غدًا نبدأ جزءًا جديدًا: ابدأ ختمة في ثلاث لمسات. | That completes the Mushaf part. Tomorrow a new part: start a khatma in three taps. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | Mushaf menu | row «الاستماع للآية» (first row of «الخصائص») | click | text: الاستماع للآية | 2.0 s | Menu closes; listening bar shows under the page. |
| 4 | 0:11 | Mushaf (home), listening bar | listening bar | hover | fraction: [0.5, 0.94] | 4.0 s |  |
| 5 | 0:16 | Mushaf (home), listening bar | headphones button «الاستماع للآية» in the top bar | hover | name: الاستماع للآية (fallback [-368, 24] px from top-right) | 5.0 s |  |
| 6 | 0:22 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 7 | 0:24 | Mushaf menu | row «تحميل التلاوات» | click | text: تحميل التلاوات | 4.0 s | «تحميل التلاوات» screen opens (day 48 covers it). |
| 8 | 0:29 | Download recitations | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 9 | 0:30 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.0 s |  |
| 10 | 0:31 | Mushaf menu | menu list | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 1.5 s | Past the switches, paper colour and font size, until «فهرس الموضوعات القرآنية» shows. |
| 11 | 0:33 | Mushaf menu | row «فهرس الموضوعات القرآنية» | click | text: فهرس الموضوعات القرآنية | 4.0 s |  |
| 12 | 0:38 | Quran topic index | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 13 | 0:39 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.0 s |  |
| 14 | 0:40 | Mushaf menu | menu list | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 1.0 s |  |
| 15 | 0:42 | Mushaf menu | row «تشجير السور» | hover | text: تشجير السور | 5.0 s |  |
| 16 | 0:47 | Mushaf menu | row «عن المصادر» | hover | text: عن المصادر | 8.0 s |  |
| 17 | 0:56 | Mushaf menu | keyboard | key `Escape` |  | 6.0 s | Close the menu. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | التحميل والمعرفة من قائمة المصحف | Downloads and knowledge from the Mushaf menu | ማውረድና ዕውቀት ከሙስሐፍ ምናሌ |
| 0:06–0:14 | «الخصائص» ← «الاستماع للآية» | “Features” → “Listen to ayah” | «ባህሪያት» → «አያውን ማዳመጥ» |
| 0:14–0:22 | نفس شريط زر السماعة | Same bar as the headphones button | ከጆሮ ማዳመጫው ቁልፍ ጋር አንድ አሞሌ |
| 0:22–0:30 | «تحميل التلاوات»: استمع دون إنترنت | “Download recitations”: listen offline | «ቲላዋዎችን ማውረድ»፦ ያለ ኢንተርኔት ያዳምጡ |
| 0:30–0:38 | «فهرس الموضوعات القرآنية» | “Quran topic index” | «የቁርኣን ርዕሶች ማውጫ» |
| 0:38–0:46 | «تشجير السور»: مقاطع السورة | “Surah trees”: the surah's sections | «የሱራ ዛፎች»፦ የሱራው ክፍሎች |
| 0:46–0:55 | «عن المصادر»: النصوص وتراخيصها | “About the sources”: texts and licences | «ስለ ምንጮች»፦ ጽሑፎችና ፈቃዶቻቸው |
| 0:55–1:02 | غدًا: ابدأ ختمة في ثلاث لمسات | Tomorrow: start a khatma in three taps | ነገ፦ በሦስት ንክኪ ኸትማ ይጀምሩ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P26 (Improvement): no download-this-surah shortcut in the listening bar yet; downloads live in «تحميل التلاوات».
- RDR-P1 (High): the Warsh reciter pointed at a folder with no audio — fixed in draft PR #19.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- «تشجير السور» and «عن المصادر» are hovered, not opened, to fit the time; «تحميل التلاوات» and the topic index are opened briefly.
- The lower rows sit below the night-mode, keep-screen-on and tajweed switches and the paper colour and font controls, so the sheet must be scrolled.
- Last day of Part 2: the closing line introduces Part 3.

Code: lib/screens/mushaf_semantic_reader_screen.dart (features rows :1561-1572, topic index / surah tree / sources :1693-1714); lib/screens/quran_learning/topic_index_screen.dart (ql_topic_index_title); lib/screens/knowledge/surah_tree_screen.dart; lib/screens/quran_learning/sources_screen.dart.
