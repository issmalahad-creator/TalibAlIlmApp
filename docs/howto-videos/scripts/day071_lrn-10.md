# Day 71 · LRN-10 · التفسير / Tafsir tab: pick a tafsir

Amharic title: የተፍሲር ትር፦ ተፍሲር ይምረጡ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** على جهازك أكثر من مئة وعشرين تفسيرًا. اختر منها ما تحب لكل آية.
- **English:** Over 120 tafsīrs are on your device. Pick the one you like for each ayah.
- **Amharic (needs native check):** በመሣሪያዎ ላይ ከ120 በላይ ተፍሲሮች አሉ። ለእያንዳንዱ አንቀጽ የሚወዱትን ይምረጡ።

Sources:
- Tafsīr excerpts for Al-Fātiḥa 1:2 are shown on screen with their source line, not read aloud (assets/quran/corpus/tafsir/*.json.gz; book list tafsir_index.json.gz: 149 books, 122 bundled).

## Before recording

- Mushaf home on page 1 (Al-Fatiha): press Ctrl+G, type 1, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- The default book is «التفسير الميسر» (first bundled match of the app's preferred list).
- In the dropdown, bundled books come first by id, so «تيسير الكريم الرحمن» (السعدي, id 3) is near the top; the 27 online-only books come last, «تفسير المنار  · عبر الإنترنت» (id 263) is the third of them. Practise the wheel clicks in the dry run.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | على جهازك أكثر من مئة وعشرين تفسيرًا. اختر منها ما تحب لكل آية. | Over 120 tafsīrs are on your device. Pick the one you like for each ayah. |
| 0:06–0:13 | اضغط رقم الآية الثانية من الفاتحة. تفتح البطاقة على «التفسير»، والكتاب الأول «التفسير الميسر». | Tap the number of the second ayah of Al-Fātiḥa. The card opens on “Tafsīr”, with “at-Tafsīr al-Muyassar” first. |
| 0:13–0:21 | تحت «اختر التفسير» افتح القائمة: الكتب التي على جهازك أولًا، ثم كتب «عبر الإنترنت». | Under “Choose a tafsīr”, open the list: the books on your device first, then the “online” ones. |
| 0:21–0:29 | اختر «تيسير الكريم الرحمن»، تفسير السعدي. يظهر مقطع قصير، وتحته المصدر واسم المؤلف. | Choose “Taysīr al-Karīm ar-Raḥmān”, as-Saʿdī's tafsīr. A short excerpt appears, with the source and author below. |
| 0:29–0:38 | أما كتب «عبر الإنترنت» الكبيرة فتقول الآن إنها ستُتاح قريبًا. اختر «تفسير المنار» لترى ذلك. | The large “online” books say for now that they're coming soon. Choose “Tafsīr al-Manār” to see it. |
| 0:38–0:45 | ارجع إلى السعدي، ثم اضغط «التفسير كاملًا». | Go back to as-Saʿdī, then tap “Full tafsīr”. |
| 0:45–0:53 | تُغلق البطاقة، وتنفتح «دراسة الآية» على الكتاب نفسه، بنصه الكامل لهذه الآية. | The card closes and Ayah Study opens on the same book, with its full text for this ayah. |
| 0:53–1:00 | وكل كتاب على جهازك يعمل بلا إنترنت، في أي وقت. | Every book on your device works without internet, any time. |
| 1:00–1:04 | وغدًا: تبويب «الترجمة». | Tomorrow: the Translation tab. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 1 | ayah-number mark ② | click | fraction: [0.24, 0.44] | 6.5 s |  |
| 3 | 0:13 | Ayah card › «التفسير» | dropdown under «اختر التفسير» (shows «التفسير الميسر») | click | text: التفسير الميسر | 2.0 s |  |
| 4 | 0:15.5 | Dropdown menu | list | scroll {'direction': 'up', 'clicks': 10} | fraction: [0.5, 0.5] | 3.0 s | Reach the top of the list (bundled books, lowest ids). |
| 5 | 0:21 | Dropdown menu | item «تيسير الكريم الرحمن» | click | text: تيسير الكريم الرحمن | 2.0 s |  |
| 6 | 0:23.5 | Ayah card › «التفسير» | source line «المصدر: تيسير الكريم الرحمن — …» | hover | text: المصدر: تيسير الكريم الرحمن | 5.0 s |  |
| 7 | 0:29 | Ayah card › «التفسير» | dropdown (now «تيسير الكريم الرحمن») | click | text: تيسير الكريم الرحمن | 0.5 s |  |
| 8 | 0:30 | Dropdown menu | list | scroll {'direction': 'down', 'clicks': 40} | fraction: [0.5, 0.5] | 2.5 s | Until «… · عبر الإنترنت» items show; adjust clicks in the dry run. |
| 9 | 0:33 | Dropdown menu | item «تفسير المنار  · عبر الإنترنت» | click | text: تفسير المنار | 1.5 s |  |
| 10 | 0:35 | Ayah card › «التفسير» | line «هذا التفسير مطوّل ويُتاح عند الاتصال بالإنترنت (قريبًا).» | wait_for | text: قريبًا | 3.0 s |  |
| 11 | 0:38 | Ayah card › «التفسير» | dropdown (now «تفسير المنار») | click | text: تفسير المنار | 0.5 s |  |
| 12 | 0:39 | Dropdown menu | list | scroll {'direction': 'up', 'clicks': 40} | fraction: [0.5, 0.5] | 1.5 s |  |
| 13 | 0:41 | Dropdown menu | item «تيسير الكريم الرحمن» | click | text: تيسير الكريم الرحمن | 2.0 s |  |
| 14 | 0:43.5 | Ayah card › «التفسير» | outlined button «التفسير كاملًا» | click | text: التفسير كاملًا | 2.0 s |  |
| 15 | 0:46 | Ayah Study «الفاتحة • 2», book reader | book name «تيسير الكريم الرحمن» above the text | wait_for | text: تيسير الكريم الرحمن | 14.0 s |  |
| 16 | 1:00 | Ayah Study | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 4.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | أكثر من 120 تفسيرًا على جهازك | 120+ tafsīrs on your device | ከ120 በላይ ተፍሲሮች በመሣሪያዎ |
| 0:06–0:13 | يبدأ بـ«التفسير الميسر» | Starts with “al-Muyassar” | በ«አል-ሙየሰር» ይጀምራል |
| 0:13–0:21 | «اختر التفسير» | “Choose a tafsīr” | «ተፍሲር ምረጥ» |
| 0:21–0:29 | السعدي: مقطع ومصدر | as-Saʿdī: excerpt and source | አስ-ሰዕዲ፦ ቅንጭብና ምንጭ |
| 0:29–0:38 | «عبر الإنترنت»: قريبًا | “Online”: coming soon | «በመስመር ላይ»፦ በቅርቡ |
| 0:38–0:45 | «التفسير كاملًا» | “Full tafsīr” | «ሙሉ ተፍሲር» |
| 0:45–0:53 | «دراسة الآية» على الكتاب نفسه | Ayah Study on the same book | የአንቀጽ ጥናት በዚያው መጽሐፍ |
| 0:53–1:00 | يعمل بلا إنترنت | Works offline | ያለ ኢንተርኔት ይሠራል |
| 1:00–1:04 | غدًا: الترجمة | Tomorrow: translation | ነገ፦ ትርጉም |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P11 (Medium): about 27 large tafsīr books in the list only say «… (قريبًا)».
- LRN-P9 (Medium): the same online-only books are selectable dead ends in the dropdown, the cards list and compare.
- LRN-P7 (Medium): the tafsīr panel can stay on «···» for good if its book list fails to load.

## Windows vs Android

Same on both in the full build. Only a lite phone build shows «هذا الكتاب لم يُحمَّل بعد» with «حمّل الآن» and the download sheet for bundled books.

## Changed from the syllabus after checking the code

- Download card and sheet are not shown: on the full Windows build every bundled book is already on the device, and online-only books show the «(قريبًا)» line instead (RDR-P11). The download flow belongs in a lite-build video.
- Uses «تيسير الكريم الرحمن» (السعدي) instead of Ibn Kathīr: the dropdown shows only book names, and «تفسير القرآن العظيم» appears more than once.
- Friday check: RDR-P11 / LRN-P9 (Medium) — if online books are hidden or grouped under «قريبًا», drop 29–38 s and re-time.

Code: lib/screens/quran_learning/corpus_panels.dart (AyahTafsirPanel: _prefer list, _pickDefault, ql_choose_tafsir, DropdownButton items name + «· ql_online» when not bundled, _loadingOrProgress, ql_tafsir_mirror for mirror books, _downloadOr ql_dl_needed_title/ql_dl_now, _sourceLine name — author (year), moreButton ql_full_tafsir → onOpenFull(bookId)); knowledge_surface.dart _openAyahPage(bookId); lib/repositories/quran_book_cache.dart tafsirEntry mirror marker; quran_corpus_download_service.dart needsDownload; assets/quran/corpus/tafsir_index.json.gz.
