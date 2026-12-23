# Day 13 · RDR-4 · تكبير الصفحة / Zooming the page

Amharic title: ገጹን ማጉላት (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Android phone, not the Lenovo.

## Hook

- **Arabic:** تريد خطًا أكبر؟ كبّر صفحة المصحف بإصبعين.
- **English:** Want bigger text? Zoom the Mushaf page with two fingers.
- **Amharic (needs native check):** ትልቅ ፊደል ይፈልጋሉ? የሙስሐፉን ገጽ በሁለት ጣቶች ያጉሉ።

## Before recording

- Record on the Android phone, not the Lenovo: pinch-zoom needs a touch screen.
- App in Arabic on the Mushaf home, vertical view, zoom at 100% (if a % pill shows at the bottom, tap it first), bars showing. Use the phone's screen recorder; crop to the app.
- Taps by text where possible; the two-finger gestures are done by hand (or a uiautomator2 pinch).
- After recording: tap the % pill so the page is back to 100% (the zoom is saved in vertical view).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تريد خطًا أكبر؟ كبّر صفحة المصحف بإصبعين. | Want bigger text? Zoom the Mushaf page with two fingers. |
| 0:06–0:14 | ضع إصبعين على الصفحة وباعد بينهما، فتكبر الصفحة حتى ثلاثة أضعاف حجمها. | Put two fingers on the page and spread them: the page grows up to three times its size. |
| 0:14–0:22 | يظهر في الأسفل شريط صغير فيه نسبة التكبير، مثل مئة وخمسين بالمئة. | A small pill at the bottom shows the zoom, for example one hundred and fifty percent. |
| 0:22–0:31 | حرّك الصفحة المكبّرة بإصبع واحد. وفي العرض الرأسي انزل كما تشاء؛ تبقى الصفحات التالية بالحجم نفسه. | Move around the enlarged page with one finger. In vertical view keep scrolling down; the next pages stay the same size. |
| 0:31–0:38 | اضغط شريط النسبة فتعود الصفحة إلى حجمها الأصلي. | Tap the percentage pill and the page goes back to its normal size. |
| 0:38–0:47 | أو افتح «قائمة المصحف»: يظهر فيها «إعادة حجم الصفحة» ما دامت الصفحة مكبّرة. | Or open the “Mushaf menu”: it shows “Reset page size” while the page is zoomed. |
| 0:47–0:55 | والتكبير يُحفظ في العرض الرأسي. أما على ويندوز فلا يوجد تكبير للصفحة بعد. | The zoom is kept in vertical view. On Windows there is no page zoom yet. |
| 0:55–1:00 | غدًا: «انتقل إلى» بالكتابة. | Tomorrow: “Go to” by typing. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), phone | (hold) | wait |  | 6.0 s |  |
| 2 | 0:07 | Mushaf (home), phone | page: two-finger spread around the middle | drag {'fingers': 2, 'from_gap_px': 120, 'to_gap_px': 360, 'seconds': 1.2} | fraction: [0.5, 0.5] | 2.0 s | Pinch out slowly to about 150–200%. By hand if the automation has no pinch. |
| 3 | 0:14 | Mushaf (home), zoomed | % pill at the bottom centre | wait_for | text: % | 8.0 s |  |
| 4 | 0:23 | Mushaf (home), zoomed | page: one-finger drag sideways | drag {'to_fraction': [0.7, 0.5], 'seconds': 1.0} | fraction: [0.3, 0.5] | 1.5 s |  |
| 5 | 0:26 | Mushaf (home), zoomed | page: one-finger drag up (scroll down) | drag {'to_fraction': [0.5, 0.25], 'seconds': 1.0} | fraction: [0.5, 0.75] | 4.0 s | Repeat once so the next page comes in at the same size. |
| 6 | 0:32 | Mushaf (home), zoomed | % pill | click | text: % | 5.0 s | Back to 100%; the pill disappears. |
| 7 | 0:38 | Mushaf (home), phone | page: two-finger spread | drag {'fingers': 2, 'from_gap_px': 120, 'to_gap_px': 300, 'seconds': 1.0} | fraction: [0.5, 0.5] | 1.0 s |  |
| 8 | 0:40 | Mushaf (home), zoomed | ☰ «قائمة المصحف» (left end of the top bar) | click | fraction: [0.06, 0.05] | 1.5 s |  |
| 9 | 0:42 | Mushaf menu | row «إعادة حجم الصفحة» (under «التصفح التلقائي») | click | text: إعادة حجم الصفحة | 5.0 s | Menu closes; page back to 100%. |
| 10 | 0:48 | Mushaf (home), phone | (hold) | wait |  | 12.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كبّر الصفحة بإصبعين | Zoom the page with two fingers | ገጹን በሁለት ጣቶች ያጉሉ |
| 0:06–0:14 | باعد بين إصبعين — حتى ٣٠٠٪ | Spread two fingers — up to 300% | ሁለት ጣቶችን ያራርቁ — እስከ 300% |
| 0:14–0:22 | شريط النسبة في الأسفل | The zoom pill at the bottom | ከታች ያለው የማጉያ መጠን |
| 0:22–0:31 | حرّك بإصبع واحد • الصفحات التالية بالحجم نفسه | Move with one finger • next pages keep the size | በአንድ ጣት ያንቀሳቅሱ • ቀጣዮቹ ገጾች መጠኑን ይይዛሉ |
| 0:31–0:38 | اضغط النسبة ← الحجم الأصلي | Tap the pill → normal size | መጠኑን ይንኩ → መደበኛ መጠን |
| 0:38–0:47 | ☰ ← «إعادة حجم الصفحة» | ☰ → “Reset page size” | ☰ → «የገጹን መጠን መልስ» |
| 0:47–0:55 | يُحفظ في العرض الرأسي • لا تكبير على ويندوز بعد | Kept in vertical view • no zoom on Windows yet | በቁልቁል አቀራረብ ይቀመጣል • በዊንዶውስ ገና ማጉላት የለም |
| 0:55–1:00 | غدًا: «انتقل إلى» | Tomorrow: “Go to” | ነገ፦ «ወደ … ሂድ» |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P4 (Medium): no zoom on Windows (no Ctrl+wheel, no + / −), while the menu hint says «كبّر الصفحة أو صغّرها بإصبعين».

## Windows vs Android

Needs a touch screen. On Windows the Mushaf page cannot be enlarged yet.

## Changed from the syllabus after checking the code

- The pill shows a zoom icon and «NNN%» (no 🔍 character).
- In swipe view the zoom is not saved; it starts at 100% on the next open.

Code: lib/screens/mushaf_semantic_reader_screen.dart (_maxZoom 3.0, _onPinchUpdate, _resetZoom saves 1 in vertical, % pill shown while _zoomed, menu row mushaf_zoom_reset only if _zoomed, mushaf_zoom_hint); lib/widgets/mushaf/pinch_zoom.dart.
