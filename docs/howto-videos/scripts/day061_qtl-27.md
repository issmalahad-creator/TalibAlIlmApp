# Day 61 · QTL-27 · دفتر الفوائد / The benefits notebook for each episode

Amharic title: ለእያንዳንዱ ክፍል የጥቅሞች ማስታወሻ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Android phone, not the Lenovo.

## Hook

- **Arabic:** ما فائدة الدرس إن نسيته؟ اكتب فائدته تحت الحلقة نفسها.
- **English:** What use is a lesson you forget? Write its benefit right under the episode.
- **Amharic (needs native check):** የሚረሱት ትምህርት ምን ይጠቅማል? ጥቅሙን በዚያው ክፍል ስር ይጻፉ።

## Before recording

- Record on the Android phone, not the Lenovo (the audio player doesn't exist on Windows).
- Open «المكتبة الصوتية» → «مدارج السالكين (شرح صوتي)» on episode 1, with no notes on it yet.
- The first note ever saved may show a milestone celebration; if it appears, close it and keep recording (or save one throwaway note before recording and delete it).
- On-screen keyboard: type the note text slowly. Text used: «الإخلاص أساس قبول العمل.»

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ما فائدة الدرس إن نسيته؟ اكتب فائدته تحت الحلقة نفسها. | What use is a lesson you forget? Write its benefit right under the episode. |
| 0:06–0:13 | في مشغّل السلسلة انزل إلى «دفتر الفوائد». ما تكتبه هنا لك وحدك. | In the series player, scroll down to the benefits notebook. What you write here is for you alone. |
| 0:13–0:21 | اضغط سؤالًا جاهزًا، مثل: ما الفكرة التي لفتت انتباهك؟ فيُكتب في مربع الملاحظة. | Tap a ready question, like: what idea caught your attention? It goes into the note box. |
| 0:21–0:29 | أكمل بفائدتك، وفي خانة «أين توقفت؟» اكتب الوقت، مثل اثنتي عشرة دقيقة وثلاثين ثانية. | Add your benefit, and in “Where did you stop?” type the time, like twelve thirty. |
| 0:29–0:37 | اضغط «حفظ الملاحظة». يكتب الزر «تم حفظ ملاحظتك»، وتظهر تحت «ملاحظاتك على هذه الحلقة». | Tap “Save Note”. The button says “Your note was saved”, and it appears under “Your notes on this episode”. |
| 0:37–0:45 | مع تاريخها، وسطر «توقفت عند». وكل حلقة لها ملاحظاتها الخاصة. | With its date and a “Stopped at” line. Every episode keeps its own notes. |
| 0:45–0:53 | للتعديل اضغط القلم الصغير: نافذة «تعديل الملاحظة» فيها الخانتان. غيّر النص واضغط «حفظ». | To edit, tap the small pencil: the “Edit Note” window has both fields. Change the text and tap “Save”. |
| 0:53–1:00 | وللحذف اضغط سلة المهملات الحمراء، ثم «حذف». انتبه: لا يمكن التراجع عن هذا. | To delete, tap the red bin, then “Delete”. Careful: this can't be undone. |
| 1:00–1:04 | وغدًا: بطاقة الكلمة في المصحف. | Tomorrow: the Word card in the Mushaf. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Audio player, phone | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Audio player | page | scroll {'direction': 'down', 'clicks': 8} | fraction: [0.5, 0.7] | 6.0 s | Phone: swipe up until «دفتر الفوائد» and its chips are on screen. |
| 3 | 0:13 | Audio player › «دفتر الفوائد» | prompt chip «ما الفكرة التي لفتت انتباهك في هذا المقطع؟» | click | text: ما الفكرة التي لفتت انتباهك | 7.0 s | The question is inserted into «اكتب ما استفدته هنا...». |
| 4 | 0:21 | Audio player › «دفتر الفوائد» | note box (end of the inserted question) | click | text: ما الفكرة التي لفتت انتباهك | 0.5 s | Tap at the end of the text so typing appends. |
| 5 | 0:22 | Audio player › «دفتر الفوائد» | note box | type ` الإخلاص أساس قبول العمل.` | focused:  | 1.5 s | Append; don't clear the inserted question. |
| 6 | 0:25 | Audio player › «دفتر الفوائد» | field «أين توقفت؟ (رابط أو الوقت)…» | click | text: أين توقفت؟ | 0.5 s |  |
| 7 | 0:26 | Audio player › «دفتر الفوائد» | resume field | type `12:30` | focused:  | 2.5 s |  |
| 8 | 0:29 | Audio player › «دفتر الفوائد» | «حفظ الملاحظة» | click | text: حفظ الملاحظة | 1.0 s | Hide the keyboard first if it covers the button. |
| 9 | 0:30.5 | Audio player › «دفتر الفوائد» | button reads «تم حفظ ملاحظتك» | wait_for | text: تم حفظ ملاحظتك | 6.0 s |  |
| 10 | 0:37 | Audio player | saved note under «ملاحظاتك على هذه الحلقة» (date, «توقفت عند: 12:30») | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.7] | 7.5 s |  |
| 11 | 0:45 | Audio player | small ✎ on the note (left of the note's header row) | click | fraction: [0.16, 0.62] | 1.5 s | Find the pencil in the dry-run screenshot; the 🗑 sits next to it. |
| 12 | 0:47 | Dialog «تعديل الملاحظة» | note text field (first field) | type `الإخلاص أساس قبول كل عمل.` | fraction: [0.5, 0.42] | 2.5 s | Select all in the field first, then type. |
| 13 | 0:50.5 | Dialog «تعديل الملاحظة» | «حفظ» | click | text: حفظ | 2.0 s |  |
| 14 | 0:53 | Audio player | red 🗑 on the note | click | fraction: [0.1, 0.62] | 1.0 s |  |
| 15 | 0:54.5 | Dialog «مسح الملاحظة؟» | «لا يمكن التراجع عن هذا.» and «حذف» | wait_for | text: مسح الملاحظة؟ | 2.5 s |  |
| 16 | 0:57.5 | Dialog «مسح الملاحظة؟» | «حذف» | click | text: حذف | 6.0 s | The note disappears. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اكتب فائدة كل حلقة | Write each episode's benefit | የእያንዳንዱን ክፍል ጥቅም ይጻፉ |
| 0:06–0:13 | «دفتر الفوائد»: لك وحدك | The notebook: for you alone | ማስታወሻው፦ ለእርስዎ ብቻ |
| 0:13–0:21 | سؤال جاهز يبدأ ملاحظتك | A ready question starts your note | ዝግጁ ጥያቄ ማስታወሻዎን ይጀምራል |
| 0:21–0:29 | «أين توقفت؟» 12:30 | “Where did you stop?” 12:30 | «የት አቆሙ?» 12:30 |
| 0:29–0:37 | «حفظ الملاحظة» ← «تم حفظ ملاحظتك» | “Save Note” → “Your note was saved” | «ማስታወሻ አስቀምጥ» → «ማስታወሻዎ ተቀምጧል» |
| 0:37–0:45 | التاريخ و«توقفت عند: 12:30» | Date and “Stopped at: 12:30” | ቀን እና «ያቆሙበት፦ 12:30» |
| 0:45–0:53 | ✎ «تعديل الملاحظة» | ✎ “Edit Note” | ✎ «ማስታወሻ ያስተካክሉ» |
| 0:53–1:00 | 🗑 «حذف» — لا تراجع | 🗑 “Delete” — no undo | 🗑 «ሰርዝ» — መመለስ የለም |
| 1:00–1:04 | غدًا: بطاقة الكلمة | Tomorrow: the Word card | ነገ፦ የቃሉ ካርድ |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P10 (Medium): the notebook exists only on the phone; Windows users never see it.
- QTL-P20 (Low): the delete dialog's cancel button reads «تراجع», which sounds like undo.

## Windows vs Android

Android only (same as day 60).

## Changed from the syllabus after checking the code

- Four ready questions exist; the video uses the first, «ما الفكرة التي لفتت انتباهك في هذا المقطع؟».
- The edit dialog's buttons are «إلغاء» and «حفظ»; the delete dialog's are «تراجع» and «حذف».

Code: lib/screens/audio_player_screen.dart (reflection_prompt_1…4 ActionChips, reflection_notebook_header/subtitle, reflection_note_hint, resume_point_hint_full, save_note_action → note_saved_message, your_notes_on_episode_header, stopped_at_prefix; _editReflection edit_note_title cancel/save; _deleteReflection delete_note_title, cannot_undo_message, undo_action/delete; milestone check after save).
