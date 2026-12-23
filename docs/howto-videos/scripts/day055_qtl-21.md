# Day 55 · QTL-21 · سجّل ما حفظت / Mark pages memorized

Amharic title: የሐፈዙትን ገጾች ይመዝግቡ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** حفظت صفحة؟ سجّلها لتدخل جدول مراجعتك.
- **English:** Memorized a page? Mark it so it joins your review schedule.
- **Amharic (needs native check):** ገጽ ሐፈዙ? ወደ ክለሳ መርሐ ግብርዎ እንዲገባ ይመዝግቡት።

## Before recording

- Mushaf home in Arabic. Record on a day with no new memorization yet: once a page is marked today (day 54's «احفظ هذه الصفحة» counts), «جلسة اليوم» replaces «تصفّح القرآن» with a ✓ (HFZ-P20).
- Page 1 not memorized (un-mark it on this screen with ✎ → «إلغاء التسجيل» before recording). Page 42 may be memorized from day 54; it sits in a closed juzʼ.
- The al-Fatiha certificate not earned yet, or no celebration shows at 36 s; then cut «فتأتيك تهنئة… «إغلاق»».
- Afterwards page 1 stays memorized (station 1); later hifz videos can use it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | حفظت صفحة؟ سجّلها لتدخل جدول مراجعتك. | Memorized a page? Mark it so it joins your review schedule. |
| 0:06–0:13 | من «كل الأقسام» افتح «جلسة اليوم»، واضغط «تصفّح القرآن» في بطاقة «الحفظ الجديد». | From “All sections”, open “Today's session” and press “Browse the Quran” on the “New memorization” card. |
| 0:13–0:21 | تفتح «القرآن»: في الأعلى كم صفحة من 604 ضمن حفظك، ثم الأجزاء، والجزء الأول مفتوح. | “Quran” opens: at the top, how many of 604 pages you've memorized, then the juzʼ list with juzʼ one open. |
| 0:21–0:28 | لكل صفحة سطر: «صفحة 1» ومن أيّ سورة وآية تبدأ، وزر «حفظتها». | Each page has a row: “Page 1”, the surah and ayah it starts at, and a “Memorized” button. |
| 0:28–0:36 | اضغط «حفظتها» على الصفحة الأولى: «بارك الله فيك — صفحة 1 ضمن المراجعة الآن». | Press “Memorized” on page one: “May Allah bless you — page 1 is now in review”. |
| 0:36–0:43 | وبها تمّت سورة الفاتحة، فتأتيك تهنئة. اضغط «إغلاق»، فيصير السطر «سبق · محطة 1». | That completes al-Fatiha, so a celebration comes. Press “Close”; the row now reads “Sabaq · station 1”. |
| 0:43–0:51 | سجّلتها خطأً؟ اضغط القلم بجانبها: «تعديل: إلغاء تسجيل هذه الصفحة؟» ويحذّرك أن سجل مراجعتها سيُحذف. | Marked by mistake? Press the pencil beside it: “Edit: un-mark this page?” warns that its review history will be deleted. |
| 0:51–0:56 | «تراجع» يبقيها، و«إلغاء التسجيل» يمحوها. نختار «تراجع». | “Undo” keeps it; “Un-mark” removes it. We choose “Undo”. |
| 0:56–1:02 | غدًا: القاعدة النورانية. | Tomorrow: the Noorani Qaida. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:05 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:06 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.8 s |  |
| 4 | 0:07 | Side menu › search | search box | type `جلسة` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:09 | Side menu › search | result «جلسة اليوم» | click | text: جلسة اليوم | 1.5 s | Menu closes; «جلسة اليوم» opens. |
| 6 | 0:11 | Today's session «جلسة اليوم» | button «تصفّح القرآن» on «الحفظ الجديد» | click | text: تصفّح القرآن | 2.0 s |  |
| 7 | 0:13 | Quran «القرآن» | line «n من 604 صفحة ضمن الحفظ» | hover | text: صفحة ضمن الحفظ | 4.0 s |  |
| 8 | 0:21 | Quran | row «صفحة 1» «من سورة الفاتحة آية 1» | hover | text: من سورة الفاتحة آية 1 | 7.0 s |  |
| 9 | 0:28 | Quran | button «حفظتها» on page 1 (first one) | click | text: حفظتها | 2.0 s |  |
| 10 | 0:30 | Quran | snackbar «بارك الله فيك — صفحة 1 ضمن المراجعة الآن» | wait_for | text: بارك الله فيك | 6.0 s | Celebration may open on top. |
| 11 | 0:36 | Celebration | button «إغلاق» | click | text: إغلاق | 3.0 s | Skip if no celebration came. |
| 12 | 0:39 | Quran | row «صفحة 1» now ✓ «سبق · محطة 1» | hover | text: سبق | 4.0 s | Check the exact label in the dry run. |
| 13 | 0:43 | Quran | ✎ «تعديل» on the page 1 row | click | name: تعديل | 3.0 s | Page 1 is the only memorized row in the open juzʼ, so the first «تعديل» is its pencil. |
| 14 | 0:46 | Un-mark dialog | title «تعديل: إلغاء تسجيل هذه الصفحة؟» | wait_for | text: إلغاء تسجيل هذه الصفحة | 5.0 s |  |
| 15 | 0:51 | Un-mark dialog | button «إلغاء التسجيل» | hover | text: إلغاء التسجيل | 2.0 s |  |
| 16 | 0:53 | Un-mark dialog | button «تراجع» | click | text: تراجع | 9.0 s | Dialog closes; page 1 stays memorized. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | سجّل ما حفظت | Mark what you memorized | የሐፈዙትን ይመዝግቡ |
| 0:06–0:13 | «جلسة اليوم» ← «تصفّح القرآن» | “Today's session” → “Browse the Quran” | «የዛሬ ክፍለ ጊዜ» → «ቁርኣንን አስስ» |
| 0:13–0:21 | «n من 604 صفحة ضمن الحفظ» | “n of 604 pages memorized” | «ከ604 ገጾች n በሐፍዝ ውስጥ» |
| 0:21–0:28 | «صفحة 1» • «حفظتها» | “Page 1” • “Memorized” | «ገጽ 1» • «ሐፍዤዋለሁ» |
| 0:28–0:36 | «صفحة 1 ضمن المراجعة الآن» | “Page 1 is now in review” | «ገጽ 1 አሁን በክለሳ ውስጥ ነው» |
| 0:36–0:43 | تهنئة ← «سبق · محطة 1» | Celebration → “Sabaq · station 1” | ደስታ → «ሰበቅ · ጣቢያ 1» |
| 0:43–0:51 | ✎ ← «إلغاء تسجيل هذه الصفحة؟» | ✎ → “Un-mark this page?” | ✎ → «የዚህ ገጽ ምዝገባ ይሰረዝ?» |
| 0:51–0:56 | «تراجع» يبقيها | “Undo” keeps it | «ተመለስ» ያስቀምጠዋል |
| 0:56–1:02 | غدًا: القاعدة النورانية | Tomorrow: the Noorani Qaida | ነገ፦ አል-ቃዒደቱ ኑራኒያ |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P29 (Low): rows don't open the page, and the pencil (tooltip «تعديل») actually un-marks.
- HFZ-P20 (Low): once a step is done, «جلسة اليوم» drops its button, so record before any page is marked today.
- HFZ-P1 (High): pages marked here and the surah ticks in «الحفظ» were separate records — fixed in draft PR #25.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The row title is «صفحة 1» with the subtitle «من سورة الفاتحة آية 1» (qb_from_surah).
- Page 1 is used because it completes al-Fatiha, so the celebration can be shown.
- The «رحلتي» → «تكليف اليوم» card with «كررتها» needs a journey plan; not shown here.
- Friday check: with draft PR #25 merged, a page marked here also ticks its surah in «الحفظ» and counts as today's check-in; re-check the snackbar and status label, and HFZ-P20's button after a day-54 memorize.

Code: lib/screens/quran_browse_screen.dart (_load :50-70, _markMemorized :78-94, _confirmReset :96-113, progress qb_progress :230-232, juzʼ ExpansionTile :233-258, _pageRow :264-295, _statusLabel :303-312); lib/screens/daily_session_screen.dart (_openBrowse :69-72, «الحفظ الجديد» card :129-136, done step :213-216); lib/widgets/celebration_overlay.dart (onboarding_close :134).
