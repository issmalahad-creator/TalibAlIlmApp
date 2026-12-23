# Day 59 · QTL-25 · إحصائياتي في القراءة / My reading stats

Amharic title: የንባብ ስታቲስቲክሴ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كم كتابًا فتحت؟ وكم صفحة قرأت؟ إحصائياتك تجيبك.
- **English:** How many books have you opened, and how many pages read? Your stats tell you.
- **Amharic (needs native check):** ስንት መጻሕፍት ከፈቱ? ስንት ገጾችስ አነበቡ? ስታቲስቲክስዎ ይነግርዎታል።

## Before recording

- For the empty state, record on a test profile with no opened books and no quiz results: close the app, rename the databases folder next to %APPDATA%\com.sunnahinstitute\talib_alilm_app\databases\talib_alilm.db (keep it as the backup), start the app once, finish onboarding, and add one short PDF (5+ pages) to «مكتبتي» titled «كتاب تجربة» WITHOUT opening it. Put the original folder back after recording.
- Start on «الكتاب» (side menu → «الكتاب والجديد»), which has the «إحصائياتي» button in its bar and the «فتح مكتبتي» button in its library card.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كم كتابًا فتحت؟ وكم صفحة قرأت؟ إحصائياتك تجيبك. | How many books have you opened, and how many pages read? Your stats tell you. |
| 0:06–0:13 | تجدها في القائمة باسم «إحصائيات القراءة»، أو من زر «إحصائياتي» أعلى صفحة «الكتاب». | Find it in the menu as “Reading stats”, or through the “My Statistics” button at the top of the Library page. |
| 0:13–0:22 | أربع بطاقات: «كتاب فُتح»، و«كتاب أُنهي»، و«صفحة قُرئت»، و«اختبار ناجح» من مجموع ما أدّيت. | Four tiles: books opened, books finished, pages read, and quizzes passed out of those taken. |
| 0:22–0:29 | وتحتها بطاقة عريضة: «متوسط نتائج الاختبارات»، وفيها شرطة حتى تؤدي أول اختبار. | Below is a wide tile, the average quiz score, which shows a dash until your first quiz. |
| 0:29–0:36 | لم تقرأ شيئًا بعد؟ يدعوك السطر في الأسفل لتبدأ من «الكتاب» أو «مكتبتي». | Haven't read anything yet? The line at the bottom invites you to start from the Library or My Library. |
| 0:36–0:46 | لنجرّب: ارجع، واضغط «فتح مكتبتي»، وافتح كتابًا، وقلّب بضع صفحات، ثم ارجع. | Let's try: go back, tap “Open My Library”, open a book, turn a few pages, then come back. |
| 0:46–0:54 | افتح «إحصائياتي» من جديد: صار عندك كتاب مفتوح، وعدد الصفحات التي وصلت إليها. | Open “My Statistics” again: now there's one book opened, and the number of pages you reached. |
| 0:54–1:00 | وكل هذا محفوظ على جهازك فقط. غدًا: الدروس الصوتية. | All of it stays on your device only. Tomorrow: audio lessons. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Library «الكتاب» | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Library «الكتاب» | bar-chart button «إحصائياتي» (app bar, left end) | click | name: إحصائياتي | 1.5 s |  |
| 3 | 0:08 | Reading stats «إحصائياتي في القراءة» | app bar title | wait_for | text: إحصائياتي في القراءة | 4.5 s |  |
| 4 | 0:13 | Reading stats | tile «كتاب فُتح» | hover | text: كتاب فُتح | 4.5 s |  |
| 5 | 0:18 | Reading stats | tile «اختبار ناجح» (0/0) | hover | text: اختبار ناجح | 3.5 s |  |
| 6 | 0:22 | Reading stats | wide tile «متوسط نتائج الاختبارات» (—) | hover | text: متوسط نتائج الاختبارات | 6.5 s |  |
| 7 | 0:29 | Reading stats | empty-state line «ابدأ بقراءة أي كتاب…» | hover | text: ابدأ بقراءة أي كتاب | 6.5 s |  |
| 8 | 0:36 | Reading stats | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 9 | 0:37.5 | Library «الكتاب» | «فتح مكتبتي» in the «مكتبتي» card | click | text: فتح مكتبتي | 1.5 s |  |
| 10 | 0:39.5 | My Library «مكتبتي» | folder «بدون قسم», if the books are in folders | click | text: بدون قسم | 1.0 s | Skip this click if «كتاب تجربة» is already listed. |
| 11 | 0:41 | My Library | book «كتاب تجربة» | click | text: كتاب تجربة | 1.5 s |  |
| 12 | 0:42.5 | PDF viewer «كتاب تجربة» | PDF page | scroll {'direction': 'down', 'clicks': 15} | fraction: [0.5, 0.55] | 1.5 s | Scroll past 3–4 pages so the last page is saved. |
| 13 | 0:44.5 | PDF viewer | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 0.8 s |  |
| 14 | 0:45.5 | My Library | back arrow (twice if a folder was opened) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 15 | 0:47 | Library «الكتاب» | «إحصائياتي» button | click | name: إحصائياتي | 1.5 s |  |
| 16 | 0:49 | Reading stats | tiles «كتاب فُتح» (1) and «صفحة قُرئت» | hover | text: صفحة قُرئت | 11.0 s | The empty-state line is gone. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | إحصائياتك في القراءة | Your reading stats | የንባብ ስታቲስቲክስዎ |
| 0:06–0:13 | القائمة أو زر «إحصائياتي» | The menu or the “My Statistics” button | ምናሌው ወይም የ«ስታቲስቲክሴ» ቁልፍ |
| 0:13–0:22 | فُتح • أُنهي • صفحات • اختبارات | Opened • finished • pages • quizzes | የተከፈቱ • የተጠናቀቁ • ገጾች • ፈተናዎች |
| 0:22–0:29 | متوسط الاختبارات: — حتى أول اختبار | Average score: — until your first quiz | አማካይ ውጤት፦ እስከ መጀመሪያ ፈተና — |
| 0:29–0:36 | ابدأ من «الكتاب» أو «مكتبتي» | Start from Library or My Library | ከ«ቤተ መጻሕፍት» ወይም «ቤተ መጻሕፍቴ» ይጀምሩ |
| 0:36–0:46 | افتح كتابًا وقلّب الصفحات | Open a book and turn pages | መጽሐፍ ከፍተው ገጾችን ይግለጡ |
| 0:46–0:54 | الأرقام تتحرك | The numbers move | ቁጥሮቹ ይቀየራሉ |
| 0:54–1:00 | على جهازك فقط • غدًا: الدروس الصوتية | On your device only • tomorrow: audio lessons | በመሣሪያዎ ብቻ • ነገ፦ የድምፅ ትምህርቶች |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P23 (Low): the stats load has no error handling; a database error would leave the spinner or show zeros.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Uses the «إحصائياتي» button on «الكتاب» (same screen as the menu's «إحصائيات القراءة») so the before/after fits in one take.
- «صفحة قُرئت» adds up the furthest page reached in each opened book (lastPage + 1), not pages actually read one by one.
- A quiz counts as passed at 60% or more.

Code: lib/screens/reading_stats_screen.dart (_load from BookRepository.allBookmarks / allQuizResults, _passThreshold 60, tiles books_opened_label…, average '—', reading_stats_empty_message when _booksOpened == 0); lib/screens/book_screen.dart (app bar my_stats → ReadingStatsScreen, open_my_library); lib/screens/personal_library_screen.dart (uncategorized_label, _openBook); lib/screens/book_viewer_screen.dart (_saveBookmark on page change).
