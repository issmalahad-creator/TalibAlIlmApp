# Day 40 · QTL-6 · قائمة الأوراد / The portions list of a khatma

Amharic title: የኸትማው የክፍሎች ዝርዝር (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ختمتك مقسّمة أورادًا، ورد لكل يوم. هذه قائمتها.
- **English:** Your khatma is split into portions, one a day. Here is the list.
- **Amharic (needs native check):** ኸትማዎ በክፍሎች ተከፍሏል፣ በቀን አንድ። ዝርዝሩ ይኸው።

## Before recording

- Mushaf home in Arabic, top bar showing; the day-35 plan (whole Mushaf, 30 days) is the first card.
- Its portions list has never been edited (or press «إعادة الضبط الافتراضي» before recording), so portion 1 is 21 pages.
- The video ends with «إعادة الضبط الافتراضي», so the list is back to default afterwards.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ختمتك مقسّمة أورادًا، ورد لكل يوم. هذه قائمتها. | Your khatma is split into portions, one a day. Here is the list. |
| 0:06–0:13 | في «الختمات» اضغط النقاط الثلاث على البطاقة، ثم «قائمة الأوراد». | In “Completion Plans”, press the three dots on the card, then “Portions list”. |
| 0:13–0:21 | ثلاثون وردًا لخطة الثلاثين يومًا: «الورد 1: الفاتحة 1 إلى البقرة 141»، وصفحاته 21. | Thirty portions for a thirty-day plan: “Portion 1: al-Fatiha 1 to al-Baqara 141”, 21 pages. |
| 0:21–0:30 | اضغط القلم بجانب الورد الأول: «تعديل الورد». فيه الاسم، ومفتاح «وقت التذكير»، و«عدد الصفحات». | Press the pencil by portion 1: “Edit portion”. It has the name, a “Reminder time” switch and “Page count”. |
| 0:30–0:38 | زِد صفحة واضغط «حفظ»: يصير الورد الأول 22 صفحة، وينقص الورد الأخير صفحة. | Add a page and press “Save”: portion 1 becomes 22 pages and the last portion gives up one. |
| 0:38–0:46 | فيبقى المجموع 604 دائمًا، وتتغيّر حدود السور والآيات تلقائيًا. | So the total always stays 604, and the surah and ayah bounds update by themselves. |
| 0:46–0:54 | واضغط «أضف وردًا» فيظهر ورد جديد بلا صفحات. احذفه بالدائرة الحمراء، والحذف فوري. | Press “Add portion” for a new portion with no pages. Remove it with the red circle; it goes at once. |
| 0:54–1:02 | و«إعادة الضبط الافتراضي» تعيد التقسيم الأصلي. غدًا: تعديل الختمة وإعادة جدولتها ومسحها. | “Reset to default” restores the original split. Tomorrow: edit, reschedule or delete a khatma. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | flag button «الختمات» | click | name: الختمات (fallback [-464, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | «الختمات» sheet | ⋮ on the first card | click | name: إظهار القائمة (fallback [-486, 300] px from top-right) | 1.5 s | Menu: «قائمة الأوراد», «تعديل الختمة», «أعِد جدولة الخطة», «مسح الخطة». |
| 4 | 0:10 | Card menu | item «قائمة الأوراد» | click | text: قائمة الأوراد | 2.0 s | A new page opens with the same title. |
| 5 | 0:13 | Portions list «قائمة الأوراد» | row «الورد 1: الفاتحة 1 إلى البقرة 141» | hover | text: الورد 1: | 8.0 s |  |
| 6 | 0:21 | Portions list | ✎ on row 1 | click | fraction: [0.13, 0.1] | 2.0 s | No tooltip (QTL-P22). Row order right→left: text, page count, ✎, ⊖ at the left end. Take x,y from the dry run. |
| 7 | 0:23 | Edit portion sheet | title «تعديل الورد» | wait_for | text: تعديل الورد | 1.5 s |  |
| 8 | 0:25 | Edit portion sheet | «اسم الورد», «وقت التذكير», «عدد الصفحات: 21» | hover | text: عدد الصفحات | 5.0 s |  |
| 9 | 0:30 | Edit portion sheet | ⊕ next to «عدد الصفحات: 21» (left end) | click | fraction: [0.08, 0.86] | 2.0 s | Shows «عدد الصفحات: 22». Confirm the spot in the dry run. |
| 10 | 0:33 | Edit portion sheet | button «حفظ» | click | text: حفظ | 5.0 s | Row 1 now reads 22 and ends one page later. |
| 11 | 0:38 | Portions list | list | scroll {'direction': 'down', 'clicks': 30} | fraction: [0.5, 0.5] | 3.0 s | To the bottom: «الورد 30» shows 19. |
| 12 | 0:42 | Portions list | row «الورد 30» | hover | text: الورد 30 | 4.0 s |  |
| 13 | 0:46 | Portions list | bottom button «أضف وردًا» | click | text: أضف وردًا | 3.0 s | Row «الورد 31» with 0 appears at the end; scroll down if needed. |
| 14 | 0:50 | Portions list | red ⊖ on the last row «الورد 31» | click | fraction: [0.06, 0.8] | 4.0 s | Left-most icon of the last row; removed with no question (QTL-P18). Take y from the dry run. |
| 15 | 0:54 | Portions list | bottom button «إعادة الضبط الافتراضي» | click | text: إعادة الضبط الافتراضي | 4.0 s | Back to 4×21 + 26×20 pages. |
| 16 | 0:58 | Portions list | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 4.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ورد لكل يوم | One portion a day | በቀን አንድ ክፍል |
| 0:06–0:13 | ⋮ ← «قائمة الأوراد» | ⋮ → “Portions list” | ⋮ → «የክፍሎች ዝርዝር» |
| 0:13–0:21 | «الورد 1: الفاتحة 1 إلى البقرة 141» | “Portion 1: al-Fatiha 1 to al-Baqara 141” | «ክፍል 1፦ አል-ፋቲሓ 1 እስከ አል-በቀራ 141» |
| 0:21–0:30 | ✎ ← «تعديل الورد» | ✎ → “Edit portion” | ✎ → «ክፍል አርትዕ» |
| 0:30–0:38 | +1 صفحة ← «حفظ» | +1 page → “Save” | +1 ገጽ → «አስቀምጥ» |
| 0:38–0:46 | المجموع يبقى 604 | The total stays 604 | ድምሩ 604 ሆኖ ይቀራል |
| 0:46–0:54 | «أضف وردًا» • ⊖ حذف فوري | “Add portion” • ⊖ removes at once | «ክፍል ያክሉ» • ⊖ ወዲያው ያስወግዳል |
| 0:54–1:02 | «إعادة الضبط الافتراضي» | “Reset to default” | «ወደ ነባሪ መልስ» |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P18 (Low): deleting a portion and «إعادة الضبط الافتراضي» have no confirmation; an edited name is never shown in the list.
- QTL-P7 (Medium): portion reminder times are saved but never scheduled.
- QTL-P22 (Low): the ✎ and ⊖ icons have no tooltip, so the script clicks by position.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- A 30-day whole-Mushaf plan has 30 portions: 604 = 4×21 + 26×20 (dailyWerdPattern), so portion 1 is 21 pages and portion 30 is 20.
- The classical «فمي بشوق» split is used only for a 7-day whole-Mushaf plan; not shown.
- Adding a 0-page portion keeps the total at 604, so the red «الموزَّع: x من y» line does not appear in this video.
- The edit sheet opens with «وقت التذكير» off, so the prayer/fixed-time choices stay hidden.

Code: lib/widgets/completion_goal_werd_list.dart (_rebalanceAfterEdit :86-93, _editWerd :95-108, _deleteWerd :110-116, _addWerd :118-134, _resetToDefault :139-143, red total line :176-187, rows :226-261); lib/widgets/completion_goal_session_editor.dart (CompletionGoalSessionEditSheet :276-399, khatm_edit_werd_title); lib/models/completion_goal_session.dart (dailyWerdPattern :174-191); lib/repositories/completion_goal_repository.dart (ensureWerds :336-352); lib/widgets/khatm/khatm_goal_card_3d.dart (⋮ menu :140-162).
