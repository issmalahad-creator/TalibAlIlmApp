# Day 144 · WSH-24 · جدول جرعات مخصّص / Custom dose schedules

Amharic title: ብጁ የመድኃኒት መርሐ ግብር (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** وصفتك ليست من الجاهزة؟ اكتبها كما هي: بالساعات أو بالأوقات.
- **English:** Your prescription isn't one of the ready ones? Enter it as it is: by hours or by set times.
- **Amharic (needs native check):** ትዕዛዝዎ ከዝግጁዎቹ አይደለም? እንዳለ ያስገቡት፦ በሰዓታት ወይም በተወሰኑ ጊዜያት።

## Before recording

- Arabic UI, Mushaf home. «علاجاتي» opens from the menu search («علاجاتي»; result «علاجاتي (منبه الأدوية)»), screen title «علاجاتي». Demo names only («دواء تجريبي»); the app times doses and never prescribes. Use a test profile if you don't want demo courses in your own.
- Start on «علاجاتي» with the course from day 143. This video saves a second course «دواء تجريبي ٢» (three set times a day, 10 days), used and deleted on day 146.
- The −/+ buttons of the steppers have no labels; the steps give fractions for rows scrolled to mid-screen. Confirm them in a dry run.
- Flutter's time picker: the steps accept the offered 14:00 with «حسنًا».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | وصفتك ليست من الجاهزة؟ اكتبها كما هي: بالساعات أو بالأوقات. | Your prescription isn't one of the ready ones? Enter it as it is: by hours or by set times. |
| 0:07–0:14 | اضغط «إضافة علاج» واكتب الاسم. ثم انزل إلى «كيف تُوزَّع الجرعات؟». | Tap “Add medicine” and type the name. Then scroll to “How are the doses spread?”. |
| 0:14–0:22 | في «كل عدد ساعات» اختر رقاقة الساعات، أو غيّر «عدد الساعات بين الجرعات» بزرّي النقص والزيادة. | Under “Every few hours”, pick an hours chip, or change “Hours between doses” with the minus and plus buttons. |
| 0:22–0:31 | أو اختر «أوقات محددة»: تظهر الأوقات رقائق. اضغط وقتًا لتغيّره، أو «إضافة وقت» لتزيد واحدًا. | Or choose “Set times”: the times show as chips. Tap one to change it, or “Add time” for another. |
| 0:31–0:38 | وبعدّاد «مرات في اليوم» تتوزّع الأوقات بالتساوي ابتداءً من أول وقت. | With the “Times a day” counter, the times spread evenly from the first one. |
| 0:38–0:46 | ثم «مدة العلاج»: بالعدّاد أو برقاقة الأيام. وتحتها «يبدأ من»: زر للتاريخ وزر للساعة. | Then “Course length”: with the counter or a day chip. Below it, “Starts from”: one button for the date, one for the time. |
| 0:46–0:55 | ومفتاح «منبّه لكل جرعة» يشغّل التنبيهات أو يوقفها. واقرأ السطر الأخير: التطبيق لا يصف علاجًا. | The “Alarm for each dose” switch turns the alerts on or off. Read the last line: the app doesn't prescribe. |
| 0:55–1:04 | اضغط «احفظ وجهّز المنبهات»، فيظهر العلاج الجديد في القائمة. وغدًا: أخذ الجرعة وتخطّيها وتغيير وقتها. | Tap “Save and set the alarms”, and the new course joins the list. Tomorrow: taking, skipping and moving a dose. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | My medicines «علاجاتي» | (hold) | wait |  | 6.5 s |  |
| 2 | 0:07 | My medicines | floating button «إضافة علاج» (bottom-left) | click | text: إضافة علاج | 1.5 s |  |
| 3 | 0:09 | New medicine «علاج جديد» | field «اسم العلاج» | type `دواء تجريبي ٢` | text: اسم العلاج | 1.5 s |  |
| 4 | 0:11 | New medicine | form | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.55] | 2.5 s | «كيف تُوزَّع الجرعات؟» and the «كل عدد ساعات» row in view. |
| 5 | 0:15 | New medicine | + of «عدد الساعات بين الجرعات» (left end of that row) | click | fraction: [0.074, 0.52] | 6.0 s | 8 → 9 س; the «كل N ساعات» chips above unselect. Confirm the position in the dry run. |
| 6 | 0:22 | New medicine | segment «أوقات محددة» | click | text: أوقات محددة | 2.5 s | Chips 08:00 and 20:00 appear, then «إضافة وقت». |
| 7 | 0:25.5 | New medicine | chip «إضافة وقت» | click | text: إضافة وقت | 2.5 s | Time picker opens at 14:00. |
| 8 | 0:28.5 | Time picker | button «حسنًا» | click | text: حسنًا | 2.5 s | Chip 14:00 joins 08:00 and 20:00; «مرات في اليوم» now reads 3. |
| 9 | 0:31.5 | New medicine | row «مرات في اليوم» and hint «تغيير العدد يوزّع الأوقات بالتساوي…» | hover | text: مرات في اليوم | 6.0 s |  |
| 10 | 0:38 | New medicine | form | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.55] | 1.5 s |  |
| 11 | 0:40 | New medicine | day chip «10» under «مدة العلاج» (fourth chip from the right) | click | fraction: [0.56, 0.47] | 2.5 s | «مدة العلاج» shows «10 يوم». Confirm the chip position in the dry run. |
| 12 | 0:43 | New medicine | buttons under «يبدأ من»: date «اليوم» and time | hover | text: يبدأ من | 3.0 s | Hover only. |
| 13 | 0:46.5 | New medicine | switch «منبّه لكل جرعة» (off, then on again) | click {'times': 2, 'interval_s': 1.5} | text: منبّه لكل جرعة | 2.0 s |  |
| 14 | 0:50.5 | New medicine | form to the end: disclaimer «التطبيق ينظّم التوقيت فقط ولا يصف علاجًا…» | scroll {'direction': 'down', 'clicks': 15} | fraction: [0.5, 0.55] | 4.5 s |  |
| 15 | 0:55.5 | New medicine | bottom button «احفظ وجهّز المنبهات» | click | text: احفظ وجهّز المنبهات | 8.5 s | Back on «علاجاتي»: «دواء تجريبي ٢» under «العلاجات الحالية». |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | بالساعات أو بالأوقات | By hours or by set times | በሰዓታት ወይም በተወሰኑ ጊዜያት |
| 0:07–0:14 | «كيف تُوزَّع الجرعات؟» | “How are the doses spread?” | «መጠኖቹ እንዴት ይከፋፈላሉ?» |
| 0:14–0:22 | «عدد الساعات بين الجرعات» − + | “Hours between doses” − + | «በመጠኖች መካከል ያሉ ሰዓታት» − + |
| 0:22–0:31 | «أوقات محددة» • «إضافة وقت» | “Set times” • “Add time” | «የተወሰኑ ጊዜያት» • «ጊዜ አክል» |
| 0:31–0:38 | «مرات في اليوم»: توزيع متساوٍ | “Times a day”: spread evenly | «በቀን ስንት ጊዜ»፦ እኩል ክፍፍል |
| 0:38–0:46 | «مدة العلاج» • «يبدأ من» | “Course length” • “Starts from” | «የሕክምናው ጊዜ» • «ከ… ይጀምራል» |
| 0:46–0:55 | «منبّه لكل جرعة» • التطبيق لا يصف علاجًا | “Alarm for each dose” • no prescribing | «ለእያንዳንዱ መጠን ማንቂያ» • አያዝዝም |
| 0:55–1:04 | احفظ • غدًا: أخذ الجرعة وتغييرها | Save • tomorrow: taking and moving doses | አስቀምጥ • ነገ፦ መውሰድና ማንቀሳቀስ |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P1 / WSH-P1 (High): alarms didn't fire on Windows — fixed on master.

## Windows vs Android

Same form on both; the time picker is Flutter's own dial on both.

## Changed from the syllabus after checking the code

- The start label is «يبدأ من» in set-times mode and «أول جرعة» in every-few-hours mode; the video shows «يبدأ من».
- Day chips are 3, 5, 7, 10, 14, 30; hour chips 4, 6, 8, 12, 24 (as «كل N ساعات»); the hours stepper runs 1–72 and «مرات في اليوم» 1–8.
- The video saves the second course (needed for day 146) instead of only reading the disclaimer.

Code: lib/screens/medication_edit_screen.dart (SegmentedButton med_mode_interval/med_mode_times, hour ChoiceChips, _Stepper med_interval_custom 1–72, InputChip _editTime, ActionChip med_add_time + _addTime 14:00, _Stepper med_times_per_day + spreadTimesOfDay, med_times_spread_hint, med_days_label + day chips, med_first_dose/med_start_from + _pickStartDate/_pickStartTime, SwitchListTile med_reminders_on, med_disclaimer).
