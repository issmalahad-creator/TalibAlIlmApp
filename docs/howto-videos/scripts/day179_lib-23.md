# Day 179 · LIB-23 · البحث في الكتب كلها / Search across all offline books

Amharic title: በሁሉም መጻሕፍት ውስጥ መፈለግ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** عبارة تذكرها ولا تعرف موضعها؟ ابحث في الكتب الثلاثة دفعة واحدة.
- **English:** Remember a phrase but not where it is? Search all three books at once.
- **Amharic (needs native check):** ሐረግ ያስታውሳሉ ግን ቦታውን አያውቁም? ሦስቱንም መጻሕፍት በአንድ ጊዜ ይፈልጉ።

## Before recording

- Windows: «الكتب الكاملة بلا إنترنت» open (side menu → search «الكتب الكاملة»), search box empty, chip «أوائل الكلمات» off.
- For a clean first-search message, record this on a profile where no offline search has run yet; otherwise «جاري البحث في الكتب…» shows instead (both are fine).
- The script types «» around a phrase. If typing the guillemets is awkward, paste the whole value.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | عبارة تذكرها ولا تعرف موضعها؟ ابحث في الكتب الثلاثة دفعة واحدة. | Remember a phrase but not where it is? Search all three books at once. |
| 0:06–0:13 | في «الكتب الكاملة بلا إنترنت» اكتب في «ابحث في الكتب كلها…» كلمة: الصبر. | In Full books offline, type in “Search all the books…” the word: patience. |
| 0:13–0:21 | في أول مرة ترى «جاري تجهيز الكتب لأول مرة…»، وبعدها يأتي البحث سريعًا. | The first time you see “Preparing the books for the first time…”; after that search is quick. |
| 0:21–0:30 | فوق النتائج عددها. وفي كل نتيجة المقطع والكلمة مظلَّلة، ثم الكتاب والجزء والصفحة والعنوان. | Above the results is their count. Each one shows the passage with the word shaded, then book, volume, page and heading. |
| 0:30–0:38 | وللعبارة كما هي ضعها بين علامتي التنصيص، كما تقول النصيحة تحت المربع. | For an exact phrase, put it between quotation marks, as the tip under the box says. |
| 0:38–0:46 | واضغط «أوائل الكلمات» لتطابق الكلمات التي تبدأ بما كتبت، فتتحدّث النتائج. | Press “Word beginnings” to match words that start with what you typed; the results refresh. |
| 0:46–0:54 | اضغط نتيجة، أو اضغط Enter لأولها، فيفتح القارئ على تلك الصفحة. | Press a result, or press Enter for the first one, and the reader opens on that page. |
| 0:54–1:00 | غدًا: «أدوات الكتاب الكامل في القارئ». | Tomorrow: Offline-book reader extras. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Full books «الكتب الكاملة بلا إنترنت» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Full books | search box «ابحث في الكتب كلها…» | click | text: ابحث في الكتب كلها… | 1.0 s |  |
| 3 | 0:08 | Full books | search box | type `الصبر` | focused:  | 1.0 s |  |
| 4 | 0:13 | Full books › search | spinner with «جاري تجهيز الكتب لأول مرة…» | wait_for | text: نتيجة | 8.0 s | First search unpacks the books; may take a few seconds. Results appear with «N نتيجة». |
| 5 | 0:21 | Full books › results | count «N نتيجة» | hover | text: نتيجة | 2.5 s |  |
| 6 | 0:24 | Full books › results | first result (shaded word, «book · ج N · ص N — heading») | hover | fraction: [0.5, 0.3] | 6.0 s |  |
| 7 | 0:30 | Full books › results | tip under the box «ضع العبارة بين «» …» | hover | text: ضع العبارة بين | 2.0 s |  |
| 8 | 0:32.5 | Full books | search box: select all | key `Ctrl+A` | text: الصبر | 0.3 s |  |
| 9 | 0:33 | Full books | search box | type `«الصبر الجميل»` | focused:  | 4.5 s | A few exact matches only. |
| 10 | 0:38 | Full books | search box: select all | key `Ctrl+A` | focused:  | 0.3 s |  |
| 11 | 0:38.5 | Full books | search box | type `توك` | focused:  | 2.0 s | Without the chip: few or no results. |
| 12 | 0:41 | Full books | chip «أوائل الكلمات» | click | text: أوائل الكلمات | 4.5 s | Results refresh: words starting with توك (التوكل…). |
| 13 | 0:46 | Full books | search box (focus back in it) | click | text: توك | 0.5 s |  |
| 14 | 0:47 | Full books | search box | key `Enter` | focused:  | 3.0 s | Reader opens on the first result's page. |
| 15 | 0:51 | Reader | page text | hover | fraction: [0.5, 0.45] | 3.0 s |  |
| 16 | 0:55 | Reader | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ابحث في الكتب الثلاثة معًا | Search the three books together | ሦስቱን መጻሕፍት በአንድ ላይ ይፈልጉ |
| 0:06–0:13 | «ابحث في الكتب كلها…» | “Search all the books…” | «በሁሉም መጻሕፍት ፈልግ…» |
| 0:13–0:21 | أول مرة: تجهيز الكتب | First time: preparing the books | የመጀመሪያ ጊዜ፦ መጻሕፍቱን ማዘጋጀት |
| 0:21–0:30 | المقطع • الكتاب • ج • ص • العنوان | Passage • Book • Vol. • Page • Heading | ክፍል • መጽሐፍ • ቅጽ • ገጽ • ርዕስ |
| 0:30–0:38 | «عبارة» بين علامتي التنصيص | “Phrase” in quotation marks | «ሐረግ» በትምህርተ ጥቅስ ውስጥ |
| 0:38–0:46 | «أوائل الكلمات» | “Word beginnings” | «የቃላት መጀመሪያ» |
| 0:46–0:54 | اضغط نتيجة أو Enter ← القارئ | Press a result or Enter → reader | ውጤት ወይም Enter ይጫኑ → አንባቢ |
| 0:54–1:00 | غدًا: أدوات الكتاب الكامل | Tomorrow: offline-book reader extras | ነገ፦ የሙሉ መጽሐፍ መሣሪያዎች |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P4 (Medium): a search error leaves «جاري البحث في الكتب…» on screen for ever (no try/catch in _run).

## Windows vs Android

Same on both; Enter opens the first result with a physical keyboard.

## Changed from the syllabus after checking the code

- Turning on «أوائل الكلمات» re-runs the search at once.
- Enter opens the first result only once results are shown.

Code: lib/screens/offline_books_screen.dart:88-119 (_onQuery debounce 350 ms, _run, preparing vs loading), :141-180 (box, bk_prefix_match chip, bk_phrase_tip), :186-217 (_results, bk_results_count); lib/widgets/books/offline_hit_list.dart:20-66 (ref line, shaded match); checked «الصبر الجميل» exists in the bundled Madarij pack.
