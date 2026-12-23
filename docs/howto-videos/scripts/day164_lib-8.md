# Day 164 · LIB-8 · حفظ الصفحة في المفضلة / Bookmark a page

Amharic title: ገጽን በተወዳጆች ማስቀመጥ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** علامة الصفحة تعيدك إلى صفحة بعينها، لا إلى الكتاب كله.
- **English:** A page bookmark takes you back to one exact page, not to the whole book.
- **Amharic (needs native check):** የገጽ ዕልባት ወደ መጽሐፉ ሁሉ ሳይሆን ወደ አንድ ትክክለኛ ገጽ ይመልስዎታል።

## Before recording

- Start in the reader of the day-160 book, opened as library › «الأقسام» › «العقيدة» › first book › «بدء القراءة», so four Esc presses lead back to the library home. Internet on: the library catalogue, book pages and online search come from turath.io.
- Reader on page 12, not yet bookmarked (outline icon). The book itself is in «المفضلة» since day 160.
- Leave page 12 bookmarked at the end: day 176 opens it from «المفضلة».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | علامة الصفحة تعيدك إلى صفحة بعينها، لا إلى الكتاب كله. | A page bookmark takes you back to one exact page, not to the whole book. |
| 0:06–0:13 | في القارئ اضغط أيقونة العلامة بجانب العدسة، فتمتلئ: حُفظت هذه الصفحة. | In the reader, press the bookmark icon next to the magnifier; it fills: this page is saved. |
| 0:13–0:21 | ارجع إلى واجهة المكتبة. على ويندوز يكفي «Esc» عدّة مرات، وعلى الهاتف زر الرجوع. | Go back to the library home. On Windows, Esc a few times; on the phone, the back button. |
| 0:21–0:28 | اضغط أيقونة «المفضلة» في الأعلى، وافتح تبويب «المفضلة». | Press the Favorites icon at the top and open the Favorites tab. |
| 0:28–0:37 | الكتب تظهر بغلاف صغير، والصفحات بعلامة ورقمها: «ص» ثم رقم الصفحة. | Books show with a small cover, pages with a bookmark and their number: “p.” then the page. |
| 0:37–0:44 | اضغط الصفحة، فيفتح القارئ عليها مباشرة. | Click the page and the reader opens right on it. |
| 0:44–0:53 | ولإزالتها اضغط العلامة الممتلئة مرة أخرى. وهنا نعيدها، لنستعملها لاحقًا. | To remove it, press the filled bookmark again. Here we put it back to use later. |
| 0:53–1:00 | غدًا: البحث داخل الكتاب. | Tomorrow: searching inside the book. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Reader, page 12 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Reader | bookmark outline icon (third from the left in the app bar, no tooltip) | click | offset_from_top_left_px: [120, 74] | 4.0 s | Icon fills. |
| 3 | 0:14 | Reader → book page → category → categories → library | keyboard Esc (back) | key `Escape` |  | 0.8 s |  |
| 4 | 0:15 | Reader → book page → category → categories → library | keyboard Esc (back) | key `Escape` |  | 0.8 s |  |
| 5 | 0:16 | Reader → book page → category → categories → library | keyboard Esc (back) | key `Escape` |  | 0.8 s |  |
| 6 | 0:17 | Reader → book page → category → categories → library | keyboard Esc (back) | key `Escape` |  | 0.8 s |  |
| 7 | 0:18.5 | Heritage Library «المكتبة التراثية» | tile «دفتر الفوائد» | wait_for | text: كل ما ظللته ودوّنته | 2.0 s |  |
| 8 | 0:22 | Heritage Library | bookmarks icon «المفضلة» (top left) | click | name: المفضلة | 1.5 s |  |
| 9 | 0:24.5 | My library (title «المكتبة التراثية») | tab «المفضلة» | click | text: المفضلة | 2.5 s | Already the first tab; the click just shows it. |
| 10 | 0:29 | My library › «المفضلة» | book entry with a small 3D cover | hover | fraction: [0.5, 0.27] | 3.0 s | Order is by date saved; check in the dry run. |
| 11 | 0:32.5 | My library › «المفضلة» | page entry «ص 12» | hover | text: ص 12 | 4.0 s |  |
| 12 | 0:38 | My library › «المفضلة» | page entry «ص 12» | click | text: ص 12 | 2.0 s |  |
| 13 | 0:40.5 | Reader, page 12 | filled bookmark icon | hover | offset_from_top_left_px: [120, 74] | 3.0 s |  |
| 14 | 0:45 | Reader, page 12 | bookmark icon | click | offset_from_top_left_px: [120, 74] | 3.0 s | Empties: removed. |
| 15 | 0:49 | Reader, page 12 | bookmark icon | click | offset_from_top_left_px: [120, 74] | 3.0 s | Filled again; keep for day 176. |
| 16 | 0:53 | Reader, page 12 | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | علامة لصفحة بعينها | A bookmark for one page | ለአንድ ገጽ ዕልባት |
| 0:06–0:13 | أيقونة العلامة ← تمتلئ | Bookmark icon → it fills | የዕልባት አዶ → ይሞላል |
| 0:13–0:21 | ويندوز: Esc للرجوع | Windows: Esc to go back | ዊንዶውስ፦ ለመመለስ Esc |
| 0:21–0:28 | «المفضلة» ← تبويب «المفضلة» | “Favorites” → “Favorites” tab | «ተወዳጆች» → የ«ተወዳጆች» ትር |
| 0:28–0:37 | كتاب بغلاف • صفحة بـ«ص N» | Book with cover • page with “p. N” | መጽሐፍ በሽፋን • ገጽ በ«ገጽ N» |
| 0:37–0:44 | اضغط الصفحة ← القارئ عليها | Click the page → reader on it | ገጹን ይጫኑ → አንባቢው በእሱ ላይ |
| 0:44–0:53 | اضغط مرة أخرى لإزالتها | Press again to remove | ለማስወገድ እንደገና ይጫኑ |
| 0:53–1:00 | غدًا: البحث داخل الكتاب | Tomorrow: search inside the book | ነገ፦ በመጽሐፉ ውስጥ መፈለግ |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P8 (Low): the reader's bookmark and search icons have no tooltip; found by position.
- LIB-P10 (Low): the «المفضلة» icon opens a three-tab screen titled «المكتبة التراثية», the same title as the library home.
- LIB-P1 (Medium): the third tab «ملاحظاتي» shows only notes saved before study marks; not used here.
- LIB-P9 (Low): «ص» in the favourites list is hardcoded Arabic.

## Windows vs Android

Same on both. Windows: Esc (or Alt+←) goes back inside the library tab; phone: the back button.

## Changed from the syllabus after checking the code

- The bookmark sits between the magnifier and the headphones; in RTL it is the third icon from the left.
- Friday check: LIB-P1 / LIB-P10 (Medium / Low) may rename the my-library screen (e.g. «مكتبتي في التراث») or change its «ملاحظاتي» tab; re-check the title in steps 24-38.

Code: lib/screens/turath_reader_screen.dart (_toggleFavoritePage, bookmark / bookmark_outline); lib/screens/turath_library_screen.dart (bookmarks icon tooltip turath_favorites_title → TurathMyLibraryScreen); lib/screens/turath_my_library_screen.dart (_buildFavorites: Book3D for books, bookmark icon + «ص N» for pages); lib/screens/desktop/desktop_library_screen.dart (Esc / Alt+← → _back).
