# Day 101 · HFZ-6 · اقرأ وسمّع وأتمّ الصفحة / Read, recite from memory, finish

Amharic title: ያንብቡ፣ በቃል ይበሉ፣ ገጹን ይጨርሱ (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اقرأ نظرًا، ثم سمّع غيبًا، ثم سلّم الصفحة للمراجعة.
- **English:** Read it looking, recite it from memory, then hand the page to review.
- **Amharic (needs native check):** እያዩ ያንብቡ፣ በቃል ይበሉ፣ ከዚያ ገጹን ለክለሳ ያስረክቡ።

## Before recording

- Build with draft PR #25 (which includes PR #14) until both are merged: these days show «الحفظ» with one memorization record. Base data for days 96-103: in «الحفظ» tick the 22 short surahs «الضحى» … «الناس» and choose «حفظ قديم» in each dialog (their pages join review as established old hifz).
- Mushaf home on page 562 (start of «الملك»): Ctrl+G, type 562, Enter. Page 562 must not be in review yet: if the session shows «محفوظة — في جدول المراجعة», un-mark it in «كل ما حفظته» (edit icon → «إلغاء التسجيل»). Its counts must be 0 today (they are kept per day): film on a day the page was not opened, or the ring will not read «٠/٩».
- Open «حفظ الصفحة · صفحة ٥٦٢» as in day 100. No ayah marked weak (long-press a red-marked ayah to clear it). Hide level on «أول كلمة».
- Sound on: tapping an ayah plays it. Reset after the take: un-mark page 562 in «كل ما حفظته» and clear the weak mark.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اقرأ نظرًا، ثم سمّع غيبًا، ثم سلّم الصفحة للمراجعة. | Read it looking, recite it from memory, then hand the page to review. |
| 0:06–0:13 | انزل إلى «اقرأ ٣ مرات نظرًا»: نص الصفحة بالتشكيل. اقرأه بصوت مسموع. | Scroll to “Read 3 times looking”: the page's text with vowel marks. Read it aloud. |
| 0:13–0:21 | المس آية لتسمعها وحدها، واضغط عليها مطوّلًا لتعليمها ضعيفة، فيظهر خط أحمر بجانبها. | Tap an ayah to hear it alone, and long-press it to mark it weak: a red line appears beside it. |
| 0:21–0:27 | بعد كل قراءة اضغط «قرأتها». تمتلئ نقطة، وبعد ثلاث تكتمل البطاقة. | After each reading press “I read it”. A dot fills, and after three the card is done. |
| 0:27–0:35 | ثم «كرّر ٣ مرات غيبًا»، واختر ما يبقى ظاهرًا: «أول كلمة» أو «أوائل الحروف» أو «مخفية كلها». | Then “Repeat 3 times from memory”, and choose what stays visible: first word, first letters, or all hidden. |
| 0:35–0:42 | إن توقفت فالمس الآية، فتظهر لك كلمة بعد كلمة. | If you get stuck, tap the ayah, and it shows you one word after another. |
| 0:42–0:48 | بعد التسميع اضغط «سمّعتها»، فيزيد العدد ويختفي النص من جديد. | After reciting press “I recited it”; the count goes up and the text hides again. |
| 0:48–0:56 | وزر «حفظتُ هذه الصفحة» يعمل في أي وقت. فتدخل الصفحة المراجعة، وأول مراجعة غدًا. | The “I memorized this page” button works at any time. The page enters review, first review tomorrow. |
| 0:56–1:01 | اضغط «الحمد لله»، فيصير الزر «محفوظة — في جدول المراجعة»، ويُسجَّل يومك. | Press “Al-hamdu lillah”; the button reads “Memorized — in the review schedule”, and your day is logged. |
| 1:01–1:06 | غدًا: كل ما حفظته في قائمة واحدة. | Tomorrow: everything you memorized in one list. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Memorize «حفظ الصفحة · صفحة ٥٦٢» | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Memorize | list | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 2.0 s | Stop with the title «اقرأ ٣ مرات نظرًا» near the top and ayat 1-3 visible. |
| 3 | 0:13 | Memorize › card 2 | ayah 1 row «… ﴿١﴾» | click | text: ﴿١﴾ | 3.5 s | Ayah 1 plays alone, highlighted gold. |
| 4 | 0:16.5 | Memorize › card 2 | ayah 1 row (tap again to stop) | click | text: ﴿١﴾ | 1.0 s |  |
| 5 | 0:18 | Memorize › card 2 | ayah 2 row «… ﴿٢﴾» | long_press 1.0 | text: ﴿٢﴾ | 2.5 s | Snackbar «عُلِّمت آية ضعيفة»; red line on its right edge. |
| 6 | 0:21.5 | Memorize › card 2 | button «قرأتها (المرة ١)» | click | text: قرأتها (المرة ١) | 2.0 s |  |
| 7 | 0:24 | Memorize › card 2 | button «قرأتها (المرة ٢)» | click | text: قرأتها (المرة ٢) | 1.5 s |  |
| 8 | 0:25.5 | Memorize › card 2 | button «قرأتها (المرة ٣)» | click | text: قرأتها (المرة ٣) | 1.5 s | Button greys out; card icon turns into a check. |
| 9 | 0:27.5 | Memorize | list | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 2.0 s | Stop with «كرّر ٣ مرات غيبًا», its three chips and ayat 1-2 visible. |
| 10 | 0:30 | Memorize › card 3 | chip «أوائل الحروف» | click | text: أوائل الحروف | 2.5 s |  |
| 11 | 0:35.5 | Memorize › card 3 | ayah 1 row in card 3 | click | fraction: [0.5, 0.42] | 2.0 s | One word uncovers. Measure the row in the dry run (the «﴿١﴾» text also matches card 2). |
| 12 | 0:38 | Memorize › card 3 | ayah 1 row in card 3 | click | fraction: [0.5, 0.42] | 3.5 s | A second word uncovers. |
| 13 | 0:42.5 | Memorize › card 3 | button «سمّعتها (المرة ١)» | click | text: سمّعتها (المرة ١) | 4.5 s | Count +1; uncovered words hide again. |
| 14 | 0:48 | Memorize | brown button «حفظتُ هذه الصفحة» | click | text: حفظتُ هذه الصفحة | 4.0 s | Dialog «بارك الله في حفظك» / «أُضيفت الصفحة لجدول المراجعة — أول مراجعة غدًا.» |
| 15 | 0:56 | Memorize › dialog | button «الحمد لله» | click | text: الحمد لله | 2.0 s |  |
| 16 | 0:58 | Memorize | disabled button «محفوظة — في جدول المراجعة» | hover | text: محفوظة — في جدول المراجعة | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اقرأ • سمّع • أتمّ | Read • recite • finish | ያንብቡ • በቃል • ይጨርሱ |
| 0:06–0:13 | «اقرأ ٣ مرات نظرًا» | “Read 3 times looking” | «3 ጊዜ እያዩ ያንብቡ» |
| 0:13–0:21 | لمسة = اسمعها • مطوّلًا = ضعيفة | Tap = hear it • long-press = weak | መንካት = ይስሙት • ረጅም = ደካማ |
| 0:21–0:27 | «قرأتها (المرة ١)» | “I read it (time 1)” | «አነበብኩት (1ኛ ጊዜ)» |
| 0:27–0:35 | أول كلمة • أوائل الحروف • مخفية كلها | First word • first letters • all hidden | የመጀመሪያ ቃል • የመጀመሪያ ፊደላት • ሁሉም የተደበቀ |
| 0:35–0:42 | المس الآية: كلمة كلمة | Tap the ayah: word by word | አያውን ይንኩ፦ ቃል በቃል |
| 0:42–0:48 | «سمّعتها» يخفي النص ثانية | “I recited it” hides the text again | «በቃል አልኩት» ጽሑፉን እንደገና ይደብቃል |
| 0:48–0:56 | «حفظتُ هذه الصفحة» متى شئت | “I memorized this page” any time | «ይህን ገጽ ሸመደድኩ» በማንኛውም ጊዜ |
| 0:56–1:01 | «محفوظة — في جدول المراجعة» | “Memorized — in the review schedule” | «ተሸምድዷል — በክለሳ ፕሮግራም» |
| 1:01–1:06 | غدًا: كل ما حفظته | Tomorrow: all you memorized | ነገ፦ የሸመደዱት ሁሉ |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P18 (Low): finishing a page never checks for a certificate; milestones need every page at the top station anyway.

## Windows vs Android

Long-press is a press-and-hold with the mouse on Windows and with a finger on the phone; the vibration is Android only.

## Changed from the syllabus after checking the code

- Draft PR #14: in card 2 a tap plays one ayah and a long-press marks it weak (red line, «عُلِّمت آية ضعيفة» / «أُزيلت العلامة»); hint «المس آية لتسمعها وحدها، واضغط مطوّلًا لتعليمها ضعيفة».
- Draft PR #14: card 3 has three hide levels «أول كلمة» / «أوائل الحروف» / «مخفية كلها», and a tap uncovers one word at a time instead of the whole ayah; hint «النص مخفي — المس الآية لتظهر كلمة كلمة…».
- Draft PR #25: finishing the page also counts as today's «سجّلت اليوم» in «الحفظ».
- Friday check: PR #14 and #25 open — re-check the hide chips, the word-by-word reveal and the finish dialog in the merged build.

Code: PR #25 head d304112 (on #14): lib/screens/page_hifz_session_screen.dart (_listenOne, _toggleWeak hz3_weak_marked / cleared, _revealMore, _bump, _finish → MemorizationRepository.markMemorized, hz3_read_title / hint / action, hz3_tap_to_hear, hz3_recite_title / hint2 / action, hz3_hide_*, hz3_finish, hz3_advisory, hz3_done_title / body / ok, hz3_memorized_already, _PageText); lib/services/hifz/hifz_cue.dart; lib/repositories/memorization_repository.dart (_checkIn on markMemorized).
