# Day 194 · KNW-6 · ميزان الكلام من الحديث / Weigh the words about a hadith

Amharic title: ስለ ሐዲስ የተነገረን መመዘን (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** سمعت كلامًا يستشهد بحديث؟ ضعه في الميزان بجانب كلام الشُّرّاح.
- **English:** Heard words that cite a hadith? Put them on the scale beside the commentators' words.
- **Amharic (needs native check):** ሐዲስ የሚጠቅስ ንግግር ሰሙ? ከተንታኞቹ ቃል ጎን በሚዛኑ ያስቀምጡት።

Sources:
- The pasted example (shown on screen, not read aloud) quotes hadith 49 of Ibn Rajab's fifty as the app stores it: assets/knowledge_trees/tashjeer_hadith_tawakkul.json, root node (Jami' al-Ulum wal-Hikam, ج3 ص 1265). Its second sentence is the made-up speaker's claim being weighed, not a ruling.
- Ibn Rajab's words in the result cards come from the same file (node «أصل في التوكل», ج3 ص 1266); shown, not read.

## Before recording

- Windows, 540×960, Mushaf home.
- Put this text on the clipboard before the take (Python can set it): قال النبي ﷺ: «لو أنكم كنتم توكلون على الله حق توكله لرزقكم كما يرزق الطير». فالتوكل أن تترك الأسباب.
- Dry run: it must give «يستشهد بالحديث 49 من الخمسين» and a touched branch «أصل في التوكل» (the app's widget test uses the same words without «كنتم»).
- Hadith 49 is not in the 42 of the hadith screen, so Mizan is opened from «المشجَّرات».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | سمعت كلامًا يستشهد بحديث؟ ضعه في الميزان بجانب كلام الشُّرّاح. | Heard words that cite a hadith? Put them on the scale beside the commentators' words. |
| 0:06–0:13 | افتح «المشجَّرات»، ثم بطاقة «ميزان الكلام». | Open Knowledge trees, then the Weigh the words card. |
| 0:13–0:20 | اضغط في المربع «الصق الكلام هنا»، والصق الكلام بـ Ctrl وV. | Click in the box Paste the words here, and paste with Ctrl and V. |
| 0:20–0:27 | اضغط «زِنْه». أولًا تنبيه: التطبيق لا يحكم على الكلام ولا على قائله. | Press Weigh it. First a note: the app passes no verdict on the words or the speaker. |
| 0:27–0:35 | ثم «يستشهد بالحديث 49 من الخمسين»، وبطاقة «شجرة الحديث» لتفتحها. | Then Cites hadith 49 of the fifty, and a Hadith tree card to open it. |
| 0:35–0:44 | انزل إلى «الفروع التي يمسّها كلامه»: الكلمات المشتركة، و«قال المتحدث»، و«من الشرح» بكلام ابن رجب. | Scroll to Branches the words touch: the shared words, The speaker said, and From the commentary with Ibn Rajab's words. |
| 0:44–0:52 | وتفتح الميزان أيضًا من الحديث نفسه بزر «زِن كلامًا عن هذا الحديث». | You can also open the scale from the hadith itself with Weigh words about this hadith. |
| 0:52–1:00 | غدًا: «احفظ الموازنة في دفترك». | Tomorrow: Save a weighing to your study notebook. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.2 s |  |
| 2 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 3 | 0:08.2 | Side menu › search | search box | type `المشجرات` | focused:  | 1.2 s | Type at a human pace, or paste. |
| 4 | 0:10 | Side menu › search | result «المشجَّرات» | click | text: المشجَّرات | 1.5 s | Click the result row in the list, not the text typed in the box. |
| 5 | 0:11.5 | «المشجَّرات» | card «ميزان الكلام» | click | text: ميزان الكلام | 1.5 s |  |
| 6 | 0:14 | «ميزان الكلام» | box «الصق الكلام هنا» | click | text: الصق الكلام هنا | 1.0 s |  |
| 7 | 0:16 | «ميزان الكلام» | paste | key `Ctrl+V` | focused:  | 4.0 s |  |
| 8 | 0:20.5 | «ميزان الكلام» | button «زِنْه» | click | text: زِنْه | 3.0 s | The button spins, then the results appear below. |
| 9 | 0:24 | «ميزان الكلام» results | note «التطبيق لا يحكم على الكلام ولا على قائله…» | hover | text: التطبيق لا يحكم | 3.0 s |  |
| 10 | 0:27.5 | «ميزان الكلام» results | heading «يستشهد بالحديث 49 من الخمسين» | hover | text: يستشهد بالحديث 49 | 3.0 s |  |
| 11 | 0:31 | «ميزان الكلام» results | card «لو أنكم توكلون على الله حق توكله» › «شجرة الحديث» | hover | text: لو أنكم توكلون على الله حق توكله | 3.5 s |  |
| 12 | 0:35 | «ميزان الكلام» results | scroll down | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 2.5 s |  |
| 13 | 0:38 | «ميزان الكلام» results | heading «الفروع التي يمسّها كلامه» | hover | text: الفروع التي يمسّها كلامه | 2.5 s |  |
| 14 | 0:41 | «ميزان الكلام» results | branch card «أصل في التوكل» with «كلمات مشتركة: …» | hover | text: أصل في التوكل | 3.0 s |  |
| 15 | 0:44.5 | «ميزان الكلام» results | boxes «قال المتحدث» and «من الشرح» | hover | text: قال المتحدث | 7.0 s |  |
| 16 | 0:52 | «ميزان الكلام» results | (hold) | wait |  | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ضع الكلام في الميزان | Put the words on the scale | ንግግሩን በሚዛን ያስቀምጡ |
| 0:06–0:13 | «المشجَّرات» ← «ميزان الكلام» | Knowledge trees → Weigh the words | «የዕውቀት ዛፎች» → «ቃሉን መመዘን» |
| 0:13–0:20 | «الصق الكلام هنا» • Ctrl+V | Paste the words here • Ctrl+V | «ንግግሩን እዚህ ይለጥፉ» • Ctrl+V |
| 0:20–0:27 | «زِنْه» • التطبيق لا يحكم | Weigh it • the app gives no verdict | «መዝነው» • መተግበሪያው አይፈርድም |
| 0:27–0:35 | «يستشهد بالحديث 49 من الخمسين» | Cites hadith 49 of the fifty | ከሃምሳዎቹ ሐዲስ 49ን ይጠቅሳል |
| 0:35–0:44 | «الفروع التي يمسّها كلامه» | Branches the words touch | ንግግሩ የሚነካቸው ቅርንጫፎች |
| 0:44–0:52 | من الحديث: «زِن كلامًا…» | From a hadith: Weigh words… | ከሐዲሱ፦ «ንግግር ይመዝኑ…» |
| 0:52–1:00 | غدًا: احفظها في دفترك | Tomorrow: save it to your notebook | ነገ፦ በደብተርዎ ያስቀምጡ |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P5 (Medium): if weighing fails, «زِنْه» stops spinning with no message.
- KNW-P21 (Improvement): no Paste button; pasting relies on Ctrl+V or long-press.

## Windows vs Android

Windows pastes with Ctrl+V; the phone with a long-press and Paste.

## Changed from the syllabus after checking the code

- Friday check: KNW-P5 (Medium) — if an error message or a Paste button (KNW-P21) is added, re-check steps 2–3.
- Opened from «المشجَّرات» with a text citing hadith 49 (one of the app's tested cases); the hadith-screen entry is named in the narration.
- The text quotes the hadith as the app stores it (with «كنتم»), not shortened.

Code: lib/screens/knowledge/mizan_screen.dart:125-163 (_weigh), :196-222 (intro, «الصق الكلام هنا», «زِنْه»), :224-246 (_results), :248-277 (_hadithSection «يستشهد بالحديث {n} من الخمسين» / «موازنة بالحديث {n}», «الفروع التي يمسّها كلامه»), :279-316 (_touchCard); lib/services/mizan/mizan_engine.dart:176-210; lib/screens/knowledge/tashjeer_library_screen.dart:56-63; test/mizan_screen_test.dart:25-36.
