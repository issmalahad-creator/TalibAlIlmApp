# Day 51 · QTL-17 · علامات الوقف والسكتات والسجدات / Waqf signs, saktat, sajdat and letters

Amharic title: የወቅፍ ምልክቶች፣ ሰክታትና ሰጅዳት (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** علامات الوقف والسكتات والسجدات، معدودة من المصحف نفسه.
- **English:** Waqf signs, saktat and sajdat, counted from the Mushaf itself.
- **Amharic (needs native check):** የወቅፍ ምልክቶች፣ ሰክታትና ሰጅዳት፣ ከሙስሐፉ ራሱ ተቆጥረው።

## Before recording

- Start on «إحصاءات المصحف» (opened from «كل الأقسام») on «المصحف كله», scrolled to the top.
- The sign meanings are the app's own one-line descriptions on screen; the narration names the signs and does not explain rulings.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | علامات الوقف والسكتات والسجدات، معدودة من المصحف نفسه. | Waqf signs, saktat and sajdat, counted from the Mushaf itself. |
| 0:06–0:13 | في «إحصاءات المصحف» على «المصحف كله»، انزل إلى «علامات الوقف بأنواعها». | In “Mushaf statistics” on “Whole Mushaf”, scroll down to “Waqf signs by type”. |
| 0:13–0:21 | ستة أسطر: لكل علامة رسمها واسمها ومعناها في سطر، وعددها في المصحف. | Six rows: each sign with its mark, its name, a one-line meaning and its count in the Mushaf. |
| 0:21–0:29 | منها «الوقف اللازم» و«الوصل أولى» و«الوقف أولى» و«تعانق الوقف» و«لا تقف». | Among them “required stop”, “joining preferred”, “stopping preferred”, “paired stop” and “do not stop”. |
| 0:29–0:37 | ثم «السكتات» بعددها، وكل سكتة زر باسم سورتها ورقم آيتها. اضغط «الكهف 1». | Then “Saktat” with their count, each one a button with its surah and ayah. Tap “al-Kahf 1”. |
| 0:37–0:44 | يفتح المصحف على الصفحة والآية مضاءة. ارجع، وكذلك أزرار «السجدات». | The Mushaf opens on the page with the ayah lit. Go back; the “Sajdat” buttons work the same. |
| 0:44–0:51 | اضغط «تكرار كل حرف» فيظهر كل حرف وعدد مرّاته. | Tap “Frequency of each letter” and every letter appears with its count. |
| 0:51–0:57 | وفي الأسفل «كيف نعدّ»: تعريف الكلمة والحرف والسكتة كما يعدّها التطبيق. | At the bottom, “How we count”: what the app counts as a word, a letter and a sakta. |
| 0:57–1:02 | غدًا: التجويد، المستويات والأحكام. | Tomorrow: tajweed, levels and rules. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf statistics «إحصاءات المصحف» (المصحف كله) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf statistics | page | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 2.0 s |  |
| 3 | 0:08 | Mushaf statistics | header «علامات الوقف بأنواعها» | hover | text: علامات الوقف بأنواعها | 5.0 s |  |
| 4 | 0:13 | Mushaf statistics | row «الوقف اللازم» (mark, name, meaning, count) | hover | text: الوقف اللازم | 8.0 s |  |
| 5 | 0:21 | Mushaf statistics | rows «الوصل أولى» … «لا تقف» | hover | text: لا تقف | 8.0 s |  |
| 6 | 0:29 | Mushaf statistics | page | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 2.0 s | «السكتات (n)» and «السجدات (n)» with their chips. |
| 7 | 0:32 | Mushaf statistics | chip «الكهف 1» under «السكتات» | click | text: الكهف 1 | 5.0 s | Reader opens on al-Kahf's first page with ayah 1 lit. |
| 8 | 0:37 | Mushaf (al-Kahf) | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 9 | 0:39 | Mushaf statistics | chips under «السجدات» | hover | text: السجدات | 5.0 s |  |
| 10 | 0:44 | Mushaf statistics | «تكرار كل حرف» | click | text: تكرار كل حرف | 2.0 s | Letter + count chips expand. |
| 11 | 0:46 | Mushaf statistics | page | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 5.0 s |  |
| 12 | 0:51 | Mushaf statistics | paragraph «كيف نعدّ: …» | hover | text: كيف نعدّ | 11.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | معدودة من المصحف نفسه | Counted from the Mushaf itself | ከሙስሐፉ ራሱ የተቆጠሩ |
| 0:06–0:13 | «علامات الوقف بأنواعها» | “Waqf signs by type” | «የወቅፍ ምልክቶች በዓይነታቸው» |
| 0:13–0:21 | رسم • اسم • معنى • عدد | Mark • name • meaning • count | ምልክት • ስም • ትርጉም • ብዛት |
| 0:21–0:29 | اللازم • الوصل أولى • الوقف أولى… | Required • joining preferred • stopping preferred… | ግዴታ • ማያያዝ ይሻላል • ማቆም ይሻላል… |
| 0:29–0:37 | «السكتات» ← «الكهف 1» | “Saktat” → “al-Kahf 1” | «ሰክታት» → «አል-ከህፍ 1» |
| 0:37–0:44 | يفتح المصحف على الآية | Opens the Mushaf on the ayah | ሙስሐፉን በአንቀጹ ላይ ይከፍታል |
| 0:44–0:51 | «تكرار كل حرف» | “Frequency of each letter” | «የእያንዳንዱ ፊደል ድግግሞሽ» |
| 0:51–0:57 | «كيف نعدّ» | “How we count” | «እንዴት እንቆጥራለን» |
| 0:57–1:02 | غدًا: التجويد | Tomorrow: tajweed | ነገ፦ ተጅዊድ |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The six waqf rows read «الوقف اللازم», «الوصل أولى», «الوقف الجائز», «الوقف أولى», «تعانق الوقف», «لا تقف» (ms_waqf_*).
- The sajda chips are only shown (they open the reader the same way as the sakta chips).

Code: lib/screens/mushaf_stats_screen.dart (_openAt :83-87, waqf rows :168-183, saktat / sajdat chips :186-191, letter frequency ExpansionTile :193-209, ms_definitions :211, _RefChips :272-285); lib/services/mushaf_stats.dart (WaqfKind :20-30).
