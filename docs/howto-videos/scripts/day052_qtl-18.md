# Day 52 · QTL-18 · التجويد: المستويات والأحكام / Tajweed: levels and rules

Amharic title: ተጅዊድ፦ ደረጃዎችና ሕግጋት (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تعلّم أحكام التجويد مستوى بعد مستوى، وتابع ما أتقنته.
- **English:** Learn the tajweed rules level by level, and track what you've mastered.
- **Amharic (needs native check):** የተጅዊድ ሕግጋትን በደረጃ ይማሩ፣ የተካኑትንም ይከታተሉ።

## Before recording

- Mushaf home in Arabic. No rule of «المستوى الأساسي» is marked learned (untick them first with the green check).
- The basic-level certificate must not be earned yet, or no celebration shows at 41 s; on a used profile, cut 41-44 s.
- The rule texts and examples are the app's own content on screen; the narration names the screen parts, not the rules.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تعلّم أحكام التجويد مستوى بعد مستوى، وتابع ما أتقنته. | Learn the tajweed rules level by level, and track what you've mastered. |
| 0:06–0:13 | من «كل الأقسام» افتح «التجويد»: ثلاثة مستويات، من مخارج الحروف إلى المدود والوقف. | From “All sections”, open “Tajweed”: three levels, from the articulation points to the madd and stopping. |
| 0:13–0:20 | لكل مستوى بطاقة وعدّاد، مثل «0 من 5» في «المستوى الأساسي». | Each level has a card and a counter, like “0 of 5” on “Basic level”. |
| 0:20–0:28 | افتحه: لكل حكم اسمه بالعربية والإنجليزية، وشرحٌ بالإنجليزية حاليًا، ومربع مثال. | Open it: each rule has its Arabic and English name, an explanation, in English for now, and an example box. |
| 0:28–0:36 | أتقنت حكمًا؟ اضغط الدائرة بجانب اسمه، «تعلّمتها»، فتخضرّ البطاقة. والضغطة الثانية تلغيها. | Mastered a rule? Press the circle by its name, “I learned this”, and the card turns green. A second press undoes it. |
| 0:36–0:44 | علّم الأحكام الخمسة، فتظهر تهنئة إتمام المستوى. اضغط «إغلاق». | Mark all five rules and a level-complete celebration appears. Press “Close”. |
| 0:44–0:51 | ارجع، فتجد المستوى «5 من 5». | Go back: the level now reads “5 of 5”. |
| 0:51–1:00 | وفي الأسفل «مصادر موصى بها للدراسة الأعمق»: تحفة الأطفال والمقدمة الجزرية مع مؤلفيهما. | At the bottom, “Recommended sources for deeper study”: Tuhfat al-Atfal and al-Muqaddima al-Jazariyya, with their authors. |
| 1:00–1:06 | غدًا: ورد اليوم. | Tomorrow: today's wird. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.8 s |  |
| 4 | 0:08 | Side menu › search | search box | type `تجويد` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10 | Side menu › search | result «التجويد» | click | text: التجويد | 1.5 s | Menu closes; «التجويد» opens. |
| 6 | 0:20 | Tajweed | card «المستوى الأساسي» | click | text: المستوى الأساسي | 8.0 s | Hover the card's «0 من 5» on the way (13-20 s); the tier page opens, title «المستوى الأساسي». |
| 7 | 0:28 | Basic level | ○ «تعلّمتها» on the first rule «مخارج الحروف (نظرة عامة)» | click | name: تعلّمتها | 3.0 s | Card turns green; the tooltip becomes «إلغاء «تعلّمتها»». |
| 8 | 0:31 | Basic level | ✓ «إلغاء «تعلّمتها»» on the first rule | click | name: إلغاء «تعلّمتها» | 2.0 s | Un-marks it (QTL-P12 fix). |
| 9 | 0:33 | Basic level | ○ «تعلّمتها» on rule 1 | click | name: تعلّمتها | 3.0 s | Each later «تعلّمتها» find hits the next unmarked rule; scroll down between clicks if it is off screen. |
| 10 | 0:36 | Basic level | ○ «تعلّمتها» on rule 2 «الإظهار الحلقي» | click | name: تعلّمتها | 1.5 s |  |
| 11 | 0:38 | Basic level | ○ «تعلّمتها» on rule 3 «الإدغام» | click | name: تعلّمتها | 1.5 s |  |
| 12 | 0:40 | Basic level | ○ «تعلّمتها» on rule 4 «الإقلاب» | click | name: تعلّمتها | 1.0 s |  |
| 13 | 0:41 | Basic level | ○ «تعلّمتها» on rule 5 «الإخفاء الحقيقي» | click | name: تعلّمتها | 2.0 s | Celebration opens. |
| 14 | 0:43 | Celebration | button «إغلاق» | click | text: إغلاق | 1.0 s |  |
| 15 | 0:44 | Basic level | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 7.0 s | The basic card now reads «5 من 5». |
| 16 | 0:51 | Tajweed | button «مصادر موصى بها للدراسة الأعمق» | click | text: مصادر موصى بها للدراسة الأعمق | 3.0 s |  |
| 17 | 0:54 | Sources «مصادر موصى بها» | «تحفة الأطفال» and «المقدمة الجزرية» with «المؤلف: …» | hover | text: تحفة الأطفال | 12.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | التجويد مستوى بعد مستوى | Tajweed, level by level | ተጅዊድ፣ በደረጃ |
| 0:06–0:13 | «التجويد»: ثلاثة مستويات | “Tajweed”: three levels | «ተጅዊድ»፦ ሦስት ደረጃዎች |
| 0:13–0:20 | «المستوى الأساسي» • «0 من 5» | “Basic level” • “0 of 5” | «መሠረታዊ ደረጃ» • «0 ከ5» |
| 0:20–0:28 | اسم • شرح • مثال | Name • explanation • example | ስም • ማብራሪያ • ምሳሌ |
| 0:28–0:36 | ○ «تعلّمتها» ← ✓ أخضر | ○ “I learned this” → green ✓ | ○ «ተምሬያለሁ» → አረንጓዴ ✓ |
| 0:36–0:44 | خمسة أحكام ← تهنئة ← «إغلاق» | Five rules → celebration → “Close” | አምስት ሕግጋት → ደስታ → «ዝጋ» |
| 0:44–0:51 | «5 من 5» | “5 of 5” | «5 ከ5» |
| 0:51–1:00 | «مصادر موصى بها للدراسة الأعمق» | “Recommended sources for deeper study” | «ለጥልቅ ጥናት የሚመከሩ ምንጮች» |
| 1:00–1:06 | غدًا: ورد اليوم | Tomorrow: today's wird | ነገ፦ የዛሬ ዊርድ |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P11 (Medium): rule explanations are in English for every user; the narration says so.
- QTL-P12 (Medium): a rule couldn't be un-marked and a stray tap marked it — fixed (PR #24, merged): only the round button toggles, and a second press undoes it.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- With PR #24 merged, tapping the card only reads it; the round button (tooltip «تعلّمتها» / «إلغاء «تعلّمتها»») marks and un-marks.
- The basic level has 5 rules: مخارج الحروف (نظرة عامة)، الإظهار الحلقي، الإدغام، الإقلاب، الإخفاء الحقيقي.
- Friday check: QTL-P11 (Medium) may bring Arabic explanations; then drop «بالإنجليزية حاليًا» from 20-28 s.

Code: lib/screens/tajweed_screen.dart (tier cards + x_n_of_total :60-82, resources button :86-91); lib/screens/tajweed_tier_screen.dart (_toggle :44-65, card + toggle tooltip tajweed_mark_learned / tajweed_unmark_learned :80-100, explanationEn :103); lib/data/tajweed_curriculum.dart (basic tier :72-112, resources :57-67); lib/widgets/celebration_overlay.dart (onboarding_close :134).
