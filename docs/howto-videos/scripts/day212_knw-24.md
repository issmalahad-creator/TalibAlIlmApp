# Day 212 · KNW-24 · المؤشّر التدريبي / Character training indicator

Amharic title: የልምምድ ጠቋሚ (needs native check)

Length: about 56 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كيف يسير تدريبك على الرِّفق؟ مؤشّر لكل مهارة، بلا حكم عليك.
- **English:** How is your gentleness training going? An indicator for each skill, with no verdict on you.
- **Amharic (needs native check):** የርኅራኄ ልምምድዎ እንዴት እየሄደ ነው? ለእያንዳንዱ ክህሎት ጠቋሚ፣ በእርስዎ ላይ ፍርድ የለም።

Sources:
- No ayah or hadith is read aloud. The disclaimer and band names are the app's own text (basic_translations akhlaq_disclaimer, akhlaq_band_*).

## Before recording

- Continue from day 211's profile: one answer recorded (scenario S-01, option C), which counts for both of S-01's skills.
- Start on the akhlaq home «تدريب الرِّفق».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كيف يسير تدريبك على الرِّفق؟ مؤشّر لكل مهارة، بلا حكم عليك. | How is your gentleness training going? An indicator for each skill, with no verdict on you. |
| 0:06–0:12 | تحت «تكليف اليوم» اضغط زر «المؤشّر التدريبي». | Below “Today's practice”, tap the “Training indicator” button. |
| 0:12–0:20 | في الأعلى التنبيه نفسه: مؤشّر مبني على إجاباتك داخل التطبيق، وليس حكمًا على أخلاقك. | At the top is the same note: an indicator built on your answers in the app, not a judgement of your character. |
| 0:20–0:29 | ثم بطاقة لكل مهارة، وبجانبها شريحة المرحلة: «لم يبدأ»، «تحت الممارسة»، «ثبات»، «تمكّن في التدريب»، أو «يحتاج مراجعة». | Then a card for each skill, with a stage chip: “Not started”, “Practising”, “Steady”, “Trained well” or “Needs review”. |
| 0:29–0:37 | المهارة التي تدرّبت عليها أمس صارت «تحت الممارسة»، وتحتها: في آخر موقف لهذه المهارة اخترت الأرفق مرة. | The skill you trained yesterday is now “Practising”, with a line: in the last scenario for it, you chose the gentlest response once. |
| 0:37–0:44 | بعد ثلاثة مواقف تتغيّر الشريحة حسب اختياراتك، وقد يظهر أكثر بُعد ظهر فيه ضعف مؤخرًا. | After three scenarios the chip follows your choices, and the dimension that showed weakness recently may appear. |
| 0:44–0:50 | والمهارات التي لم تتدرّب عليها بعد تقول: «لا تدريبات بعد». | Skills you haven't trained yet say: “No practice yet”. |
| 0:50–0:56 | غدًا: دليل المسلم الجديد بثلاث لغات. | Tomorrow: the New Muslim guide in three languages. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Akhlaq home «تدريب الرِّفق» | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Akhlaq home | button «المؤشّر التدريبي» | hover | text: المؤشّر التدريبي | 2.5 s |  |
| 3 | 0:09 | Akhlaq home | button «المؤشّر التدريبي» | click | text: المؤشّر التدريبي | 2.5 s |  |
| 4 | 0:12 | Indicator «المؤشّر التدريبي — الرِّفق» | disclaimer box at the top | hover | text: هذا مؤشّر تدريبي | 8.0 s |  |
| 5 | 0:20.5 | Indicator | first skill card with chip «تحت الممارسة» | hover | text: تحت الممارسة | 8.0 s | The first card is «اختيار أرفق عبارةٍ كافية…», trained through S-01. |
| 6 | 0:29 | Indicator | line «في آخر 1 موقفًا لهذه المهارة، اخترت الاستجابة الأرفق 1 مرّة» | hover | text: اخترت الاستجابة الأرفق | 8.0 s |  |
| 7 | 0:37.5 | Indicator | skill cards | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 6.0 s |  |
| 8 | 0:44 | Indicator | a card with chip «لم يبدأ» and «لا تدريبات بعد» | hover | text: لا تدريبات بعد | 5.5 s |  |
| 9 | 0:50 | Indicator | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | مؤشّر لكل مهارة، بلا حكم | An indicator per skill, no verdict | ለእያንዳንዱ ክህሎት ጠቋሚ፣ ፍርድ የለም |
| 0:06–0:12 | زر «المؤشّر التدريبي» | The “Training indicator” button | «የልምምድ ጠቋሚ» ቁልፍ |
| 0:12–0:20 | ليس حكمًا على أخلاقك | Not a judgement of your character | የባህርይዎ ፍርድ አይደለም |
| 0:20–0:29 | شريحة المرحلة لكل مهارة | A stage chip for every skill | ለእያንዳንዱ ክህሎት የደረጃ ምልክት |
| 0:29–0:37 | «تحت الممارسة» — الأرفق ١ مرة | “Practising” — gentlest once | «በመለማመድ ላይ» — ርኅሩኁ 1 ጊዜ |
| 0:37–0:44 | بعد ٣ مواقف: الشريحة حسب اختياراتك | After 3 scenarios: chip follows choices | ከ3 ሁኔታዎች በኋላ፦ እንደ ምርጫዎ |
| 0:44–0:50 | «لا تدريبات بعد» | “No practice yet” | «እስካሁን ልምምድ የለም» |
| 0:50–0:56 | غدًا: دليل المسلم الجديد | Tomorrow: the New Muslim guide | ነገ፦ የአዲስ ሙስሊም መመሪያ |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P4 (Medium): after more than 8 scenarios the line can read “in the last 8 … 12 times” (the window and the count disagree).

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Each answer counts for every skill of its scenario: S-01 lifts both «اختيار أرفق عبارةٍ كافية لبيان الخطأ» and «البدء بما يُقرّب قبل بيان الخطأ».
- Bands: fewer than 3 answers always shows «تحت الممارسة»; from 3 on it is «يحتاج مراجعة», «ثبات» or «تمكّن في التدريب» by the trend.
- The line reads «في آخر 1 موقفًا…» with one answer (no singular form).
- Friday check: KNW-P4 (Medium) changes this line's count; re-check the wording if it lands.

Code: lib/screens/akhlaq/akhlaq_profile_screen.dart (_load aqrab tally, _subskillCard, akhlaq_aqrab_count, akhlaq_weak_dim + akhlaq_dim_*, _bandChip akhlaq_band_*); lib/services/akhlaq/akhlaq_engine.dart (rollSubskillTrend: window 8, band rules); lib/repositories/akhlaq_repository.dart (recordAttempt: one row per scenario skill).
