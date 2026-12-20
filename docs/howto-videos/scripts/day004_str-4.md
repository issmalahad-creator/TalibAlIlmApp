# Day 4 · STR-4 · فتح القائمة الجانبية / Open the side menu from the Mushaf

Amharic title: የጎን ምናሌውን ከሙስሐፉ መክፈት (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master ec84118. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كل أقسام التطبيق في مكان واحد، وهذا هو الباب إليها.
- **English:** Every part of the app is in one place, and this is the door to it.
- **Amharic (needs native check):** የመተግበሪያው ክፍሎች በሙሉ በአንድ ቦታ ናቸው፤ ይህ ደግሞ ወደዚያ የሚያስገባው በር ነው።

## Before recording

- App open on the Mushaf home (default start screen), Arabic, after onboarding. The listening bar and tajweed mode closed.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كل أقسام التطبيق في مكان واحد، وهذا هو الباب إليها. | Every part of the app is in one place, and this is the door to it. |
| 0:06–0:13 | يفتح التطبيق على المصحف، وفي الأعلى شريط الأدوات ظاهر من البداية. | The app opens on the Mushaf, with the toolbar showing at the top. |
| 0:13–0:24 | اضغط على مكان فارغ من الصفحة فيختفي الشريط لتقرأ بملء الشاشة، واضغط مرة أخرى فيعود. وهذا الزر الدائري في الزاوية يفعل الشيء نفسه. | Tap an empty part of the page and the toolbar hides for full-screen reading; tap again and it returns. This round button in the corner does the same. |
| 0:24–0:32 | في طرف الشريط زر المربعات الصغيرة: «كل الأقسام». اضغطه فتنزلق القائمة الجانبية. | At the end of the toolbar is the small-squares button, “All sections”. Press it and the side menu slides in. |
| 0:32–0:40 | في رأس القائمة أيقونة الكتاب، والعنوان «كل الأقسام»، وزر الإغلاق. | At the top of the menu: a book icon, the title “All sections”, and the close button. |
| 0:40–0:48 | أغلقها بزر الإغلاق، أو بالضغط في أي مكان خارجها. | Close it with the close button, or by tapping anywhere outside it. |
| 0:48–0:56 | وعلى الهاتف تستطيع فتحها بالسحب من حافة الشاشة إلى الداخل: من اليمين في العربية. | On the phone you can also open it by swiping in from the edge of the screen: from the right in Arabic. |
| 0:56–1:00 | غدًا: بطاقة «اليوم» في أعلى القائمة. | Tomorrow: the “Today” card at the top of the menu. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | page | wait |  | 6.0 s | Top bar is already visible when the screen opens. |
| 2 | 0:06 | Mushaf (home) | top bar | hover | offset_from_top_center_px: [0, 24] | 6.0 s |  |
| 3 | 0:13 | Mushaf (home) | empty page margin (not a word) | click | fraction: [0.5, 0.985] | 2.0 s | A click on a word opens its caption instead. If that happens, use the corner button. Bar hides. |
| 4 | 0:16 | Mushaf (home), bar hidden | empty page margin | click | fraction: [0.5, 0.985] | 2.0 s | Bar shows again. |
| 5 | 0:19 | Mushaf (home) | round show/hide button, bottom-left corner | click | offset_from_bottom_left_px: [36, -36] | 1.5 s | Bar hides. |
| 6 | 0:21 | Mushaf (home), bar hidden | round show/hide button | click | offset_from_bottom_left_px: [36, -36] | 2.0 s | Bar shows. |
| 7 | 0:24 | Mushaf (home) | grid button «كل الأقسام» (top-right end of the bar) | hover | name: كل الأقسام (fallback [-28, 24] px from top-right) | 2.5 s | Tooltip «كل الأقسام» appears on hover. |
| 8 | 0:28 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s | Menu slides in from the right. |
| 9 | 0:32 | Side menu | header: book icon and «كل الأقسام» | hover | offset_from_top_right_px: [-80, 38] | 4.0 s |  |
| 10 | 0:37 | Side menu | close button ✕ (left end of the menu header) | hover | name: إغلاق (fallback [-264, 38] px from top-right) | 3.0 s | Accessible name comes from Flutter's Arabic Material strings; check it in the dry run. |
| 11 | 0:41 | Side menu | close button ✕ | click | name: إغلاق (fallback [-264, 38] px from top-right) | 1.5 s |  |
| 12 | 0:43 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.5 s |  |
| 13 | 0:45 | Side menu | dimmed area outside the menu (left side) | click | fraction: [0.12, 0.5] | 2.0 s | Menu closes. |
| 14 | 0:48 | Mushaf (home) | right edge of the window | hover | fraction: [0.985, 0.5] | 8.0 s | Only point at the edge while narration explains the phone swipe. Edge swipe was not checked with a mouse; record it on the phone if wanted. |
| 15 | 0:56 | Mushaf (home) | (hold) | wait |  | 4.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل الأقسام في مكان واحد | Every section in one place | ሁሉም ክፍሎች በአንድ ቦታ |
| 0:06–0:13 | المصحف هو شاشة البداية | The Mushaf is the start screen | ሙስሐፉ የመነሻ ገጽ ነው |
| 0:13–0:24 | اضغط مكانًا فارغًا لإخفاء الشريط وإظهاره | Tap an empty spot to hide or show the toolbar | የመሣሪያ አሞሌውን ለመደበቅ ወይም ለማሳየት ባዶ ቦታ ይንኩ |
| 0:24–0:32 | زر «كل الأقسام» يفتح القائمة | The “All sections” button opens the menu | «ሁሉም ክፍሎች» ቁልፍ ምናሌውን ይከፍታል |
| 0:32–0:40 | الكتاب • «كل الأقسام» • ✕ | Book • “All sections” • ✕ | መጽሐፍ • «ሁሉም ክፍሎች» • ✕ |
| 0:40–0:48 | أغلق بـ ✕ أو بالضغط خارجها | Close with ✕ or tap outside | በ ✕ ይዝጉ ወይም ከውጭ ይንኩ |
| 0:48–0:56 | الهاتف: اسحب من الحافة اليمنى | Phone: swipe in from the right edge | ስልክ፦ ከቀኝ ጠርዝ ወደ ውስጥ ያንሸራትቱ |
| 0:56–1:00 | غدًا: بطاقة «اليوم» | Tomorrow: the “Today” card | ነገ፦ የ«ዛሬ» ካርድ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P19 (Low): code comments still mention a side tab on the Mushaf home. It was removed; this script uses only the real button.
- STR-P24 (Improvement): no keyboard shortcut opens the menu on Windows yet.

## Windows vs Android

Edge swipe is for touch screens; with a mouse use the «كل الأقسام» button.

## Changed from the syllabus after checking the code

- The top bar is already showing when the Mushaf opens (_chromeVisible starts true); tapping the page hides it, not shows it.
- The button's icon is a 3×3 grid of small squares (Icons.apps_rounded), at the start end of the bar (top-right in Arabic).
- Added the round show/hide button in the bottom-left corner, which also toggles the bar.

Code: lib/screens/mushaf_semantic_reader_screen.dart (_chromeVisible = true; asHome button tooltip drawer_title; corner toggle at left:16 bottom:16); lib/screens/main_shell.dart (drawerEdgeDragWidth 28); lib/widgets/app_drawer.dart header.
