# Day 36 · QTL-2 · النطاق والمدة وتحزيب الصحابة / Choose range, days and the Companions' division

Amharic title: ክልል፣ ቀናትና የሶሓቦች የሰባት ቀን ክፍፍል (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ليست كل ختمة للمصحف كله في شهر. اختر نطاقك ومدتك.
- **English:** Not every khatma is the whole Mushaf in a month. Choose your range and days.
- **Amharic (needs native check):** እያንዳንዱ ኸትማ ሙሉ ሙስሐፍ በአንድ ወር አይደለም። ክልልዎንና ቀናትዎን ይምረጡ።

Sources:
- The «عن تحزيب الصحابة» dialog shows the app's own text, which quotes the hadith of ʿAbdullāh ibn ʿAmr «واقرأ في كل سبع ليال مرة» with the source [صحيح البخاري، 5052] (lib/widgets/completion_goal_list_view.dart, _kTahzeebInfoText). It is shown on screen only; the narration does not read it.

## Before recording

- Mushaf home in Arabic, top bar showing. The day-35 plan may exist; this video does not create a plan.
- Close the wizard at the end with Escape (nothing is saved).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ليست كل ختمة للمصحف كله في شهر. اختر نطاقك ومدتك. | Not every khatma is the whole Mushaf in a month. Choose your range and days. |
| 0:06–0:14 | من زر الراية افتح «الختمات»، ثم زر الإضافة. انظر إلى «نطاق الختمة: الجزء 1 – 30». | From the flag button open “Completion Plans”, then the add button. Look at “Plan range: Juzʼ 1 – 30”. |
| 0:14–0:22 | اسحب المقبض الأيسر إلى الجزء العاشر: يتغير العنوان، وتقلّ صفحات اليوم. | Drag the left handle to juzʼ ten: the title changes and the daily pages drop. |
| 0:22–0:30 | وتحت «المدة (الأيام)» اضغط زائد ثلاث مرات ثم ناقص مرة: يتغير العدد وتاريخ النهاية. | Under “Duration (days)” press plus three times, then minus once: the number and the end date change. |
| 0:30–0:37 | أو اضغط على العدد واكتب خمسة عشر. يقبل الأرقام بالشكلين. | Or click the number and type fifteen. Both digit styles work. |
| 0:37–0:45 | الآن شغّل مفتاح «تحزيب الصحابة»: يعود النطاق إلى المصحف كله، والمدة إلى سبعة أيام. | Now turn on “The Companions' Seven-Day Division”: the range returns to the whole Mushaf and the days to seven. |
| 0:45–0:53 | هذا ملء سريع لا قيد، فتغيّر الاثنين بعده كما تشاء. وزر المعلومات بجانبه يشرح التحزيب ومصدره. | It's a quick fill, not a lock; change both freely afterwards. The info button beside it explains the division and its source. |
| 0:53–1:00 | أغلق الشرح بـ«إغلاق». غدًا: لون الختمة وغلافها واسمها وتذكيرها. | Close it with “Close”. Tomorrow: the khatma's colour, cover, name and reminder. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | flag button «الختمات» | click | name: الختمات (fallback [-464, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | «الختمات» sheet | ＋ «إنشاء الخطة» | click | name: إنشاء الخطة (fallback [-504, 452] px from top-right) | 5.0 s | Wizard opens; «نطاق الختمة: الجزء 1 – 30» is under the preset cards. |
| 4 | 0:14 | New Completion Plan › range | range slider, left handle (juzʼ 30 end; the slider runs right-to-left in Arabic) | drag {'to': {'by': 'fraction', 'value': [0.65, 0.46]}} | fraction: [0.12, 0.46] | 4.0 s | Press, move slowly, release when the label reads 10. Title becomes «الجزء 1 – 10», hero «7 صفحة». Confirm the slider's y in the dry run. |
| 5 | 0:22 | New Completion Plan › duration | ＋ round button (left of the number) | click | fraction: [0.14, 0.6] | 0.8 s | 31 |
| 6 | 0:23 | New Completion Plan › duration | ＋ round button | click | fraction: [0.14, 0.6] | 0.8 s | 32 |
| 7 | 0:24 | New Completion Plan › duration | ＋ round button | click | fraction: [0.14, 0.6] | 1.5 s | 33 |
| 8 | 0:26 | New Completion Plan › duration | − round button (right of the number) | click | fraction: [0.86, 0.6] | 3.0 s | 32; the end date in the hero moves with it. |
| 9 | 0:30 | New Completion Plan › duration | day number field | click | fraction: [0.5, 0.6] | 0.8 s |  |
| 10 | 0:31 | New Completion Plan › duration | day number field | key `Ctrl+A` |  | 0.5 s |  |
| 11 | 0:32 | New Completion Plan › duration | day number field | type `15` | focused:  | 4.0 s | Hero updates (15 days). |
| 12 | 0:37 | New Completion Plan › range | switch «تحزيب الصحابة» (inside the range section, not the preset card) | click | text: تحزيب الصحابة | 7.0 s | Two labels contain this text: the 7-day preset card («يومًا · تحزيب الصحابة») and the switch. Click the switch row below the slider. Range → 1 – 30, days → 7. |
| 13 | 0:45 | New Completion Plan › range | ⓘ «عن تحزيب الصحابة» (next to the switch) | hover | name: عن تحزيب الصحابة | 3.0 s |  |
| 14 | 0:48 | New Completion Plan › range | ⓘ «عن تحزيب الصحابة» | click | name: عن تحزيب الصحابة | 5.0 s | Dialog «تحزيب الصحابة» with the app's text. |
| 15 | 0:54 | Dialog «تحزيب الصحابة» | button «إغلاق» | click | text: إغلاق | 3.0 s |  |
| 16 | 0:57 | New Completion Plan | keyboard | key `Escape` |  | 3.0 s | Close the wizard without creating. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اختر النطاق والمدة | Choose the range and the days | ክልሉንና ቀናቱን ይምረጡ |
| 0:06–0:14 | «نطاق الختمة: الجزء 1 – 30» | “Plan range: Juzʼ 1 – 30” | «የዕቅድ ክልል፦ ጁዝእ 1 – 30» |
| 0:14–0:22 | اسحب المقبض إلى الجزء ١٠ | Drag the handle to juzʼ 10 | መያዣውን ወደ ጁዝእ 10 ይጎትቱ |
| 0:22–0:30 | «المدة (الأيام)»: ＋ و − | “Duration (days)”: + and − | «ቆይታ (ቀናት)»፦ + እና − |
| 0:30–0:37 | أو اكتب العدد: 15 أو ١٥ | Or type it: 15 or ١٥ | ወይም ይጻፉ፦ 15 ወይም ١٥ |
| 0:37–0:45 | «تحزيب الصحابة»: المصحف كله في ٧ أيام | Companions' division: whole Mushaf in 7 days | የሶሓቦች ክፍፍል፦ ሙሉ ሙስሐፍ በ7 ቀን |
| 0:45–0:53 | ملء سريع لا قيد • ⓘ للشرح | A quick fill, not a lock • ⓘ explains | ፈጣን መሙያ እንጂ ገደብ አይደለም • ⓘ ያብራራል |
| 0:53–1:00 | غدًا: اللون والغلاف والاسم والتذكير | Tomorrow: colour, cover, name, reminder | ነገ፦ ቀለም፣ ሽፋን፣ ስም፣ ማስታወሻ |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both; on the phone you drag the slider handle with a finger.

## Changed from the syllabus after checking the code

- In Arabic the range slider runs right-to-left, so the juzʼ-30 handle is on the left.
- The hadith in the info dialog is shown, not read aloud.
- The day count accepts 1–3650; the switch fills range 1–30 and 7 days once and stays editable.

Code: lib/widgets/completion_goal_list_view.dart (RangeSlider :359-375, tahzeeb switch and info dialog :376-405, _kTahzeebInfoText :49, duration stepper and AnyDigitsFormatter field :413-439, setDays clamp 1–3650).
