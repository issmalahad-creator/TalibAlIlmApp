# Day 96 · HFZ-1 · خريطة حفظك / Your memorization map

Amharic title: የሂፍዝ ካርታዎ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كم حفظت من القرآن؟ نظرة واحدة تكفي.
- **English:** How much of the Quran have you memorized? One look is enough.
- **Amharic (needs native check):** ከቁርኣን ምን ያህል ሸምድደዋል? አንድ እይታ በቂ ነው።

## Before recording

- Build with draft PR #25 (which includes PR #14) until both are merged: these days show «الحفظ» with one memorization record. Base data for days 96-103: in «الحفظ» tick the 22 short surahs «الضحى» … «الناس» and choose «حفظ قديم» in each dialog (their pages join review as established old hifz).
- Log today with «سجّلت اليوم — حفظت أو راجعت» on one or two earlier days if you want a streak above 0 (the streak counts back from yesterday when today is not logged).
- Mushaf home, Arabic UI. Shelf bundle positions are estimates: juzʼ 30 at the far left, juzʼ 1 at the far right.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كم حفظت من القرآن؟ نظرة واحدة تكفي. | How much of the Quran have you memorized? One look is enough. |
| 0:06–0:13 | من «كل الأقسام» ابحث عن «حفظي» وافتح «الحفظ». | From “All sections”, search for “my hifz” and open “Memorization”. |
| 0:13–0:21 | في البطاقة الخضراء حلقة بنسبة ما حفظت من ١١٤ سورة، وعدد السور تحتها. | The green card has a ring with the share of the 114 surahs you memorized, and the count of surahs. |
| 0:21–0:28 | ومعها شعلة بعدد أيامك المتتالية، وجملة تشجيع تتغيّر مع نسبتك. | Next to it a flame with your streak of days, and a line of encouragement that changes with your share. |
| 0:28–0:36 | تحتها المصحف في ثلاثين حزمة. الجزء الأول يمينًا، وكل حزمة تمتلئ بقدر ما حفظت منها. | Below it the mushaf as thirty bundles. Juzʼ one is on the right, and each fills by how much of it you memorized. |
| 0:36–0:43 | اضغط حزمة الجزء الثلاثين فيظهر تحتها كم حفظت منه. واضغطها ثانية ليختفي. | Click the bundle of juzʼ thirty to see how much of it you memorized. Click again to hide it. |
| 0:43–0:49 | والسورة تُحسب محفوظة إن علّمتها، أو إن دخلت كل صفحاتها المراجعة. | A surah counts as memorized when you tick it, or when all its pages are in review. |
| 0:49–0:55 | وأيقونة التقويم في الأعلى تفتح «جدول الحفظ». | The calendar icon at the top opens the memorization schedule. |
| 0:55–1:00 | غدًا: علّم سورك وسجّل يومك. | Tomorrow: tick your surahs and log your day. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu | search box | type `حفظي` | focused:  | 1.5 s | Type at a human pace; one result «الحفظ» shows. |
| 5 | 0:10.5 | Side menu | result «الحفظ» | click | text: الحفظ | 1.5 s | Menu closes and the section opens. |
| 6 | 0:13 | Memorization «حفظ القرآن» | progress ring (percent) | hover | offset_from_top_right_px: [-78, 148] | 4.0 s | Shelf bundles grow in once when the screen opens. |
| 7 | 0:17 | Memorization | line «… من 114 سورة» | hover | text: من 114 سورة | 4.0 s |  |
| 8 | 0:21 | Memorization | streak «… يوم متتالي» | hover | text: يوم متتالي | 3.5 s |  |
| 9 | 0:24.5 | Memorization | encouragement line | hover | fraction: [0.6, 0.17] | 3.5 s |  |
| 10 | 0:28 | Memorization | juzʼ shelf, juzʼ 1 bundle (far right) | hover | fraction: [0.92, 0.25] | 4.0 s |  |
| 11 | 0:32 | Memorization | juzʼ shelf, middle (juzʼ 15) | hover | fraction: [0.51, 0.25] | 4.0 s |  |
| 12 | 0:36 | Memorization | juzʼ 30 bundle (far left) | click | fraction: [0.08, 0.25] | 4.0 s | Label «الجزء 30: حفظت …%» appears under the shelf. |
| 13 | 0:40 | Memorization | juzʼ 30 bundle | click | fraction: [0.08, 0.25] | 3.0 s | Label clears. |
| 14 | 0:43 | Memorization | (hold) | wait |  | 6.0 s |  |
| 15 | 0:49.5 | Memorization | calendar icon (tooltip «جدول الحفظ»), app bar | hover | name: جدول الحفظ | 5.5 s | Hover only; the schedule is day 98. |
| 16 | 0:55 | Memorization | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | حفظك في نظرة واحدة | Your hifz at a glance | ሂፍዝዎ በአንድ እይታ |
| 0:06–0:13 | ابحث: «حفظي» ← «الحفظ» | Search: “my hifz” → “Memorization” | ይፈልጉ፦ «ሂፍዜ» → «ሂፍዝ» |
| 0:13–0:21 | الحلقة • «… من 114 سورة» | The ring • “… of 114 surahs” | ቀለበቱ • «ከ114 ሱራዎች …» |
| 0:21–0:28 | الشعلة • جملة التشجيع | The flame • encouragement | ነበልባሉ • ማበረታቻ |
| 0:28–0:36 | ٣٠ حزمة: الجزء ١ يمينًا | 30 bundles: juzʼ 1 on the right | 30 ጥቅሎች፦ ጁዝ 1 በቀኝ |
| 0:36–0:43 | «الجزء 30: حفظت …%» | “Juzʼ 30: memorized …%” | «ጁዝ 30፦ … % ተሸምድዷል» |
| 0:43–0:49 | علّمتها أو كل صفحاتها في المراجعة | Ticked, or all pages in review | ምልክት ወይም ሁሉም ገጾች በክለሳ |
| 0:49–0:55 | التقويم ← «جدول الحفظ» | Calendar → schedule | ቀን መቁጠሪያ → የሂፍዝ ፕሮግራም |
| 0:55–1:00 | غدًا: علّم سورك وسجّل يومك | Tomorrow: tick surahs, log the day | ነገ፦ ሱራዎችን ምልክት ያድርጉ፣ ቀኑን ይመዝግቡ |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P1 (High): ticks and pages were two records that never met — fixed in draft PR #25 (one record).

## Windows vs Android

A tap on a bundle also gives a small vibration on Android only.

## Changed from the syllabus after checking the code

- With draft PR #25 a surah counts as memorized when it is ticked or when every one of its pages is in review; the ring and shelf use this joined record.
- Search term «حفظي» (an alias of «الحفظ») so the result list does not also show «جدول الحفظ» and «مراجعة الحفظ».
- Friday check: PR #25 (and #14 under it) still open — once merged, re-check the ring, the count line and the shelf fill against the build being recorded.

Code: PR #25 head d304112: lib/screens/hifz_screen.dart (_load memorizedSurahNumbers, _streak, _motivation hz_enc_*, hz_title, hz_surah_progress, hz_streak, hs_title icon, JuzShelf3D labelFor hz_juz_share); lib/repositories/hifz_repository.dart (memorizedSurahNumbers = ticked ∪ surahsCoveredByPages); lib/widgets/hifz/juz_shelf_3d.dart (30 bundles RTL, tap toggles label, every fifth heavy).
