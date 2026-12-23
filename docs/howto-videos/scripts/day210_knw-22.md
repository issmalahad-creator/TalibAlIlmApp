# Day 210 · KNW-22 · تدريب الرِّفق: تكليف اليوم / Good character training: today's practice

Amharic title: የርኅራኄ ልምምድ፦ የዛሬ ተግባር (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تدرّب على الرِّفق كل يوم: مواقف قصيرة يختارها لك التطبيق.
- **English:** Train gentleness every day: short scenarios the app picks for you.
- **Amharic (needs native check):** በየቀኑ ርኅራኄን ይለማመዱ፦ መተግበሪያው የሚመርጥልዎት አጫጭር ሁኔታዎች።

Sources:
- No ayah or hadith is read aloud. Virtue, subskill names and the disclaimer are the app's own text: assets/akhlaq/ar-rifq.json.gz (virtue, subskills) and basic_translations akhlaq_disclaimer.

## Before recording

- App open on the Mushaf home, Arabic.
- Fresh test profile (no akhlaq attempts, no focus skill): the plan then shows three «موقف جديد» rows.
- Leave the focus skill set at the end: tomorrow's video starts from the first plan row.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تدرّب على الرِّفق كل يوم، بمواقف قصيرة يختارها لك التطبيق. | Train gentleness every day, with short scenarios the app picks for you. |
| 0:06–0:13 | افتح «كل الأقسام»، واكتب «الأخلاق»، ثم افتح القسم. | Open “All sections”, type “character”, then open the section. |
| 0:13–0:21 | في الأعلى بطاقة الفضيلة: «الرِّفق»، وتحتها ترجمتها، ثم ضدّه: العنف والغلظة. | At the top is the virtue card, “al-Rifq”, with its translation, then its opposite: harshness. |
| 0:21–0:30 | تحت «تكليف اليوم» حتى ثلاث مهامّ. لكل مهمة وسم: «موقف جديد» أو «استرجاع» أو «مراجعة الأسبوع»، ثم اسم المهارة. | Under “Today's practice” are up to three tasks. Each has a tag, “New scenario”, “Recall” or “Weekly review”, then the skill's name. |
| 0:30–0:38 | انزل إلى «مهارة التركيز»، واضغط مهارة: تصير أول مهمة في تكليف اليوم. واضغطها مرة أخرى لإلغائها. | Scroll to “Focus skill” and tap one: it becomes the first task of the day. Tap it again to clear it. |
| 0:38–0:45 | اصعد: مهارتك المختارة صارت في أول القائمة. | Scroll up: your chosen skill is now at the top of the list. |
| 0:45–0:54 | وفي الأسفل تنبيه: هذا مؤشّر تدريبي، وليس حكمًا على أخلاقك. حقيقة الخُلُق يعلمها الله. | At the bottom is a note: this is a training indicator, not a judgement of your character. Allah alone knows its reality. |
| 0:54–1:00 | غدًا: نفتح موقفًا تدريبيًّا ونرى أدلته. | Tomorrow: we open a scenario and see its evidence. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `الأخلاق` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10.5 | Side menu › search | result «الأخلاق» | click | text: الأخلاق | 1.5 s | Menu closes and the section opens. |
| 6 | 0:13 | Akhlaq home «تدريب الرِّفق» | virtue card «الرِّفق» | hover | text: الرِّفق | 4.0 s |  |
| 7 | 0:17 | Akhlaq home | line «ضدُّه: العُنف/الغلظة» | hover | text: ضدُّه | 4.0 s |  |
| 8 | 0:21 | Akhlaq home | heading «تكليف اليوم» | hover | text: تكليف اليوم | 3.0 s |  |
| 9 | 0:24.5 | Akhlaq home | first plan row: tag «موقف جديد» and the skill name | hover | text: موقف جديد | 5.0 s |  |
| 10 | 0:30 | Akhlaq home | page | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 1.5 s |  |
| 11 | 0:32 | Akhlaq home | heading «مهارة التركيز» and its hint | hover | text: مهارة التركيز | 2.0 s |  |
| 12 | 0:34.5 | Akhlaq home | chip «البدء بما يُقرّب قبل بيان الخطأ (تيسير لا تنفير)» | click | text: البدء بما يُقرّب | 3.0 s | The 4th chip; it is not in the plan before the tap, so the change shows. Do not tap it again: tomorrow's video uses this focus. |
| 13 | 0:38 | Akhlaq home | page | scroll {'direction': 'up', 'clicks': 6} | fraction: [0.5, 0.5] | 1.5 s |  |
| 14 | 0:40 | Akhlaq home | first plan row, now «البدء بما يُقرّب…» | hover | text: البدء بما يُقرّب | 5.0 s |  |
| 15 | 0:45 | Akhlaq home | page | scroll {'direction': 'down', 'clicks': 15} | fraction: [0.5, 0.6] | 1.5 s |  |
| 16 | 0:47 | Akhlaq home | disclaimer box «هذا مؤشّر تدريبي…» | hover | text: هذا مؤشّر تدريبي | 7.0 s |  |
| 17 | 0:54 | Akhlaq home | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | تدريب الرِّفق كل يوم | Training gentleness every day | በየቀኑ የርኅራኄ ልምምድ |
| 0:06–0:13 | «كل الأقسام» ← «الأخلاق» | “All sections” → “Good character” | «ሁሉም ክፍሎች» → «መልካም ሥነ ምግባር» |
| 0:13–0:21 | «الرِّفق» — «ضدُّه: العُنف/الغلظة» | “al-Rifq” — “Opposite: harshness” | «አር-ሪፍቅ» — «ተቃራኒው፦ ጭካኔ» |
| 0:21–0:30 | «تكليف اليوم»: حتى ٣ مهامّ | “Today's practice”: up to 3 tasks | «የዛሬ ተግባር»፦ እስከ 3 ተግባራት |
| 0:30–0:38 | «مهارة التركيز»: اضغط لتختار | “Focus skill”: tap to choose | «የትኩረት ክህሎት»፦ ለመምረጥ ይንኩ |
| 0:38–0:45 | المهارة المختارة أولًا | Your chosen skill comes first | የመረጡት ክህሎት ቀድሞ ይመጣል |
| 0:45–0:54 | مؤشّر تدريبي، لا حكم على أخلاقك | A training indicator, not a judgement | የልምምድ ጠቋሚ እንጂ ፍርድ አይደለም |
| 0:54–1:00 | غدًا: موقف تدريبي وأدلته | Tomorrow: a scenario and its evidence | ነገ፦ የልምምድ ሁኔታና ማስረጃዎቹ |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P3 (Medium): only the al-Rifq slice opens; the second slice «عيادة المريض» ships but no screen reaches it.
- STR-P8 (Medium): on Windows the mouse can't pull the list down to refresh.

## Windows vs Android

Same on both, except pull-to-refresh, which needs a touch drag (no mouse drag on Windows, STR-P8).

## Changed from the syllabus after checking the code

- The side-menu entry is «الأخلاق»; the screen title is «تدريب الرِّفق».
- The plan shows at most 3 rows; a chosen focus skill always comes first.
- Pull-to-refresh dropped: on Windows the mouse can't drag the list (STR-P8), and the list reloads by itself after a scenario.
- The «المؤشّر التدريبي» button between the plan and the focus chips is its own video (day 212).
- Friday check: KNW-P3 (Medium) would add a virtue picker before this screen; re-check the entry and the title if it lands.

Code: lib/screens/akhlaq/akhlaq_home_screen.dart (_load, _planRow with _trackLabel akhlaq_track_s/k/r, _setFocus via ChoiceChip, akhlaq_open_profile, akhlaq_focus_week / akhlaq_focus_hint, akhlaq_disclaimer); lib/services/akhlaq/akhlaq_engine.dart (todayPlan max 3, focus first); lib/repositories/akhlaq_repository.dart (ensureSrSeed); assets/akhlaq/ar-rifq.json.gz.
