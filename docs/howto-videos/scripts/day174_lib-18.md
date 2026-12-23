# Day 174 · LIB-18 · الاستماع إلى الكتاب / Listen to the book

Amharic title: መጽሐፉን ማዳመጥ (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تعبت عيناك؟ دع التطبيق يقرأ لك الكتاب بصوت عربي.
- **English:** Tired eyes? Let the app read the book to you in an Arabic voice.
- **Amharic (needs native check):** ዓይኖችዎ ደክመዋል? መተግበሪያው መጽሐፉን በዐረብኛ ድምፅ ያንብብልዎ።

## Before recording

- Start in the reader of the day-160 book, opened as library › «الأقسام» › «العقيدة» › first book › «بدء القراءة», so four Esc presses lead back to the library home. Internet on: the library catalogue, book pages and online search come from turath.io.
- Reader on page 12 (listening starts at the last page read).
- The voice is ready on this PC: on a lite install open «استماع» once before recording and download the voice pack («كريم (عربي أردني)»), then close the sheet. Sound on, recorder capturing system audio.
- Speed at «1.0x» before recording; leave it at «1.0x» afterwards (the app saves the speed).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تعبت عيناك؟ دع التطبيق يقرأ لك الكتاب بصوت عربي. | Tired eyes? Let the app read the book to you in an Arabic voice. |
| 0:06–0:13 | في القارئ اضغط أيقونة السمّاعة «استماع» في الأعلى. | In the reader, press the headphones icon, “Listen”, at the top. |
| 0:13–0:20 | أول مرة على النسخة الخفيفة، يعرض عليك تحميل الصوت مرة واحدة. حمّله ثم عد. | The first time on the lite version, it offers a one-time voice download. Download it, then come back. |
| 0:20–0:28 | تظهر ورقة الاستماع: «جاري تجهيز الصوت…»، ثم نص الفقرة التي تُقرأ الآن، وتقدير للوقت الباقي. | The listening sheet appears: “Preparing the audio…”, then the paragraph being read and an estimate of the time left. |
| 0:28–0:35 | الزرّ الكبير في الوسط يوقف القراءة ويكملها. | The big button in the middle pauses and resumes. |
| 0:35–0:44 | وبجانبه: «الفقرة التالية» و«الفقرة السابقة»، والرجوع أو التقدّم عشر ثوانٍ، وزرّ لإعادة الفقرة. | Beside it: Next paragraph and Previous paragraph, back or forward ten seconds, and a button to replay the paragraph. |
| 0:44–0:52 | واختر السرعة من الشرائح: من «0.75x» إلى «1.5x». ويحفظ التطبيق اختيارك. | Choose the speed from the chips, 0.75x to 1.5x. The app keeps your choice. |
| 0:52–1:00 | يبدأ الاستماع من الصفحة التي تقرؤها، والصوت يُولَّد على جهازك نفسه. | Listening starts at the page you're reading, and the voice is made on your own device. |
| 1:00–1:06 | غدًا: إعدادات القارئ الصوتي. | Tomorrow: the audio reader's settings. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Reader, page 12 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Reader | headphones icon «استماع» (second from the left in the app bar) | hover | name: استماع | 2.0 s |  |
| 3 | 0:10 | Reader | headphones icon «استماع» | click | name: استماع | 1.0 s | Click late in the segment so the sheet opens as the narration reaches it. |
| 4 | 0:11.5 | Audio sheet (title = book name) | «جاري تجهيز الصوت…» | wait_for | text: جاري تجهيز الصوت | 8.0 s | May pass quickly once paragraphs are cached; the voice then starts reading. |
| 5 | 0:21 | Audio sheet | paragraph text box | hover | fraction: [0.5, 0.74] | 3.5 s |  |
| 6 | 0:25 | Audio sheet | estimate «~N دقيقة متبقّية» (or «أقل من دقيقة…») | hover | text: متبقّية | 3.0 s |  |
| 7 | 0:29 | Audio sheet | big ⏸ in the middle | click | offset_from_bottom_center_px: [-26, -48] | 2.5 s | No tooltip (LIB-P8): bottom-centre offset, calibrate in the dry run. |
| 8 | 0:32 | Audio sheet (paused) | big ▶ | click | offset_from_bottom_center_px: [-26, -48] | 3.5 s | No tooltip (LIB-P8): bottom-centre offset, calibrate in the dry run. |
| 9 | 0:36 | Audio sheet | ⏭ «الفقرة التالية» | click | name: الفقرة التالية | 2.5 s |  |
| 10 | 0:39 | Audio sheet | ⏮ «الفقرة السابقة» | click | name: الفقرة السابقة | 2.0 s |  |
| 11 | 0:41.5 | Audio sheet | ⟲10 (back ten seconds) | click | offset_from_bottom_center_px: [78, -48] | 1.5 s | No tooltip (LIB-P8): bottom-centre offset, calibrate in the dry run. |
| 12 | 0:43 | Audio sheet | ↻ replay paragraph | click | offset_from_bottom_center_px: [26, -48] | 1.5 s | No tooltip (LIB-P8): bottom-centre offset, calibrate in the dry run. |
| 13 | 0:45 | Audio sheet | speed chip «1.25x» | click | text: 1.25x | 3.5 s |  |
| 14 | 0:49 | Audio sheet | speed chip «1.0x» | click | text: 1.0x | 3.0 s |  |
| 15 | 0:53 | Audio sheet | (reading continues) | wait |  | 7.0 s |  |
| 16 | 1:01 | Audio sheet | dim area above the sheet (closes it and stops the voice) | click | fraction: [0.5, 0.2] | 4.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | التطبيق يقرأ لك الكتاب | The app reads the book to you | መተግበሪያው መጽሐፉን ያነብልዎታል |
| 0:06–0:13 | السمّاعة «استماع» | Headphones “Listen” | የጆሮ ማዳመጫ «አዳምጥ» |
| 0:13–0:20 | النسخة الخفيفة: حمّل الصوت مرة | Lite version: download the voice once | ቀላል ስሪት፦ ድምፁን አንድ ጊዜ ያውርዱ |
| 0:20–0:28 | نص الفقرة • الوقت الباقي | Paragraph text • time left | የአንቀጹ ጽሑፍ • የቀረው ጊዜ |
| 0:28–0:35 | ⏸ / ▶ في الوسط | ⏸ / ▶ in the middle | ⏸ / ▶ በመሃል |
| 0:35–0:44 | ⏭ ⏮ • ١٠ ثوانٍ • إعادة الفقرة | ⏭ ⏮ • 10 s • replay paragraph | ⏭ ⏮ • 10 ሰ • አንቀጹን ድገም |
| 0:44–0:52 | السرعة: 0.75x … 1.5x | Speed: 0.75x … 1.5x | ፍጥነት፦ 0.75x … 1.5x |
| 0:52–1:00 | من صفحتك • الصوت على جهازك | From your page • voice on your device | ከገጽዎ • ድምፁ በመሣሪያዎ ላይ |
| 1:00–1:06 | غدًا: إعدادات القارئ الصوتي | Tomorrow: audio reader settings | ነገ፦ የድምፅ አንባቢ ቅንብሮች |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P13 (Medium): on Windows, if onnxruntime.dll is missing the voice reads without diacritics and says nothing.
- LIB-P8 (Low): ⟲10, ⟳10, replay and ✕ have no tooltip; found by position.
- LIB-P20 (Improvement): the page under the sheet doesn't follow the voice, and the spoken paragraph isn't marked in the text.

## Windows vs Android

Same on both: the voice runs on the device (sherpa-onnx). Check speed and diacritics on the Lenovo.

## Changed from the syllabus after checking the code

- Friday check: open draft PR #14 changes this sheet (voice button «الصوت» in the header, voice list, smoother joins between lines, paragraphs and pages). Scripted WITH #14; once it merges, re-check the header icon order and positions on the Lenovo. If #14 is not merged by recording day, drop the «الصوت» lines.
- With #14 the reader opens the sheet with the voice chosen last (default «كريم (عربي أردني)»); the voice menu itself is shown tomorrow.
- Speed chips read «0.75x», «1.0x», «1.25x», «1.5x»; the speed is saved (audio_reader_speed).
- Friday check: LIB-P13 (Medium) may add a one-line notice when the diacritiser is missing; re-check the sheet body.

Code: lib/screens/turath_reader_screen.dart (headphones tooltip bv_listen → AudioReaderView.open with TurathTextSource; #14 drops the fixed voiceId); lib/widgets/audio_reader_view.dart on master f337aeb and PR #14 head b6b2b2b (open → pack download sheet, _buildBody loading_audio / paragraph / ar_finished / ar_gen_failed, _buildRemainingTimeLabel ar_minutes_left / ar_less_minute, _buildSpeedRow, _buildControlsRow ar_prev_para / ar_next_para / TalibPlayButton); lib/services/tts/audio_reader_controller.dart (start at lastReadUnit, speed pref); lib/services/tts/text_sources/turath_text_source.dart.
