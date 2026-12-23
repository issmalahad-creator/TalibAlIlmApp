# Day 214 · KNW-26 · شجرة أصول التفسير / Principles of tafsir tree for an ayah

Amharic title: ለአንድ አንቀጽ የተፍሲር መሠረቶች ዛፍ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كيف تنطبق أصول التفسير على آية واحدة؟ شجرة لكل آية، بمصادرها.
- **English:** How do the principles of tafsir apply to one ayah? A tree for each ayah, with its sources.
- **Amharic (needs native check):** የተፍሲር መሠረቶች በአንድ አንቀጽ ላይ እንዴት ይተገበራሉ? ለእያንዳንዱ አንቀጽ ዛፍ፣ ከምንጮቹ ጋር።

Sources:
- Ayah named, not quoted: Al-Fatihah 1:6. Its usul example is shown on screen, not read: Ibn Taymiyya, «مقدمة في أصول التفسير», p. 14, under «اتحاد المسمى واختلاف العبارة» (assets/quran_learning/usul_tree.json, fact usul:tanawwu_ibara:001:006:000; the definition box is the same concept's definition from that book).

## Before recording

- App open on the Mushaf home, Arabic, toolbar showing.
- Dry run: note where the ayah-end medallion of Al-Fatihah 6 sits on page 1 in the 540×960 window, and put it in the medallion step. Also note where the node «اتحاد المسمى واختلاف العبارة» sits in the tree (zoom with the wheel if it is small).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | كيف تنطبق أصول التفسير على آية واحدة؟ شجرة لكل آية، بمصادرها. | How do the principles of tafsir apply to one ayah? A tree for each ayah, with its sources. |
| 0:07–0:14 | اضغط Ctrl وG، واكتب «الفاتحة ٦»، ثم اضغط رقم الآية في الصفحة. | Press Ctrl+G, type “Al-Fatihah 6”, then tap the ayah's number on the page. |
| 0:14–0:21 | في بطاقة الآية أيقونة شجرة ذهبية: «شجرة أصول التفسير». اضغطها. | In the ayah card is a gold tree icon, “Principles of tafsir tree”. Tap it. |
| 0:21–0:29 | تُفتح الشجرة، وتحت العنوان: الفاتحة، الآية ٦. يمرّ ضوء على الفروع؛ اضغط «تخطٍّ». | The tree opens, with “Al-Fatihah · 6” under the title. A light runs along the branches; tap “Skip”. |
| 0:29–0:36 | الفرع بحافة ذهبية فيه شيء موثّق لهذه الآية. اضغط «اتحاد المسمى واختلاف العبارة». | A gold-edged branch has something sourced for this ayah. Tap “Same thing, different wording”. |
| 0:36–0:45 | في البطاقة: اسم الفرع وسؤاله، ثم «التعريف» بكلام ابن تيمية مع الصفحة. | The card shows the branch and its question, then “Definition” in Ibn Taymiyya's words, with the page. |
| 0:45–0:53 | ثم «في هذه الآية»: شريحة «مثالٌ في كتب الأصول»، ونصّ المثال من الكتاب مع صفحته. | Then “In this verse”: the chip “An example in the usul books”, and the book's example with its page. |
| 0:53–0:59 | والحافة الحمراء تعني تفسيرًا خاطئًا ذُكر للتحذير منه. واضغط «توسّع في صفحة الآية» للمزيد. | A red edge means a mistaken tafsir, cited as a warning. Tap “Expand on the ayah page” for more. |
| 0:59–1:04 | غدًا: آيات الأمثلة، ومراجعة الشجرة. | Tomorrow: the example verses, and reviewing the tree. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:07 | Mushaf (home) | keyboard | key `Ctrl+G` |  | 1.0 s | Opens the «انتقل إلى» sheet. |
| 3 | 0:08.5 | Go to «انتقل إلى» | search box | type `الفاتحة ٦` | focused:  | 1.5 s | If the box is not focused, click it first. |
| 4 | 0:10.5 | Go to | result «الفاتحة – آية ٦» | click | text: آية | 1.5 s | The only result with the word «آية». Reader shows page 1. |
| 5 | 0:12.5 | Mushaf, page 1 | ayah-end medallion of ayah 6 | click | fraction: [0.5, 0.5] | 2.5 s | PLACEHOLDER position: take it from the dry-run screenshot. The ayah sheet rises. |
| 6 | 0:15.5 | Ayah sheet (الفاتحة 6) | gold tree icon «شجرة أصول التفسير» (beside «أضف إلى دفتري») | hover | name: شجرة أصول التفسير | 2.5 s |  |
| 7 | 0:18.5 | Ayah sheet | gold tree icon «شجرة أصول التفسير» | click | name: شجرة أصول التفسير | 3.0 s | The sheet closes and the usul tree opens for Al-Fatihah 6. |
| 8 | 0:22 | Usul tree «شجرة أصول التفسير» / «الفاتحة · 6» | subtitle «الفاتحة · 6» | hover | text: الفاتحة · 6 | 3.0 s |  |
| 9 | 0:25.5 | Usul tree | «تخطٍّ» in the dark pill at the bottom | click | text: تخطٍّ | 3.0 s |  |
| 10 | 0:30 | Usul tree | gold-edged node «اتحاد المسمى واختلاف العبارة» | hover | text: اتحاد المسمى واختلاف العبارة | 3.0 s |  |
| 11 | 0:33.5 | Usul tree | node «اتحاد المسمى واختلاف العبارة» | click | text: اتحاد المسمى واختلاف العبارة | 2.5 s | If the node is too small to hit, zoom with the wheel over that branch first (dry run). |
| 12 | 0:36.5 | Node sheet | title, question, and the «التعريف» quote box | hover | text: التعريف | 8.0 s |  |
| 13 | 0:45 | Node sheet | sheet | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.75] | 1.5 s |  |
| 14 | 0:47 | Node sheet | «في هذه الآية», chip «مثالٌ في كتب الأصول», box «مثالٌ لهذا الأصل» (ص 14) | hover | text: مثالٌ لهذا الأصل | 7.0 s |  |
| 15 | 0:55 | Node sheet | button «توسّع في صفحة الآية» | click | text: توسّع في صفحة الآية | 4.0 s | Ayah Study opens on «العلوم المرتبطة» for Al-Fatihah 6. |
| 16 | 0:59 | Ayah Study, «العلوم المرتبطة» | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | أصول التفسير على آية واحدة | Usul al-tafsir on one ayah | የተፍሲር መሠረቶች በአንድ አንቀጽ |
| 0:07–0:14 | Ctrl+G ← «الفاتحة ٦» ← رقم الآية | Ctrl+G → “Al-Fatihah 6” → ayah number | Ctrl+G → «አል-ፋቲሓ 6» → የአንቀጹ ቁጥር |
| 0:14–0:21 | أيقونة «شجرة أصول التفسير» | The “Principles of tafsir tree” icon | የ«ተፍሲር መሠረቶች ዛፍ» አዶ |
| 0:21–0:29 | «الفاتحة · 6» • «تخطٍّ» | “Al-Fatihah · 6” • “Skip” | «አል-ፋቲሓ · 6» • «ዝለል» |
| 0:29–0:36 | حافة ذهبية = موثّق لهذه الآية | Gold edge = sourced for this ayah | ወርቃማ ጠርዝ = ለዚህ አንቀጽ በምንጭ የተደገፈ |
| 0:36–0:45 | السؤال و«التعريف» مع الصفحة | The question and “Definition” with page | ጥያቄውና «ትርጉም» ከገጹ ጋር |
| 0:45–0:53 | «في هذه الآية» — «مثالٌ في كتب الأصول» | “In this verse” — “An example in the usul books” | «በዚህ አንቀጽ» — «በኡሱል መጻሕፍት ውስጥ ምሳሌ» |
| 0:53–0:59 | حافة حمراء = تفسير خاطئ للتحذير | Red edge = mistaken tafsir, a warning | ቀይ ጠርዝ = ለማስጠንቀቂያ የተሳሳተ ተፍሲር |
| 0:59–1:04 | غدًا: آيات الأمثلة | Tomorrow: the example verses | ነገ፦ የምሳሌ አንቀጾች |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both; on the phone tap the surah title to open «انتقل إلى» instead of Ctrl+G, and pinch to zoom the tree instead of the wheel.

## Changed from the syllabus after checking the code

- Reached with Ctrl+G «الفاتحة ٦» and the ayah-end medallion; the tree icon sits in the ayah sheet's bottom row, beside «أضف إلى دفتري».
- Filmed on Al-Fatihah 6: its only book example is under «اتحاد المسمى واختلاف العبارة» (ص 14). The red-edged warnings are named in the narration but not opened: every one in the data quotes a sectarian misreading.
- Status chip texts: «مذكور في المصدر», «مثالٌ في كتب الأصول», «قد ينطبق — للمراجعة», «غير محمَّل على جهازك», «لم نجد في مصادرنا».
- «توسّع في صفحة الآية» opens Ayah Study on the «العلوم المرتبطة» tab.

Code: lib/screens/usul/usul_tree_screen.dart (AppBar title usul_tree_title + «surah · ayah», _statusOf, _lookOf highlighted, _openNode sheet: question, _QuoteBox usul_definition_label, usul_for_this_ayah, _answerBody/_exampleBoxes usul_kind_*, ql_open_ayah_page → AyahStudyFamily.uloom); lib/screens/quran_learning/knowledge_surface.dart:1085 (tree IconButton); lib/screens/ayah_study_screen.dart (ql_related_sciences); lib/widgets/knowledge_tree_3d.dart (walk, usul_walk_skip); assets/quran_learning/usul_tree.json.
