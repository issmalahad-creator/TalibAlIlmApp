# Day 107 · HFZ-12 · اختبر نفسك / Test yourself: what comes next?

Amharic title: ራስዎን ይፈትኑ፦ ቀጥሎ ምንድን ነው? (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تعرف الآية؟ إذن ما الآية التي بعدها؟
- **English:** You know the ayah? Then which ayah comes after it?
- **Amharic (needs native check):** አንቀጹን ያውቁታል? ታዲያ ከሱ ቀጥሎ ያለው የትኛው ነው?

## Before recording

- Test profile with at least one memorized page (yesterday's «حفظتها» is enough). Needs draft PR #25 so every question can be graded.
- Start on «جلسة اليوم» (side menu search). The quiz picks a random ayah; the narration never reads it out.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تعرف الآية؟ إذن ما الآية التي بعدها؟ اختبر نفسك. | You know the ayah? Then which one comes after it? Test yourself. |
| 0:06–0:13 | في «جلسة اليوم» اضغط «ابدأ» بجانب «اختبر نفسك». ترى السورة ورقم الآية ونصها. | In Today's session click “Start” beside Test Yourself. You see the surah, the ayah number and its text. |
| 0:13–0:21 | تحتها السؤال: «ما الآية التالية؟». اقرأها من حفظك أولًا، بلا نظر. | Below it the question: “What is the next ayah?” Recite it from memory first, without looking. |
| 0:21–0:30 | إن تعثرت فاضغط «تلميح كلمة»: تظهر أول كلمة من الآية التالية، واضغط ثانية لكلمة أخرى. | If you get stuck, click “Hint one word”: the first word of the next ayah appears; click again for one more. |
| 0:30–0:37 | ثم اضغط «أظهر الإجابة كاملة»، فتظهر الآية في مربع أخضر. | Then click “Show the full answer”, and the ayah appears in a green box. |
| 0:37–0:46 | قيّم نفسك بصدق: «كنت أعرفها»، أو «أحتاج مراجعة» فتُسجَّل الصفحة موضع ضعف دون تغيير موعد مراجعتها. | Grade yourself honestly: “I knew it”, or “I need to review”, which logs the page as a weak spot without moving its review date. |
| 0:46–0:54 | اضغط «سؤال آخر» لسؤال جديد تقيّمه أيضًا. وإن لم تحفظ صفحة بعد، يطلب منك التطبيق أن تحفظ واحدة. | Click “Another question” for a new one you can grade too. If you haven't memorized a page yet, the app asks you to memorize one. |
| 0:54–1:00 | غدًا: «جلسة موجّهة»، واختر وقتك. | Tomorrow: Guided session, pick your time. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Today's session «جلسة اليوم» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:07 | Today's session | «ابدأ» on the last card «اختبر نفسك» | click | fraction: [0.15, 0.66] | 1.5 s | Not a text find: «ابدأ» also matches other buttons. Check the position in the dry run. |
| 3 | 0:09 | Test yourself «اختبر نفسك» | reference line «سورة … — آية …» and ayah box | hover | text: سورة | 4.0 s |  |
| 4 | 0:14 | Test yourself | «ما الآية التالية؟» | hover | text: ما الآية التالية؟ | 7.0 s |  |
| 5 | 0:22 | Test yourself | button «تلميح كلمة» | click | text: تلميح كلمة | 3.0 s | First word appears. |
| 6 | 0:26 | Test yourself | button «تلميح كلمة» | click | text: تلميح كلمة | 4.0 s | Second word. |
| 7 | 0:31 | Test yourself | button «أظهر الإجابة كاملة» | click | text: أظهر الإجابة كاملة | 6.0 s | Green answer box. |
| 8 | 0:38 | Test yourself | button «أحتاج مراجعة» | click | text: أحتاج مراجعة | 7.0 s | With PR #25 the page is logged as a weak spot; read the snackbar wording in the dry run. |
| 9 | 0:46 | Test yourself | button «سؤال آخر» | click | text: سؤال آخر | 2.0 s |  |
| 10 | 0:49 | Test yourself | button «أظهر الإجابة كاملة» | click | text: أظهر الإجابة كاملة | 2.0 s |  |
| 11 | 0:51 | Test yourself | button «كنت أعرفها» | click | text: كنت أعرفها | 3.0 s | Snackbar «أحسنت 🌱». Grade buttons show again for this second question (PR #25). |
| 12 | 0:54 | Test yourself | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ما الآية التالية؟ | What comes next? | ቀጥሎ ያለው አንቀጽ ምንድን ነው? |
| 0:06–0:13 | «جلسة اليوم» ← «اختبر نفسك» ← «ابدأ» | Today's session → Test Yourself → Start | የዛሬ ክፍለ ጊዜ → ራስዎን ይፈትኑ → ጀምር |
| 0:13–0:21 | اقرأ من حفظك أولًا | Recite from memory first | መጀመሪያ ከሐፍዝዎ ያንብቡ |
| 0:21–0:30 | «تلميح كلمة»: كلمة بعد كلمة | “Hint one word”: word by word | «የአንድ ቃል ፍንጭ»፦ ቃል በቃል |
| 0:30–0:37 | «أظهر الإجابة كاملة» | “Show the full answer” | «ሙሉ መልሱን አሳይ» |
| 0:37–0:46 | «كنت أعرفها» أو «أحتاج مراجعة» | “I knew it” or “I need to review” | «አውቀዋለሁ» ወይም «መከለስ አለብኝ» |
| 0:46–0:54 | «سؤال آخر» • كل سؤال يُقيَّم | “Another question” • every question graded | «ሌላ ጥያቄ» • እያንዳንዱ ይገመገማል |
| 0:54–1:00 | غدًا: «جلسة موجّهة» | Tomorrow: Guided session | ነገ፦ «የተመራ ክፍለ ጊዜ» |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P12 (Medium): «أحتاج مراجعة» recorded nothing and later questions couldn't be graded — fixed in draft PR #25.
- HFZ-P23 (Low): the quiz's Quran text is not in the AmiriQuran font.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Draft PR #25: «أحتاج مراجعة» logs the page as a weak spot without moving its review date, and every question can be graded, so the video grades two questions.

Code: lib/screens/memorization_quiz_screen.dart (mq_title, qs_ref, mq_next_ayah, mq_hint_word, mq_reveal, mq_knew_it, mq_need_review, mq_another, mq_good, mq_review_it, mq_need_page); lib/screens/daily_session_screen.dart (step_quiz_action); pr_ui_changes.txt #25.
