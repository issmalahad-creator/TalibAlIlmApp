# Day 190 · KNW-2 · شجرة الحديث وأزرار المرور / The hadith tree and its walk controls

Amharic title: የሐዲሱ ዛፍና የጉዞ ቁልፎቹ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كل حديث له شجرة: كلام ابن رجب مرتّبًا فروعًا.
- **English:** Every hadith has a tree: Ibn Rajab's words laid out as branches.
- **Amharic (needs native check):** እያንዳንዱ ሐዲስ ዛፍ አለው፦ የኢብኑ ረጀብ ቃል በቅርንጫፎች።

## Before recording

- Windows, 540×960, mouse with a wheel. «الأربعين النووية» open with «الحديث 1» expanded (its buttons visible).
- The gold walk lasts about 7 s on this tree (18 nodes × 0.38 s), so the pause click must land on time.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كل حديث له شجرة: كلام ابن رجب مرتّبًا فروعًا. | Every hadith has a tree: Ibn Rajab's words laid out as branches. |
| 0:06–0:12 | اضغط «شجرة الحديث»، فتظهر خريطة كالورق، ونبض ذهبي يمرّ على فروعها. | Press Hadith tree: a paper-like map appears, and a gold pulse runs along its branches. |
| 0:12–0:19 | اضغط «إيقاف» في الشريط الداكن أسفلها ليقف النبض، و«متابعة» ليكمل. | Press Pause in the dark strip below to stop the pulse, and Resume to go on. |
| 0:19–0:26 | و«تخطٍّ» يضيء العقد كلها دفعة واحدة، ويصير الزر «أعد المرور». | Skip lights every node at once, and the button becomes Walk again. |
| 0:26–0:34 | الجذع على اليمين باسم الحديث، والفروع أعمدة إلى يساره. | The trunk on the right carries the hadith's name; the branches are columns to its left. |
| 0:34–0:43 | كبّر وصغّر بعجلة الفأرة، واسحب الخريطة لتتنقل فيها. وعلى الهاتف بإصبعين. | Zoom in and out with the mouse wheel, and drag the map to move around it. On the phone, with two fingers. |
| 0:43–0:52 | والعلامة ⊕ على عقدة تعني أن تحتها فروعًا أخرى. | The ⊕ mark on a node means there are more branches inside it. |
| 0:52–1:00 | غدًا: «داخل عقدة الشجرة». | Tomorrow: Inside a tree node. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | «الأربعين النووية», «الحديث 1» expanded | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | «الحديث 1» expanded | button «شجرة الحديث» | click | text: شجرة الحديث | 2.0 s | «جاري فتح المشجَّر…», then the tree «إنما الأعمال بالنيات»; the walk starts by itself. |
| 3 | 0:09 | Tree «إنما الأعمال بالنيات» | map (watch the pulse) | hover | fraction: [0.5, 0.45] | 3.0 s |  |
| 4 | 0:12 | Tree | «إيقاف» in the dark pill | click | text: إيقاف | 3.0 s | Must land before the walk ends (about 7 s after opening). |
| 5 | 0:15.5 | Tree | «متابعة» | click | text: متابعة | 2.0 s |  |
| 6 | 0:19 | Tree | «تخطٍّ» | click | text: تخطٍّ | 3.0 s | If the walk already ended, the pill shows «أعد المرور» only: skip this step. |
| 7 | 0:22.5 | Tree | «أعد المرور» | hover | text: أعد المرور | 3.0 s |  |
| 8 | 0:26 | Tree | trunk pillar (right edge) | hover | fraction: [0.92, 0.4] | 4.0 s |  |
| 9 | 0:30.5 | Tree | branch columns | hover | fraction: [0.45, 0.4] | 3.0 s |  |
| 10 | 0:34.5 | Tree | zoom in (wheel up) | scroll {'direction': 'up', 'clicks': 4} | fraction: [0.5, 0.45] | 2.5 s |  |
| 11 | 0:37.5 | Tree | pan the map | drag {'to_fraction': [0.75, 0.5]} | fraction: [0.5, 0.45] | 2.5 s |  |
| 12 | 0:40.5 | Tree | zoom out (wheel down) | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.45] | 2.5 s |  |
| 13 | 0:43.5 | Tree | node «النية في كلام العلماء» with the ⊕ mark | hover | text: النية في كلام العلماء | 8.0 s | Any node with the gold ⊕ will do. |
| 14 | 0:52 | Tree | (hold) | wait |  | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | شجرة لكل حديث | A tree for every hadith | ለእያንዳንዱ ሐዲስ ዛፍ |
| 0:06–0:12 | «شجرة الحديث» ← النبض الذهبي | Hadith tree → the gold pulse | «የሐዲሱ ዛፍ» → ወርቃማው ምት |
| 0:12–0:19 | «إيقاف» • «متابعة» | Pause • Resume | «አቁም» • «ቀጥል» |
| 0:19–0:26 | «تخطٍّ» ← «أعد المرور» | Skip → Walk again | «ዝለል» → «እንደገና ሂድ» |
| 0:26–0:34 | الجذع يمينًا • الفروع يسارًا | Trunk right • branches left | ግንዱ በቀኝ • ቅርንጫፎች በግራ |
| 0:34–0:43 | العجلة تكبير • السحب تنقّل | Wheel zooms • drag moves | መሽከርከሪያ ያጎላል • መጎተት ያንቀሳቅሳል |
| 0:43–0:52 | ⊕ = فروع أخرى بالداخل | ⊕ = more branches inside | ⊕ = ውስጥ ተጨማሪ ቅርንጫፎች |
| 0:52–1:00 | غدًا: داخل العقدة | Tomorrow: inside a node | ነገ፦ በመስቀለኛው ውስጥ |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P18 (Improvement): no zoom buttons or keys; zoom is wheel or pinch only.
- KNW-P19 (Improvement): no search inside a tree.

## Windows vs Android

Windows zooms with the mouse wheel and pans by dragging; the phone pinches and drags.

## Changed from the syllabus after checking the code

- The tree shows two levels below the trunk; deeper branches carry the ⊕ mark.

Code: lib/screens/knowledge/tashjeer_screen.dart:63-133 (app bar, KnowledgeTree3D, ⊕ look); lib/models/tashjeer.dart:171-183 (levelsFor = 2); lib/widgets/knowledge_tree_3d.dart:57 (walkStep 380 ms), :185-243 (InteractiveViewer), :252-300 (_WalkControls «إيقاف/متابعة/تخطٍّ/أعد المرور»); assets/knowledge_trees/tashjeer_hadith_niyyat.json.
