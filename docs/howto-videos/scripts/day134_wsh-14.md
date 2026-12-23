# Day 134 · WSH-14 · حفظ الأذكار واختبار نفسك / Memorising adhkar and testing yourself

Amharic title: አዝካርን መሸምደድና ራስን መፈተን (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تريد أن تحفظ ذكرًا؟ أضفه، والتطبيق يسألك عنه لاحقًا.
- **English:** Want to learn a dhikr by heart? Add it, and the app quizzes you on it later.
- **Amharic (needs native check):** ዚክርን በቃል መያዝ ይፈልጋሉ? ያክሉት፤ መተግበሪያው በኋላ ይጠይቅዎታል።

## Before recording

- Arabic UI, Mushaf home. Open «الأذكار» from the menu search («الأذكار»); the screen's own title reads «حصن المسلم» (WSH-P16).
- At least one day before recording: open «أذكار الصباح والمساء» and press «أضفه لحفظ الأذكار» on its first two adhkar, so they are due for review on the recording day.
- Start on «حصن المسلم». «أذكار الاستيقاظ من النوم» first dhikr is NOT yet added (the video adds it).
- The quiz picks any dhikr under review at random (WSH-P10), so the question on screen may differ from the dry run; that's fine.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تريد أن تحفظ ذكرًا؟ أضفه، والتطبيق يسألك عنه لاحقًا. | Want to learn a dhikr by heart? Add it, and the app quizzes you on it later. |
| 0:06–0:14 | افتح «أذكار الاستيقاظ من النوم». تحت الذكر زر صغير: «أضفه لحفظ الأذكار». اضغطه. | Open the adhkar for waking up. Under the dhikr is a small button, “Add it to adhkar memorisation”. Tap it. |
| 0:14–0:22 | يظهر سطر: «أُضيف — ستراجعه غدًا في مراجعتك اليوم». وإن ضغطته مرة ثانية قال إنه مضاف بالفعل. | A line says it was added and you'll review it tomorrow in “Your review today”. Tap again and it says it's already added. |
| 0:22–0:30 | في اليوم التالي افتح «مراجعتي» من القائمة. تُفتح بعنوان «مراجعتك اليوم». | The next day, open “My review” from the menu. It opens titled “Your review today”. |
| 0:30–0:37 | اضغط قسم «الأذكار — حصن المسلم»، فتفتح «اختبر نفسك — الأذكار». | Tap the section “Adhkar — Hisn al-Muslim”, and “Test yourself — adhkar” opens. |
| 0:37–0:45 | يعرض التطبيق أول الذكر، ويطلب منك: «أكمل الذكر». قله في نفسك، ثم اضغط «أظهر الذكر كاملًا». | The app shows the start of the dhikr and asks you to complete it. Say it to yourself, then tap “Show the whole dhikr”. |
| 0:45–0:54 | قارن بنفسك: إن كنت تحفظه فاضغط «كنت أذكره»، وإلا فاضغط «أحتاج مراجعة». ثم يأتي سؤال جديد. | Check yourself: if you knew it, tap “I remembered it”; if not, “I need review”. Then a new question comes. |
| 0:54–1:04 | هذا الاختبار من صدقك مع نفسك، لا علامات فيه. وغدًا: الرقية الشرعية، البنية والنسخ. | This test runs on your own honesty; there are no marks. Tomorrow: Ruqya, its structure and copying. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Adhkar «حصن المسلم» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Adhkar | card «أذكار الاستيقاظ من النوم» | click | text: أذكار الاستيقاظ من النوم | 2.0 s |  |
| 3 | 0:12 | Reader | button «أضفه لحفظ الأذكار» | click | text: أضفه لحفظ الأذكار | 4.0 s | Snackbar «أُضيف — ستراجعه غدًا في "مراجعتك اليوم" 🌱». The tap does not count the dhikr. |
| 4 | 0:17 | Reader | button «أضفه لحفظ الأذكار» again | click | text: أضفه لحفظ الأذكار | 4.0 s | Snackbar «هذا الذكر مضاف بالفعل لمراجعة الحفظ». |
| 5 | 0:21.5 | Reader | top strip above the dhikr (brings the faded bar back, counts nothing) | click | fraction: [0.5, 0.05] | 0.8 s |  |
| 6 | 0:22.5 | Reader | back arrow (right end of the bar) | click | offset_from_top_right_px: [-32, 32] | 1.0 s |  |
| 7 | 0:24 | Adhkar «حصن المسلم» | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 8 | 0:25.5 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 9 | 0:26.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 10 | 0:27.5 | Side menu › search | search box | type `مراجعتي` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 11 | 0:28.5 | Side menu › search | result «مراجعتي» | click | text: مراجعتي | 1.5 s | Menu closes; «مراجعتك اليوم» opens. |
| 12 | 0:30 | Review «مراجعتك اليوم» | section «الأذكار — حصن المسلم» | click | text: الأذكار — حصن المسلم | 2.0 s | Shows only when an added dhikr is due (prep added two a day earlier). Scroll if other sections come first. |
| 13 | 0:33 | Quiz «اختبر نفسك — الأذكار» | opening words and «أكمل الذكر» | wait_for | text: أكمل الذكر | 6.0 s |  |
| 14 | 0:41 | Quiz | button «أظهر الذكر كاملًا» | click | text: أظهر الذكر كاملًا | 4.5 s |  |
| 15 | 0:49.5 | Quiz | button «كنت أذكره» | click | text: كنت أذكره | 4.0 s | Snackbar «أحسنت 🌱»; a new question loads. |
| 16 | 0:54 | Quiz, next question | (hold on the new question) | wait |  | 10.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | أضفه، والتطبيق يسألك لاحقًا | Add it; the app asks you later | ያክሉት፤ መተግበሪያው በኋላ ይጠይቅዎታል |
| 0:06–0:14 | «أضفه لحفظ الأذكار» | “Add it to adhkar memorisation” | «ለአዝካር ሸምደዳ ያክሉት» |
| 0:14–0:22 | «أُضيف — ستراجعه غدًا» | “Added — review it tomorrow” | «ታክሏል — ነገ ይከልሱታል» |
| 0:22–0:30 | اليوم التالي: «مراجعتي» | Next day: “My review” | በሚቀጥለው ቀን፦ «ክለሳዬ» |
| 0:30–0:37 | «الأذكار — حصن المسلم» | “Adhkar — Hisn al-Muslim” | «አዝካር — ሒስኑል ሙስሊም» |
| 0:37–0:45 | «أكمل الذكر» ← «أظهر الذكر كاملًا» | “Complete it” → “Show the whole dhikr” | «ያጠናቅቁት» → «ሙሉውን አሳይ» |
| 0:45–0:54 | «كنت أذكره» أو «أحتاج مراجعة» | “I remembered it” or “I need review” | «አስታውሼዋለሁ» ወይም «ክለሳ ያስፈልገኛል» |
| 0:54–1:04 | بصدقك مع نفسك • غدًا: الرقية | Your own honesty • tomorrow: Ruqya | በራስዎ ታማኝነት • ነገ፦ ሩቅያ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P10 (Medium): the quiz draws any dhikr under review at random and never ends; due items are not preferred, so the line «ستراجعه غدًا» oversells the scheduling.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The snackbar reads «أُضيف — ستراجعه غدًا في "مراجعتك اليوم" 🌱» (the review screen's title), and the repeat tap says «هذا الذكر مضاف بالفعل لمراجعة الحفظ».
- The menu item is «مراجعتي» but the screen title is «مراجعتك اليوم»; the adhkar section appears there only once an added dhikr is due, hence the prep a day ahead.
- The opening shown is the first 60 characters of the dhikr, then «...».
- Friday check: WSH-P10 (Medium) may change the quiz to due items first with an end message; re-check the last segment if it lands.

Code: lib/screens/adhkar_category_screen.dart (_memorize: adc_add_memorize, adc_added_review with knowledge_review_title, adc_already_review); lib/screens/knowledge_review_screen.dart (adhkar_section_title _PillarSection → AdhkarQuizScreen); lib/screens/adhkar_quiz_screen.dart (_loadQuestion random, 60-char opening, qz_complete_dhikr, qz_show_dhikr, mq_need_review, qz_remembered, mq_good/qz_review_today); lib/repositories/knowledge_review_repository.dart (dueToday).
