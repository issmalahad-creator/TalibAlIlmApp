# Day 57 · QTL-23 · درس القاعدة / A Qaida lesson: read, repeat, finish

Amharic title: የቃዒዳ ትምህርት፦ አንብብ፣ ድገም፣ ጨርስ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كيف تتدرّب على درس من القاعدة؟ اقرأ، ثم ردّد، ثم سجّل إتمامه.
- **English:** How do you practise a Qaida lesson? Read, repeat, then mark it done.
- **Amharic (needs native check):** የቃዒዳ ትምህርት እንዴት ይለማመዳሉ? ያንብቡ፣ ይድገሙ፣ ከዚያ መጨረሱን ይመዝግቡ።

## Before recording

- Start on the Qaida list «القاعدة النورانية» with fresh progress (see day 56; same database backup).
- This video marks lesson 1 as done. Restore the backup of %APPDATA%\com.sunnahinstitute\talib_alilm_app\databases\talib_alilm.db after recording.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كيف تتدرّب على درس من القاعدة؟ اقرأ، ثم ردّد، ثم سجّل إتمامه. | How do you practise a Qaida lesson? Read, repeat, then mark it done. |
| 0:06–0:13 | اضغط الدرس الأول: «الحروف المفردة». وفي الأعلى عنوانه: «الدرس 1». | Tap the first lesson, “Single letters”. Its title at the top reads “Lesson 1”. |
| 0:13–0:21 | أول ما تراه بطاقة المصباح: قاعدة الدرس بكلمات قليلة، كيف تقرأ وإلى ماذا تنتبه. | First comes the lightbulb card: the lesson's rule in a few words, how to read and what to watch for. |
| 0:21–0:30 | وتحتها سطر الصوت. أصوات الدروس لم تُسجَّل بعد، فينصحك التطبيق أن تقرأ الدرس مع معلّم أو مع من تثق بقراءته. | Below it is the sound line. The lessons aren't recorded yet, so the app advises reading with a teacher or someone whose recitation you trust. |
| 0:30–0:38 | اضغط أي خانة فتضيء بلون ذهبي، لتعرف أين وصلت وأنت تقرأ مع معلّمك. | Tap any cell and it lights up gold, so you know where you are as you read with your teacher. |
| 0:38–0:46 | وعندما تُضاف التسجيلات، تظهر سمّاعة صغيرة على الخانة، وزر «استمع للدرس» يقرأ الخانات بالترتيب. | Once recordings are added, a small speaker shows on each cell, and a “Listen to the lesson” button plays the cells in order. |
| 0:46–0:54 | إذا أتقنت الدرس فاضغط «أتممت الدرس» في الأسفل، فيتحوّل الزر إلى «الدرس التالي». | When you've mastered the lesson, tap “I finished this lesson” at the bottom, and the button becomes “Next lesson”. |
| 0:54–1:02 | اضغطه لتنتقل إلى «أشكال الحروف». وغدًا: خطط ختمي للقرآن والكتب. | Tap it to move on to “Letter shapes”. Tomorrow: completion plans for the Quran and books. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Qaida «القاعدة النورانية» | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Qaida | lesson 1 card «الحروف المفردة» | click | text: الحروف المفردة | 1.5 s |  |
| 3 | 0:08 | Qaida lesson | app bar title «الدرس 1 · الحروف المفردة» | wait_for | text: الدرس 1 | 4.5 s |  |
| 4 | 0:13 | Qaida lesson | lightbulb rule card «اقرأ كلّ حرف باسمه…» | hover | text: اقرأ كلّ حرف باسمه | 7.5 s |  |
| 5 | 0:21 | Qaida lesson | audio line «أصوات هذا الدرس لم تُسجَّل بعد…» | hover | text: أصوات هذا الدرس لم تُسجَّل بعد | 8.5 s |  |
| 6 | 0:30 | Qaida lesson | first cell «ا» (top-right of the grid) | click | fraction: [0.86, 0.4] | 2.5 s | Cell turns gold with a gold border; no sound plays (nothing recorded). |
| 7 | 0:33 | Qaida lesson | second cell «ب» | click | fraction: [0.68, 0.4] | 2.5 s |  |
| 8 | 0:36 | Qaida lesson | third cell «ت» | click | fraction: [0.5, 0.4] | 2.0 s |  |
| 9 | 0:38 | Qaida lesson | cell corner where 🔊 will appear | hover | fraction: [0.92, 0.37] | 8.0 s | Only point. «استمع للدرس» is hidden until at least one sound is recorded. |
| 10 | 0:46 | Qaida lesson | bottom button «أتممت الدرس» | hover | text: أتممت الدرس | 3.0 s |  |
| 11 | 0:49 | Qaida lesson | bottom button «أتممت الدرس» | click | text: أتممت الدرس | 1.0 s |  |
| 12 | 0:50 | Qaida lesson | bottom button now «الدرس التالي» | wait_for | text: الدرس التالي | 4.0 s |  |
| 13 | 0:55 | Qaida lesson | «الدرس التالي» | click | text: الدرس التالي | 1.5 s | Lesson 2 replaces this screen (back returns to the list). |
| 14 | 0:57 | Qaida lesson 2 | app bar title «الدرس 2 · أشكال الحروف» | wait_for | text: الدرس 2 | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اقرأ • ردّد • سجّل الإتمام | Read • repeat • mark done | ያንብቡ • ይድገሙ • ጨርሰዋል ይበሉ |
| 0:06–0:13 | «الدرس 1 · الحروف المفردة» | “Lesson 1 · Single letters” | «ትምህርት 1 · ነጠላ ፊደላት» |
| 0:13–0:21 | 💡 قاعدة الدرس | 💡 The lesson's rule | 💡 የትምህርቱ ሕግ |
| 0:21–0:30 | الأصوات لم تُسجَّل بعد: اقرأ مع معلّم | Not recorded yet: read with a teacher | ገና አልተቀዳም፦ ከመምህር ጋር ያንብቡ |
| 0:30–0:38 | اضغط خانة فتضيء بالذهبي | Tap a cell: it lights gold | ሳጥን ይንኩ፦ በወርቃማ ያበራል |
| 0:38–0:46 | لاحقًا: 🔊 و«استمع للدرس» | Later: 🔊 and “Listen to the lesson” | ወደፊት፦ 🔊 እና «ትምህርቱን ያዳምጡ» |
| 0:46–0:54 | «أتممت الدرس» ← «الدرس التالي» | “I finished this lesson” → “Next lesson” | «ትምህርቱን ጨረስኩ» → «ቀጣይ ትምህርት» |
| 0:54–1:02 | غدًا: خطط ختمي | Tomorrow: completion plans | ነገ፦ የማጠናቀቂያ ዕቅዶቼ |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P16 (Medium): no lesson sounds are recorded, so «استمع للدرس» never appears and cells play nothing.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- With no recordings, the audio line is «أصوات هذا الدرس لم تُسجَّل بعد. اقرأه الآن مع معلّم أو مع من تثق بقراءته.» and the «استمع للدرس» / «إيقاف» button is hidden (it shows only when a lesson has at least one recording). The video explains it instead of tapping it.
- «الدرس التالي» replaces the lesson screen (pushReplacement), so back goes to the list, where lesson 1 now shows ✓.
- After lesson 9 the button reads «أتممت القاعدة، بارك الله فيك» (disabled); not shown here.

Code: lib/screens/qaida/qaida_lesson_screen.dart (_play, _togglePlayAll, _markDone, _openNext; build: qaida_lesson_n title, _NoteCard, _AudioStatus qaida_no_audio / qaida_tap_hint, bottom bar qaida_play_all only if recordedCount > 0, qaida_mark_done → qaida_next / qaida_all_done; _Cell gold 0xFFD9A441 border when active); basic_translations.dart qaida_q01_note.
