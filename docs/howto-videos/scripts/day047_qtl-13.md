# Day 47 · QTL-13 · سجل الأخطاء / The recitation mistakes log

Amharic title: የንባብ ስህተቶች መዝገብ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Android phone, not the Lenovo.

## Hook

- **Arabic:** كل خطأ في التسميع محفوظ، لتراجعه حيث تحتاج.
- **English:** Every recitation mistake is kept, so you review where you need to.
- **Amharic (needs native check):** እያንዳንዱ የንባብ ስህተት ይቀመጣል፣ በሚያስፈልግዎ ቦታ እንዲከልሱ።

## Before recording

- Record on the Android phone, not the Lenovo: the log holds the mistakes made on this phone in days 45-46 (each device keeps its own), and «أعِد هذه الآية» needs speech recognition.
- Start on the day-46 results screen with «سجل أخطاء التسميع» showing; if it is gone, open the log from «كل الأقسام» → search «الأخطاء» → «سجل الأخطاء».
- For the «أخطاء متكررة هنا» line, page 604 needs 3 or more logged mistakes: make two more slips in a quick extra run before recording, or skip 21-29 s on screen.
- Steps below are phone taps: find by text, or by screen fraction where noted.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كل خطأ في التسميع محفوظ، لتراجعه حيث تحتاج. | Every recitation mistake is kept, so you review where you need to. |
| 0:06–0:13 | اضغط «سجل أخطاء التسميع» تحت النتيجة، أو ابحث في الأقسام عن «سجل الأخطاء». | Tap “Recitation mistakes log” under the score, or search the sections for “Mistakes log”. |
| 0:13–0:21 | بطاقة لكل صفحة: «صفحة 604» واسم السورة، وفقاعة حمراء بعدد الأخطاء، وتاريخ آخرها. | One card per page: “Page 604” and the surah, a red bubble with the count, and the last date. |
| 0:21–0:29 | وإذا تكرّرت الأخطاء ثلاثًا فأكثر نبّهتك: «أخطاء متكررة هنا — قدّم مراجعة هذه الصفحة.» | With three or more mistakes it warns: “Repeated mistakes here — review this page first.” |
| 0:29–0:37 | وتحت كل آية وسوم: «ناقص»، أو «مُبدَّل» مع ما قلتَه بدلًا منها، أو «زيادة». | Under each ayah are tags: “missing”, or “substituted” with what you said instead, or “extra”. |
| 0:37–0:45 | وتظهر هنا أيضًا المراجعات التي قيّمتها «تحتاج مراجعة»، بتاريخها. | Reviews you rated “needs review” show here too, with their dates. |
| 0:45–0:52 | اضغط «افتحها في المصحف»، فيفتح على الصفحة والآية مضاءة. ثم ارجع. | Tap “Open in the Mushaf”: it opens on the page with the ayah lit. Then go back. |
| 0:52–0:58 | و«أعِد هذه الآية» يفتح التسميع لهذه الآية وحدها. | “Redo this ayah” opens recitation for that ayah alone. |
| 0:58–1:02 | غدًا: تحميل التلاوات. | Tomorrow: downloading recitations. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Recitation results, phone | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Recitation results | link «سجل أخطاء التسميع» | click | text: سجل أخطاء التسميع | 3.0 s |  |
| 3 | 0:09 | Mistakes log «سجل أخطاء التسميع» | title | wait_for | text: سجل أخطاء التسميع | 4.0 s | With up to 3 pages, every card opens expanded. |
| 4 | 0:13 | Mistakes log | card «صفحة 604 — الإخلاص» with the red count and date | hover | text: صفحة 604 | 8.0 s |  |
| 5 | 0:21 | Mistakes log | line «أخطاء متكررة هنا — قدّم مراجعة هذه الصفحة.» | hover | text: أخطاء متكررة هنا | 8.0 s | Only with 3+ mistakes on the page. |
| 6 | 0:29 | Mistakes log | tags «ناقص» / «مُبدَّل» with «قلتَ: …» / «زيادة» | hover | text: مُبدَّل | 8.0 s | Whichever tag the slip produced; adjust the find to it. |
| 7 | 0:37 | Mistakes log | list | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 8.0 s | Shows a «قيّمتَ المراجعة «تحتاج مراجعة»» row if one exists on this phone; otherwise just the rest of the card. |
| 8 | 0:45 | Mistakes log | button «افتحها في المصحف» | click | text: افتحها في المصحف | 4.0 s | Reader opens on page 604 with the ayah lit. |
| 9 | 0:49 | Mushaf, page 604 | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 3.0 s | Or the phone's back gesture. |
| 10 | 0:52 | Mistakes log | button «أعِد هذه الآية» | click | text: أعِد هذه الآية | 3.0 s | Recitation screen opens for that ayah. |
| 11 | 0:55 | Recitation (one ayah) | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 7.0 s | The log refreshes on return. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل خطأ محفوظ | Every mistake is kept | እያንዳንዱ ስህተት ይቀመጣል |
| 0:06–0:13 | «سجل أخطاء التسميع» | “Recitation mistakes log” | «የንባብ ስህተቶች መዝገብ» |
| 0:13–0:21 | صفحة • عدد الأخطاء • التاريخ | Page • mistake count • date | ገጽ • የስህተት ብዛት • ቀን |
| 0:21–0:29 | «أخطاء متكررة هنا» | “Repeated mistakes here” | «እዚህ ተደጋጋሚ ስህተቶች» |
| 0:29–0:37 | «ناقص» • «مُبدَّل» • «زيادة» | “Missing” • “substituted” • “extra” | «የጎደለ» • «የተቀየረ» • «ትርፍ» |
| 0:37–0:45 | «تحتاج مراجعة» من مراجعاتك | “Needs review” from your reviews | ከክለሳዎችዎ «ክለሳ ያስፈልገዋል» |
| 0:45–0:52 | «افتحها في المصحف» | “Open in the Mushaf” | «በሙስሐፉ ክፈት» |
| 0:52–0:58 | «أعِد هذه الآية» | “Redo this ayah” | «ይህን አንቀጽ ድገም» |
| 0:58–1:02 | غدًا: تحميل التلاوات | Tomorrow: download recitations | ነገ፦ ቅራኣቶችን ማውረድ |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P9 (Medium): re-reciting needs speech recognition, so only the phone can use «أعِد هذه الآية».

## Windows vs Android

The log opens on both, but each device keeps its own mistakes, and «أعِد هذه الآية» needs the phone.

## Changed from the syllabus after checking the code

- Cards open expanded only when the log has 3 pages or fewer (initiallyExpanded: _pages.length <= 3).
- The side-menu entry is «سجل الأخطاء» (feat_recitation_mistakes); the screen title is «سجل أخطاء التسميع».

Code: lib/screens/recitation_mistakes_screen.dart (_load :43-50, _openMushaf :52-57, _recite :59-65, page card initiallyExpanded + advice :97-115, self-rated row :124-128, ayah block + buttons :136-155, kinds :163-168); lib/services/app_feature_registry.dart (recitation_mistakes :96).
