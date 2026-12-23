# Day 119 · HFZ-24 · اختبار الكتاب / Book quiz

Amharic title: የመጽሐፍ ፈተና (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** قرأت الكتاب؟ اختبر فهمك له بأسئلة قصيرة.
- **English:** Read the book? Check your understanding with short questions.
- **Amharic (needs native check):** መጽሐፉን አንብበዋል? መረዳትዎን በአጫጭር ጥያቄዎች ይፈትኑ።

## Before recording

- Online: the book list comes from the app's online feed. Before recording, find a book whose card «اختبار هذا الكتاب» shows an active «بدء الاختبار» (a book with no quiz shows a disabled «لا يوجد اختبار بعد»). Note its title and how many questions it has.
- The quiz not taken yet on this profile («لم يتم إجراء الاختبار بعد»). Start on «الكتاب والجديد» (side menu search) with that book selected.
- Questions and options come from the feed: the narration never reads them. Option positions differ per book: set the fractions in the dry run. If the book has more than 3 questions, add one click per extra question in the 25–33 s window.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | قرأت الكتاب؟ اختبر فهمك له بأسئلة قصيرة. | Read the book? Check your understanding with short questions. |
| 0:06–0:14 | في «الكتاب والجديد» اختر الكتاب، ثم في بطاقة «اختبار هذا الكتاب» اضغط «بدء الاختبار». | In Book & new content pick the book, then in the card “This Book's Quiz” click “Start Quiz”. |
| 0:14–0:20 | تظهر الأسئلة مرقّمة، ولكل سؤال خيارات تختار منها واحدًا. | The questions appear numbered, each with options to choose one from. |
| 0:20–0:26 | إن ضغطت «إرسال الإجابات» قبل أن تجيب عن الكل، يذكّرك التطبيق: أجب عن جميع الأسئلة. | If you click “Submit answers” before answering them all, the app reminds you to answer every question. |
| 0:26–0:35 | اختر جوابًا لكل سؤال، ثم اضغط «إرسال الإجابات». | Choose one answer for each question, then click “Submit answers”. |
| 0:35–0:44 | صفحة «نتيجة الاختبار» تعرض نسبتك: علامة خضراء من ستين بالمئة فأكثر، وإلا فتنبيه برتقالي. | The Quiz result page shows your score: a green check from sixty percent up, otherwise an orange note. |
| 0:44–0:52 | اضغط «عودة»: بطاقة الكتاب تحفظ «نتيجتك» الآن. | Click “Back”: the book's card now keeps “Your Score”. |
| 0:52–0:58 | غدًا: التنقل في شجرة المعرفة. | Tomorrow: getting around a knowledge tree. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Book «الكتاب» (book selected) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Book | list | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 2.0 s | Until the card «اختبار هذا الكتاب» is visible. |
| 3 | 0:09 | Book | card «اختبار هذا الكتاب» | hover | text: اختبار هذا الكتاب | 3.0 s |  |
| 4 | 0:12 | Book | button «بدء الاختبار» | click | text: بدء الاختبار | 2.0 s |  |
| 5 | 0:14.5 | Quiz «اختبار: <book title>» | question 1 and its options | hover | fraction: [0.5, 0.2] | 5.5 s |  |
| 6 | 0:21 | Quiz | button «إرسال الإجابات» (bottom) | click | text: إرسال الإجابات | 4.5 s | Snackbar «يرجى الإجابة على جميع الأسئلة». |
| 7 | 0:26.5 | Quiz | an option of question 1 | click | fraction: [0.5, 0.17] | 1.5 s | Positions from the dry run. |
| 8 | 0:28.5 | Quiz | an option of question 2 | click | fraction: [0.5, 0.42] | 1.5 s |  |
| 9 | 0:30.5 | Quiz | an option of question 3 | click | fraction: [0.5, 0.67] | 1.5 s | Scroll for any further questions. |
| 10 | 0:33 | Quiz | button «إرسال الإجابات» | click | text: إرسال الإجابات | 2.0 s |  |
| 11 | 0:35.5 | Quiz result «نتيجة الاختبار» | «نتيجتك: …%» and the icon | hover | text: نتيجتك | 8.0 s |  |
| 12 | 0:44.5 | Quiz result | button «عودة» | click | text: عودة | 2.0 s |  |
| 13 | 0:47 | Book | card line «نتيجتك: …%» | hover | text: نتيجتك | 11.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اختبر فهمك للكتاب | Check your understanding of the book | የመጽሐፉን መረዳትዎን ይፈትኑ |
| 0:06–0:14 | «اختبار هذا الكتاب» ← «بدء الاختبار» | This Book's Quiz → Start Quiz | የዚህ መጽሐፍ ፈተና → ፈተና ጀምር |
| 0:14–0:20 | أسئلة مرقّمة وخيارات | Numbered questions and options | ቁጥር ያላቸው ጥያቄዎችና አማራጮች |
| 0:20–0:26 | «يرجى الإجابة على جميع الأسئلة» | “Please answer all the questions” | «እባክህ ሁሉንም ጥያቄዎች መልስ» |
| 0:26–0:35 | جواب لكل سؤال ← «إرسال الإجابات» | One answer each → Submit answers | ለእያንዳንዱ መልስ → መልሶችን ላክ |
| 0:35–0:44 | «نتيجتك: …%» • 60% فأكثر أخضر | “Your score: …%” • 60%+ is green | «ውጤትህ፦ …%» • 60%+ አረንጓዴ |
| 0:44–0:52 | «عودة» • النتيجة على البطاقة | “Back” • the score on the card | «ተመለስ» • ውጤቱ በካርዱ ላይ |
| 0:52–0:58 | غدًا: شجرة المعرفة | Tomorrow: the knowledge tree | ነገ፦ የዕውቀት ዛፍ |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P27 (Improvement): the result shows only the %, not which answers were wrong.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The book list and quizzes come from the online feed, so the questions are never read out and option positions are set per book in the dry run.
- Friday check: draft PRs #14 and #25 don't change the book quiz; re-check the result page if HFZ-P27 (show wrong answers, «أعد الاختبار») lands, and that the chosen book still has a quiz in the feed.

Code: lib/screens/book_screen.dart (_selectedBookDetail: selected_book_label, book_quiz_label, your_score_label, quiz_not_taken_yet, start_quiz / no_quiz_yet); lib/screens/quiz_screen.dart (qz_book_quiz «اختبار: {t}», RadioListTile per option, qz_submit in bottomNavigationBar, qz_answer_all, qz_result, qz_your_score, ≥ 60 green check, qz_back); lib/models/book_content.dart (quiz from the feed).
