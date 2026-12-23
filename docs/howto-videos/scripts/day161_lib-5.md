# Day 161 · LIB-5 · الفهرس / Table of contents

Amharic title: ማውጫ (needs native check)

Length: about 56 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** الفهرس خريطة الكتاب: كل باب برقم صفحته.
- **English:** The table of contents is the book's map: every chapter with its page.
- **Amharic (needs native check):** ማውጫው የመጽሐፉ ካርታ ነው፦ እያንዳንዱ ምዕራፍ ከገጹ ጋር።

## Before recording

- Start on the book page of the day-160 book. Internet on: the library catalogue, book pages and online search come from turath.io.
- The coloured dots appear only where you have highlights or page notes; after days 166-171 they show. Optional: record this day after them.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | الفهرس خريطة الكتاب: كل باب برقم صفحته. | The table of contents is the book's map: every chapter with its page. |
| 0:06–0:13 | في صفحة الكتاب اضغط «الفهرس». | On the book page, press “Table of Contents”. |
| 0:13–0:22 | العناوين مرتّبة بمستوياتها: الكتاب بخط أكبر، والأبواب تحته مزاحة قليلًا، ورقم الصفحة في الطرف. | Headings are arranged by level: the book in larger type, its chapters indented under it, and the page number at the end. |
| 0:22–0:32 | وإن رأيت نقطة ملوّنة بجانب رقم، ففي تلك الصفحة تظليل أو ملاحظة لك، بلون علامتك. | If you see a coloured dot by a number, that page holds a highlight or note of yours, in its colour. |
| 0:32–0:41 | انزل في الفهرس، واضغط أي عنوان: يفتح القارئ على صفحته مباشرة. | Scroll the contents and click any heading: the reader opens right on its page. |
| 0:41–0:50 | هكذا تقفز من باب إلى باب، وترى أين علاماتك في الكتاب كله. | That's how you jump from chapter to chapter and see where your marks are across the book. |
| 0:50–0:56 | غدًا: التنقّل بين الصفحات. | Tomorrow: moving between pages. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Book page | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Book page | row «الفهرس» | click | text: الفهرس | 2.0 s |  |
| 3 | 0:09 | Table of contents «الفهرس» | first headings | hover | fraction: [0.6, 0.22] | 4.0 s |  |
| 4 | 0:14 | Table of contents | an indented heading | hover | fraction: [0.55, 0.32] | 4.0 s |  |
| 5 | 0:18 | Table of contents | page numbers at the left end | hover | fraction: [0.07, 0.32] | 4.0 s |  |
| 6 | 0:23 | Table of contents | a coloured dot beside a page number, if any | hover | fraction: [0.11, 0.4] | 8.0 s | If no dots yet, keep the pointer near the numbers. |
| 7 | 0:32 | Table of contents | list | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 3.0 s |  |
| 8 | 0:36 | Table of contents | a heading in the middle of the list | hover | fraction: [0.6, 0.5] | 2.0 s |  |
| 9 | 0:38 | Table of contents | that heading | click | fraction: [0.6, 0.5] | 2.0 s | Reader opens on its page; the heading shows bold at the top of the page. |
| 10 | 0:41 | Reader | heading at the top of the page | hover | fraction: [0.5, 0.17] | 15.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الفهرس: خريطة الكتاب | Contents: the book's map | ማውጫ፦ የመጽሐፉ ካርታ |
| 0:06–0:13 | صفحة الكتاب ← «الفهرس» | Book page → “Table of Contents” | የመጽሐፍ ገጽ → «ማውጫ» |
| 0:13–0:22 | العناوين بمستوياتها وأرقامها | Headings by level, with pages | ርዕሶች በደረጃ፣ ከገጾች ጋር |
| 0:22–0:32 | نقطة ملوّنة = علامة لك في الصفحة | Coloured dot = your mark on that page | ባለቀለም ነጥብ = በገጹ ላይ ምልክትዎ |
| 0:32–0:41 | اضغط العنوان ← صفحته | Click a heading → its page | ርዕሱን ይጫኑ → ገጹ |
| 0:41–0:50 | من باب إلى باب | Chapter to chapter | ከምዕራፍ ወደ ምዕራፍ |
| 0:50–0:56 | غدًا: التنقّل بين الصفحات | Tomorrow: moving between pages | ነገ፦ በገጾች መካከል መንቀሳቀስ |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

Code: lib/screens/turath_index_screen.dart (annotatedPagesForBook, indent per level, dot colour AppColors.studyAnnotation, tap → TurathReaderScreen).
