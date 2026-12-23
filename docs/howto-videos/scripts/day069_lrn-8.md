# Day 69 · LRN-8 · إعراب أي آية / Iʿrāb for any other ayah

Amharic title: የማንኛውም አንቀጽ ኢዕራብ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** إعراب الفاتحة والإخلاص مُراجع يدويًا. فماذا عن بقية الآيات؟ لها إعراب أيضًا.
- **English:** Al-Fātiḥa and Al-Ikhlāṣ are checked by hand. What about the other ayat? They have iʿrāb too.
- **Amharic (needs native check):** የአል-ፋቲሓና የአል-ኢኽላስ ኢዕራብ በእጅ ተፈትሿል። ሌሎቹ አንቀጾችስ? እነሱም ኢዕራብ አላቸው።

Sources:
- Al-Baqarah 2:2 — the ayah is shown on screen, not recited; the narration names only the word «ٱلۡكِتَٰبُ» (assets/mushaf/mushaf_layout.json.gz, page 2).
- Word analysis from the Quranic Arabic Corpus and the Quranic Treebank, and the iʿrāb books (assets/quran/corpus/packs/irab_books.json.gz), shown on screen, not read aloud.

## Before recording

- Mushaf home on page 2 (Al-Baqarah 1-5): press Ctrl+G, type 2, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- No card open at the start.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | إعراب الفاتحة والإخلاص مُراجع يدويًا. فماذا عن بقية الآيات؟ لها إعراب أيضًا. | Al-Fātiḥa and Al-Ikhlāṣ are checked by hand. What about the other ayat? They have iʿrāb too. |
| 0:06–0:14 | في الصفحة الثانية اضغط رقم الآية الثانية من البقرة، ثم «إعراب الآية» في أسفل البطاقة. | On page two, tap the number of the second ayah of Al-Baqarah, then “Iʿrāb of the ayah” at the bottom of the card. |
| 0:14–0:21 | في الأعلى الآية، وتحتها سطر يقول: «اضغط على كلمة لترى إعرابها وصرفها». | The ayah is at the top, and below it a line: “Tap a word to see its iʿrāb and morphology”. |
| 0:21–0:29 | اضغط «الكتاب». تحت الكلمات تظهر «علوم الكلمة»، وأولها «الصرف» مفتوحًا. | Tap “al-kitāb”. Under the words, “Word sciences” appears, with “Morphology” open first. |
| 0:29–0:37 | اضغط «الإعراب النحوي (شجرة الإعراب)» لتفتحه: كل جزء من الكلمة وعلاقته بما حوله. | Tap “Syntactic iʿrāb (treebank)” to open it: each part of the word and how it links to the rest. |
| 0:37–0:44 | وكذلك بقية العناوين، مثل «غريب الكلمة» و«القراءات»، حين توجد للكلمة. | The same goes for the other headings, like rare-word meaning and readings, when the word has them. |
| 0:44–0:53 | انزل إلى «إعراب الآية من الكتب»: نصّ كل كتاب كاملًا، واسمه ومؤلفه فوقه. | Scroll to “Iʿrāb from the books”: each book's full text, with its name and author above it. |
| 0:53–0:58 | وتستطيع تحديد النص ونسخه لدفترك. | You can select the text and copy it into your notebook. |
| 0:58–1:02 | وغدًا: بطاقة الآية. | Tomorrow: the Ayah card. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 2 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 2 | ayah-number mark ② of Al-Baqarah | click | fraction: [0.66, 0.48] | 4.0 s |  |
| 3 | 0:10.5 | Ayah card | bottom bar «إعراب الآية» | click | text: إعراب الآية | 1.5 s |  |
| 4 | 0:12.5 | «إعراب الآية — البقرة 2» | app-bar title | wait_for | text: إعراب الآية — البقرة 2 | 1.5 s |  |
| 5 | 0:14 | iʿrāb (corpus mode) | hint «اضغط على كلمة لترى إعرابها وصرفها» | hover | text: اضغط على كلمة لترى إعرابها وصرفها | 7.0 s | The first word chip is selected by default. |
| 6 | 0:21 | iʿrāb (corpus mode) | word chip «ٱلۡكِتَٰبُ» | click | text: ٱلۡكِتَٰبُ | 2.0 s | Uthmani text match may fail; then use the second chip from the right in the dry-run screenshot. |
| 7 | 0:23.5 | iʿrāb (corpus mode) | header «علوم الكلمة» and open «الصرف» | hover | text: علوم الكلمة | 5.5 s |  |
| 8 | 0:29 | iʿrāb (corpus mode) | page | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 1.0 s |  |
| 9 | 0:30.5 | iʿrāb (corpus mode) | collapsed section «الإعراب النحوي (شجرة الإعراب)» | click | text: شجرة الإعراب | 6.5 s |  |
| 10 | 0:37 | iʿrāb (corpus mode) | next collapsed header («غريب الكلمة» or «القراءات», whichever shows) | hover | fraction: [0.5, 0.75] | 7.0 s | Only headings with data appear; open one if present. |
| 11 | 0:44 | iʿrāb (corpus mode) | page | scroll {'direction': 'down', 'clicks': 8} | fraction: [0.5, 0.6] | 1.5 s |  |
| 12 | 0:46 | iʿrāb (corpus mode) | heading «إعراب الآية من الكتب» and the first book's name — author | hover | text: إعراب الآية من الكتب | 7.0 s |  |
| 13 | 0:53 | iʿrāb (corpus mode) | first book's text: drag across one line to select | drag {'to_fraction': [0.25, 0.55], 'seconds': 1.0} | fraction: [0.85, 0.55] | 1.5 s |  |
| 14 | 0:55 | iʿrāb (corpus mode) | keyboard | key `Ctrl+C` |  | 7.0 s | Phone: long-press the text and choose Copy. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل آية لها إعراب | Every ayah has iʿrāb | እያንዳንዱ አንቀጽ ኢዕራብ አለው |
| 0:06–0:14 | رقم الآية ← «إعراب الآية» | Ayah number → “Iʿrāb of the ayah” | የአንቀጹ ቁጥር → «የአንቀጹ ኢዕራብ» |
| 0:14–0:21 | «اضغط على كلمة…» | “Tap a word…” | «ቃል ይንኩ…» |
| 0:21–0:29 | «علوم الكلمة» ← «الصرف» | “Word sciences” → “Morphology” | «የቃል ዕውቀቶች» → «ሰርፍ» |
| 0:29–0:37 | «شجرة الإعراب» | “Treebank” | «የኢዕራብ ዛፍ» |
| 0:37–0:44 | الغريب والقراءات إن وُجدت | Rare words and readings, if any | ብርቅ ቃላትና ቅርኣኣት ካሉ |
| 0:44–0:53 | «إعراب الآية من الكتب» | “Iʿrāb from the books” | «ከመጻሕፍት የተወሰደ ኢዕራብ» |
| 0:53–0:58 | حدّد وانسخ | Select and copy | ይምረጡና ይቅዱ |
| 0:58–1:02 | غدًا: بطاقة الآية | Tomorrow: the Ayah card | ነገ፦ የአንቀጹ ካርድ |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P7 (Medium): the word panel can stay on «···» for good if a corpus file fails to load.

## Windows vs Android

Same on both; select text with a mouse drag on Windows, with a long-press on the phone.

## Changed from the syllabus after checking the code

- Uses Al-Baqarah 2:2 on page 2. The iʿrāb-books text is a heading with full SelectableText blocks, not a collapsible section.
- In this mode the panel shows «الصرف» open and the other sections closed; only sections with data for the word appear.
- Friday check: LRN-P7 (Medium) fix touches WordCorpusPanel._load; re-check the panel.

Code: lib/screens/quran_learning/irab_view_screen.dart (_load: empty curated iʿrāb → MushafLayoutRepository words + irabProse; _corpusFallback ql_irab_tap_word, ChoiceChips, WordCorpusPanel(only: null), ql_iraab_prose + SelectableText); corpus_panels.dart WordCorpusPanel all-sections build (ql_word_sciences; _sarfSection open; _iraabSection, _ghareebSection, _qiraatSection closed); knowledge_surface.dart ayah _actionBar ql_irab_title.
