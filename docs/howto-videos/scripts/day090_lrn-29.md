# Day 90 · LRN-29 · من الآية إلى التشجير / From an ayah to its place in the tree

Amharic title: ከአያ ወደ ዛፉ ቦታው (needs native check)

Length: about 56 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أي آية تقرؤها لها مقطع في السورة. وصلة واحدة تأخذك إليه.
- **English:** Every ayah you read sits in a section of its surah. One chip takes you there.
- **Amharic (needs native check):** የሚያነቡት እያንዳንዱ አያ በሱራው ውስጥ ክፍል አለው። አንድ ቺፕ ወደዚያ ይወስድዎታል።

## Before recording

- Mushaf home on page 1 (Al-Fatiha): Ctrl+G, type 1, Enter. Bars showing, Arabic UI.
- The ayah-number mark ② sits at the left end of line 2 (fraction about [0.24, 0.44] in the 540×960 window, as in part 03); measure it in the dry run.
- Al-Fatiha's tree has one branch and one leaf (1–7, topic «الرحمن»), so the chip reads «تشجير السور · 1–7 · الرحمن».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | أي آية تقرؤها لها مقطع في السورة. وصلة واحدة تأخذك إليه. | Every ayah you read sits in a section of its surah. One chip takes you there. |
| 0:06–0:13 | في المصحف اضغط رقم الآية، هنا الآية الثانية من الفاتحة، فتظهر بطاقة الآية. | In the mushaf press the ayah number, here Al-Fatiha's second ayah, and the ayah card appears. |
| 0:13–0:21 | في البطاقة شريحة تبدأ بـ«تشجير السور»، ومعها مدى المقطع وموضوعه. | On the card is a chip starting with “Surah trees”, with the section's range and topic. |
| 0:21–0:29 | اضغطها. تُفتح شجرة السورة نفسها، وتصعد بطاقة المقطع الذي فيه آيتك وحدها. | Press it. The surah's own tree opens, and the card of the section holding your ayah rises by itself. |
| 0:29–0:37 | اقرأ المقطع كما تعلّمت أمس، ثم أغلق البطاقة لترى مكانه في الشجرة. | Read the section as you learned yesterday, then close the card to see its place in the tree. |
| 0:37–0:44 | سهم الرجوع يعيدك إلى المصحف، وبطاقة الآية ما زالت مفتوحة. | The back arrow returns you to the mushaf, with the ayah card still open. |
| 0:44–0:50 | هكذا تقرأ كل آية في ضوء مقطعها. | This way you read every ayah in the light of its section. |
| 0:50–0:56 | غدًا: «عن المصادر»، من أين جاء كل نص. | Tomorrow: “About the sources”, where every text comes from. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:07 | Mushaf page 1 | ayah-number mark ② (end of ayah 2) | click | fraction: [0.24, 0.44] | 3.0 s | Ayah card slides up; wait for its spinner. |
| 3 | 0:13 | Mushaf › ayah card | card content | scroll {'direction': 'down', 'clicks': 1} | fraction: [0.5, 0.74] | 1.5 s | Only if the chip is below the visible part of the card. |
| 4 | 0:15 | Mushaf › ayah card | chip «تشجير السور · 1–7 · الرحمن» | hover | text: تشجير السور · | 6.0 s |  |
| 5 | 0:21 | Mushaf › ayah card | chip «تشجير السور · 1–7 · الرحمن» | click | text: تشجير السور · | 4.0 s | Tree opens; after it is drawn the chain sheet for 1–7 opens by itself. |
| 6 | 0:25 | Surah tree «تشجير السور · الفاتحة» › chain sheet | title «الفاتحة · الآيات 1–7» | wait_for | text: الفاتحة · الآيات | 4.0 s |  |
| 7 | 0:29 | Surah tree › chain sheet | sheet content | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.7] | 3.0 s |  |
| 8 | 0:32 | Surah tree › chain sheet | sheet content | scroll {'direction': 'up', 'clicks': 3} | fraction: [0.5, 0.7] | 2.0 s |  |
| 9 | 0:34.5 | Surah tree › chain sheet | dimmed area above the sheet | click | fraction: [0.5, 0.12] | 2.5 s | Sheet closes; the tree with its one branch and leaf shows. |
| 10 | 0:38.5 | Surah tree «تشجير السور · الفاتحة» | back arrow (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 3.0 s | Back on the Mushaf with the ayah card still open. |
| 11 | 0:44 | Mushaf › ayah card | (hold) | wait |  | 12.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | من الآية إلى مقطعها | From an ayah to its section | ከአያ ወደ ክፍሉ |
| 0:06–0:13 | اضغط رقم الآية | Press the ayah number | የአያውን ቁጥር ይጫኑ |
| 0:13–0:21 | شريحة «تشجير السور» | The “Surah trees” chip | የ«የሱራ ዛፎች» ቺፕ |
| 0:21–0:29 | تُفتح الشجرة ومقطع آيتك | The tree opens on your ayah's section | ዛፉ በአያዎ ክፍል ይከፈታል |
| 0:29–0:37 | أغلق البطاقة: الشجرة خلفها | Close the card: the tree is behind | ካርዱን ይዝጉ፦ ዛፉ ከኋላው ነው |
| 0:37–0:44 | الرجوع إلى بطاقة الآية | Back to the ayah card | ወደ አያው ካርድ መመለስ |
| 0:44–0:50 | كل آية في ضوء مقطعها | Every ayah in its section's light | እያንዳንዱ አያ በክፍሉ ብርሃን |
| 0:50–0:56 | غدًا: عن المصادر | Tomorrow: about the sources | ነገ፦ ስለ ምንጮቹ |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Demo ayah is Al-Fatiha 2 on page 1, so the chip reads «تشجير السور · 1–7 · الرحمن».
- The chip sits on the ayah card under the fiqh chips (knowledge_surface.dart), above the learning question and tabs.

Code: lib/screens/quran_learning/knowledge_surface.dart:778 (SurahTreeAyahLink on the ayah card); lib/screens/knowledge/surah_tree_screen.dart (SurahTreeAyahLink label feat_surah_tree · range · topic, SurahTreeScreen(openAyah) → _load → locate → _openSpan); assets/knowledge_trees/surahs.json (surah 1).
