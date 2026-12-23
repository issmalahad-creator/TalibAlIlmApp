# Day 50 · QTL-16 · إحصاءات المصحف: النطاق / Mushaf statistics: choose what to count

Amharic title: የሙስሐፍ ስታቲስቲክስ፦ የሚቆጠረውን ይምረጡ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كم آية وكلمة وحرفًا في المصحف؟ أو في سورة واحدة؟
- **English:** How many ayat, words and letters in the Mushaf? Or in one surah?
- **Amharic (needs native check):** በሙስሐፉ ውስጥ ስንት አንቀጽ፣ ቃልና ፊደል አለ? ወይም በአንድ ሱራ?

## Before recording

- Mushaf home in Arabic. The Mushaf text has loaded at least once (else «تعذّر العدّ الآن…» shows).
- The screen always opens on «المصحف كله».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كم آية وكلمة وحرفًا في المصحف؟ أو في سورة واحدة؟ | How many ayat, words and letters in the Mushaf? Or in one surah? |
| 0:06–0:13 | من «كل الأقسام» ابحث عن «إحصاءات المصحف» وافتحها. | From “All sections”, search for “Mushaf statistics” and open it. |
| 0:13–0:20 | في أعلاها خيارات النطاق: «المصحف كله» مختار، ثم «سورة» و«جزء» و«حزب» و«صفحة». | At the top are the scope chips: “Whole Mushaf” selected, then “Surah”, “Juz”, “Hizb” and “Page”. |
| 0:20–0:28 | كل شيء يُعدّ من نص المصحف نفسه، وسطر يبيّن النطاق: «من الفاتحة 1 إلى الناس 6». | Everything is counted from the Mushaf text itself, and a line shows the scope: “from al-Fatiha 1 to an-Nas 6”. |
| 0:28–0:35 | وست بطاقات: الآيات والكلمات والحروف والصفحات والأسطر وعلامات الوقف. | And six tiles: ayat, words, letters, pages, lines and waqf signs. |
| 0:35–0:43 | اضغط «سورة»: تنزلق قائمة السور بعدد آياتها. اختر «الكهف». | Tap “Surah”: the list of surahs slides up with their ayah counts. Choose al-Kahf. |
| 0:43–0:50 | والسهمان حول الاسم ينقلانك إلى السورة السابقة أو التالية، والضغط على الاسم يعيد القائمة. | The arrows around the name step to the previous or next surah; tapping the name reopens the list. |
| 0:50–0:58 | اضغط «جزء» ثم السهم مرتين لتصل إلى الجزء الثالث. ومثلها «حزب» و«صفحة». | Tap “Juz”, then the arrow twice to reach juz three. “Hizb” and “Page” work the same way. |
| 0:58–1:04 | غدًا: علامات الوقف والسكتات والسجدات. | Tomorrow: waqf signs, saktat and sajdat. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.8 s |  |
| 4 | 0:08 | Side menu › search | search box | type `إحصاءات` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10 | Side menu › search | result «إحصاءات المصحف» | click | text: إحصاءات المصحف | 1.5 s | Menu closes; «إحصاءات المصحف» opens. |
| 6 | 0:13 | Mushaf statistics | chip row «المصحف كله» … «صفحة» | hover | text: المصحف كله | 7.0 s | Counting takes a moment the first time (spinner «جاري العدّ من نص المصحف…»). |
| 7 | 0:20 | Mushaf statistics | line «من الفاتحة 1 إلى الناس 6» | hover | text: من الفاتحة 1 إلى الناس 6 | 8.0 s |  |
| 8 | 0:28 | Mushaf statistics | six tiles «الآيات» … «علامات الوقف» | hover | text: الكلمات | 7.0 s |  |
| 9 | 0:35 | Mushaf statistics | chip «سورة» | click | text: سورة | 2.0 s | A sheet with 114 rows (number, name, ayah count) slides up. |
| 10 | 0:37 | Surah sheet | list | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.7] | 1.5 s | Until «الكهف» (18) is visible. |
| 11 | 0:39 | Surah sheet | row «الكهف» | click | text: الكهف | 4.0 s |  |
| 12 | 0:43 | Mushaf statistics (الكهف) | › next arrow (left of the name) | click | fraction: [0.08, 0.17] | 2.5 s | Shows «مريم». Confirm y in the dry run. |
| 13 | 0:46 | Mushaf statistics (مريم) | ‹ previous arrow (right of the name) | click | fraction: [0.92, 0.17] | 4.0 s | Back to «الكهف». |
| 14 | 0:50 | Mushaf statistics | chip «جزء» | click | text: جزء | 2.0 s | Stepper shows «جزء 1». |
| 15 | 0:52 | Mushaf statistics | › next arrow | click | fraction: [0.08, 0.17] | 1.5 s |  |
| 16 | 0:54 | Mushaf statistics | › next arrow | click | fraction: [0.08, 0.17] | 1.5 s |  |
| 17 | 0:56 | Mushaf statistics | label «جزء 3» and its tiles | hover | text: جزء 3 | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كم آية وكلمة وحرفًا؟ | How many ayat, words, letters? | ስንት አንቀጽ፣ ቃልና ፊደል? |
| 0:06–0:13 | «إحصاءات المصحف» | “Mushaf statistics” | «የሙስሐፍ ስታቲስቲክስ» |
| 0:13–0:20 | كله • سورة • جزء • حزب • صفحة | Whole • surah • juz • hizb • page | ሙሉ • ሱራ • ጁዝ • ሒዝብ • ገጽ |
| 0:20–0:28 | «من الفاتحة 1 إلى الناس 6» | “From al-Fatiha 1 to an-Nas 6” | «ከአል-ፋቲሓ 1 እስከ አን-ናስ 6» |
| 0:28–0:35 | ست بطاقات للعدّ | Six count tiles | ስድስት የቆጠራ ካርዶች |
| 0:35–0:43 | «سورة» ← «الكهف» | “Surah” → al-Kahf | «ሱራ» → አል-ከህፍ |
| 0:43–0:50 | ‹ › السابقة والتالية | ‹ › previous and next | ‹ › ቀዳሚና ቀጣይ |
| 0:50–0:58 | «جزء» ← الجزء 3 | “Juz” → juz 3 | «ጁዝ» → ጁዝ 3 |
| 0:58–1:04 | غدًا: الوقف والسكتات والسجدات | Tomorrow: waqf, saktat, sajdat | ነገ፦ ወቅፍ፣ ሰክታትና ሰጅዳት |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The ‹ and › arrows are icon buttons without tooltips; the script clicks them by position (previous is on the right in Arabic).
- The narration gives no totals: the app counts them from its own text, and they show on screen.

Code: lib/screens/mushaf_stats_screen.dart (_max :57-63, _pickSurah :65-81, chips :102-115, _ScopeStepper :117-124 / :214-241, ms_counting :133, _results range line + tiles :145-166); lib/repositories/mushaf_stats_repository.dart (StatsScopeKind :6).
