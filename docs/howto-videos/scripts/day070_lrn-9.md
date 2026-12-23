# Day 70 · LRN-9 · بطاقة الآية / Tap the ayah number: the Ayah card

Amharic title: የአንቀጹን ቁጥር ይንኩ፦ የአንቀጹ ካርድ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اضغط رقم الآية، فيأتيك تفسيرها وترجمتها وتجويدها وعلومها في بطاقة واحدة.
- **English:** Tap an ayah's number and get its tafsīr, translation, tajwīd and sciences on one card.
- **Amharic (needs native check):** የአንቀጹን ቁጥር ይንኩ፤ ተፍሲሩን፣ ትርጉሙን፣ ተጅዊዱንና ዕውቀቶቹን በአንድ ካርድ ያግኙ።

Sources:
- Al-Fātiḥa 1:2 — shown on screen in the card header, not recited; the narration names only «ٱلۡعَٰلَمِينَ» to place the mark.

## Before recording

- Mushaf home on page 1 (Al-Fatiha): press Ctrl+G, type 1, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- 1:2 has an «سبب النزول» entry in the bundled data, so the gold «سبب النزول موثّق» badge shows.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اضغط رقم الآية، فيأتيك تفسيرها وترجمتها وتجويدها وعلومها في بطاقة واحدة. | Tap an ayah's number and get its tafsīr, translation, tajwīd and sciences on one card. |
| 0:06–0:13 | اضغط دائرة الرقم اثنين بعد «العالمين». ترتفع البطاقة، وفي أعلاها السورة والصفحة. | Tap the circle with the number two after “al-ʿālamīn”. The card rises, with the surah and page at the top. |
| 0:13–0:20 | ثم الآية نفسها بخط المصحف، وبجانبها رقمها في دائرة ذهبية. | Then the ayah itself in Mushaf script, with its number in a gold circle. |
| 0:20–0:28 | إن رأيت شارة «سبب النزول موثّق» فاضغطها: تنتقل مباشرة إلى «العلوم المرتبطة». | If you see the “Occasion of revelation documented” badge, tap it: it jumps straight to “Related sciences”. |
| 0:28–0:36 | وقد ترى زر «تشجير السور» يريك موضع الآية في مقاطع السورة، أو روابط فقهية استُدلّ فيها بالآية. | You may also see a “Surah trees” button showing where the ayah sits in the surah, or fiqh links that cite it. |
| 0:36–0:44 | ثم مربع «ماذا أتعلم من هذه الآية؟» يسرد العلوم المتاحة لها. | Then the box “What can I learn from this ayah?” lists the sciences available for it. |
| 0:44–0:53 | وتحته خمسة تبويبات: «التفسير»، «الترجمة»، «التجويد»، «العلوم المرتبطة»، «المصادر». | Below it, five tabs: “Tafsīr”, “Translation”, “Tajwīd”, “Related sciences”, “Sources”. |
| 0:53–0:58 | وتفتح البطاقة دائمًا على «التفسير». | The card always opens on “Tafsīr”. |
| 0:58–1:02 | وغدًا: تبويب «التفسير» واختيار الكتاب. | Tomorrow: the Tafsīr tab and choosing a book. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 1 | ayah-number mark ② after «ٱلۡعَٰلَمِينَ» | click | fraction: [0.24, 0.44] | 2.0 s |  |
| 3 | 0:08.5 | Ayah card | header «الفاتحة · ص 1» | wait_for | text: الفاتحة · ص | 4.5 s |  |
| 4 | 0:13 | Ayah card | ayah text with the gold number circle | hover | fraction: [0.5, 0.47] | 7.0 s |  |
| 5 | 0:20 | Ayah card | gold badge «سبب النزول موثّق» | click | text: سبب النزول موثّق | 1.5 s |  |
| 6 | 0:22 | Ayah card › «العلوم المرتبطة» | chip «العلوم المرتبطة» now selected | hover | text: العلوم المرتبطة | 6.0 s |  |
| 7 | 0:28 | Ayah card | chip «تشجير السور · … · …» (if shown) | hover | text: تشجير السور | 8.0 s | If 1:2 shows no such chip or fiqh chips, just hold; the narration says «قد ترى». |
| 8 | 0:36 | Ayah card | box «ماذا أتعلم من هذه الآية؟» | hover | text: ماذا أتعلم من هذه الآية؟ | 8.0 s |  |
| 9 | 0:44 | Ayah card | chip «التفسير» | hover | text: التفسير | 2.0 s |  |
| 10 | 0:46 | Ayah card | chip «الترجمة» | hover | text: الترجمة | 2.0 s |  |
| 11 | 0:48 | Ayah card | chip «التجويد» | hover | text: التجويد | 2.0 s |  |
| 12 | 0:50 | Ayah card | chip «المصادر» | hover | text: المصادر | 3.0 s | Narrow window: if «المصادر» is off the row's edge, press Shift+wheel over the row (LRN-P11). |
| 13 | 0:53 | Ayah card | chip «التفسير» | click | text: التفسير | 5.0 s |  |
| 14 | 0:58.5 | Ayah card | page area above the card | click | fraction: [0.5, 0.14] | 3.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | رقم الآية: كل علومها | The ayah number: all its sciences | የአንቀጹ ቁጥር፦ ዕውቀቶቹ ሁሉ |
| 0:06–0:13 | اضغط ② ← «الفاتحة · ص 1» | Tap ② → “Al-Fātiḥa · p. 1” | ② ይንኩ → «አል-ፋቲሓ · ገጽ 1» |
| 0:13–0:20 | الآية بخط المصحف | The ayah in Mushaf script | አንቀጹ በሙስሐፍ ጽሑፍ |
| 0:20–0:28 | «سبب النزول موثّق» | “Occasion of revelation documented” | «የመውረድ ምክንያት ተመዝግቧል» |
| 0:28–0:36 | «تشجير السور» وروابط الفقه | “Surah trees” and fiqh links | «የሱራዎች ዛፍ» እና የፊቅህ አገናኞች |
| 0:36–0:44 | «ماذا أتعلم من هذه الآية؟» | “What can I learn from this ayah?” | «ከዚህ አንቀጽ ምን እማራለሁ?» |
| 0:44–0:53 | خمسة تبويبات | Five tabs | አምስት ትሮች |
| 0:53–0:58 | تفتح على «التفسير» | It opens on “Tafsīr” | በ«ተፍሲር» ይከፈታል |
| 0:58–1:02 | غدًا: اختيار التفسير | Tomorrow: choosing a tafsīr | ነገ፦ ተፍሲር መምረጥ |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P11 (Medium): the five-tab row scrolls sideways only; in a narrow window the last tab may need Shift+wheel on Windows.

## Windows vs Android

Same on both; on Windows a narrow window may hide «المصادر» at the end of the tab row (Shift+wheel).

## Changed from the syllabus after checking the code

- The header reads «الفاتحة · ص 1»; the card has no title of its own.
- The «تشجير السور» and «في الفقه: استُدلّ بها في» rows appear only when data exists for the ayah, so the narration says «قد ترى».
- Friday check: LRN-P11 (Medium) fix may change the tab row (e.g. wrap or mouse drag); re-check 44–53 s.

Code: lib/screens/quran_learning/knowledge_surface.dart (showAyahKnowledgeSurface, _AyahSurfaceState header surah · turath_page_short page, gold ayah badge, _asbabBadge ql_asbab_documented_badge → _openUloom, FiqhAyahLinks ft_cited_in, SurahTreeAyahLink feat_surah_tree, _learnQ ql_ayah_learn_q, _segbar ql_domain_tafsir/ql_translation/ql_domain_tajweed/ql_related_sciences/ql_sources, default seg tafsir); mushaf_semantic_reader_screen.dart _onAyaMark; assets/quran/corpus/asbab_books.json.gz (1:2 present).
