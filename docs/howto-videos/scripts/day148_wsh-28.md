# Day 148 · WSH-28 · بدء مُحرّك الحياة / Starting the Life Engine

Amharic title: የሕይወት ሞተርን መጀመር (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** خطة يومك جاهزة في ضغطة: اختر ما يناسبك وابدأ.
- **English:** Your day's plan, ready in one tap: pick what fits you and start.
- **Amharic (needs native check):** የዕለት እቅድዎ በአንድ ንክኪ ዝግጁ፦ የሚስማማዎትን ይምረጡና ይጀምሩ።

## Before recording

- Arabic UI, Mushaf home. «مُحرّك الحياة» opens from the menu search («محرك»). Use a test profile if you don't want demo data in your own.
- Empty plan (no pillars and no blocks), so «ابدأ خطتك» shows. A fresh test profile is simplest.
- This video adds every pack except «😴 النوم المبكر», the plan days 149-156 use (and day 153 adds the last pack). Keep it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | خطة يومك جاهزة في ضغطة: اختر ما يناسبك وابدأ. | Your day's plan, ready in one tap: pick what fits you and start. |
| 0:06–0:13 | افتح «مُحرّك الحياة» من القائمة. أول مرة تراه فارغًا، مع «ابدأ خطتك». | Open the Life Engine from the menu. The first time it's empty, with “Start your plan”. |
| 0:13–0:22 | تحتها اقتراحات جاهزة: الصلاة والذكر، والقرآن، والصحة والرياضة، والعمل أو الدراسة، والأسرة، وطلب العلم، والنوم المبكر. | Below are ready suggestions: prayer and dhikr, Quran, health and exercise, work or study, family, seeking knowledge, and early sleep. |
| 0:22–0:30 | تحت كل اقتراح فتراته بأوقاتها، وكلها مختارة من البداية. ألغِ ما لا يناسبك. | Each suggestion lists its blocks with their times, and all are ticked to begin with. Untick what doesn't suit you. |
| 0:30–0:37 | هنا نلغي «النوم المبكر»، ثم نضغط «أضف المختار». | Here we untick early sleep, then tap “Add selected”. |
| 0:37–0:45 | تظهر صفحة يومك فورًا: فتراتك ومحاورك جاهزة، وتستطيع تغيير أوقاتها وأسمائها لاحقًا. | Your day page appears at once: your blocks and pillars are ready, and you can change their times and names later. |
| 0:45–0:52 | وإن أردت أن تبنيها بنفسك من الصفر، فاضغط «أبنيها بنفسي» في أسفل الاقتراحات. | To build it yourself from scratch, tap “I'll build it myself” under the suggestions. |
| 0:52–0:58 | غدًا: قراءة يومك. | Tomorrow: reading your day. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08 | Side menu › search | search box | type `محرك` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 5 | 0:09 | Side menu › search | result «مُحرّك الحياة» | click | text: مُحرّك الحياة | 1.5 s | Menu closes; «مُحرّك الحياة» opens. |
| 6 | 0:10.5 | Life Engine «مُحرّك الحياة» (empty) | title «ابدأ خطتك» and its line | hover | text: ابدأ خطتك | 3.0 s |  |
| 7 | 0:14 | Life Engine › suggestions | pack «🕌 الصلاة والذكر» with its two blocks | hover | text: الصلاة والذكر | 4.0 s |  |
| 8 | 0:18 | Life Engine › suggestions | list (the other packs pass) | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 4.0 s |  |
| 9 | 0:22.5 | Life Engine › suggestions | ticked checkboxes and block times (e.g. «05:00–05:20 🕌 الفجر وأذكار الصباح») | hover | text: طلب العلم | 7.5 s |  |
| 10 | 0:30.5 | Life Engine › suggestions | pack «😴 النوم المبكر» (untick it) | click | text: النوم المبكر | 2.5 s |  |
| 11 | 0:33.5 | Life Engine › suggestions | button «أضف المختار» | click | text: أضف المختار | 3.5 s | The day view replaces the starter. |
| 12 | 0:37.5 | Life Engine, day view | header «اليوم 1 · الدورة 1 (اليوم 1/90)» and the blocks | wait_for | text: فترات اليوم | 7.5 s | If «فترات اليوم» is below the fold, the header line is enough. |
| 13 | 0:45.5 | Life Engine, day view | (hold: «أبنيها بنفسي» lives on the empty starter, not shown again) | wait |  | 12.5 s | Not clicked: after adding, the starter is gone. «أبنيها بنفسي» opens «تعديل الخطة» (day 152). |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | خطة يومك في ضغطة | Your day's plan in one tap | የዕለት እቅድዎ በአንድ ንክኪ |
| 0:06–0:13 | «ابدأ خطتك» | “Start your plan” | «እቅድዎን ይጀምሩ» |
| 0:13–0:22 | 🕌 📖 🏃 💼 🏡 📚 😴 | 🕌 📖 🏃 💼 🏡 📚 😴 | 🕌 📖 🏃 💼 🏡 📚 😴 |
| 0:22–0:30 | الكل مختار — ألغِ ما لا يناسبك | All ticked — untick what doesn't fit | ሁሉም ተመርጧል — የማይስማማውን ያንሱ |
| 0:30–0:37 | ألغِ «النوم المبكر» ← «أضف المختار» | Untick early sleep → “Add selected” | «ቀድሞ መተኛት»ን ያንሱ → «የተመረጡትን አክል» |
| 0:37–0:45 | يومك جاهز — عدّله متى شئت | Your day is ready — edit any time | ቀንዎ ዝግጁ ነው — በፈለጉ ጊዜ ያስተካክሉ |
| 0:45–0:52 | أو «أبنيها بنفسي» | Or “I'll build it myself” | ወይም «ራሴ እገነባዋለሁ» |
| 0:52–0:58 | غدًا: قراءة يومك | Tomorrow: reading your day | ነገ፦ ቀንዎን ማንበብ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P32 (Improvement): the prayer packs use fixed hours (e.g. 05:00) that don't follow real prayer times.
- WSH-P21 (Low): the Life Engine forces right-to-left even in English.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- All seven packs start ticked; you untick, not tick. The seventh pack is «😴 النوم المبكر».
- «أبنيها بنفسي» is narrated over the day view, not clicked (the starter disappears once a pack is added).
- A full suggestion plan: 🕌 05:00 and 17:00, 📖 05:20 and 20:00, 🏃 06:30, 💼 09:00–12:00, 🏡 19:30, 📚 21:00 (and 😴 22:00 if added).

Code: lib/screens/life_plan_screen.dart (_starter life_start_title/body/build_own, LifeSuggestionPicker onAdd → addSuggestions); lib/widgets/life_suggestion_picker.dart (all packs ticked, life_start_add_selected); lib/data/life_plan_suggestions.dart (kLifeSuggestionPacks); lib/repositories/life_plan_repository.dart (addSuggestions).
