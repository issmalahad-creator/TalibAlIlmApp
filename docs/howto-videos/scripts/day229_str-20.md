# Day 229 · STR-20 · تبويب الكتاب / Book tab: monthly books

Amharic title: የመጽሐፍ ትር፦ የወሩ መጻሕፍት (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كتب الشهر يرسلها المشرف، وأنت تتابع قراءتها وتختبر نفسك.
- **English:** The admin sends the month's books; you track your reading and test yourself.
- **Amharic (needs native check):** የወሩን መጻሕፍት አስተዳዳሪው ይልካል፤ እርስዎ ንባብዎን ይከታተላሉ፣ ራስዎንም ይፈትናሉ።

## Before recording

- Start layout «الرئيسية» (tabbed Home with the bottom bar «الرئيسية · الأنشطة · الأهداف · الكتاب · المزيد»): side menu → «ملفي والإعدادات» → start screen, as in day 9. Switch back to the Mushaf start after the tabbed days (223-233).
- Needs a build made with the real config (monthly books feed on, admin has sent at least 4 books, one with a quiz, plus a PDF and a voice note). On a build made from the example config the tab shows the card «كتب الشهر غير مفعّلة في هذه النسخة» with «افتح مكتبة التراث» instead: check which build the Lenovo has before recording, and if it is the example config, record only that card and «مكتبتي».
- Home tab, Arabic. No book hidden yet. Reset the slider to its old value afterwards if you care about the stats.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كتب الشهر يرسلها المشرف، وأنت تتابع قراءتها وتختبر نفسك. | The admin sends the month's books; you track your reading and test yourself. |
| 0:06–0:13 | اضغط تبويب «الكتاب» في الأسفل، ثم افتح قائمة «الكتب» بالضغط على عنوانها. | Tap the Book tab at the bottom, then open the Books list by tapping its title. |
| 0:13–0:19 | إذا زادت الكتب على ثلاثة ظهر مربع «ابحث عن كتاب...». | With more than three books, a Search for a book box appears. |
| 0:19–0:28 | زر ✕ بجانب الكتاب يخفيه عن قائمتك. وسطر «كتب مخفية — إظهار» يعيده متى شئت. | The ✕ beside a book hides it from your list. The hidden books line, Show, brings it back any time. |
| 0:28–0:35 | اضغط كتابًا لتحدّده، ثم «فتح هذا الكتاب» لتقرأه داخل التطبيق. | Tap a book to select it, then Open This Book to read it inside the app. |
| 0:35–0:44 | وإن كنت تقرأ نسخة ورقية فحرّك شريط «نسبة القراءة (تقديرية)». داخل التطبيق تُحفظ صفحتك تلقائيًا. | If you read a paper copy, move the Reading Progress slider. Inside the app your page is saved automatically. |
| 0:44–0:53 | وتحت «اختبار هذا الكتاب» اضغط «بدء الاختبار» لتختبر فهمك، وتظهر نتيجتك هنا. | Under This Book's Quiz, tap Start Quiz to test your understanding; your score shows here. |
| 0:53–1:00 | غدًا: محتوى المشرف، و«مكتبتي»، والسجل والإحصائيات. | Tomorrow: the admin's other content, My Library, history and stats. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Home «الرئيسية» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Home | bottom tab «الكتاب» | click | text: الكتاب | 3.0 s | Fourth item of the bottom bar. |
| 3 | 0:09 | Book «الكتاب» | header «الكتب (n)» | click | text: الكتب ( | 4.0 s | List expands (skip the click if it is already open). |
| 4 | 0:13 | Book | box «ابحث عن كتاب...» | hover | text: ابحث عن كتاب | 6.0 s |  |
| 5 | 0:19 | Book | ✕ «إخفاء عن قائمتي» on the second book | click | name: إخفاء عن قائمتي (fallback [-470, 260] px from top-right) | 3.0 s | Tooltip «إخفاء عن قائمتي». Use the second book so the first stays selected. |
| 6 | 0:22 | Book | line «1 كتب مخفية — إظهار» | click | text: كتب مخفية | 2.0 s | Hidden book shows greyed with a replay icon. |
| 7 | 0:24 | Book | replay icon «إظهار» on the hidden book | click | name: إظهار (fallback [-470, 300] px from top-right) | 4.0 s | Book is back in the list. |
| 8 | 0:28 | Book | first book row | click | fraction: [0.5, 0.3] | 2.0 s | Selects it; «الكتاب المحدَّد» shows below. |
| 9 | 0:30 | Book | button «فتح هذا الكتاب» | hover | text: فتح هذا الكتاب | 5.0 s | Hover only: opening downloads the PDF and leaves the tab. |
| 10 | 0:35 | Book | page | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 1.0 s |  |
| 11 | 0:36 | Book | slider «نسبة القراءة (تقديرية)» | drag {'dx': -120, 'dy': 50, 'duration_s': 0.8} | text: نسبة القراءة | 7.0 s | Drag the slider thumb, which sits just under the label; adjust dy in the dry run. The % in the label changes. |
| 12 | 0:44 | Book | «اختبار هذا الكتاب» and «بدء الاختبار» | hover | text: بدء الاختبار | 3.0 s |  |
| 13 | 0:47 | Book | button «بدء الاختبار» | click | text: بدء الاختبار | 4.0 s | The quiz opens. |
| 14 | 0:51 | Book quiz | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 15 | 0:53 | Book | (hold) | wait |  | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كتب الشهر: اقرأ واختبر نفسك | The month's books: read and test yourself | የወሩ መጻሕፍት፦ ያንብቡ ራስዎንም ይፈትኑ |
| 0:06–0:13 | «الكتاب» ← «الكتب (n)» | Book → Books (n) | «መጽሐፍ» → «መጻሕፍት (n)» |
| 0:13–0:19 | «ابحث عن كتاب...» | Search for a book... | «መጽሐፍ ፈልግ...» |
| 0:19–0:28 | ✕ يخفي • «إظهار» يعيد | ✕ hides • Show brings back | ✕ ይደብቃል • «አሳይ» ይመልሳል |
| 0:28–0:35 | حدّد الكتاب ← «فتح هذا الكتاب» | Select → Open This Book | ይምረጡ → «ይህን መጽሐፍ ክፈት» |
| 0:35–0:44 | «نسبة القراءة (تقديرية)» للنسخة الورقية | Reading Progress, for a paper copy | «የንባብ ደረጃ (ግምታዊ)» ለወረቀት ቅጂ |
| 0:44–0:53 | «بدء الاختبار» • «نتيجتك» | Start Quiz • Your Score | «ፈተና ጀምር» • «ውጤትህ» |
| 0:53–1:00 | غدًا: محتوى المشرف ومكتبتي | Tomorrow: admin content and My Library | ነገ፦ የአስተዳዳሪ ይዘትና ቤተ መጻሕፍቴ |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P3 (High): on builds made from the example config the monthly books never load and the feed-off card shows (honest wording since master; PR #20 also stops the loading view from hanging).
- STR-P2 (High): the Book tab could stay on its loading view if a local read failed — fixed in draft PR #20.
- STR-P8 (Medium): no pull-to-refresh with a mouse on Windows.

## Windows vs Android

Same on both; on the phone pull down to refresh the list.

## Changed from the syllabus after checking the code

- The list header is «الكتب (n)» and opens by tapping it; the hide button's tooltip is «إخفاء عن قائمتي» and a hidden book comes back with its own «إظهار» button after «n كتب مخفية — إظهار» opens the hidden list.
- The slider label reads «نسبة القراءة (تقديرية): x%»; the app says to use it only for a paper copy.
- «بدء الاختبار» reads «لا يوجد اختبار بعد» when the book has no quiz.

Code: lib/screens/book_screen.dart (_bookListSection books_label/search_book_hint when > 3, hidden_books_count, tooltip hide_from_my_list/show_action; _selectedBookDetail open_this_book, reading_percent_label Slider, book_quiz_label/start_quiz; _feedOffCard when !BookContentService.configured).
