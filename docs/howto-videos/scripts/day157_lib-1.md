# Day 157 · LIB-1 · افتح المكتبة التراثية / Open the Heritage Library

Amharic title: የቅርስ ቤተ መጻሕፍትን ይክፈቱ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** آلاف الكتب من التراث في قسم واحد. هذه جولتك الأولى.
- **English:** Thousands of heritage books in one section. Here's your first tour.
- **Amharic (needs native check):** በሺዎች የሚቆጠሩ የቅርስ መጻሕፍት በአንድ ክፍል። የመጀመሪያ ጉብኝትዎ እነሆ።

## Before recording

- Mushaf home in Arabic. Internet on: the library catalogue, book pages and online search come from turath.io.
- On Windows the library opens inside the desktop shell (dark green tab strip on top); covered in LIB-25..27.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | آلاف الكتب من التراث في قسم واحد. هذه جولتك الأولى. | Thousands of heritage books in one section. Here's your first tour. |
| 0:06–0:14 | مكتبة التراث في مجموعة «العلم والمكتبة». أو افتح القائمة واكتب «التراث»، واضغط «مكتبة التراث». | The Turath library is in the Knowledge and library group. Or open the menu, type “turath” and press “Turath library”. |
| 0:14–0:21 | تفتح «المكتبة التراثية»، وفي أعلاها مربع «ابحث في آلاف الكتب...». | The Heritage Library opens, with the “Search thousands of books” box at the top. |
| 0:21–0:29 | تحته ثلاث بطاقات: «الكتب الكاملة بلا إنترنت»، و«الأقسام» الأربعون، و«دفتر الفوائد» لكل ما ظلّلته ودوّنته. | Below it, three cards: Full books offline, the forty Categories, and the Study notebook for all you highlighted and noted. |
| 0:29–0:36 | ثم زرّان: «اقتباساتي» و«فوائدي». | Then two buttons: “My quotes” and “My benefits”. |
| 0:36–0:44 | وفي أعلى اليسار أيقونة «المفضلة»: كتبك وصفحاتك المحفوظة وما قرأته مؤخرًا. | At the top left, the Favorites icon: your saved books and pages, and what you read recently. |
| 0:44–0:54 | على ويندوز تفتح المكتبة داخل شريط تبويبات أخضر، كالمتصفّح، وسهمه يخرجك منها. وعلى الهاتف تفتح بملء الشاشة. | On Windows the library opens inside a green tab strip, like a browser, and its arrow takes you out. On the phone it opens full screen. |
| 0:54–1:02 | غدًا: البحث في المكتبة كلها. | Tomorrow: searching the whole library. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:08 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:09 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:10 | Side menu › search | search box | type `التراث` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 5 | 0:11 | Side menu › search | result «مكتبة التراث» | click | text: مكتبة التراث | 1.5 s | Menu closes; the library shell with «المكتبة التراثية» opens. |
| 6 | 0:13 | Heritage Library «المكتبة التراثية» | app bar title | wait_for | text: المكتبة التراثية | 1.5 s |  |
| 7 | 0:15 | Heritage Library | search box «ابحث في آلاف الكتب...» | hover | text: ابحث في آلاف الكتب | 5.0 s | Hover only (search is tomorrow). |
| 8 | 0:21 | Heritage Library | tile «الكتب الكاملة بلا إنترنت» | hover | text: الكتب الكاملة بلا إنترنت | 2.5 s |  |
| 9 | 0:24 | Heritage Library | tile «الأقسام» | hover | text: تصفح المكتبة عبر أقسامها الأربعين كاملة | 2.5 s |  |
| 10 | 0:26.5 | Heritage Library | tile «دفتر الفوائد» | hover | text: كل ما ظللته ودوّنته | 2.5 s |  |
| 11 | 0:29 | Heritage Library | button «اقتباساتي» | hover | text: اقتباساتي | 3.0 s |  |
| 12 | 0:32.5 | Heritage Library | button «فوائدي» | hover | text: فوائدي | 3.0 s |  |
| 13 | 0:37 | Heritage Library | bookmarks icon «المفضلة» (top-left of the library app bar) | hover | name: المفضلة | 6.0 s | Tooltip «المفضلة» shows. |
| 14 | 0:45 | Library shell | tab strip: tab «المكتبة» and the + / split / notebook / keyboard icons | hover | offset_from_top_center_px: [0, 23] | 4.0 s |  |
| 15 | 0:50 | Library shell | exit arrow «الخروج من المكتبة» (right end of the strip) | hover | name: الخروج من المكتبة (fallback [-24, 23] px from top-right) | 12.0 s | Hover only; stay in the library for day 158. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | آلاف الكتب في قسم واحد | Thousands of books in one section | በሺዎች የሚቆጠሩ መጻሕፍት በአንድ ክፍል |
| 0:06–0:14 | «العلم والمكتبة» ← «مكتبة التراث» | “Knowledge & library” → “Turath library” | «እውቀትና ቤተ መጻሕፍት» → «የቱራስ ቤተ መጻሕፍት» |
| 0:14–0:21 | «ابحث في آلاف الكتب...» | “Search thousands of books...” | «በሺዎች የሚቆጠሩ መጻሕፍትን ፈልግ...» |
| 0:21–0:29 | الكتب الكاملة • الأقسام • دفتر الفوائد | Full books • Categories • Study notebook | ሙሉ መጻሕፍት • ምድቦች • የጥናት ማስታወሻ |
| 0:29–0:36 | «اقتباساتي» و«فوائدي» | “My quotes” and “My benefits” | «ጥቅሶቼ» እና «ጥቅሞቼ» |
| 0:36–0:44 | أيقونة «المفضلة» أعلى اليسار | “Favorites” icon, top left | የ«ተወዳጆች» አዶ፣ ከላይ በግራ |
| 0:44–0:54 | ويندوز: شريط تبويبات • الهاتف: ملء الشاشة | Windows: tab strip • Phone: full screen | ዊንዶውስ፦ የትር አሞሌ • ስልክ፦ ሙሉ ገጽ |
| 0:54–1:02 | غدًا: البحث في المكتبة | Tomorrow: searching the library | ነገ፦ በቤተ መጻሕፍቱ መፈለግ |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P10 (Low): the «المفضلة» icon opens a three-tab screen titled «المكتبة التراثية», the same title as this screen.
- LIB-P1 (Medium): «اقتباساتي» shows only quotes saved before the move to study marks; new highlights go to «دفتر الفوائد».
- LIB-P18 (Low): on Windows «الكتب الكاملة بلا إنترنت» from the side menu opens outside the tab shell; from this tile it stays inside.

## Windows vs Android

Windows: the library opens in the desktop shell (tab strip with «الخروج من المكتبة», tab «المكتبة», + / split / notebook / keyboard icons). Android: full screen.

## Changed from the syllabus after checking the code

- Opened with the menu search «التراث» (the standard way); the narration also names the group «العلم والمكتبة».
- In RTL the «المفضلة» icon is at the top LEFT of the library's app bar, 46 px below the window top on Windows (tab strip).

Code: lib/screens/desktop/desktop_library_screen.dart (turathLibraryEntry, _tabStrip dl_exit, dl_library_tab); lib/screens/turath_library_screen.dart (app bar turath_favorites_title, tiles bk_offline_title / turath_categories_title / turath_notebook_title, buttons turath_quotes_title / turath_benefits_title); app_feature_registry.dart turath_library.
