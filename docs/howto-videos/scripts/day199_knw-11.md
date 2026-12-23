# Day 199 · KNW-11 · الكلمات المتكررة والقواعد / Arabic stages 3–4: Quran's frequent words and basic grammar

Amharic title: ተደጋጋሚ ቃላትና ሰዋስው (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أكثر كلمات القرآن تكرارًا، وأساس القواعد، في مرحلتين.
- **English:** The Quran's most frequent words and the basics of grammar, in two stages.
- **Amharic (needs native check):** በቁርኣን በብዛት የሚደጋገሙ ቃላትና የሰዋስው መሠረት፣ በሁለት ደረጃዎች።

## Before recording

- Windows, 540×960. «منهج تعلم العربية» open; stages 3 and 4 have nothing learned.
- Marks cannot be undone: the video marks «فِي» and «الاسم والفعل والحرف».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | أكثر كلمات القرآن تكرارًا، وأساس القواعد، في مرحلتين. | The Quran's most frequent words and the basics of grammar, in two stages. |
| 0:06–0:13 | اضغط «المرحلة ٣: أكثر كلمات القرآن تكرارًا». | Press Stage 3: the Quran's most frequent words. |
| 0:13–0:21 | تحت العدّاد تنبيه: كلما حفظت من هذه الكلمات فهمت أكثر مما تقرأ. | Under the counter a note: the more of these words you learn, the more of what you read you understand. |
| 0:21–0:29 | الكلمات في ثلاث مجموعات حسب تكرارها، وكل كلمة بمعناها بالإنجليزية. | The words come in three groups by frequency, each word with its English meaning. |
| 0:29–0:36 | اضغط كلمة تعرفها، مثل «فِي»: تخضرّ وتُحسب لك. | Press a word you know, such as fi: it turns green and counts for you. |
| 0:36–0:44 | ارجع، وافتح «المرحلة ٤: القواعد الأساسية»: الاسم والفعل والحرف، والمذكر والمؤنث، وغيرها. | Go back and open Stage 4: basic grammar: noun, verb and particle, masculine and feminine, and more. |
| 0:44–0:53 | لكل قاعدة شرح بالإنجليزية ومثال بالعربية. اضغط البطاقة لتعلّم عليها. | Each rule has an English explanation and an Arabic example. Press the card to mark it. |
| 0:53–1:00 | غدًا: «فهم لغة القرآن». | Tomorrow: understanding Quranic text. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | «منهج تعلم العربية» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | «منهج تعلم العربية» | card «المرحلة ٣: أكثر كلمات القرآن تكرارًا» | click | text: المرحلة ٣: أكثر كلمات القرآن تكرارًا | 2.0 s |  |
| 3 | 0:09.5 | «المرحلة ٣: أكثر كلمات القرآن تكرارًا» | counter «0 من 60» | hover | text: من 60 | 3.5 s |  |
| 4 | 0:13.5 | «المرحلة ٣…» | note «أول ١٠٠ كلمة الأكثر تكرارًا…» | hover | text: أول ١٠٠ كلمة | 7.0 s |  |
| 5 | 0:21 | «المرحلة ٣…» | group «الأكثر تكرارًا (المستوى ١)» | hover | text: الأكثر تكرارًا (المستوى ١) | 2.5 s |  |
| 6 | 0:24 | «المرحلة ٣…» | scroll down | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 2.0 s |  |
| 7 | 0:26.5 | «المرحلة ٣…» | group «مهمة (المستوى ٣)» | hover | text: مهمة (المستوى ٣) | 1.0 s |  |
| 8 | 0:27.5 | «المرحلة ٣…» | scroll back up | scroll {'direction': 'up', 'clicks': 5} | fraction: [0.5, 0.6] | 1.5 s |  |
| 9 | 0:29.5 | «المرحلة ٣…» | word chip «فِي» (in) | click | text: فِي | 2.5 s | Only one chip contains «فِي»; it turns green. |
| 10 | 0:32.5 | «المرحلة ٣…» | counter «1 من 60» | hover | text: من 60 | 3.0 s |  |
| 11 | 0:36 | «المرحلة ٣…» | back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 12 | 0:38.5 | «منهج تعلم العربية» | card «المرحلة ٤: القواعد الأساسية» | click | text: المرحلة ٤: القواعد الأساسية | 2.0 s |  |
| 13 | 0:41 | «المرحلة ٤: القواعد الأساسية» | card «الاسم والفعل والحرف (Noun, Verb, and Particle)» | hover | text: الاسم والفعل والحرف | 3.0 s |  |
| 14 | 0:44.5 | «المرحلة ٤: القواعد الأساسية» | example box «كِتَاب (اسم) — كَتَبَ (فعل) — فِي (حرف)» | hover | text: كِتَاب (اسم) | 3.5 s |  |
| 15 | 0:48.5 | «المرحلة ٤: القواعد الأساسية» | card «الاسم والفعل والحرف» | click | text: الاسم والفعل والحرف | 4.5 s | The check icon at the card's top corner turns green. |
| 16 | 0:53.5 | «المرحلة ٤: القواعد الأساسية» | (hold) | wait |  | 6.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الكلمات المتكررة والقواعد | Frequent words and grammar | ተደጋጋሚ ቃላትና ሰዋስው |
| 0:06–0:13 | «المرحلة ٣» | Stage 3 | ደረጃ 3 |
| 0:13–0:21 | كلما حفظت أكثر فهمت أكثر | Learn more, understand more | ብዙ በተማሩ ቁጥር የበለጠ ይረዳሉ |
| 0:21–0:29 | ثلاث مجموعات • المعنى بالإنجليزية | Three groups • English meaning | ሦስት ቡድኖች • የእንግሊዝኛ ትርጉም |
| 0:29–0:36 | اضغط «فِي» ← أخضر | Press fi → green | «ፊ» ይጫኑ → አረንጓዴ |
| 0:36–0:44 | «المرحلة ٤: القواعد الأساسية» | Stage 4: basic grammar | ደረጃ 4፦ መሠረታዊ ሰዋስው |
| 0:44–0:53 | شرح • مثال • اضغط للتعليم | Explanation • example • press to mark | ማብራሪያ • ምሳሌ • ለምልክት ይጫኑ |
| 0:53–1:00 | غدًا: فهم لغة القرآن | Tomorrow: Quranic text | ነገ፦ የቁርኣን ቋንቋ መረዳት |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P15 (Low): the note speaks of «أول ١٠٠ كلمة» but the list has 60 words.
- KNW-P7 (Medium): marks cannot be undone.
- KNW-P8 (Medium): tier labels, the note and the counters are Arabic in every language.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The narration avoids the «100 words» figure in the note, since the list holds 60 (KNW-P15).
- Friday check: KNW-P7 / KNW-P8 (Medium) — re-check the tap-to-mark and the labels if either is fixed.

Code: lib/screens/arabic_vocabulary_lesson_screen.dart:10-14 (tier labels), :46-50 (_toggle), :60-88 (title, counter, note, tiers), :92-120 (_WordChip); lib/screens/arabic_grammar_lesson_screen.dart:39 (_toggle), :50-103 (card, check icon, example box); lib/data/arabic_curriculum.dart:92-160 (60 words), :225-296 (grammar concepts).
