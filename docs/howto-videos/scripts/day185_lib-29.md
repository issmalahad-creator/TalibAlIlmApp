# Day 185 · LIB-29 · إضافة كتاب والبحث والحذف / Add, find and delete a PDF

Amharic title: መጽሐፍ ማከል፣ መፈለግና መሰረዝ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أضف كتبك من جهازك، وابحث فيها، واحذف ما لا تحتاجه.
- **English:** Add books from your computer, search them, and delete what you don't need.
- **Amharic (needs native check):** መጻሕፍትን ከኮምፒውተርዎ ያክሉ፣ ይፈልጉ፣ የማያስፈልገውን ይሰርዙ።

## Before recording

- Windows, 540×960. «مكتبتي» open on the folder list; «العقيدة» holds two PDFs (from day 184).
- Copy a text PDF to {DRIVE}:\TalibVideo\pdf\الأدب عنوان السعادة.pdf on the roomiest drive (the repo has one: docs/akhlaq/الأدب-عنوان-السعادة-صالح-سندي.pdf; rename it). Replace {DRIVE} in the type step with that drive letter.
- Python sets the Windows Open dialog's file-name box (it has focus when the dialog opens) and presses Enter.
- Afterwards clear the search box. The added book is deleted in the video.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | أضف كتبك من جهازك، وابحث فيها، واحذف ما لا تحتاجه. | Add books from your computer, search them, and delete what you don't need. |
| 0:06–0:14 | افتح القسم «العقيدة»، ثم اضغط «إضافة كتاب» في الأسفل. | Open the Aqeedah folder, then press Add a Book at the bottom. |
| 0:14–0:23 | تفتح نافذة اختيار الملفات في Windows. اختر ملف PDF، واضغط فتح. | The Windows file picker opens. Choose a PDF and press Open. |
| 0:23–0:31 | يظهر «جارٍ الإضافة...»، ثم الكتاب بغلاف مجسّم، ونسخة منه تُحفظ داخل التطبيق. | Adding... shows, then the book with a 3D cover; a copy is kept inside the app. |
| 0:31–0:37 | ارجع إلى الأقسام بسهم الرجوع. | Go back to the folders with the back arrow. |
| 0:37–0:46 | اكتب جزءًا من العنوان في «ابحث في كل كتبك...»: تظهر النتائج من كل الأقسام مع اسم قسمها. | Type part of a title in Search all your books: results come from every folder, with the folder's name. |
| 0:46–0:54 | ولحذف كتاب اضغط أيقونة السلة، ثم «حذف» في نافذة التأكيد. | To delete a book, press the bin icon, then Delete in the confirmation. |
| 0:54–1:00 | غدًا: «قراءة ملف PDF». | Tomorrow: Reading a PDF. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | «مكتبتي» folder list | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | «مكتبتي» folder list | folder card «العقيدة» | click | text: العقيدة | 2.0 s |  |
| 3 | 0:09.5 | Folder «العقيدة» | button «إضافة كتاب» (bottom-left) | hover | text: إضافة كتاب | 1.5 s |  |
| 4 | 0:11.5 | Folder «العقيدة» | button «إضافة كتاب» | click | text: إضافة كتاب | 3.0 s | The Windows Open dialog appears (PDF filter). |
| 5 | 0:15 | Windows Open dialog | file-name box | type `{DRIVE}:\TalibVideo\pdf\الأدب عنوان السعادة.pdf` | focused:  | 3.0 s | Paste the path; type it slowly only if the dialog drops characters. |
| 6 | 0:20 | Windows Open dialog | Open | key `Enter` | focused:  | 4.0 s | The button reads «جارٍ الإضافة...», then the new book is the first row. |
| 7 | 0:24.5 | Folder «العقيدة» | new row «الأدب عنوان السعادة» | hover | text: الأدب عنوان السعادة | 6.0 s |  |
| 8 | 0:31.5 | Folder «العقيدة» | back arrow (no tooltip) | click | offset_from_top_right_px: [-28, 28] | 2.0 s | This arrow is the folder's own button and has no tooltip, so use the place. |
| 9 | 0:37 | «مكتبتي» folder list | search box «ابحث في كل كتبك...» | click | text: ابحث في كل كتبك... | 0.5 s |  |
| 10 | 0:38 | «مكتبتي» search | search box | type `الأدب` | focused:  | 2.0 s |  |
| 11 | 0:41 | «مكتبتي» search results | result with folder name «العقيدة» under it | hover | text: الأدب عنوان السعادة | 5.0 s |  |
| 12 | 0:46.5 | «مكتبتي» search results | bin icon «حذف» on the result | click | name: حذف | 2.5 s | Dialog «حذف الكتاب»: «هل تريد حذف "الأدب عنوان السعادة" من مكتبتك؟» |
| 13 | 0:50 | Dialog «حذف الكتاب» | button «حذف» | click | text: حذف | 4.0 s | The bottom button, not the title «حذف الكتاب». The list then shows «لا توجد نتائج.» |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | أضف وابحث واحذف | Add, search, delete | ያክሉ፣ ይፈልጉ፣ ይሰርዙ |
| 0:06–0:14 | القسم ← «إضافة كتاب» | Folder → Add a Book | ክፍል → «መጽሐፍ ጨምር» |
| 0:14–0:23 | اختر ملف PDF ← فتح | Pick a PDF → Open | PDF ይምረጡ → ክፈት |
| 0:23–0:31 | «جارٍ الإضافة...» ثم الغلاف | Adding... then the cover | «በመጨመር ላይ...» ከዚያ ሽፋኑ |
| 0:31–0:37 | سهم الرجوع ← الأقسام | Back arrow → folders | የመመለሻ ቀስት → ክፍሎች |
| 0:37–0:46 | «ابحث في كل كتبك...» | Search all your books | «ሁሉንም መጻሕፍትዎን ይፈልጉ» |
| 0:46–0:54 | السلة ← «حذف» | Bin → Delete | ቆሻሻ መጣያ → «ሰርዝ» |
| 0:54–1:00 | غدًا: قراءة ملف PDF | Tomorrow: reading a PDF | ነገ፦ PDF ማንበብ |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P16 (Low): a book cannot be moved to another folder or renamed after it is added.
- LIB-P18 (Low): empty-state buttons open the phone library even on Windows (not shown here).

## Windows vs Android

Windows uses the Open dialog; the phone shows its document picker. Either way the PDF is copied into the app.

## Changed from the syllabus after checking the code

- The folder screen's back arrow has no tooltip, so the step clicks it by place.
- Delete is shown from the search results (the same bin and dialog as inside a folder).

Code: lib/screens/personal_library_screen.dart:124-136 (_pickBookInto), :145-162 (_deleteBook), :173-183 (PopScope back), :277-304 (_buildSearchResults), :358-407 (_buildCategoryBooks: FAB «إضافة كتاب»/«جارٍ الإضافة...», leading arrow); lib/services/personal_library_service.dart:32-47 (pickAndAdd: title = file name).
