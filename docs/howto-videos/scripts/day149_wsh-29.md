# Day 149 · WSH-29 · قراءة يومك / Reading your day

Amharic title: ቀንዎን ማንበብ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** نظرة واحدة إلى هذه الصفحة تخبرك أين أنت من يومك.
- **English:** One look at this page tells you where you are in your day.
- **Amharic (needs native check):** ይህን ገጽ አንድ ጊዜ ማየት በቀንዎ የት እንዳሉ ይነግርዎታል።

## Before recording

- Life Engine with the plan from day 148 (all packs except «😴 النوم المبكر»). Start on «مُحرّك الحياة». What the «الآن» card shows depends on the clock; recording between 09:00 and 12:00 puts «💼 عمل أو دراسة مركّزة» there.
- The three «أهمّ 3 لليوم» fields empty today. The steps type two priorities; the text saves when the field loses focus or on Enter.
- The pillar strip scrolls sideways; on Windows use Shift + mouse wheel over it (no mouse drag, WSH-P8).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | نظرة واحدة إلى هذه الصفحة تخبرك أين أنت من يومك. | One look at this page tells you where you are in your day. |
| 0:06–0:13 | في الأعلى: اليوم ورقمه في خطتك، والدورة، ورقم اليوم من تسعين. | At the top: the day's number in your plan, the cycle, and the day out of ninety. |
| 0:13–0:22 | ثم البطاقة الكبيرة: «الآن» والفترة التي أنت فيها باللون الذهبي، أو «استعدّ للفترة القادمة». الزر الدائري يسجّلها منجزة. | Then the big card: “Now” and the block you're in, in gold, or “Get ready for the next block”. The round button marks it done. |
| 0:22–0:29 | تحتها حلقة اليوم: النسبة، وكم فترة أنجزت من مجموعها. | Below it, the day ring: the percent, and how many blocks you've done out of the total. |
| 0:29–0:38 | ثم «أهمّ 3 لليوم»: اكتب حتى ثلاث أولويات، وتُحفظ حين تخرج من الحقل. اضغط الدائرة بجانبها حين تنجزها. | Then “Top 3 for today”: write up to three priorities; each saves when you leave the field. Tap the circle beside it when done. |
| 0:38–0:46 | وبعدها شريط المحاور: لكل محور رمزه واسمه، وشريط ذهبي بتقدّمه اليوم. | After that, the pillar strip: each pillar with its emoji, its name, and a gold bar of today's progress. |
| 0:46–0:55 | على الهاتف اسحبه جانبًا. وعلى ويندوز ضع المؤشر عليه، وحرّك العجلة وأنت تضغط Shift. | On the phone, swipe it sideways. On Windows, put the pointer on it and turn the wheel while holding Shift. |
| 0:55–1:02 | غدًا: إنجاز الفترات وتعديلها. | Tomorrow: ticking and editing blocks. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Life Engine «مُحرّك الحياة» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | Life Engine | header «اليوم N · الدورة C (اليوم d/90)» | hover | text: الدورة | 6.0 s |  |
| 3 | 0:13 | Life Engine | big card «الآن · HH:MM–HH:MM» (gold) or «استعدّ للفترة القادمة» (green) | hover | fraction: [0.5, 0.2] | 5.5 s |  |
| 4 | 0:19 | Life Engine | round button on the big card (left end) | click | fraction: [0.13, 0.2] | 3.0 s | Marks the current block done; under «استعدّ…» it marks the next block. Confirm the position in the dry run. |
| 5 | 0:22.5 | Life Engine | day ring (percent, «n / m») | hover | fraction: [0.5, 0.36] | 6.0 s |  |
| 6 | 0:29 | Life Engine | first field «أضِف أولويّة…» under «أهمّ 3 لليوم» | click | text: أضِف أولويّة… | 0.5 s |  |
| 7 | 0:30 | Life Engine | first priority field | type `مراجعة جزء عمّ` | focused:  | 1.5 s | Saved when the field loses focus (the next click); the counter «0 / 1» appears. |
| 8 | 0:32.5 | Life Engine | next empty field «أضِف أولويّة…» | click | text: أضِف أولويّة… | 0.5 s |  |
| 9 | 0:33.5 | Life Engine | second priority field | type `الاتصال بالوالدين` | focused:  | 1.5 s | Saved when the next click moves the focus away. |
| 10 | 0:35.5 | Life Engine | circle beside the first priority | click | fraction: [0.92, 0.47] | 2.5 s | Circle turns into a gold check, text struck through; counter «1 / 2». Confirm the position in the dry run. |
| 11 | 0:38.5 | Life Engine | list | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 1.5 s |  |
| 12 | 0:40.5 | Life Engine | pillar strip (emoji, name, gold bar per pillar) | hover | fraction: [0.5, 0.45] | 6.0 s |  |
| 13 | 0:47 | Life Engine | pillar strip, wheel with Shift held (scrolls it sideways) | scroll {'direction': 'down', 'clicks': 6, 'modifier': 'Shift'} | fraction: [0.5, 0.45] | 8.0 s | Hold Shift during the wheel clicks. If the runner can't add the modifier, skip it; the narration still fits. |
| 14 | 0:55.5 | Life Engine | (hold) | wait |  | 6.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | أين أنت من يومك | Where you are in your day | በቀንዎ የት እንዳሉ |
| 0:06–0:13 | «اليوم N · الدورة C (اليوم d/90)» | “Day N · cycle C (day d/90)” | «ቀን N · ዙር C (ቀን d/90)» |
| 0:13–0:22 | «الآن» أو «استعدّ للفترة القادمة» • ◯ منجزة | “Now” or “Get ready” • ◯ done | «አሁን» ወይም «ለቀጣዩ ይዘጋጁ» • ◯ ተጠናቋል |
| 0:22–0:29 | حلقة اليوم: النسبة • n / m | Day ring: percent • n / m | የቀኑ ቀለበት፦ መቶኛ • n / m |
| 0:29–0:38 | 🎯 «أهمّ 3 لليوم» | 🎯 “Top 3 for today” | 🎯 «የዛሬ ዋና 3» |
| 0:38–0:46 | شريط المحاور: تقدّم كل محور | Pillar strip: each pillar's progress | የምሰሶዎች አሞሌ፦ የእያንዳንዱ እድገት |
| 0:46–0:55 | ويندوز: Shift + العجلة | Windows: Shift + wheel | ዊንዶውስ፦ Shift + መሽከርከሪያ |
| 0:55–1:02 | غدًا: إنجاز الفترات وتعديلها | Tomorrow: ticking and editing blocks | ነገ፦ ክፍለ ጊዜያትን ማጠናቀቅና ማስተካከል |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P8 (Medium): no mouse-drag scrolling for the pillar strip on Windows; Shift + wheel works.
- WSH-P23 (Low): the strip drops the first word of a pillar name that has no leading emoji (suggestion pillars have one, so not seen here).
- WSH-P22 (Low): blocks can't run past midnight.

## Windows vs Android

The pillar strip scrolls sideways only by touch, or Shift + wheel on Windows.

## Changed from the syllabus after checking the code

- Priorities save on Enter or when the field loses focus; the tick circle works only once the line has text.
- When the day's blocks are all past, the card reads «أكملت فترات اليوم — بارك الله فيك» or «راحة».
- Friday check: WSH-P8 (Medium) may add mouse dragging to the strip; then replace the Shift + wheel segment.

Code: lib/screens/life_plan_screen.dart (_headerLine life_day_word/life_cycle_word, _nowCard life_now/life_get_ready/life_day_complete/life_rest + _CompleteButton, _DayRing, _mitCard life_mit_title + _MitRow life_mit_hint commit on blur/submit, _pillarsStrip horizontal reverse list).
