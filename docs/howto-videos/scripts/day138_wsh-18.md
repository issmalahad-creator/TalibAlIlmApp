# Day 138 · WSH-18 · ذكر مخصص في التسبيح / Your own dhikr in the tasbih

Amharic title: በተስቢሕ ውስጥ የራስዎ ዚክር (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ذكرك ليس في القائمة؟ أضفه بنفسك.
- **English:** Your dhikr isn't in the list? Add it yourself.
- **Amharic (needs native check):** ዚክርዎ በዝርዝሩ ውስጥ የለም? ራስዎ ያክሉት።

## Before recording

- Arabic UI, Mushaf home; «التسبيح» opens from the menu search («تسبيح»). The counting area is the phrase, the bead ring and the bar in the middle of the screen; a click outside that column does nothing.
- No custom phrase yet (long-press any old custom chip and delete it before recording).
- The video types «لا حول ولا قوة إلا بالله» as the example; Arabic keyboard layout on, or paste the text.
- Long-press with the mouse: hold the left button about 1 s on the chip.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ذكرك ليس في القائمة؟ أضفه بنفسك. | Your dhikr isn't in the list? Add it yourself. |
| 0:06–0:13 | في «التسبيح»، بعد الأذكار الجاهزة، اضغط «ذكر مخصص» وعليه علامة الزائد. | In Tasbih, after the ready phrases, tap “Custom dhikr” with the plus sign. |
| 0:13–0:22 | تظهر نافذة «إضافة ذكر مخصص». اكتب الذكر أو الدعاء، ثم اضغط «إضافة». | The “Add a custom dhikr” window opens. Type the dhikr or dua, then tap “Add”. |
| 0:22–0:29 | يظهر ذكرك رقاقة جديدة مع الأذكار. اختره واضغط المسبحة كما تعوّدت. | Your dhikr appears as a new chip with the others. Select it and tap the beads as usual. |
| 0:29–0:38 | لحذفه اضغط عليه مطوّلًا: «حذف هذا الذكر المخصص؟». «تراجع» يبقيه، و«حذف» يزيله. | To remove it, press and hold it: “Delete this custom dhikr?”. “Back out” keeps it, “Delete” removes it. |
| 0:38–0:46 | اضغط «تراجع» الآن لتبقيه. أما الأذكار الجاهزة فلا تُحذف بالضغط المطوّل. | Tap “Back out” for now to keep it. The ready phrases can't be removed with a long press. |
| 0:46–0:53 | ولكل ذكر مخصص عدّه اليومي الخاص، مثل غيره. | Each custom dhikr keeps its own daily count, like the rest. |
| 0:53–0:58 | غدًا: تسجيل صلوات اليوم. | Tomorrow: logging today's prayers. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08 | Side menu › search | search box | type `تسبيح` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 5 | 0:09 | Side menu › search | result «التسبيح» | click | text: التسبيح | 1.5 s | Menu closes; «التسبيح» opens. |
| 6 | 0:10.5 | Tasbih «التسبيح» | chip «ذكر مخصص» (with +), after the six phrases | click | text: ذكر مخصص | 1.5 s |  |
| 7 | 0:13 | Dialog «إضافة ذكر مخصص» | text field (hint «اكتب الذكر أو الدعاء», already focused) | type `لا حول ولا قوة إلا بالله` | focused:  | 4.0 s | Paste if typing Arabic is awkward. |
| 8 | 0:19.5 | Dialog «إضافة ذكر مخصص» | filled button «إضافة» (left end of the dialog's buttons) | click | fraction: [0.3, 0.56] | 2.5 s | A text find for «إضافة» would also hit the dialog title; use the position (confirm in the dry run). Dialog closes; the new chip appears before «ذكر مخصص». |
| 9 | 0:23 | Tasbih | new chip «لا حول ولا قوة إلا بالله» | click | text: لا حول ولا قوة | 1.5 s |  |
| 10 | 0:25 | Tasbih | bead ring | click {'times': 5, 'interval_s': 0.6} | fraction: [0.5, 0.55] | 1.0 s | Count 0 → 5. |
| 11 | 0:29.5 | Tasbih | custom chip «لا حول ولا قوة إلا بالله» (press and hold) | long_press 1.0 | text: لا حول ولا قوة | 1.0 s |  |
| 12 | 0:31.5 | Dialog «حذف هذا الذكر المخصص؟» | dialog with the phrase and «تراجع» / «حذف» | wait_for | text: حذف هذا الذكر المخصص؟ | 7.0 s |  |
| 13 | 0:39 | Dialog «حذف هذا الذكر المخصص؟» | button «تراجع» | click | text: تراجع | 2.5 s | Keeps the phrase. |
| 14 | 0:42 | Tasbih | built-in chip «الله أكبر» (press and hold: nothing happens) | long_press 1.0 | text: الله أكبر | 3.0 s |  |
| 15 | 0:46 | Tasbih | custom chip again: its count 5 is still there | click | text: لا حول ولا قوة | 12.0 s | Leave the custom phrase in place for later videos, or delete it after recording. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | أضف ذكرك بنفسك | Add your own dhikr | የራስዎን ዚክር ያክሉ |
| 0:06–0:13 | «+ ذكر مخصص» | “+ Custom dhikr” | «+ ብጁ ዚክር» |
| 0:13–0:22 | «إضافة ذكر مخصص» ← «إضافة» | “Add a custom dhikr” → “Add” | «ብጁ ዚክር ጨምር» → «አክል» |
| 0:22–0:29 | رقاقة جديدة • اضغط المسبحة | A new chip • tap the beads | አዲስ ቺፕ • መስበሐውን ይንኩ |
| 0:29–0:38 | ضغط مطوّل ← «حذف هذا الذكر المخصص؟» | Long-press → “Delete this custom dhikr?” | ረጅም መጫን → «ይህን ብጁ ዚክር ልሰርዝ?» |
| 0:38–0:46 | «تراجع» يبقيه • الجاهزة لا تُحذف | “Back out” keeps it • ready ones stay | «ተመለስ» ያቆየዋል • ዝግጁዎቹ አይሰረዙም |
| 0:46–0:53 | لكل ذكر عدّه اليومي | Each dhikr, its own daily count | ለእያንዳንዱ ዚክር የዕለት ቁጥሩ |
| 0:53–0:58 | غدًا: تسجيل الصلوات | Tomorrow: logging prayers | ነገ፦ ሶላቶችን መመዝገብ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P17 (Low): the delete dialog's keep button reads «تراجع» in Arabic but “Undo” in English (wrong key).

## Windows vs Android

Long-press is a press-and-hold of the mouse button on Windows, a finger hold on the phone.

## Changed from the syllabus after checking the code

- The chip reads «ذكر مخصص» with a + icon; the dialog buttons are «إلغاء» and «إضافة».
- Tapping a built-in chip after the long-press selects it (a normal tap); the narration only says long-press does nothing to them.

Code: lib/screens/tasbih_screen.dart (_addCustomPhrase add_custom_dhikr_title, write_dhikr_or_dua_hint, cancel/add; _confirmDeleteCustomPhrase delete_custom_dhikr_title, undo_action, delete; GestureDetector onLongPress only for custom_ keys; custom_dhikr_chip_label); lib/repositories/tasbih_repository.dart (customPhrases, todayCount per phrase).
