# Day 42 · QTL-8 · أيام القراءة / Reading days and streaks

Amharic title: የንባብ ቀናትና ተከታታይነት (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كم يومًا قرأت؟ وما أطول سلسلة لك؟ «أيام القراءة» تجيبك.
- **English:** How many days have you read? What's your longest streak? “Reading days” tells you.
- **Amharic (needs native check):** ስንት ቀን አነበቡ? ረጅሙ ተከታታይነትዎ ስንት ነው? «የንባብ ቀናት» ይነግርዎታል።

## Before recording

- Mushaf home in Arabic, top bar showing. Some reading is recorded from earlier recording days (a page counts after 20 s on it).
- Best if today has no reading yet and yesterday has none, so the note «كل يوم بداية جديدة…» shows; otherwise cut 21-28 s to the tiles.
- Dry run: check that the wheel (or Shift+wheel) scrolls the heat-map sideways on Windows.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كم يومًا قرأت؟ وما أطول سلسلة لك؟ «أيام القراءة» تجيبك. | How many days have you read? What's your longest streak? “Reading days” tells you. |
| 0:06–0:13 | من قائمة المصحف، في قسم «الختمة»، اضغط «أيام القراءة». | From the Mushaf menu, in the “Khatma” section, press “Reading days”. |
| 0:13–0:21 | أربع بطاقات: «يومًا قرأتَ فيه»، و«صفحة قرأتَها»، و«أيامٌ متتالية الآن»، و«أطول سلسلة». | Four tiles: “days you read”, “pages you read”, “days in a row now” and “longest streak”. |
| 0:21–0:28 | وإن انقطعت سلسلتك تقرأ: «كل يوم بداية جديدة»، فصفحة واحدة اليوم تكفي لتبدأ. | If your streak broke, you read: “Every day is a fresh start”; one page today starts a new one. |
| 0:28–0:36 | وتحتها خريطة ذهبية: كل عمود أسبوع، وكل خانة يوم يشتدّ لونها بعدد الصفحات، واليوم محاط بالأخضر. | Below, a gold map: each column a week, each cell a day that deepens with pages, today outlined in green. |
| 0:36–0:43 | مرّر الخريطة لترى الأسابيع السابقة، والمس أي خانة: يظهر التاريخ وعدد صفحاته. | Scroll the map to see earlier weeks, and touch any cell: its date and page count appear. |
| 0:43–0:51 | وكيف تُحسب؟ تُحسب الصفحة إذا بقيت عليها في المصحف عشرين ثانية، ومرة واحدة في اليوم. | How is it counted? A page counts after twenty seconds on it in the Mushaf, once a day. |
| 0:51–0:58 | غدًا: إعداد جلسة التحفيظ الصوتي. | Tomorrow: setting up an audio memorization session. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | Mushaf menu | row «أيام القراءة» (section «الختمة») | click | text: أيام القراءة | 3.0 s | The «أيام القراءة» screen opens. |
| 4 | 0:13 | Reading days «أيام القراءة» | tiles «يومًا قرأتَ فيه» … «أطول سلسلة» | hover | text: يومًا قرأتَ فيه | 4.0 s |  |
| 5 | 0:17 | Reading days | tile «أطول سلسلة» | hover | text: أطول سلسلة | 4.0 s |  |
| 6 | 0:21 | Reading days | note «كل يوم بداية جديدة…» | hover | text: كل يوم بداية جديدة | 7.0 s | If the streak is running, there is no note: hover the heat-map instead. |
| 7 | 0:28 | Reading days | heat-map, today's cell (green outline, right end) | hover | fraction: [0.92, 0.45] | 8.0 s | Newest week is at the right end in Arabic. Take y from the dry run. |
| 8 | 0:36 | Reading days | heat-map | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.45] | 3.0 s | Moves to earlier weeks. If the wheel doesn't move it on Windows, try Shift+wheel; mouse drag doesn't work (see windows_vs_android). |
| 9 | 0:39 | Reading days | a gold cell | click | fraction: [0.6, 0.45] | 4.0 s | Snackbar «2026-…: n صفحة». Pick a coloured cell in the dry run. |
| 10 | 0:43 | Reading days | explanation «تُحسب الصفحة مقروءة إذا بقيتَ عليها…» | hover | text: تُحسب الصفحة مقروءة | 8.0 s |  |
| 11 | 0:51 | Reading days | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | أيامك وسلسلتك | Your days and your streak | ቀናትዎና ተከታታይነትዎ |
| 0:06–0:13 | ☰ ← «الختمة» ← «أيام القراءة» | ☰ → “Khatma” → “Reading days” | ☰ → «ኸትማ» → «የንባብ ቀናት» |
| 0:13–0:21 | أيام • صفحات • متتالية • أطول سلسلة | Days • pages • in a row • longest | ቀናት • ገጾች • በተከታታይ • ረጅሙ |
| 0:21–0:28 | «كل يوم بداية جديدة» | “Every day is a fresh start” | «እያንዳንዱ ቀን አዲስ ጅምር ነው» |
| 0:28–0:36 | عمود = أسبوع • خانة = يوم | Column = week • cell = day | ዓምድ = ሳምንት • ሕዋስ = ቀን |
| 0:36–0:43 | المس خانة: التاريخ وعدد الصفحات | Touch a cell: date and pages | ሕዋስ ይንኩ፦ ቀንና የገጾች ብዛት |
| 0:43–0:51 | 20 ثانية على الصفحة • مرة في اليوم | 20 s on a page • once a day | በገጹ ላይ 20 ሰከንድ • በቀን አንዴ |
| 0:51–0:58 | غدًا: إعداد جلسة التحفيظ | Tomorrow: set up memorization | ነገ፦ የሐፍዝ ክፍለ ጊዜ ማዘጋጀት |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same screen on both. On the phone the heat-map is swiped; on Windows a mouse drag doesn't scroll it, so the video uses the wheel.

## Changed from the syllabus after checking the code

- The note shows «لم تُسجَّل قراءة بعد…» on first use and «كل يوم بداية جديدة…» only when the streak is 0; nothing when a streak is running.
- The newest week is at the right end of the heat-map (reverse horizontal list in Arabic).
- Possible new Windows issue for the Friday check: the horizontal heat-map may not scroll with the mouse (same cause as RDR-P5).

Code: lib/screens/reading_days_screen.dart (tiles rd_days_read/rd_pages/rd_current/rd_longest :57-69, notes rd_empty/rd_fresh :70-74, rd_how :78-80, _heatmap :117-179, cell tap rd_cell :154-161); lib/screens/mushaf_semantic_reader_screen.dart (menu row rd_title :1525-1529).
