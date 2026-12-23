# Day 147 · WSH-27 · أسماء الله الحسنى / The Beautiful Names of Allah

Amharic title: መልካም የአላህ ስሞች (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تسعة وتسعون اسمًا، ومع كل اسم دليله.
- **English:** Ninety-nine names, each with its proof.
- **Amharic (needs native check):** ዘጠና ዘጠኝ ስሞች፣ እያንዳንዱ ከማስረጃው ጋር።

Sources:
- List, notes and sources: the app's assets/asma/asma_husna.json, from Ibn Uthaymeen, «القواعد المثلى في صفات الله وأسمائه الحسنى» (shown on screen with its pages). No ayah or hadith is read aloud or captioned; the video only opens «الأحد» (ayah shown) and «الحكم» (hadith shown, Abu Dawud, graded sahih by al-Albani in Sahih al-Jami' 1845, per the app's data).

## Before recording

- Arabic UI, Mushaf home. «أسماء الله الحسنى» opens from the menu search («أسماء الله»); all bundled, no internet needed.
- Fresh open: «من كتاب الله (81)» expanded, «من سنة رسول الله ﷺ (18)» folded.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تسعة وتسعون اسمًا، ومع كل اسم دليله. | Ninety-nine names, each with its proof. |
| 0:06–0:13 | افتح «أسماء الله الحسنى» من القائمة. في الأعلى بطاقة: جمعها ابن عثيمين من الكتاب والسنة. | Open the Beautiful Names from the menu. At the top, a card: Ibn Uthaymeen gathered them from the Quran and Sunnah. |
| 0:13–0:21 | في البطاقة كلامه في طريقة جمعها بنصّه، واسم كتابه وصفحاته. | The card gives his own words on how he gathered them, with his book's name and pages. |
| 0:21–0:29 | القسم الأول «من كتاب الله»، واحد وثمانون اسمًا، مفتوح. اضغط اسمًا، مثل «الأحد». | The first section, from the Book of Allah, eighty-one names, is open. Tap a name, such as al-Ahad. |
| 0:29–0:37 | تظهر الآية التي جاء فيها الاسم بخط المصحف، وتحتها اسم السورة ورقم الآية. | The ayah where the name appears shows in Mushaf script, with the surah and ayah number below. |
| 0:37–0:44 | وزر النسخ بجانب الاسم ينسخه مع دليله ومصدره، ويتحول إلى علامة خضراء لحظة. | The copy button beside the name copies it with its proof and source, and turns into a green tick for a moment. |
| 0:44–0:55 | ثم «من سنة رسول الله ﷺ»، ثمانية عشر اسمًا. افتح اسمًا: الحديث، ومصدره، وحكم الألباني، والمصدر كما ذكره ابن عثيمين. | Then from the Sunnah, eighteen names. Open one: the hadith, its source, al-Albani's grade, and the source as Ibn Uthaymeen gave it. |
| 0:55–1:02 | غدًا: بدء مُحرّك الحياة. | Tomorrow: starting the Life Engine. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08 | Side menu › search | search box | type `أسماء الله` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 5 | 0:09 | Side menu › search | result «أسماء الله الحسنى» | click | text: أسماء الله الحسنى | 1.5 s | Menu closes; «أسماء الله الحسنى» opens. |
| 6 | 0:11 | Names of Allah «أسماء الله الحسنى» | intro card «تسعة وتسعون اسمًا جمعها ابن عثيمين من الكتاب والسنة» | hover | text: تسعة وتسعون اسمًا | 5.0 s |  |
| 7 | 0:16.5 | Names of Allah | source line «— القواعد المثلى …» at the card's foot | hover | text: القواعد المثلى | 4.5 s |  |
| 8 | 0:21.5 | Names of Allah | group header «من كتاب الله (81)» | hover | text: من كتاب الله | 3.0 s |  |
| 9 | 0:25 | Names of Allah | name tile «الأحد» (number ٢) | click | text: الأحد | 4.0 s | Tap the name, not its copy icon. |
| 10 | 0:29.5 | Names of Allah › «الأحد» | ayah in Mushaf script and «[الإخلاص ١]»-style line | hover | fraction: [0.5, 0.62] | 7.0 s | Shown, not read aloud. |
| 11 | 0:37.5 | Names of Allah | copy icon «انسخ مع المصدر» on the «الأحد» tile | click | name: انسخ مع المصدر | 5.0 s | The first copy icon is on «الله» (number ١); use the second one, on «الأحد», or confirm by position in the dry run. |
| 12 | 0:43 | Names of Allah | list back up to the group header | scroll {'direction': 'up', 'clicks': 3} | fraction: [0.5, 0.6] | 0.5 s |  |
| 13 | 0:44 | Names of Allah | group header «من كتاب الله (81)» (folds it) | click | text: من كتاب الله | 1.0 s |  |
| 14 | 0:45.5 | Names of Allah | group header «من سنة رسول الله ﷺ (18)» (opens it) | click | text: من سنة رسول الله | 1.5 s |  |
| 15 | 0:47.5 | Names of Allah | name tile «الحكم» | click | text: الحكم | 1.5 s | Third name of the Sunnah group. |
| 16 | 0:49.5 | Names of Allah › «الحكم» | hadith «…», «[citation] · حكم الألباني: صحيح (صحيح الجامع ١٨٤٥)», «المصدر كما ذكره ابن عثيمين: أبو داود.» | hover | text: حكم الألباني | 12.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ٩٩ اسمًا، لكل اسم دليله | 99 names, each with its proof | 99 ስሞች፣ እያንዳንዱ ከማስረጃው ጋር |
| 0:06–0:13 | جمعها ابن عثيمين | Gathered by Ibn Uthaymeen | በኢብኑ ዑሰይሚን የተሰበሰቡ |
| 0:13–0:21 | بنصّه • الكتاب والصفحات | His own words • book and pages | በራሱ ቃል • መጽሐፍና ገጾች |
| 0:21–0:29 | «من كتاب الله (81)» ← «الأحد» | “From the Book of Allah (81)” → al-Ahad | «ከአላህ መጽሐፍ (81)» → አል-አሐድ |
| 0:29–0:37 | الآية • [السورة والآية] | The ayah • [surah and ayah] | አንቀጹ • [ሱራና አንቀጽ] |
| 0:37–0:44 | انسخ مع المصدر ← ✓ | Copy with source → ✓ | ከምንጩ ጋር ቅዳ → ✓ |
| 0:44–0:55 | «من سنة رسول الله ﷺ (18)»: الحديث • الحكم | “From the Sunnah (18)”: hadith • grade | «ከሱና (18)»፦ ሐዲስ • ደረጃ |
| 0:55–1:02 | غدًا: مُحرّك الحياة | Tomorrow: the Life Engine | ነገ፦ የሕይወት ሞተር |

## Known bugs on this screen (FIX_PLAN.md)

- Name tiles raised a Flutter error when opened — fixed on master (PR #23).
- The copy confirmation bar covered the list — replaced by a tick on the button (PR #26, merged).

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Names are in alphabetical order; «الأحد» (no. 2) is used instead of «الرحمن» (no. 30, further down).
- The copy icon sits where the tile's expand arrow would be; it confirms with a green tick (PR #26), no snackbar.
- The Sunnah names show «حكم الألباني: <grade> (<work> <n>)» and «المصدر كما ذكره ابن عثيمين: …».
- The intro's two quotes are shown, not read aloud.

Code: lib/screens/asma_husna_screen.dart (_Intro asma_intro_title + noteWeak/noteCount + sourceLine, _Group initiallyExpanded quran, asma_from_quran/asma_from_sunnah, _NameTile ayah + [surah ayah], hadith + _gradeLine asma_albani_grade, asma_source_label, CopySourceButton trailing); assets/asma/asma_husna.json (81 + 18 names).
