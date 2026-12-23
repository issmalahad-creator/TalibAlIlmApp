# Day 64 · LRN-3 · الصرف والقراءات / Morphology and variant readings

Amharic title: ሰርፍ እና የንባብ ልዩነቶች (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كيف بُنيت الكلمة؟ وهل قرأها القرّاء بأكثر من وجه؟ الجواب في تبويبين.
- **English:** How is the word built, and do the readers read it in more than one way? Two tabs answer.
- **Amharic (needs native check):** ቃሉ እንዴት ተገነባ? ቃሪኦች ከአንድ በላይ መንገድ አነበቡት? ሁለት ትሮች ይመልሳሉ።

Sources:
- Al-Fātiḥa 1:2, word 1 «ٱلۡحَمۡدُ» and 1:6, word 2 «ٱلصِّرَٰطَ» — named and tapped, not recited (assets/mushaf/mushaf_layout.json.gz, page 1).
- The variant readings of «ٱلصِّرَٰطَ» and their readers are shown on screen, not read aloud (assets/quran/corpus/qiraat.json.gz, source Quranpedia).

## Before recording

- Mushaf home on page 1 (Al-Fatiha): press Ctrl+G, type 1, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- Restart the app before recording so the card opens on «المعنى» (the video then shows the tab memory).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كيف بُنيت الكلمة؟ وهل قرأها القرّاء بأكثر من وجه؟ الجواب في تبويبين. | How is the word built, and do the readers read it in more than one way? Two tabs answer. |
| 0:06–0:13 | اضغط «الحمد»، ثم «الصرف». يظهر نوع الكلمة، وعلامتها، وسماتها، وجذرها، ومادّتها. | Tap “al-ḥamdu”, then “Morphology”. You see the word type, its case, features, root and lemma. |
| 0:13–0:21 | وتحتها نطقها بالحروف اللاتينية، ثم «بنية الكلمة»: كل جزء في سطر، مثل «أل» التعريف والاسم. | Below, its pronunciation in Latin letters, then “Word structure”: each part on a line, like the article and the noun. |
| 0:21–0:28 | اضغط عنوان «الصرف» فيُطوى القسم، واضغطه مرة أخرى فيُفتح. | Tap the “Morphology” heading and the section folds; tap it again and it opens. |
| 0:28–0:36 | الآن اضغط «القراءات». هذه الكلمة لا خلاف فيها، فيقول التطبيق ذلك بوضوح. | Now tap “Qirāʾāt”. There's no variant for this word, and the app says so plainly. |
| 0:36–0:44 | أغلق البطاقة، واضغط كلمة «الصراط» في الآية السادسة. | Close the card, and tap the word “aṣ-ṣirāṭ” in ayah six. |
| 0:44–0:52 | انظر: فتحت البطاقة مباشرة على «القراءات»، لأن التطبيق يتذكّر آخر تبويب استخدمته. | Look: the card opened straight on “Qirāʾāt”, because the app remembers the last tab you used. |
| 0:52–0:58 | هنا كل وجه في سطر، وتحته «الرواة» الذين قرؤوا به، ومصدره في الأسفل. | Here each reading is on a line, with the readers who read it, and the source at the bottom. |
| 0:58–1:02 | وغدًا: النحو والإعراب. | Tomorrow: grammar and iʿrāb. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 1 | word «ٱلۡحَمۡدُ» | click | fraction: [0.66, 0.44] | 2.0 s |  |
| 3 | 0:08.5 | Word card | chip «الصرف» | click | text: الصرف | 4.0 s |  |
| 4 | 0:13 | Word card › «الصرف» | label «بنية الكلمة» | hover | text: بنية الكلمة | 7.5 s | Rows above: «نوع الكلمة: اسم», «العلامة الإعرابية: مرفوع», «السمات: مذكر», «الجذر: حمد», «المادّة: حَمْد», then «al-ḥamdu». No «الوزن» row for this word. |
| 5 | 0:21 | Word card › «الصرف» | section header «الصرف» (inside the panel, with ⌃) | click | fraction: [0.5, 0.62] | 3.0 s | Not the chip: the panel header below the chips. Measure in the dry run. |
| 6 | 0:24.5 | Word card › «الصرف» | section header «الصرف» again | click | fraction: [0.5, 0.62] | 3.5 s |  |
| 7 | 0:28 | Word card | chip «القراءات» | click | text: القراءات | 1.5 s |  |
| 8 | 0:30 | Word card › «القراءات» | line «لا خلاف في القراءات مسجَّل لهذه الكلمة…» | wait_for | text: لا خلاف في القراءات | 6.0 s |  |
| 9 | 0:36 | Word card | page area above the card | click | fraction: [0.5, 0.14] | 2.0 s |  |
| 10 | 0:39 | Mushaf, page 1 | word «ٱلصِّرَٰطَ» (ayah 6) | click | fraction: [0.7, 0.55] | 2.0 s |  |
| 11 | 0:44 | Word card › «القراءات» | chip «القراءات» already selected | hover | text: القراءات | 8.0 s |  |
| 12 | 0:52 | Word card › «القراءات» | first reading line and its «الرواة: …» line | hover | text: الرواة | 3.0 s | Three readings: «السراط (بالسين)», «الصراط (اشمام الصاد زاياً)», «الصراط (بالصاد)». |
| 13 | 0:55 | Word card › «القراءات» | card body | scroll {'direction': 'down', 'clicks': 2} | fraction: [0.5, 0.74] | 7.0 s | Show the Quranpedia source line at the bottom. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | بنية الكلمة ووجوه قراءتها | How a word is built and read | የቃሉ አወቃቀርና አነባበብ |
| 0:06–0:13 | «الصرف»: النوع، العلامة، الجذر… | “Morphology”: type, case, root… | «ሰርፍ»፦ ዓይነት፣ ምልክት፣ ሥር… |
| 0:13–0:21 | «بنية الكلمة»: جزءًا جزءًا | “Word structure”: part by part | «የቃል አወቃቀር»፦ ክፍል በክፍል |
| 0:21–0:28 | اضغط العنوان: يُطوى ويُفتح | Tap the heading: fold and open | ርዕሱን ይንኩ፦ ይታጠፋል፣ ይከፈታል |
| 0:28–0:36 | «القراءات»: لا خلاف مسجّل | “Qirāʾāt”: no variant recorded | «ቅርኣኣት»፦ የተመዘገበ ልዩነት የለም |
| 0:36–0:44 | اضغط «الصراط» (الآية 6) | Tap “aṣ-ṣirāṭ” (ayah 6) | «አስ-ሲራጥ»ን ይንኩ (አንቀጽ 6) |
| 0:44–0:52 | يتذكّر آخر تبويب | It remembers your last tab | የመጨረሻውን ትር ያስታውሳል |
| 0:52–0:58 | كل وجه مع «الرواة» | Each reading with its readers | እያንዳንዱ ንባብ ከአንባቢዎቹ ጋር |
| 0:58–1:02 | غدًا: النحو والإعراب | Tomorrow: grammar and iʿrāb | ነገ፦ ሰዋሰውና ኢዕራብ |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P7 (Medium): the morphology and readings panels can stay on «···» for good if a corpus file fails to load.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Second word is «ٱلصِّرَٰطَ» (1:6), which has recorded variants; «الحمد» has none, so the video shows both cases.
- «الوزن» is shown only when the corpus has a pattern; «الحمد» has none, so the row is absent.
- Friday check: LRN-P7 (Medium) — if a fix adds an error/retry line, re-check these two tabs.

Code: lib/screens/quran_learning/corpus_panels.dart (_sarfSection: ql_word_type, ql_sign, ql_features, ql_root, ql_lemma, ql_pattern, phonetic, ql_word_structure, _CorpusSection open + tap to fold; _qiraatSection ql_readers, _srcQuranpedia; only-tab empty line wp_no_qiraat); knowledge_surface.dart static _lastTab; assets/quran/corpus/morphology.json.gz (1:2), qiraat.json.gz (1:6 «الصِّرَاطَ»).
