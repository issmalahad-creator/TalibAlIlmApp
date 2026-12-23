# Day 93 · LRN-32 · العمل بالقرآن / Living the Quran

Amharic title: ቁርኣንን በሕይወት መተግበር (needs native check)

Length: about 56 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** عمل واحد صغير اليوم من سورة تحفظها.
- **English:** One small action today, from a surah you know by heart.
- **Amharic (needs native check):** ዛሬ አንድ ትንሽ ተግባር፣ ከሚያውቁት ሱራ።

## Before recording

- At least one page of Al-Fatiha in review (page 1 marked «حفظتها», as in day 92's prep), so the Al-Fatiha lesson shows (tag «التوكل»).
- No lesson applied today. Reset after the take: delete today's row in the application_log table.
- The lesson text quotes an ayah: it stays on screen and is not read out.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | عمل واحد صغير اليوم من سورة تحفظها. | One small action today, from a surah you know by heart. |
| 0:06–0:13 | من «كل الأقسام» ابحث عن «العمل بالقرآن» وافتحه. | From “All sections”, search for “Living the Quran” and open it. |
| 0:13–0:21 | تظهر بطاقة درس: وسم القيمة، هنا «التوكل»، واسم السورة، ثم نص الدرس. | A lesson card appears: the value tag, here “Reliance on Allah”, the surah's name, then the lesson. |
| 0:21–0:28 | الدروس تأتي فقط من سور بدأت حفظها، لا من غيرها. | Lessons come only from surahs you have started memorizing, never others. |
| 0:28–0:35 | اكتب إن شئت في «كيف طبّقتها؟»، ثم اضغط «طبّقتها اليوم». | If you like, write in “How did you apply it?”, then press “I applied it today”. |
| 0:35–0:43 | يختفي الزر ويظهر «طبّقت درسًا اليوم بالفعل»، حتى يوم غد. | The button goes and “You already applied a lesson today” shows, until tomorrow. |
| 0:43–0:50 | وإن لم تحفظ شيئًا بعد، تخبرك الشاشة أن الدروس تُضاف لسورك تدريجيًا. | If you haven't memorized anything yet, the screen says lessons are added for your surahs over time. |
| 0:50–0:56 | غدًا: خريطة الفوائد وتصديرها. | Tomorrow: the benefits map and its export. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu | search box | type `العمل بالقرآن` | focused:  | 1.5 s | Type at a human pace; one result «العمل بالقرآن» shows. |
| 5 | 0:10.5 | Side menu | result «العمل بالقرآن» | click | text: العمل بالقرآن | 1.5 s | Menu closes and the section opens. |
| 6 | 0:13 | Application «التطبيق» | value tag «التوكل» | hover | text: التوكل | 3.5 s |  |
| 7 | 0:16.5 | Application | line «سورة الفاتحة» | hover | text: سورة الفاتحة | 2.5 s |  |
| 8 | 0:19 | Application | lesson text | hover | fraction: [0.5, 0.3] | 9.0 s |  |
| 9 | 0:28.5 | Application | field «كيف طبّقتها؟ (اختياري)» | click | text: كيف طبّقتها؟ | 0.8 s |  |
| 10 | 0:30 | Application | reflection field | type `دعوت قبل أن أبدأ عملي.` | focused:  | 3.5 s | Type at a human pace. |
| 11 | 0:34 | Application | button «طبّقتها اليوم» | click | text: طبّقتها اليوم | 2.0 s |  |
| 12 | 0:36.5 | Application | line «طبّقت درسًا اليوم بالفعل 🌱» | wait_for | text: طبّقت درسًا اليوم بالفعل | 6.0 s |  |
| 13 | 0:43 | Application | (hold) | wait |  | 13.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | درس عملي واحد كل يوم | One practical lesson a day | በቀን አንድ ተግባራዊ ትምህርት |
| 0:06–0:13 | ابحث: «العمل بالقرآن» | Search: “Living the Quran” | ይፈልጉ፦ «ቁርኣንን መተግበር» |
| 0:13–0:21 | وسم القيمة • السورة • الدرس | Value tag • surah • lesson | የእሴት መለያ • ሱራ • ትምህርት |
| 0:21–0:28 | من سور بدأت حفظها فقط | Only from surahs you started | ከጀመሯቸው ሱራዎች ብቻ |
| 0:28–0:35 | «كيف طبّقتها؟» ← «طبّقتها اليوم» | “How did you apply it?” → “Applied today” | «እንዴት ተገበሩት?» → «ዛሬ ተገበርኩት» |
| 0:35–0:43 | «طبّقت درسًا اليوم بالفعل 🌱» | “Already applied a lesson today 🌱” | «ዛሬ ትምህርት ተግብረዋል 🌱» |
| 0:43–0:50 | لا حفظ بعد؟ تُضاف تدريجيًا | Nothing memorized? Added over time | ገና አልሸመደዱም? ቀስ በቀስ ይታከላል |
| 0:50–0:56 | غدًا: خريطة الفوائد | Tomorrow: the benefits map | ነገ፦ የጥቅሞች ካርታ |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The empty-state line «لا توجد دروس تطبيقية متاحة بعد لما حفظته — تُضاف تدريجيًا لسور جديدة» is narrated, not filmed.
- The app bar reads «التطبيق»; the menu reads «العمل بالقرآن». Lessons are seeded for الفاتحة, العصر, الماعون, الكوثر, النصر, الإخلاص, الفلق and الناس.

Code: lib/screens/application_screen.dart (_load first available lesson, _apply; ql_block_application, x_app_none, x_app_how, x_app_applied, x_app_done_today, surah_word); lib/repositories/application_repository.dart (availableLessons from memorization_progress, hasAppliedToday); lib/data/practical_lessons_seed.dart.
