# Day 176 · LIB-20 · مكتبتي في التراث / My library: favourites, recent, notes

Amharic title: የእኔ ቤተ መጻሕፍት፦ ተወዳጆች፣ በቅርብ የተነበቡ፣ ማስታወሻዎች (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كتبك المفضلة وآخر ما قرأت، في شاشة واحدة.
- **English:** Your favourite books and what you read last, on one screen.
- **Amharic (needs native check):** የሚወዷቸው መጻሕፍትና በመጨረሻ ያነበቡት፣ በአንድ ገጽ ላይ።

## Before recording

- Mushaf home, Arabic. Before recording, so the tabs are not empty: open «مكتبة التراث» → «الكتب الكاملة بلا إنترنت» → «مدارج السالكين» → «افتح الكتاب»; on the book page tap the bookmark icon (book favourite); «بدء القراءة», go to any page (e.g. Ctrl+G → 25) and tap the bookmark icon in the reader (page favourite). That also fills «قرأت مؤخرًا».
- «ملاحظاتي» shows only notes saved by older versions of the app (LIB-P1), so on this profile it shows its empty message. That is what the video shows.
- Leave the favourites in place afterwards; day 177 does not need them but they do no harm.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كتبك المفضلة وآخر ما قرأت، في شاشة واحدة. | Your favourite books and what you read last, on one screen. |
| 0:06–0:14 | افتح «مكتبة التراث» من القائمة. في أعلاها أيقونة «المفضلة»، اضغطها. | Open the Turath library from the menu. At its top is the Favourites icon; press it. |
| 0:14–0:23 | تفتح شاشة بثلاثة تبويبات. في «المفضلة» الكتب التي حفظتها، والصفحات مع رقم كل صفحة. | A screen with three tabs opens. Favourites holds the books you saved, and pages with each page number. |
| 0:23–0:31 | اضغط كتابًا فتفتح صفحة الكتاب. واضغط صفحة محفوظة فيفتح القارئ عليها مباشرة. | Press a book and its book page opens. Press a saved page and the reader opens right on it. |
| 0:31–0:40 | تبويب «قرأت مؤخرًا»: كل كتاب معه «آخر قراءة: صفحة» ورقمها. اضغطه لتكمل من حيث توقفت. | The Recently read tab: each book with “Last read: page” and its number. Press it to carry on where you stopped. |
| 0:40–0:49 | تبويب «ملاحظاتي» يعرض ملاحظات الإصدارات السابقة فقط. ملاحظاتك الجديدة تجدها في «دفتر الفوائد». | The My notes tab shows only notes from earlier versions. Your new notes are in the Study notebook. |
| 0:49–0:55 | وإذا كان التبويب فارغًا ترى زر «افتح مكتبة التراث». | When a tab is empty you see the button “Open the Turath library”. |
| 0:55–1:00 | غدًا: «اقتباساتي وفوائدي». | Tomorrow: My quotes and my benefits. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.2 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.2 | Side menu › search | search box | type `مكتبة التراث` | focused:  | 1.2 s | Type at a human pace, or paste. |
| 5 | 0:10 | Side menu › search | result «مكتبة التراث» | click | text: مكتبة التراث | 1.5 s | Click the result row in the list, not the text typed in the box. |
| 6 | 0:12 | Library shell › «المكتبة التراثية» | bookmarks icon «المفضلة» (left end of the app bar, under the tab strip) | click | name: المفضلة (fallback [-512, 74] px from top-right) | 1.5 s |  |
| 7 | 0:14 | My library tabs (title «المكتبة التراثية») | first favourite row (a book with a 3D cover) | hover | fraction: [0.5, 0.27] | 8.0 s | Rows: the book «مدارج السالكين» and a page row with «ص N» under it. |
| 8 | 0:23 | My library › المفضلة | book row «مدارج السالكين» | click | text: مدارج السالكين | 2.5 s | Book page opens inside the tab. |
| 9 | 0:26 | Book page | back arrow | click | name: رجوع (fallback [-28, 74] px from top-right) | 1.0 s |  |
| 10 | 0:27.5 | My library › المفضلة | page row (the one with «ص N» under it) | click | fraction: [0.5, 0.36] | 2.0 s | Reader opens on that page. |
| 11 | 0:30 | Reader | back arrow | click | name: رجوع (fallback [-28, 74] px from top-right) | 1.0 s |  |
| 12 | 0:31.5 | My library | tab «قرأت مؤخرًا» | click | text: قرأت مؤخرًا | 1.0 s |  |
| 13 | 0:33 | My library › قرأت مؤخرًا | «آخر قراءة: صفحة N» under the book | hover | text: آخر قراءة: صفحة | 6.5 s |  |
| 14 | 0:40 | My library | tab «ملاحظاتي» | click | text: ملاحظاتي | 1.0 s |  |
| 15 | 0:42 | My library › ملاحظاتي | empty message «لا توجد ملاحظات بعد» | hover | text: لا توجد ملاحظات بعد | 7.0 s |  |
| 16 | 0:50 | My library › ملاحظاتي | button «افتح مكتبة التراث» | hover | text: افتح مكتبة التراث | 10.0 s | Hover only (LIB-P18: it stacks a second library inside the tab). |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | المفضلة وآخر قراءة في مكان واحد | Favourites and last reads in one place | ተወዳጆችና የመጨረሻ ንባብ በአንድ ቦታ |
| 0:06–0:14 | «مكتبة التراث» ← أيقونة «المفضلة» | Turath library → Favourites icon | የቱራስ ቤተ መጻሕፍት → የተወዳጆች አዶ |
| 0:14–0:23 | «المفضلة»: كتب وصفحات | Favourites: books and pages | ተወዳጆች፦ መጻሕፍትና ገጾች |
| 0:23–0:31 | كتاب ← صفحته • صفحة ← القارئ | Book → its page • Page → the reader | መጽሐፍ → ገጹ • ገጽ → አንባቢው |
| 0:31–0:40 | «قرأت مؤخرًا»: أكمل من حيث توقفت | Recently read: carry on where you stopped | በቅርብ የተነበቡ፦ ካቆሙበት ይቀጥሉ |
| 0:40–0:49 | الملاحظات الجديدة في «دفتر الفوائد» | New notes live in the Study notebook | አዲስ ማስታወሻዎች በጥናት ደብተሩ ውስጥ ናቸው |
| 0:49–0:55 | تبويب فارغ ← «افتح مكتبة التراث» | Empty tab → “Open the Turath library” | ባዶ ትር → «የቱራስ ቤተ መጻሕፍትን ክፈት» |
| 0:55–1:00 | غدًا: «اقتباساتي وفوائدي» | Tomorrow: My quotes and my benefits | ነገ፦ ጥቅሶቼና ጥቅሞቼ |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P1 (Medium): «ملاحظاتي» (and «اقتباساتي») show only pre-migration notes; nothing new lands there, so the tab is empty on a new profile.
- LIB-P10 (Low): the icon says «المفضلة» but opens a screen titled «المكتبة التراثية», the same title as the library under it.
- LIB-P5 (Medium): the 🗑 on an old note deletes at once, with no confirm or undo (not shown).
- LIB-P18 (Low): «افتح مكتبة التراث» pushes a second library inside the desktop tab.
- LIB-P9 (Low): «ص» is hardcoded Arabic in the page-favourite row.

## Windows vs Android

Same screen on both; on Windows it opens inside the library tab strip.

## Changed from the syllabus after checking the code

- Notes tab: new notes never appear there (LIB-P1), so the video shows its empty state and points to «دفتر الفوائد» instead of editing and deleting a note.
- On Windows the library opens in the desktop shell (turathLibraryEntry), so the icon sits under the tab strip.

Code: lib/screens/turath_library_screen.dart:94-98 (tooltip turath_favorites_title); lib/screens/turath_my_library_screen.dart:67-89 (tabs), :91-160 (favourites, recent with turath_last_read_label), :137-183 (notes, empty_open_turath); lib/screens/desktop/desktop_library_screen.dart:13 (turathLibraryEntry).
