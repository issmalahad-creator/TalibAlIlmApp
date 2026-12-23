# Day 58 · QTL-24 · خطط ختمي (كتب وقرآن) / All completion plans, books included

Amharic title: ሁሉም የማጠናቀቂያ ዕቅዶች፣ መጻሕፍትንም ጨምሮ (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** الختمة ليست للقرآن وحده: خطط ختمي تجمع القرآن والكتب في مكان واحد.
- **English:** Completing isn't only for the Quran: one planner holds the Quran and your books.
- **Amharic (needs native check):** ማጠናቀቅ ለቁርኣን ብቻ አይደለም፤ አንድ ዕቅድ ቁርኣንንና መጻሕፍትዎን ይይዛል።

## Before recording

- Mushaf home, Arabic UI. One Quran khatma already exists (from days 35–41), so the list shows a 3D Quran card.
- No «الأربعين النووية» plan yet. After recording, delete the new plan with «مسح الخطة» → «حذف», or restore a backup of the database.
- Don't turn on the session split or the reminder in the wizard (reminders don't fire on Windows yet).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | الختمة ليست للقرآن وحده: خطط ختمي تجمع القرآن والكتب في مكان واحد. | Completing isn't only for the Quran: one planner holds the Quran and your books. |
| 0:06–0:13 | من «كل الأقسام» افتح «خطة الختم». ترى كل خططك النشطة في صفحة «خطط ختمي». | From “All sections”, open “Completion plan”. All your active plans are on the “My Completion Plans” page. |
| 0:13–0:21 | اضغط الزر الدائري «+» في الأسفل، فيُفتح «خطة ختم جديدة»، وفيه سؤال: «ماذا تختم؟» | Tap the round “+” button at the bottom. “New Completion Plan” opens, asking “What will you complete?” |
| 0:21–0:30 | افتح القائمة: ختمة قراءة القرآن، وختم حفظه، وأربعة كتب، ثم كتب «مكتبتي» التي فتحتها مرة واحدة. | Open the list: a Quran reading khatma, a memorization khatma, four books, then the My Library books you've opened once. |
| 0:30–0:38 | اختر «الأربعين النووية». تختفي الخطط الجاهزة وأجزاء القرآن، وتصير الوحدة «وحدة» بدل الصفحة. | Choose “Al-Arba'in an-Nawawiyya”. The ready-made plans and juz range disappear, and the unit becomes “units” instead of pages. |
| 0:38–0:46 | اجعل المدة أربعة عشر يومًا، واضغط «إنشاء الخطة». ثلاث وحدات كل يوم تكفيك. | Set the duration to fourteen days and tap “Create Plan”. Three units a day are enough. |
| 0:46–0:54 | على البطاقة الجديدة: كم أنجزت من اثنين وأربعين، والأيام الباقية، و«متبقي اليوم». | On the new card: how much of the forty-two you've done, the days left, and “Remaining today”. |
| 0:54–1:01 | اضغط «أتممت ورد اليوم» فيصير السطر «أتممت ورد اليوم ✓». أو اكتب موضعك في «سجّل موضعك». | Tap “I finished today's portion” and the line becomes “Today's portion complete ✓”. Or type your place in “Record your position”. |
| 1:01–1:06 | وغدًا: إحصائياتي في القراءة. | Tomorrow: my reading stats. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.2 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `خطة الختم` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10.5 | Side menu › search | result «خطة الختم» | click | text: خطة الختم | 1.5 s | Menu closes; «خطط ختمي» opens. |
| 6 | 0:12 | My Completion Plans «خطط ختمي» | list of plans | wait_for | text: خطط ختمي | 1.0 s |  |
| 7 | 0:14 | خطط ختمي | round «+» button (bottom-left in Arabic) | click | offset_from_bottom_left_px: [44, -44] | 1.5 s | The «+» has no tooltip, so use the position. With PR #26 it is solid brand green. |
| 8 | 0:17 | New plan sheet «خطة ختم جديدة» | section «ماذا تختم؟» | wait_for | text: ماذا تختم؟ | 4.0 s |  |
| 9 | 0:21 | New plan sheet | «ماذا تختم؟» dropdown (shows «ختمة قراءة القرآن») | click | text: ختمة قراءة القرآن | 8.0 s | The list opens; hold it open while it is narrated. |
| 10 | 0:30 | New plan sheet › list | option «الأربعين النووية» | click | text: الأربعين النووية | 7.5 s | Presets and the juzʼ slider disappear; the per-day line now says «وحدة». |
| 11 | 0:38 | New plan sheet | number in «المدة (الأيام)» | click | text: المدة (الأيام) | 0.5 s | Click the big number just under this title, not the title itself; check the offset in the dry run. |
| 12 | 0:39 | New plan sheet | days field | key `Ctrl+A` | focused:  | 0.3 s |  |
| 13 | 0:40 | New plan sheet | days field | type `14` | focused:  | 1.5 s | Per-day estimate shows 3 «وحدة». |
| 14 | 0:42 | New plan sheet | sheet body | scroll {'direction': 'down', 'clicks': 8} | fraction: [0.5, 0.7] | 1.0 s |  |
| 15 | 0:44 | New plan sheet | «إنشاء الخطة» button | click | text: إنشاء الخطة | 2.0 s | Tap once only (QTL-P19). The sheet closes. |
| 16 | 0:46 | خطط ختمي | new book card (badge, «0 من 42 — باقي 42», days left, «متبقي اليوم: 3 وحدة») | hover | text: من 42 | 8.0 s | Scroll the list if the new card is below the Quran card. |
| 17 | 0:54 | خطط ختمي | «أتممت ورد اليوم» on the book card | click | text: أتممت ورد اليوم | 2.5 s |  |
| 18 | 0:57 | خطط ختمي | «سجّل موضعك» field with its ✓ (tooltip «حفظ») | hover | text: سجّل موضعك | 9.0 s | The line above now reads «أتممت ورد اليوم ✓» and the button is gone. Don't type here. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | خطة واحدة للقرآن والكتب | One planner for the Quran and books | ለቁርኣንና ለመጻሕፍት አንድ ዕቅድ |
| 0:06–0:13 | «خطة الختم» ← «خطط ختمي» | “Completion plan” → “My Completion Plans” | «የማጠናቀቂያ ዕቅድ» → «የማጠናቀቂያ ዕቅዶቼ» |
| 0:13–0:21 | زر «+» ← «ماذا تختم؟» | “+” → “What will you complete?” | «+» → «ምን ያጠናቅቃሉ?» |
| 0:21–0:30 | القرآن • الحفظ • ٤ كتب • مكتبتي | Quran • hifz • 4 books • My Library | ቁርኣን • ሐፍዝ • 4 መጻሕፍት • ቤተ መጻሕፍቴ |
| 0:30–0:38 | «الأربعين النووية»: الوحدة «وحدة» | Nawawi's Forty: the unit is “units” | የነወዊ አርባ፦ መለኪያው «ክፍል» |
| 0:38–0:46 | ١٤ يومًا ← ٣ كل يوم | 14 days → 3 a day | 14 ቀናት → በቀን 3 |
| 0:46–0:54 | المنجز • الأيام الباقية • متبقي اليوم | Done • days left • remaining today | የተጠናቀቀ • ቀሪ ቀናት • የዛሬ ቀሪ |
| 0:54–1:01 | «أتممت ورد اليوم ✓» | “Today's portion complete ✓” | «የዛሬው ድርሻ ተጠናቀቀ ✓» |
| 1:01–1:06 | غدًا: إحصائياتي في القراءة | Tomorrow: my reading stats | ነገ፦ የንባብ ስታቲስቲክሴ |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P6 (High): changing the daily target after setting sessions blocked «إنشاء» — fixed in draft PR #18. Not triggered here (no session split).
- QTL-P8 (Medium): the plan reminder switch is accepted on Windows but no reminder fires.
- QTL-P19 (Low): a double click on «إنشاء الخطة» can create two plans.
- QTL-P22 (Low): the ✎ edit icon on the card has no tooltip.
- QTL-P20 (Low): the delete dialog's cancel button reads «تراجع».
- QTL-P25 (Low): the reschedule date picker always opens 30 days ahead.

## Windows vs Android

Same on both, except plan reminders don't fire on Windows yet (QTL-P8).

## Changed from the syllabus after checking the code

- The side-menu entry is «خطة الختم»; the screen it opens is titled «خطط ختمي».
- Draft PR #26 gives the «+» button the solid brand-green look; PR #18 keeps sessions in step with the daily target (not shown).
- The narration doesn't read the exact «باقي n يوم — بمعدل …» line, since it depends on the day; the hovered card shows it.
- The «سجّل موضعك» save button is the ✓ inside the field (tooltip «حفظ»).

Code: lib/screens/completion_goals_screen.dart (completion_goals_title, FAB without tooltip); lib/widgets/completion_goal_list_view.dart (_fixedGoalOptions, _personalBookOptions from_my_library_prefix, khatm_what_label dropdown, add_library_book_hint, isQuranRange presets, khatm_duration_field_label, create_plan_action; _GoalCard: badges, weekly_progress_middle/remaining_count_prefix line, days_left_rate_message, khatm_remaining_today_prefix, khatm_done_today_action → khatm_completed_today_label, khatm_record_position_label with save_action suffix, reschedule_plan_action, delete_plan_action); app_feature_registry.dart completion_goals.
