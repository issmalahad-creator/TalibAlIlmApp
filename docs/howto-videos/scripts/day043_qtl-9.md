# Day 43 · QTL-9 · إعداد جلسة التحفيظ الصوتي / Set up an audio memorization session

Amharic title: የድምፅ ሐፍዝ ክፍለ ጊዜ ማዘጋጀት (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** احفظ بالاستماع والترديد. أولًا: جهّز الجلسة.
- **English:** Memorize by listening and repeating. First, set up the session.
- **Amharic (needs native check):** በማዳመጥና በመድገም ይሐፍዙ። መጀመሪያ ክፍለ ጊዜውን ያዘጋጁ።

## Before recording

- Mushaf home in Arabic, top bar showing. No unfinished tahfeez session (else the «لديك جلسة تحفيظ لم تكتمل» banner shows first; fine, but it moves the fields down).
- PC online. The setup page always starts at مشاري العفاسي, الفاتحة 1-7, 3 rounds, «بدون», 1.0×.
- The video ends by stopping the session it starts; day 44 sets its own range.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | احفظ بالاستماع والترديد. أولًا: جهّز الجلسة. | Memorize by listening and repeating. First, set up the session. |
| 0:06–0:13 | من قائمة المصحف، في قسم «التحفيظ»، اضغط «التحفيظ الصوتي»، فتفتح صفحة «التحفيظ». | From the Mushaf menu, in the “Memorization” section, press “Audio memorization”; the setup page opens. |
| 0:13–0:21 | في «اختر اسم القارئ» افتح القائمة، واختر «الحصري — المعلّم»، وهو مناسب للتحفيظ. | Under “Choose the reciter”, open the list and pick “al-Husary, teaching style”, made for memorizing. |
| 0:21–0:30 | وفي «نطاق الآيات» اختر السورة من مربع «من»، هنا «الملك»، فيتبعها مربع «إلى» تلقائيًا. | Under “Ayah range”, choose the surah in the “From” box, here al-Mulk; the “To” box follows. |
| 0:30–0:37 | ثم اختر آية النهاية من مربع «إلى»: «الآية 5». ولا تسبق النهاية البداية أبدًا. | Then pick the last ayah in the “To” box: “Ayah 5”. The end can never come before the start. |
| 0:37–0:45 | في «التكرار»: «تكرار نطاق الآيات» ثلاث مرات، وزِد «تكرار الآية الواحدة» إلى مرتين. | Under “Repetition”: “Repeat the range” three times, and raise “Repeat each ayah” to two. |
| 0:45–0:53 | و«طول السكتة» بقدر الآية: واحد ونصف تعني صمتًا بطول الآية ونصفها، تردّدها فيه. | “Pause length” is measured by the ayah: one and a half means a silence one and a half times the ayah, to repeat it. |
| 0:53–1:00 | اضغط «ابدأ جلسة التحفيظ» فتبدأ الجلسة. | Press “Start memorization session” and the session begins. |
| 1:00–1:06 | غدًا: الجلسة نفسها، استمع ثم ردّد. | Tomorrow: the session itself, listen then repeat. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | Mushaf menu | row «التحفيظ الصوتي» (section «التحفيظ») | click | text: التحفيظ الصوتي | 5.0 s |  |
| 4 | 0:13 | Tahfeez setup | reciter dropdown «مشاري العفاسي» | click | text: مشاري العفاسي | 2.0 s | Wait for the setup page first; the dropdown shows the first reciter. |
| 5 | 0:15 | Reciter list | item «الحصري — المعلّم (للتحفيظ)» | click | text: الحصري — المعلّم | 6.0 s |  |
| 6 | 0:21 | Tahfeez setup | «من» box, surah dropdown «الفاتحة» (right box) | click | fraction: [0.73, 0.26] | 1.5 s | Both boxes show «الفاتحة», so click by position; «من» is the right box in Arabic. Confirm y in the dry run. |
| 7 | 0:23 | Surah list | list | scroll {'direction': 'down', 'clicks': 20} | fraction: [0.73, 0.5] | 1.5 s | Until «الملك» (67) is visible. |
| 8 | 0:26 | Surah list | item «الملك» | click | text: الملك | 4.0 s | «إلى» becomes «الملك» «الآية 7». |
| 9 | 0:30 | Tahfeez setup | «إلى» box, ayah dropdown «الآية 7» (left box) | click | fraction: [0.27, 0.31] | 1.5 s |  |
| 10 | 0:32 | Ayah list | item «الآية 5» | click | text: الآية 5 | 5.0 s |  |
| 11 | 0:37 | Tahfeez setup | ⊕ of «تكرار الآية الواحدة» (left end of its row) | click | fraction: [0.1, 0.48] | 1.5 s | «بدون» → «1 مرات». Confirm y in the dry run. |
| 12 | 0:40 | Tahfeez setup | ⊕ of «تكرار الآية الواحدة» | click | fraction: [0.1, 0.48] | 5.0 s | «2 مرات». |
| 13 | 0:45 | Tahfeez setup | ⊕ of «طول السكتة (بقدر الآية)» | click | fraction: [0.1, 0.54] | 8.0 s | «1.0×» → «1.5×». |
| 14 | 0:53 | Tahfeez setup | button «ابدأ جلسة التحفيظ» | click | text: ابدأ جلسة التحفيظ | 5.0 s | «جلسة التحفيظ» opens and al-Husary starts al-Mulk 1. |
| 15 | 1:00 | Tahfeez session «جلسة التحفيظ» | button «إيقاف الجلسة» | click | text: إيقاف الجلسة | 1.0 s |  |
| 16 | 1:02 | Tahfeez session | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 4.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | استمع وردّد | Listen and repeat | ያዳምጡና ይድገሙ |
| 0:06–0:13 | ☰ ← «التحفيظ الصوتي» | ☰ → “Audio memorization” | ☰ → «የድምፅ ሐፍዝ» |
| 0:13–0:21 | «اختر اسم القارئ» | “Choose the reciter” | «የቃሪኡን ስም ይምረጡ» |
| 0:21–0:30 | «من»: الملك ← «إلى» يتبعها | “From”: al-Mulk → “To” follows | «ከ»፦ አል-ሙልክ → «እስከ» ይከተላል |
| 0:30–0:37 | «إلى»: «الآية 5» | “To”: “Ayah 5” | «እስከ»፦ «አንቀጽ 5» |
| 0:37–0:45 | النطاق ×3 • الآية ×2 | Range ×3 • each ayah ×2 | ክልሉ ×3 • እያንዳንዱ አንቀጽ ×2 |
| 0:45–0:53 | السكتة 1.5× بقدر الآية | Pause 1.5× the ayah | ዝምታ 1.5× የአንቀጹ ርዝመት |
| 0:53–1:00 | «ابدأ جلسة التحفيظ» | “Start memorization session” | «የሐፍዝ ክፍለ ጊዜ ጀምር» |
| 1:00–1:06 | غدًا: استمع ثم ردّد | Tomorrow: listen, then repeat | ነገ፦ ያዳምጡ፣ ከዚያ ይድገሙ |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P3 (Medium): a reversed or empty range was accepted — fixed (PR #24, merged): the ends stay in order and «ابدأ» is disabled with a message.
- QTL-P30 (Low): tahfeez ignores the reciter chosen in the reader; it always starts at مشاري العفاسي.
- QTL-P5 (Low): «تكرار الآية الواحدة» «بدون» behaves the same as 1.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The page title is «التحفيظ» (mushaf_section_tahfeez); the menu row is «التحفيظ الصوتي».
- Choosing a «من» surah moves «إلى» to the same surah but keeps its ayah (7), so the video then picks «الآية 5».
- Friday check (new, not in FIX_PLAN): picking a «من» surah shorter than the «إلى» ayah (e.g. الإخلاص with «الآية 7») leaves the range invalid; the box shows the last ayah but «ابدأ» is disabled with «نهاية المقطع قبل بدايته…». Re-check after any fix to _onSurahFromChanged.

Code: lib/screens/tahfeez_session_setup_screen.dart (defaults :24-32, _onSurahFromChanged :49-56, _onAyahFromChanged/_onAyahToChanged :70-84, tahfeezRangeIsValid :283-296, resume banner :117-131, steppers :152-156, start :91-104, _Stepper :221-247, _DoubleStepper :249-275); lib/services/quran_audio/everyayah_provider.dart (reciters :36-58); lib/screens/mushaf_semantic_reader_screen.dart (menu row tahfeez_audio_action :1536-1541).
