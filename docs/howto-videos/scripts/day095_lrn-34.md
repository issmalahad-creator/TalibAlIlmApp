# Day 95 · LRN-34 · كتابان جنبًا إلى جنب / Two books side by side

Amharic title: ሁለት መጻሕፍት ጎን ለጎን (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** المتن والشرح معًا على الشاشة، كل منهما في صفحته.
- **English:** The core text and its explanation on screen together, each at its own page.
- **Amharic (needs native check):** ዋናው ጽሑፍና ማብራሪያው በአንድ ጊዜ በማያ ገጹ፣ እያንዳንዱ በራሱ ገጽ።

## Before recording

- Mushaf home. Internet on: both books (زاد المستقنع and الروض المربع) load their pages from Turath online.
- The 540×960 recording window is narrower than 720 px, so the two books are stacked, one above the other, with a horizontal divider. Do not resize the window during the take.
- Divider position for the drag: about fraction [0.5, 0.52] (measure in the dry run).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | المتن والشرح معًا على الشاشة، كل منهما في صفحته. | The core text and its explanation on screen together, each at its own page. |
| 0:06–0:13 | افتح «شجرة الفقه: زاد المستقنع»، واضغط باب «باب الآنية». | Open “Fiqh tree: Zad al-Mustaqniʿ”, and press the chapter “The chapter on vessels”. |
| 0:13–0:20 | في بطاقة الباب اضغط «المتن والشرح جنبًا إلى جنب». | On the chapter card, press “Text and commentary side by side”. |
| 0:20–0:28 | في الأعلى «زاد المستقنع»، وتحته شرحه «الروض المربع»، كلٌّ في صفحة هذا الباب. | At the top Zad al-Mustaqniʿ, below it its commentary al-Rawd al-Murbiʿ, each at this chapter's page. |
| 0:28–0:36 | قلّب صفحة في الكتاب العلوي بـ«الصفحة التالية». الكتاب الآخر يبقى مكانه. | Turn a page in the top book with “Next page”. The other book stays where it is. |
| 0:36–0:44 | اسحب الخط الفاصل بين الكتابين لتكبير أحدهما، بين خُمس المساحة وأربعة أخماسها. | Drag the dividing line to enlarge one of them, between a fifth and four fifths of the space. |
| 0:44–0:52 | وفي نافذة عريضة على الحاسوب يصطفّ الكتابان جنبًا إلى جنب، والفاصل يُسحب يمينًا ويسارًا. | In a wide window on a computer the books sit side by side, and the divider drags left and right. |
| 0:52–1:00 | غدًا نبدأ الحفظ: خريطة حفظك. | Tomorrow we start memorization: your memorization map. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:05 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:06.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:07.5 | Side menu | search box | type `شجرة الفقه` | focused:  | 1.5 s | Type at a human pace; one result «شجرة الفقه: زاد المستقنع» shows. |
| 5 | 0:09.5 | Side menu | result «شجرة الفقه: زاد المستقنع» | click | text: شجرة الفقه: زاد المستقنع | 1.5 s | Menu closes and the section opens. |
| 6 | 0:11 | Fiqh tree «كتاب الطهارة» | chapter node «باب الآنية» | click | text: باب الآنية | 2.5 s | The chapter sheet rises. |
| 7 | 0:14 | Fiqh tree › chapter sheet «كتاب الطهارة · باب الآنية» | button «المتن والشرح جنبًا إلى جنب» | hover | text: المتن والشرح جنبًا إلى جنب | 2.5 s |  |
| 8 | 0:17 | Fiqh tree › chapter sheet | button «المتن والشرح جنبًا إلى جنب» | click | text: المتن والشرح جنبًا إلى جنب | 3.0 s | Two Turath readers open stacked; wait until both pages load. |
| 9 | 0:20 | Two books «كتاب الطهارة · باب الآنية» | top pane (زاد المستقنع) | hover | fraction: [0.5, 0.25] | 4.0 s |  |
| 10 | 0:24 | Two books | bottom pane (الروض المربع) | hover | fraction: [0.5, 0.75] | 4.0 s |  |
| 11 | 0:28 | Two books | «الصفحة التالية» in the top pane's bottom bar (left end) | hover | fraction: [0.16, 0.48] | 1.5 s | Two buttons with this label exist; this is the top pane's. Measure in the dry run. |
| 12 | 0:30 | Two books | «الصفحة التالية» (top pane) | click | fraction: [0.16, 0.48] | 3.0 s | Only the top book's page number goes up by one. |
| 13 | 0:33 | Two books | bottom pane page number | hover | fraction: [0.5, 0.96] | 3.0 s |  |
| 14 | 0:36 | Two books | divider (thin line between the panes) | drag {'to_fraction': [0.5, 0.36]} | fraction: [0.5, 0.52] | 3.0 s | Top pane shrinks; drag slowly. |
| 15 | 0:40 | Two books | divider | drag {'to_fraction': [0.5, 0.62]} | fraction: [0.5, 0.36] | 4.0 s |  |
| 16 | 0:44 | Two books | (hold) | wait |  | 16.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | المتن والشرح معًا | Text and commentary together | ዋናው ጽሑፍና ማብራሪያ በአንድነት |
| 0:06–0:13 | «شجرة الفقه» ← «باب الآنية» | “Fiqh tree” → “Chapter on vessels” | «የፊቅህ ዛፍ» → «የዕቃዎች ምዕራፍ» |
| 0:13–0:20 | «المتن والشرح جنبًا إلى جنب» | “Text and commentary side by side” | «ዋና ጽሑፍና ማብራሪያ ጎን ለጎን» |
| 0:20–0:28 | الزاد فوق • الروض تحت | Zad above • al-Rawd below | ዛድ ከላይ • አር-ረውድ ከታች |
| 0:28–0:36 | كل كتاب يقلّب وحده | Each book turns on its own | እያንዳንዱ መጽሐፍ ለብቻው ይገለበጣል |
| 0:36–0:44 | اسحب الفاصل: ٢٠٪–٨٠٪ | Drag the divider: 20%–80% | መለያውን ይጎትቱ፦ 20%–80% |
| 0:44–0:52 | نافذة عريضة: جنبًا إلى جنب | Wide window: side by side | ሰፊ መስኮት፦ ጎን ለጎን |
| 0:52–1:00 | غدًا: خريطة حفظك | Tomorrow: your memorization map | ነገ፦ የሂፍዝ ካርታዎ |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Window 720 px or wider: side by side with a resize cursor on the divider. Narrower (the recording window, a phone): one above the other, divider dragged up and down.

## Changed from the syllabus after checking the code

- The window is not resized on camera (it would break the 540×960 recording); the wide layout is only narrated.
- The screen's title is the chapter's, «كتاب الطهارة · باب الآنية»; «كتابان جنبًا إلى جنب» is the default title only when none is given.
- Demo chapter «باب الآنية» (Zad page 3) from assets/knowledge_trees/zad_taharah.json.

Code: lib/screens/parallel_readers_screen.dart (_wide 720, _minPane 220, ratio clamp 0.2–0.8, _divider resizeColumn/resizeRow, ps_title); lib/screens/knowledge/fiqh_chain_sheet.dart:57 (_openSideBySide, ft_side_by_side); lib/screens/turath_reader_screen.dart:1025 (_buildNavBar next_page_action / previous_page_action).
