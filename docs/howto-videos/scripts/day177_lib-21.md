# Day 177 · LIB-21 · اقتباساتي وفوائدي / My quotes and my benefits

Amharic title: ጥቅሶቼና ጥቅሞቼ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** فائدة خطرت لك؟ سجّلها بكلماتك، واجعل لها موضوعًا.
- **English:** A benefit came to mind? Write it in your own words and give it a topic.
- **Amharic (needs native check):** ጥቅም ወደ አእምሮዎ መጣ? በራስዎ ቃላት ይጻፉትና ርዕስ ይስጡት።

## Before recording

- Windows: «مكتبة التراث» open in the library shell (side menu → search «مكتبة التراث»), scrolled to the top so the two buttons «اقتباساتي» and «فوائدي» under the tiles are visible.
- «فوائدي» empty at the start. The video adds one benefit, edits it and deletes it, so nothing is left behind.
- «اقتباساتي» lists only quotes saved by older app versions (LIB-P1); on this profile it shows «لا توجد اقتباسات محفوظة بعد». If an old profile has quotes, the share and 🗑 icons show on each card; do not press 🗑.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | فائدة خطرت لك؟ سجّلها بكلماتك، واجعل لها موضوعًا. | A benefit came to mind? Write it in your own words and give it a topic. |
| 0:06–0:13 | في «مكتبة التراث» زرّان: «اقتباساتي» و«فوائدي». اضغط «فوائدي». | In the Turath library there are two buttons: My quotes and My benefits. Press My benefits. |
| 0:13–0:21 | اضغط زر الإضافة في الأسفل. تظهر نافذة «أضف فائدة»؛ اكتب في السطر الأول. | Press the add button at the bottom. The “Add benefit” window opens; write in the first line. |
| 0:21–0:30 | وفي «الموضوع (اختياري)» اكتب كلمة واحدة، ثم «حفظ». تظهر البطاقة وتحتها الموضوع بالأخضر. | In “Topic (optional)” write one word, then Save. The card appears with the topic under it in green. |
| 0:30–0:38 | أيقونة القلم تفتح «تعديل» فتغيّر النص وتحفظ. وأيقونة السلة تحذف فورًا بلا سؤال، فانتبه. | The pen icon opens Edit to change the text and save. The bin deletes at once, with no question, so take care. |
| 0:38–0:46 | ارجع واضغط «اقتباساتي». هنا الاقتباسات التي حُفظت في الإصدارات السابقة، مع الكتاب والجزء والصفحة. | Go back and press My quotes. Here are quotes saved in earlier versions, with the book, volume and page. |
| 0:46–0:54 | لكل اقتباس زر مشاركة وزر حذف، والضغط عليه يفتح صفحته. وإن لم يكن عندك شيء ترى رسالة فارغة. | Each quote has a share button and a delete button, and pressing it opens its page. With none saved you see an empty message. |
| 0:54–1:00 | غدًا: «الكتب الكاملة بلا إنترنت». | Tomorrow: Full books offline. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Library shell › «المكتبة التراثية» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Library shell | buttons «اقتباساتي» and «فوائدي» under the tiles | hover | text: اقتباساتي | 3.0 s |  |
| 3 | 0:10 | Library shell | button «فوائدي» | click | text: فوائدي | 2.5 s | Empty message «لا توجد فوائد مسجَّلة بعد». |
| 4 | 0:13 | My benefits «فوائدي» | round + button (bottom-left corner) | click | offset_from_bottom_left_px: [44, -44] | 1.0 s | Dialog «أضف فائدة» opens; the first box has focus. |
| 5 | 0:16 | Dialog «أضف فائدة» | box «اكتب الفائدة هنا...» | type `أراجع نيّتي قبل كل درس.` | focused:  | 1.0 s |  |
| 6 | 0:21 | Dialog «أضف فائدة» | box «الموضوع (اختياري)» | click | text: الموضوع (اختياري) | 0.5 s |  |
| 7 | 0:22 | Dialog «أضف فائدة» | topic box | type `النية` | focused:  | 1.0 s |  |
| 8 | 0:25 | Dialog «أضف فائدة» | button «حفظ» | click | text: حفظ | 4.0 s | Card shows the text and «النية» in green. |
| 9 | 0:30 | My benefits | pen icon on the card (no tooltip) | click | fraction: [0.16, 0.16] | 1.0 s | Pen is the right one of the two icons at the card's left end. Dialog «تعديل» opens with the text. |
| 10 | 0:31.5 | Dialog «تعديل» | text box | type ` وبعده.` | focused:  | 1.0 s | Cursor is at the end; this adds two words. |
| 11 | 0:33 | Dialog «تعديل» | button «حفظ» | click | text: حفظ | 2.0 s |  |
| 12 | 0:35.5 | My benefits | bin icon on the card (no tooltip) | click | fraction: [0.08, 0.16] | 2.0 s | Deletes at once (LIB-P5); the empty message comes back. |
| 13 | 0:38 | My benefits | back arrow | click | name: رجوع (fallback [-28, 74] px from top-right) | 1.0 s |  |
| 14 | 0:40 | Library shell | button «اقتباساتي» | click | text: اقتباساتي | 1.5 s |  |
| 15 | 0:42 | My quotes «اقتباساتي» | list or empty message «لا توجد اقتباسات محفوظة بعد» | hover | fraction: [0.5, 0.4] | 12.0 s | If old quotes exist, hover the share icon of the first card; do not press 🗑. |
| 16 | 0:55 | My quotes | back arrow | click | name: رجوع (fallback [-28, 74] px from top-right) | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | سجّل فائدتك بكلماتك | Write your benefit in your own words | ጥቅምዎን በራስዎ ቃላት ይጻፉ |
| 0:06–0:13 | «مكتبة التراث» ← «فوائدي» | Turath library → My benefits | የቱራስ ቤተ መጻሕፍት → ጥቅሞቼ |
| 0:13–0:21 | زر الإضافة ← «أضف فائدة» | Add button → “Add benefit” | የመጨመሪያ ቁልፍ → «ጥቅም ጨምር» |
| 0:21–0:30 | موضوع اختياري ← «حفظ» | Optional topic → Save | አማራጭ ርዕስ → አስቀምጥ |
| 0:30–0:38 | القلم يعدّل • السلة تحذف فورًا | Pen edits • Bin deletes at once | እስክሪብቶ ያስተካክላል • ቅርጫት ወዲያው ይሰርዛል |
| 0:38–0:46 | «اقتباساتي»: الكتاب • ج • ص | My quotes: book • vol. • page | ጥቅሶቼ፦ መጽሐፍ • ቅጽ • ገጽ |
| 0:46–0:54 | مشاركة • حذف • فتح الصفحة | Share • Delete • Open the page | ማጋራት • መሰረዝ • ገጹን መክፈት |
| 0:54–1:00 | غدًا: «الكتب الكاملة بلا إنترنت» | Tomorrow: Full books offline | ነገ፦ ሙሉ መጻሕፍት ያለ ኢንተርኔት |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P1 (Medium): «اقتباساتي» shows only quotes saved before the move to study annotations; nothing new ever lands there.
- LIB-P5 (Medium): deleting a benefit or a quote has no confirm and no undo.
- LIB-P8 (Low): the pen, bin and share icons have no tooltip, so the script finds them by position.
- LIB-P17 (Low): benefits never link to a source book, so tapping a benefit only opens «تعديل».
- LIB-P13 (Medium): share on Windows needs checking (no Android-style share sheet).

## Windows vs Android

Same on both; on Windows the share icon of a quote may not open a share sheet (LIB-P13).

## Changed from the syllabus after checking the code

- The add dialog's title is «أضف فائدة» (turath_add_benefit_action).
- Quotes: new quotes are never saved there (LIB-P1), so the video explains the list and shows its empty state instead of sharing and deleting a quote.
- Tapping a benefit opens «تعديل» (no benefit has a source book, LIB-P17).

Code: lib/screens/turath_library_screen.dart:165-180 (quotes/benefits buttons); lib/screens/turath_benefits_screen.dart:41-66 (_addBenefit), :68-84 (_editBenefit), :87-140 (FAB, card, topic in primary colour, delete); lib/screens/turath_quotes_screen.dart:38-44 (_citation), :46-108.
