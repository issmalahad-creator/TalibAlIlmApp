# Day 85 · LRN-24 · دفتر القرآن / Quran notebook: all your entries

Amharic title: የቁርኣን ማስታወሻ፦ ሁሉም ግቤቶችዎ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كل ما كتبته عن آيات القرآن، تبحث فيه وتصفّيه من شاشة واحدة.
- **English:** Everything you wrote about the Quran's ayat, searched and filtered from one screen.
- **Amharic (needs native check):** ስለ ቁርኣን አያዎች የጻፉት ሁሉ፣ ከአንድ ገጽ ይፈልጉበታል ያጣሩታል።

## Before recording

- App on the Mushaf home. Notebook entries on at least three ayat (e.g. the four entries on البقرة 144 from day 84, plus one on الفاتحة 2 and one on الإخلاص 1), with the tag «القبلة» on one of them.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كل ما كتبته عن آيات القرآن، تبحث فيه وتصفّيه من شاشة واحدة. | Everything you wrote about the Quran's ayat, searched and filtered from one screen. |
| 0:06–0:13 | افتح «كل الأقسام» واكتب «دفتر»، ثم اختر «دفتر الآيات». تفتح شاشة «دفتر القرآن». | Open “All sections”, type “notebook” and choose “Ayah notebook”. The “Quran notebook” screen opens. |
| 0:13–0:21 | اكتب في مربع البحث كلمة، فتتصفّى المداخل وأنت تكتب: في النص والوسم والمصدر. | Type a word in the search box, and entries filter as you type: in the text, the tag and the source. |
| 0:21–0:30 | وتحته صف شرائط: «سؤال مفتوح»، و«للمراجعة»، ثم أنواع المداخل. اضغط أكثر من شريط لتجمع بينها. | Below it, a row of chips: “Open question”, “For review”, then the entry types. Press more than one to combine them. |
| 0:30–0:38 | ومن أيقونة الترتيب: «الأحدث»، أو «ترتيب المصحف»، أو «الآيات الأكثر ثراءً». | From the sort icon: “Most recent”, “Mushaf order”, or “Richest ayat”. |
| 0:38–0:45 | الأخير يعرض الآيات، وبجانب كل آية دائرة بعدد مداخلها. | The last one lists the ayat, each with a circle showing how many entries it has. |
| 0:45–0:51 | اضغط مدخلًا أو آية، فيفتح دفتر تلك الآية. وعند رجوعك تُحدَّث القائمة. | Press an entry or an ayah, and that ayah's notebook opens. When you come back, the list refreshes. |
| 0:51–0:57 | وإن كان الدفتر فارغًا، يدعوك زر «افتح المصحف» لتبدأ. | If the notebook is empty, an “Open the mushaf” button invites you to start. |
| 0:57–1:02 | غدًا: فهرس الموضوعات القرآنية. | Tomorrow: the Quran topic index. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu | search box | type `دفتر` | focused:  | 1.5 s | Type at a human pace; one result «دفتر الآيات» shows. |
| 5 | 0:10.5 | Side menu | result «دفتر الآيات» | click | text: دفتر الآيات | 1.5 s | Menu closes and the section opens. |
| 6 | 0:12 | Quran notebook «دفتر القرآن» | title and list | wait |  | 1.0 s |  |
| 7 | 0:13 | Quran notebook | search box «ابحث في دفتر القرآن...» | click | text: ابحث في دفتر القرآن | 0.5 s |  |
| 8 | 0:14 | Quran notebook | search box | type `القبلة` | focused:  | 4.0 s | After 0.35 s only the entry tagged «القبلة» remains. |
| 9 | 0:18.5 | Quran notebook | search box (select all and delete) | key `Ctrl+A` | focused:  | 0.3 s |  |
| 10 | 0:19 | Quran notebook | search box | key `Backspace` | focused:  | 2.0 s | All entries return. |
| 11 | 0:21 | Quran notebook | chip «سؤال مفتوح» | click | text: سؤال مفتوح | 3.0 s |  |
| 12 | 0:24 | Quran notebook | chip «سؤال مفتوح» again | click | text: سؤال مفتوح | 1.5 s |  |
| 13 | 0:25.5 | Quran notebook | chip «فائدة» | click | text: فائدة | 2.0 s | Exact chip label «فائدة». If later chips are off screen, scroll the row with Shift+wheel (LRN-P11). |
| 14 | 0:27.5 | Quran notebook | chip «فائدة» again | click | text: فائدة | 2.5 s | Filters cleared. |
| 15 | 0:30 | Quran notebook | sort icon (left end of the app bar) | click | name: عرض القائمة (fallback [-512, 28] px from top-right) | 2.5 s | Menu: «الأحدث», «ترتيب المصحف», «الآيات الأكثر ثراءً». The icon has no tooltip of its own; check its accessible name in the dry run. |
| 16 | 0:33 | Quran notebook › sort menu | item «الآيات الأكثر ثراءً» | click | text: الآيات الأكثر ثراءً | 5.0 s | Ayah rows with a count circle. |
| 17 | 0:38 | Quran notebook (richest) | count circle of «البقرة : 144» | hover | text: البقرة : 144 | 7.0 s |  |
| 18 | 0:45 | Quran notebook (richest) | row «البقرة : 144» | click | text: البقرة : 144 | 3.0 s | «دفتر الآية» for البقرة 144 opens. |
| 19 | 0:48.5 | Ayah notebook | back arrow (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.5 s | Back on «دفتر القرآن»; the list reloads. |
| 20 | 0:51 | Quran notebook | (hold; narration explains the empty state) | wait |  | 6.0 s |  |
| 21 | 0:57 | Quran notebook | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل مداخلك في شاشة واحدة | All your entries on one screen | ሁሉም ግቤቶችዎ በአንድ ገጽ |
| 0:06–0:13 | «دفتر الآيات» ← «دفتر القرآن» | “Ayah notebook” → “Quran notebook” | «የአያ ማስታወሻ» → «የቁርኣን ማስታወሻ» |
| 0:13–0:21 | بحث في النص والوسم والمصدر | Search text, tag and source | በጽሑፍ፣ በመለያና በምንጭ ፍለጋ |
| 0:21–0:30 | اجمع أكثر من شريط | Combine several chips | ብዙ ቺፖችን ያጣምሩ |
| 0:30–0:38 | الأحدث • ترتيب المصحف • الأكثر ثراءً | Recent • Mushaf order • Richest | የቅርብ • በሙስሐፍ ቅደም ተከተል • ብዙ ግቤት ያላቸው |
| 0:38–0:45 | دائرة بعدد مداخل كل آية | A circle with each ayah's entry count | የእያንዳንዱ አያ የግቤት ቁጥር ክብ |
| 0:45–0:51 | اضغط لتفتح دفتر الآية | Press to open the ayah's notebook | የአያውን ማስታወሻ ለመክፈት ይጫኑ |
| 0:51–0:57 | دفتر فارغ؟ «افتح المصحف» | Empty? “Open the mushaf” | ባዶ ነው? «ሙስሐፉን ክፈት» |
| 0:57–1:02 | غدًا: فهرس الموضوعات | Tomorrow: the topic index | ነገ፦ የርዕሶች ማውጫ |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P10 (Medium): the Quran notebook has no export or share.
- LRN-P11 (Medium): the chip row scrolls sideways only; on Windows use Shift+wheel.
- LRN-P22 (Low): «الآيات الأكثر ثراءً» quietly falls back to a recent list when a search or chip is active, and stops at 200 ayat. The video sets it with no filter on.
- LRN-P21 (Low): a slow search can show results of an older query.

## Windows vs Android

The chip row scrolls sideways; on Windows use Shift+wheel or a touchpad, on the phone swipe it.

## Changed from the syllabus after checking the code

- The menu entry is «دفتر الآيات» (section title); the screen title is «دفتر القرآن».
- The empty-state button «افتح المصحف» is described, not filmed (it needs an empty profile).

Code: lib/screens/quran_notebook_home_screen.dart (sort PopupMenuButton quran_notebook_sort_*, search quran_notebook_search_hint with 350 ms debounce, chips ayah_entry_question_open / ayah_entry_for_review / ayah_type_*, richest CircleAvatar count, _openAyah reloads, EmptyState empty_open_mushaf); lib/services/app_feature_registry.dart (feat_quran_notebook).
