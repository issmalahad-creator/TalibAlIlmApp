# Day 30 · RDR-21 · شريط الختمة / Khatma strip and the «الختمات» sheet

Amharic title: የኸትማ አሞሌ (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تابع ختمتك وسجّل موضعك دون أن تخرج من المصحف.
- **English:** Follow your khatma and record your place without leaving the Mushaf.
- **Amharic (needs native check):** ከሙስሐፉ ሳይወጡ ኸትማዎን ይከታተሉ፣ ቦታዎንም ይመዝግቡ።

## Before recording

- One reading khatma («ختمتي», whole Quran, juzʼ 1–30, 30 days) created at least a day before, recorded up to page 21.
- Mushaf home in Arabic on page 24, bars showing, listen bar and tajweed off — so the strip shows «سجّل حتى ص ٢٤».
- Dry run: check the ⋮ position on the card (KHATM_CARD_MENU) and that its tooltip reads «عرض القائمة».
- After recording: «صفحة أخرى» saved page 30 — set the khatma back with «صفحة أخرى» → 21, or delete it and re-create it for day 31.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تابع ختمتك وسجّل موضعك دون أن تخرج من المصحف. | Follow your khatma and record your place without leaving the Mushaf. |
| 0:06–0:14 | في أسفل الصفحة شريط الختمة: حلقة التقدّم، واسم الختمة، والنسبة، وما بقي من ورد اليوم. | At the bottom of the page is the khatma strip: the progress ring, the khatma's name, the percentage, and what is left of today's portion. |
| 0:14–0:21 | قرأت أبعد من الموضع المسجّل؟ اضغط «سجّل حتى ص» ورقم صفحتك، فيُحفظ موضعك. | Read past your recorded place? Tap “Mark up to p.” with your page number and your place is saved. |
| 0:21–0:30 | اضغط أيقونة العَلَم في الأعلى: «الختمات». لكل ختمة بطاقة بكتاب ثلاثي الأبعاد، ونسبتها، وورد اليوم من صفحة إلى صفحة. | Tap the flag at the top: “Completion Plans”. Each khatma has a card with a 3D book, its percentage, and today's portion from page to page. |
| 0:30–0:37 | وتحتها الأيام الباقية، وشارة تقول إن كنت متقدّمًا أو على الخطة أو متأخرًا. | Under it the days left, and a badge saying whether you are ahead, on track or behind. |
| 0:37–0:44 | «تابع القراءة» يأخذك إلى صفحتك التالية مباشرة. | “Continue reading” takes you straight to your next page. |
| 0:44–0:52 | و«صفحة أخرى» تكتب فيها رقم صفحة ثم تضغط علامة الصح. | “Another page” lets you type a page number, then tap the tick. |
| 0:52–1:00 | ومن النقاط الثلاث: «قائمة الأوراد»، و«تعديل الختمة»، و«أعِد جدولة الخطة»، و«مسح الخطة». | From the three dots: “Portions list”, “Edit plan”, “Reschedule Plan” and “Delete Plan”. |
| 1:00–1:06 | غدًا: أنشئ ختمة جديدة من المصحف. | Tomorrow: create a new khatma from the reader. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 24 | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | khatma strip: ring, «ختمتي», %, «باقي اليوم … ص» | hover | text: ختمتي | 8.0 s |  |
| 3 | 0:14 | Mushaf (home) | «سجّل حتى ص ٢٤» on the strip | click | text: سجّل حتى ص | 7.0 s | Message «سُجّل موضعك في الختمة: صفحة ٢٤»; the button goes (nothing ahead to record). |
| 4 | 0:21 | Mushaf (home) | flag «الختمات» | click | name: الختمات (fallback [-464, 24] px from top-right) | 2.5 s |  |
| 5 | 0:24 | «الختمات» sheet | card: 3D book, %, «X من Y», «ورد اليوم» «من ص a إلى ص b» | hover | text: ورد اليوم | 6.0 s |  |
| 6 | 0:30 | «الختمات» sheet | «باقي N يوم» and the plan badge | hover | text: باقي 29 يوم | 7.0 s | The number depends on the prep date: set it in the dry run. Badge: «متقدم عن الخطة 🌱», «بالضبط حسب الخطة» or «متأخر قليلًا عن الخطة». |
| 7 | 0:37 | «الختمات» sheet | «تابع القراءة» | hover | text: تابع القراءة | 7.0 s | Hover only; a click would close the sheet and jump to the next page. |
| 8 | 0:44 | «الختمات» sheet | «صفحة أخرى» | click | text: صفحة أخرى | 2.0 s | A box «سجّل موضعك» opens with a ✓. |
| 9 | 0:46 | «الختمات» sheet | box «سجّل موضعك» | type `30` | focused:  | 2.0 s |  |
| 10 | 0:48 | «الختمات» sheet | keyboard (same as the ✓) | key `Enter` |  | 4.0 s | Saved; the card updates. Outside 1–604 for this khatma it would say «اكتب صفحة بين … و…». |
| 11 | 0:52 | «الختمات» sheet | ⋮ on the card | click | name: عرض القائمة (fallback [-60, 485] px from top-right) | 2.0 s |  |
| 12 | 0:54 | Card menu | «أعِد جدولة الخطة» | hover | text: أعِد جدولة الخطة | 5.0 s | Rows: «قائمة الأوراد», «تعديل الختمة», «أعِد جدولة الخطة», «مسح الخطة». Open none. |
| 13 | 0:59 | Card menu | keyboard | key `Escape` |  | 1.0 s |  |
| 14 | 1:00 | «الختمات» sheet | keyboard | key `Escape` |  | 6.0 s | Sheet closes. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الختمة من داخل المصحف | Your khatma inside the Mushaf | ኸትማዎ በሙስሐፉ ውስጥ |
| 0:06–0:14 | الحلقة • الاسم • النسبة • «باقي اليوم» | Ring • name • % • “left today” | ቀለበት • ስም • መቶኛ • «ዛሬ የቀረ» |
| 0:14–0:21 | «سجّل حتى ص ٢٤» | “Mark up to p. 24” | «እስከ ገጽ 24 መዝግብ» |
| 0:21–0:30 | العَلَم ← «الختمات» | The flag → “Completion Plans” | ባንዲራው → «ኸትማዎች» |
| 0:30–0:37 | «باقي N يوم» + شارة الخطة | “N days left” + plan badge | «N ቀን ቀረ» + የዕቅድ ምልክት |
| 0:37–0:44 | «تابع القراءة» | “Continue reading” | «ንባብዎን ይቀጥሉ» |
| 0:44–0:52 | «صفحة أخرى» ← اكتب الرقم | “Another page” → type the number | «ሌላ ገጽ» → ቁጥሩን ይጻፉ |
| 0:52–1:00 | الأوراد • تعديل • جدولة • مسح | Portions • edit • reschedule • delete | ክፍሎች • አርትዕ • እንደገና መርሐ ግብር • ሰርዝ |
| 1:00–1:06 | غدًا: ختمة جديدة | Tomorrow: a new khatma | ነገ፦ አዲስ ኸትማ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P2 (High): a card offered «قرأت حتى ص N» for any page, even outside the khatma — fixed in PR #19 (merged): now only inside the range and ahead; a typed page outside it says «اكتب صفحة بين … و…».
- RDR-P14 (Low): the «الختمات» sheet opens bright in night mode.
- RDR-P17 (Low): in «مسح الخطة» the cancel button reads «تراجع»; not opened here.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The strip's button is «سجّل حتى ص ٢٤»; after it, the card shows no «قرأت حتى ص N» (the reader's page is no longer ahead of the recorded one, per PR #19's rule), so the video does not show that button.
- The ⋮ rows are «قائمة الأوراد», «تعديل الختمة», «أعِد جدولة الخطة», «مسح الخطة».
- Friday check: card buttons follow PR #19 (merged); re-check that «قرأت حتى ص N» shows only for a page inside the khatma and ahead.

Code: lib/screens/mushaf_semantic_reader_screen.dart (flag tooltip khatm_reading_plans_short, _openKhatmSheet (create_plan_action, CompletionGoalListView currentPageHint), _khatmStrip mkh_today_left / mkh_today_done / mkh_record_to, _khatmCanRecord, _recordKhatm mkh_recorded); lib/widgets/khatm/khatm_goal_card_3d.dart (badges ahead_of_plan_badge / on_track_badge / behind_plan_badge, wird + khatm_wird_range, khatm_days_left, khatm_continue_reading, khatm_read_up_to + khatmHintIsRecordable, khatm_other_page + khatm_record_position_label + khatm_page_out_of_range, PopupMenu khatm_werd_list_title / khatm_edit_plan_title / reschedule_plan_action / delete_plan_action); lib/widgets/completion_goal_list_view.dart.
