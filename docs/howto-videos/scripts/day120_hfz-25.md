# Day 120 · HFZ-25 · التنقل في شجرة المعرفة / Using a 3D knowledge tree

Amharic title: በዕውቀት ዛፍ ውስጥ መንቀሳቀስ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** متن كامل في شجرة واحدة، تمشي فيها نبضة ذهبية فرعًا فرعًا.
- **English:** A whole text in one tree, with a gold pulse walking it branch by branch.
- **Amharic (needs native check):** ሙሉ ጽሑፍ በአንድ ዛፍ፣ ወርቃማ ምት ቅርንጫፍ በቅርንጫፍ ይሄድበታል።

## Before recording

- Start on the Mushaf home. The example tree is «الآجرومية» in «المشجَّرات» (62 nodes).
- Windows: a mouse with a wheel for zoom. The node to click: any hexagon with branches; pick one in the dry run and set its fraction.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | متن كامل في شجرة واحدة، تمشي فيها نبضة ذهبية فرعًا فرعًا. | A whole text in one tree, with a gold pulse walking it branch by branch. |
| 0:06–0:14 | افتح «المشجَّرات» من القائمة واختر «الآجرومية». الجذع عمود طويل على اليمين، والفروع إلى يساره. | Open Knowledge trees from the menu and choose al-Ajurrumiyya. The trunk is a tall pillar on the right, the branches to its left. |
| 0:14–0:21 | النبضة الذهبية تضيء العقد بترتيب القراءة. في الأسفل: «إيقاف» و«تخطٍّ». | The gold pulse lights the nodes in reading order. At the bottom: “Pause” and “Skip”. |
| 0:21–0:28 | اضغط «إيقاف» فيتوقف المرور ويصير الزر «متابعة». اضغط «تخطٍّ» فتضيء العقد كلها. | Click “Pause” and the walk stops; the button becomes “Resume”. Click “Skip” and every node lights up. |
| 0:28–0:37 | على ويندوز كبّر وصغّر بعجلة الفأرة، واسحب لتتحرك. وعلى الهاتف استعمل إصبعين. | On Windows zoom with the mouse wheel and drag to move around. On the phone, use two fingers. |
| 0:37–0:46 | اضغط عقدة: تظهر بطاقتها، ومنها «افتح هذا الفرع» لترى فرعها وحده. | Click a node: its card appears, and from it “Open this branch” shows that branch on its own. |
| 0:46–0:54 | و«أعد المرور» يعيد النبضة من البداية. ونفس الشجرة في تشجير السور وشجرة الفقه. | “Walk again” restarts the pulse. The same tree works in the surah trees and the fiqh tree. |
| 0:54–1:00 | غدًا: مواقيت الصلاة في لمحة. | Tomorrow: prayer times at a glance. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `المشجرات` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10 | Side menu › search | result «المشجَّرات» | click | text: المشجَّرات | 1.5 s | Menu closes and the section opens. |
| 6 | 0:10.5 | Knowledge trees «المشجَّرات» | card «الآجرومية» | click | text: الآجرومية | 3.5 s | Scroll the library if the card is below the fold. |
| 7 | 0:14.5 | Tree «الآجرومية» | (the walk runs; the pill «إيقاف» / «تخطٍّ» at the bottom) | wait |  | 7.0 s |  |
| 8 | 0:21.5 | Tree | button «إيقاف» | click | text: إيقاف | 2.5 s | Label turns «متابعة». |
| 9 | 0:24.5 | Tree | button «تخطٍّ» | click | text: تخطٍّ | 3.5 s | All nodes lit; the pill shows «أعد المرور». |
| 10 | 0:29 | Tree | canvas: mouse wheel up (zoom in) | scroll {'direction': 'up', 'clicks': 3} | fraction: [0.5, 0.45] | 2.5 s |  |
| 11 | 0:32 | Tree | canvas: click-and-drag to pan | drag {'to_fraction': [0.7, 0.5], 'seconds': 1.0} | fraction: [0.4, 0.5] | 2.0 s |  |
| 12 | 0:35 | Tree | canvas: mouse wheel down (zoom out) | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.45] | 2.0 s |  |
| 13 | 0:38 | Tree | a hexagon node with branches | click | fraction: [0.55, 0.35] | 3.0 s | Bottom sheet with the node's title. Pick the node in the dry run. |
| 14 | 0:41.5 | Node sheet | button «افتح هذا الفرع» | click | text: افتح هذا الفرع | 4.0 s | The tree reloads on that branch; the app bar shows the path. |
| 15 | 0:46 | Branch tree | button «تخطٍّ» | click | text: تخطٍّ | 2.0 s |  |
| 16 | 0:48.5 | Branch tree | button «أعد المرور» | click | text: أعد المرور | 11.5 s | The pulse walks again. Hold to the end. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | متن كامل في شجرة | A whole text in one tree | ሙሉ ጽሑፍ በአንድ ዛፍ |
| 0:06–0:14 | «المشجَّرات» ← «الآجرومية» | Knowledge trees → al-Ajurrumiyya | የዕውቀት ዛፎች → አል-አጁሩሚያ |
| 0:14–0:21 | نبضة ذهبية • «إيقاف» • «تخطٍّ» | Gold pulse • Pause • Skip | ወርቃማ ምት • አቁም • ዝለል |
| 0:21–0:28 | «متابعة» • كل العقد تضيء | Resume • all nodes light | ቀጥል • ሁሉም ነጥቦች ይበራሉ |
| 0:28–0:37 | عجلة الفأرة للتكبير • اسحب | Mouse wheel to zoom • drag | ለማጉላት የመዳፊት ጎማ • ይጎትቱ |
| 0:37–0:46 | عقدة ← «افتح هذا الفرع» | Node → Open this branch | ነጥብ → ይህን ቅርንጫፍ ክፈት |
| 0:46–0:54 | «أعد المرور» • نفس الأدوات | Walk again • same controls | እንደገና ሂድ • ያው መቆጣጠሪያዎች |
| 0:54–1:00 | غدًا: مواقيت الصلاة | Tomorrow: prayer times | ነገ፦ የሶላት ሰዓቶች |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P18 (Improvement): no zoom buttons or keyboard keys; zoom is pinch or mouse wheel only.
- KNW-P9 (Low): if the tree list fails to load, the library looks empty with no message.

## Windows vs Android

Pinch to zoom on Android; mouse wheel to zoom and click-drag to pan on Windows.

## Changed from the syllabus after checking the code

- The node tap opens a bottom sheet; «افتح هذا الفرع» opens the sub-tree (used here as the node's detail).
- Typed «المشجرات» (no shadda) in the menu search; the result reads «المشجَّرات».
- Friday check: draft PRs #14 and #25 don't touch the tree canvas; re-check the walk pill if KNW-P18 (zoom buttons, keyboard keys) lands.

Code: lib/widgets/knowledge_tree_3d.dart (fit to width, InteractiveViewer minScale fit×0.8 / maxScale 2.5, _WalkControls usul_walk_pause / usul_walk_resume / usul_walk_skip / usul_walk_replay); lib/screens/knowledge/tashjeer_library_screen.dart (tsj_library_title, tree cards); lib/screens/knowledge/tashjeer_screen.dart (_tap → _open sheet, tsj_open_branch, tsj_read_in_book); assets/knowledge_trees/tashjeer_index.json (ajurrumiyya, 62 nodes).
