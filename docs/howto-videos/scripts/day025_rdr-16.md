# Day 25 · RDR-16 · العلامات المرجعية الملوّنة / Page bookmarks in colours

Amharic title: ባለቀለም የገጽ ምልክቶች (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** علّم صفحاتك بألوان: لونًا لكل ختمة أو لكل غرض.
- **English:** Mark your pages in colours: one colour per khatma or per purpose.
- **Amharic (needs native check):** ገጾችዎን በቀለም ምልክት ያድርጉ፤ ለእያንዳንዱ ኸትማ ወይም ዓላማ አንድ ቀለም።

## Before recording

- Mushaf home in Arabic, vertical view, on page 2, bars showing, no khatma strip needed.
- No bookmarks: with the app closed, back up %APPDATA%\com.sunnahinstitute\talib_alilm_app\shared_preferences.json and remove "flutter.mushaf_bookmarks_v1".
- Dry run: note the y of the colour circles with no bookmark (BM_GREEN_EMPTY) and with one (BM_BLUE_ONE), and where the ribbon hangs (RIBBON).
- After recording: remove both bookmarks (or restore the backup).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | علّم صفحاتك بألوان: لونًا لكل ختمة أو لكل غرض. | Mark your pages in colours: one colour per khatma or per purpose. |
| 0:06–0:14 | اضغط أيقونة العلامة في الأعلى. تظهر خمسة ألوان: أحمر، وذهبي، وأخضر، وأزرق، وبنفسجي. | Tap the bookmark icon at the top. Five colours show: red, gold, green, blue and purple. |
| 0:14–0:22 | اختر الأخضر: تُغلق النافذة، وتصير الأيقونة خضراء، وتتدلّى شريطة خضراء أعلى الصفحة. | Pick green: the sheet closes, the icon turns green, and a green ribbon hangs at the top of the page. |
| 0:22–0:29 | انتقل إلى صفحة أخرى، وعلّمها بالأزرق. | Go to another page and mark it blue. |
| 0:29–0:38 | افتح العلامة مرة أخرى: تحت الألوان قائمة «العلامات المرجعية» بكل صفحة وسورتها. اضغط صفًّا لتنتقل إليه. | Open the bookmark again: under the colours, the “Bookmarks” list with each page and its surah. Tap a row to jump there. |
| 0:38–0:46 | في الصفحة المعلّمة يظهر زر «إزالة العلامة»، ولكل صف زر حذف صغير. | On a bookmarked page there is a “Remove bookmark” button, and each row has a small delete button. |
| 0:46–0:56 | أو اضغط الشريطة على الصفحة نفسها: تُزال العلامة، وتظهر رسالة فيها «تراجع» إن أخطأت. | Or tap the ribbon on the page itself: the bookmark goes, and a message offers “Undo” in case of a mistake. |
| 0:56–1:04 | اضغط «تراجع» فتعود العلامة. غدًا: المفضلة ودفتر القرآن. | Tap “Undo” and the bookmark is back. Tomorrow: favourites and the Quran notebook. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 2 | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | bookmark «ضع علامة على هذه الصفحة» | click | name: ضع علامة على هذه الصفحة (fallback [-416, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | Bookmark sheet | title «ضع علامة على هذه الصفحة (٢)» and the five circles | hover | text: ضع علامة على هذه الصفحة | 6.0 s |  |
| 4 | 0:14 | Bookmark sheet | green circle (middle) | click | fraction: [0.5, 0.8] | 3.0 s | Sheet closes; the top icon turns green; a green ribbon hangs at the top of page 2. |
| 5 | 0:17 | Mushaf (home), page 2 | green ribbon | hover | fraction: [0.5, 0.11] | 5.0 s |  |
| 6 | 0:22 | Mushaf (home) | keyboard | key `Left` |  | 2.0 s | Next page (page 3). |
| 7 | 0:24 | Mushaf (home), page 3 | bookmark icon | click | name: ضع علامة على هذه الصفحة (fallback [-416, 24] px from top-right) | 2.0 s |  |
| 8 | 0:26 | Bookmark sheet | blue circle (fourth from the right) | click | fraction: [0.33, 0.74] | 3.0 s |  |
| 9 | 0:29 | Mushaf (home), page 3 | bookmark icon | click | name: ضع علامة على هذه الصفحة (fallback [-416, 24] px from top-right) | 2.0 s |  |
| 10 | 0:31 | Bookmark sheet | list «العلامات المرجعية (٢)» | hover | text: العلامات المرجعية | 3.0 s |  |
| 11 | 0:34 | Bookmark sheet | row «صفحة ٢» (سورة البقرة) | click | text: صفحة ٢ | 4.0 s | Jumps back to page 2. |
| 12 | 0:38 | Mushaf (home), page 2 | bookmark icon (green) | click | name: ضع علامة على هذه الصفحة (fallback [-416, 24] px from top-right) | 2.0 s |  |
| 13 | 0:40 | Bookmark sheet | «إزالة العلامة» under the circles | hover | text: إزالة العلامة | 4.0 s | Each list row also has a ✕ with the same tooltip. |
| 14 | 0:44 | Bookmark sheet | keyboard | key `Escape` |  | 2.0 s |  |
| 15 | 0:46 | Mushaf (home), page 2 | green ribbon on the page | click | fraction: [0.5, 0.11] | 3.0 s | Message «أُزيلت العلامة · صفحة ٢» with «تراجع» for 4 s — the next step must come before it fades. |
| 16 | 0:49 | Mushaf (home) | «تراجع» in the message | click | text: تراجع | 15.0 s | Pressed early so the 4-second message is still up; the ribbon comes back. Hold to the end. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | علامات بألوان | Bookmarks in colours | ባለቀለም ምልክቶች |
| 0:06–0:14 | خمسة ألوان | Five colours | አምስት ቀለሞች |
| 0:14–0:22 | الأخضر ← شريطة خضراء على الصفحة | Green → a green ribbon on the page | አረንጓዴ → በገጹ ላይ አረንጓዴ ሪባን |
| 0:22–0:29 | صفحة أخرى بالأزرق | Another page in blue | ሌላ ገጽ በሰማያዊ |
| 0:29–0:38 | «العلامات المرجعية»: اضغط صفًّا لتنتقل | “Bookmarks”: tap a row to jump | «ምልክቶች»፦ ለመሄድ ረድፍ ይንኩ |
| 0:38–0:46 | «إزالة العلامة» | “Remove bookmark” | «ምልክቱን አስወግድ» |
| 0:46–0:56 | اضغط الشريطة ← «أُزيلت العلامة» | Tap the ribbon → “Bookmark removed” | ሪባኑን ይንኩ → «ምልክቱ ተወግዷል» |
| 0:56–1:04 | «تراجع» يعيدها • غدًا: المفضلة | “Undo” brings it back • Tomorrow: favourites | «ቀልብስ» ይመልሰዋል • ነገ፦ ተወዳጆች |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P12 (Low): ☰ → «العلامات المرجعية» opens an older list that can only jump, not remove (tomorrow's video).
- RDR-P15 (Low): the list's surah names are Arabic in every UI language.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The sheet title carries the page: «ضع علامة على هذه الصفحة (٢)»; the list header is «العلامات المرجعية (N)»; rows read «صفحة N» with «سورة …».
- The ribbon's undo message lasts 4 seconds, so «تراجع» is pressed at t=49 while the narration still describes it.

Code: lib/screens/mushaf_semantic_reader_screen.dart (_bookmarkSheet: mushaf_bookmark_page, bm_color_0–4 (_bookmarkColors red, gold, green, blue, purple), bm_remove_here mushaf_bookmark_remove, mushaf_bookmarks, bm_row / bm_delete; _removeBookmark: mushaf_bookmark_removed + undo_action, 4 s; ribbon bm_ribbon_N in _pageBody; top-bar icon colour; _bookmarksPrefKey mushaf_bookmarks_v1).
