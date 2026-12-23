# Day 45 · QTL-11 · تسميع الصفحة كاملة / Recite a page from memory

Amharic title: ገጽን ከቃል ማንበብ (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Android phone, not the Lenovo.

## Hook

- **Arabic:** سمِّع الصفحة من حفظك، والتطبيق يتابعك كلمة كلمة.
- **English:** Recite the page from memory, and the app follows you word by word.
- **Amharic (needs native check):** ገጹን ከቃልዎ ያንብቡ፣ መተግበሪያው ቃል በቃል ይከታተልዎታል።

Sources:
- Page 604 (al-Ikhlas, al-Falaq, an-Nas): recited live by the person recording and shown by the app from its own Mushaf data; the narration quotes no ayah.

## Before recording

- Record on the Android phone, not the Lenovo: page recitation uses the phone's speech recogniser (on Windows it says there is no speech service, QTL-P9).
- Phone online, Arabic UI, the Google speech service installed. Reader open on page 604. Steps below are phone taps: find by text, or by screen fraction where noted.
- First run on this phone: allow the microphone when Android asks (28-32 s). If it was allowed before, the dialog doesn't come; hold instead.
- The reciter (a person) recites page 604 from memory and makes one small slip in al-Falaq, for day 46. Stop before the end of an-Nas so a few words stay «not reached».
- Stay on the results screen after recording: day 46 starts there.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | سمِّع الصفحة من حفظك، والتطبيق يتابعك كلمة كلمة. | Recite the page from memory, and the app follows you word by word. |
| 0:06–0:13 | افتح المصحف على الصفحة التي حفظتها، ثم القائمة، واضغط «سمِّع». | Open the Mushaf on the page you memorized, then the menu, and tap “Recite from memory”. |
| 0:13–0:20 | تظهر نافذة صغيرة، اختر منها «تسميع الصفحة كاملة». | A small sheet appears; choose “Recite the whole page”. |
| 0:20–0:28 | تفتح «تسميع — صفحة 604» والكلمات مغطّاة باهتة حتى لا تنظر. زر العين يكشفها أو يغطّيها. | “Recite — page 604” opens with the words faded and covered, so you don't peek. The eye button shows or hides them. |
| 0:28–0:35 | اضغط «ابدأ التسميع». في المرة الأولى يطلب الهاتف إذن الميكروفون. | Tap “Start reciting”. The first time, the phone asks for the microphone. |
| 0:35–0:43 | تظهر «أستمع...» فاقرأ. الكلمة الصحيحة تصير خضراء، والمتروكة برتقالية، والمختلفة حمراء. | “Listening...” appears, so recite. A correct word turns green, a skipped one orange, a different one red. |
| 0:43–0:50 | وسطر «سمعت:» يريك ما فهمه الهاتف. والاستعاذة والبسملة قبل البدء لا تُحسبان، إلا في الفاتحة. | The “Heard:” line shows what the phone understood. Isti'adha and basmala before you start aren't counted, except in al-Fatiha. |
| 0:50–0:58 | إذا انتهيت اضغط «إيقاف» الأحمر، فتظهر «النتيجة» بالنسبة المئوية. | When you finish, tap the red “Stop” and your “Score” appears as a percentage. |
| 0:58–1:06 | على ويندوز لا توجد خدمة تعرّف على الكلام بعد. غدًا: أعِد الآية التي أخطأت فيها. | Windows has no speech service for this yet. Tomorrow: redo the ayah you got wrong. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf, page 604, phone | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, phone | ☰ «قائمة المصحف» | click | name: قائمة المصحف | 1.5 s | If the top bar is hidden, tap the page once first. |
| 3 | 0:08 | Mushaf menu, phone | row «سمِّع» (section «التحفيظ») | click | text: سمِّع | 2.0 s | Scroll the menu a little if the row is below the fold. |
| 4 | 0:13 | Recite sheet | row «تسميع الصفحة كاملة» (صفحة 604) | click | text: تسميع الصفحة كاملة | 3.0 s |  |
| 5 | 0:17 | Recitation «تسميع — صفحة 604» | title | wait_for | text: تسميع — صفحة 604 | 3.0 s | The 15 lines show faded. |
| 6 | 0:22 | Recitation | eye icon «غطِّ المصحف» | click | name: غطِّ المصحف | 3.0 s | Words show. |
| 7 | 0:25 | Recitation | eye icon «غطِّ المصحف» | click | name: غطِّ المصحف | 3.0 s | Covered again. |
| 8 | 0:28 | Recitation | button «ابدأ التسميع» | click | text: ابدأ التسميع | 2.0 s |  |
| 9 | 0:30 | Android permission dialog | «While using the app» / «أثناء استخدام التطبيق» | click | fraction: [0.5, 0.62] | 3.0 s | First run only; the label depends on the phone's language. Skip this step if no dialog comes. |
| 10 | 0:35 | Recitation | status «أستمع...» | wait_for | text: أستمع | 1.0 s | Reciter starts with al-Ikhlas now. |
| 11 | 0:36 | Recitation | (reciter recites; words colour) | wait |  | 14.0 s | One slip in al-Falaq; stop before the end of an-Nas. |
| 12 | 0:50 | Recitation | red button «إيقاف» | click | text: إيقاف | 3.0 s |  |
| 13 | 0:53 | Recitation results | «النتيجة: n%» | wait_for | text: النتيجة | 13.0 s | Stay here for day 46. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | سمِّع من حفظك | Recite from memory | ከቃልዎ ያንብቡ |
| 0:06–0:13 | ☰ ← «سمِّع» | ☰ → “Recite from memory” | ☰ → «ከቃል አንብብ» |
| 0:13–0:20 | «تسميع الصفحة كاملة» | “Recite the whole page” | «ገጹን ሙሉ ከቃል አንብብ» |
| 0:20–0:28 | الكلمات مغطّاة • 👁 يكشفها | Words covered • 👁 shows them | ቃላቱ ተሸፍነዋል • 👁 ያሳያቸዋል |
| 0:28–0:35 | «ابدأ التسميع» • إذن الميكروفون | “Start reciting” • microphone permission | «ማንበብ ጀምር» • የማይክሮፎን ፈቃድ |
| 0:35–0:43 | أخضر صحيح • برتقالي متروك • أحمر مختلف | Green right • orange skipped • red different | አረንጓዴ ትክክል • ብርቱካናማ የተዘለለ • ቀይ የተለየ |
| 0:43–0:50 | «سمعت:» ما فهمه الهاتف | “Heard:” what the phone understood | «ሰማሁ፦» ስልኩ የተረዳው |
| 0:50–0:58 | «إيقاف» ← «النتيجة» | “Stop” → “Score” | «አቁም» → «ውጤት» |
| 0:58–1:06 | ويندوز: لا تعرّف على الكلام بعد | Windows: no speech recognition yet | ዊንዶውስ፦ የንግግር ለይቶ ማወቅ ገና የለም |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P9 (Medium): on Windows page recitation says this phone has no speech service; recorded on the phone instead.
- QTL-P21 (Low): the pause hint says «… حتى تضغط «إنهاء»» but the button reads «إيقاف».

## Windows vs Android

Android only for now: speech_to_text has no desktop recogniser, so Windows shows «لا توجد خدمة تعرّف على الكلام في هذا الهاتف…».

## Changed from the syllabus after checking the code

- Title on screen is «تسميع — صفحة 604» (recitation_practice_title + page_label).
- Page 604 (three short surahs) keeps the recitation inside the video.
- The hint line «خذ نفَسك؛ الجلسة تنتظرك…» is not read out because it names a button that doesn't exist (QTL-P21).

Code: lib/screens/mushaf_semantic_reader_screen.dart (_openReciteSheet :538-568); lib/screens/page_recitation_screen.dart (_hidden = true :67, isti'adha/basmala skip :158-166, _stopManually :227-235, app bar + eye tooltip recitation_hide_text :251-260, result/score :470-482, action button :491-507).
