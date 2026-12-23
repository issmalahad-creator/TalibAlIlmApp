# Day 65 · LRN-4 · النحو والإعراب / Grammar & iʿrāb tab

Amharic title: የሰዋሰውና ኢዕራብ ትር (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ما إعراب هذه الكلمة، ولماذا؟ الجواب السريع أولًا، والتفاصيل بضغطة.
- **English:** What is this word's iʿrāb, and why? The quick answer first, the details one tap away.
- **Amharic (needs native check):** የዚህ ቃል ኢዕራብ ምንድነው፣ ለምን? ፈጣኑ መልስ መጀመሪያ፣ ዝርዝሩ በአንድ ንክኪ።

Sources:
- Al-Fātiḥa 1:2, words «ٱلۡحَمۡدُ» and «لِلَّهِ» — named, not recited (assets/mushaf/mushaf_layout.json.gz, page 1).
- The iʿrāb lines are the app's own hand-checked data, shown on screen with their source (assets/quran_learning/prototype.json, fact nahw:1:2:1, source src:irab-classical).

## Before recording

- Mushaf home on page 1 (Al-Fatiha): press Ctrl+G, type 1, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- Any start tab is fine: the video taps «النحو والإعراب».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ما إعراب هذه الكلمة، ولماذا؟ الجواب السريع أولًا، والتفاصيل بضغطة. | What is this word's iʿrāb, and why? The quick answer first, the details one tap away. |
| 0:06–0:13 | اضغط «الحمد» في الفاتحة، ثم «النحو والإعراب». إعراب الفاتحة والإخلاص مُراجع يدويًا. | Tap “al-ḥamdu” in Al-Fātiḥa, then “Grammar & iʿrāb”. Al-Fātiḥa and Al-Ikhlāṣ are checked by hand. |
| 0:13–0:22 | في المربع الذهبي: وظيفتها «مبتدأ»، و«العلامة الإعرابية»: الضمة، ثم «لماذا أُعربت هكذا؟». | In the gold box: its role, “subject”, the case sign, the ḍamma, then “Why is it parsed this way?”. |
| 0:22–0:30 | ثم «أبرز علاقة نحوية»: خبره «لله»، الكلمة الثانية. وتحتها المصدر ودرجة توثيقه. | Then “Key grammatical relation”: its predicate is “lillāh”, word two. Below it, the source and how well it's verified. |
| 0:30–0:38 | اضغط «التفاصيل»: تنفتح أقسام أخرى، مثل الصرف، والتجويد والتفسير المرتبط حين توجد. | Tap “Details”: more blocks open, like morphology, and tajwīd and related tafsīr when there are any. |
| 0:38–0:45 | وفي آخرها سطر «المصادر»: أسماء الكتب التي أُخذ منها هذا الكلام. | At the end, a “Sources” line: the books all of this was taken from. |
| 0:45–0:54 | انزل إلى «الإعراب النحوي (شجرة الإعراب)»: كل جزء من الكلمة، وعلاقته، والكلمة التي يرتبط بها. | Scroll to “Syntactic iʿrāb (treebank)”: each part of the word, its relation, and the word it links to. |
| 0:54–1:00 | وإن لم يجد التطبيق بيانات موثّقة لكلمة، قال ذلك، ولا يخمّن أبدًا. | And when the app has no verified data for a word, it says so. It never guesses. |
| 1:00–1:04 | وغدًا: «تعلّم هذا» و«الإعراب التفاعلي». | Tomorrow: “Learn this” and “Interactive iʿrāb”. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 1 | word «ٱلۡحَمۡدُ» | click | fraction: [0.66, 0.44] | 2.0 s |  |
| 3 | 0:09 | Word card | chip «النحو والإعراب» | click | text: النحو والإعراب | 3.5 s |  |
| 4 | 0:13 | Word card › «النحو والإعراب» | gold box line «النحو والإعراب: مبتدأ» | hover | text: مبتدأ | 4.0 s |  |
| 5 | 0:17 | Word card › «النحو والإعراب» | line «لماذا أُعربت هكذا؟: «الحمدُ»: مبتدأ مرفوع…» | hover | text: لماذا أُعربت هكذا؟ | 5.0 s |  |
| 6 | 0:22 | Word card › «النحو والإعراب» | line «أبرز علاقة نحوية: خبره شبه الجملة «لله» → ترتيب الكلمة في الآية 2» | hover | text: أبرز علاقة نحوية | 4.0 s |  |
| 7 | 0:26 | Word card › «النحو والإعراب» | small source line «المصدر: … · …» in the gold box | hover | text: المصدر: | 4.0 s |  |
| 8 | 0:30 | Word card › «النحو والإعراب» | row «التفاصيل ⌄» | click | text: التفاصيل | 2.0 s |  |
| 9 | 0:32.5 | Word card › details open | card body | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.74] | 5.0 s | Blocks: «الصرف» (اسم مرفوع · الجذر: ح م د · الوزن: … · المادّة: حَمْد) and any tajwīd / related tafsīr block. |
| 10 | 0:38 | Word card › details open | roll-up line «المصادر: …» | hover | text: المصادر: | 6.5 s |  |
| 11 | 0:45 | Word card | card body | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.74] | 1.5 s |  |
| 12 | 0:47 | Word card | section «الإعراب النحوي (شجرة الإعراب)» (open on this tab) | hover | text: شجرة الإعراب | 7.0 s | Lines like «• … · … → ترتيب الكلمة في الآية …» and the Treebank source line. |
| 13 | 0:54 | Word card | (hold on the card) | wait |  | 6.0 s |  |
| 14 | 1:00 | Word card | page area above the card | click | fraction: [0.5, 0.14] | 4.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الإعراب: الجواب ثم التفاصيل | iʿrāb: the answer, then details | ኢዕራብ፦ መልሱ፣ ከዚያ ዝርዝሩ |
| 0:06–0:13 | الفاتحة والإخلاص: مراجعة يدوية | Al-Fātiḥa, Al-Ikhlāṣ: hand-checked | አል-ፋቲሓ፣ አል-ኢኽላስ፦ በእጅ የተፈተሹ |
| 0:13–0:22 | مبتدأ • الضمة • لماذا؟ | Subject • ḍamma • why? | ባለቤት • ዶማ • ለምን? |
| 0:22–0:30 | «أبرز علاقة نحوية» والمصدر | “Key relation” and its source | «ዋና ግንኙነት» እና ምንጩ |
| 0:30–0:38 | «التفاصيل ⌄» | “Details ⌄” | «ዝርዝሮች ⌄» |
| 0:38–0:45 | «المصادر»: كل الكتب | “Sources”: every book | «ምንጮች»፦ መጻሕፍቱ ሁሉ |
| 0:45–0:54 | «شجرة الإعراب» | “Treebank” | «የኢዕራብ ዛፍ» |
| 0:54–1:00 | لا بيانات؟ يقولها ولا يخمّن | No data? It says so, no guessing | መረጃ የለም? ይናገራል፣ አይገምትም |
| 1:00–1:04 | غدًا: «تعلّم هذا» | Tomorrow: “Learn this” | ነገ፦ «ይህን ተማር» |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P7 (Medium): the Treebank part can stay on «···» for good if a corpus file fails to load.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The «لا توجد بيانات موثقة…» line is narrated, not shown: every word of Al-Fātiḥa has data, and outside the two hand-checked surahs the tab shows the Treebank only.
- On words outside Al-Fātiḥa and Al-Ikhlāṣ the gold box and «التفاصيل» don't appear; only «الإعراب النحوي (شجرة الإعراب)» does.
- Friday check: LRN-P7 (Medium) fix may add a retry line under the Treebank section.

Code: lib/screens/quran_learning/knowledge_surface.dart (_WordSurfaceState.build iraab branch, _tier1 ql_domain_nahw/ql_sign/ql_why/ql_top_relation + _sourceLine ql_source, _detailsToggle ql_details, _tier2 sarf/relations/tajweed/ql_related_tafsir, _sources ql_sources, _calmNoData ql_no_data_element); corpus_panels.dart _iraabSection ql_iraab_syntax (open when only != null), _srcTreebank; assets/quran_learning/prototype.json nahw:1:2:1.
