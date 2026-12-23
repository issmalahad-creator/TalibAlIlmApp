# Day 28 · RDR-19 · وضع التجويد / Tajwīd colouring

Amharic title: የተጅዊድ ቀለም ሁነታ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** شاهد أحكام التجويد ملوّنة على صفحة المصحف.
- **English:** See the tajwīd rules in colour on the Mushaf page.
- **Amharic (needs native check):** የተጅዊድ ሕጎችን በሙስሐፉ ገጽ ላይ በቀለም ይመልከቱ።

## Before recording

- Mushaf home in Arabic on page 2 (al-Baqarah 1–5), bars showing, «وضع التجويد» off, listen bar closed.
- Dry run: with tajweed on, pick a coloured word (e.g. one with a madd) and note its position for the t=44 click.
- After recording: «وضع التجويد» off (the last steps do it; it is remembered).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | شاهد أحكام التجويد ملوّنة على صفحة المصحف. | See the tajwīd rules in colour on the Mushaf page. |
| 0:06–0:14 | من «قائمة المصحف»، في «الخصائص»، فعّل «وضع التجويد». | From the “Mushaf menu”, under “Features”, turn on “Tajwīd colouring”. |
| 0:14–0:21 | تتلوّن الحروف التي عليها أحكام، وتظهر في الأسفل حبّة «تجويد» بنقاط ملوّنة. | Letters that carry a rule are coloured, and a small “Tajwīd” pill with coloured dots shows at the bottom. |
| 0:21–0:30 | اضغطها: «ألوان التجويد»، طبقة دراسية اختيارية لا تغيّر القراءة العادية. لكل لون اسمه وتعريفه. | Tap it: “Tajwīd colours”, an optional study layer that leaves ordinary reading unchanged. Each colour has its name and definition. |
| 0:30–0:37 | ستة ألوان: المدّ، والغنّة، والإخفاء، والقلقلة، والإدغام، والحرف الذي لا يُنطق. | Six colours: madd, ghunnah, ikhfāʾ, qalqalah, idghām, and the silent letter. |
| 0:37–0:44 | اضغط «الدرس» بجانب لون ليفتح درس ذلك الحكم. | Tap “Lesson” beside a colour to open that rule's lesson. |
| 0:44–0:53 | وارجع إلى الصفحة واضغط كلمة ملوّنة: يظهر فوقها «التجويد» واسم الحكم. | Back on the page, tap a coloured word: “Tajwīd” and the rule's name show above it. |
| 0:53–1:02 | أطفئ الوضع من القائمة متى شئت. غدًا: التصفح التلقائي. | Turn the mode off from the menu whenever you like. Tomorrow: auto-scroll. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 2 | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | Mushaf menu | menu list | scroll {'direction': 'down', 'clicks': 10} | fraction: [0.5, 0.65] | 2.0 s |  |
| 4 | 0:10 | Mushaf menu | switch «وضع التجويد» | click | text: وضع التجويد | 2.0 s |  |
| 5 | 0:12 | Mushaf menu | keyboard | key `Escape` |  | 9.0 s | Menu closes; the page shows the colours and the «تجويد» pill at the bottom. |
| 6 | 0:21 | Mushaf (home), tajweed on | pill «تجويد» | click | text: تجويد | 2.0 s |  |
| 7 | 0:23 | Legend «ألوان التجويد» | line «طبقة دراسية اختيارية — لا تغيّر القراءة العادية» | hover | text: طبقة دراسية اختيارية | 7.0 s |  |
| 8 | 0:30 | Legend «ألوان التجويد» | row «القلقلة» (middle of the six) | hover | text: القلقلة | 7.0 s |  |
| 9 | 0:37 | Legend «ألوان التجويد» | «الدرس» on the «المدّ» row (first) | click | text: الدرس | 4.0 s | The madd tajweed lesson opens. |
| 10 | 0:41 | Tajweed lesson | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 3.0 s | Back to the page (the legend is closed). |
| 11 | 0:44 | Mushaf (home), tajweed on | a coloured word (chosen in the dry run) | click | fraction: [0.5, 0.45] | 2.0 s |  |
| 12 | 0:46 | Mushaf (home), tajweed on | label above the word «التجويد: …» | hover | text: التجويد: | 7.0 s | If the word has no rule, the ṣarf line shows instead: pick another word in the dry run. |
| 13 | 0:53 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 14 | 0:55 | Mushaf menu | menu list | scroll {'direction': 'down', 'clicks': 10} | fraction: [0.5, 0.65] | 1.5 s |  |
| 15 | 0:57 | Mushaf menu | switch «وضع التجويد» | click | text: وضع التجويد | 1.5 s |  |
| 16 | 0:59 | Mushaf menu | keyboard | key `Escape` |  | 3.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | التجويد ملوّنًا على الصفحة | Tajwīd in colour on the page | ተጅዊድ በገጹ ላይ በቀለም |
| 0:06–0:14 | «الخصائص» ← «وضع التجويد» | “Features” → “Tajwīd colouring” | «ባሕሪያት» → «የተጅዊድ ቀለም» |
| 0:14–0:21 | حبّة «تجويد» بنقاط ملوّنة | A “Tajwīd” pill with coloured dots | ባለቀለም ነጥቦች ያሉት «ተጅዊድ» |
| 0:21–0:30 | «ألوان التجويد» — طبقة دراسية اختيارية | “Tajwīd colours” — an optional study layer | «የተጅዊድ ቀለሞች» — አማራጭ የጥናት ንብርብር |
| 0:30–0:37 | ستة ألوان لستة أحكام | Six colours, six rule families | ስድስት ቀለሞች ለስድስት ሕጎች |
| 0:37–0:44 | «الدرس» ← درس الحكم | “Lesson” → the rule's lesson | «ትምህርት» → የሕጉ ትምህርት |
| 0:44–0:53 | اضغط كلمة ملوّنة ← اسم الحكم | Tap a coloured word → the rule's name | ባለቀለም ቃል ይንኩ → የሕጉ ስም |
| 0:53–1:02 | غدًا: التصفح التلقائي | Tomorrow: auto-scroll | ነገ፦ ራስ-ሰር ማሸብለል |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P15 (Low): the legend's colour names and definitions are Arabic only in every UI language.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The pill reads «تجويد» with six coloured dots and an up arrow; the legend title is «ألوان التجويد» with «طبقة دراسية اختيارية — لا تغيّر القراءة العادية».
- The six families in code: «المدّ», «الغُنّة والإدغام بغُنّة», «الإخفاء», «القلقلة», «الإدغام», «حرف لا يُنطق».
- Opening «الدرس» closes the legend first, so «رجوع» from the lesson lands on the page.
- In the lesson screen, tapping a rule card now only reads it; a check button marks it learned and can undo it (PR #24, merged). Not shown here.

Code: lib/screens/mushaf_semantic_reader_screen.dart (_setTajweed, _tajweedLegendPill mushaf_tajweed_legend, _openTajweedLegend mushaf_tajweed_legend_title + mushaf_tajweed_mode_hint, _tajweedLegendRow labelAr / defAr / ql_open_lesson → TajweedTierScreen, _loadTajweedCaption ql_domain_tajweed); lib/theme/tajweed_palette.dart (kTajweedCategories); lib/screens/tajweed_tier_screen.dart.
