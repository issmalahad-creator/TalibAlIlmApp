# Day 137 · WSH-17 · عداد التسبيح / The tasbih counter

Amharic title: የተስቢሕ መቁጠሪያ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** مسبحتك في جيبك: اختر الذكر والهدف، واضغط.
- **English:** Your prayer beads in your pocket: pick the dhikr and the target, and tap.
- **Amharic (needs native check):** መስበሐዎ በኪስዎ፦ ዚክሩንና ግቡን ይምረጡ፣ ከዚያ ይንኩ።

## Before recording

- Arabic UI, Mushaf home; «التسبيح» opens from the menu search («تسبيح»). The counting area is the phrase, the bead ring and the bar in the middle of the screen; a click outside that column does nothing.
- Today's count for «الله أكبر» at 0 (click the refresh icon «إعادة ضبط اليوم» once with that phrase selected, before recording).
- Lifetime total well below 1000, or the 1000-milestone celebration may appear mid-take (that's fine to keep, but it adds a dialog to close).
- The phrase chips: the steps use «الله أكبر» (its text appears in no other chip). Target chips are found by position.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | مسبحتك في جيبك: اختر الذكر والهدف، واضغط. | Your prayer beads in your pocket: pick the dhikr and the target, and tap. |
| 0:06–0:13 | افتح «التسبيح». في الأعلى ستة أذكار جاهزة، اختر واحدًا منها، مثل «الله أكبر». | Open Tasbih. At the top are six ready phrases; pick one, such as Allahu akbar. |
| 0:13–0:20 | وتحتها «الهدف»: ثلاثة وثلاثون، أو مئة، أو ثلاثمئة، أو خمسمئة، أو ألف. | Below them, the target: thirty-three, a hundred, three hundred, five hundred or a thousand. |
| 0:20–0:29 | اضغط على المسبحة في الوسط: يزيد الرقم، وتنزلق حبّة، ويمتلئ الشريط تحتها. | Tap the beads in the middle: the number rises, a bead slides along, and the bar under it fills. |
| 0:29–0:38 | عند الهدف يصير الشريط ذهبيًا، وتقرأ: «أتممت الهدف — بارك الله فيك». | At the target the bar turns gold and you read: “Target reached — may Allah bless you”. |
| 0:38–0:46 | كل ذكر له عدّه الخاص في كل يوم. بدّل الذكر، ثم ارجع، فتجد عدّك محفوظًا. | Each phrase keeps its own count for each day. Switch phrases, come back, and your count is still there. |
| 0:46–0:55 | وزر التحديث في الأعلى «إعادة ضبط اليوم» يصفّر عدّ اليوم لهذا الذكر فورًا، دون سؤال، فانتبه له. | The refresh button at the top, “Reset today”, zeroes today's count for this phrase at once, without asking, so take care. |
| 0:55–1:02 | غدًا: ذكرك الخاص في التسبيح. | Tomorrow: your own dhikr in the tasbih. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08 | Side menu › search | search box | type `تسبيح` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 5 | 0:09 | Side menu › search | result «التسبيح» | click | text: التسبيح | 1.5 s | Menu closes; «التسبيح» opens. |
| 6 | 0:10.5 | Tasbih «التسبيح» | phrase chip «الله أكبر» | click | text: الله أكبر | 2.5 s |  |
| 7 | 0:14 | Tasbih | target chips «الهدف: 33 100 300 500 1000» | hover | text: الهدف | 3.0 s |  |
| 8 | 0:17.5 | Tasbih | target chip «33» (first after «الهدف:») | click | fraction: [0.72, 0.205] | 2.5 s | Already selected by default; the click just shows it. Check the position in the dry run. |
| 9 | 0:20.5 | Tasbih | bead ring in the middle (count label «من 33» inside) | click {'times': 14, 'interval_s': 0.55} | fraction: [0.5, 0.55] | 1.0 s | Count 0 → 14; a bead slides each click; the green bar fills. |
| 10 | 0:29 | Tasbih | bead ring | click {'times': 19, 'interval_s': 0.3} | fraction: [0.5, 0.55] | 2.5 s | Count reaches 33: bar turns gold, line «أتممت الهدف — بارك الله فيك ✨». |
| 11 | 0:38.5 | Tasbih | phrase chip «الحمد لله» | click | text: الحمد لله | 2.5 s | Count shows that phrase's own number for today. |
| 12 | 0:41.5 | Tasbih | phrase chip «الله أكبر» | click | text: الله أكبر | 4.0 s | Back to 33. |
| 13 | 0:46 | Tasbih | refresh icon «إعادة ضبط اليوم» (app bar, left end) | hover | name: إعادة ضبط اليوم | 3.5 s |  |
| 14 | 0:50 | Tasbih | refresh icon «إعادة ضبط اليوم» | click | name: إعادة ضبط اليوم | 12.0 s | Count drops to 0 at once, no dialog. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اختر الذكر والهدف واضغط | Pick the dhikr and target, then tap | ዚክሩንና ግቡን ይምረጡ፣ ይንኩ |
| 0:06–0:13 | ستة أذكار جاهزة | Six ready phrases | ስድስት ዝግጁ ዚክሮች |
| 0:13–0:20 | الهدف: 33 • 100 • 300 • 500 • 1000 | Target: 33 • 100 • 300 • 500 • 1000 | ግብ፦ 33 • 100 • 300 • 500 • 1000 |
| 0:20–0:29 | اضغط المسبحة: الرقم والشريط | Tap the beads: number and bar | መስበሐውን ይንኩ፦ ቁጥሩና አሞሌው |
| 0:29–0:38 | «أتممت الهدف — بارك الله فيك ✨» | “Target reached — may Allah bless you ✨” | «ግቡን አሳክተዋል — አላህ ይባርክዎ ✨» |
| 0:38–0:46 | لكل ذكر عدّه في كل يوم | Each phrase, its own count each day | ለእያንዳንዱ ዚክር በየቀኑ የራሱ ቁጥር |
| 0:46–0:55 | «إعادة ضبط اليوم» — بلا سؤال | “Reset today” — no confirmation | «ዛሬን ዳግም አስጀምር» — ያለ ማረጋገጫ |
| 0:55–1:02 | غدًا: ذكرك الخاص | Tomorrow: your own dhikr | ነገ፦ የራስዎ ዚክር |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P14 (Medium): «إعادة ضبط اليوم» zeroes the count with no confirmation or undo; the narration warns about it.
- WSH-P18 (Low): the target chip resets to 33 every time the screen opens.
- WSH-P31 (Improvement): no Space or Enter key to count on Windows.

## Windows vs Android

Haptic tap on each count on Android only; on Windows click the beads (no keyboard shortcut).

## Changed from the syllabus after checking the code

- The tap area is the middle column (phrase, beads, bar and the hint «اضغط في أي مكان لتسبّح»), not the whole screen.
- Lifetime milestones are at 1000, 10,000 and 50,000 tasbihat; not reached in this video.
- Friday check: WSH-P14 (Medium) may add a confirm or undo to the reset; re-check the last two segments if it lands.

Code: lib/screens/tasbih_screen.dart (_phrases 6, _targets [33,100,300,500,1000], _tap haptic + milestones, _reset no dialog, reset_today_tooltip, target_label_prefix, of_target_prefix, tasbih_target_complete_message, tap_anywhere_to_tasbih_message, gold bar when complete); lib/widgets/misbaha_3d.dart; lib/repositories/milestone_repository.dart (_tasbihThresholds).
