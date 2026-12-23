# Day 243 · STR-31 · التنزيلات والمساحة / Downloads and storage

Amharic title: ውርዶችና ማከማቻ (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** المحتوى الكبير لا يأتي مع التطبيق كي يبقى خفيفًا. حمّل ما تحتاجه فقط.
- **English:** Large content isn't shipped with the app so it stays light. Download only what you need.
- **Amharic (needs native check):** መተግበሪያው ቀላል እንዲሆን ትልቅ ይዘት አብሮ አይመጣም። የሚፈልጉትን ብቻ ያውርዱ።

## Before recording

- Start layout back to the Mushaf (default): app opens on the Mushaf home, Arabic, toolbar showing. Sections open from «كل الأقسام» → search box, the standard way.
- Online (Wi-Fi or cable). «تفسير ابن كثير (الكامل)» already downloaded (shows «على جهازك»); «صوت القارئ كريم» not downloaded (its button shows its size, about 60 MB in the bundled manifest).
- Afterwards: let «صوت القارئ كريم» finish and delete it (or cancel it with ×), and download «تفسير ابن كثير (الكامل)» again — other days use it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | المحتوى الكبير لا يأتي مع التطبيق كي يبقى خفيفًا. حمّل ما تحتاجه فقط. | Large content isn't shipped with the app so it stays light. Download only what you need. |
| 0:06–0:12 | افتح «التنزيلات والمساحة». في الأعلى: «تستخدم التنزيلات» كذا ميغابايت. | Open Downloads & storage. At the top: how many megabytes downloads use. |
| 0:12–0:20 | تحتها المجموعات: «التفاسير»، و«ترجمات المعاني»، و«علوم القرآن»، و«الكتب الكاملة»، و«الأصوات». | Below are the groups: Tafsir, Translations of meanings, Quranic sciences, Full books and Voices. |
| 0:20–0:28 | بجانب كل حزمة زر بحجمها. انزل إلى «الأصوات»، واضغط زر «صوت القارئ كريم». | Each pack has a button with its size. Scroll to Voices and tap the button for Kareem's voice. |
| 0:28–0:36 | تخبرك النافذة بالحجم والشبكة، وأنه يعمل بلا إنترنت بعد التنزيل. اضغط «حمّل الآن». | The sheet shows the size and network, and that it works offline afterwards. Tap Download now. |
| 0:36–0:45 | يظهر التقدّم والمدة الباقية. اضغط الإيقاف المؤقت، ثم «استئناف»، فيكمل من حيث توقف. | Progress and time left appear. Tap pause, then Resume, and it carries on from where it stopped. |
| 0:45–0:53 | وما اكتمل يظهر «على جهازك». اضغط أيقونة الحذف بجانب «تفسير ابن كثير (الكامل)». | Finished packs show 'On your device'. Tap the delete icon next to Ibn Kathir's full tafsir. |
| 0:53–1:01 | تخبرك كم يتوفّر من المساحة. اضغط «حذف»، ويمكنك تنزيله مجددًا متى شئت. | It tells you how much space you free. Tap Delete; you can download it again any time. |
| 1:01–1:06 | غدًا، في آخر حلقة: الدعم والتواصل. | Tomorrow, in the last video: support and contact. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:05 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:06 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم | 0.5 s |  |
| 4 | 0:07 | Side menu | search box | type `التنزيلات` | focused:  | 1.0 s |  |
| 5 | 0:08 | Side menu › search | result «التنزيلات والمساحة» | click | text: التنزيلات والمساحة | 2.0 s |  |
| 6 | 0:09 | Downloads «التنزيلات والمساحة» | card «تستخدم التنزيلات … MB» | hover | text: تستخدم التنزيلات | 3.0 s |  |
| 7 | 0:12 | Downloads | group headings «التفاسير», «ترجمات المعاني»… | hover | text: التفاسير | 3.0 s |  |
| 8 | 0:15 | Downloads | page | scroll {'direction': 'down', 'clicks': 60} | fraction: [0.5, 0.6] | 5.0 s | Past the long translations list, «علوم القرآن» and «الكتب الكاملة», down to «الأصوات» at the end. |
| 9 | 0:20 | Downloads › «الأصوات» | row «صوت القارئ كريم» | hover | text: صوت القارئ كريم | 4.0 s |  |
| 10 | 0:24 | Downloads › «الأصوات» | size button on that row («60 MB») | click | text: 60 MB | 4.0 s | Size comes from the live manifest; if it differs, click the button on the «صوت القارئ كريم» row. Sheet opens. |
| 11 | 0:28 | Download sheet «صوت القارئ كريم» | facts «الحجم», «أنت متصل بشبكة Wi-Fi», works offline | wait_for | text: حمّل الآن | 5.0 s |  |
| 12 | 0:33 | Download sheet | «حمّل الآن» | click | text: حمّل الآن | 3.0 s | The row shows «x / 60 MB · …» and a progress bar. |
| 13 | 0:38 | Downloads › «الأصوات» | pause icon (‖) on the progress row, left of the text in RTL | click | fraction: [0.24, 0.85] | 3.0 s | No tooltip: pick ‖ (not ×) from a screenshot of the row. The row becomes «استئناف · متوقف عند n٪». |
| 14 | 0:41 | Downloads › «الأصوات» | «استئناف · متوقف عند n٪» | click | text: استئناف | 4.0 s |  |
| 15 | 0:45 | Downloads | page | scroll {'direction': 'up', 'clicks': 70} | fraction: [0.5, 0.6] | 3.0 s | Back to «التفاسير» at the top. |
| 16 | 0:48 | Downloads › «التفاسير» | delete icon «حذف» on «تفسير ابن كثير (الكامل)» (shows «على جهازك») | click | name: حذف | 5.0 s | Tooltip «حذف». Ibn Kathir is the first tafsir row (largest first). Sheet «حذف «…»؟ سيتوفّر … MB…» opens. |
| 17 | 0:53 | Delete sheet | question «حذف «تفسير ابن كثير (الكامل)»؟ سيتوفّر … MB» | wait_for | text: سيتوفّر | 5.0 s |  |
| 18 | 0:58 | Delete sheet | red button «حذف» | click | fraction: [0.5, 0.86] | 3.0 s | The red button, not the question text (a text find for «حذف» would hit the question first). Row shows its size button again. |
| 19 | 1:01 | Downloads | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | حمّل ما تحتاجه فقط | Download only what you need | የሚፈልጉትን ብቻ ያውርዱ |
| 0:06–0:12 | «تستخدم التنزيلات … MB» | Downloads use … MB | «ውርዶች … MB ይጠቀማሉ» |
| 0:12–0:20 | تفاسير • ترجمات • علوم • كتب • أصوات | Tafsir • translations • sciences • books • voices | ተፍሲር • ትርጉሞች • ሳይንሶች • መጻሕፍት • ድምፆች |
| 0:20–0:28 | زر الحجم ← «صوت القارئ كريم» | Size button → Kareem's voice | የመጠን ቁልፍ → «የቃሪ ከሪም ድምፅ» |
| 0:28–0:36 | «حمّل الآن» | Download now | «አሁን አውርድ» |
| 0:36–0:45 | إيقاف مؤقت ← «استئناف» | Pause → Resume | ለአፍታ አቁም → «ቀጥል» |
| 0:45–0:53 | «على جهازك» ← أيقونة الحذف | On your device → delete icon | «በመሣሪያዎ ላይ» → የመሰረዝ ምልክት |
| 0:53–1:01 | «حذف» • نزّله متى شئت | Delete • download again any time | «ሰርዝ» • በፈለጉ ጊዜ ደግመው ያውርዱ |
| 1:01–1:06 | غدًا: آخر حلقة — الدعم والتواصل | Tomorrow: last video — support | ነገ፦ የመጨረሻው — ድጋፍና ግንኙነት |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P15 (Low): no message when the pack list can't load (offline shows only the usage line).
- STR-P8 (Medium): this screen can't be pulled to refresh with a mouse on Windows.

## Windows vs Android

Same on both. «عند توفر Wi-Fi» shows only on mobile data (the Lenovo's cable counts as Wi-Fi).

## Changed from the syllabus after checking the code

- On Wi-Fi or cable the sheet offers only «حمّل الآن» and «ليس الآن»; «عند توفر Wi-Fi» appears on mobile data only (pack_ui.dart askDownloadSheet).
- Pause and delete are icon buttons: pause has no tooltip, delete's tooltip is «حذف»; the confirm is a bottom sheet with a red «حذف» and «ليس الآن».
- Pause/resume is shown on the 60 MB «صوت القارئ كريم» (large enough to catch mid-way); the delete is shown on a pack downloaded in prep.
- Friday check: open draft PR #14 (book reader voice, voice menu) may change the voice packs; re-check the «الأصوات» group and pick another large pack if needed. Also STR-P15.

Code: lib/screens/downloads_screen.dart (downloads_used, downloads_intro, _groups tafsir/translation/corpus/book/voice → group_*, sorted by bytes, _confirmDelete pk_delete_confirm/pk_delete/pk_not_now); lib/widgets/packs/pack_ui.dart (askDownloadSheet pk_size/pk_on_wifi/pk_works_offline/pk_download_now/pk_when_wifi only off Wi-Fi; PackStatusView: size button, pause/close InkWells, pk_resume · pk_paused, pk_installed «على جهازك», delete tooltip pk_delete); assets/packs/packs_manifest.json (voice.kareem ≈ 60 MB, tafsir.ibn_kathir_full ≈ 9 MB).
