# Day 155 · WSH-35 · وقتي / My time

Amharic title: ጊዜዬ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كل ساعة أمانة. «وقتي» يريك أين ذهبت ساعات يومك.
- **English:** Every hour is a trust. “My time” shows you where your day's hours went.
- **Amharic (needs native check):** እያንዳንዱ ሰዓት አደራ ነው። «ጊዜዬ» የቀንዎ ሰዓታት የት እንደሄዱ ያሳይዎታል።

Sources:
- Hadith quoted in part (segment 21-30) and shown on screen in full: Sunan at-Tirmidhi no. 2417, graded hasan sahih by at-Tirmidhi and sahih by al-Albani (Sahih al-Jami'). Text and source copied from the app: lib/data/time_awareness_content.dart (timeAccountabilityHadith, timeAccountabilityHadithSource). Narration reads only its opening: «لَا تَزُولُ قَدَمَا عَبْدٍ يَوْمَ الْقِيَامَةِ حَتَّى يُسْأَلَ عَنْ عُمُرِهِ فِيمَا أَفْنَاهُ».

## Before recording

- Mushaf home in Arabic. Today's entry in «وقتي» must be empty (if it was filled earlier today, clear the four fields and save once before recording).
- Type the hours with Latin digits (7, 2, 3, 6): the fields reject Arabic-Indic digits (WSH-P15).
- After recording you may clear today's fields again.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كل ساعة أمانة. «وقتي» يريك أين ذهبت ساعات يومك. | Every hour is a trust. “My time” shows you where your day's hours went. |
| 0:06–0:13 | افتح القائمة واكتب «وقت»، ثم اضغط «وقتي». تفتح شاشة «محاسبة الوقت». | Open the menu, type “time”, then press “My time”. The Time Accountability screen opens. |
| 0:13–0:21 | البطاقة الخضراء: ساعات سنتك الهجرية، ثمانية آلاف وأربعمئة وست وتسعون، وكم مضى منها وكم بقي. | The green card: the hours in your Hijri year, eight thousand four hundred ninety-six, how many have passed and how many remain. |
| 0:21–0:30 | وتحتها حديث رواه الترمذي: «لا تزول قدما عبد يوم القيامة حتى يُسأل عن عمره فيما أفناه». | Below it, a hadith narrated by at-Tirmidhi: “A servant's feet will not move on the Day of Resurrection until he is asked about his life, how he spent it.” |
| 0:30–0:39 | في «يومك اليوم» املأ أربع خانات بالساعات: «كم نمت؟» و«كم ضاع منك؟» و«كم درست؟» و«كم اشتغلت؟». | Under “Your day today”, fill four boxes in hours: slept, wasted, studied, worked. |
| 0:39–0:48 | يظهر الحساب فورًا: استفدت تسع ساعات، وضاع ثمانٍ. فما لم تسجّله يُحسب ضائعًا، وكذلك النوم فوق ثماني ساعات. | The sums appear at once: nine hours benefited, eight wasted. Hours you don't log count as wasted, and so does sleep beyond eight hours. |
| 0:48–0:56 | اكتب ملاحظة إن شئت، واضغط «حفظ»: يتحوّل الزر نفسه إلى «بارك الله في وقتك». | Add a note if you like and press “Save”: the button itself turns into “May Allah bless your time”. |
| 0:56–1:02 | وفي الأسفل نصائح لكل ساعة. غدًا: «التزامي الشخصي». | Further down are tips for every hour. Tomorrow: “My personal commitment”. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 2 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 3 | 0:08 | Side menu › search | search box | type `وقت` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 4 | 0:09 | Side menu › search | result «وقتي» | click | text: وقتي | 1.5 s | Menu closes; «محاسبة الوقت» opens. |
| 5 | 0:13 | Time accountability | green card «ساعات سنتك الهجرية» 8496 | hover | text: ساعات سنتك الهجرية | 7.5 s |  |
| 6 | 0:21 | Time accountability | hadith card (Tirmidhi 2417) | hover | fraction: [0.5, 0.42] | 8.0 s |  |
| 7 | 0:30 | Time accountability | page | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 1.0 s | Bring «يومك اليوم» and the four fields into view. |
| 8 | 0:32 | Time accountability | field «كم نمت؟» (right, first row) | type `7` | text: كم نمت؟ | 1.5 s | Click the field, then type. Fields: «كم نمت؟» «كم ضاع منك؟» (row 1), «كم درست؟» «كم اشتغلت؟» (row 2). |
| 9 | 0:34 | Time accountability | field «كم ضاع منك؟» | type `2` | text: كم ضاع منك؟ | 1.0 s |  |
| 10 | 0:35.5 | Time accountability | field «كم درست؟» | type `3` | text: كم درست؟ | 1.0 s |  |
| 11 | 0:37 | Time accountability | field «كم اشتغلت؟» | type `6` | text: كم اشتغلت؟ | 2.0 s |  |
| 12 | 0:40 | Time accountability | summary «استفدت: 9.0 ساعة • ضاع: 8.0 ساعة» and «منها 6.0 ساعة لم تُسجَّل بعد» | hover | text: استفدت | 8.0 s |  |
| 13 | 0:49 | Time accountability | note field «ملاحظة (اختياري)…» | type `درست بعد الفجر` | text: ملاحظة (اختياري) | 2.0 s |  |
| 14 | 0:52 | Time accountability | button «حفظ» (left) | click | text: حفظ | 4.0 s | The button reads «بارك الله في وقتك — تم تسجيل يومك…» for a moment. |
| 15 | 0:57 | Time accountability | page | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 5.0 s | Tips «كيف تستفيد من كل ساعة؟». |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل ساعة أمانة | Every hour is a trust | እያንዳንዱ ሰዓት አደራ ነው |
| 0:06–0:13 | القائمة ← «وقتي» ← «محاسبة الوقت» | Menu → “My time” → “Time Accountability” | ምናሌ → «ጊዜዬ» → «የጊዜ ተጠያቂነት» |
| 0:13–0:21 | سنتك الهجرية: 8496 ساعة | Your Hijri year: 8,496 hours | የሂጅሪ ዓመትዎ፦ 8,496 ሰዓታት |
| 0:21–0:30 | «لا تزول قدما عبد…» — رواه الترمذي (2417) | “A servant's feet will not move…” — at-Tirmidhi (2417) | «የባሪያ እግሮች አይንቀሳቀሱም…» — ቲርሚዚ (2417) |
| 0:30–0:39 | نمت • ضاع • درست • اشتغلت | Slept • wasted • studied • worked | ተኛ • ባከነ • ተማረ • ሠራ |
| 0:39–0:48 | استفدت 9 • ضاع 8 (منها 6 لم تُسجَّل) | Benefited 9 • wasted 8 (6 not logged) | ተጠቅመዋል 9 • ባክኗል 8 (6 ያልተመዘገበ) |
| 0:48–0:56 | «حفظ» ← «بارك الله في وقتك» | “Save” → “May Allah bless your time” | «አስቀምጥ» → «አላህ ጊዜህን ይባርክ» |
| 0:56–1:02 | غدًا: «التزامي الشخصي» | Tomorrow: “My personal commitment” | ነገ፦ «የግል ቁርጠኝነቴ» |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P15 (Medium): the hour fields reject Arabic-Indic digits (٧) and accept values over 24. Type Latin digits.
- WSH-P16 (Low): the menu says «وقتي» but the screen title is «محاسبة الوقت». Narration names both.
- WSH-P25 (Low): the tips are Arabic only in other languages.

## Windows vs Android

Same on both. On Android, an Arabic keyboard's digits are blocked (WSH-P15); switch to Latin digits.

## Changed from the syllabus after checking the code

- Menu search with «وقت» (not «وقتي») so the find for the result is not confused with the typed text.
- The Home dashboard card (in «الرئيسية (لوحة اليوم)») is left out to keep the video under 70 s.
- Sleep up to 8 hours counts neither way; sleep beyond it and unlogged hours count as wasted (time_awareness_repository.dart).

Code: lib/screens/time_awareness_screen.dart (_HoursField, live summary, TalibActionButton time_saved_confirmation); lib/repositories/time_awareness_repository.dart (hijriYearDays 354, sleepCapHours 8, wastedHours); lib/data/time_awareness_content.dart (hadith + source); app_feature_registry.dart time_awareness names.
