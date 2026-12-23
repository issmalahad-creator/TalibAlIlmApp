# Day 31 · RDR-22 · أنشئ ختمة جديدة / Create a khatma from the reader

Amharic title: ከሙስሐፉ አዲስ ኸትማ ይፍጠሩ (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** خطّط لختمة جديدة من داخل المصحف في دقيقة.
- **English:** Plan a new khatma from inside the Mushaf in a minute.
- **Amharic (needs native check):** ከሙስሐፉ ውስጥ ሆነው አዲስ ኸትማ በአንድ ደቂቃ ያቅዱ።

## Before recording

- Mushaf home in Arabic on page 1, bars showing. The khatma from day 30 may stay.
- Dry run: in «خطة ختم جديدة» note the range slider's thumbs, the «+» beside «المدة (الأيام)», a colour coin and a cover after the scrolls; set the fractions below.
- After recording: delete the new khatma (card ⋮ → «مسح الخطة» → «حذف»), so later videos start clean.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | خطّط لختمة جديدة من داخل المصحف في دقيقة. | Plan a new khatma from inside the Mushaf in a minute. |
| 0:06–0:13 | اضغط العَلَم، ثم «إنشاء الخطة». في الأعلى كتاب وعدد الصفحات كل يوم، وتاريخ النهاية. | Tap the flag, then “Create Plan”. At the top: a book, the pages per day, and the end date. |
| 0:13–0:21 | اختر خطة جاهزة: سبعة أيام بتحزيب الصحابة، أو ثلاثين جزءًا يوميًا، أو ستين، أو تسعين بهدوء. | Pick a ready plan: seven days in the Companions' division, thirty at a juzʼ a day, sixty, or ninety gently. |
| 0:21–0:29 | أو حدّد «نطاق الختمة» بالأجزاء: اسحب طرفي الشريط من جزء إلى جزء. | Or set the “Plan range” in ajzāʾ: drag the slider's ends from one juzʼ to another. |
| 0:29–0:36 | وغيّر «المدة (الأيام)» بالناقص والزائد، فيتغيّر عدد الصفحات اليومية فورًا. | Change “Duration (days)” with minus and plus, and the daily pages change at once. |
| 0:36–0:45 | في «اسم الختمة» اختر لونًا وتصميم غلاف، واكتب اسمًا. | Under “Plan name”, pick a colour and a cover design, and type a name. |
| 0:45–0:55 | وفي «الإيقاع والتذكير»: وزّع الورد على الصلوات إن شئت، واختر «وقت التذكير». | In “Rhythm & reminder”: split the portion across prayers if you like, and choose a “Reminder time”. |
| 0:55–1:01 | ثم اضغط «إنشاء الخطة»، فتظهر بطاقتك الجديدة. | Then tap “Create Plan” and your new card appears. |
| 1:01–1:06 | غدًا: جلسة قراءة بمؤقّت. | Tomorrow: a timed reading session. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | flag «الختمات» | click | name: الختمات (fallback [-464, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | «الختمات» sheet | + «إنشاء الخطة» in the sheet header | click | name: إنشاء الخطة (fallback [-500, 432] px from top-right) | 5.0 s | «خطة ختم جديدة» opens: 3D book, «N صفحة» with «كل يوم لتختم في موعدك», «النهاية (المتوقَّعة): …». |
| 4 | 0:13 | New khatma | preset «7 يومًا · تحزيب الصحابة» | click | text: يومًا · تحزيب الصحابة | 4.0 s | The «تحزيب الصحابة» switch turns on too. |
| 5 | 0:17 | New khatma | preset «30 يومًا · جزء يوميًا» | click | text: يومًا · جزء يوميًا | 6.0 s | Title of the next section reads «نطاق الختمة: الجزء 1 – 30». |
| 6 | 0:23 | New khatma | range slider: the left thumb (juzʼ 30 in Arabic layout) | drag {'to_fraction': [0.6, 0.6], 'seconds': 1.2} | fraction: [0.12, 0.6] | 4.5 s | The title becomes «نطاق الختمة: الجزء 1 – 15» and the pages per day drop. |
| 7 | 0:29 | New khatma | sheet body | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 1.5 s |  |
| 8 | 0:31 | New khatma | «+» beside the days in «المدة (الأيام)» | click | fraction: [0.14, 0.5] | 5.0 s | 31 days; «N صفحة» at the top changes. |
| 9 | 0:36 | New khatma | sheet body | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 1.5 s |  |
| 10 | 0:38 | New khatma › «اسم الختمة» | a colour coin | click | fraction: [0.3, 0.42] | 2.0 s |  |
| 11 | 0:40 | New khatma › «اسم الختمة» | name box «ختمتي - …» | click | text: ختمتي - | 0.5 s |  |
| 12 | 0:41 | New khatma › «اسم الختمة» | name box | key `Ctrl+A` |  | 0.5 s |  |
| 13 | 0:42 | New khatma › «اسم الختمة» | name box | type `ختمة النصف الأول` | focused:  | 3.0 s |  |
| 14 | 0:45 | New khatma | sheet body | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 2.0 s |  |
| 15 | 0:47 | New khatma › «الإيقاع والتذكير» | switch «توزيع الورد على الصلوات» and «وقت التذكير» · «الوقت» 8:00 PM | hover | text: وقت التذكير | 8.0 s | Hover only; the reminder stays on at its default. |
| 16 | 0:55 | New khatma | «إنشاء الخطة» (big button) | click | text: إنشاء الخطة | 11.0 s | Sheet closes; the new card «ختمة النصف الأول» shows in «الختمات». Hold to the end. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ختمة جديدة في دقيقة | A new khatma in a minute | አዲስ ኸትማ በአንድ ደቂቃ |
| 0:06–0:13 | العَلَم ← «إنشاء الخطة» | The flag → “Create Plan” | ባንዲራው → «ዕቅድ ፍጠር» |
| 0:13–0:21 | ٧ • ٣٠ • ٦٠ • ٩٠ يومًا | 7 • 30 • 60 • 90 days | 7 • 30 • 60 • 90 ቀናት |
| 0:21–0:29 | «نطاق الختمة»: من جزء إلى جزء | “Plan range”: juzʼ to juzʼ | «የዕቅዱ ወሰን»፦ ከጁዝ እስከ ጁዝ |
| 0:29–0:36 | «المدة (الأيام)» − / + | “Duration (days)” − / + | «የቆይታ ጊዜ (ቀናት)» − / + |
| 0:36–0:45 | لون • غلاف • اسم | Colour • cover • name | ቀለም • ሽፋን • ስም |
| 0:45–0:55 | «الإيقاع والتذكير» | “Rhythm & reminder” | «ምት እና ማስታወሻ» |
| 0:55–1:01 | «إنشاء الخطة» ← بطاقة جديدة | “Create Plan” → a new card | «ዕቅድ ፍጠር» → አዲስ ካርድ |
| 1:01–1:06 | غدًا: جلسة قراءة بمؤقّت | Tomorrow: a timed reading session | ነገ፦ በሰዓት ቆጣሪ የሚደረግ ንባብ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P17 (Low): if the new khatma is deleted later, the cancel button in «مسح الخطة» reads «تراجع».

## Windows vs Android

Same on both. The reminder is a Windows notification on the PC and a phone notification on Android (Windows notifications were added after the syllabus).

## Changed from the syllabus after checking the code

- Preset cards read «7 يومًا · تحزيب الصحابة», «30 يومًا · جزء يوميًا», «60 يومًا · نصف جزء», «90 يومًا · بهدوء».
- The name box starts filled with «ختمتي - <today's date>»; colour coins and «تصميم الغلاف» choices are in the same «اسم الختمة» section.
- The reminder is on by default at 8:00 PM; syllabus said no reminder fires on Windows, but notification_service.dart now initialises Windows notifications.
- Friday check: RDR-P7 (Medium) — confirm on the Lenovo that a khatma reminder toast actually fires; draft PR #25 also touches notification_service.dart.

Code: lib/widgets/completion_goal_list_view.dart (openNewCompletionGoalSheet: nameController khatm_default_name_prefix, presets khatm_preset_week / _month / _2months / _3months, header new_completion_plan_title + khatm_per_day + khatm_confirm_end_label, khatm_range_field_label RangeSlider 1–30, khatm_tahzeeb_toggle_label + khatm_tahzeeb_info_tooltip, khatm_duration_field_label _RoundStep, khatm_name_field_label KhatmColorCoin / MushafCoverChoice, khatm_rhythm_label khatm_session_distribution_toggle_label / khatm_reminder_toggle_label / khatm_reminder_time_label (default 20:00), create_plan_action); lib/screens/mushaf_semantic_reader_screen.dart (_openKhatmSheet + button); lib/services/notification_service.dart (_windowsInit, scheduleGoalReminder).
