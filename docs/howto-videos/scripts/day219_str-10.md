# Day 219 · STR-10 · التبويبات السفلية / Tabbed Home: bottom tabs and side tab

Amharic title: የትር መነሻ፦ የታችኞቹ ትሮችና የጎን ትር (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** في «الرئيسية» أربعة تبويبات في الأسفل، وطريقان إلى كل أقسام التطبيق.
- **English:** Home has four tabs at the bottom, and two ways to reach every section of the app.
- **Amharic (needs native check):** «መነሻ» ከታች አራት ትሮች አሉት፣ ወደ ሁሉም ክፍሎች ደግሞ ሁለት መንገዶች።

## Before recording

- Start screen set to «الرئيسية» (Profile → «شاشة البداية» → «الرئيسية», as in day 9). App open on the Home tab, Arabic.
- Close the side menu if it is open. Nothing to reset afterwards.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | في «الرئيسية» أربعة تبويبات في الأسفل، وطريقان إلى كل أقسام التطبيق. | Home has four tabs at the bottom, and two ways to reach every section of the app. |
| 0:07–0:14 | الشريط السفلي: «الرئيسية»، «الأنشطة»، «الأهداف»، «الكتاب»، ثم «المزيد». | The bottom bar: “Home”, “Activities”, “Goals”, “Library”, then “More”. |
| 0:14–0:22 | اضغط «الأنشطة»، ثم «الأهداف»: كل تبويب شاشة كاملة لشهرك الحالي. | Tap “Activities”, then “Goals”: each tab is a full screen for the current month. |
| 0:22–0:29 | ثم «الكتاب». وإذا رأيت نقطة على أيقونته، ففيه محتوى جديد لم تره بعد. | Then “Library”. A dot on its icon means there is new content you haven't seen. |
| 0:29–0:36 | ارجع إلى «الرئيسية». على الحافة اليمنى لسان أخضر صغير. | Go back to “Home”. On the right edge is a small green tab. |
| 0:36–0:43 | في أول ثلاث مرات يمتدّ أربع ثوانٍ ويكتب «كل الأقسام». اضغطه: تُفتح القائمة الجانبية. | The first three times it stretches for four seconds to show “All sections”. Tap it: the side menu opens. |
| 0:43–0:52 | أغلقها، ثم اضغط «المزيد» في الأسفل: تُفتح القائمة نفسها، وفيها كل أقسام التطبيق. | Close it, then tap “More” at the bottom: the same menu opens, with every section of the app. |
| 0:52–0:58 | غدًا: رأس الرئيسية وبطاقة القرآن. | Tomorrow: the Home header and the Quran card. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Home «الرئيسية» | (hold) | wait |  | 7.0 s |  |
| 2 | 0:07 | Home | bottom bar | hover | offset_from_bottom_center_px: [0, -28] | 6.5 s |  |
| 3 | 0:14 | Home | tab «الأنشطة» | click | text: الأنشطة | 3.5 s | Title «أنشطة» + month. |
| 4 | 0:18 | Activities | tab «الأهداف» | click | text: الأهداف | 3.5 s | Title «الأهداف» + month. |
| 5 | 0:22.5 | Goals | tab «الكتاب» | click | text: الكتاب | 3.0 s |  |
| 6 | 0:26 | Library «الكتاب» | tab icon «الكتاب» (dot when new content) | hover | text: الكتاب | 2.5 s |  |
| 7 | 0:29 | Library | tab «الرئيسية» | click | text: الرئيسية | 2.0 s |  |
| 8 | 0:31.5 | Home | green side tab (right edge, ~42% down) | hover | name: كل الأقسام (fallback [-16, 428] px from top-right) | 8.0 s |  |
| 9 | 0:40 | Home | green side tab | click | name: كل الأقسام (fallback [-16, 428] px from top-right) | 3.0 s | Side menu «كل الأقسام» slides in from the right. |
| 10 | 0:43.5 | Side menu | dimmed area left of the menu | click | fraction: [0.1, 0.5] | 1.5 s |  |
| 11 | 0:45.5 | Home | tab «المزيد» | click | text: المزيد | 5.0 s | The same side menu opens; it is not a tab. |
| 12 | 0:51 | Side menu | dimmed area left of the menu | click | fraction: [0.1, 0.5] | 1.0 s |  |
| 13 | 0:52.5 | Home | (hold) | wait |  | 5.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | ٤ تبويبات وطريقان لكل الأقسام | 4 tabs and 2 ways to every section | 4 ትሮችና ወደ ሁሉም ክፍሎች 2 መንገዶች |
| 0:07–0:14 | الشريط السفلي | The bottom bar | የታችኛው አሞሌ |
| 0:14–0:22 | «الأنشطة» • «الأهداف» | “Activities” • “Goals” | «እንቅስቃሴዎች» • «ግቦች» |
| 0:22–0:29 | «الكتاب»: النقطة = جديد | “Library”: dot = new | «ቤተ መጻሕፍት»፦ ነጥብ = አዲስ |
| 0:29–0:36 | اللسان الأخضر على الحافة | The green tab on the edge | በጠርዙ ያለው አረንጓዴ ትር |
| 0:36–0:43 | اللسان ← «كل الأقسام» | The tab → “All sections” | ትሩ → «ሁሉም ክፍሎች» |
| 0:43–0:52 | «المزيد» ← القائمة نفسها | “More” → the same menu | «ተጨማሪ» → ያው ምናሌ |
| 0:52–0:58 | غدًا: رأس الرئيسية وبطاقة القرآن | Tomorrow: Home header and Quran card | ነገ፦ የመነሻው ራስጌና የቁርኣን ካርድ |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P18 (Low): in the tabbed layout, opening «الأنشطة», «الأهداف» or «الكتاب» from the side menu stacks a second copy over the tabs.

## Windows vs Android

Same on both; on the phone the menu can also be swiped in from the right edge.

## Changed from the syllabus after checking the code

- The fourth tab is «الكتاب» in Arabic (“Library” in English).
- The side tab's stretch is only on the first 3 launches, 4 s each; the video narrates it over the folded tab instead of relaunching.
- The side tab sits on the right edge in Arabic (the drawer's own side), about 42% down the screen.

Code: lib/screens/main_shell.dart (_TabbedHome: _goToTab, «المزيد» opens the drawer, PositionedDirectional SideMenuTab at 0.42 height, nav_* labels, ContentBadgeService badge on nav_book); lib/widgets/side_menu_tab.dart (_hintTimes 3, 4 s fold, Semantics label drawer_title); lib/widgets/app_drawer.dart.
