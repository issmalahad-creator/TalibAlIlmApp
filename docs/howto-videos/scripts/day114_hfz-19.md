# Day 114 · HFZ-19 · خريطتك وخطوتك التالية / Mission results: your map and next step

Amharic title: ካርታዎና ቀጣዩ እርምጃዎ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أين أنت قوي؟ وأين أكبر فرصة لتتحسن الآن؟
- **English:** Where are you strong, and where is your biggest chance to improve right now?
- **Amharic (needs native check):** የት ጠንካራ ነዎት? አሁን ለመሻሻል ትልቁ ዕድልስ የት ነው?

## Before recording

- Needs draft PR #25 for the prep below.
- Results from day 113 (Quran 4 stars, Arabic 2, the rest 3; goal «أحفظ جزأين وأتقن الواسطية»): average 3.0, which suggests «متوسط».
- To show the suggested-level card, first set the journey to another level: «رحلتي» → «تعديل الخطة» → «مبتدئ» → «حفظ» (PR #25). The card appears only when the suggestion differs from the journey level.
- Start on «رسالتي» showing the results.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | أين أنت قوي؟ وأين أكبر فرصة لتتحسن الآن؟ | Where are you strong, and where is your biggest chance to improve right now? |
| 0:06–0:13 | في أعلى «رسالتي» يظهر هدفك خلال سنة في مربع أخضر. | At the top of My Mission your one-year goal shows in a green box. |
| 0:13–0:21 | ثم ثلاث بطاقات: «أقوى مجال»، و«أضعف مجال»، و«المتوسط». | Then three tiles: Strongest Area, Weakest Area and Average. |
| 0:21–0:29 | وتحتها «خريطتك»: حلقة لكل مجال بتقييمك من خمسة، وما تحبه محاط بإطار ذهبي. | Below is Your Map: a ring for each area with your rating out of five; the ones you love have a gold outline. |
| 0:29–0:37 | بطاقة «أكبر فرصة لتحسينك الآن: العربية». اضغط «ابدأ من هنا»، فيُفتح منهج العربية. ارجع. | The card “Your biggest opportunity to improve right now: Arabic”. Click “Start Here”, and the Arabic course opens. Go back. |
| 0:37–0:46 | وإن اختلف مستواك المقترح عن مستوى رحلتك ترى: «المستوى المقترح: متوسط — استخدمه؟». اضغط «استخدمه». | If the suggested level differs from your journey's, you see “Suggested level: Intermediate — use it?”. Click “Use It”. |
| 0:46–0:54 | و«أعد التقييم» يمحو النتائج فورًا ويبدأ الخطوات الأربع من جديد، فاضغطه حين تريد ذلك فعلًا. | “Reassess” erases the results at once and starts the four steps again, so click it only when you mean it. |
| 0:54–1:00 | غدًا: «خريطتي التعليمية». | Tomorrow: My learning map. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | My mission «رسالتي» › results | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | My mission › results | green box «🎯 هدفك خلال سنة» | hover | text: هدفك خلال سنة | 7.0 s |  |
| 3 | 0:13 | My mission › results | tile «أقوى مجال» (القرآن) | hover | text: أقوى مجال | 3.5 s |  |
| 4 | 0:17 | My mission › results | tile «أضعف مجال» (العربية) | hover | text: أضعف مجال | 3.5 s |  |
| 5 | 0:21 | My mission › results | header «خريطتك» and the six rings | hover | text: خريطتك | 7.5 s | Rings for القرآن and العربية have the gold outline (picked as interests). |
| 6 | 0:29 | My mission › results | list | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 1.5 s |  |
| 7 | 0:31 | My mission › results | button «ابدأ من هنا» | click | text: ابدأ من هنا | 1.5 s |  |
| 8 | 0:33 | Arabic course «منهج تعلم العربية» | app bar title | wait_for | text: منهج تعلم العربية | 1.5 s |  |
| 9 | 0:35 | Arabic course | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 10 | 0:38 | My mission › results | card «المستوى المقترح: متوسط — استخدمه؟» | hover | text: المستوى المقترح | 4.5 s |  |
| 11 | 0:43 | My mission › results | button «استخدمه» | click | text: استخدمه | 3.0 s | The journey level becomes «متوسط» and the card disappears. Text find: «استخدمه؟» in the card also contains it; use the button at the card's end. |
| 12 | 0:47 | My mission › results | button «أعد التقييم» | hover | text: أعد التقييم | 7.0 s | Hover only: clicking erases the results at once (HFZ-P7). |
| 13 | 0:54 | My mission › results | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | قوتك وأكبر فرصة للتحسن | Your strength and biggest chance to improve | ጥንካሬዎና ለመሻሻል ትልቁ ዕድል |
| 0:06–0:13 | «🎯 هدفك خلال سنة» | “🎯 Your goal within a year” | «🎯 በአንድ ዓመት ውስጥ ግብዎ» |
| 0:13–0:21 | أقوى • أضعف • المتوسط | Strongest • Weakest • Average | ጠንካራ • ደካማ • አማካይ |
| 0:21–0:29 | «خريطتك»: حلقة لكل مجال | “Your Map”: a ring per area | «ካርታዎ»፦ ለእያንዳንዱ ዘርፍ ቀለበት |
| 0:29–0:37 | «ابدأ من هنا» ← منهج العربية | “Start Here” → the Arabic course | «ከዚህ ይጀምሩ» → የዐረብኛ ትምህርት |
| 0:37–0:46 | «المستوى المقترح» ← «استخدمه» | “Suggested level” → “Use It” | «የተጠቆመ ደረጃ» → «ይጠቀሙበት» |
| 0:46–0:54 | «أعد التقييم» يمحو فورًا | “Reassess” erases at once | «እንደገና ይገምግሙ» ወዲያው ያጠፋል |
| 0:54–1:00 | غدًا: «خريطتي التعليمية» | Tomorrow: My learning map | ነገ፦ «የትምህርት ካርታዬ» |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P7 (Medium): «أعد التقييم» erases the mission and one-year goal with no confirmation.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- «أعد التقييم» is hovered, not clicked, because it erases the results with no confirmation (HFZ-P7).
- The prep uses PR #25's «تعديل الخطة» to set the journey to «مبتدئ», so the suggested-level card can be shown.
- Friday check: depends on draft PR #25 («تعديل الخطة» in the prep) and on HFZ-P7; if a confirm dialog is added to «أعد التقييم», it can be clicked on camera and cancelled.

Code: lib/screens/mission_screen.dart (_ResultsView: mission_one_year_goal_label, strongest_area_label, weakest_area_label, average_label, your_map_header, _AreaRing n/5 and gold border for interest, biggest_opportunity_prefix, start_here_action → _screenForArea('arabic') = ArabicCurriculumScreen, suggested_level_prefix + level_*_label + use_it_suffix_question, use_it_action → updateLevel, reassess_action → reset()); placement_repository.dart (suggestedLevel: avg ≤ 2 beginner, ≤ 3.5 intermediate); arabic_curriculum_screen.dart (x_arabic_title); PR #25 diff (editPlan).
