# Day 152 · WSH-32 · تعديل الخطة: المحاور / Editing the plan: pillars

Amharic title: እቅዱን ማስተካከል፦ ምሰሶዎች (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** المحاور هي أعمدة خطتك. هكذا تضيفها وتعدّلها وترتّبها.
- **English:** Pillars hold up your plan. Here's how to add, edit and order them.
- **Amharic (needs native check):** ምሰሶዎች እቅድዎን ይደግፋሉ። እንዴት እንደሚጨምሯቸው፣ እንደሚያስተካክሏቸውና እንደሚያደራጇቸው እነሆ።

## Before recording

- Life Engine with a plan built from «أضف من الاقتراحات» (all packs except «😴 النوم المبكر», so one pack is left to add in day 153) and at least 7 days of ticked blocks, so the weekly and progress screens have data. Use a test profile if you don't want demo data in your own.
- Start on «مُحرّك الحياة» (menu search «محرك»).
- This video adds a pillar «الدعوة» 🌱 (weekly, 2). Afterwards archive it or keep it; a new pillar with no blocks is deleted outright when archived (WSH-P9).
- The archive demo uses «🏃 الصحة والرياضة»: it has a block linked to it, so it is archived (not deleted) and can be restored.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | المحاور هي أعمدة خطتك. هكذا تضيفها وتعدّلها وترتّبها. | Pillars hold up your plan. Here's how to add, edit and order them. |
| 0:06–0:13 | في «مُحرّك الحياة» اضغط أيقونة المنزلقات «تعديل الخطة»: ثلاثة تبويبات، المحاور والفترات والمهام. | In the Life Engine, press the sliders icon, “Edit plan”: three tabs, Pillars, Blocks and Tasks. |
| 0:13–0:24 | في المحاور اضغط «إضافة». اكتب «الاسم»، وفي «رمز» ضع رمزًا تعبيريًا، وفي «الهدف» وصفًا قصيرًا. | On Pillars press “Add”. Type the name, put an emoji in “Emoji”, and a short description in “Target”. |
| 0:24–0:33 | اختر «الإيقاع»: يومي أو أسبوعي. في الأسبوعي حدّد «الهدف الأسبوعي» بزرّي الزيادة والنقص. | Choose the cadence: daily or weekly. For weekly, set the weekly target with the plus and minus buttons. |
| 0:33–0:40 | اختر «اللون» من النقاط، ثم «حفظ». يظهر المحور في القائمة. | Pick a colour from the dots, then “Save”. The pillar appears in the list. |
| 0:40–0:47 | اضغط أي محور لتعديله بالنموذج نفسه، واسحب مقبض النقاط الست لتغيير ترتيبه. | Tap any pillar to edit it in the same form, and drag the six-dot handle to change its order. |
| 0:47–0:56 | زر «أرشفة» يخفي المحور دون أن يمسح تقدّمه. ومن القائمة ⋮ اختر «إظهار المؤرشفة»، ثم «استعادة». | “Archive” hides a pillar without erasing its progress. From the ⋮ menu choose “Show archived”, then “Restore”. |
| 0:56–1:02 | غدًا: الفترات والمهام والاقتراحات. | Tomorrow: blocks, tasks and suggestions. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Life Engine «مُحرّك الحياة» | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Life Engine | sliders icon «تعديل الخطة» (far left of the app bar) | click | name: تعديل الخطة | 1.5 s |  |
| 3 | 0:09 | Edit plan «تعديل الخطة» › المحاور | tabs «المحاور | الفترات | المهام» | hover | text: المحاور | 3.0 s |  |
| 4 | 0:14 | Edit plan › المحاور | button «إضافة» (bottom-left) | click | text: إضافة | 1.0 s | Sheet «محور جديد» opens; the cursor is already in «الاسم». |
| 5 | 0:16 | Sheet «محور جديد» | field «الاسم» | type `الدعوة` | focused:  | 1.0 s |  |
| 6 | 0:18 | Sheet «محور جديد» | field «رمز» | type `🌱` | text: رمز | 1.0 s | If typing an emoji is awkward for the script, paste it. |
| 7 | 0:20 | Sheet «محور جديد» | field «الهدف» | type `درسان في الأسبوع` | text: الهدف | 3.0 s |  |
| 8 | 0:25 | Sheet «محور جديد» | segment «أسبوعي» | click | text: أسبوعي | 2.0 s | Row «الهدف الأسبوعي» − 1 + appears. |
| 9 | 0:28 | Sheet «محور جديد» | + of «الهدف الأسبوعي» (left end of the row) | click | fraction: [0.12, 0.62] | 4.0 s | Target goes 1 → 2. Check the position in the dry run. |
| 10 | 0:34 | Sheet «محور جديد» | third colour dot (teal) under «اللون» | click | fraction: [0.62, 0.78] | 2.0 s | First dot (crossed circle) means no colour. |
| 11 | 0:37 | Sheet «محور جديد» | button «حفظ» | click | text: حفظ | 3.0 s | Sheet closes; «🌱 الدعوة» is last in the list. |
| 12 | 0:43 | Edit plan › المحاور | drag handle of «الدعوة» (left end of its row) | drag {'to_fraction': [0.07, 0.2]} | fraction: [0.07, 0.55] | 3.0 s | On Windows the list adds its own drag handle at the row's end; confirm the grab point in the dry run. Drop it at the top. |
| 13 | 0:48 | Edit plan › المحاور | archive icon «أرشفة» on row «🏃 الصحة والرياضة» | click | name: أرشفة | 2.0 s | Use the «أرشفة» icon on the «الصحة والرياضة» row, not on «الدعوة» (a new pillar is deleted, WSH-P9). Row dims and leaves the list. |
| 14 | 0:51 | Edit plan | ⋮ menu → «إظهار المؤرشفة» | click | offset_from_top_left_px: [24, 28] | 1.0 s |  |
| 15 | 0:52 | Edit plan › menu | item «إظهار المؤرشفة» | click | text: إظهار المؤرشفة | 1.5 s | «الصحة والرياضة» shows faded and struck through. |
| 16 | 0:54 | Edit plan › المحاور | restore icon «استعادة» on «الصحة والرياضة» | click | name: استعادة | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | المحاور: أعمدة خطتك | Pillars: the columns of your plan | ምሰሶዎች፦ የእቅድዎ አምዶች |
| 0:06–0:13 | «تعديل الخطة»: المحاور • الفترات • المهام | “Edit plan”: Pillars • Blocks • Tasks | «እቅድ አርትዕ»፦ ምሰሶዎች • ክፍለ ጊዜያት • ተግባራት |
| 0:13–0:24 | «إضافة»: الاسم • رمز • الهدف | “Add”: Name • Emoji • Target | «አክል»፦ ስም • ኢሞጂ • ዒላማ |
| 0:24–0:33 | الإيقاع: يومي أو أسبوعي | Cadence: daily or weekly | ምት፦ ዕለታዊ ወይም ሳምንታዊ |
| 0:33–0:40 | اختر اللون ثم «حفظ» | Pick a colour, then “Save” | ቀለም ይምረጡ፣ ከዚያ «አስቀምጥ» |
| 0:40–0:47 | اضغط لتعديل • اسحب لترتيب | Tap to edit • drag to reorder | ለማስተካከል ይንኩ • ለማደራጀት ይጎትቱ |
| 0:47–0:56 | «أرشفة» ثم «إظهار المؤرشفة» ← «استعادة» | “Archive”, then “Show archived” → “Restore” | «አርኪቭ»፣ ከዚያ «የተከማቹ አሳይ» → «መልስ» |
| 0:56–1:02 | غدًا: الفترات والمهام | Tomorrow: blocks and tasks | ነገ፦ ክፍለ ጊዜያትና ተግባራት |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P9 (Medium): «أرشفة» deletes a never-used pillar outright with no undo; only pillars with blocks go to «إظهار المؤرشفة». The demo archives a pillar that has a block.
- WSH-P21 (Low): the editor forces right-to-left even in English. Not seen in Arabic.
- WSH-P8 (Medium): no mouse-drag scrolling on Windows (the pillar strip on the main screen); reordering here uses the drag handle.

## Windows vs Android

Windows: drag the handle at the row's end with the mouse. Android: long-press a row and drag it.

## Changed from the syllabus after checking the code

- Archiving a pillar that no block uses deletes it at once (it never reaches «إظهار المؤرشفة»); the demo archives «الصحة والرياضة», which has a block.
- Sheet title is «محور جديد»; «حفظ» stays off until «الاسم» has text. Colour row starts with a «no colour» dot, then 8 colours.
- Draft PR #26 restyles the «إضافة» button solid brand green; same label and place.

Code: lib/screens/life_plan_edit_screen.dart (_editPillar, _archivePillar, _reorderPillars, PopupMenu archived/suggest, _PillarForm, _EditRow tooltips life_archive/life_restore, FAB life_add); lib/repositories/life_plan_repository.dart (canHardDeletePillar); lib/screens/life_plan_screen.dart (tune icon tooltip life_edit_plan); basic_translations.dart life_* keys.
