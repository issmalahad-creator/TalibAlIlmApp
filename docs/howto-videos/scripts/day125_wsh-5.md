# Day 125 · WSH-5 · القبلة على الخريطة / Qibla on the map

Amharic title: ቂብላ በካርታ ላይ (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** بلا بوصلة ولا حساسات: خط على الخريطة من مكانك إلى الكعبة.
- **English:** No compass, no sensors: a line on the map from where you are to the Kaaba.
- **Amharic (needs native check):** ያለ ኮምፓስ፣ ያለ ሴንሰር፦ ከቦታዎ እስከ ካዕባ በካርታ ላይ መስመር።

## Before recording

- Online: the map tiles come from OpenStreetMap over the internet.
- A location already set (Windows Location on, or a city chosen in day 124). Start on the Mushaf home.
- On Windows «القبلة» opens on «المرئية» (no compass), with only «المرئية» and «الشمس» in the tab bar.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | بلا بوصلة ولا حساسات: خط على الخريطة من مكانك إلى الكعبة. | No compass, no sensors: a line on the map from where you are to the Kaaba. |
| 0:06–0:14 | افتح «القبلة» من القائمة. لحظة: «جاري تحديد موقعك لحساب اتجاه القبلة بدقة...». | Open Qibla from the menu. A moment: “Finding your location to compute the Qibla precisely...”. |
| 0:14–0:21 | على ويندوز تُفتح على تبويب «المرئية» مباشرة، وعلى الهاتف اضغطه في الشريط الداكن. | On Windows it opens straight on the Map tab; on the phone, click it in the dark tab bar. |
| 0:21–0:29 | النقطة الخضراء مكانك، والمربع الأسود بالشريط الذهبي هو الكعبة، والخط بينهما. | The green dot is you, the black square with the gold band is the Kaaba, and the line joins them. |
| 0:29–0:36 | وفي البطاقة العلوية: «المسافة إلى الكعبة» بالكيلومتر. | The card at the top shows the distance to the Kaaba in kilometres. |
| 0:36–0:45 | كبّر بعجلة الفأرة لترى الخط يخرج من حيّك، واسحب الخريطة لتتبّعه. وعلى الهاتف بإصبعين. | Zoom with the mouse wheel to see the line leave your area, and drag the map to follow it. On the phone, use two fingers. |
| 0:45–0:52 | والخريطة تحتاج الإنترنت لتحميل صورها. | The map needs the internet to load its tiles. |
| 0:52–0:58 | غدًا: القبلة بالشمس. | Tomorrow: the Qibla by the sun. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `القبلة` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10 | Side menu › search | result «القبلة» | click | text: القبلة | 1.5 s | Menu closes and the section opens. |
| 6 | 0:10.5 | Qibla «القبلة» | tab bar «المرئية» / «الشمس» | wait_for | text: المرئية | 3.0 s |  |
| 7 | 0:14.5 | Qibla › Map | tab «المرئية» (selected) | hover | text: المرئية | 6.0 s |  |
| 8 | 0:21.5 | Qibla › Map | your green dot | hover | fraction: [0.3, 0.75] | 3.0 s | Positions depend on your location; set them in the dry run. |
| 9 | 0:25 | Qibla › Map | Kaaba glyph (black square, gold band) | hover | fraction: [0.7, 0.3] | 3.5 s |  |
| 10 | 0:29.5 | Qibla › Map | card «المسافة إلى الكعبة: … كم» | hover | text: المسافة إلى الكعبة | 6.0 s |  |
| 11 | 0:36.5 | Qibla › Map | map: mouse wheel up over your dot (zoom in) | scroll {'direction': 'up', 'clicks': 4} | fraction: [0.3, 0.75] | 3.0 s |  |
| 12 | 0:40 | Qibla › Map | map: click-and-drag along the line | drag {'to_fraction': [0.35, 0.65], 'seconds': 1.2} | fraction: [0.6, 0.4] | 2.5 s |  |
| 13 | 0:43.5 | Qibla › Map | map: mouse wheel down (zoom out) | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.5] | 8.0 s |  |
| 14 | 0:52 | Qibla › Map | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | خط من مكانك إلى الكعبة | A line from you to the Kaaba | ከቦታዎ እስከ ካዕባ መስመር |
| 0:06–0:14 | «القبلة» ← تحديد الموقع | Qibla → finding your location | ቂብላ → ቦታዎን መፈለግ |
| 0:14–0:21 | ويندوز: «المرئية» مباشرة | Windows: straight to Map | ዊንዶውስ፦ በቀጥታ ካርታ |
| 0:21–0:29 | أنت • الكعبة • الخط | You • the Kaaba • the line | እርስዎ • ካዕባ • መስመሩ |
| 0:29–0:36 | «المسافة إلى الكعبة: … كم» | “Distance to the Kaaba: … km” | «ወደ ካዕባ ያለው ርቀት፦ … ኪሜ» |
| 0:36–0:45 | عجلة الفأرة • اسحب | Mouse wheel • drag | የመዳፊት ጎማ • ይጎትቱ |
| 0:45–0:52 | تحتاج الإنترنت | Needs the internet | ኢንተርኔት ያስፈልጋል |
| 0:52–0:58 | غدًا: القبلة بالشمس | Tomorrow: Qibla by the sun | ነገ፦ ቂብላ በፀሐይ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P5 (Medium): Windows never shows the qibla bearing in degrees; the map card shows only the distance.
- WSH-P6 (Medium): the map line is a straight Mercator line, needs internet with no offline message, and has no OpenStreetMap credit.

## Windows vs Android

Windows opens on «المرئية» (no compass) and shows only «المرئية» and «الشمس»; Android opens on «البوصلة». Zoom: mouse wheel on Windows, pinch on the phone.

## Changed from the syllabus after checking the code

- The narration avoids claiming the line is the exact direction (WSH-P6: it is a straight map line, not the great-circle path).
- Friday check: WSH-P5 (bearing in degrees on the map card) and WSH-P6 (great-circle line, offline note, attribution) are Medium items; if fixed, the map card and line change.

Code: lib/screens/qibla_screen.dart (_method default map when !hasCompass, _MethodTabs filtering compass/AR, qb_locating, LocationProblemView when no location, qibla_tab_map «المرئية»); lib/screens/qibla_map_view.dart (FlutterMap with OSM tiles, Polyline me → Kaaba, _KaabaGlyph black with gold band, x_distance_kaaba).
