# Day 63 · LRN-2 · المعنى والجذر / The Meaning tab and the root

Amharic title: የትርጉም ትር እና ሥሩ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** لكل كلمة معنى وجذر، وتستطيع أن تتبع الجذر في القرآن كله.
- **English:** Every word has a meaning and a root, and you can follow the root through the whole Quran.
- **Amharic (needs native check):** እያንዳንዱ ቃል ትርጉምና ሥር አለው፤ ሥሩን በመላው ቁርኣን መከተል ይችላሉ።

Sources:
- Al-Fātiḥa 1:2, word 3 «رَبِّ» — named and tapped, not recited (assets/mushaf/mushaf_layout.json.gz, page 1).
- The rare-word gloss and the English corpus meaning are shown on screen, not read aloud (assets/quran/corpus/meanings.json.gz, morphology.json.gz).

## Before recording

- Mushaf home on page 1 (Al-Fatiha): press Ctrl+G, type 1, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- The word card should open on «المعنى» (restart the app first, or tap «المعنى» in the video as scripted).
- For reference: the root «ربب» appears in about 871 ayat in the bundled morphology, so its list is long. The chip reads «الجذر: ربب · ورد في N آية».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | لكل كلمة معنى وجذر، وتستطيع أن تتبع الجذر في القرآن كله. | Every word has a meaning and a root, and you can follow the root through the whole Quran. |
| 0:06–0:13 | اضغط كلمة «ربّ» في الفاتحة، ثم اختر «المعنى» إن لم يكن مفتوحًا. | Tap the word “rabb” in Al-Fātiḥa, then choose “Meaning” if it isn't open. |
| 0:13–0:21 | في الأعلى معنى الكلمة من كتب غريب القرآن، وفوق كل معنى اسم كتابه. | At the top is the word's meaning from the books on rare Quranic words, each under its book's name. |
| 0:21–0:29 | وتحته «معنى الكلمة في المدوّنة القرآنية»، بالإنجليزية مع النطق، ومصدره تحته. | Below it, “Word meaning in the Quranic Arabic Corpus”, in English with the pronunciation, and its source. |
| 0:29–0:37 | ثم زر «الجذر»، وبجانبه عدد الآيات التي ورد فيها هذا الجذر. | Then the “Root” button, with the number of ayat this root appears in. |
| 0:37–0:45 | اضغط الزر، فتنفتح قائمة بكل هذه الآيات، كل آية بنصها واسم سورتها. | Tap it, and a list of all those ayat opens, each with its text and surah. |
| 0:45–0:53 | اضغط أي آية في القائمة، فتنفتح صفحة «دراسة الآية» لها. | Tap any ayah in the list and its Ayah Study page opens. |
| 0:53–0:58 | للرجوع اضغط «رجوع»، ثم أغلق القائمة، فتعود إلى البطاقة. | To go back, press Back, then close the list, and you're on the card again. |
| 0:58–1:02 | وغدًا: الصرف والقراءات. | Tomorrow: morphology and variant readings. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 1 | word «رَبِّ» (ayah 2, third word) | click | fraction: [0.42, 0.44] | 2.0 s |  |
| 3 | 0:09 | Word card | chip «المعنى» | click | text: المعنى | 3.5 s | Harmless if it is already selected. |
| 4 | 0:13 | Word card › «المعنى» | first book name above the rare-word gloss | hover | text: غريب | 7.5 s | E.g. «السراج في بيان غريب القرآن»; any book label is fine. |
| 5 | 0:21 | Word card › «المعنى» | label «معنى الكلمة في المدوّنة القرآنية (بالإنجليزية)» | hover | text: معنى الكلمة في المدوّنة القرآنية | 7.5 s | Line below: «the Lord  ·  rabbi», then the QAC source line. |
| 6 | 0:29 | Word card › «المعنى» | card body | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.74] | 1.5 s | Bring the root chip into view. |
| 7 | 0:31 | Word card › «المعنى» | chip «الجذر: ربب · ورد في … آية» | hover | text: الجذر: | 5.5 s |  |
| 8 | 0:37 | Word card › «المعنى» | chip «الجذر: ربب …» | click | text: الجذر: | 1.5 s |  |
| 9 | 0:38.5 | Sheet «الجذر «ربب» في القرآن — … آية» | sheet title | wait_for | text: في القرآن — | 2.0 s |  |
| 10 | 0:41 | Root sheet | ayah list | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.7] | 3.5 s |  |
| 11 | 0:45 | Root sheet | an ayah row in the middle of the list | click | fraction: [0.5, 0.6] | 2.0 s |  |
| 12 | 0:47 | Ayah Study «(surah) • (ayah)» | chip «تفسير وترجمة» | wait_for | text: تفسير وترجمة | 6.0 s |  |
| 13 | 0:53 | Ayah Study | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 14 | 0:55 | Root sheet | page area above the sheet | click | fraction: [0.5, 0.14] | 1.0 s | Closes only the root sheet; the word card stays. |
| 15 | 0:56.5 | Word card › «المعنى» | root chip again | wait_for | text: الجذر: | 5.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | معنى وجذر لكل كلمة | A meaning and a root for every word | ለእያንዳንዱ ቃል ትርጉምና ሥር |
| 0:06–0:13 | اضغط «ربّ» ← «المعنى» | Tap “rabb” → “Meaning” | «ረብ»ን ይንኩ → «ትርጉም» |
| 0:13–0:21 | من كتب غريب القرآن | From the books on rare words | ከብርቅ ቃላት መጻሕፍት |
| 0:21–0:29 | المعنى في المدوّنة القرآنية | Meaning in the Quranic Arabic Corpus | ትርጉም በቁርኣን ኮርፐስ |
| 0:29–0:37 | «الجذر: ربب · ورد في … آية» | “Root: r-b-b · in … ayat” | «ሥር፦ ረ-በ-በ · በ… አንቀጾች» |
| 0:37–0:45 | كل الآيات التي فيها الجذر | Every ayah with this root | ሥሩ ያለባቸው አንቀጾች ሁሉ |
| 0:45–0:53 | اضغط آية ← «دراسة الآية» | Tap an ayah → Ayah Study | አንቀጽ ይንኩ → የአንቀጽ ጥናት |
| 0:53–0:58 | «رجوع» ثم أغلق القائمة | Back, then close the list | «ተመለስ»፣ ከዚያ ዝርዝሩን ይዝጉ |
| 0:58–1:02 | غدًا: الصرف والقراءات | Tomorrow: morphology and readings | ነገ፦ ሰርፍና ቅርኣኣት |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P7 (Medium): the meaning panel can stay on «···» for good if a corpus file fails to load.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Uses «رَبِّ» instead of «الحمد»: it has a gloss from the rare-word books, which «الحمد» lacks in ayah 2.
- Labels checked: «معنى الكلمة في المدوّنة القرآنية (بالإنجليزية)», chip «الجذر: ربب · ورد في N آية», sheet title «الجذر «ربب» في القرآن — N آية».
- Friday check: LRN-P7 (Medium) — if a fix adds a retry line, re-check that the meaning panel still looks the same.

Code: lib/screens/quran_learning/corpus_panels.dart (WordCorpusPanel._meaningSection: _bookLabel + gloss, wp_corpus_meaning, translation · phonetic, _srcQac; _RootLine ActionChip wp_root_count; _RootAyatSheet wp_root_title, ListTile → AyahStudyScreen); lib/repositories/quran_corpus_repository.dart ayatWithRoot; assets/quran/corpus/meanings.json.gz (1:2 السراج gloss for «رَبِّ»).
