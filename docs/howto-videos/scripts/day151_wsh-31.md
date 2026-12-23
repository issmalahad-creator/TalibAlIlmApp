# Day 151 · WSH-31 · المهام وملاحظة اليوم / Tasks and the day note

Amharic title: ተግባራትና የዕለቱ ማስታወሻ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اختم يومك بدقيقة: ما الذي حصل، وما هدف الغد؟
- **English:** Close your day in a minute: what happened, and what's tomorrow's goal?
- **Amharic (needs native check):** ቀንዎን በአንድ ደቂቃ ይዝጉ፦ ምን ሆነ፣ የነገው ግብ ምንድን ነው?

## Before recording

- Life Engine with the plan from day 148 (all packs except «😴 النوم المبكر»). Start on «مُحرّك الحياة». What the «الآن» card shows depends on the clock; recording between 09:00 and 12:00 puts «💼 عمل أو دراسة مركّزة» there.
- Before recording, add three tasks in «تعديل الخطة» → tab «المهام» → «إضافة»: a daily task «قراءة ورد التفسير»; a weekly task «زيارة الأقارب» with weekly target 2; and a milestone «إنهاء متن الأربعين النووية». (Day 153 shows how.) None ticked today.
- No day note saved yet today.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اختم يومك بدقيقة: ما الذي حصل، وما هدف الغد؟ | Close your day in a minute: what happened, and what's tomorrow's goal? |
| 0:06–0:14 | تحت الفترات قسم «المهام»: عاداتك اليومية والأسبوعية، ومعالمك التي تُنجز مرة واحدة. | Below the blocks is “Tasks”: your daily and weekly habits, and your one-time milestones. |
| 0:14–0:22 | المهمة اليومية لها دائرة مثل الفترات: نصف، ثم كاملة. والأسبوعية تعرض ما أنجزته من هدف الأسبوع. | A daily task has a circle like the blocks: half, then full. A weekly one shows how much of the week's target you've done. |
| 0:22–0:29 | والمَعلَم عليه راية: تنجزه بضغطة واحدة، مرة في عمرك. | A milestone carries a flag: one tap ticks it, once and for good. |
| 0:29–0:36 | وفي آخر الصفحة «ملاحظة اليوم وهدف الغد». اضغطها. | At the very end is “Today's note and tomorrow's goal”. Tap it. |
| 0:36–0:45 | اكتب تحت «كيف كان يومك؟» ما سار جيدًا وما أعاقك، وتحت «هدف الغد» أهمّ شيء تبدأ به غدًا. | Under “How was your day?” write what went well and what held you back; under “Tomorrow's goal”, the one thing to start with. |
| 0:45–0:53 | واختر مزاجك من الوجوه الخمسة، واضغط الوجه نفسه مرة أخرى لتلغيه. ثم «حفظ». | Pick your mood from the five faces, and tap the same face again to clear it. Then “Save”. |
| 0:53–1:02 | غدًا: تعديل الخطة، والبداية بالمحاور. | Tomorrow: editing the plan, starting with pillars. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Life Engine «مُحرّك الحياة» | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Life Engine | list down to «المهام» | scroll {'direction': 'down', 'clicks': 15} | fraction: [0.5, 0.6] | 1.5 s |  |
| 3 | 0:08 | Life Engine › «المهام» | section header «المهام» and its rows | hover | text: قراءة ورد التفسير | 6.0 s |  |
| 4 | 0:14.5 | Life Engine › «المهام» | daily task «قراءة ورد التفسير» (tap twice: half, then full) | click {'times': 2, 'interval_s': 1.5} | text: قراءة ورد التفسير | 2.5 s |  |
| 5 | 0:19 | Life Engine › «المهام» | weekly task «زيارة الأقارب» (trailing «0/2» → «1/2») | click | text: زيارة الأقارب | 3.0 s |  |
| 6 | 0:22.5 | Life Engine › «المهام» | milestone «🚩 إنهاء متن الأربعين النووية» | click | text: إنهاء متن الأربعين | 6.0 s | Ticked and struck through; tapping again would undo it today. |
| 7 | 0:29 | Life Engine | list to the end | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 1.5 s |  |
| 8 | 0:31 | Life Engine | row «✍️ ملاحظة اليوم وهدف الغد» («دقيقة تأمّل تختم يومك») | click | text: ملاحظة اليوم وهدف الغد | 4.5 s |  |
| 9 | 0:36 | Note sheet | field under «كيف كان يومك؟» (hint «ما الذي سار جيدًا؟ وما الذي أعاقك؟») | click | text: ما الذي سار جيدًا | 0.5 s |  |
| 10 | 0:37 | Note sheet | day field | type `أنهيت الورد، وتأخرت في الرياضة.` | focused:  | 2.0 s |  |
| 11 | 0:40 | Note sheet | field under «هدف الغد» (hint «أهمّ شيء واحد تبدأ به غدًا») | click | text: أهمّ شيء واحد تبدأ به غدًا | 0.5 s |  |
| 12 | 0:41 | Note sheet | goal field | type `الرياضة بعد الفجر` | focused:  | 3.5 s |  |
| 13 | 0:45.5 | Note sheet | mood face 😊 under «مزاجك» | click | text: 😊 | 2.0 s |  |
| 14 | 0:48 | Note sheet | mood face 😊 again (clears it), then 🙂 | click | text: 😊 | 1.5 s |  |
| 15 | 0:50 | Note sheet | mood face 🙂 | click | text: 🙂 | 2.5 s |  |
| 16 | 0:53 | Note sheet | button «حفظ» | click | text: حفظ | 9.0 s | The sheet's own «حفظ» button; the block «📖 مراجعة الحفظ» behind the sheet also contains the word, so if the finder hits it, use the button at the sheet's bottom instead. Sheet closes. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اختم يومك بدقيقة | Close your day in a minute | ቀንዎን በአንድ ደቂቃ ይዝጉ |
| 0:06–0:14 | «المهام»: يومي • أسبوعي • مَعلَم | “Tasks”: daily • weekly • milestone | «ተግባራት»፦ ዕለታዊ • ሳምንታዊ • ምዕራፍ |
| 0:14–0:22 | اليومية: نصف ← كاملة • الأسبوعية: n/هدف | Daily: half → full • weekly: n/target | ዕለታዊ፦ ግማሽ → ሙሉ • ሳምንታዊ፦ n/ግብ |
| 0:22–0:29 | 🚩 المَعلَم: ضغطة واحدة | 🚩 Milestone: one tap | 🚩 ምዕራፍ፦ አንድ ንክኪ |
| 0:29–0:36 | «ملاحظة اليوم وهدف الغد» | “Today's note and tomorrow's goal” | «የዛሬ ማስታወሻና የነገ ግብ» |
| 0:36–0:45 | «كيف كان يومك؟» • «هدف الغد» | “How was your day?” • “Tomorrow's goal” | «ቀንዎ እንዴት ነበር?» • «የነገ ግብ» |
| 0:45–0:53 | 😔 😐 🙂 😊 🤩 ← «حفظ» | 😔 😐 🙂 😊 🤩 → “Save” | 😔 😐 🙂 😊 🤩 → «አስቀምጥ» |
| 0:53–1:02 | غدًا: تعديل الخطة — المحاور | Tomorrow: editing the plan — pillars | ነገ፦ እቅዱን ማስተካከል — ምሰሶዎች |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P25 (Low): saving the note isn't error-guarded (a failed save would throw).
- WSH-P9 (Medium): «أرشفة» in the editor deletes a never-used task outright (not shown here).

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- A daily task with a number target shows a «− n/target +» counter instead of a circle (not in this demo).
- A weekly task's line shows «done/target» on its left, and ticks once per tap for the week.
- The note row's subtitle is «دقيقة تأمّل تختم يومك»; the sheet's save button reads «حفظ».
- Friday check: WSH-P9 (Medium, archive deletes unused items) may change the editor's task archive; day 153 depends on it more than this one.

Code: lib/screens/life_plan_screen.dart (_tasksSection daily _TriTick _cycleTask / _QtyStepper, weekly trailing done/target _toggleTask, milestones 🚩 _toggleMilestone; _noteRow life_note_title/sub); lib/screens/life_day_note_sheet.dart (life_note_day_label/hint, life_note_goal_label/hint, life_note_mood_label, _moods 😔😐🙂😊🤩 tap-again clears, _save, life_note_save).
