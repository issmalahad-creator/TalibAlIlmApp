# Day 162 · LIB-6 · التنقل بين الصفحات / Turning pages in the reader

Amharic title: በአንባቢው ውስጥ ገጾችን መገልበጥ (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** التنقّل في القارئ سهل: أسفل الصفحة كل ما تحتاجه.
- **English:** Moving around the reader is easy: everything you need is at the bottom of the page.
- **Amharic (needs native check):** በአንባቢው ውስጥ መንቀሳቀስ ቀላል ነው፦ የሚያስፈልግዎ ሁሉ ከገጹ ግርጌ ነው።

## Before recording

- Start in the reader of the day-160 book, opened as library › «الأقسام» › «العقيدة» › first book › «بدء القراءة», so four Esc presses lead back to the library home. Internet on: the library catalogue, book pages and online search come from turath.io.
- Open the reader on page 12 (use «اذهب إلى صفحة»), so next/previous and go-to show clear changes.
- Prefer a printed edition (an offline «الكتب الكاملة بلا إنترنت» book shows «ج N · ص N» under the number); if the day-160 book shows no such line, the narration still holds ('for printed editions').
- Afterwards go back to page 12 for days 163-169.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | التنقّل في القارئ سهل: أسفل الصفحة كل ما تحتاجه. | Moving around the reader is easy: everything you need is at the bottom of the page. |
| 0:06–0:13 | في أعلى الصفحة عنوان الباب الذي أنت فيه، بخط عريض في الوسط. | At the top of the page is the chapter you're in, in bold, centred. |
| 0:13–0:21 | اضغط «الصفحة التالية» في أسفل اليسار، فتأتي الصفحة بعدها. و«الصفحة السابقة» في أسفل اليمين تعيدك. | Press “Next Page” at the bottom left for the page after. “Previous Page” at the bottom right takes you back. |
| 0:21–0:30 | في الوسط رقم الصفحة. وتحته في الطبعات المطبوعة: «ج» و«ص»، أي الجزء والصفحة كما في الكتاب الورقي، لتنقل منه بدقّة. | In the middle is the page number. Under it, for printed editions: volume and page as in the paper book, so you can cite exactly. |
| 0:30–0:39 | اضغط رقم الصفحة: تظهر نافذة «اذهب إلى صفحة». اكتب الرقم، بالأرقام العربية أو اللاتينية، ثم «اذهب». | Click the page number: the “Go to page” box appears. Type the number, Arabic or Latin digits, then “Go”. |
| 0:39–0:48 | وعلى ويندوز: السهم الأيسر للصفحة التالية، والأيمن للسابقة، و«Ctrl+G» للذهاب إلى صفحة. | On Windows: the left arrow for the next page, the right arrow for the previous one, and Ctrl+G to go to a page. |
| 0:48–0:53 | وتدوير العجلة في آخر الصفحة يقلبها أيضًا. | And turning the wheel at the end of a page turns it too. |
| 0:53–0:58 | غدًا: حجم الخط والوضع الليلي. | Tomorrow: text size and night mode. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Reader (title = book name), page 12 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Reader | bold heading at the top of the page | hover | fraction: [0.5, 0.13] | 5.0 s | Some pages have no heading; then hover the first line. |
| 3 | 0:14 | Reader | button «الصفحة التالية» (bottom left) | click | text: الصفحة التالية | 2.5 s | Page 13 loads. |
| 4 | 0:18 | Reader, page 13 | button «الصفحة السابقة» (bottom right) | click | text: الصفحة السابقة | 2.5 s | Back on page 12. |
| 5 | 0:22 | Reader, page 12 | page number in the middle of the bottom bar | hover | offset_from_bottom_center_px: [0, -36] | 3.0 s |  |
| 6 | 0:26 | Reader | line «ج N · ص N» under the number (printed editions only) | hover | offset_from_bottom_center_px: [0, -20] | 3.5 s |  |
| 7 | 0:31 | Reader | page number | click | offset_from_bottom_center_px: [0, -36] | 1.0 s |  |
| 8 | 0:32.5 | Dialog «اذهب إلى صفحة» | number box (holds the current page) | key `Ctrl+A` | focused:  | 0.5 s |  |
| 9 | 0:34 | Dialog «اذهب إلى صفحة» | number box | type `٢٠` | focused:  | 1.5 s | Arabic-Indic digits on purpose; Latin 20 works the same (parseAnyDigits). |
| 10 | 0:36.5 | Dialog «اذهب إلى صفحة» | button «اذهب» (bottom of the dialog) | click | text: اذهب | 2.0 s | The dialog title «اذهب إلى صفحة» also contains «اذهب»: take the button, not the title. |
| 11 | 0:40 | Reader, page 20 | keyboard ← (next page) | key `Left` |  | 2.0 s |  |
| 12 | 0:42.5 | Reader, page 21 | keyboard → (previous page) | key `Right` |  | 2.0 s |  |
| 13 | 0:45 | Reader, page 20 | keyboard Ctrl+G | key `Ctrl+G` |  | 1.5 s | The «اذهب إلى صفحة» box opens. |
| 14 | 0:47 | Dialog «اذهب إلى صفحة» | «إلغاء» | click | text: إلغاء | 0.8 s |  |
| 15 | 0:49 | Reader | page text: wheel down to the end, then one more notch | scroll {'direction': 'down', 'clicks': 12} | fraction: [0.5, 0.55] | 4.0 s | The notch at the end turns to the next page (one turn per 450 ms). |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | التنقّل أسفل الصفحة | Navigation at the bottom | መንቀሳቀሻው ከግርጌ |
| 0:06–0:13 | العنوان: الباب الذي أنت فيه | Heading: the chapter you're in | ርዕስ፦ ያሉበት ምዕራፍ |
| 0:13–0:21 | «الصفحة التالية» • «الصفحة السابقة» | “Next Page” • “Previous Page” | «ቀጣይ ገጽ» • «ቀዳሚ ገጽ» |
| 0:21–0:30 | «ج N · ص N» = الجزء والصفحة المطبوعة | “vol · p” = the printed volume and page | «ቅጽ · ገጽ» = የታተመው ቅጽ እና ገጽ |
| 0:30–0:39 | اضغط الرقم ← «اذهب إلى صفحة» | Click the number → “Go to page” | ቁጥሩን ይጫኑ → «ወደ ገጽ ሂድ» |
| 0:39–0:48 | ويندوز: ← التالية • → السابقة • Ctrl+G | Windows: ← next • → previous • Ctrl+G | ዊንዶውስ፦ ← ቀጣይ • → ቀዳሚ • Ctrl+G |
| 0:48–0:53 | العجلة في آخر الصفحة تقلبها | Wheel at the page end turns it | በገጹ መጨረሻ መሽከርከሪያው ይገለብጣል |
| 0:53–0:58 | غدًا: حجم الخط والوضع الليلي | Tomorrow: text size and night mode | ነገ፦ የፊደል መጠን እና የሌሊት ሁነታ |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P2 (Medium): on an online book «الصفحة التالية» is never disabled; past the last page the reader shows a network error instead of 'end of book'.

## Windows vs Android

Windows adds ← / → and PgDn / PgUp, Ctrl+G and the wheel at the page end; on the phone only the buttons and the page number.

## Changed from the syllabus after checking the code

- Friday check: LIB-P2 (Medium) may disable «الصفحة التالية» on the last page and add an end-of-book message; not shown here, but re-check the bottom bar.
- Go-to is typed in Arabic-Indic digits (٢٠) to show that both digit styles work.

Code: lib/screens/turath_reader_screen.dart (_step, _goToPage, _pickPage turath_go_to_page / go_action, _buildNavBar previous_page_action / next_page_action / bk_vol_short · bk_page_short, headings.last); lib/widgets/reading_keys.dart (← next, → previous, PgDn/PgUp, Ctrl+G, wheel at the edge, 450 ms cooldown).
