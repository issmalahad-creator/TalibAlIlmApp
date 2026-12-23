# Day 195 · KNW-7 · احفظ الموازنة في دفترك / Save a weighing to your study notebook

Amharic title: ሚዛኑን በደብተርዎ ያስቀምጡ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** احفظ سؤالك أو فهمك على صفحة الشرح نفسها في دفترك.
- **English:** Save your question or insight on the commentary's own page in your notebook.
- **Amharic (needs native check):** ጥያቄዎን ወይም ግንዛቤዎን በማብራሪያው ገጽ ላይ በደብተርዎ ያስቀምጡ።

Sources:
- Same pasted example as day 194 (assets/knowledge_trees/tashjeer_hadith_tawakkul.json); it appears in the pre-filled note, not read aloud.

## Before recording

- Windows, 540×960. «ميزان الكلام» weighed with the day-194 text, scrolled so the card «أصل في التوكل» and its «أضف إلى دفتري» button are on screen.
- Several touched cards have their own «أضف إلى دفتري»: use the one on «أصل في التوكل».
- The snackbar lasts about 4 s: «افتح الدفتر» must be clicked quickly.
- Afterwards delete the note from the Jami' al-Ulum study notebook if you want a clean notebook.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | احفظ سؤالك أو فهمك على صفحة الشرح نفسها في دفترك. | Save your question or insight on the commentary's own page in your notebook. |
| 0:06–0:13 | تحت الفرع الذي يمسّه الكلام اضغط «أضف إلى دفتري». | Under a branch the words touch, press Add to my notebook. |
| 0:13–0:21 | تفتح نافذة فيها اسم الكتاب والصفحة، وملاحظة جاهزة بما قاله المتحدث. | A sheet opens with the book and page, and a ready note with what the speaker said. |
| 0:21–0:30 | اكتب تحتها ما فهمته، أو ما تريد أن تسأل عنه. | Under it, write what you understood or what you want to ask about. |
| 0:30–0:37 | اضغط «حفظ»: تُحفظ في دفتر الدراسة عند صفحتها من «جامع العلوم والحكم». | Press Save: it is kept in the study notebook at its page of Jami' al-Ulum wal-Hikam. |
| 0:37–0:46 | واضغط «افتح الدفتر» في الشريط السفلي سريعًا قبل أن يختفي. | Press Open notebook in the bottom bar quickly, before it goes. |
| 0:46–0:53 | يُفتح دفتر الكتاب، وفيه ملاحظتك على تلك الصفحة. | The book's notebook opens, with your note on that page. |
| 0:53–1:00 | غدًا: «الآيات والنسبة وشروط الصحيح». | Tomorrow: ayat, attributions and the five conditions. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | «ميزان الكلام» results | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | «ميزان الكلام» results | branch card «أصل في التوكل» | hover | text: أصل في التوكل | 2.5 s |  |
| 3 | 0:09.5 | «ميزان الكلام» results | «أضف إلى دفتري» on the «أصل في التوكل» card | click | text: أضف إلى دفتري | 2.0 s | If the first match belongs to another card, scroll so this card's button is the top one. |
| 4 | 0:13 | Sheet «أضف إلى دفتري» | place line «جامع العلوم والحكم…، ج3 ص 1266» | hover | fraction: [0.5, 0.58] | 3.5 s | The sheet sits at the bottom; check the place in the dry run. |
| 5 | 0:17 | Sheet «أضف إلى دفتري» | pre-filled note «⚖️ ميزان الكلام: … قال المتحدث: «…»» | hover | fraction: [0.5, 0.75] | 4.0 s |  |
| 6 | 0:21.5 | Sheet «أضف إلى دفتري» | note box: cursor to the end | key `Ctrl+End` | focused:  | 0.3 s | The box has focus by itself. |
| 7 | 0:22 | Sheet «أضف إلى دفتري» | note box | type `أسأل شيخي: كيف أجمع بين التوكل والأخذ بالأسباب؟` | focused:  | 7.0 s |  |
| 8 | 0:30.5 | Sheet «أضف إلى دفتري» | button «حفظ» | click | text: حفظ | 1.0 s |  |
| 9 | 0:32 | «ميزان الكلام» results | snackbar «حُفظ في دفتر الدراسة…» | hover | text: حُفظ في دفتر الدراسة | 1.0 s |  |
| 10 | 0:33.5 | «ميزان الكلام» results | snackbar action «افتح الدفتر» | click | text: افتح الدفتر | 3.0 s | Clicked early on purpose (the bar is gone after about 4 s); the narration catches up. |
| 11 | 0:46 | Study notebook «جامع العلوم والحكم في شرح خمسين حديثًا من جوامع الكلم» | your note | hover | text: أسأل شيخي | 7.0 s |  |
| 12 | 0:53 | Study notebook | (hold) | wait |  | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | احفظ الموازنة في دفترك | Save the weighing to your notebook | ሚዛኑን በደብተርዎ ያስቀምጡ |
| 0:06–0:13 | «أضف إلى دفتري» | Add to my notebook | «ወደ ማስታወሻዬ አክል» |
| 0:13–0:21 | الكتاب والصفحة • ملاحظة جاهزة | Book and page • a ready note | መጽሐፍና ገጽ • ዝግጁ ማስታወሻ |
| 0:21–0:30 | اكتب فهمك أو سؤالك | Write your insight or question | ግንዛቤዎን ወይም ጥያቄዎን ይጻፉ |
| 0:30–0:37 | «حفظ» ← دفتر الدراسة | Save → study notebook | «አስቀምጥ» → የጥናት ደብተር |
| 0:37–0:46 | «افتح الدفتر» سريعًا | Open notebook, quickly | «ማስታወሻውን ክፈት» በፍጥነት |
| 0:46–0:53 | ملاحظتك على صفحتها | Your note on its page | ማስታወሻዎ በገጹ ላይ |
| 0:53–1:00 | غدًا: الآيات وشروط الصحيح | Tomorrow: ayat and the conditions | ነገ፦ አንቀጾችና መስፈርቶች |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P5 (Medium): a failed weighing shows no message.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The sheet's hint «أضف ما فهمته أو ما تريد أن تسأل عنه…» is hidden because the box starts filled; the narration says it in its own words.
- «افتح الدفتر» is clicked as soon as the snackbar shows, ahead of its narration line, because the bar does not wait.

Code: lib/screens/knowledge/mizan_screen.dart:59-67 (saveMizanNote: page note, question colour), :300-312 («أضف إلى دفتري»), :318-360 (_save: initial note, place, «حُفظ في دفتر الدراسة…», «افتح الدفتر»), :439-488 (_NoteSheet, autofocus, «حفظ»); lib/screens/turath_study_notebook_screen.dart:104-106 (title = book name).
