# Day 84 · LRN-23 · إدارة المداخل / Manage entries: filter, sort, edit, delete, questions

Amharic title: ግቤቶችን ማስተዳደር፦ ማጣራት፣ መደርደር፣ ማስተካከል፣ መሰረዝ፣ ጥያቄዎች (needs native check)

Length: about 68 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** دفتر مرتّب تعود إليه بسهولة. إليك أدوات ترتيبه.
- **English:** A tidy notebook is easy to come back to. Here are the tools to keep it that way.
- **Amharic (needs native check):** የተደራጀ ማስታወሻ በቀላሉ ይመለሱበታል። እንዲደራጅ የሚያደርጉ መሣሪያዎች እነሆ።

## Before recording

- Open «دفتر الآية» for البقرة 144: Ayah Study page for البقرة 144 (see day 80) → app-bar book icon «دفتري لهذه الآية».
- Seed four entries for البقرة 144 (on a test profile): two «فائدة» (one long, more than six lines), one «سؤال» left open, one «للحفظ والمراجعة». Add them oldest to newest in that order.
- This script shows the delete with «تراجع» from draft PR #16; record after PR #16 is merged.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | دفتر مرتّب تعود إليه بسهولة. إليك أدوات ترتيبه. | A tidy notebook is easy to come back to. Here are the tools to keep it that way. |
| 0:06–0:14 | فوق المداخل شرائط بعددها: «الكل»، و«2 فائدة»، و«1 سؤال». اضغط شريطًا لتصفية المداخل، واضغطه ثانيةً لإلغائها. | Above the entries are chips with counts: “All”, “2 Benefit”, “1 Question”. Press one to filter, press it again to clear. |
| 0:14–0:21 | زر «الأقدم أولًا» يقلب الترتيب، فيصير «الأحدث أولًا». | The “Oldest first” button flips the order to “Newest first”. |
| 0:21–0:28 | المدخل الطويل يظهر مختصرًا. اضغط نصّه ليمتد كاملًا، واضغط ثانيةً ليطوى. | A long entry shows shortened. Press its text to open it fully, and again to fold it. |
| 0:28–0:36 | مدخل السؤال تحته «سؤال مفتوح». إذا وجدت الجواب فاضغطه، فيصير «مُجاب». | A question entry has “Open question” under it. When you find the answer, press it and it becomes “Answered”. |
| 0:36–0:45 | ومن النقاط الثلاث بجانب كل مدخل: «تعديل» يفتح المدخل بما فيه، فغيّر ما تريد ثم «حفظ». | From the three dots beside each entry, “Edit” opens it as it is; change what you want, then “Save”. |
| 0:45–0:54 | و«حذف» يخفي المدخل، ويظهر في الأسفل: حُذف المدخل، مع زر «تراجع» لخمس ثوانٍ. | “Delete” hides the entry, and at the bottom you see: entry deleted, with an “Undo” button for five seconds. |
| 0:54–1:02 | اضغط «تراجع» فيعود المدخل كما كان. وإن تركته، حُذف نهائيًا. | Press “Undo” and the entry comes back as it was. If you leave it, it's deleted for good. |
| 1:02–1:08 | غدًا: دفتر القرآن، وكل مداخلك في مكان واحد. | Tomorrow: the Quran notebook, all your entries in one place. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Ayah notebook «دفتر الآية» | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Ayah notebook | count chip «2 فائدة» | click | text: 2 فائدة | 3.5 s | Only the two benefit entries remain. |
| 3 | 0:10 | Ayah notebook | count chip «2 فائدة» again | click | text: 2 فائدة | 3.5 s | Filter cleared; «الكل» selected. |
| 4 | 0:14 | Ayah notebook | sort button «الأقدم أولًا» | click | text: الأقدم أولًا | 6.5 s | Label becomes «الأحدث أولًا»; list reverses. |
| 5 | 0:21 | Ayah notebook | text of the long «فائدة» entry | click | fraction: [0.5, 0.62] | 3.0 s | Pick the long entry in the dry run; it opens past six lines. |
| 6 | 0:24.5 | Ayah notebook | same text | click | fraction: [0.5, 0.62] | 3.0 s | Folds back. |
| 7 | 0:28 | Ayah notebook | chip «سؤال مفتوح» under the question entry | click | text: سؤال مفتوح | 7.5 s | Becomes «مُجاب» with a check icon. |
| 8 | 0:36 | Ayah notebook | ⋮ menu of the first entry (tooltip from Flutter's Arabic strings) | click | name: عرض القائمة (fallback [-500, 330] px from top-right) | 1.0 s | The ⋮ sits at the left end of the entry's top row; check the accessible name and position in the dry run. |
| 9 | 0:37.5 | Ayah notebook › entry menu | item «تعديل» | click | text: تعديل | 2.0 s | Sheet opens pre-filled. |
| 10 | 0:40 | Ayah notebook › edit sheet | stance chip «استنباط» | click | text: استنباط | 2.0 s |  |
| 11 | 0:42.5 | Ayah notebook › edit sheet | button «حفظ» | click | text: حفظ | 2.5 s | No toast on edit; the card now reads «· استنباط». |
| 12 | 0:45 | Ayah notebook | ⋮ menu of the same entry | click | name: عرض القائمة (fallback [-500, 330] px from top-right) | 1.0 s |  |
| 13 | 0:46.5 | Ayah notebook › entry menu | item «حذف» | click | text: حذف | 1.5 s | Entry hides at once; snackbar «حُذف المدخل» with «تراجع» (PR #16). |
| 14 | 0:48.5 | Ayah notebook | snackbar «حُذف المدخل» | hover | text: حُذف المدخل | 2.0 s |  |
| 15 | 0:54 | Ayah notebook | snackbar action «تراجع» | click | text: تراجع | 8.0 s | Press within 5 s of the delete (the snackbar closes after 5 s). The entry returns. If timing is tight, move this click to t=50. |
| 16 | 1:02 | Ayah notebook | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | أدوات ترتيب دفتر الآية | Tools to keep the ayah notebook tidy | የአያ ማስታወሻን የማደራጃ መሣሪያዎች |
| 0:06–0:14 | شرائط العدد تصفّي المداخل | Count chips filter the entries | የቁጥር ቺፖች ግቤቶችን ያጣራሉ |
| 0:14–0:21 | «الأقدم أولًا» ⇄ «الأحدث أولًا» | “Oldest first” ⇄ “Newest first” | «የቆየው መጀመሪያ» ⇄ «አዲሱ መጀመሪያ» |
| 0:21–0:28 | اضغط النص ليمتد أو يطوى | Press the text to open or fold it | ለመዘርጋት ወይም ለማጠፍ ጽሑፉን ይጫኑ |
| 0:28–0:36 | «سؤال مفتوح» ← «مُجاب» | “Open question” → “Answered” | «ክፍት ጥያቄ» → «ተመልሷል» |
| 0:36–0:45 | ⋮ ← «تعديل» ثم «حفظ» | ⋮ → “Edit”, then “Save” | ⋮ → «አስተካክል» ከዚያ «አስቀምጥ» |
| 0:45–0:54 | ⋮ ← «حذف»: «تراجع» لخمس ثوانٍ | ⋮ → “Delete”: “Undo” for five seconds | ⋮ → «ሰርዝ»፦ ለአምስት ሰከንድ «ቀልብስ» |
| 0:54–1:02 | «تراجع» يعيد المدخل | “Undo” brings the entry back | «ቀልብስ» ግቤቱን ይመልሳል |
| 1:02–1:08 | غدًا: دفتر القرآن | Tomorrow: the Quran notebook | ነገ፦ የቁርኣን ማስታወሻ |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P3 (High): ⋮ → «حذف» deleted at once with no undo — fixed in draft PR #16 (snackbar «حُذف المدخل» with «تراجع», 5 seconds).

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Delete now shows «حُذف المدخل» with «تراجع» for 5 seconds and only deletes if not undone (draft PR #16).
- The «للحفظ والمراجعة» entries carry a «للمراجعة» chip; it is not filmed here to keep the video short.
- «مُجاب» can be pressed again to reopen the question (not filmed).

Code: lib/screens/ayah_notebook_screen.dart (_overviewStrip count chips, sort ayah_notebook_oldest_first / newest_first, _expanded tap, _statusChip open/resolved, _entryMenu edit/delete); PR #16: _deleteWithUndo, lib/widgets/delete_confirm.dart showUndoSnackBar (5 s, undo_action).
