# Day 220 · STR-11 · رأس الرئيسية وبطاقة القرآن / Home header and Quran card

Amharic title: የመነሻው ራስጌና የቁርኣን ካርድ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أعلى الرئيسية أربعة مداخل: القائمة، وشرح التطبيق، وملفك، والقرآن الكريم.
- **English:** The top of Home has four ways in: the menu, the app tour, your profile, and the Noble Quran.
- **Amharic (needs native check):** የመነሻው አናት አራት መግቢያዎች አሉት፦ ምናሌው፣ የመተግበሪያ ማብራሪያ፣ መገለጫዎ፣ እና ቅዱስ ቁርኣን።

## Before recording

- Tabbed layout, app open on the Home tab, Arabic. Profile with no name set shows «طالب العلم»; with a name, the greeting shows it.
- Dry run: check the fallback positions of ☰, the avatar and ? in the header row.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | أعلى الرئيسية أربعة مداخل: القائمة، وشرح التطبيق، وملفك، والقرآن الكريم. | The top of Home has four ways in: the menu, the app tour, your profile, and the Noble Quran. |
| 0:07–0:13 | التحية: «مرحباً» واسمك، وتحتها جملة تشجيع. | The greeting: “Welcome” and your name, with a line of encouragement under it. |
| 0:13–0:19 | زر القائمة ☰ يفتح كل الأقسام. أغلقها. | The ☰ button opens all sections. Close it. |
| 0:19–0:28 | وعلامة الاستفهام «شرح استخدام التطبيق» تعيد شرائح التعريف. اضغط «التالي» لتتصفّحها، و«تخطي» للخروج. | The question mark, “How to use the app”, replays the intro slides. Tap “Next” to browse, and “Skip” to leave. |
| 0:28–0:36 | الدائرة التي فيها أول حرف من اسمك تفتح ملفك وإعداداتك. ارجع. | The circle with your name's first letter opens your profile and settings. Go back. |
| 0:36–0:44 | وتحتها البطاقة الخضراء «القرآن الكريم»: حفظ، تكرار، تفسير، قراءة، وبحث. | Below is the green “Noble Quran” card: memorization, repetition, tafsir, reading and search. |
| 0:44–0:54 | إذا حفظت سورًا ترى عليها عددها. اضغط البطاقة: يُفتح المصحف. | If you have memorized surahs, the card shows how many. Tap it: the Mushaf opens. |
| 0:54–1:00 | غدًا: فائدة اليوم وتفعيل التذكيرات. | Tomorrow: the daily benefit and turning on reminders. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Home «الرئيسية» | (hold) | wait |  | 7.0 s |  |
| 2 | 0:07 | Home | greeting «مرحباً 👋 …» and «كل إنجاز جديد يقربك من هدفك!» | hover | text: مرحباً | 5.5 s |  |
| 3 | 0:13 | Home | menu button ☰ (right end of the header row) | click | name: فتح قائمة التنقل (fallback [-40, 48] px from top-right) | 3.0 s | Name is Flutter's Arabic drawer tooltip; use the fallback if the name differs. |
| 4 | 0:16.5 | Side menu | dimmed area left of the menu | click | fraction: [0.1, 0.5] | 2.0 s |  |
| 5 | 0:19 | Home | ? button «شرح استخدام التطبيق» (left end of the header row) | click | name: شرح استخدام التطبيق (fallback [-500, 48] px from top-right) | 2.5 s | Review-mode onboarding opens on the language page. |
| 6 | 0:22 | Onboarding (review) | button «التالي» | click | text: التالي | 3.0 s | First intro slide. |
| 7 | 0:25.5 | Onboarding (review) | «تخطي» (top-left) | click | text: تخطي | 2.0 s | In review mode «تخطي» just closes. |
| 8 | 0:28.5 | Home | avatar circle (first letter of the name) | click | offset_from_top_right_px: [-92, 48] | 4.0 s | Profile «ملفي والإعدادات» opens. |
| 9 | 0:33 | Profile | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 10 | 0:36 | Home | green card «القرآن الكريم» and «حفظ، تكرار، تفسير، قراءة، وبحث» | hover | text: القرآن الكريم | 8.0 s |  |
| 11 | 0:44.5 | Home | badge «🔥 n سورة محفوظة حتى الآن» (only when n > 0) | hover | text: سورة محفوظة حتى الآن | 3.5 s | If no surah is memorized there is no badge: keep the pointer on the card. |
| 12 | 0:48.5 | Home | card «القرآن الكريم» | click | text: القرآن الكريم | 5.5 s | The Mushaf opens. |
| 13 | 0:54 | Mushaf | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | رأس الرئيسية: ٤ مداخل | Home header: 4 ways in | የመነሻው ራስጌ፦ 4 መግቢያዎች |
| 0:07–0:13 | «مرحباً 👋» واسمك | “Welcome 👋” and your name | «እንኳን ደህና መጣህ 👋» እና ስምዎ |
| 0:13–0:19 | ☰ ← كل الأقسام | ☰ → all sections | ☰ → ሁሉም ክፍሎች |
| 0:19–0:28 | ؟ «شرح استخدام التطبيق» | ? “How to use the app” | ? «መተግበሪያውን እንዴት መጠቀም እንደሚቻል» |
| 0:28–0:36 | الدائرة ← ملفك وإعداداتك | The circle → profile and settings | ክቡ → መገለጫና ቅንብሮች |
| 0:36–0:44 | «القرآن الكريم» | “The Noble Quran” | «ቅዱስ ቁርኣን» |
| 0:44–0:54 | السور المحفوظة ← المصحف | Surahs memorized → the Mushaf | የተሐፈዙ ሱራዎች → ሙስሐፉ |
| 0:54–1:00 | غدًا: فائدة اليوم والتذكيرات | Tomorrow: daily benefit and reminders | ነገ፦ የዕለቱ ጥቅምና ማስታወሻዎች |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P8 (Medium): the intro slides have no Back button, and on Windows the mouse can't drag between them.

## Windows vs Android

Same on both; on the phone the intro slides can also be swiped.

## Changed from the syllabus after checking the code

- In review mode the onboarding starts on its language page; «تخطي» (or «إغلاق» on the last slide) closes it.
- The Quran card's badge reads «🔥 n سورة محفوظة حتى الآن» (surahs, fixed in merged PR #20, STR-P5) and shows only when n > 0.
- Friday check: open draft PR #25 makes a surah count as memorized when it is ticked or all its pages are in review; re-check the badge number after it merges.

Code: lib/screens/home_screen.dart (_GreetingHeader: menu IconButton openAppDrawerTooltip, avatar onAvatarTap → ProfileScreen, help IconButton app_help_tooltip → OnboardingScreen(reviewMode: true); home_greeting_prefix / subtitle / default_user_name; _QuranHeroCard quran_hero_title / subtitle / surahs_memorized_so_far); lib/screens/onboarding_screen.dart (_finish pops in review mode, onboarding_skip / next / close).
