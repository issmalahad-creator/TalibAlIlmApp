# Day 41 · QTL-7 · تعديل الختمة وإعادة جدولتها ومسحها / Edit, reschedule or delete a khatma

Amharic title: ኸትማን ማስተካከል፣ እንደገና መርሐ ግብር ማውጣትና መሰረዝ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ختمتك ليست ثابتة: غيّر شكلها أو موعدها، أو احذفها.
- **English:** Your khatma isn't fixed: change its look or date, or delete it.
- **Amharic (needs native check):** ኸትማዎ ቋሚ አይደለም፦ መልኩን ወይም ቀኑን ይቀይሩ፣ ወይም ይሰርዙት።

## Before recording

- Mushaf home in Arabic, top bar showing. Both plans exist: the day-35 plan and day 37's «ختمة رمضان». This video edits, reschedules and deletes «ختمة رمضان» only.
- In the dry run, note where the ⋮ of the «ختمة رمضان» card sits after the scroll at 8 s; the KEBAB fallback is for the first card.
- Windows: reminders don't fire yet (RDR-P7); the switch is only shown.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ختمتك ليست ثابتة: غيّر شكلها أو موعدها، أو احذفها. | Your khatma isn't fixed: change its look or date, or delete it. |
| 0:06–0:14 | في «الختمات» انزل إلى بطاقة «ختمة رمضان»، واضغط نقاطها الثلاث، ثم «تعديل الختمة». | In “Completion Plans”, scroll to the “Ramadan khatma” card, press its three dots, then “Edit plan”. |
| 0:14–0:22 | هنا الألوان والأغلفة واسم الختمة ومفتاح التذكير. أما النطاق والمدة فلا يتغيّران هنا. | Here are the colours, covers, plan name and reminder switch. The range and length can't change here. |
| 0:22–0:29 | اختر اللون الأحمر واضغط «حفظ»: تتلوّن البطاقة ومصحفها فورًا. | Pick red and press “Save”: the card and its Mushaf recolour at once. |
| 0:29–0:37 | ومن القائمة نفسها «أعِد جدولة الخطة»: تقويم يفتح بعد ثلاثين يومًا. اختر يومًا ثم «حسنًا». | From the same menu, “Reschedule plan”: a calendar opens thirty days ahead. Pick a day, then “OK”. |
| 0:37–0:44 | فتتغيّر الأيام الباقية وعدد صفحات اليوم لتوافق الموعد الجديد. | The days left and today's pages change to fit the new date. |
| 0:44–0:52 | وأخيرًا «مسح الخطة»: يسألك «مسح الخطة؟»، ويطمئنك أن تقدّمك المسجَّل لن يتأثر. | Last, “Delete plan”: it asks “Delete plan?” and reassures you that your recorded progress stays. |
| 0:52–0:58 | «تراجع» يلغي، و«حذف» يزيل الخطة وتذكيرها. نضغط «حذف». | “Undo” cancels; “Delete” removes the plan and its reminder. We press “Delete”. |
| 0:58–1:04 | غدًا: أيام القراءة وسلسلتك. | Tomorrow: your reading days and streak. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | flag button «الختمات» | click | name: الختمات (fallback [-464, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | «الختمات» sheet | sheet | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 1.5 s | Until the «ختمة رمضان» card is at the top. |
| 4 | 0:10 | «الختمات» sheet | ⋮ on the «ختمة رمضان» card | click | fraction: [0.1, 0.3] | 1.5 s | Take x,y from the dry run; the same spot is used at 29 s and 44 s. |
| 5 | 0:12 | Card menu | item «تعديل الختمة» | click | text: تعديل الختمة | 2.0 s |  |
| 6 | 0:14 | Edit plan sheet | colour coins, covers, «اسم الختمة», «وقت التذكير» | hover | text: اسم الختمة | 8.0 s |  |
| 7 | 0:22 | Edit plan sheet | red coin (4th from the right) | click | fraction: [0.33, 0.45] | 2.0 s | Order right→left: blue, orange, brown, red, light green. Confirm y in the dry run. |
| 8 | 0:25 | Edit plan sheet | button «حفظ» | click | text: حفظ | 4.0 s | Sheet closes; the card is red. |
| 9 | 0:29 | «الختمات» sheet | ⋮ on the «ختمة رمضان» card | click | fraction: [0.1, 0.3] | 1.5 s |  |
| 10 | 0:31 | Card menu | item «أعِد جدولة الخطة» | click | text: أعِد جدولة الخطة | 2.0 s | Date picker opens 30 days ahead (QTL-P25). |
| 11 | 0:33 | Date picker | a day one row below the selected one | click | fraction: [0.5, 0.55] | 1.5 s | Any later day; take the spot from the dry run. |
| 12 | 0:35 | Date picker | button «حسنًا» | click | text: حسنًا | 2.0 s |  |
| 13 | 0:37 | «الختمات» sheet | «ختمة رمضان» card: «باقي … يوم» and today's pages | hover | text: ختمة رمضان | 7.0 s |  |
| 14 | 0:44 | «الختمات» sheet | ⋮ on the «ختمة رمضان» card | click | fraction: [0.1, 0.3] | 1.5 s |  |
| 15 | 0:46 | Card menu | item «مسح الخطة» | click | text: مسح الخطة | 6.0 s | Dialog «مسح الخطة؟» with «تراجع» and «حذف». |
| 16 | 0:55 | Delete dialog | button «حذف» | click | text: حذف | 3.0 s | Only the day-35 plan remains. |
| 17 | 0:58 | «الختمات» sheet | keyboard | key `Escape` |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | شكلها • موعدها • حذفها | Look • date • delete | መልክ • ቀን • መሰረዝ |
| 0:06–0:14 | ⋮ ← «تعديل الختمة» | ⋮ → “Edit plan” | ⋮ → «ኸትማ አርትዕ» |
| 0:14–0:22 | ألوان • أغلفة • اسم • تذكير | Colours • covers • name • reminder | ቀለሞች • ሽፋኖች • ስም • ማስታወሻ |
| 0:22–0:29 | أحمر ← «حفظ» | Red → “Save” | ቀይ → «አስቀምጥ» |
| 0:29–0:37 | «أعِد جدولة الخطة» ← «حسنًا» | “Reschedule plan” → “OK” | «ዕቅዱን እንደገና አውጣ» → «እሺ» |
| 0:37–0:44 | الأيام والصفحات تتغيّر | Days and pages update | ቀናትና ገጾች ይዘምናሉ |
| 0:44–0:52 | «مسح الخطة؟» — تقدّمك يبقى | “Delete plan?” — your progress stays | «ዕቅዱ ይሰረዝ?» — እድገትዎ ይቀራል |
| 0:52–0:58 | «تراجع» أو «حذف» | “Undo” or “Delete” | «ተመለስ» ወይም «ሰርዝ» |
| 0:58–1:04 | غدًا: أيام القراءة | Tomorrow: reading days | ነገ፦ የንባብ ቀናት |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P25 (Low): the reschedule date picker always opens 30 days ahead.
- RDR-P17 / QTL-P20 (Low): the delete dialog's cancel button reads «تراجع» (Undo).
- RDR-P7 (Medium): the reminder switch is accepted on Windows but nothing is scheduled.

## Windows vs Android

Same on both; the reminder only rings on Android.

## Changed from the syllabus after checking the code

- Edit, reschedule and delete are all done on «ختمة رمضان» (made on day 37), so the day-35 plan stays for later videos.
- The calendar is a Gregorian date picker; the plan stores the date in Hijri.

Code: lib/widgets/completion_goal_list_view.dart (edit sheet openEditCompletionGoalSheet :578-686, _reschedule :813-824, _confirmAndDelete :832-851, delete_plan_* strings); lib/widgets/khatm/khatm_goal_card_3d.dart (⋮ menu :140-162).
