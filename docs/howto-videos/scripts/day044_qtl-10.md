# Day 44 · QTL-10 · جلسة التحفيظ: استمع ثم ردّد / Listen, pause, repeat

Amharic title: ያዳምጡ፣ ቆም ይበሉ፣ ይድገሙ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** استمع إلى الآية، ثم ردّدها في السكتة. هكذا تعمل الجلسة.
- **English:** Listen to the ayah, then repeat it in the silence. That's how a session works.
- **Amharic (needs native check):** አንቀጹን ያዳምጡ፣ ከዚያ በዝምታው ውስጥ ይድገሙት። ክፍለ ጊዜው እንዲህ ይሠራል።

Sources:
- Al-Fatiha 1:1-3: the app shows each ayah's Uthmani text from its own quran_ayat table while it plays; the narration does not read it out.

## Before recording

- Open «التحفيظ» (☰ → «التحفيظ الصوتي») and set: «مشاري العفاسي», «من» الفاتحة «الآية 1», «إلى» الفاتحة «الآية 3», «تكرار نطاق الآيات» 1, «تكرار الآية الواحدة» «بدون», «طول السكتة» 0.5×. Start at the top of that page.
- PC online, or al-Fatiha already downloaded for العفاسي (day 48's screen), so playback starts at once.
- If the day-43 session left the «لديك جلسة تحفيظ لم تكتمل» banner, leave it: the fields are just lower.
- The whole run is about 25 s of audio; the stop at 34 s must fall before the end. If it finishes earlier, cut 34-42 s and use a longer range in a retake.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | استمع إلى الآية، ثم ردّدها في السكتة. هكذا تعمل الجلسة. | Listen to the ayah, then repeat it in the silence. That's how a session works. |
| 0:06–0:13 | اضغط «ابدأ جلسة التحفيظ»: يظهر اسم السورة ورقم الآية، والآية نفسها بخط المصحف. | Press “Start memorization session”: the surah name and ayah number appear, with the ayah in Mushaf script. |
| 0:13–0:20 | أثناء التلاوة ترى «استماع» على الأخضر. أنصت جيدًا. | While it recites you see “Listening” on green. Listen closely. |
| 0:20–0:27 | فإذا صارت «سكتة — كرر الآن» على الذهبي، ردّد الآية بصوتك قبل أن تعود التلاوة. | When it turns to “Pause — repeat now” on gold, say the ayah aloud before the recitation returns. |
| 0:27–0:34 | وتحت الآية العدّاد: «جولة» ثم «تكرار»، يتقدّم مع كل دورة. | Under the ayah is the counter: “Round” then “repeat”, moving on with each pass. |
| 0:34–0:42 | احتجت استراحة؟ اضغط «إيقاف الجلسة»، ثم «استئناف» لتكمل من الآية نفسها لا من البداية. | Need a break? Press “Stop session”, then “Resume” to carry on from the same ayah, not from the start. |
| 0:42–0:50 | وعند نهاية الجولات تظهر علامة الصح: «أحسنت — أتممت الجلسة». | When the rounds end, a check mark appears: “Well done — session complete”. |
| 0:50–0:57 | وإن خرجت قبل النهاية تجد في صفحة الإعداد «لديك جلسة تحفيظ لم تكتمل» لتستأنفها. | If you leave before the end, the setup page shows “You have an unfinished session” to resume it. |
| 0:57–1:02 | غدًا: تسميع الصفحة كاملة. | Tomorrow: recite a whole page from memory. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Tahfeez setup «التحفيظ» | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Tahfeez setup | button «ابدأ جلسة التحفيظ» | click | text: ابدأ جلسة التحفيظ | 2.0 s |  |
| 3 | 0:08 | Tahfeez session «جلسة التحفيظ» | line «الفاتحة — الآية 1» and the ayah text | hover | text: الفاتحة — الآية | 5.0 s |  |
| 4 | 0:13 | Tahfeez session | pill «استماع» (green) | hover | text: استماع | 6.0 s |  |
| 5 | 0:20 | Tahfeez session | pill «سكتة — كرر الآن» (gold) | wait_for | text: سكتة — كرر الآن | 6.0 s | Narrator repeats the ayah during the silence in the final edit, or leave it silent. |
| 6 | 0:27 | Tahfeez session | counter «جولة 1 — تكرار 1» | hover | text: جولة | 6.0 s |  |
| 7 | 0:34 | Tahfeez session | button «إيقاف الجلسة» | click | text: إيقاف الجلسة | 3.0 s | Audio stops; the button becomes «استئناف». |
| 8 | 0:37 | Tahfeez session | button «استئناف» | click | text: استئناف | 3.0 s | Carries on from the same ayah (QTL-P2 fix). |
| 9 | 0:42 | Tahfeez session | ✓ «أحسنت — أتممت الجلسة» | wait_for | text: أحسنت — أتممت الجلسة | 6.0 s | Wait up to 20 s; trim in the edit if it comes later. |
| 10 | 0:50 | Tahfeez session | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 11 | 0:52 | Tahfeez setup «التحفيظ» | top of the page | hover | text: اختر اسم القارئ | 10.0 s | No banner here because this session finished; the line is spoken over the setup page. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | استمع ← ردّد في السكتة | Listen → repeat in the pause | ያዳምጡ → በዝምታው ይድገሙ |
| 0:06–0:13 | السورة • الآية • نصّها | Surah • ayah • its text | ሱራ • አንቀጽ • ጽሑፉ |
| 0:13–0:20 | 🔊 «استماع» | 🔊 “Listening” | 🔊 «ማዳመጥ» |
| 0:20–0:27 | 🎤 «سكتة — كرر الآن» | 🎤 “Pause — repeat now” | 🎤 «ዝምታ — አሁን ይድገሙ» |
| 0:27–0:34 | «جولة 1 — تكرار 1» | “Round 1 — repeat 1” | «ዙር 1 — ድግግሞሽ 1» |
| 0:34–0:42 | «إيقاف الجلسة» ← «استئناف» | “Stop session” → “Resume” | «ክፍለ ጊዜ አቁም» → «ቀጥል» |
| 0:42–0:50 | «أحسنت — أتممت الجلسة» | “Well done — session complete” | «ጎበዝ — ክፍለ ጊዜውን ጨረሱ» |
| 0:50–0:57 | «لديك جلسة تحفيظ لم تكتمل» | “You have an unfinished session” | «ያልተጠናቀቀ ክፍለ ጊዜ አለዎት» |
| 0:57–1:02 | غدًا: تسميع الصفحة | Tomorrow: recite the page | ነገ፦ ገጹን ከቃል ማንበብ |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P1 (High): Stop then Resume could start a second loop — fixed (PR #17, merged).
- QTL-P2 (Medium): «استئناف» after Stop restarted from the first ayah — fixed (PR #17, merged).
- QTL-P4 (Medium): offline, an uncached ayah left the screen stuck — fixed (PR #17, merged): a snackbar says «تعذّر تشغيل هذه الآية…».

## Windows vs Android

Shared audioplayers code on both; check playback and the silence timing on the Lenovo in the dry run.

## Changed from the syllabus after checking the code

- With PR #17 merged, «إيقاف الجلسة» turns the same button into «استئناف», which continues on this screen; the setup banner only shows when you leave mid-session.
- Short range (al-Fatiha 1-3, 1 round, 0.5×) so the finish fits in the video.

Code: lib/screens/tahfeez_playback_screen.dart (_startOrResume :64-88, _stop :90-93, _modeLabel :103-117, layout tp_surah_ayah / tp_round / pill / stop-resume button :119-198, tp_done :127-131); lib/services/quran_audio_engine.dart (playListenAndRepeatSession, resumeSession); lib/screens/tahfeez_session_setup_screen.dart (banner :117-131).
