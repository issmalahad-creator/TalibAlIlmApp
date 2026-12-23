# Day 193 · KNW-5 · اختبر نفسك في الأحاديث / Test yourself on the hadith you memorized

Amharic title: በሸመደዷቸው ሐዲሶች ራስዎን ይፈትኑ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اختبر حفظك للأحاديث التي علّمت عليها «حفظته».
- **English:** Test your memory of the hadiths you marked I memorized it.
- **Amharic (needs native check):** «ሸመደድኩት» ያሉባቸውን ሐዲሶች ይፈትኑ።

Sources:
- The hadith text (opening and full) is shown on screen only, not read aloud: assets/hadith/nawawi40.json, hadith 1.

## Before recording

- Windows, 540×960. «الأربعين النووية» open; only «الحديث 1» is marked memorized (from day 189), so every question is hadith 1.
- The empty state («احفظ حديثًا واحدًا على الأقل حتى يبني التطبيق لك سؤالًا») is only mentioned, not shown.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اختبر حفظك للأحاديث التي علّمت عليها «حفظته». | Test your memory of the hadiths you marked I memorized it. |
| 0:06–0:13 | في شاشة الأحاديث اضغط أيقونة «اختبر نفسك» في الأعلى. | On the hadith screen, press the Test yourself icon at the top. |
| 0:13–0:21 | يظهر رقم الحديث وأوله، ثم «أكمل الحديث». أكمله من حفظك بصوتك. | The hadith's number and its opening appear, then Complete the hadith. Finish it aloud from memory. |
| 0:21–0:28 | ثم اضغط «أظهر الحديث كاملًا» لترى نصه بالأخضر وتقارن. | Then press Show the full hadith to see its text in green and compare. |
| 0:28–0:37 | تذكّرته؟ اضغط «كنت أذكره»: تظهر «أحسنت» وسؤال جديد. | Remembered it? Press I remembered it: Well done shows, and a new question. |
| 0:37–0:45 | وإن أخطأت فاضغط «أحتاج مراجعة»: «لا بأس — راجعه اليوم». | If you slipped, press I need to review: No problem, review it today. |
| 0:45–0:53 | وتُحسب إجابتك في جلستك اليومية ومراجعتك. وإن لم تحفظ حديثًا بعدُ فسيدعوك إلى أول حديث. | Your answer counts in your daily session and your review. With nothing memorized yet, it sends you to the first hadith. |
| 0:53–1:00 | غدًا: «ميزان الكلام من الحديث». | Tomorrow: Weigh the words about a hadith. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | «الأربعين النووية» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | «الأربعين النووية» | quiz icon «اختبر نفسك» | click | name: اختبر نفسك (fallback [-512, 28] px from top-right) | 2.5 s | Screen «اختبر نفسك — الأربعين». |
| 3 | 0:10 | «اختبر نفسك — الأربعين» | «الحديث 1» and its opening | hover | text: الحديث 1 | 3.0 s |  |
| 4 | 0:13.5 | «اختبر نفسك — الأربعين» | line «أكمل الحديث» | hover | text: أكمل الحديث | 7.0 s |  |
| 5 | 0:21 | «اختبر نفسك — الأربعين» | button «أظهر الحديث كاملًا» | click | text: أظهر الحديث كاملًا | 2.0 s |  |
| 6 | 0:23.5 | «اختبر نفسك — الأربعين» | full text in green | hover | fraction: [0.5, 0.5] | 4.0 s |  |
| 7 | 0:28 | «اختبر نفسك — الأربعين» | button «كنت أذكره» | click | text: كنت أذكره | 1.0 s |  |
| 8 | 0:29.5 | «اختبر نفسك — الأربعين» | snackbar «أحسنت 🌱» | hover | text: أحسنت | 7.0 s | A new question loads (hadith 1 again). |
| 9 | 0:37 | «اختبر نفسك — الأربعين» | button «أظهر الحديث كاملًا» | click | text: أظهر الحديث كاملًا | 1.5 s |  |
| 10 | 0:39 | «اختبر نفسك — الأربعين» | button «أحتاج مراجعة» | click | text: أحتاج مراجعة | 1.0 s |  |
| 11 | 0:40.5 | «اختبر نفسك — الأربعين» | snackbar «لا بأس — راجعه اليوم» | hover | text: لا بأس | 4.5 s |  |
| 12 | 0:45.5 | «اختبر نفسك — الأربعين» | back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s | The hadith list reloads. |
| 13 | 0:48 | «الأربعين النووية» | (hold) | wait |  | 12.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اختبر حفظك | Test your memory | ሸምደዳዎን ይፈትኑ |
| 0:06–0:13 | أيقونة «اختبر نفسك» | The Test yourself icon | «ራስህን ፈትን» አዶ |
| 0:13–0:21 | «أكمل الحديث» من حفظك | Complete the hadith from memory | «ሐዲሱን አሟላ» ከሸምደዳዎ |
| 0:21–0:28 | «أظهر الحديث كاملًا» | Show the full hadith | «ሙሉውን ሐዲስ አሳይ» |
| 0:28–0:37 | «كنت أذكره» ← «أحسنت» | I remembered it → Well done | «አስታውሼው ነበር» → «ጎበዝ» |
| 0:37–0:45 | «أحتاج مراجعة» ← راجعه اليوم | I need to review → review today | «መከለስ ያስፈልገኛል» → ዛሬ ከልሰው |
| 0:45–0:53 | يُحسب في جلستك ومراجعتك | Counts in your session and review | በክፍለ ጊዜዎና በክለሳዎ ይቆጠራል |
| 0:53–1:00 | غدًا: ميزان الكلام | Tomorrow: weigh the words | ነገ፦ ቃሉን መመዘን |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P16 (Low): no tests for the hadith quiz screen.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The empty state is described, not recorded: one take cannot show both states.

Code: lib/screens/hadith_screen.dart:76-84 (quiz icon «اختبر نفسك»); lib/screens/hadith_quiz_screen.dart:47-70 (_loadQuestion, first 60 characters), :72-88 (_selfReport: daily-session quiz step, review «hadith»), :92-140 (title «اختبر نفسك — الأربعين», empty state, «أكمل الحديث», «أظهر الحديث كاملًا», «أحتاج مراجعة», «كنت أذكره»).
