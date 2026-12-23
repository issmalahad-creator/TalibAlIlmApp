# Day 184 · LIB-28 · مكتبتي: الأقسام / My personal PDF library: folders

Amharic title: የእኔ ቤተ መጻሕፍት፦ ክፍሎች (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** رتّب كتبك الخاصة بصيغة PDF في أقسام داخل «مكتبتي».
- **English:** Sort your own PDF books into folders inside My library.
- **Amharic (needs native check):** የራስዎን PDF መጻሕፍት በ«የእኔ ቤተ መጻሕፍት» ውስጥ በክፍሎች ያደራጁ።

## Before recording

- Windows, 540×960, Mushaf home.
- In «مكتبتي» beforehand: a folder «العقيدة» with two text PDFs (e.g. «متن العقيدة الواسطية» and one more) and one PDF left in «بدون قسم». No folder called «الفقه» or «فقه العبادات».
- Folders are listed by name, so the new folder is the SECOND card, under «العقيدة»; the ⋮ fraction below assumes that.
- The video deletes the folder it makes; keep «العقيدة» and its books for days 185–187.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | رتّب كتبك الخاصة بصيغة PDF في أقسام داخل «مكتبتي». | Sort your own PDF books into folders inside My library. |
| 0:06–0:13 | افتح القائمة، واكتب «مكتبتي» في البحث، واضغط النتيجة. | Open the menu, type My library in the search, and click the result. |
| 0:13–0:21 | ترى كل قسم وعدد كتبه، و«بدون قسم» لكل كتاب لم ترتّبه بعد. | You see each folder with its book count, and Uncategorized for every book not filed yet. |
| 0:21–0:30 | اضغط «قسم جديد»، واكتب اسمًا مثل «الفقه»، ثم «حفظ». | Press New Category, type a name such as Fiqh, then Save. |
| 0:30–0:39 | لتغيير الاسم اضغط النقاط الثلاث بجانب القسم، ثم «إعادة تسمية»، وعدّل، ثم «حفظ». | To rename it, press the three dots beside the folder, then Rename, edit, then Save. |
| 0:39–0:47 | ومن القائمة نفسها «حذف القسم». كتبه لا تُحذف، بل تنتقل إلى «بدون قسم». | The same menu has Delete Category. Its books are not deleted; they move to Uncategorized. |
| 0:47–0:54 | وأيقونة النسخ في الأعلى تنسخ قائمة كتبك لتحفظها نسخة احتياطية. | The copy icon at the top copies your book list so you can keep it as a backup. |
| 0:54–1:00 | غدًا: «إضافة كتاب والبحث والحذف». | Tomorrow: Add, find and delete a PDF. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.2 s |  |
| 2 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 3 | 0:08.2 | Side menu › search | search box | type `مكتبتي` | focused:  | 1.2 s | Type at a human pace, or paste. |
| 4 | 0:10 | Side menu › search | result «مكتبتي» | click | text: مكتبتي | 1.5 s | Click the result row in the list, not the text typed in the box. |
| 5 | 0:21 | «مكتبتي» folder list | button «قسم جديد» (bottom-left) | click | text: قسم جديد | 1.5 s |  |
| 6 | 0:23.5 | Dialog «قسم جديد» | name box (hint «مثال: الفقه») | type `الفقه` | focused:  | 1.5 s | The box takes focus by itself. |
| 7 | 0:27 | Dialog «قسم جديد» | button «حفظ» | click | text: حفظ | 2.0 s | The card «الفقه» appears under «العقيدة» with «0 كتاب». |
| 8 | 0:30 | «مكتبتي» folder list | ⋮ on the «الفقه» card (second card) | click | fraction: [0.07, 0.31] | 1.0 s | Its tooltip is the Flutter default «عرض القائمة» on both cards, so use the place; check it in the dry run. |
| 9 | 0:32 | Popup menu | «إعادة تسمية» | click | text: إعادة تسمية | 1.0 s |  |
| 10 | 0:33.5 | Dialog «إعادة تسمية القسم» | name box: select all | key `Ctrl+A` | focused:  | 0.3 s |  |
| 11 | 0:34 | Dialog «إعادة تسمية القسم» | name box | type `فقه العبادات` | focused:  | 1.5 s |  |
| 12 | 0:37 | Dialog «إعادة تسمية القسم» | button «حفظ» | click | text: حفظ | 2.0 s |  |
| 13 | 0:39.5 | «مكتبتي» folder list | ⋮ on the «فقه العبادات» card (still second) | click | fraction: [0.07, 0.31] | 1.0 s |  |
| 14 | 0:41 | Popup menu | «حذف القسم» | click | text: حذف القسم | 2.5 s | Dialog: «سيتم حذف قسم "فقه العبادات" فقط — الكتب بداخله ستبقى محفوظة ضمن "بدون قسم"». |
| 15 | 0:44.5 | Dialog «حذف القسم» | button «حذف» | click | text: حذف | 2.5 s | Click the button at the bottom-left of the dialog, not the title «حذف القسم» (text find matches both). |
| 16 | 0:47.5 | «مكتبتي» folder list | copy icon «نسخ قائمة الكتب (نسخة احتياطية)» | click | name: نسخ قائمة الكتب (نسخة احتياطية) (fallback [-512, 28] px from top-right) | 6.0 s | Snackbar «تم نسخ قائمة الكتب — يمكنك لصقها في تلجرام أو الملاحظات كنسخة احتياطية.» |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كتبك الخاصة في أقسام | Your own books in folders | የራስዎ መጻሕፍት በክፍሎች |
| 0:06–0:13 | القائمة › «مكتبتي» | Menu › My library | ማውጫ › «የእኔ ቤተ መጻሕፍት» |
| 0:13–0:21 | الأقسام وعدد الكتب • «بدون قسم» | Folders and counts • Uncategorized | ክፍሎችና ብዛት • «ያለ ክፍል» |
| 0:21–0:30 | «قسم جديد» ← الاسم ← «حفظ» | New Category → name → Save | «አዲስ ክፍል» → ስም → «አስቀምጥ» |
| 0:30–0:39 | ⋮ ← «إعادة تسمية» | ⋮ → Rename | ⋮ → «እንደገና ይሰይሙ» |
| 0:39–0:47 | «حذف القسم»: الكتب تبقى | Delete Category: books stay | «ክፍል ሰርዝ»፦ መጻሕፍቱ ይቆያሉ |
| 0:47–0:54 | نسخ قائمة الكتب (نسخة احتياطية) | Copy the book list (backup) | የመጻሕፍት ዝርዝርን ቅዳ (ምትኬ) |
| 0:54–1:00 | غدًا: إضافة كتاب | Tomorrow: add a book | ነገ፦ መጽሐፍ ማከል |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P16 (Low): no way to move a book to another folder or rename it.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The rename dialog is titled «إعادة تسمية القسم»; the delete dialog says the books stay under «بدون قسم».
- The folder ⋮ is clicked by place: both folder menus have the same default tooltip.

Code: lib/screens/personal_library_screen.dart:70-102 (_createCategory, _renameCategory, _deleteCategory), :200-226 (_exportList), :228-249 (app bar, FAB), :307-353 (_buildFolders, _folderRow); lib/repositories/personal_book_repository.dart:28 (folders by name); lib/services/app_feature_registry.dart:122.
