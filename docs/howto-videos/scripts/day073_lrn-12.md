# Day 73 · LRN-12 · التجويد / Tajwīd tab

Amharic title: የተጅዊድ ትር (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أي أحكام التجويد في هذه الآية؟ وأين تتعلّم كل حكم؟
- **English:** Which tajwīd rules are in this ayah, and where do you learn each one?
- **Amharic (needs native check):** በዚህ አንቀጽ ውስጥ የትኞቹ የተጅዊድ ሕግጋት አሉ? እያንዳንዱንስ የት ይማራሉ?

Sources:
- Al-Fātiḥa 1:7 — only its number mark is tapped; rule names come from the app (lib/data/tajweed_rules_ref.dart; data assets/quran/corpus/tajweed.json.gz, cpfair/quran-tajweed). No tajwīd ruling is stated beyond the rule names on screen.

## Before recording

- Mushaf home on page 1 (Al-Fatiha): press Ctrl+G, type 1, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- 1:7 has: مدّ طبيعي, مدّ عارض, مدّ لازم (category «المدّ», each with «الدرس ›») and اللام الشمسية, همزة الوصل (category «حرف لا يُنطق», no lesson).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | أي أحكام التجويد في هذه الآية؟ وأين تتعلّم كل حكم؟ | Which tajwīd rules are in this ayah, and where do you learn each one? |
| 0:06–0:13 | اضغط رقم الآية السابعة من الفاتحة، ثم تبويب «التجويد». | Tap the number of the seventh ayah of Al-Fātiḥa, then the “Tajwīd” tab. |
| 0:13–0:21 | الأحكام مجمّعة تحت فئات ملوّنة، ولون كل نقطة هو لونها في المصحف الملوّن. | The rules are grouped under coloured categories, each dot in the same colour as in the tajwīd Mushaf. |
| 0:21–0:29 | هنا فئة «المدّ»: مدّ طبيعي، ومدّ عارض، ومدّ لازم. وفئة «حرف لا يُنطق». | Here is the “Madd” category: natural, temporary and necessary madd. And “Silent letter”. |
| 0:29–0:36 | الحكم الذي له درس ينتهي بكلمة «الدرس» وسهم صغير. | A rule that has a lesson ends with the word “Lesson” and a small arrow. |
| 0:36–0:42 | وفي آخر القائمة سطر المصدر الذي أُخذت منه هذه الأحكام. | At the end of the list is the source these rules come from. |
| 0:42–0:50 | اضغط «مدّ لازم»: تُغلق البطاقة، ويفتح درس التجويد في «المستوى المتقدم». | Tap “Necessary madd”: the card closes and the tajwīd lesson opens at the “Advanced tier”. |
| 0:50–0:55 | اضغط «رجوع» لتعود إلى المصحف. | Press Back to return to the Mushaf. |
| 0:55–0:58 | وغدًا: «العلوم المرتبطة». | Tomorrow: “Related sciences”. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 1 | ayah-number mark ⑦ (last line) | click | fraction: [0.43, 0.63] | 3.0 s |  |
| 3 | 0:09.5 | Ayah card | chip «التجويد» | click | text: التجويد | 3.0 s |  |
| 4 | 0:13 | Ayah card › «التجويد» | category header «المدّ» with its red dot | hover | text: المدّ | 8.0 s |  |
| 5 | 0:21 | Ayah card › «التجويد» | row «مدّ لازم (٦ حركات)» | hover | text: مدّ لازم | 4.0 s |  |
| 6 | 0:25 | Ayah card › «التجويد» | category header «حرف لا يُنطق» | hover | text: حرف لا يُنطق | 4.0 s | Its rows «اللام الشمسية», «همزة الوصل» have no lesson mark. |
| 7 | 0:29 | Ayah card › «التجويد» | «الدرس ›» at the end of «مدّ طبيعي (حركتان)» | hover | text: الدرس | 7.0 s |  |
| 8 | 0:36 | Ayah card › «التجويد» | card body | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.74] | 1.0 s |  |
| 9 | 0:37.5 | Ayah card › «التجويد» | source line «المصدر: … · …» | hover | text: المصدر: | 4.5 s |  |
| 10 | 0:42 | Ayah card › «التجويد» | row «مدّ لازم (٦ حركات)» | click | text: مدّ لازم | 1.5 s |  |
| 11 | 0:44 | Tajwīd tier «المستوى المتقدم» | app-bar title | wait_for | text: المستوى المتقدم | 6.0 s |  |
| 12 | 0:50 | Tajwīd tier | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | أحكام الآية ودروسها | The ayah's rules and lessons | የአንቀጹ ሕግጋትና ትምህርቶቹ |
| 0:06–0:13 | ⑦ ← «التجويد» | ⑦ → “Tajwīd” | ⑦ → «ተጅዊድ» |
| 0:13–0:21 | فئات بألوان المصحف الملوّن | Categories in tajwīd colours | በተጅዊድ ቀለማት ምድቦች |
| 0:21–0:29 | «المدّ» • «حرف لا يُنطق» | “Madd” • “Silent letter” | «መድ» • «የማይነበብ ፊደል» |
| 0:29–0:36 | «الدرس ›» = له درس | “Lesson ›” = has a lesson | «ትምህርት ›» = ትምህርት አለው |
| 0:36–0:42 | سطر المصدر | The source line | የምንጭ መስመር |
| 0:42–0:50 | «مدّ لازم» ← «المستوى المتقدم» | “Necessary madd” → “Advanced tier” | «አስገዳጅ መድ» → «ከፍተኛ ደረጃ» |
| 0:50–0:55 | «رجوع» | Back | «ተመለስ» |
| 0:55–0:58 | غدًا: العلوم المرتبطة | Tomorrow: related sciences | ነገ፦ ተዛማጅ ዕውቀቶች |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Only the categories present in the ayah are listed (here two of the six), not all six.
- Uses ayah 7 of Al-Fātiḥa: three madd rules with lessons and two rules without.
- The lesson opens the whole tier screen «المستوى المتقدم», not a single-rule page.

Code: lib/screens/quran_learning/knowledge_surface.dart (_tajweedFamilies: kTajweedCategories order, dot colour TajweedPalette, rows ref.ruleAr, ql_open_lesson + chevron when tier != null → TajweedTierScreen, source line); lib/data/tajweed_rules_ref.dart (madd_2/madd_246/madd_6 tier advanced; lam_shamsiyyah, hamzat_wasl no tier); lib/theme/tajweed_palette.dart labels «المدّ», «حرف لا يُنطق»; lib/data/tajweed_curriculum.dart «المستوى المتقدم»; assets/quran/corpus/tajweed.json.gz 1:7.
