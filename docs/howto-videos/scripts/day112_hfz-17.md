# Day 112 · HFZ-17 · الإتقان والروابط والتزامي / Journey dashboard: mastery, links, commitment

Amharic title: ብቃት፣ ማገናኛዎችና ቁርጠኝነቴ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** الحفظ وحده لا يكفي؛ رحلتي تقيس الإتقان بعد المراجعة.
- **English:** Memorizing alone isn't enough; My journey measures mastery after review.
- **Amharic (needs native check):** መሸምደድ ብቻ በቂ አይደለም፤ ጉዞዬ ከክለሳ በኋላ ብቃትን ይለካል።

## Before recording

- Same test profile, on «رحلتي». Scroll down to the mastery block before recording, or let the first step do it.
- The journey was started with the commitment «أراجع ما حفظت قبل النوم» (day 110).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | الحفظ وحده لا يكفي؛ رحلتي تقيس الإتقان بعد المراجعة. | Memorizing alone isn't enough; My journey measures mastery after review. |
| 0:06–0:15 | انزل في «رحلتي». نسبة «إتقان» وشريطها، ثم عدد الصفحات المتقنة تمامًا من ستمئة وأربع. | Scroll down in My journey. The mastery percentage and its bar, then the pages fully mastered out of 604. |
| 0:15–0:23 | والصفحة لا تُعدّ متقنة بمجرد «حفظتها»، بل بعد مراجعات متكررة ناجحة. | A page doesn't count as mastered just for “I memorized it”, only after repeated successful reviews. |
| 0:23–0:31 | ثم الأحزاب المكتملة، وما أضفته في ثلاثين يومًا، وأطول فترة استمرار، ونسبة نجاحك في المراجعة. | Then the completed hizbs, what you added in thirty days, your longest streak, and your review success rate. |
| 0:31–0:39 | تحتها أربعة أزرار: «شهاداتي»، و«خريطتي التعليمية»، و«رسالتي»، و«لوحة القيادة». | Below are four buttons: My Certificates, My Curriculum Map, My Mission and Command Center. |
| 0:39–0:45 | اضغط «خريطتي التعليمية» لترى مسارك كله، ثم ارجع. | Click My Curriculum Map to see your whole path, then go back. |
| 0:45–0:55 | وفي «التزامي الشخصي» اضغط «تعديل»، وغيّر النص، ثم «حفظ». | In My Personal Commitment click “Edit”, change the text, then “Save”. |
| 0:55–1:00 | غدًا: «رسالتي»، التقييم الذاتي. | Tomorrow: My Mission, the self-assessment. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | My journey «رحلتي» › dashboard | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | My journey | dashboard list | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 1.5 s | Stop when «% إتقان» is near the top. |
| 3 | 0:08 | My journey | «… إتقان» and its bar | hover | text: إتقان | 7.0 s |  |
| 4 | 0:16 | My journey | «… من 604 صفحة متقنة تمامًا …» | hover | text: صفحة متقنة تمامًا | 7.0 s |  |
| 5 | 0:24 | My journey | lines «بالحزب: …» and «قبل 30 يومًا كان لديك …» | hover | text: بالحزب | 7.0 s | The review-success line shows only once there are rated reviews. |
| 6 | 0:31 | My journey | list | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 2.0 s | Bring the four buttons and the commitment box into view. |
| 7 | 0:33.5 | My journey | button «🎯 رسالتي» | hover | text: رسالتي | 5.0 s |  |
| 8 | 0:39 | My journey | button «خريطتي التعليمية» | click | text: خريطتي التعليمية | 1.5 s |  |
| 9 | 0:41 | Curriculum map «خريطتي التعليمية» | (map loads) | wait |  | 2.0 s |  |
| 10 | 0:43 | Curriculum map | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 11 | 0:45.5 | My journey | «تعديل» in the box «التزامي الشخصي» | click | text: تعديل | 1.5 s | With PR #25 «تعديل الخطة» also contains «تعديل»: use the small button inside the commitment box (bottom of the list). |
| 12 | 0:47.5 | Dialog «التزامي الشخصي» | text box | click | fraction: [0.5, 0.5] | 0.5 s |  |
| 13 | 0:48.5 | Dialog «التزامي الشخصي» | text box | key `Ctrl+A` | focused:  | 0.3 s |  |
| 14 | 0:49 | Dialog «التزامي الشخصي» | text box | type `أراجع ما حفظت قبل النوم وبعد الفجر` | focused:  | 2.5 s |  |
| 15 | 0:52 | Dialog «التزامي الشخصي» | button «حفظ» | click | text: حفظ | 3.0 s | The box shows the new text. |
| 16 | 0:55 | My journey | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الإتقان بعد المراجعة، لا الحفظ وحده | Mastery after review, not memorizing alone | ብቃት ከክለሳ በኋላ፣ መሸምደድ ብቻ አይደለም |
| 0:06–0:15 | «% إتقان» • من 604 صفحة | “% Mastery” • out of 604 pages | «% ብቃት» • ከ604 ገጾች |
| 0:15–0:23 | متقنة = مراجعات ناجحة متكررة | Mastered = repeated good reviews | የተካነ = ደጋግሞ የተሳካ ክለሳ |
| 0:23–0:31 | الأحزاب • 30 يومًا • الاستمرار • النجاح | Hizbs • 30 days • streak • success | ሂዝብ • 30 ቀን • ተከታታይነት • ስኬት |
| 0:31–0:39 | أربعة روابط | Four links | አራት ማገናኛዎች |
| 0:39–0:45 | «خريطتي التعليمية» ثم رجوع | My Curriculum Map, then back | የትምህርት ካርታዬ፣ ከዚያ ተመለስ |
| 0:45–0:55 | «التزامي الشخصي» ← «تعديل» ← «حفظ» | My Personal Commitment → Edit → Save | የግል ቁርጠኝነቴ → አርትዕ → አስቀምጥ |
| 0:55–1:00 | غدًا: «رسالتي» | Tomorrow: My Mission | ነገ፦ «ተልእኮዬ» |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P1 (High): pages ticked in «الحفظ» never counted towards mastery — fixed in draft PR #25 (old hifz is added as established pages).

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- «شهاداتي», «رسالتي» and «لوحة القيادة» are pointed at, not opened (they have their own videos); only «خريطتي التعليمية» is opened and closed.
- The box title in the app is «التزامي الشخصي»; an empty one reads «لم تكتب التزامًا بعد».
- Friday check: with draft PR #25 merged, a text find for «تعديل» also matches «تعديل الخطة» higher up; confirm the commitment box's button is the one clicked.

Code: lib/screens/journey_screen.dart (mastery_percent_label, pages_fully_mastered_suffix, hizb_completed_prefix/suffix, days_ago_had_pages_prefix, added_since_then_prefix, pages_since_then_suffix, longest_streak_label, review_success_rate_prefix, excellent_good_label, my_certificates_label, my_curriculum_map_label, my_mission_label «🎯 رسالتي», command_center_label, personal_commitment_label «التزامي الشخصي», no_commitment_yet, edit_action, _editCommitment cancel/save); lib/screens/curriculum_map_screen.dart (curriculum_map_title).
