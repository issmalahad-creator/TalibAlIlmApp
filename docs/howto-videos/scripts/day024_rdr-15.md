# Day 24 · RDR-15 · المشغّل المصغّر / Listening with the bars hidden

Amharic title: ትንሹ ማጫወቻ (needs native check)

Length: about 56 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تريد أن تستمع والصفحة نظيفة بلا أشرطة؟ هذا هو المشغّل المصغّر.
- **English:** Want to listen with a clean page, no bars? This is the mini player.
- **Amharic (needs native check):** ገጹ ያለ አሞሌዎች ንጹሕ ሆኖ ማዳመጥ ይፈልጋሉ? ይህ ትንሹ ማጫወቻ ነው።

## Before recording

- Mushaf home in Arabic on page 2, bars showing, listen bar closed, reciter «مشاري العفاسي», repeat «×1», internet on (or page 2 already cached from day 23).
- After recording: repeat back to «×1» (remembered).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تريد أن تستمع والصفحة نظيفة بلا أشرطة؟ هذا هو المشغّل المصغّر. | Want to listen with a clean page, no bars? This is the mini player. |
| 0:06–0:14 | شغّل التلاوة من شريط الاستماع، واجعل التكرار ثلاث مرات. | Start the recitation from the listening bar, and set repeat to three. |
| 0:14–0:22 | اضغط الزر الدائري في الزاوية: تختفي الأشرطة، ويبقى في الأسفل شريط صغير. | Tap the round button in the corner: the bars hide, and a small pill stays at the bottom. |
| 0:22–0:31 | فيه زر التشغيل والإيقاف، واسم السورة ورقم الآية، وعدد التكرار، وزر «إيقاف التلاوة». | It has play and pause, the surah and ayah, the repeat count, and “Stop the recitation”. |
| 0:31–0:37 | والخط الذهبي تحته يتقدّم مع آيات الصفحة. | The gold line under it moves along the page's ayat. |
| 0:37–0:43 | اضغط «تشغيل / إيقاف مؤقت» لتوقف مؤقتًا ثم لتكمل. | Tap “Play / pause” to pause, then again to go on. |
| 0:43–0:50 | واضغط «إيقاف التلاوة»: تتوقف التلاوة ويختفي المشغّل. | Tap “Stop the recitation”: it stops and the player goes away. |
| 0:50–0:56 | ثم الزر الدائري يعيد الأشرطة. غدًا: العلامات المرجعية الملوّنة. | The round button brings the bars back. Tomorrow: coloured bookmarks. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 2 | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | headphones «الاستماع للآية» | click | name: الاستماع للآية (fallback [-368, 24] px from top-right) | 2.0 s |  |
| 3 | 0:08 | Mushaf + listen bar | repeat pill «×1» | click | text: ×1 | 1.5 s | Now ×3. |
| 4 | 0:10 | Mushaf + listen bar | big ▶ | click | offset_from_bottom_right_px: [-78, -30] | 4.0 s |  |
| 5 | 0:14 | Mushaf + listen bar | round show/hide button (lifted above the bar) | click | offset_from_bottom_left_px: [36, -116] | 8.0 s | Bars hide; the mini player pill shows at the bottom. |
| 6 | 0:22 | Mini player | ⏯ «تشغيل / إيقاف مؤقت» | hover | name: تشغيل / إيقاف مؤقت (fallback [-330, 920] px from top-right) | 3.0 s |  |
| 7 | 0:25 | Mini player | «البقرة — ١» and «×3» | hover | text: ×3 | 3.0 s |  |
| 8 | 0:28 | Mini player | ✕ «إيقاف التلاوة» | hover | name: إيقاف التلاوة (fallback [-205, 920] px from top-right) | 3.0 s |  |
| 9 | 0:31 | Mini player | gold progress line under the pill | hover | offset_from_bottom_center_px: [0, -22] | 6.0 s |  |
| 10 | 0:37 | Mini player | ⏯ «تشغيل / إيقاف مؤقت» | click | name: تشغيل / إيقاف مؤقت (fallback [-330, 920] px from top-right) | 3.0 s | Paused. |
| 11 | 0:40 | Mini player | ⏯ «تشغيل / إيقاف مؤقت» | click | name: تشغيل / إيقاف مؤقت (fallback [-330, 920] px from top-right) | 3.0 s | Goes on. |
| 12 | 0:43 | Mini player | ✕ «إيقاف التلاوة» | click | name: إيقاف التلاوة (fallback [-205, 920] px from top-right) | 7.0 s | Recitation stops; the pill goes. |
| 13 | 0:50 | Mushaf (home), bars hidden | round show/hide button, bottom-left corner | click | offset_from_bottom_left_px: [36, -36] | 6.0 s | Bars return. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | استمع والصفحة نظيفة | Listen with a clean page | ገጹ ንጹሕ ሆኖ ያዳምጡ |
| 0:06–0:14 | شغّل + تكرار ×3 | Play + repeat ×3 | አጫውት + ×3 መደጋገም |
| 0:14–0:22 | الزر الدائري يخفي الأشرطة | The round button hides the bars | ክቡ ቁልፍ አሞሌዎቹን ይደብቃል |
| 0:22–0:31 | تشغيل • السورة والآية • ×3 • إيقاف | Play • surah and ayah • ×3 • stop | አጫውት • ሱራና አንቀጽ • ×3 • አቁም |
| 0:31–0:37 | الخط الذهبي: التقدّم في الصفحة | Gold line: progress on the page | የወርቅ መስመሩ፦ በገጹ ያለ ሂደት |
| 0:37–0:43 | «تشغيل / إيقاف مؤقت» | “Play / pause” | «አጫውት / ለአፍታ አቁም» |
| 0:43–0:50 | «إيقاف التلاوة» | “Stop the recitation” | «ቂርኣቱን አቁም» |
| 0:50–0:56 | غدًا: العلامات الملوّنة | Tomorrow: coloured bookmarks | ነገ፦ ባለቀለም ምልክቶች |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P15 (Low): the mini player shows the Arabic surah name in every UI language.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The bars are hidden with the round corner button (it sits above the listen bar while the bar is open); tapping an empty part of the page also works but can land on a word.
- The mini player text is «البقرة — ١» (surah name and ayah in the UI's digits); «×N» shows only when repeat is not ×1.
- ✕ «إيقاف التلاوة» closes the player; the bars stay hidden until the corner button is pressed again.

Code: lib/screens/mushaf_semantic_reader_screen.dart (_miniPlayer key mushaf_mini_player: mushaf_audio_play_pause, mushaf_audio_stop, LinearProgressIndicator; shown when !_chromeVisible && _audioBar; corner AnimatedPositioned bottom 96 with the bar, 16 without; _toggleChrome).
