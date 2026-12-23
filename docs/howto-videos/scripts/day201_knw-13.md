# Day 201 · KNW-13 · مكتبة المشجَّرات / Knowledge trees library

Amharic title: የዕውቀት ዛፎች ቤተ መጻሕፍት (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كل متن من متون العلم شجرةٌ تراها بعينك، وهذه مكتبتها.
- **English:** Each classical text becomes a tree you can see. This is its library.
- **Amharic (needs native check):** እያንዳንዱ የዕውቀት ጽሑፍ በዓይንዎ የሚያዩት ዛፍ ይሆናል፤ ይህ ቤተ መጻሕፍቱ ነው።

## Before recording

- App open on the Mushaf home, Arabic.
- The hadith tree cards have hadith wording as titles; the video scrolls past them without reading them.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كل متن من متون العلم شجرةٌ تراها بعينك، وهذه مكتبتها. | Each classical text becomes a tree you can see. This is its library. |
| 0:06–0:13 | افتح «كل الأقسام»، واكتب «المشجرات»، ثم افتح «المشجَّرات». | Open “All sections”, type “knowledge trees”, then open “Knowledge trees”. |
| 0:13–0:21 | في الأعلى سطر يشرح الفكرة: كل عقدة كلام المؤلف بحروفه مع رقم الصفحة، لا تلخيص. | At the top, a line explains the idea: every node is the author's own words with the page number, not a summary. |
| 0:21–0:28 | أول بطاقة «ميزان الكلام» بأيقونة الميزان، وقد شرحناها في درس سابق. | The first card is “Balance of speech”, with a scales icon; we covered it in an earlier lesson. |
| 0:28–0:38 | ثم بطاقات المتون: العنوان، ثم العلم والمؤلف، ثم عدد العُقَد. «نخبة الفكر» في مصطلح الحديث: إحدى وسبعون عقدة. | Then the text cards: the title, then the science and the author, then the node count. Nukhbat al-Fikr, hadith terminology: 71 nodes. |
| 0:38–0:45 | وبعدها «العقيدة الواسطية»، و«الورقات» في أصول الفقه، و«الآجرومية» في النحو. | Next come al-Aqidah al-Wasitiyyah, al-Waraqat in usul al-fiqh, and al-Ajurrumiyya in grammar. |
| 0:45–0:53 | ثم «ما يدور عليه الدين»، وخمسون شجرة لأحاديث جوامع الكلم، وفي الآخر «شجرة الفقه». | Then “What the religion turns on”, fifty trees for the Jawami' al-Kalim hadith, and at the very end the fiqh tree. |
| 0:53–1:00 | اضغط «نخبة الفكر»: تُفتح الشجرة، واسم المؤلف تحت العنوان. غدًا: دراسة شجرة متن. | Tap Nukhbat al-Fikr: the tree opens with the author under the title. Tomorrow: studying a text's tree. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `المشجرات` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10.5 | Side menu › search | result «المشجَّرات» | click | text: المشجَّرات | 1.5 s | Menu closes and the section opens. |
| 6 | 0:12 | Knowledge trees «المشجَّرات» | app bar title | wait_for | text: المشجَّرات | 1.0 s |  |
| 7 | 0:13 | Knowledge trees | intro line «كل مشجَّر هنا هو تقسيم المتن نفسه…» | hover | text: كل مشجَّر هنا | 8.0 s |  |
| 8 | 0:21 | Knowledge trees | card «ميزان الكلام» (scales icon) | hover | text: ميزان الكلام | 7.0 s |  |
| 9 | 0:28 | Knowledge trees | card «نخبة الفكر» (subtitle «مصطلح الحديث · …» and «71 عقدة») | hover | text: نخبة الفكر | 10.0 s |  |
| 10 | 0:38 | Knowledge trees | cards «العقيدة الواسطية», «الورقات», «الآجرومية» | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 2.0 s |  |
| 11 | 0:41 | Knowledge trees | card «الآجرومية» | hover | text: الآجرومية | 4.0 s |  |
| 12 | 0:45 | Knowledge trees | card «ما يدور عليه الدين» | hover | text: ما يدور عليه الدين | 2.0 s |  |
| 13 | 0:47 | Knowledge trees | hadith tree cards (scroll fast to the end) | scroll {'direction': 'down', 'clicks': 45} | fraction: [0.5, 0.6] | 3.0 s | Do not pause on the hadith titles. Adjust clicks in the dry run so the list ends on the last card. |
| 14 | 0:50 | Knowledge trees | last card «شجرة الفقه: زاد المستقنع» | hover | text: شجرة الفقه: زاد المستقنع | 3.0 s |  |
| 15 | 0:53 | Knowledge trees | list (back to the top) | scroll {'direction': 'up', 'clicks': 60} | fraction: [0.5, 0.5] | 1.5 s |  |
| 16 | 0:55 | Knowledge trees | card «نخبة الفكر» | click | text: نخبة الفكر | 2.0 s |  |
| 17 | 0:57 | Tree «نخبة الفكر» | title and author line under it | hover | offset_from_top_center_px: [0, 36] | 3.0 s | The walk animation starts by itself; let it run. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | المتون أشجارًا تراها | Classical texts as trees you can see | ጽሑፎች እንደሚታዩ ዛፎች |
| 0:06–0:13 | «كل الأقسام» ← «المشجَّرات» | “All sections” → “Knowledge trees” | «ሁሉም ክፍሎች» → «የዕውቀት ዛፎች» |
| 0:13–0:21 | كلام المؤلف بحروفه ورقم الصفحة | The author's own words, with the page | የደራሲው ቃል በቃል ከገጹ ጋር |
| 0:21–0:28 | «ميزان الكلام» أولًا | “Balance of speech” first | መጀመሪያ «የንግግር ሚዛን» |
| 0:28–0:38 | العنوان • العلم • المؤلف • العُقَد | Title • science • author • nodes | ርዕስ • ዕውቀት • ደራሲ • ኖዶች |
| 0:38–0:45 | الواسطية • الورقات • الآجرومية | Wasitiyyah • Waraqat • Ajurrumiyya | ዋሲጢያ • ወረቃት • አጁሩሚያ |
| 0:45–0:53 | ٥٠ شجرة حديث • «شجرة الفقه» آخرًا | 50 hadith trees • fiqh tree last | 50 የሐዲስ ዛፎች • የፊቅህ ዛፍ በመጨረሻ |
| 0:53–1:00 | افتح «نخبة الفكر» • غدًا: دراسة شجرة | Open Nukhba • Tomorrow: study a tree | ኑኽባን ይክፈቱ • ነገ፦ ዛፍ ማጥናት |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P9 (Low): if the tree index fails to load, the library shows only the Mizan and fiqh cards with no error message.
- KNW-P20 (Improvement): the 50 hadith trees are plain cards with no memorized or due marks.

## Windows vs Android

Same on both; on Windows scroll with the mouse wheel.

## Changed from the syllabus after checking the code

- Each card's subtitle reads «العلم · المؤلف» with «n عقدة» on the next line (science first, then author).
- The library holds 55 trees: Nukhba (71 nodes), Wasitiyya (41), Waraqat (70), Ajurrumiyya (62), «ما يدور عليه الدين» (6) and 50 hadith trees, then the fiqh card.

Code: lib/screens/knowledge/tashjeer_library_screen.dart (index load with onError, Mizan card, tree cards, fiqh card); lib/screens/knowledge/tashjeer_screen.dart (title + author line); assets/knowledge_trees/tashjeer_index.json; basic_translations tsj_library_title, tsj_intro, tsj_nodes, tsj_science_*, mzn_title, tsj_fiqh_subtitle.
