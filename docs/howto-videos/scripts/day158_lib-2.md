# Day 158 · LIB-2 · البحث في المكتبة كلها / Search the whole library

Amharic title: በቤተ መጻሕፍቱ በሙሉ መፈለግ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اكتب كلمة واحدة، فتصلك نصوصها من آلاف الكتب.
- **English:** Type one word and passages with it arrive from thousands of books.
- **Amharic (needs native check):** አንድ ቃል ይጻፉ፤ ቃሉ ያለባቸው ምንባቦች ከሺዎች መጻሕፍት ይመጣሉ።

## Before recording

- Start on «المكتبة التراثية» (end of day 157). Internet on: the library catalogue, book pages and online search come from turath.io.
- The no-network message is only described; don't unplug the PC during the take.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اكتب كلمة واحدة، فتصلك نصوصها من آلاف الكتب. | Type one word and passages with it arrive from thousands of books. |
| 0:06–0:14 | اضغط مربع «ابحث في آلاف الكتب...» واكتب كلمة، مثل: الصبر. | Click the “Search thousands of books” box and type a word, such as patience. |
| 0:14–0:21 | بعد نصف ثانية يبدأ البحث، ثم تظهر البطاقات. | Half a second later the search starts, then the cards appear. |
| 0:21–0:31 | في كل بطاقة: غلاف الكتاب، واسمه، ومؤلفه، وسطران من النص، ورقم الصفحة بعد حرف الصاد. | Each card has the book's cover, its name, its author, two lines of the text, and the page number. |
| 0:31–0:39 | اضغط بطاقة: يفتح القارئ مباشرة على تلك الصفحة. | Click a card: the reader opens right on that page. |
| 0:39–0:47 | ارجع، وامسح المربع: تعود البطاقات الأولى كما كانت. | Go back and clear the box: the first cards come back as before. |
| 0:47–0:56 | البحث يحتاج الإنترنت. إن انقطع ترى: «تعذر تحميل المكتبة، تحقق من اتصال الإنترنت» وزر «إعادة المحاولة». | Search needs the internet. If it drops you see “Could not load the library” and a “Try again” button. |
| 0:56–1:02 | غدًا: تصفّح الأقسام. | Tomorrow: browsing the categories. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Heritage Library | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Heritage Library | search box «ابحث في آلاف الكتب...» | click | text: ابحث في آلاف الكتب | 1.0 s |  |
| 3 | 0:09 | Heritage Library | search box | type `الصبر` | focused:  | 5.0 s | Tiles hide while typing; after 0.5 s a loading skeleton shows, then result cards. |
| 4 | 0:15 | Heritage Library › results | first result card | wait_for | text: ص  | 6.0 s | Timeout 10 s (network). |
| 5 | 0:21 | Heritage Library › results | first card: cover, name, author, snippet, «ص N» | hover | fraction: [0.5, 0.3] | 5.0 s |  |
| 6 | 0:27 | Heritage Library › results | results list | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 2.0 s |  |
| 7 | 0:29 | Heritage Library › results | results list | scroll {'direction': 'up', 'clicks': 4} | fraction: [0.5, 0.6] | 2.0 s |  |
| 8 | 0:32 | Heritage Library › results | first result card | click | fraction: [0.5, 0.3] | 2.0 s | Reader opens on that page; the tab title becomes the book's name. |
| 9 | 0:34 | Reader (title = book name) | page text | wait |  | 5.0 s |  |
| 10 | 0:40 | Reader | back arrow of the library app bar | click | name: رجوع (fallback [-28, 74] px from top-right) | 1.5 s | Or press Esc (goes back inside the tab). |
| 11 | 0:42 | Heritage Library › results | search box | key `Ctrl+A` | text: الصبر | 0.5 s | Click into the box first if focus is lost. |
| 12 | 0:43 | Heritage Library › results | search box | key `Backspace` |  | 3.5 s | Tiles and «اكتب كلمة للبحث في المكتبة التراثية» come back. |
| 13 | 0:47 | Heritage Library | prompt line «اكتب كلمة للبحث في المكتبة التراثية» | hover | text: اكتب كلمة للبحث | 15.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كلمة واحدة، آلاف الكتب | One word, thousands of books | አንድ ቃል፣ በሺዎች መጻሕፍት |
| 0:06–0:14 | اكتب: الصبر | Type: الصبر (patience) | ይጻፉ፦ الصبر (ትዕግሥት) |
| 0:14–0:21 | نصف ثانية، ثم النتائج | Half a second, then results | ግማሽ ሰከንድ፣ ከዚያ ውጤቶች |
| 0:21–0:31 | الغلاف • الاسم • المؤلف • النص • «ص N» | Cover • name • author • text • “p. N” | ሽፋን • ስም • ደራሲ • ጽሑፍ • «ገጽ N» |
| 0:31–0:39 | اضغط البطاقة ← الصفحة نفسها | Click the card → that very page | ካርዱን ይጫኑ → ያው ገጽ |
| 0:39–0:47 | امسح المربع ← تعود البطاقات | Clear the box → the cards return | ሳጥኑን ያጽዱ → ካርዶቹ ይመለሳሉ |
| 0:47–0:56 | بلا إنترنت: «إعادة المحاولة» | Offline: “Try again” | ያለ በይነመረብ፦ «እንደገና ሞክር» |
| 0:56–1:02 | غدًا: الأقسام | Tomorrow: the categories | ነገ፦ ምድቦች |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P9 (Low): the page label «ص» is hardcoded Arabic, so English shows «ص 12».

## Windows vs Android

Same on both. On Windows results open inside the current tab of the library shell.

## Changed from the syllabus after checking the code

- Cleared with Ctrl+A and Backspace (the library search box has no ✕).
- The idle line under the tiles reads «اكتب كلمة للبحث في المكتبة التراثية».

Code: lib/screens/turath_library_screen.dart (_onQueryChanged 500 ms, _runSearch, _buildBody states turath_no_results / turath_network_error + retry_action, _ResultCard → TurathReaderScreen); desktop_library_screen.dart (Esc / Alt+← back in tab).
