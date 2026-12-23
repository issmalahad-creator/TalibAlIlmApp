# Day 150 · WSH-30 · إنجاز الفترات وتعديلها / Ticking and editing blocks

Amharic title: ክፍለ ጊዜያትን ማጠናቀቅና ማስተካከል (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أنجزت نصف الفترة؟ سجّلها نصفًا. وعدّل أي فترة دون أن تغادر يومك.
- **English:** Did half the block? Log half. And edit any block without leaving your day.
- **Amharic (needs native check):** ክፍለ ጊዜውን ግማሽ ሠሩ? ግማሽ ይመዝግቡ። ማንኛውንም ክፍለ ጊዜ ከቀንዎ ሳይወጡ ያስተካክሉ።

## Before recording

- Life Engine with the plan from day 148 (all packs except «😴 النوم المبكر»). Start on «مُحرّك الحياة». What the «الآن» card shows depends on the clock; recording between 09:00 and 12:00 puts «💼 عمل أو دراسة مركّزة» there.
- Today: «📖 ورد القرآن» not ticked; the block «📚 قراءة أو درس علمي» (pillar «طلب العلم», 21:00–21:30) has no number target yet.
- Long-press with the mouse: hold the left button about 1 s on the block row (not on its ring).
- The −/+ buttons have no labels; fractions are given for the rows in view. Confirm them in a dry run.
- This video adds a block «قراءة حرة» (08:00–09:00); remove it afterwards in «تعديل الخطة» → «الفترات» if you don't want it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | أنجزت نصف الفترة؟ سجّلها نصفًا. وعدّل أي فترة دون أن تغادر يومك. | Did half the block? Log half. And edit any block without leaving your day. |
| 0:07–0:14 | انزل إلى «فترات اليوم». بجانب كل فترة دائرة، وتحت اسمها وقتها. | Scroll to “Today's blocks”. Each block has a circle beside it, and its time under its name. |
| 0:14–0:22 | اضغط الدائرة مرة فتمتلئ نصفًا، ومرة ثانية فتمتلئ ذهبًا بعلامة صح، والثالثة تفرّغها. | Tap the circle once and it fills half, twice and it turns gold with a check, a third time empties it. |
| 0:22–0:31 | اضغط على الفترة مطوّلًا، فتفتح «تعديل الفترة»: من وإلى، والنشاط، والمحور، والتصنيف، وهدف رقمي. | Press and hold a block to open “Edit block”: from and to, the activity, the pillar, the category, and a number target. |
| 0:31–0:39 | هنا نجعل لفترة القراءة هدفًا: صفحتين، ثم «حفظ». | Here we give the reading block a target: two pages, then “Save”. |
| 0:39–0:47 | صار للفترة عدّاد بدل الدائرة: زر الزيادة مرتين، فتكتمل اثنتان من اثنتين باللون الذهبي. | The block now has a counter instead of a circle: plus twice, and two of two turns gold. |
| 0:47–0:56 | ولفترة جديدة اضغط «أضِف فترة» تحت القائمة، واملأها بالطريقة نفسها. يتحدث اليوم كله بعد الحفظ. | For a new block, tap “Add a block” under the list and fill it the same way. The whole day updates after saving. |
| 0:56–1:04 | غدًا: المهام وملاحظة اليوم. | Tomorrow: tasks and the day note. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Life Engine «مُحرّك الحياة» | (hold) | wait |  | 6.5 s |  |
| 2 | 0:07 | Life Engine | list | scroll {'direction': 'down', 'clicks': 8} | fraction: [0.5, 0.6] | 1.5 s | «فترات اليوم» header near the top. |
| 3 | 0:09 | Life Engine › «فترات اليوم» | block rows (ring, name, time, pillar tag) | hover | text: فترات اليوم | 5.0 s |  |
| 4 | 0:14.5 | Life Engine › «فترات اليوم» | ring of «📖 ورد القرآن» (right end of its row) | click | text: ورد القرآن | 2.5 s | A tap anywhere on the row cycles too. Half-filled gold. |
| 5 | 0:17.5 | Life Engine › «فترات اليوم» | row «📖 ورد القرآن» again | click | text: ورد القرآن | 2.5 s | Full gold with a check; name struck through. |
| 6 | 0:20.5 | Life Engine › «فترات اليوم» | row «📖 ورد القرآن» again (empties it) | click | text: ورد القرآن | 1.5 s |  |
| 7 | 0:22.5 | Life Engine › «فترات اليوم» | row «📚 قراءة أو درس علمي» (21:00–21:30, pillar «طلب العلم»; press and hold) | long_press 1.0 | text: قراءة أو درس علمي | 1.5 s | Hold on the activity text, not on the ring. |
| 8 | 0:25.5 | Sheet «تعديل الفترة» | buttons «من  21:00» «إلى  21:30», fields «النشاط», «المحور», «التصنيف» | hover | text: تعديل الفترة | 5.5 s |  |
| 9 | 0:31 | Sheet «تعديل الفترة» | + of «هدف رقمي» (left end of that row), twice | click {'times': 2, 'interval_s': 0.8} | fraction: [0.07, 0.8] | 1.0 s | «بلا» → 1 → 2; the «الوحدة» field appears. Confirm the position in the dry run. |
| 10 | 0:34 | Sheet «تعديل الفترة» | field «الوحدة» (hint «صفحة · دقيقة · فيديو») | type `صفحة` | text: الوحدة | 1.5 s |  |
| 11 | 0:36.5 | Sheet «تعديل الفترة» | button «حفظ» | click | text: حفظ | 2.5 s | The sheet's own «حفظ» button; the block «📖 مراجعة الحفظ» behind the sheet also contains the word, so if the finder hits it, use the button at the sheet's bottom instead. |
| 12 | 0:40 | Life Engine › «فترات اليوم» | + of the new counter «− 0/2 +» on «📚 قراءة أو درس علمي» (left end), twice | click {'times': 2, 'interval_s': 1.0} | fraction: [0.83, 0.5] | 4.0 s | The counter sits at the row's right end (where the ring was); its + is the leftmost of the three parts. 0/2 → 2/2 gold. Confirm the position. |
| 13 | 0:47 | Life Engine › «فترات اليوم» | button «أضِف فترة» under the list | click | text: أضِف فترة | 1.5 s |  |
| 14 | 0:49 | Sheet «فترة جديدة» (08:00–09:00) | field «النشاط» (focused) | type `قراءة حرة` | focused:  | 1.5 s |  |
| 15 | 0:51.5 | Sheet «فترة جديدة» | button «حفظ» | click | text: حفظ | 12.5 s | The sheet's own «حفظ» button; the block «📖 مراجعة الحفظ» behind the sheet also contains the word, so if the finder hits it, use the button at the sheet's bottom instead. The block joins the list; ring and «الآن» card refresh. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | نصف فترة؟ سجّلها نصفًا | Half a block? Log half | ግማሽ ክፍለ ጊዜ? ግማሽ ይመዝግቡ |
| 0:07–0:14 | «فترات اليوم» | “Today's blocks” | «የዛሬ ክፍለ ጊዜያት» |
| 0:14–0:22 | فارغة ← نصف ← كاملة ← فارغة | Empty → half → full → empty | ባዶ → ግማሽ → ሙሉ → ባዶ |
| 0:22–0:31 | ضغط مطوّل ← «تعديل الفترة» | Press and hold → “Edit block” | ረጅም መጫን → «ክፍለ ጊዜ አርትዕ» |
| 0:31–0:39 | «هدف رقمي»: 2 صفحة ← «حفظ» | “Number target”: 2 pages → “Save” | «የቁጥር ግብ»፦ 2 ገጽ → «አስቀምጥ» |
| 0:39–0:47 | − 2/2 + ذهبي | − 2/2 + gold | − 2/2 + ወርቃማ |
| 0:47–0:56 | «أضِف فترة» | “Add a block” | «ክፍለ ጊዜ አክል» |
| 0:56–1:04 | غدًا: المهام وملاحظة اليوم | Tomorrow: tasks and the day note | ነገ፦ ተግባራትና የዕለቱ ማስታወሻ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P22 (Low): a block can't end after midnight (end must be after start).
- New, not in FIX_PLAN (please check on the Lenovo): a block added with «أضِف فترة» is saved with sort 0, and the day lists blocks by sort first, so it may show near the top instead of at its time.
- The pillar menu in the block sheet shows the emoji twice for suggestion pillars («🕌 🕌 الصلاة والذكر») — new, cosmetic.

## Windows vs Android

Long-press = hold the mouse button on Windows, a finger hold on the phone.

## Changed from the syllabus after checking the code

- The demo sets a number target on the «📚 قراءة أو درس علمي» block instead of changing its time (Flutter's dial picker can't be driven reliably by the script); the time buttons are shown.
- A block with a number target shows a «− n/target +» counter in place of its ring; a tap on the row then does nothing (only − and +).
- A new block's sheet opens as «فترة جديدة» at 08:00–09:00 with the cursor in «النشاط»; «حفظ» stays off until it has text.
- The narration says the day updates after saving, not that it re-sorts by time (see the new bug).

Code: lib/screens/life_plan_screen.dart (_slotRow InkWell onTap _cycleSlot / onLongPress _editSlotInline, _TriTick, _QtyStepper, life_add_block_inline); lib/screens/life_plan_edit_screen.dart (showLifeSlotSheet default 08:00–09:00, _SlotForm life_edit_slot/life_add_slot, life_field_*, _QtyTargetField life_qty_off + unit field, _pickTime end > start); lib/repositories/life_plan_repository.dart (cycleSlot, upsertSlot keeps sort 0, slots orderBy sort, start_min).
