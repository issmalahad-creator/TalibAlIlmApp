# Day 146 · WSH-26 · صفحة العلاج بالتفصيل / A course's detail page

Amharic title: የሕክምናው ዝርዝር ገጽ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كل جرعة من علاجك، يومًا بيوم، في صفحة واحدة.
- **English:** Every dose of your course, day by day, on one page.
- **Amharic (needs native check):** የሕክምናዎ እያንዳንዱ መጠን፣ በየቀኑ፣ በአንድ ገጽ።

## Before recording

- Arabic UI, Mushaf home. «علاجاتي» opens from the menu search («علاجاتي»; result «علاجاتي (منبه الأدوية)»), screen title «علاجاتي». Demo names only («دواء تجريبي»); the app times doses and never prescribes. Use a test profile if you don't want demo courses in your own.
- Start on «علاجاتي» with both demo courses. This video opens «دواء تجريبي ٢» and deletes it at the end; «دواء تجريبي» stays.
- App-bar icons on the course page (right-to-left): pencil «تعديل العلاج» then bin «حذف» at the far left.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كل جرعة من علاجك، يومًا بيوم، في صفحة واحدة. | Every dose of your course, day by day, on one page. |
| 0:06–0:13 | تحت «العلاجات الحالية» لكل علاج بطاقة: وصفته ومدته، وشريط بما أُخذ منه. اضغط البطاقة. | Under “Current medicines” each course has a card: its schedule, its length, and a bar of what's been taken. Tap the card. |
| 0:13–0:21 | في أعلى صفحته مفتاح «منبّه لكل جرعة»: أوقفه لتسكت منبهات هذا العلاج وحده. | At the top of its page is the “Alarm for each dose” switch: turn it off to silence this course's alarms only. |
| 0:21–0:30 | تحته الأيام، وفي كل يوم جرعاته: ما أُخذ وساعته، وما فات وقته بسؤال «فاتت — هل أخذتها؟». | Below it, the days, each with its doses: what was taken and when, and a missed one asking “Missed — did you take it?”. |
| 0:30–0:38 | القلم «تعديل العلاج» يفتح النموذج نفسه، والجرعات التي أخذتها تبقى كما هي. | The pencil, “Edit medicine”, opens the same form, and the doses you've taken stay as they are. |
| 0:38–0:46 | وسلة «حذف» تسألك: «حذف هذا العلاج ومنبهاته؟». اضغط «حذف». | The bin, “Delete”, asks: “Delete this medicine and its alarms?”. Tap “Delete”. |
| 0:46–0:54 | وحين ينتهي علاج ينتقل إلى قسم «انتهت» مع عدده، في أسفل القائمة. | When a course ends it moves to “Finished”, with a count, at the bottom of the list. |
| 0:54–1:00 | غدًا: أسماء الله الحسنى. | Tomorrow: the Beautiful Names of Allah. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | My medicines «علاجاتي» | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | My medicines | list | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 1.5 s | «العلاجات الحالية» and both cards in view. |
| 3 | 0:08 | My medicines › «العلاجات الحالية» | card «دواء تجريبي ٢» (schedule · 10 يوم, progress bar, «أُخذت n من m · تنتهي …») | hover | text: دواء تجريبي ٢ | 3.5 s |  |
| 4 | 0:11.5 | My medicines | card «دواء تجريبي ٢» | click | text: دواء تجريبي ٢ | 2.0 s |  |
| 5 | 0:14 | Course page «دواء تجريبي ٢» | switch «منبّه لكل جرعة» (turn off) | click | text: منبّه لكل جرعة | 3.5 s | The card on the list will show a bell-off icon. |
| 6 | 0:18 | Course page | switch «منبّه لكل جرعة» (back on) | click | text: منبّه لكل جرعة | 3.0 s |  |
| 7 | 0:21.5 | Course page | day headers «اليوم — d/m» and dose rows («الجرعة N من M», «أُخذت HH:MM» or «فاتت — هل أخذتها؟») | hover | text: الجرعة 1 من | 4.0 s |  |
| 8 | 0:26 | Course page | list | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 4.0 s |  |
| 9 | 0:30.5 | Course page | pencil «تعديل العلاج» (app bar) | click | name: تعديل العلاج | 4.0 s |  |
| 10 | 0:35 | Edit form «تعديل العلاج» | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.5 s |  |
| 11 | 0:38.5 | Course page | bin «حذف» (app bar, far left) | click | name: حذف | 1.0 s |  |
| 12 | 0:40 | Dialog «حذف هذا العلاج ومنبهاته؟» | dialog with the name, «إلغاء» and «حذف» | wait_for | text: حذف هذا العلاج ومنبهاته؟ | 3.5 s |  |
| 13 | 0:43.5 | Dialog | filled button «حذف» (left end of the dialog's buttons) | click | fraction: [0.3, 0.56] | 2.5 s | A text find for «حذف» would also hit the dialog title; use the button's position (confirm in the dry run). Back on «علاجاتي» with one course. |
| 14 | 0:46.5 | My medicines | list to the bottom («انتهت (N)» shows only once a course has ended) | scroll {'direction': 'down', 'clicks': 8} | fraction: [0.5, 0.6] | 13.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل جرعة، يومًا بيوم | Every dose, day by day | እያንዳንዱ መጠን፣ በየቀኑ |
| 0:06–0:13 | «العلاجات الحالية» ← البطاقة | “Current medicines” → the card | «የአሁን መድኃኒቶች» → ካርዱ |
| 0:13–0:21 | «منبّه لكل جرعة»: لهذا العلاج وحده | “Alarm for each dose”: this course only | «ለእያንዳንዱ መጠን ማንቂያ»፦ ለዚህ ብቻ |
| 0:21–0:30 | «أُخذت» • «فاتت — هل أخذتها؟» | “Taken” • “Missed — did you take it?” | «ተወስዷል» • «አለፈ — ወሰዱት?» |
| 0:30–0:38 | ✏️ «تعديل العلاج» — المأخوذ يبقى | ✏️ “Edit medicine” — taken doses stay | ✏️ «መድኃኒት አርትዕ» — የተወሰዱ ይቀራሉ |
| 0:38–0:46 | 🗑 «حذف هذا العلاج ومنبهاته؟» | 🗑 “Delete this medicine and its alarms?” | 🗑 «ይህን መድኃኒትና ማንቂያዎቹን ልሰርዝ?» |
| 0:46–0:54 | ما انتهى يذهب إلى «انتهت» | Ended courses go to “Finished” | ያለቁት ወደ «ያለቁ» ይሄዳሉ |
| 0:54–1:00 | غدًا: أسماء الله الحسنى | Tomorrow: the Beautiful Names | ነገ፦ መልካም የአላህ ስሞች |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Each day header reads «<اليوم/غدًا/d/m> — d/m»; rows show «الجرعة N من M», the taken time («أُخذت HH:MM») or «فاتت — هل أخذتها؟», and the time on the left.
- The finished section is a fold «انتهت (N)» at the end of the list; no course has ended in this demo, so it is only described.
- Delete asks «حذف هذا العلاج ومنبهاته؟» with «إلغاء» and «حذف» (a confirm already exists here).

Code: lib/screens/medications_screen.dart (_CourseCard notifications_off icon + med_progress; MedicationCourseScreen app bar med_edit_title / med_delete tooltips, SwitchListTile med_reminders_on → setRemindersOn, day groups, _DoseTile med_taken_at / med_late, _delete med_delete_q; finished ExpansionTile med_finished_courses); lib/repositories/medication_repository.dart (keep taken doses on edit).
