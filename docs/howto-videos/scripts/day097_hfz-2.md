# Day 97 · HFZ-2 · علّم سورك وسجّل يومك / Tick your surahs and log today

Amharic title: ሱራዎችዎን ምልክት ያድርጉና ዛሬን ይመዝግቡ (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** علامة على السورة التي حفظتها، وضغطة تسجّل يومك.
- **English:** A tick for each surah you know, and one press to log your day.
- **Amharic (needs native check):** ለሚያውቁት ሱራ ምልክት፣ ቀንዎን ለመመዝገብ አንድ ጫና።

## Before recording

- Build with draft PR #25 (which includes PR #14) until both are merged: these days show «الحفظ» with one memorization record. Base data for days 96-103: in «الحفظ» tick the 22 short surahs «الضحى» … «الناس» and choose «حفظ قديم» in each dialog (their pages join review as established old hifz).
- «الملك» not ticked and none of its pages in review. Today not logged yet, and no review or 3×3 page done today (with PR #25 those also log the day).
- Open «الحفظ» before recording (Side menu search «حفظي»).
- Reset after the take: today's row in hifz_daily_log (or film on a new day).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | علامة على السورة التي حفظتها، وضغطة تسجّل يومك. | A tick for each surah you know, and one press to log your day. |
| 0:06–0:13 | انزل إلى «السور»، واكتب في البحث «الملك». | Scroll down to “Surahs”, and type “Al-Mulk” in the search box. |
| 0:13–0:21 | اضغط السورة لتعليمها. يسألك التطبيق: أتضيف صفحاتها إلى المراجعة؟ | Click the surah to tick it. The app asks: add its pages to your review? |
| 0:21–0:30 | «حفظ جديد» تبدأ مراجعته غدًا، و«حفظ قديم» يدخل الدورة الشهرية، و«ليس الآن» يكتفي بالعلامة. | “New hifz” starts its reviews tomorrow, “Old hifz” joins the monthly cycle, and “Not now” keeps just the tick. |
| 0:30–0:37 | اخترنا «ليس الآن». تتحرك الحلقة والحزمة، ويظهر تذكير بالصفحات التي لم تُضف. | We chose “Not now”. The ring and bundle move, and a reminder shows the pages not yet added. |
| 0:37–0:43 | منه تضيفها كلها بزر «أضفها كحفظ قديم». واضغط السورة ثانية لإزالة العلامة. | From it you can add them all with “Add them as old hifz”. Click the surah again to untick it. |
| 0:43–0:52 | ثم في الأعلى اضغط «سجّلت اليوم — حفظت أو راجعت». يصير الزر «تم تسجيل اليوم»، وتزيد الشعلة يومًا. | Then at the top press “Logged today — memorized or reviewed”. It becomes “Today logged” and the flame grows a day. |
| 0:52–1:00 | والمراجعة وحفظ صفحة كاملة يسجّلان يومك أيضًا من غير ضغط. | Reviewing, or memorizing a whole page, also logs your day without a press. |
| 1:00–1:06 | غدًا: اختر خطة الحفظ. | Tomorrow: choose a memorization plan. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Memorization «حفظ القرآن» | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Memorization | list | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 2.0 s | Stop when «السور (اضغط لتعليم ما حفظته)» and the search box are near the top. |
| 3 | 0:08.5 | Memorization | search box «ابحث عن سورة...» | click | text: ابحث عن سورة | 0.5 s |  |
| 4 | 0:09.5 | Memorization | search box | type `الملك` | focused:  | 3.0 s | List narrows to «67. الملك» («30 آية»). |
| 5 | 0:13.5 | Memorization | row «67. الملك» | click | text: 67. الملك | 3.0 s | Dialog «أضف صفحاتها إلى المراجعة؟» with «ليس الآن», «حفظ قديم», «حفظ جديد». |
| 6 | 0:17 | Memorization › dialog | dialog body «… صفحة من هذه السورة ليست في المراجعة بعد…» | hover | text: ليست في المراجعة بعد | 4.0 s |  |
| 7 | 0:22 | Memorization › dialog | buttons «حفظ جديد» then «حفظ قديم» | hover | text: حفظ قديم | 5.0 s | Move the mouse from «حفظ جديد» to «حفظ قديم». |
| 8 | 0:27.5 | Memorization › dialog | button «ليس الآن» | click | text: ليس الآن | 2.5 s | Row ticked; ring, count and juzʼ 29 bundle update. |
| 9 | 0:31 | Memorization | search box (clear it) | key `Ctrl+A` |  | 0.3 s | Focus is still in the search box; if not, click it first. |
| 10 | 0:31.5 | Memorization | search box | key `Backspace` |  | 1.0 s |  |
| 11 | 0:35 | Memorization | reminder card «… صفحة من السور التي علّمتها ليست في المراجعة بعد» | hover | text: صفحة من السور التي علّمتها | 2.0 s | The card sits just above the «سجّلت اليوم» button; scroll up one click first if it is out of view. |
| 12 | 0:37.5 | Memorization | button «أضفها كحفظ قديم» | hover | text: أضفها كحفظ قديم | 2.5 s | Hover only. |
| 13 | 0:40.5 | Memorization | search box, type «الملك» again and click the row | type `الملك` | text: ابحث عن سورة | 1.0 s | If the box is off screen, skip this and the next step and narrate only; unticking «الملك» (no pages in review) asks nothing and the reminder goes. |
| 14 | 0:42 | Memorization | row «67. الملك» | click | text: 67. الملك | 1.0 s |  |
| 15 | 0:43.5 | Memorization | button «سجّلت اليوم — حفظت أو راجعت» | click | text: سجّلت اليوم | 3.0 s | Snackbar «بارك الله فيك — تم تسجيل اليوم»; button turns into a disabled «تم تسجيل اليوم ✓». |
| 16 | 0:52 | Memorization | (hold) | wait |  | 14.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | علّم سورك • سجّل يومك | Tick surahs • log your day | ሱራዎችን ምልክት • ቀንዎን ይመዝግቡ |
| 0:06–0:13 | البحث: «الملك» | Search: “Al-Mulk” | ፍለጋ፦ «አል-ሙልክ» |
| 0:13–0:21 | «أضف صفحاتها إلى المراجعة؟» | “Add its pages to your review?” | «ገጾቹን ወደ ክለሳዎ ይጨምሩ?» |
| 0:21–0:30 | جديد • قديم • ليس الآن | New • old • not now | አዲስ • የቆየ • አሁን አይደለም |
| 0:30–0:37 | الحلقة تتحرك • تذكير بالصفحات | Ring moves • pages reminder | ቀለበቱ ይንቀሳቀሳል • የገጾች ማስታወሻ |
| 0:37–0:43 | «أضفها كحفظ قديم» • إزالة العلامة | “Add as old hifz” • untick | «እንደ የቆየ ሂፍዝ ያክሉ» • ምልክት ማንሳት |
| 0:43–0:52 | «تم تسجيل اليوم ✓» • الشعلة +١ | “Today logged ✓” • flame +1 | «ዛሬ ተመዝግቧል ✓» • ነበልባል +1 |
| 0:52–1:00 | المراجعة تسجّل يومك أيضًا | Reviews log your day too | ክለሳም ቀንዎን ይመዘግባል |
| 1:00–1:06 | غدًا: خطة الحفظ | Tomorrow: a hifz plan | ነገ፦ የሂፍዝ ዕቅድ |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P1 (High): a tick never reached review, رحلتي, the quiz or certificates — fixed in draft PR #25 (the tick offers to add the pages).
- HFZ-P14 (Low): the «حفظ القرآن 📖» reminder scheduled by logging is Android-only; on Windows nothing is scheduled.
- HFZ-P23 (Low): the surah search is exact Arabic only (no number search, no letter normalising).
- HFZ-P13 (Medium): surah names stay Arabic in an English UI.

## Windows vs Android

Logging today also schedules a memorization reminder on Android only (HFZ-P14).

## Changed from the syllabus after checking the code

- Draft PR #25: ticking a surah opens «أضف صفحاتها إلى المراجعة؟» with «ليس الآن» / «حفظ قديم» / «حفظ جديد»; «ليس الآن» leaves the reminder card «… صفحة من السور التي علّمتها ليست في المراجعة بعد» with «أضفها كحفظ قديم».
- Draft PR #25: unticking a surah whose pages are all in review asks «إزالة السورة من المراجعة؟» first (not shown: «الملك» has no pages in review here).
- Draft PR #25: a review or a finished 3×3 page also logs the day.
- Friday check: PR #25 open — re-check the dialog wording, the reminder card and the order of the three dialog buttons in the merged build.

Code: PR #25 head d304112: lib/screens/hifz_screen.dart (_toggleSurah, _askAddPages hz1_add_title / hz1_add_body / hz1_not_now / hz1_old / hz1_new, _pendingOldPages card hz1_pending + hz1_add_old, _checkIn hz_check_in / hz_checked_today / hz_checked_snack, hz_surahs_header, hz_search_surah, hz_ayat_count); lib/repositories/hifz_repository.dart (pagesToAddForSurah: shared pages only when every surah on them is memorized; addPagesToReview); lib/repositories/memorization_repository.dart (_checkIn on review and memorize).
