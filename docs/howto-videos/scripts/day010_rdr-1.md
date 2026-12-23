# Day 10 · RDR-1 · نظرة أولى على المصحف / First look at the Mushaf home

Amharic title: ሙስሐፉን በመጀመሪያ እይታ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** شاشتك الرئيسية هي المصحف نفسه. تعرّف على أزراره في دقيقة.
- **English:** Your home screen is the Mushaf itself. Meet its buttons in a minute.
- **Amharic (needs native check):** የመነሻ ገጽዎ ሙስሐፉ ራሱ ነው። ቁልፎቹን በአንድ ደቂቃ ይወቁ።

## Before recording

- Mushaf home in Arabic, vertical view, bars showing, listening bar and tajweed mode off, no reading session running.
- Any page with text in the middle (e.g. page 3). Hover each top-bar button once in the dry run to confirm the tooltips.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | شاشتك الرئيسية هي المصحف نفسه. تعرّف على أزراره في دقيقة. | Your home screen is the Mushaf itself. Meet its buttons in a minute. |
| 0:06–0:14 | يفتح المصحف على آخر صفحة قرأتها، وقد تظهر رسالة قصيرة: «تابعتَ من حيث توقفت» مع رقم الصفحة. | The Mushaf opens on the last page you read, and a short message may say “Continuing where you stopped” with the page number. |
| 0:14–0:22 | في الشريط العلوي من اليمين: زر «كل الأقسام»، ثم اسم الجزء والسورة. اضغطهما لتنتقل إلى أي موضع. | In the top bar, from the right: the “All sections” button, then the juzʼ and surah name. Tap them to go anywhere. |
| 0:22–0:31 | ثم السماعة للاستماع، وزر العلامة لتعليم الصفحة، والعلم للختمات، وأخيرًا زر «قائمة المصحف». | Then the headphones for listening, the bookmark for marking the page, the flag for khatmas, and last the “Mushaf menu” button. |
| 0:31–0:39 | مرّر الفأرة فوق أي زر فيظهر اسمه. ولكل زر منها درس قادم. | Hover over any button and its name appears. Each one has its own lesson coming up. |
| 0:39–0:47 | اضغط مكانًا فارغًا من الصفحة فتختفي الأشرطة لتقرأ بملء الشاشة، واضغط مرة أخرى فتعود. | Tap an empty part of the page and the bars hide for full-screen reading; tap again and they return. |
| 0:47–0:54 | وإن خشيت أن تقع الضغطة على كلمة، فاستعمل الزر الدائري في الزاوية. | If you worry the tap will land on a word, use the round button in the corner. |
| 0:54–1:00 | غدًا: تقليب الصفحات واختيار طريقة العرض. | Tomorrow: turning pages and choosing the view. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | page | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | bottom of the window (where the message shows) | hover | offset_from_bottom_center_px: [0, -40] | 6.0 s | The resume message only shows right after launch, so here the pointer just marks the place. Day 12 shows it. |
| 3 | 0:14 | Mushaf (home) | grid button «كل الأقسام» | hover | name: كل الأقسام (fallback [-28, 24] px from top-right) | 2.5 s |  |
| 4 | 0:17 | Mushaf (home) | juzʼ and surah title | hover | offset_from_top_right_px: [-110, 24] | 4.5 s |  |
| 5 | 0:22 | Mushaf (home) | headphones «الاستماع للآية» | hover | name: الاستماع للآية (fallback [-368, 24] px from top-right) | 2.0 s |  |
| 6 | 0:24 | Mushaf (home) | bookmark «ضع علامة على هذه الصفحة» | hover | name: ضع علامة على هذه الصفحة (fallback [-416, 24] px from top-right) | 2.5 s |  |
| 7 | 0:27 | Mushaf (home) | flag «الختمات» | hover | name: الختمات (fallback [-464, 24] px from top-right) | 2.0 s |  |
| 8 | 0:29 | Mushaf (home) | ☰ «قائمة المصحف» | hover | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 9.0 s | Tooltip reads «قائمة المصحف» with draft PR #24 («الفهرس» before it). |
| 9 | 0:40 | Mushaf (home) | empty page margin (not a word) | click | fraction: [0.5, 0.985] | 3.0 s | Bars hide. |
| 10 | 0:43 | Mushaf (home), bars hidden | empty page margin | click | fraction: [0.5, 0.985] | 3.5 s | Bars return. |
| 11 | 0:48 | Mushaf (home) | round show/hide button, bottom-left corner | click | offset_from_bottom_left_px: [36, -36] | 2.5 s |  |
| 12 | 0:51 | Mushaf (home), bars hidden | round show/hide button | click | offset_from_bottom_left_px: [36, -36] | 2.5 s |  |
| 13 | 0:54 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الشاشة الرئيسية هي المصحف | The home screen is the Mushaf | የመነሻ ገጹ ሙስሐፉ ነው |
| 0:06–0:14 | يفتح على آخر صفحة قرأتها | It opens on the last page you read | ያነበቡት የመጨረሻ ገጽ ላይ ይከፈታል |
| 0:14–0:22 | «كل الأقسام» • الجزء والسورة (اضغطهما للانتقال) | “All sections” • juzʼ and surah (tap to go anywhere) | «ሁሉም ክፍሎች» • ጁዝእና ሱራ (ለመሄድ ይንኩ) |
| 0:22–0:31 | 🎧 الاستماع • 🔖 العلامة • ⚑ الختمات • ☰ قائمة المصحف | 🎧 Listen • 🔖 Bookmark • ⚑ Khatmas • ☰ Mushaf menu | 🎧 ማዳመጥ • 🔖 ምልክት • ⚑ ኸትሞች • ☰ የሙስሐፍ ምናሌ |
| 0:31–0:39 | مرّر الفأرة ليظهر اسم الزر | Hover to see a button's name | የቁልፉን ስም ለማየት ጠቋሚውን ያሳልፉ |
| 0:39–0:47 | اضغط مكانًا فارغًا لإخفاء الأشرطة | Tap an empty spot to hide the bars | አሞሌዎቹን ለመደበቅ ባዶ ቦታ ይንኩ |
| 0:47–0:54 | أو الزر الدائري في الزاوية | Or the round button in the corner | ወይም በጥጉ ያለውን ክብ ቁልፍ |
| 0:54–1:00 | غدًا: تقليب الصفحات وطريقة العرض | Tomorrow: turning pages and the view | ነገ፦ ገጾችን መገልበጥ እና አቀራረብ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P8 (Medium): the ☰ tooltip said «الفهرس» though it opens the whole menu — fixed in draft PR #24 («قائمة المصحف»).
- RDR-P16 (Low): the top-bar juzʼ number uses Western digits («الجزء 3») beside Arabic-Indic digits elsewhere.
- RDR-P19 (Low): old comments mention a side tab on the page; there is none, as shown.

## Windows vs Android

On Windows the page keeps a printed-Mushaf width when the window is wider than tall; in this portrait window it fills the width. On the phone you can also swipe in from the edge to open the side menu.

## Changed from the syllabus after checking the code

- ☰ tooltip is «قائمة المصحف» (draft PR #24), not «الفهرس».
- The resume message only shows just after launch (2 s, possibly under the opening screen), so it is only mentioned here; day 12 shows reopening.

Code: lib/screens/mushaf_semantic_reader_screen.dart (top bar Row: apps tooltip drawer_title, title InkWell → _promptGoToPage, headphones listen_ayah_action, bookmark mushaf_bookmark_page, flag khatm_reading_plans_short, ☰ mushaf_index_surahs → PR #24; _chromeVisible/_toggleChrome; corner AnimatedPositioned left:16 bottom:16; mushaf_resumed snackbar 2 s; _desktopPageWidth 0.72).
