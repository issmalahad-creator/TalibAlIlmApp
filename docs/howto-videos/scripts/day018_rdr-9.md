# Day 18 · RDR-9 · اضغط على كلمة / Tap a word

Amharic title: ቃል ይንኩ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اضغط أي كلمة في المصحف لتعرف معناها وصرفها وإعرابها.
- **English:** Tap any word in the Mushaf to learn its meaning, morphology and grammar.
- **Amharic (needs native check):** ትርጉሙን፣ የቃሉን አወቃቀር እና ሰዋስዉን ለማወቅ በሙስሐፉ ውስጥ ማንኛውንም ቃል ይንኩ።

## Before recording

- Mushaf home in Arabic on page 1 (al-Fatiha: large, well-spaced words), bars showing, tajweed mode off.
- In the dry run pick one word whose «النحو والإعراب» tab shows «التفاصيل» (e.g. a word of «الحمد لله رب العالمين») and note its window position; replace the fraction below with it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اضغط أي كلمة في المصحف لتعرف معناها وصرفها وإعرابها. | Tap any word in the Mushaf to learn its meaning, morphology and grammar. |
| 0:06–0:14 | اضغط كلمة: تتلوّن، ويظهر فوقها سطر صغير بنوعها ووزنها وجذرها. | Tap a word: it lights up, and a small line above it gives its type, pattern and root. |
| 0:14–0:22 | وتصعد بطاقة فيها الكلمة بخط المصحف، والسورة والآية، وترتيب الكلمة في الآية. | A card rises with the word in Mushaf script, the surah and ayah, and the word's place in the ayah. |
| 0:22–0:31 | وتحتها أربعة أزرار: «المعنى»، و«الصرف»، و«النحو والإعراب»، و«القراءات». اضغط كل واحد لترى علمه. | Under it are four buttons: Meaning, Morphology, Grammar, and Readings. Tap each to see its science. |
| 0:31–0:39 | في «النحو والإعراب»: العلامة الإعرابية وسبب الإعراب. واضغط «التفاصيل» لترى الجذر والوزن وعلاقات الكلمة. | In Grammar: the case sign and why. Tap “Details” for the root, the pattern and the word's relations. |
| 0:39–0:46 | اسحب البطاقة إلى الأعلى أو الأسفل لتغيّر حجمها. | Drag the card up or down to resize it. |
| 0:46–0:54 | وفي أسفلها «تعلّم هذا» يفتح الدرس، و«الإعراب التفاعلي» يفتح إعراب الآية على هذه الكلمة. | At the bottom, “Learn this” opens the lesson, and “Interactive iʿrāb” opens the ayah's grammar on this word. |
| 0:54–1:00 | أغلق البطاقة فيزول التلوين. غدًا: اضغط على رقم الآية. | Close the card and the highlight clears. Tomorrow: tap the ayah number. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home), page 1 | a word of ayah 2 (chosen in the dry run) | click | fraction: [0.62, 0.52] | 1.5 s | The word is highlighted and its ṣarf line shows above it. |
| 3 | 0:08 | Word card | ṣarf line above the word | hover | fraction: [0.62, 0.47] | 5.0 s | The card rises over the lower half; the line stays visible above it. |
| 4 | 0:14 | Word card | «ترتيب الكلمة في الآية» line under the word | hover | text: ترتيب الكلمة في الآية | 7.0 s |  |
| 5 | 0:22 | Word card | chip «المعنى» | click | text: المعنى | 2.0 s |  |
| 6 | 0:24 | Word card | chip «الصرف» | click | text: الصرف | 2.5 s |  |
| 7 | 0:27 | Word card | chip «القراءات» | click | text: القراءات | 2.0 s |  |
| 8 | 0:29 | Word card | chip «النحو والإعراب» | click | text: النحو والإعراب | 2.5 s |  |
| 9 | 0:32 | Word card › النحو والإعراب | «العلامة الإعرابية» and «لماذا أُعربت هكذا؟» | hover | text: العلامة الإعرابية | 2.0 s |  |
| 10 | 0:34 | Word card › النحو والإعراب | «التفاصيل» | click | text: التفاصيل | 1.0 s |  |
| 11 | 0:35 | Word card › التفاصيل | «الصرف» (الجذر، الوزن، المادّة) and «علاقتها بما حولها» | hover | text: علاقتها بما حولها | 3.5 s | Scroll the card a little if it is below the fold. |
| 12 | 0:39 | Word card | grab handle at the top of the card | drag {'to_fraction': [0.5, 0.15], 'seconds': 0.8} | fraction: [0.5, 0.39] | 2.0 s |  |
| 13 | 0:42 | Word card (tall) | grab handle | drag {'to_fraction': [0.5, 0.4], 'seconds': 0.8} | fraction: [0.5, 0.09] | 3.0 s |  |
| 14 | 0:46 | Word card | button «تعلّم هذا» | hover | text: تعلّم هذا | 3.5 s | Hover only; opening the lesson is another video. |
| 15 | 0:50 | Word card | button «الإعراب التفاعلي» | hover | text: الإعراب التفاعلي | 4.0 s |  |
| 16 | 0:54 | Word card | dimmed page above the card | click | fraction: [0.5, 0.12] | 2.0 s | Card closes; the word highlight clears. |
| 17 | 0:56 | Mushaf (home) | (hold) | wait |  | 4.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اضغط كلمة: معنى • صرف • إعراب | Tap a word: meaning • morphology • grammar | ቃል ይንኩ፦ ትርጉም • አወቃቀር • ሰዋስው |
| 0:06–0:14 | تتلوّن الكلمة ويظهر جذرها ووزنها | The word lights up, with its root and pattern | ቃሉ ይደምቃል፣ ሥሩና ቅርጹም ይታያል |
| 0:14–0:22 | «ترتيب الكلمة في الآية» | “The word's place in the ayah” | «ቃሉ በአንቀጹ ውስጥ ያለው ቦታ» |
| 0:22–0:31 | المعنى • الصرف • النحو والإعراب • القراءات | Meaning • Morphology • Grammar • Readings | ትርጉም • አወቃቀር • ሰዋስው • ቂራኣት |
| 0:31–0:39 | الإعراب ثم «التفاصيل»: الجذر • الوزن • العلاقات | Grammar, then “Details”: root • pattern • relations | ሰዋስው፣ ከዚያ «ዝርዝሮች»፦ ሥር • ቅርጽ • ግንኙነቶች |
| 0:39–0:46 | اسحب البطاقة لتغيير حجمها | Drag the card to resize it | መጠኑን ለመቀየር ካርዱን ይጎትቱ |
| 0:46–0:54 | «تعلّم هذا» • «الإعراب التفاعلي» | “Learn this” • “Interactive iʿrāb” | «ይህን ተማር» • «መስተጋብራዊ ኢዕራብ» |
| 0:54–1:00 | غدًا: اضغط على رقم الآية | Tomorrow: tap the ayah number | ነገ፦ የአንቀጹን ቁጥር ይንኩ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P14 (Low): with night mode on, this card still opens bright.

## Windows vs Android

Same on both; on the phone drag the card with a finger.

## Changed from the syllabus after checking the code

- Chip label «المعنى» checked; the four chips are «المعنى», «الصرف», «النحو والإعراب», «القراءات».
- «تعلّم هذا» opens the concept's lesson when the word has one, otherwise the iʿrāb view.
- «العلامة الإعرابية» and «لماذا أُعربت هكذا؟» show in the grammar tab itself; «التفاصيل» adds the root, pattern, lemma and all relations (it shows only when there is more to see).

Code: lib/screens/quran_learning/knowledge_surface.dart (_show DraggableScrollableSheet 0.42–0.92, _WordSurface header mushaf_word_order_label, _wordTabs ql_word_meaning / ql_domain_sarf / ql_domain_nahw / ql_qiraat, _tier1 ql_sign / ql_why / ql_top_relation, _detailsToggle ql_details → tier 2 ql_root / ql_pattern / ql_lemma / ql_relations, _actionBar ql_learn_this + ql_interactive_irab); lib/screens/mushaf_semantic_reader_screen.dart (_onWord, _loadWordCaption).
