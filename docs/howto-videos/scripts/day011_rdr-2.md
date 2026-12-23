# Day 11 · RDR-2 · تقليب الصفحات وطريقة العرض / Turning pages and choosing the view

Amharic title: ገጾችን መገልበጥ እና አቀራረብን መምረጥ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** طريقتان لقراءة المصحف، وعدة طرق لتقليب الصفحات.
- **English:** Two ways to read the Mushaf, and several ways to turn the page.
- **Amharic (needs native check):** ሙስሐፉን ለማንበብ ሁለት መንገዶች፣ ገጽ ለመገልበጥ ደግሞ በርካታ መንገዶች።

## Before recording

- Mushaf home in Arabic, vertical view («المصحف الرأسي», the default), bars showing, page 2 or 3.
- The video ends back in vertical view.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | طريقتان لقراءة المصحف، وعدة طرق لتقليب الصفحات. | Two ways to read the Mushaf, and several ways to turn the page. |
| 0:06–0:14 | تبدأ في «المصحف الرأسي»: مرّر بعجلة الفأرة أو بإصبعك، فتتبع الصفحات بعضها في عمود واحد. | You start in “Vertical scroll”: roll the mouse wheel or swipe, and the pages follow one another in a single column. |
| 0:14–0:22 | اضغط زر «قائمة المصحف». في أعلاها «طريقة عرض المصحف»؛ اختر «المصحف الأفقي»، ثم أغلق القائمة. | Press the “Mushaf menu” button. At the top is “Mushaf view”; choose “Page swipe”, then close the menu. |
| 0:22–0:32 | الآن تقلّب صفحة صفحة. على ويندوز: السهم الأيسر للتالية، والأيمن للسابقة، أو Page Down وPage Up، أو عجلة الفأرة. | Now you turn one page at a time. On Windows: Left arrow for next, Right for previous, or Page Down and Page Up, or the mouse wheel. |
| 0:32–0:39 | وعلى الهاتف اسحب الصفحة جانبًا. ولاحظ أن اسم الجزء والسورة في الأعلى يتغيّر. | On the phone, swipe the page sideways. Notice the juzʼ and surah name at the top change. |
| 0:39–0:47 | للرجوع افتح القائمة واختر «المصحف الرأسي». والتطبيق يتذكّر اختيارك في المرة القادمة. | To go back, open the menu and choose “Vertical scroll”. The app remembers your choice next time. |
| 0:47–0:55 | والأسهم تعمل في العرضين، أما سحب الصفحة بالفأرة فلا يعمل على ويندوز. | The arrow keys work in both views, but dragging the page with the mouse doesn't work on Windows. |
| 0:55–1:00 | غدًا: العودة إلى حيث توقفت. | Tomorrow: coming back to where you stopped. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), vertical | (hold) | wait |  | 6.0 s |  |
| 2 | 0:07 | Mushaf (home), vertical | page | scroll {'direction': 'down', 'clicks': 8} | fraction: [0.5, 0.55] | 4.0 s | Slowly; the gap between pages and the next page show. |
| 3 | 0:14 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.0 s |  |
| 4 | 0:15 | Mushaf menu | title «طريقة عرض المصحف» | wait_for | text: طريقة عرض المصحف | 2.0 s |  |
| 5 | 0:17 | Mushaf menu | segment «المصحف الأفقي» | click | text: المصحف الأفقي | 2.0 s |  |
| 6 | 0:20 | Mushaf menu | dimmed area above the menu card | click | fraction: [0.5, 0.06] | 1.5 s | Closes the menu (Esc also works). |
| 7 | 0:23 | Mushaf (home), page swipe | keyboard | key `Left` |  | 2.0 s | Next page. |
| 8 | 0:25 | Mushaf (home), page swipe | keyboard | key `Left` |  | 2.0 s |  |
| 9 | 0:27 | Mushaf (home), page swipe | keyboard | key `Right` |  | 2.0 s | Previous page. |
| 10 | 0:29 | Mushaf (home), page swipe | keyboard | key `PageDown` |  | 1.5 s |  |
| 11 | 0:30 | Mushaf (home), page swipe | page | scroll {'direction': 'down', 'clicks': 1} | fraction: [0.5, 0.55] | 2.0 s | One notch turns one page. |
| 12 | 0:33 | Mushaf (home), page swipe | juzʼ and surah title | hover | offset_from_top_right_px: [-110, 24] | 6.0 s |  |
| 13 | 0:40 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 14 | 0:42 | Mushaf menu | segment «المصحف الرأسي» | click | text: المصحف الرأسي | 2.0 s |  |
| 15 | 0:44 | Mushaf menu | dimmed area above the menu card | click | fraction: [0.5, 0.06] | 3.0 s |  |
| 16 | 0:48 | Mushaf (home), vertical | keyboard | key `Left` |  | 3.0 s | The arrow also jumps one page in vertical view. |
| 17 | 0:52 | Mushaf (home), vertical | (hold) | wait |  | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | عرضان، وطرق كثيرة للتقليب | Two views, many ways to turn | ሁለት አቀራረቦች፣ ብዙ የመገልበጫ መንገዶች |
| 0:06–0:14 | «المصحف الرأسي»: الصفحات في عمود واحد | “Vertical scroll”: pages in one column | «ቁልቁል ማሸብለል»፦ ገጾች በአንድ ዓምድ |
| 0:14–0:22 | ☰ ← «طريقة عرض المصحف» ← «المصحف الأفقي» | ☰ → “Mushaf view” → “Page swipe” | ☰ → «የሙስሐፍ አቀራረብ» → «ገጽ በገጽ» |
| 0:22–0:32 | ← التالية • → السابقة • PgDn / PgUp • العجلة | ← next • → previous • PgDn / PgUp • wheel | ← ቀጣይ • → ቀዳሚ • PgDn / PgUp • ጎማ |
| 0:32–0:39 | الهاتف: اسحب جانبًا • العنوان يتغيّر | Phone: swipe sideways • the title changes | ስልክ፦ ወደ ጎን ያንሸራትቱ • ርዕሱ ይቀየራል |
| 0:39–0:47 | ارجع إلى «المصحف الرأسي» — يُحفظ اختيارك | Back to “Vertical scroll” — your choice is saved | ወደ «ቁልቁል ማሸብለል» ይመለሱ — ምርጫዎ ይቀመጣል |
| 0:47–0:55 | الأسهم في العرضين • لا سحب بالفأرة | Arrows in both views • no mouse drag | ቀስቶች በሁለቱም • በማውስ መጎተት የለም |
| 0:55–1:00 | غدًا: العودة إلى حيث توقفت | Tomorrow: back to where you stopped | ነገ፦ ወዳቆሙበት መመለስ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P5 (Medium): in «المصحف الأفقي» a mouse drag does not turn the page on Windows; use the keys or the wheel.
- STR-P8 (Medium): Flutter desktop ignores mouse drags for scrolling in general.

## Windows vs Android

Keys and the wheel turning pages only matter on Windows; on the phone you swipe. In vertical view the wheel scrolls rather than turning pages.

## Changed from the syllabus after checking the code

- The ☰ button reads «قائمة المصحف» (draft PR #24).
- The arrow keys and PgUp/PgDn also jump one page in vertical view (they call the same page jump).

Code: lib/screens/mushaf_semantic_reader_screen.dart (_openMenu: mushaf_view_mode, MushafSegmented mushaf_view_vertical / mushaf_view_horizontal, _setVertical saved; ReadingKeys wheelTurnsPages: !_vertical); lib/widgets/reading_keys.dart (←/PgDn next, →/PgUp previous, Ctrl+G).
