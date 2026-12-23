# Day 186 · LIB-30 · قراءة ملف PDF / Reading a PDF

Amharic title: PDF ማንበብ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اقرأ ملفاتك في التطبيق، ويعود بك الكتاب إلى حيث توقفت.
- **English:** Read your files in the app, and the book takes you back to where you stopped.
- **Amharic (needs native check):** ፋይሎችዎን በመተግበሪያው ያንብቡ፤ መጽሐፉ ካቆሙበት ይመልስዎታል።

## Before recording

- Windows, 540×960. «مكتبتي» › «العقيدة» open. The book «متن العقيدة الواسطية» is a PDF with a text layer (not a scan), 20+ pages, never opened before (so it starts at page 1).
- The Kareem voice is installed (listened once on day 174), so the listening sheet does not ask to download it.
- App-bar actions in Arabic sit at the left: page counter at the far left, then «استماع», then the notebook icon; fallbacks below are from the dry-run estimate.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اقرأ ملفاتك في التطبيق، ويعود بك الكتاب إلى حيث توقفت. | Read your files in the app, and the book takes you back to where you stopped. |
| 0:06–0:13 | اضغط الكتاب: يظهر «جاري فتح الكتاب…»، ثم صفحاته. | Click the book: Opening the book… shows, then its pages. |
| 0:13–0:20 | في الأعلى عدّاد الصفحات: رقم صفحتك من مجموع الصفحات. | At the top is the page counter: your page out of the total. |
| 0:20–0:28 | حرّك عجلة الفأرة لتنزل صفحات، والعدّاد يتغيّر، وموضعك يُحفظ وحده. | Turn the mouse wheel to go down the pages; the counter changes and your place is saved by itself. |
| 0:28–0:37 | ارجع، ثم افتح الكتاب من جديد: يفتح على الصفحة نفسها. | Go back, then open the book again: it opens on the same page. |
| 0:37–0:46 | واضغط السماعة «استماع»: يقرأ لك التطبيق نص الملف بالصوت، كما في كتب التراث. | Press the headphones, Listen: the app reads the file's text aloud, as with the heritage books. |
| 0:46–0:53 | أغلق نافذة الاستماع بالضغط خارجها. | Close the listening sheet by clicking outside it. |
| 0:53–1:00 | غدًا: «دفتر الفوائد وسجل التطبيق». | Tomorrow: the benefits notebook and practice log. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Folder «العقيدة» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | Folder «العقيدة» | book row «متن العقيدة الواسطية» | click | text: متن العقيدة الواسطية | 3.0 s | Loading view «جاري فتح الكتاب…», then the PDF on page 1. |
| 3 | 0:13 | PDF viewer «متن العقيدة الواسطية» | page counter «1 / N» (far left of the bar) | hover | fraction: [0.06, 0.03] | 6.0 s |  |
| 4 | 0:20 | PDF viewer | page area: wheel down | scroll {'direction': 'down', 'clicks': 15} | fraction: [0.5, 0.55] | 7.0 s | One notch about every 0.4 s; the counter should reach about page 4. |
| 5 | 0:28.5 | PDF viewer | back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 6 | 0:31 | Folder «العقيدة» | book row «متن العقيدة الواسطية» | click | text: متن العقيدة الواسطية | 3.0 s |  |
| 7 | 0:34 | PDF viewer | page counter (same page as before) | hover | fraction: [0.06, 0.03] | 3.0 s |  |
| 8 | 0:37.5 | PDF viewer | headphones «استماع» | click | name: استماع (fallback [-452, 28] px from top-right) | 3.0 s | Listening sheet: «جاري تجهيز الصوت…», then the first paragraph of the page and the controls (as day 174). |
| 9 | 0:41 | Listening sheet | paragraph text | hover | fraction: [0.5, 0.72] | 5.0 s |  |
| 10 | 0:46.5 | Listening sheet | dimmed page above the sheet | click | fraction: [0.5, 0.12] | 3.0 s | Closes the sheet and stops the voice. |
| 11 | 0:50 | PDF viewer | (hold) | wait |  | 10.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اقرأ ملفاتك وأكمل من حيث توقفت | Read and resume where you stopped | ያንብቡ፣ ካቆሙበት ይቀጥሉ |
| 0:06–0:13 | «جاري فتح الكتاب…» | Opening the book… | «መጽሐፉን በመክፈት ላይ…» |
| 0:13–0:20 | عدّاد الصفحات | Page counter | የገጽ ቆጣሪ |
| 0:20–0:28 | العجلة تقلّب الصفحات • الموضع يُحفظ | Wheel turns pages • place saved | መሽከርከሪያ ገጽ ይገልጣል • ቦታው ይቀመጣል |
| 0:28–0:37 | يفتح على الصفحة نفسها | Opens on the same page | በዚያው ገጽ ይከፈታል |
| 0:37–0:46 | «استماع»: يقرأ النص بالصوت | Listen: reads the text aloud | «አዳምጥ»፦ ጽሑፉን ያነባል |
| 0:46–0:53 | اضغط خارج النافذة لإغلاقها | Click outside to close | ለመዝጋት ውጭ ይጫኑ |
| 0:53–1:00 | غدًا: دفتر الفوائد | Tomorrow: benefits notebook | ነገ፦ የጥቅሞች ማስታወሻ |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P23 (Improvement): a PDF remembers only its last page: no page bookmarks, go-to-page, search or highlights yet.
- LIB-P8 (Low): some listening-sheet buttons (close, ±10 s, replay) have no tooltip.

## Windows vs Android

Windows turns pages with the mouse wheel; the phone with a finger swipe.

## Changed from the syllabus after checking the code

- Friday check: open draft PR #14 changes the PDF listening (smoother joins, a «الصوت» voice button in the sheet). If it has merged, re-check the sheet's look and the narration line on listening.
- The listening sheet is closed by clicking outside it (its ✕ has no tooltip, LIB-P8).

Code: lib/screens/book_viewer_screen.dart:66-81 (_loadBookmark/_saveBookmark), :102-130 (app bar: «دفتر الفوائد وسجل التطبيق», «استماع», counter), :131-159 (PdfViewer.file, onPageChanged); lib/widgets/audio_reader_view.dart:34-44 (open, bottom sheet).
