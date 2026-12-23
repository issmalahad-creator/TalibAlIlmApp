# Day 105 · HFZ-10 · مراجعتي / One list of everything due

Amharic title: የሚደርስ ሁሉ በአንድ ዝርዝር (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كل ما يستحق المراجعة اليوم، في قائمة واحدة.
- **English:** Everything due for review today, in one list.
- **Amharic (needs native check):** ዛሬ ሊከለስ የሚገባው ሁሉ በአንድ ዝርዝር።

## Before recording

- Test profile with reviews due today: Quran pages due (mark pages «حفظتها» at least one day before recording; first review comes the next day) and at least one hadith due in the Forty Hadith self-test. More pillars (العقيدة, الأذكار, the trees) are a bonus.
- With PR #25, surahs added as «حفظ قديم» get first reviews spread over 30 days, so a few may already be due.
- Start on the Mushaf home.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كل ما يستحق المراجعة اليوم، في قائمة واحدة. | Everything due for review today, in one list. |
| 0:06–0:14 | افتح «مراجعتي» من القائمة. يظهر «جاري تجميع مراجعتك...» لحظة، ثم العنوان «مراجعتك اليوم». | Open My review from the menu. “Assembling your review...” shows briefly, then the title “Today's Review”. |
| 0:14–0:24 | بطاقة لكل مجال فيه شيء مستحق: القرآن، والحديث، والعقيدة، والأذكار، وشجرة أصول التفسير، والمشجَّرات. | One card for each area with something due: Quran, hadith, aqeedah, adhkar, the tafsir principles tree and the knowledge trees. |
| 0:24–0:32 | الرقم بجانب العنوان عدد المستحق، وتحته سطران للمعاينة، ثم «و٣ غيرها» مثلًا. | The number beside the title is how many are due; below are two preview lines, then “and 3 more”, for example. |
| 0:32–0:40 | اضغط «القرآن»: تُفتح «المراجعة» بصفحاتك المستحقة. ارجع، فتُحدَّث الأعداد. | Click Quran: Review opens with your due pages. Go back, and the counts refresh. |
| 0:40–0:48 | واضغط «الحديث — الأربعين النووية»: يُفتح اختبار الحديث. ارجع مرة أخرى. | Click “Hadith — al-Arbain al-Nawawiyyah”: the hadith self-test opens. Go back again. |
| 0:48–0:55 | وإن لم يبق شيء ترى: «لا شيء يستحق المراجعة الآن — أحسنت». | When nothing is left you see: “Nothing due for review right now — well done”. |
| 0:55–1:00 | غدًا: «جلسة اليوم»، ست خطوات يومية. | Tomorrow: Today's session, six daily steps. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `مراجعتي` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10 | Side menu › search | result «مراجعتي» | click | text: مراجعتي | 1.5 s | Menu closes and the section opens. |
| 6 | 0:11 | My review «مراجعتك اليوم» | app bar title | wait_for | text: مراجعتك اليوم | 3.0 s |  |
| 7 | 0:14 | My review | first pillar card | hover | fraction: [0.5, 0.2] | 10.0 s |  |
| 8 | 0:24 | My review | count badge and preview lines of the hadith card | hover | text: الحديث — الأربعين النووية | 8.0 s | The Quran card has a count but no preview lines; hadith, aqeedah and adhkar cards show them. |
| 9 | 0:32 | My review | card «القرآن» | click | text: القرآن | 1.5 s | Opens «المراجعة». |
| 10 | 0:34 | Review «المراجعة» | app bar title | wait_for | text: المراجعة | 3.0 s |  |
| 11 | 0:37 | Review | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 3.0 s |  |
| 12 | 0:41 | My review | card «الحديث — الأربعين النووية» | click | text: الحديث — الأربعين النووية | 1.5 s |  |
| 13 | 0:43 | Hadith self-test «اختبر نفسك — الأربعين» | app bar title | wait_for | text: اختبر نفسك — الأربعين | 2.0 s |  |
| 14 | 0:46 | Hadith self-test | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 15 | 0:48 | My review | (hold) | wait |  | 12.0 s | The empty message is only narrated, not shown, unless your test profile has nothing due. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل المستحق في قائمة واحدة | Everything due in one list | የሚደርስ ሁሉ በአንድ ዝርዝር |
| 0:06–0:14 | «مراجعتي» ← «مراجعتك اليوم» | My review → Today's Review | የእኔ ክለሳ → የዛሬ ክለሳ |
| 0:14–0:24 | بطاقة لكل مجال فيه مستحق | A card per area with items due | የሚደርስ ላለው ለእያንዳንዱ ዘርፍ ካርድ |
| 0:24–0:32 | العدد • سطران • «و٣ غيرها» | Count • two lines • “and 3 more” | ብዛት • ሁለት መስመር • «እና 3 ሌሎች» |
| 0:32–0:40 | «القرآن» يفتح «المراجعة» | Quran opens Review | «ቁርኣን» «ክለሳ»ን ይከፍታል |
| 0:40–0:48 | الحديث يفتح اختبار الأربعين | Hadith opens the Forty test | ሐዲስ የአርባውን ፈተና ይከፍታል |
| 0:48–0:55 | لا شيء مستحق؟ «أحسنت» | Nothing due? “Well done” | ምንም የለም? «ጎበዝ» |
| 0:55–1:00 | غدًا: «جلسة اليوم» | Tomorrow: Today's session | ነገ፦ «የዛሬ ክፍለ ጊዜ» |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P16 (Low): the empty state's button says «احفظ آية الآن» but opens «جدول الحفظ».
- HFZ-P17 (Low): refresh is a touch pull only; on Windows the list refreshes when you come back from a card.

## Windows vs Android

Pull-to-refresh works on the phone only; on Windows the counts reload when you come back from a card.

## Changed from the syllabus after checking the code

- A pillar card appears only when it has something due; the Quran card shows a count but no preview lines.
- The empty-state button is narrated only (HFZ-P16), not clicked.

Code: lib/screens/knowledge_review_screen.dart (knowledge_review_title, assembling_review_message, pillar conditions, and_conjunction_prefix + others_more_suffix, _EmptyState nothing_to_review_message / empty_open_hifz_plan); lib/screens/review_screen.dart (review_title); lib/screens/hadith_quiz_screen.dart (qz_hadith_title); app_feature_registry.dart feat_knowledge_review.
