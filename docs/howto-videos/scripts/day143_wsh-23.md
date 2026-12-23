# Day 143 · WSH-23 · إضافة علاج بسرعة / Adding a medicine (quick)

Amharic title: መድኃኒት በፍጥነት መጨመር (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** علاج كل اثنتي عشرة ساعة لأسبوع؟ التطبيق يحسب كل الجرعات وينبّهك لكل واحدة.
- **English:** A medicine every twelve hours for a week? The app works out every dose and alerts you for each.
- **Amharic (needs native check):** በየ12 ሰዓቱ ለአንድ ሳምንት የሚወሰድ መድኃኒት? መተግበሪያው ሁሉንም መጠኖች አስልቶ ለእያንዳንዱ ያሳውቅዎታል።

## Before recording

- Arabic UI, Mushaf home. «علاجاتي» opens from the menu search («علاجاتي»; result «علاجاتي (منبه الأدوية)»), screen title «علاجاتي». Demo names only («دواء تجريبي»); the app times doses and never prescribes. Use a test profile if you don't want demo courses in your own.
- No course yet, so the empty state «لا علاجات بعد» shows.
- On Windows (master f337aeb) notifications are set up and exact timing is always on, so the save goes straight back to the list; on Android the first save asks for notifications and then for «المنبهات والتذكيرات» with an explanation sheet.
- This course («دواء تجريبي», every 12 hours, 7 days) is used again on days 145-146; keep it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | علاج كل اثنتي عشرة ساعة لأسبوع؟ التطبيق يحسب كل الجرعات وينبّهك لكل واحدة. | A medicine every twelve hours for a week? The app works out every dose and alerts you for each. |
| 0:07–0:14 | افتح «علاجاتي» من القائمة. القائمة فارغة: «لا علاجات بعد». اضغط «إضافة علاج». | Open My medicines from the menu. It's empty: “No medicines yet”. Tap “Add medicine”. |
| 0:14–0:21 | اكتب «اسم العلاج»، وإن شئت «الجرعة» كما كتبها طبيبك. | Type the medicine's name and, if you like, the dose as your doctor wrote it. |
| 0:21–0:30 | تحت «اختر طريقة الوصفة» وصفات جاهزة: كل ثماني ساعات، أو كل اثنتي عشرة، أو مرة يوميًا، وغيرها. اضغط «كل 12 ساعة». | Under “Choose the prescription” are ready patterns: every eight hours, every twelve, once a day, and more. Tap “Every 12 hours”. |
| 0:30–0:37 | يتغيّر سطر «مثال شائع» ليريك علاجًا يُوصف عادة بهذه الطريقة. | The “Common example” line changes to show a medicine often prescribed this way. |
| 0:37–0:46 | انزل إلى «الحساب والتوقيتات»: سبعة أيام في أربع وعشرين ساعة، تقسيم اثنتي عشرة، تساوي أربع عشرة جرعة، يومًا بيوم. | Scroll to “Calculation and times”: seven days of twenty-four hours, divided by twelve, makes fourteen doses, day by day. |
| 0:46–0:55 | اضغط «احفظ وجهّز المنبهات». على الهاتف يطلب الإذن بالإشعارات والمنبهات أول مرة. ثم تظهر «الجرعة القادمة». | Tap “Save and set the alarms”. On the phone it asks for notification and alarm permission the first time. Then “Next dose” appears. |
| 0:55–1:02 | التطبيق ينظّم التوقيت فقط؛ اتبع وصفة طبيبك. وغدًا: جدول جرعات مخصّص. | The app only handles the timing; follow your doctor's prescription. Tomorrow: a custom dose schedule. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:07 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:08 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:09 | Side menu › search | search box | type `علاجاتي` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 5 | 0:10 | Side menu › search | result «علاجاتي (منبه الأدوية)» | click | text: علاجاتي (منبه الأدوية) | 1.5 s | Menu closes; «علاجاتي» opens. |
| 6 | 0:11 | My medicines «علاجاتي» | empty state «لا علاجات بعد» and button «إضافة علاج» | click | text: إضافة علاج | 2.0 s |  |
| 7 | 0:14 | New medicine «علاج جديد» | field «اسم العلاج» | click | text: اسم العلاج | 0.5 s |  |
| 8 | 0:15 | New medicine | field «اسم العلاج» (then the pointer rests on «الجرعة (اختياري)», left empty) | type `دواء تجريبي` | focused:  | 6.0 s |  |
| 9 | 0:21.5 | New medicine | preset chips under «اختر طريقة الوصفة» («كل 8 ساعات» selected) | hover | text: اختر طريقة الوصفة | 4.5 s |  |
| 10 | 0:26.5 | New medicine | preset chip «كل 12 ساعة» | click | text: كل 12 ساعة | 3.0 s |  |
| 11 | 0:30 | New medicine | line «مثال شائع: …» | hover | text: مثال شائع | 7.0 s |  |
| 12 | 0:37 | New medicine | form | scroll {'direction': 'down', 'clicks': 12} | fraction: [0.5, 0.55] | 1.5 s |  |
| 13 | 0:39 | New medicine | card «الحساب والتوقيتات»: «7 يوم × 24 ساعة ÷ 12 = 14 جرعة», range, day rows | hover | text: الحساب والتوقيتات | 7.0 s |  |
| 14 | 0:46.5 | New medicine | bottom button «احفظ وجهّز المنبهات» | click | text: احفظ وجهّز المنبهات | 2.5 s | Windows: back to the list at once. Android: notification sheet, then exact-alarm sheet. |
| 15 | 0:50 | My medicines | card «الجرعة القادمة» (orange: the first dose is now) | wait_for | text: الجرعة القادمة | 5.0 s |  |
| 16 | 0:55.5 | My medicines | (hold) | wait |  | 6.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | كل الجرعات محسوبة ولكل واحدة منبّه | Every dose worked out, each with an alarm | ሁሉም መጠኖች ተሰልተዋል፣ ለእያንዳንዱ ማንቂያ |
| 0:07–0:14 | «لا علاجات بعد» ← «إضافة علاج» | “No medicines yet” → “Add medicine” | «ገና መድኃኒት የለም» → «መድኃኒት አክል» |
| 0:14–0:21 | «اسم العلاج» • «الجرعة (اختياري)» | “Medicine name” • “Dose (optional)” | «የመድኃኒቱ ስም» • «መጠን (አማራጭ)» |
| 0:21–0:30 | «اختر طريقة الوصفة» ← «كل 12 ساعة» | “Choose the prescription” → “Every 12 hours” | «የትዕዛዙን አይነት ይምረጡ» → «በየ12 ሰዓቱ» |
| 0:30–0:37 | «مثال شائع» | “Common example” | «የተለመደ ምሳሌ» |
| 0:37–0:46 | 7 يوم × 24 ساعة ÷ 12 = 14 جرعة | 7 days × 24 h ÷ 12 = 14 doses | 7 ቀን × 24 ሰዓት ÷ 12 = 14 መጠኖች |
| 0:46–0:55 | «احفظ وجهّز المنبهات» ← «الجرعة القادمة» | “Save and set alarms” → “Next dose” | «አስቀምጥና ማንቂያዎችን አዘጋጅ» → «ቀጣዩ መጠን» |
| 0:55–1:02 | اتبع وصفة طبيبك • غدًا: جدول مخصّص | Follow your doctor • tomorrow: custom schedule | የሐኪምዎን ትዕዛዝ ይከተሉ • ነገ፦ ብጁ መርሐ ግብር |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P1 / WSH-P1 (High): medicine alarms never fired on Windows — fixed on master (Windows notifications set up).
- New, not in FIX_PLAN: on Android the exact-alarm sheet for a medicine reuses the prayer title «لتصل تنبيهات الصلاة في وقتها بالضبط» (only its body is about medicine).
- WSH-P26 (Low): a long course plus prayers may pass Android's alarm limit on some phones.
- WSH-P33 (Improvement): a dose is an ordinary notification, no alarm sound or snooze.

## Windows vs Android

Windows: saves straight away and reminds with Windows notifications. Android: asks for notifications and exact alarms on the first save.

## Changed from the syllabus after checking the code

- Master sets up Windows notifications, so the Windows save no longer shows a permission sheet that can't be satisfied; recorded on Windows (the syllabus said Android).
- The form opens with «كل 8 ساعات» already selected (7 days); the demo switches to «كل 12 ساعة» (7 days, 14 doses). The narration doesn't read the example's drug names.
- The form title is «علاج جديد»; the first dose defaults to now, so the next-dose card is orange («حان وقتها») right after saving.
- Friday check: on the Lenovo, set a dose two minutes ahead and confirm the Windows notification appears (STR-P1 fix test).

Code: lib/screens/medications_screen.dart (_Empty med_empty_title, _add, med_add FAB); lib/screens/medication_edit_screen.dart (med_name_label/hint, med_dose_label, med_presets_title + kMedPresets, med_example_word, _PreviewCard med_preview_title + med_formula_interval, med_save, _save → ensureExactAlarmsForMedication); lib/services/medication_schedule.dart (kMedPresets); lib/widgets/notification_permission_sheet.dart (notif_exact_title reused); lib/services/notification_service.dart (desktop: notificationsEnabled/exactAlarmsEnabled true).
