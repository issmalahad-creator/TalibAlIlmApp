# Day 15 · RDR-6 · عجلة الصفحات وشبكة الأجزاء / Go to with the page wheel and juzʼ grid

Amharic title: በገጽ ጎማ እና በጁዝእ ፍርግርግ መሄድ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تصفّح المصحف بعينك: عجلة من أوراق الصفحات، وشبكة للأجزاء.
- **English:** Browse the Mushaf by eye: a wheel of page leaves and a grid of ajzāʼ.
- **Amharic (needs native check):** ሙስሐፉን በዓይንዎ ያስሱ፦ የገጽ ቅጠሎች ጎማ እና የጁዝኦች ፍርግርግ።

## Before recording

- Mushaf home in Arabic on page 293 (start of al-Kahf), bars showing. Optional: a bookmarked page so a coloured bookmark chip shows too.
- Check the wheel's position in the dry run; the pointer fractions assume the sheet's usual height in the 540×960 window.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تصفّح المصحف بعينك: عجلة من أوراق الصفحات، وشبكة للأجزاء. | Browse the Mushaf by eye: a wheel of page leaves and a grid of ajzāʼ. |
| 0:06–0:14 | افتح «انتقل إلى» والخانة فارغة. تحتها عجلة الأوراق، والصفحة الأولى في اليمين كالمصحف المطبوع. | Open “Go to” with the box empty. Below it is the wheel of leaves, page one on the right as in a printed Mushaf. |
| 0:14–0:22 | أدرها بعجلة الفأرة. تحتها اسم السورة والجزء، وأول كلمات الصفحة بخط المصحف. | Turn it with the mouse wheel. Under it: the surah and juzʼ, and the page's opening words in Mushaf script. |
| 0:22–0:29 | ثم اضغط «اذهب – صفحة …» لتنتقل إليها. | Then press “Go – Page …” to jump there. |
| 0:29–0:37 | افتح من جديد: تحت الزر أزرار صغيرة للصفحات التي انتقلت منها، وللصفحات التي عليها علامة. | Open it again: under the button are small chips for pages you jumped from, and for bookmarked pages. |
| 0:37–0:46 | وتحت «الأجزاء» ثلاثون مربعًا. اضغط جزءًا فتدور العجلة إليه، وتنفتح أرباعه: الحزب، والربع، والنصف، وثلاثة الأرباع. | Under “Ajzāʼ” are thirty squares. Tap a juzʼ: the wheel turns to it and its quarters open: the hizb, quarter, half and three quarters. |
| 0:46–0:54 | اضغط الجزء نفسه مرة أخرى ليُطوى، أو اضغط ربعًا لتنتقل إليه مباشرة. | Tap the same juzʼ again to fold it, or tap a quarter to jump straight to it. |
| 0:54–1:00 | غدًا: الفهرس. | Tomorrow: the Index. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 293 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | juzʼ and surah title | click | offset_from_top_right_px: [-110, 24] | 1.5 s |  |
| 3 | 0:08 | Go to «انتقل إلى» | leaf wheel (current leaf ٢٩٣ framed) | hover | fraction: [0.5, 0.52] | 6.0 s |  |
| 4 | 0:15 | Go to | leaf wheel | scroll {'direction': 'down', 'clicks': 7} | fraction: [0.5, 0.52] | 3.0 s | One notch, one leaf. If it turns towards page 1, use direction up. Aim for page 300. |
| 5 | 0:19 | Go to | line under the wheel (surah – juzʼ) and opening words | hover | fraction: [0.5, 0.62] | 3.0 s |  |
| 6 | 0:23 | Go to | button «اذهب – صفحة …» | click | text: اذهب | 5.0 s |  |
| 7 | 0:29 | Mushaf (home) | juzʼ and surah title | click | offset_from_top_right_px: [-110, 24] | 1.5 s |  |
| 8 | 0:31 | Go to | history chip «صفحة ٢٩٣» (clock icon) | hover | text: صفحة ٢٩٣ | 5.5 s | Bookmark chips follow it, if any. |
| 9 | 0:37 | Go to | «الأجزاء» grid, tile «١٧» | click | text: ١٧ | 1.5 s | Exact text match (leaves and the button also hold digits). Wheel turns to page ٣٢٢; 8 quarter tiles open under the grid. |
| 10 | 0:39 | Go to | quarter tiles «الحزب ٣٣», «¼», «½», «¾», «الحزب ٣٤»… | hover | text: الحزب ٣٣ | 7.0 s |  |
| 11 | 0:47 | Go to | tile «١٧» | click | text: ١٧ | 1.5 s | Folds. |
| 12 | 0:49 | Go to | tile «١٧» | click | text: ١٧ | 1.5 s | Opens again. |
| 13 | 0:51 | Go to | quarter tile «½» (first one) | click | text: ½ | 3.0 s | Sheet closes; the reader jumps to that quarter's page. |
| 14 | 0:54 | Mushaf (home) | juzʼ and surah title | hover | offset_from_top_right_px: [-110, 24] | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | عجلة الأوراق وشبكة الأجزاء | The leaf wheel and the juzʼ grid | የቅጠሎች ጎማ እና የጁዝእ ፍርግርግ |
| 0:06–0:14 | الصفحة الأولى في اليمين | Page one on the right | ገጽ አንድ በቀኝ በኩል |
| 0:14–0:22 | السورة والجزء وأول كلمات الصفحة | Surah, juzʼ and the page's first words | ሱራ፣ ጁዝእ እና የገጹ የመጀመሪያ ቃላት |
| 0:22–0:29 | «اذهب – صفحة …» | “Go – Page …” | «ሂድ – ገጽ …» |
| 0:29–0:37 | 🕘 صفحات انتقلت منها • 🔖 صفحات عليها علامة | 🕘 pages you came from • 🔖 bookmarked pages | 🕘 የመጡባቸው ገጾች • 🔖 ምልክት የተደረገባቸው ገጾች |
| 0:37–0:46 | «الأجزاء»: الحزب • ¼ • ½ • ¾ | “Ajzāʼ”: hizb • ¼ • ½ • ¾ | «ጁዝኦች»፦ ሒዝብ • ¼ • ½ • ¾ |
| 0:46–0:54 | اضغط مرة أخرى للطي • اضغط ربعًا للانتقال | Tap again to fold • tap a quarter to jump | ለማጠፍ እንደገና ይንኩ • ለመሄድ ሩብ ይንኩ |
| 0:54–1:00 | غدًا: الفهرس | Tomorrow: the Index | ነገ፦ ማውጫው |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P10 (Low): if a juzʼ's quarters fail to load, its spinner never ends.
- RDR-P5 (Medium): the wheel turns with the mouse wheel; dragging it with the mouse does not work on Windows.

## Windows vs Android

On Windows turn the wheel with the mouse wheel; on the phone flick it with a finger.

## Changed from the syllabus after checking the code

- Chips appear only if there is history or a bookmark; history holds the pages you jumped from.

Code: lib/widgets/mushaf/mushaf_go_to_sheet.dart (_browse: ListWheelScrollView in RotatedBox, _where line, _opening words, «اذهب  –  صفحة N» FilledButton, _Chip history_rounded / bookmark_rounded, mushaf_go_to_juz_grid 10-column grid, _toggleJuz, _QuarterTile labels الحزب / ¼ ½ ¾; GoToRecents).
