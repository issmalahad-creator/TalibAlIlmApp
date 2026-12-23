# Day 142 · WSH-22 · مدرّب العبادة / The worship coach

Amharic title: የዒባዳ አሰልጣኝ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** لا تبدأ بكل شيء مرة واحدة: مهمة واحدة، من أضعف جانب عندك.
- **English:** Don't start everything at once: one task, from your weakest side.
- **Amharic (needs native check):** ሁሉንም በአንድ ጊዜ አይጀምሩ፦ አንድ ተግባር፣ ከደካማው ጎንዎ።

## Before recording

- Arabic UI, Mushaf home. «مدرّب العبادة» opens from the menu search («مدرب»); the screen title is «مدرب العبادة».
- The stage and task come from your last 7 days. For the demo of «ابدأ الآن», use a profile where prayer is under 70% so the card reads «المرحلة ١: تثبيت الصلوات» and «مهمتك الآن: صلاة …» (an unlogged prayer today).
- «منزل — حصتك الأسبوعية» and «نقاط تحتاج تركيزًا إضافيًا» appear only with established hifz and repeated «يحتاج مراجعة» marks; the steps don't need them.
- Uses a test profile: the demo logs one prayer.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | لا تبدأ بكل شيء مرة واحدة: مهمة واحدة، من أضعف جانب عندك. | Don't start everything at once: one task, from your weakest side. |
| 0:06–0:13 | افتح «مدرّب العبادة» من القائمة. أول بطاقة خضراء فيها مرحلتك ومهمتك الآن. | Open the worship coach from the menu. The first green card holds your stage and your task right now. |
| 0:13–0:21 | المراحل أربع: تثبيت الصلوات، ثم الوِرد من القرآن، ثم تثبيت الأذكار، ثم التعمّق والاستمرار. | There are four stages: steady prayers, then a daily Quran portion, then steady adhkar, then going deeper and keeping on. |
| 0:21–0:30 | اضغط «ابدأ الآن»: يفتح لك الشاشة المناسبة، هنا سجل الصلاة. سجّل الصلاة وارجع، فتتجدد البطاقة. | Tap “Start now”: it opens the right screen, here the prayer log. Log the prayer, come back, and the card updates. |
| 0:30–0:39 | تحتها «كيف نحدد مهمتك؟»: قاعدة واضحة بلا ذكاء اصطناعي. انتظامك في آخر سبعة أيام لكل مجال. | Below, “How do we choose your task?”: a plain rule, no AI. Your consistency over the last seven days in each area. |
| 0:39–0:47 | ثلاثة أشرطة: الصلاة والقرآن والأذكار. أول مجال تحت سبعين بالمئة يصير ذهبيًا، وعليه «التركيز الآن». | Three bars: prayer, Quran and adhkar. The first area under seventy percent turns gold and says “Focus now”. |
| 0:47–0:56 | وإن كان لك حفظ ثابت ظهرت حصتك الأسبوعية للمنزل، والصفحات التي تكرر فيها الخطأ. وآخرها «أعمال إضافية — قريبًا». | With settled memorisation you also see your weekly manzil portion and pages with repeated mistakes. Last: “More deeds — soon”. |
| 0:56–1:02 | غدًا: إضافة علاج بسرعة. | Tomorrow: adding a medicine, quickly. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08 | Side menu › search | search box | type `مدرب` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 5 | 0:09 | Side menu › search | result «مدرّب العبادة» | click | text: مدرّب العبادة | 1.5 s | Menu closes; «مدرب العبادة» opens. |
| 6 | 0:11 | Worship coach «مدرب العبادة» | green card: stage line and task | hover | text: المرحلة | 10.0 s |  |
| 7 | 0:22 | Worship coach | button «ابدأ الآن» on the green card | click | text: ابدأ الآن | 2.0 s | Opens «إقامة الصلاة» when the focus is prayer. |
| 8 | 0:24.5 | Prayer companion «إقامة الصلاة» | first row reading «لم يُسجَّل بعد» | click | text: لم يُسجَّل بعد | 1.0 s | Scroll 3 clicks first if the rows are below the fold. |
| 9 | 0:26 | Sheet «… — هل صليت؟» | choice «صليتها في وقتها» | click | text: صليتها في وقتها | 1.5 s |  |
| 10 | 0:28 | Prayer companion | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 11 | 0:29.5 | Worship coach | green card (task now names the next prayer) | hover | text: مهمتك الآن | 1.5 s |  |
| 12 | 0:31 | Worship coach | header «كيف نحدد مهمتك؟» and its rule text | hover | text: كيف نحدد مهمتك؟ | 7.5 s |  |
| 13 | 0:39 | Worship coach | list | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 1.0 s |  |
| 14 | 0:40.5 | Worship coach | bar with badge «التركيز الآن» (gold) | hover | text: التركيز الآن | 6.0 s | Absent when all three are steady (stage 4); then hover the bars instead. |
| 15 | 0:47 | Worship coach | list to the end | scroll {'direction': 'down', 'clicks': 10} | fraction: [0.5, 0.6] | 2.0 s |  |
| 16 | 0:49.5 | Worship coach | last card «أعمال إضافية — قريبًا» | hover | text: أعمال إضافية — قريبًا | 12.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | مهمة واحدة من أضعف جانب | One task, from your weakest side | አንድ ተግባር ከደካማው ጎን |
| 0:06–0:13 | المرحلة • مهمتك الآن | Stage • your task now | ደረጃ • የአሁኑ ተግባርዎ |
| 0:13–0:21 | الصلاة ← القرآن ← الأذكار ← التعمّق | Prayer → Quran → adhkar → deeper | ሶላት → ቁርኣን → አዝካር → ጥልቀት |
| 0:21–0:30 | «ابدأ الآن» يفتح الشاشة المناسبة | “Start now” opens the right screen | «አሁን ጀምር» ትክክለኛውን ገጽ ይከፍታል |
| 0:30–0:39 | «كيف نحدد مهمتك؟» • آخر 7 أيام | “How do we choose?” • last 7 days | «ተግባርዎን እንዴት እንመርጣለን?» • ያለፉት 7 ቀናት |
| 0:39–0:47 | تحت 70% ← «التركيز الآن» | Under 70% → “Focus now” | ከ70% በታች → «አሁን ትኩረት» |
| 0:47–0:56 | المنزل • نقاط الضعف • «قريبًا» | Manzil • weak spots • “soon” | መንዚል • ደካማ ቦታዎች • «በቅርቡ» |
| 0:56–1:02 | غدًا: إضافة علاج | Tomorrow: adding a medicine | ነገ፦ መድኃኒት መጨመር |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P13 (Medium): stage names and task lines are hardcoded Arabic, so the English UI shows them in Arabic.
- WSH-P16 (Low): menu «مدرّب العبادة» vs screen title «مدرب العبادة» (no shadda).

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Stage names from the code: «المرحلة ١: تثبيت الصلوات», «المرحلة ٢: الوِرد اليومي من القرآن», «المرحلة ٣: تثبيت الأذكار», «المرحلة ٤: التعمّق والاستمرار».
- The focus bar is gold with the badge «التركيز الآن»; each bar shows its percent and «آخر 7 أيام».
- In stage 4 the card has no «ابدأ الآن» button; prep picks a profile in stage 1.
- The manzil card reads «منزل — حصتك الأسبوعية»; it and the weak-spots list are conditional and only named.
- Friday check: draft PR #25 changes how memorization is counted (one record); once merged, re-check the Quran bar and stage 2 task line («ثبّت ما حفظته أولًا…»).

Code: lib/screens/worship_coach_screen.dart (green card stageLabel/taskLabel + onboarding_start_now, _openTaskScreen, how_we_determine_task_header, coach_rule_explanation, _ConsistencyRow isFocus gold + focus_now_badge_label + last_7_days_label, manzil card if > 0, weak_spots_header, additional_tasks_soon_title); lib/repositories/worship_coach_repository.dart (_stageLabel, _taskFor, 70% rule).
