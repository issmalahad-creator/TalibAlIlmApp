# Day 19 · RDR-10 · اضغط على رقم الآية / Tap the ayah number

Amharic title: የአንቀጹን ቁጥር ይንኩ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اضغط الدائرة التي فيها رقم الآية، لتعرف ما في الآية كلها.
- **English:** Tap the circle with the ayah number to see what the whole ayah holds.
- **Amharic (needs native check):** አንቀጹ በሙሉ የያዘውን ለማየት የአንቀጹ ቁጥር ያለበትን ክብ ይንኩ።

## Before recording

- Mushaf home in Arabic on page 2 (al-Baqarah 1–5), bars showing, tajweed mode off, internet on.
- Dry run: tap the medallion after al-Baqarah 2 and note its window position (AYAH2_MARK). This ayah has a documented occasion of revelation, so the gold badge «سبب النزول موثّق» shows.
- Dry run: the tafsir tab opens on «التفسير الميسر». Pick «تيسير الكريم الرحمن» (al-Saʿdī) once; if the card says «هذا الكتاب لم يُحمَّل بعد», press «حمّل الآن» before recording.
- Do not pick a book marked «عبر الإنترنت» on camera (RDR-P11).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اضغط الدائرة التي فيها رقم الآية، لتعرف ما في الآية كلها. | Tap the circle with the ayah number to see what the whole ayah holds. |
| 0:06–0:14 | تتلوّن الآية كاملة، وتصعد بطاقة فيها اسم السورة والصفحة، ونص الآية ورقمها. | The whole ayah lights up, and a card rises with the surah and page, the ayah text and its number. |
| 0:14–0:22 | وتحتها سؤال: «ماذا أتعلم من هذه الآية؟» مع العلوم التي لها بيانات في هذه الآية. | Below it: “What can I learn from this ayah?”, with the sciences that have data for it. |
| 0:22–0:29 | وإن ظهرت شارة «سبب النزول موثّق» فاضغطها، لتنتقل إلى «العلوم المرتبطة». | If the badge “Occasion of revelation documented” shows, tap it to jump to “Related sciences”. |
| 0:29–0:38 | ارجع إلى «التفسير». من «اختر التفسير» اختر كتابًا. الكتب المكتوب بجانبها «عبر الإنترنت» تحتاج اتصالًا. | Back to “Tafsīr”. In “Choose a tafsīr” pick a book. Books marked “online” need a connection. |
| 0:38–0:46 | اقرأ المقتطف القصير، وتحته اسم الكتاب ومؤلفه. | Read the short excerpt, with the book and its author under it. |
| 0:46–0:54 | واضغط «التفسير كاملًا» لتفتح صفحة دراسة الآية وتقرأ بتوسّع. | Tap “Full tafsīr” to open the ayah study page and read at length. |
| 0:54–1:00 | ارجع إلى المصحف. غدًا: تبويبات بطاقة الآية. | Go back to the Mushaf. Tomorrow: the ayah card's tabs. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 2 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home), page 2 | medallion after al-Baqarah 2 | click | fraction: [0.3, 0.4] | 2.0 s | The whole ayah lights up; the ayah card rises. |
| 3 | 0:08 | Ayah card | header «البقرة · ص 2» and the ayah | wait_for | text: ماذا أتعلم من هذه الآية؟ | 6.0 s |  |
| 4 | 0:14 | Ayah card | «ماذا أتعلم من هذه الآية؟» box | hover | text: ماذا أتعلم من هذه الآية؟ | 8.0 s |  |
| 5 | 0:22 | Ayah card | gold badge «سبب النزول موثّق» | click | text: سبب النزول موثّق | 3.0 s | The chip «العلوم المرتبطة» is selected. |
| 6 | 0:25 | Ayah card › العلوم المرتبطة | excerpt heading «سبب النزول» | hover | text: سبب النزول | 4.0 s |  |
| 7 | 0:29 | Ayah card | chip «التفسير» | click | text: التفسير | 2.0 s |  |
| 8 | 0:31 | Ayah card › التفسير | book list under «اختر التفسير» (shows «التفسير الميسر») | click | text: التفسير الميسر | 1.5 s | The book menu opens. |
| 9 | 0:33 | Book menu | menu list | scroll {'direction': 'up', 'clicks': 5} | fraction: [0.5, 0.5] | 1.0 s | «تيسير الكريم الرحمن» is the third book from the top. |
| 10 | 0:34 | Book menu | «تيسير الكريم الرحمن» | click | text: تيسير الكريم الرحمن | 4.0 s | The excerpt reloads from al-Saʿdī. |
| 11 | 0:38 | Ayah card › التفسير | source line «المصدر: …» | hover | text: المصدر: | 8.0 s |  |
| 12 | 0:46 | Ayah card › التفسير | «التفسير كاملًا» | click | text: التفسير كاملًا | 8.0 s | The ayah study page opens on this book. |
| 13 | 0:54 | Ayah study page | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اضغط رقم الآية | Tap the ayah number | የአንቀጹን ቁጥር ይንኩ |
| 0:06–0:14 | تتلوّن الآية وتصعد بطاقتها | The ayah lights up and its card rises | አንቀጹ ይደምቃል፣ ካርዱም ይወጣል |
| 0:14–0:22 | «ماذا أتعلم من هذه الآية؟» | “What can I learn from this ayah?” | «ከዚህ አንቀጽ ምን እማራለሁ?» |
| 0:22–0:29 | «سبب النزول موثّق» ← العلوم المرتبطة | “Occasion documented” → Related sciences | «የመውረድ ምክንያት ተረጋግጧል» → ተዛማጅ ዕውቀቶች |
| 0:29–0:38 | «اختر التفسير» — «عبر الإنترنت» يحتاج اتصالًا | “Choose a tafsīr” — “online” needs internet | «ተፍሲር ይምረጡ» — «በኢንተርኔት» ግንኙነት ይፈልጋል |
| 0:38–0:46 | مقتطف قصير + المصدر | A short excerpt + the source | አጭር ቅንጭብ + ምንጩ |
| 0:46–0:54 | «التفسير كاملًا» ← صفحة الآية | “Full tafsīr” → the ayah page | «ሙሉ ተፍሲር» → የአንቀጹ ገጽ |
| 0:54–1:00 | غدًا: تبويبات بطاقة الآية | Tomorrow: the ayah card's tabs | ነገ፦ የአንቀጽ ካርዱ ትሮች |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P11 (Medium): some books marked «عبر الإنترنت» only show «هذا التفسير مطوّل ويُتاح عند الاتصال بالإنترنت (قريبًا).»
- RDR-P14 (Low): with night mode on, this card still opens bright.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The header reads «البقرة · ص 2» (surah name, «ص», page), then the ayah in Mushaf script beside its number.
- The default book is «التفسير الميسر» (first bundled match of the app's preference list); the video switches to «تيسير الكريم الرحمن».
- Under the badge the card may also show links to fiqh chapters that cite the ayah and to its place in the surah tree; not narrated.
- Friday check: «التفسير كاملًا» opens ayah_study_screen.dart, which draft PR #25 changes; re-check that page after it merges.
- Friday check: RDR-P11 (Medium) may hide or relabel the «(قريبًا)» books in «اختر التفسير».

Code: lib/screens/mushaf_semantic_reader_screen.dart (_onAyaMark); lib/screens/quran_learning/knowledge_surface.dart (ayah surface build: header turath_page_short, _asbabBadge ql_asbab_documented_badge → _openUloom, _learnQ ql_ayah_learn_q, _segbar, _segBody tafsir → AyahTafsirPanel, _openAyahPage); lib/screens/quran_learning/corpus_panels.dart (AyahTafsirPanel: _prefer, _pickDefault, ql_choose_tafsir, ql_online, ql_tafsir_mirror, ql_source, ql_full_tafsir); lib/repositories/quran_corpus_repository.dart (tafsirBooks order bundled DESC, id ASC; asbab); assets/quran/corpus/asbab_books.json.gz (2:2 has entries).
