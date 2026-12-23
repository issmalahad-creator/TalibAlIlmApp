# Day 211 · KNW-23 · موقف تدريبي وأدلته / A character scenario and its evidence

Amharic title: የልምምድ ሁኔታና ማስረጃዎቹ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** موقف من الحياة: كيف تصحّح خطأ زميلك برِفق؟ اختر، ثم اعرف لماذا.
- **English:** A real-life situation: how do you correct a friend gently? Choose, then learn why.
- **Amharic (needs native check):** ከሕይወት የተወሰደ ሁኔታ፦ የጓደኛዎን ስሕተት በርኅራኄ እንዴት ያርማሉ? ይምረጡ፣ ከዚያ ለምን እንደሆነ ይወቁ።

Sources:
- Scenario S-01 (stem, options, verdicts) and evidence EV-01 (Sahih Muslim, hadith 2593) and EV-04 (Sahih al-Bukhari, 5774) are shown on screen from assets/akhlaq/ar-rifq.json.gz, each with its source line and grading. The narration names the sources and does not read the hadith text.

## Before recording

- Continue from day 210's profile: focus skill «البدء بما يُقرّب قبل بيان الخطأ (تيسير لا تنفير)» set, no attempts yet.
- Start on the akhlaq home «تدريب الرِّفق» (side menu → «الأخلاق»).
- The focus skill belongs only to scenario S-01 («في درسٍ، ذكرَ زميلٌ مسألةً فأخطأ فيها…»), so the first row always opens it. An answer is recorded at once and can't be redone: dry-run on a copy of the profile.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | موقف من الحياة: كيف تصحّح خطأ زميلك برِفق؟ اختر، ثم اعرف لماذا. | A real-life situation: how do you correct a friend gently? Choose, then learn why. |
| 0:07–0:14 | اضغط أول مهمة في «تكليف اليوم». في الأعلى: «موقف — مستوى ١». | Tap the first task in “Today's practice”. At the top: “Scenario — level 1”. |
| 0:14–0:21 | والمستوى صعوبة الموقف، لا حكم على اختيارك. ثم الموقف: زميل أخطأ في مسألة أثناء الدرس. | The level is the scenario's difficulty, not a judgement of you. Then the situation: a friend made a mistake in class. |
| 0:21–0:29 | تحت «اختر استجابتك» أربعة خيارات. اقرأها، ثم اضغط الثالث: تصحيح هادئ مع الدليل. | Under “Choose your response” are four options. Read them, then tap the third: a calm correction with evidence. |
| 0:29–0:37 | تُقفل الخيارات، ويظهر على كل خيار حكمه: «الأقرب» بالأخضر، «مقبول» بالبرتقالي، «بعيد» بالأحمر. | The options lock, and each shows its verdict: “Closest” in green, “Acceptable” in amber, “Far” in red. |
| 0:37–0:45 | انزل إلى لوحة النتيجة: سطر الحكم، ثم «لماذا»، ثم «تعليق» يشرح كل الخيارات. | Scroll to the result panel: the verdict line, then “Why”, then “Feedback” on every option. |
| 0:45–0:53 | ثم «الدليل»: حديث من صحيح مسلم وآخر من صحيح البخاري، مع رقم الحديث والصفحة والحكم. | Then “Evidence”: a hadith from Sahih Muslim and one from Sahih al-Bukhari, with number, page and grading. |
| 0:53–0:59 | وفي الآخر «سؤال للتأمّل» و«للمحاسبة». اضغط «تمّ» للرجوع. | Last come “A question to ponder” and “For self-reckoning”. Tap “Done” to go back. |
| 0:59–1:04 | غدًا: المؤشّر التدريبي لكل مهارة. | Tomorrow: the training indicator for each skill. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Akhlaq home «تدريب الرِّفق» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:07 | Akhlaq home | first plan row «البدء بما يُقرّب…» (tag «موقف جديد») | click | text: البدء بما يُقرّب | 2.0 s | Click the row in the plan, not the focus chip lower down (the row is higher on screen). |
| 3 | 0:09.5 | Scenario | chip «موقف — مستوى 1» | hover | text: موقف — مستوى | 4.5 s |  |
| 4 | 0:14 | Scenario | note «المستوى صعوبة الموقف، لا حكمًا على اختيارك» | hover | text: المستوى صعوبة الموقف | 3.0 s |  |
| 5 | 0:17.5 | Scenario | situation box «في درسٍ، ذكرَ زميلٌ مسألةً فأخطأ فيها…» | hover | text: ذكرَ زميلٌ مسألةً | 3.5 s |  |
| 6 | 0:21 | Scenario | page | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 1.5 s |  |
| 7 | 0:23 | Scenario | heading «اختر استجابتك» and options A–D | hover | text: اختر استجابتك | 3.0 s |  |
| 8 | 0:26.5 | Scenario | option C «فائدةٌ: الصوابُ في هذه المسألةِ كذا…» | click | text: الصوابُ في هذه المسألةِ | 2.5 s | Recorded at once. Options lock; each shows «الأقرب» / «مقبول» / «بعيد». |
| 9 | 0:29.5 | Scenario | verdict labels on the options | hover | text: الأقرب | 7.0 s |  |
| 10 | 0:37 | Scenario | page | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 1.5 s |  |
| 11 | 0:39 | Scenario result | labels «لماذا» and «تعليق» | hover | text: تعليق | 6.0 s |  |
| 12 | 0:45 | Scenario result | page | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 1.5 s |  |
| 13 | 0:47 | Scenario result | «الدليل» block with «صحيح مسلم · #٧٧ – (٢٥٩٣) · ص2003–2004» and «الحكم: sahih» | hover | text: صحيح مسلم | 6.0 s |  |
| 14 | 0:53 | Scenario result | page | scroll {'direction': 'down', 'clicks': 8} | fraction: [0.5, 0.6] | 2.0 s |  |
| 15 | 0:56 | Scenario result | button «تمّ» | click | text: تمّ | 3.0 s | Back to the akhlaq home. |
| 16 | 0:59 | Akhlaq home | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | موقف: صحّح خطأ زميلك برِفق | Scenario: correct a friend gently | ሁኔታ፦ የጓደኛዎን ስሕተት በርኅራኄ ያርሙ |
| 0:07–0:14 | «موقف — مستوى 1» | “Scenario — level 1” | «ሁኔታ — ደረጃ 1» |
| 0:14–0:21 | المستوى صعوبة، لا حكم | Level is difficulty, not a verdict | ደረጃው ክብደት ነው እንጂ ፍርድ አይደለም |
| 0:21–0:29 | «اختر استجابتك» ← الخيار C | “Choose your response” → option C | «ምላሽህን ምረጥ» → አማራጭ C |
| 0:29–0:37 | «الأقرب» • «مقبول» • «بعيد» | “Closest” • “Acceptable” • “Far” | «ቅርቡ» • «ተቀባይ» • «የራቀ» |
| 0:37–0:45 | «لماذا» و«تعليق» | “Why” and “Feedback” | «ለምን» እና «አስተያየት» |
| 0:45–0:53 | «الدليل» مع المصدر والحكم | “Evidence” with source and grading | «ማስረጃ» ከምንጩና ከደረጃው ጋር |
| 0:53–0:59 | «سؤال للتأمّل» • «للمحاسبة» • «تمّ» | “Ponder” • “Self-reckoning” • “Done” | «የሚታሰብ ጥያቄ» • «ለራስ ሒሳብ» • «ተከናውኗል» |
| 0:59–1:04 | غدًا: المؤشّر التدريبي | Tomorrow: the training indicator | ነገ፦ የልምምድ ጠቋሚ |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Options are lettered A, B, C, D (Latin letters), not أ/ب/ج.
- The grading line shows the stored value «الحكم: sahih» (English word) with the grader.
- With an English or Amharic app language, a translation appears under the situation, each option and each evidence, with the note «الأصل العربي هو المعتمد؛ الترجمة للتقريب».
- «موقف آخر» is shown but not pressed, to keep tomorrow's indicator at one attempt.

Code: lib/screens/akhlaq/akhlaq_scenario_screen.dart (_choose → recordAttempt, akhlaq_scenario_level / akhlaq_composite chips, akhlaq_level_note, akhlaq_choose, _optionCard key + _verdictShort, _resultPanel: akhlaq_why, akhlaq_full_feedback, akhlaq_evidence → _evidenceBlock srcLine + akhlaq_grading, akhlaq_probe, akhlaq_reflect, akhlaq_another, akhlaq_done); lib/models/akhlaq.dart (AkhlaqOption.key from ord); assets/akhlaq/ar-rifq.json.gz (S-01, EV-01, EV-04).
