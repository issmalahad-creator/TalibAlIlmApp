# Day 23 · RDR-14 · شريط الاستماع / The listening bar

Amharic title: የማዳመጫ አሞሌ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** شريط الاستماع مشغّل كامل للتلاوة، مع تكرار للحفظ.
- **English:** The listening bar is a full recitation player, with repeat for memorising.
- **Amharic (needs native check):** የማዳመጫው አሞሌ ለሒፍዝ መደጋገሚያ ያለው ሙሉ የቂርኣት ማጫወቻ ነው።

## Before recording

- Mushaf home in Arabic on page 2 (al-Baqarah 1–5), bars showing, listen bar closed, internet on.
- Reciter «مشاري العفاسي», repeat «×1». For the spinner to show, page 2 should not be cached yet for this reciter (fresh install, or another page).
- Do not scroll the page while it plays (RDR-P3).
- After recording: repeat back to «×1» (it is remembered).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | شريط الاستماع مشغّل كامل للتلاوة، مع تكرار للحفظ. | The listening bar is a full recitation player, with repeat for memorising. |
| 0:06–0:14 | اضغط أيقونة السماعة في الأعلى. يظهر الشريط: السابق، والتشغيل، والتالي، واسم القارئ، والتكرار. | Tap the headphones at the top. The bar shows previous, play, next, the reciter's name and repeat. |
| 0:14–0:22 | اضغط التشغيل: تظهر «جارٍ تحميل التلاوة…» حتى تُحمَّل الآية، ثم تبدأ وتتلوّن الآية. | Tap play: “Loading the recitation…” shows while the ayah downloads, then it starts and the ayah lights up. |
| 0:22–0:30 | الزرّان على جانبي التشغيل ينقلانك إلى الآية التالية أو السابقة، والتشغيل نفسه يصير إيقافًا مؤقتًا. | The buttons either side of play move to the next or previous ayah, and play itself becomes pause. |
| 0:30–0:39 | اضغط «×1» مرة بعد مرة: ثلاثًا، خمسًا، عشرًا، بلا نهاية، ثم مرة واحدة. كل آية تُكرَّر بالعدد الذي تختاره. | Tap “×1” again and again: three, five, ten, endless, then once. Each ayah repeats the number you choose. |
| 0:39–0:46 | واضغط اسم القارئ لتختار قارئًا آخر. | Tap the reciter's name to pick another reciter. |
| 0:46–0:54 | وعند نهاية الصفحة تنتقل الصفحة وحدها وتستمر التلاوة. | At the end of the page, the page turns by itself and the recitation goes on. |
| 0:54–0:59 | وزر الإغلاق يوقف التلاوة ويغلق الشريط. | The close button stops the recitation and closes the bar. |
| 0:59–1:04 | غدًا: الاستماع والأشرطة مخفيّة. | Tomorrow: listening with the bars hidden. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 2 | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | headphones «الاستماع للآية» | click | name: الاستماع للآية (fallback [-368, 24] px from top-right) | 2.0 s | The listen bar opens at the bottom. |
| 3 | 0:08 | Mushaf + listen bar | reciter name «مشاري العفاسي» | hover | text: مشاري العفاسي | 6.0 s | The pointer rests in the middle of the bar while the parts are named. |
| 4 | 0:14 | Mushaf + listen bar | big ▶ | click | offset_from_bottom_right_px: [-78, -30] | 8.0 s | Spinner and «جارٍ تحميل التلاوة…», then al-Baqarah 1 is recited and lit. |
| 5 | 0:22 | Mushaf + listen bar | ⏭ (left of ▶) | click | offset_from_bottom_right_px: [-126, -30] | 3.0 s |  |
| 6 | 0:25 | Mushaf + listen bar | ⏮ (right edge) | click | offset_from_bottom_right_px: [-30, -30] | 3.0 s |  |
| 7 | 0:28 | Mushaf + listen bar | ⏸ (the play button) | click | offset_from_bottom_right_px: [-78, -30] | 2.0 s | Paused. |
| 8 | 0:30 | Mushaf + listen bar | repeat pill | click | text: ×1 | 2.0 s | ×3 |
| 9 | 0:32 | Mushaf + listen bar | repeat pill | click | text: ×3 | 2.0 s | ×5 |
| 10 | 0:34 | Mushaf + listen bar | repeat pill | click | text: ×5 | 2.0 s | ×10 |
| 11 | 0:36 | Mushaf + listen bar | repeat pill | click | text: ×10 | 1.0 s | ∞ |
| 12 | 0:37 | Mushaf + listen bar | repeat pill | click | text: ∞ | 2.0 s | Back to ×1. |
| 13 | 0:39 | Mushaf + listen bar | reciter name | click | text: مشاري العفاسي | 4.0 s | The reciter list opens; pick nothing. |
| 14 | 0:43 | Reciter list | keyboard | key `Escape` |  | 3.0 s | Closes the list without changing the reciter (a pick would stop the recitation). |
| 15 | 0:46 | Mushaf + listen bar | ⏭ | click | offset_from_bottom_right_px: [-126, -30] | 8.0 s | Plays on from the next ayah. The page turn itself only comes after ayah 5; it need not be on camera. |
| 16 | 0:54 | Mushaf + listen bar | ✕ at the left end | click | offset_from_bottom_left_px: [30, -30] | 10.0 s | Recitation stops; the bar closes. Hold to the end. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | شريط الاستماع: تلاوة + تكرار | Listening bar: recitation + repeat | የማዳመጫ አሞሌ፦ ቂርኣት + መደጋገም |
| 0:06–0:14 | السماعة ← الشريط | Headphones → the bar | የጆሮ ማዳመጫ → አሞሌው |
| 0:14–0:22 | «جارٍ تحميل التلاوة…» ثم التلاوة | “Loading…”, then the recitation | «ቂርኣቱ እየተጫነ ነው…» ከዚያ ቂርኣቱ |
| 0:22–0:30 | التالي • السابق • إيقاف مؤقت | Next • previous • pause | ቀጣይ • ቀዳሚ • ለአፍታ አቁም |
| 0:30–0:39 | التكرار: ×1 ← ×3 ← ×5 ← ×10 ← ∞ | Repeat: ×1 → ×3 → ×5 → ×10 → ∞ | መደጋገም፦ ×1 → ×3 → ×5 → ×10 → ∞ |
| 0:39–0:46 | اسم القارئ ← قارئ آخر | Reciter's name → another reciter | የቃሪኡ ስም → ሌላ ቃሪእ |
| 0:46–0:54 | تنتقل الصفحة وحدها | The page turns by itself | ገጹ በራሱ ይገለበጣል |
| 0:54–0:59 | الإغلاق يوقف التلاوة | Close stops the recitation | መዝጊያው ቂርኣቱን ያቆማል |
| 0:59–1:04 | غدًا: المشغّل المصغّر | Tomorrow: the mini player | ነገ፦ ትንሹ ማጫወቻ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P3 (Medium): ⏮/⏭ follow the page on screen, not the page being recited — don't scroll while it plays.
- RDR-P1 (High): the Warsh reciter had no audio — fixed in PR #19 (merged).
- RDR-P15 (Low): reciter names are Arabic only.
- RDR-P26 (Improvement): no «download this page/surah» shortcut in the bar yet.

## Windows vs Android

Audio via audioplayers on both; files are cached in app storage. Offline and not downloaded → «تعذّر تحميل التلاوة — تحقّق من الاتصال بالإنترنت.»

## Changed from the syllabus after checking the code

- The bar's ⏮, ▶, ⏭ and ✕ have no tooltips; the script finds them by position (Arabic layout: ⏮ at the right edge, ✕ at the left).
- The repeat pill reads «×1», «×3», «×5», «×10», «∞» (Latin digits); its tooltip is «تكرار الآية».
- Friday check: RDR-P3 (Medium) is still open; once fixed, ⏮/⏭ may behave differently after scrolling — re-check the step at t=22–28.

Code: lib/screens/mushaf_semantic_reader_screen.dart (_toggleAudioBar, _playFrom (page carry-over), _playPause, _stepAudio, _cycleRepeat _repeatSteps [1,3,5,10,0], _pickReciter, _buildAudioBar: mushaf_audio_loading, mushaf_repeat_ayah; top-bar headphones tooltip listen_ayah_action); lib/services/quran_audio_engine.dart; basic_translations mushaf_audio_offline.
