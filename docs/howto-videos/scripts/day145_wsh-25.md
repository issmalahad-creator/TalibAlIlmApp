# Day 145 · WSH-25 · أخذ الجرعة وتخطّيها وتغيير وقتها / Taking, skipping and moving a dose

Amharic title: መጠኑን መውሰድ፣ መዝለልና ጊዜውን መቀየር (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أخذت الدواء متأخرًا ساعة؟ أزِح الجرعات التالية معه بضغطة.
- **English:** Took your medicine an hour late? Shift the following doses with it in one tap.
- **Amharic (needs native check):** መድኃኒቱን አንድ ሰዓት ዘግይተው ወሰዱ? ቀጣዮቹን መጠኖች አብረው በአንድ ንክኪ ያሸጋግሩ።

## Before recording

- Arabic UI, Mushaf home. «علاجاتي» opens from the menu search («علاجاتي»; result «علاجاتي (منبه الأدوية)»), screen title «علاجاتي». Demo names only («دواء تجريبي»); the app times doses and never prescribes. Use a test profile if you don't want demo courses in your own.
- Start on «علاجاتي» with the two demo courses from days 143-144 and at least two doses scheduled for today.
- Time picker: the steps switch it to typing (keyboard icon) and type new minutes «30», so the shift works whatever the dose's hour. If the old minutes stay in the field, press Ctrl+A before typing. Check the keyboard icon's place in a dry run.
- Which dose is «next» depends on the clock; any is fine.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | أخذت الدواء متأخرًا ساعة؟ أزِح الجرعات التالية معه بضغطة. | Took your medicine an hour late? Shift the following doses with it in one tap. |
| 0:06–0:15 | أول بطاقة «الجرعة القادمة»: اسم العلاج، ووقتها ويومها، وكم بقي عليها، ورقمها من المجموع. وتصير برتقالية حين يحين وقتها. | The first card, “Next dose”: the medicine's name, its time and day, how long is left, and its number out of the total. It turns orange when it's due. |
| 0:15–0:21 | أخذتها؟ اضغط «أخذتها»، فتنتقل البطاقة إلى الجرعة التي بعدها. | Taken it? Tap “I took it”, and the card moves on to the next dose. |
| 0:21–0:30 | وزر «خيارات» يفتح ثلاثة اختيارات: «تخطّ هذه الجرعة»، و«غيّر وقت هذه الجرعة فقط»، و«غيّرها وأزِح ما بعدها». | The “Options” button opens three choices: skip this dose, change only this dose's time, or change it and shift the rest. |
| 0:30–0:39 | اختر «غيّرها وأزِح ما بعدها» واختر الوقت الجديد: تتأخر كل الجرعات التالية بالفارق نفسه، فيبقى ما بينها كما هو. | Choose change and shift, then pick the new time: every later dose moves by the same amount, so the gaps stay the same. |
| 0:39–0:47 | وتحت «جرعات اليوم» كل جرعات يومك. اضغط جرعة أخذتها بالخطأ، ثم «أرجعها لم تؤخذ». | Under “Today's doses” is every dose of your day. Tap one you marked by mistake, then “Mark it not taken”. |
| 0:47–0:56 | وعلى الهاتف، في إشعار الجرعة زر «✓ أخذتها»: يسجّلها دون أن تفتح التطبيق. | On the phone, the dose notification has an “I took it” button: it records the dose without opening the app. |
| 0:56–1:04 | غدًا: صفحة العلاج بالتفصيل. | Tomorrow: a course's detail page. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | My medicines «علاجاتي» | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | My medicines | card «الجرعة القادمة» (name, time, day, «بعد H س M د · الجرعة N من M») | hover | text: الجرعة القادمة | 9.0 s |  |
| 3 | 0:15.5 | My medicines | button «أخذتها» on the next-dose card | click | text: أخذتها | 5.0 s | Card now shows the following dose. |
| 4 | 0:21 | My medicines | button «خيارات» on the next-dose card | click | text: خيارات | 1.5 s |  |
| 5 | 0:23 | Dose sheet (name, day and time) | choices «تخطّ هذه الجرعة», «غيّر وقت هذه الجرعة فقط», «غيّرها وأزِح ما بعدها» | hover | text: غيّر وقت هذه الجرعة فقط | 6.5 s |  |
| 6 | 0:30 | Dose sheet | choice «غيّرها وأزِح ما بعدها» (hint «يحافظ على نفس الفارق بين الجرعات…») | click | text: غيّرها وأزِح ما بعدها | 1.5 s |  |
| 7 | 0:32 | Time picker | keyboard icon (switch to typing) | click | name: التبديل إلى وضع إدخال النص | 1.0 s |  |
| 8 | 0:33.5 | Time picker, typing mode | minutes field | key `Tab` |  | 0.5 s |  |
| 9 | 0:34.5 | Time picker, typing mode | minutes field | type `30` | focused:  | 1.0 s |  |
| 10 | 0:36 | Time picker | button «حسنًا» | click | text: حسنًا | 3.0 s | This dose and every later one of the course move by the same gap. |
| 11 | 0:39 | My medicines | list | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 1.5 s | «جرعات اليوم» in view. |
| 12 | 0:41 | My medicines › «جرعات اليوم» | the row with the green check (the dose taken above) | click | fraction: [0.5, 0.45] | 1.5 s | Pick the row whose icon is a green check; confirm its position in the dry run. |
| 13 | 0:43 | Dose sheet | choice «أرجعها لم تؤخذ» | click | text: أرجعها لم تؤخذ | 4.0 s | The row's icon goes back to pending. |
| 14 | 0:47 | My medicines | list back to the top | scroll {'direction': 'up', 'clicks': 4} | fraction: [0.5, 0.6] | 17.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | أزِح الجرعات التالية بضغطة | Shift the following doses in one tap | ቀጣዮቹን መጠኖች በአንድ ንክኪ ያሸጋግሩ |
| 0:06–0:15 | «الجرعة القادمة»: الوقت • المتبقي • n من m | “Next dose”: time • time left • n of m | «ቀጣዩ መጠን»፦ ሰዓት • የቀረው • n ከ m |
| 0:15–0:21 | «أخذتها» | “I took it” | «ወሰድኩት» |
| 0:21–0:30 | «خيارات»: تخطّ • غيّر وقتها • غيّرها وأزِح | “Options”: skip • move this one • move and shift | «አማራጮች»፦ ዝለል • ይህንን ብቻ • ቀይርና አሸጋግር |
| 0:30–0:39 | الفارق بين الجرعات يبقى كما هو | The gap between doses stays the same | በመጠኖች መካከል ያለው ልዩነት አይለወጥም |
| 0:39–0:47 | «جرعات اليوم» ← «أرجعها لم تؤخذ» | “Today's doses” → “Mark it not taken” | «የዛሬ መጠኖች» → «እንዳልተወሰደ መልስ» |
| 0:47–0:56 | الهاتف: «✓ أخذتها» في الإشعار | Phone: “✓ I took it” in the notification | ስልክ፦ «✓ ወሰድኩት» በማሳወቂያው |
| 0:56–1:04 | غدًا: صفحة العلاج | Tomorrow: the course page | ነገ፦ የሕክምናው ገጽ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P33 (Improvement): no «بعد 10 دقائق» snooze on the dose notification yet.

## Windows vs Android

The «✓ أخذتها» button inside the notification is Android only; on Windows mark doses in the app.

## Changed from the syllabus after checking the code

- The sheet only lists what fits the dose: «أخذتها» and «تخطّ هذه الجرعة» unless already so, «أرجعها لم تؤخذ» for a taken or skipped dose, and the two move choices only for a pending dose.
- The time picker is switched to typing so the demo can set the minutes; on the phone you can also turn the dial.
- A move from 23:00 to 01:00 counts as the next night, not 22 hours back.

Code: lib/screens/medications_screen.dart (_NextDoseCard due colour, medCountdown, med_dose_n_of_total, med_took_it, med_more; showDoseActions med_skip/med_undo/med_move_one/med_move_all + hint, move/shift with showTimePicker; _DoseTile icons; todayDoses med_today_doses); lib/repositories/medication_repository.dart (moveDose shiftFollowing); lib/services/notification_service.dart:1023 (AndroidNotificationAction ✓ med_took_it).
