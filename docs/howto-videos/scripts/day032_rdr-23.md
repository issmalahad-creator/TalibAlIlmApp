# Day 32 · RDR-23 · جلسة قراءة بمؤقّت / Timed reading session

Amharic title: በሰዓት ቆጣሪ የሚደረግ የንባብ ጊዜ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** خمس دقائق مركّزة خير من ساعة متقطّعة.
- **English:** Five focused minutes beat a broken hour.
- **Amharic (needs native check):** አምስት ያተኮሩ ደቂቃዎች ከተቆራረጠ ሰዓት ይበልጣሉ።

## Before recording

- Mushaf home in Arabic, top bar showing, on any page (e.g. page 2). No reading session running.
- With draft PR #24 merged the ☰ tooltip reads «قائمة المصحف»; on master it reads «الفهرس». The pixel fallback works for both.
- Optional: record the last 10 s of a separate 5-minute session and splice it in at 30-38 s, so the «أتممت جلسة القراءة — أحسنت!» snackbar is seen.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | خمس دقائق مركّزة خير من ساعة متقطّعة. جرّب جلسة القراءة بمؤقّت. | Five focused minutes beat a broken hour. Try a timed reading session. |
| 0:06–0:14 | افتح قائمة المصحف من زر الخطوط الثلاثة، وتحت قسم «الختمة» اضغط «جلسة قراءة بمؤقّت». | Open the Mushaf menu with the three-lines button, and under “Khatma” press “Timed reading session”. |
| 0:14–0:22 | يسألك: «كم دقيقة ستقرأ الآن؟» اختر خمسًا أو عشرًا، وحتى ثلاثين دقيقة. | It asks: “How many minutes will you read now?” Pick five or ten, up to thirty minutes. |
| 0:22–0:30 | اخترنا خمسًا. في الشريط العلوي يظهر عدّاد تنازلي بجانب ساعة صغيرة، وتقلّب الصفحات كالمعتاد. | We picked five. A countdown appears in the top bar next to a small timer, and you turn pages as usual. |
| 0:30–0:38 | عندما يصل العدّاد إلى الصفر ترى: «أتممت جلسة القراءة — أحسنت!» وتُحسب الجلسة لك. | When it reaches zero you see “Reading session complete — well done!” and the session counts for you. |
| 0:38–0:46 | وإن أردت إنهاءها مبكرًا فاضغط على العدّاد نفسه، فتنتهي فورًا دون سؤال. | To end it early, tap the countdown itself; it ends at once, without asking. |
| 0:46–0:54 | انتبه: الجلسة التي تنهيها مبكرًا لا تُحسب، وإغلاق المصحف يوقف المؤقّت أيضًا. | Note: a session you end early isn't counted, and closing the Mushaf stops the timer too. |
| 0:54–1:00 | غدًا: جولة في القائمة، أدوات الختمة والتحفيظ. | Tomorrow: a menu tour of the khatma and memorization tools. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | ☰ «قائمة المصحف» (left end of the top bar) | hover | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s | Menu sheet slides up with sections «المصحف», «الختمة», «التحفيظ»… |
| 4 | 0:10 | Mushaf menu | row «جلسة قراءة بمؤقّت» (last row of «الختمة») | hover | text: جلسة قراءة بمؤقّت | 2.0 s |  |
| 5 | 0:12 | Mushaf menu | row «جلسة قراءة بمؤقّت» | click | text: جلسة قراءة بمؤقّت | 1.5 s | Menu closes; a small sheet opens at the bottom. |
| 6 | 0:14 | Session sheet | question «كم دقيقة ستقرأ الآن؟» | wait_for | text: كم دقيقة ستقرأ الآن؟ | 2.0 s |  |
| 7 | 0:16 | Session sheet | chips 5 10 15 20 30 | hover | fraction: [0.5, 0.95] | 5.0 s | Move slowly along the five chips. |
| 8 | 0:22 | Session sheet | chip «5» (right-most chip in Arabic) | click | fraction: [0.72, 0.95] | 1.5 s | Chips have no tooltip; a text find for 5 would also match 15. Confirm the spot in the dry run. Sheet closes. |
| 9 | 0:24 | Mushaf (home), session running | countdown ⏱ 4:58 in the top bar | hover | offset_from_top_left_px: [236, 24] | 3.0 s | Countdown sits between the juzʼ title and the headphones button. |
| 10 | 0:27 | Mushaf (home), session running | keyboard | key `ArrowLeft` |  | 3.0 s | Next page; the countdown keeps running. |
| 11 | 0:31 | Mushaf (home), session running | countdown | hover | offset_from_top_left_px: [236, 24] | 7.0 s |  |
| 12 | 0:40 | Mushaf (home), session running | countdown | click | offset_from_top_left_px: [236, 24] | 2.0 s | Session ends at once; the countdown disappears. |
| 13 | 0:46 | Mushaf (home) | top bar (no countdown now) | hover | offset_from_top_center_px: [0, 24] | 8.0 s |  |
| 14 | 0:54 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | جلسة قراءة بمؤقّت | A timed reading session | በሰዓት ቆጣሪ የሚደረግ ንባብ |
| 0:06–0:14 | ☰ ← «الختمة» ← «جلسة قراءة بمؤقّت» | ☰ → “Khatma” → “Timed reading session” | ☰ → «ኸትማ» → «በሰዓት ቆጣሪ ንባብ» |
| 0:14–0:22 | ٥ • ١٠ • ١٥ • ٢٠ • ٣٠ دقيقة | 5 • 10 • 15 • 20 • 30 minutes | 5 • 10 • 15 • 20 • 30 ደቂቃ |
| 0:22–0:30 | العدّاد في الشريط العلوي | The countdown sits in the top bar | ቆጣሪው ከላይኛው አሞሌ ላይ ነው |
| 0:30–0:38 | عند الصفر: «أحسنت!» وتُحسب الجلسة | At zero: “Well done!” and it counts | ዜሮ ሲደርስ፦ «በጣም ጥሩ!» ይቆጠራል |
| 0:38–0:46 | اضغط العدّاد لإنهائها فورًا | Tap the countdown to end it now | አሁኑኑ ለማቆም ቆጣሪውን ይንኩ |
| 0:46–0:54 | الإنهاء المبكر لا يُحسب | Ending early isn't counted | ቀድሞ ማቆም አይቆጠርም |
| 0:54–1:00 | غدًا: أدوات الختمة والتحفيظ | Tomorrow: khatma and memorization tools | ነገ፦ የኸትማና የሐፍዝ መሣሪያዎች |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P18 (Low): tapping the countdown ends the session with no confirmation, nothing partial is recorded, and leaving the reader cancels it silently. Narration says so.
- RDR-P8 (Medium): the ☰ tooltip said «الفهرس» though it opens the whole menu — fixed in draft PR #24 («قائمة المصحف»).
- QTL-P24 (Low): same ☰ label issue — fixed in draft PR #24.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- ☰ is named «قائمة المصحف» (draft PR #24); master shows «الفهرس».
- The countdown uses Western digits (4:59) next to a timer icon; it is only visible while the top bar shows.
- The zero-time snackbar is narrated (or spliced in), since a 5-minute wait does not fit a 60 s video.

Code: lib/screens/mushaf_semantic_reader_screen.dart (_openSessionSheet :570-628 options 5,10,15,20,30; countdown TextButton.icon :2494-2505; menu tile mushaf_timed_session :1531-1535; ☰ IconButton :2526-2530); basic_translations.dart reading_session_prompt, reading_session_done.
