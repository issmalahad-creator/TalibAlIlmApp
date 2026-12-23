# Day 38 · QTL-4 · توزيع الورد على الصلوات / Split the daily portion across prayer times

Amharic title: ዕለታዊ ድርሻን በሶላት ጊዜያት ማከፋፈል (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** واحد وعشرون صفحة دفعة واحدة كثيرة؟ وزّعها على يومك.
- **English:** Twenty-one pages at once too many? Spread them over your day.
- **Amharic (needs native check):** ሃያ አንድ ገጽ በአንድ ጊዜ በዛ? በቀንዎ ላይ ያከፋፍሏቸው።

## Before recording

- Start with «خطة ختم جديدة» already open from the reader (🏁 → ＋), 30 days, at the top of the sheet.
- Close the wizard with Escape at the end; this video does not create a plan.
- With draft PR #18 merged, sessions follow the daily target when the days change (not shown, but no longer blocks «إنشاء»).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | واحد وعشرون صفحة دفعة واحدة كثيرة؟ وزّعها على يومك. | Twenty-one pages at once too many? Spread them over your day. |
| 0:06–0:14 | في «خطة ختم جديدة» انزل إلى «الإيقاع والتذكير»، وشغّل «توزيع الورد على الصلوات». | In “New Completion Plan”, scroll to “Rhythm & reminder” and turn on “Split across prayer sessions”. |
| 0:14–0:22 | يظهر نمطان: «متساوٍ تقريبًا» بسبع جلسات من الاستيقاظ حتى النوم، و«مُركَّز» حصته الكبرى بعد الفرائض. | Two patterns appear: “Roughly equal”, seven sessions from waking to sleep, and “Focused”, with bigger shares after the prayers. |
| 0:22–0:30 | اضغط «مُركَّز»: سبع جلسات لكلٍّ صفحاتها، وتحتها سطر أخضر: «الموزَّع: 21 من 21». | Tap “Focused”: seven sessions, each with its pages, and a green line: “Distributed: 21 of 21”. |
| 0:30–0:39 | اضغط القلم بجانب الفجر: «تعديل الجلسة». فيه الاسم، والربط بصلاة أو وقت مخصّص، والإزاحة بالدقائق. | Press the pencil by Fajr: “Edit session”. It has the name, prayer-linked or fixed time, and the offset in minutes. |
| 0:39–0:47 | زِد «عدد الصفحات» واحدة واضغط «حفظ»: تنقص الجلسة الأخيرة صفحة، فيبقى المجموع كما هو. | Add one to “Page count” and press “Save”: the last session gives up a page, so the total stays the same. |
| 0:47–0:54 | اضغط «أضف جلسة» فتُضاف «جلسة جديدة» بلا صفحات، واحذفها بزر الناقص الأحمر. | Press “Add session” for a “New session” with no pages, and remove it with the red minus button. |
| 0:54–1:00 | و«إعادة الضبط الافتراضي» تعيد النمطين. غدًا: بطاقة الختمة أثناء القراءة. | “Reset to default” brings back the two patterns. Tomorrow: your khatma card while reading. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | New Completion Plan | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | New Completion Plan | sheet | scroll {'direction': 'down', 'clicks': 12} | fraction: [0.5, 0.6] | 2.0 s | Down to «الإيقاع والتذكير». |
| 3 | 0:09 | New Completion Plan › rhythm | switch «توزيع الورد على الصلوات» | click | text: توزيع الورد على الصلوات | 4.0 s | «اختر نمط توزيع الورد على الصلوات:» and two cards appear. |
| 4 | 0:14 | New Completion Plan › rhythm | card «متساوٍ تقريبًا» | hover | text: متساوٍ تقريبًا | 4.0 s |  |
| 5 | 0:18 | New Completion Plan › rhythm | card «مُركَّز» | hover | text: مُركَّز | 4.0 s |  |
| 6 | 0:22 | New Completion Plan › rhythm | card «مُركَّز» | click | text: مُركَّز | 3.0 s | Seven rows: الفجر 3, الشروق 2, الظهر 3, العصر 3, المغرب 2, العشاء 6, قبل النوم 2. |
| 7 | 0:25 | New Completion Plan › sessions | green line «الموزَّع: 21 من 21» | hover | text: الموزَّع | 5.0 s |  |
| 8 | 0:30 | New Completion Plan › sessions | ✎ on the first row «الفجر — الفجر» | click | fraction: [0.17, 0.3] | 2.0 s | The ✎ and ⊖ icons have no tooltip; ✎ is the second icon from the left end of the row. Take x,y from the dry run. |
| 9 | 0:32 | Edit session sheet | title «تعديل الجلسة» | wait_for | text: تعديل الجلسة | 2.0 s |  |
| 10 | 0:34 | Edit session sheet | «مرتبط بصلاة / وقت مخصّص» and «الإزاحة» | hover | text: الإزاحة | 5.0 s |  |
| 11 | 0:39 | Edit session sheet | ＋ next to «عدد الصفحات: 3» | click | fraction: [0.12, 0.86] | 2.0 s | Shows «عدد الصفحات: 4». Confirm the spot in the dry run. |
| 12 | 0:42 | Edit session sheet | button «حفظ» | click | text: حفظ | 4.0 s | Fajr 4, «قبل النوم» 1; line still «الموزَّع: 21 من 21». |
| 13 | 0:47 | New Completion Plan › sessions | button «أضف جلسة» | click | text: أضف جلسة | 3.0 s | Row «جلسة جديدة — 12:00» with 0. |
| 14 | 0:50 | New Completion Plan › sessions | red ⊖ on the new last row | click | fraction: [0.09, 0.62] | 3.0 s | Left-most icon of the last row; confirm in the dry run. |
| 15 | 0:54 | New Completion Plan › sessions | button «إعادة الضبط الافتراضي» | click | text: إعادة الضبط الافتراضي | 3.0 s | Back to the two pattern cards. |
| 16 | 0:58 | New Completion Plan | keyboard | key `Escape` |  | 2.0 s | Close without creating. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | وزّع ورد اليوم على يومك | Spread today's portion over your day | የዛሬውን ድርሻ በቀንዎ ያከፋፍሉ |
| 0:06–0:14 | «توزيع الورد على الصلوات» | “Split across prayer sessions” | «ድርሻን በሶላቶች ማከፋፈል» |
| 0:14–0:22 | «متساوٍ تقريبًا» أو «مُركَّز» | “Roughly equal” or “Focused” | «በግምት እኩል» ወይም «ያተኮረ» |
| 0:22–0:30 | «الموزَّع: 21 من 21» | “Distributed: 21 of 21” | «የተከፋፈለ፦ 21 ከ21» |
| 0:30–0:39 | ✎ ← «تعديل الجلسة» | ✎ → “Edit session” | ✎ → «ክፍለ ጊዜ አርትዕ» |
| 0:39–0:47 | المجموع يبقى متوازنًا | The total stays balanced | ድምሩ ሚዛኑን ይጠብቃል |
| 0:47–0:54 | «أضف جلسة» • ⊖ للحذف | “Add session” • ⊖ to remove | «ክፍለ ጊዜ ያክሉ» • ⊖ ለማስወገድ |
| 0:54–1:00 | غدًا: بطاقة الختمة أثناء القراءة | Tomorrow: the khatma card while reading | ነገ፦ በንባብ ጊዜ የኸትማ ካርድ |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P6 (High): changing the days after setting sessions reset the editor and blocked «إنشاء» — fixed in draft PR #18.
- QTL-P7 (Medium): session times and reminders are saved but never scheduled.
- QTL-P22 (Low): the ✎ and ⊖ icons have no tooltip, so the script clicks by position.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Focused pattern for 21 pages, from the code: الفجر 3, الشروق 2, الظهر 3, العصر 3, المغرب 2, العشاء 6, قبل النوم 2; it shows only when the daily target is 7 or more.
- With draft PR #18, sessions rebalance to a new daily target instead of resetting.

Code: lib/widgets/completion_goal_session_editor.dart (patterns :141-170, rows with ✎/⊖ :176-205, _rebalanceAfterEdit :77-84, _addSession, _deleteSession, edit sheet :262-399); lib/models/completion_goal_session.dart (equalSessionPattern :119, focusedSessionPattern :144, focusedPatternApplicable :163); lib/widgets/completion_goal_list_view.dart (toggle :482-497).
