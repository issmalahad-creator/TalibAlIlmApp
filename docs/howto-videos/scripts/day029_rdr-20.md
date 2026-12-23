# Day 29 · RDR-20 · التصفح التلقائي / Auto-scroll

Amharic title: ራስ-ሰር ማሸብለል (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اقرأ دون أن تلمس الشاشة: الصفحات تصعد وحدها بهدوء.
- **English:** Read without touching the screen: the pages glide up by themselves.
- **Amharic (needs native check):** ማያውን ሳይነኩ ያንብቡ፤ ገጾቹ በራሳቸው በቀስታ ወደ ላይ ይሄዳሉ።

## Before recording

- Mushaf home in Arabic on page 3, bars showing, listen bar and tajweed off.
- Auto-scroll speed at its default (remove "flutter.mushaf_auto_speed" from %APPDATA%\com.sunnahinstitute\talib_alilm_app\shared_preferences.json with the app closed): two bars lit.
- Dry run: check the positions of −, +, ⏸ and ✕ in the auto-scroll bar (AUTO_*).
- After recording: speed back to default (it is remembered).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اقرأ دون أن تلمس الشاشة: الصفحات تصعد وحدها بهدوء. | Read without touching the screen: the pages glide up by themselves. |
| 0:06–0:14 | من «قائمة المصحف»، في قسم «المصحف»، اضغط «التصفح التلقائي». | From the “Mushaf menu”, in the “Mushaf” section, tap “Auto-scroll”. |
| 0:14–0:21 | يتحوّل المصحف إلى العرض الرأسي إن لزم، وتبدأ الصفحات بالصعود، ويظهر شريط صغير. | The Mushaf switches to vertical view if needed, the pages start rising, and a small bar shows. |
| 0:21–0:30 | اضغط الزائد مرتين: تزيد السرعة وتضيء أعمدة أكثر. والناقص يبطئها. والسرعة تبقى محفوظة. | Tap plus twice: it speeds up and more bars light. Minus slows it. The speed is remembered. |
| 0:30–0:38 | المس الصفحة: يتوقف التصفح، ويصير الزر زر تشغيل. | Touch the page: scrolling pauses, and the button turns into play. |
| 0:38–0:45 | اضغط التشغيل ليكمل من حيث توقف. | Tap play to carry on from where it paused. |
| 0:45–0:52 | واضغط زر الإغلاق في الشريط ليتوقف التصفح التلقائي. | Tap the close button in the bar to stop auto-scroll. |
| 0:52–0:58 | غدًا: شريط الختمة. | Tomorrow: the khatma strip. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 3 | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | Mushaf menu | section «المصحف» row «التصفح التلقائي» | hover | text: التصفح التلقائي | 3.0 s |  |
| 4 | 0:11 | Mushaf menu | row «التصفح التلقائي» | click | text: التصفح التلقائي | 10.0 s | Menu closes; pages glide up; the bar − ▮▮▯▯▯ + ⏸ ✕ shows near the bottom. |
| 5 | 0:21 | Mushaf, auto-scroll | + | click | offset_from_bottom_center_px: [4, -96] | 2.0 s |  |
| 6 | 0:23 | Mushaf, auto-scroll | + | click | offset_from_bottom_center_px: [4, -96] | 3.0 s | Four bars lit. |
| 7 | 0:26 | Mushaf, auto-scroll | − | click | offset_from_bottom_center_px: [92, -96] | 4.0 s | Three bars lit. |
| 8 | 0:30 | Mushaf, auto-scroll | page (right-click, a press that opens nothing) | right_click | fraction: [0.5, 0.55] | 3.0 s | Any press on the page pauses it. A left click could open a word card or hide the bars, so the robot uses a right-click. |
| 9 | 0:33 | Mushaf, auto-scroll paused | ▶ (was ⏸) | hover | offset_from_bottom_center_px: [-44, -96] | 5.0 s |  |
| 10 | 0:38 | Mushaf, auto-scroll paused | ▶ | click | offset_from_bottom_center_px: [-44, -96] | 7.0 s | Gliding again. |
| 11 | 0:45 | Mushaf, auto-scroll | ✕ (left end of the bar) | click | offset_from_bottom_center_px: [-92, -96] | 13.0 s | Auto-scroll stops; the bar goes. Hold to the end. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | صفحات تصعد وحدها | Pages that glide up by themselves | በራሳቸው ወደ ላይ የሚሄዱ ገጾች |
| 0:06–0:14 | «المصحف» ← «التصفح التلقائي» | “Mushaf” → “Auto-scroll” | «ሙስሐፍ» → «ራስ-ሰር ማሸብለል» |
| 0:14–0:21 | عرض رأسي + شريط صغير | Vertical view + a small bar | ቀጥ ያለ እይታ + ትንሽ አሞሌ |
| 0:21–0:30 | الزائد أسرع • الناقص أبطأ | Plus faster • minus slower | መደመር ፈጣን • መቀነስ ቀርፋፋ |
| 0:30–0:38 | المس الصفحة ← توقف | Touch the page → pause | ገጹን ይንኩ → ይቆማል |
| 0:38–0:45 | التشغيل ← يكمل | Play → carries on | አጫውት → ይቀጥላል |
| 0:45–0:52 | الإغلاق ← يتوقف | Close → stops | ዝጋ → ይቆማል |
| 0:52–0:58 | غدًا: شريط الختمة | Tomorrow: the khatma strip | ነገ፦ የኸትማ አሞሌ |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both; on the phone touch the page with a finger to pause.

## Changed from the syllabus after checking the code

- The bar's − and + share the tooltip «السرعة»; ⏸/▶ and ✕ have none, so the script finds them by position.
- On Windows a right-click on the page pauses it without opening a word card (any pointer press pauses).

Code: lib/screens/mushaf_semantic_reader_screen.dart (menu row mushaf_auto_scroll under mushaf_section_mushaf; _startAutoScroll (switches to vertical), _autoTick, _setAutoSpeed + _autoSpeedPrefKey, _autoScrollBar mushaf_speed, pause Listener.onPointerDown in the vertical list, _stopAutoScroll).
