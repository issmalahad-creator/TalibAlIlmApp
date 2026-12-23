# Day 206 · KNW-18 · العقيدة الواسطية / Al-Aqidah al-Wasitiyyah: memorize and quiz

Amharic title: አል-ዐቂዳ አል-ዋሲጢያ፦ ሸምድድና ራስህን ፈትን (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** احفظ متن العقيدة الواسطية مقطعًا مقطعًا، ثم اختبر نفسك: ما المقطع التالي؟
- **English:** Memorize al-Wasitiyyah passage by passage, then test yourself: what comes next?
- **Amharic (needs native check):** አል-ዋሲጢያን ክፍል በክፍል ሸምድዱ፤ ከዚያ ራስዎን ይፈትኑ፦ ቀጣዩ ምንድነው?

Sources:
- No text is read aloud. The passages on screen are the app's own text of al-Aqidah al-Wasitiyyah (82 sections), assets/aqeedah/wasitiyyah.json, shown and named only.

## Before recording

- App open on the Mushaf home, Arabic.
- Use a test profile with no Wasitiyyah passage memorized: «حفظته» cannot be undone (KNW-P7), so the tap in this video is permanent.
- After recording: passage 1 stays memorized and is enrolled in spaced review (it will show in «مراجعتك اليوم» later).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | احفظ متن العقيدة الواسطية مقطعًا مقطعًا، ثم اختبر نفسك. | Memorize al-Wasitiyyah passage by passage, then test yourself. |
| 0:06–0:13 | افتح «كل الأقسام»، واكتب «الواسطية»، ثم افتح «العقيدة الواسطية». | Open “All sections”, type “Wasitiyyah”, then open “Al-Aqidah al-Wasitiyyah”. |
| 0:13–0:21 | في الأعلى عدّاد: صفر من اثنين وثمانين مقطعًا. وتحته بطاقات المقاطع: «مقطع ١»، «مقطع ٢»، بنصّها كاملًا. | At the top is a counter: 0 of 82 passages. Below are the passage cards, “Passage 1”, “Passage 2”, with their full text. |
| 0:21–0:29 | إذا حفظت المقطع فاضغط «حفظته» تحته: تصير الدائرة علامة خضراء، ويزيد العدّاد. | When you have memorized a passage, tap “I memorized it” under it: the circle turns into a green check and the counter goes up. |
| 0:29–0:36 | الآن اضغط أيقونة «اختبر نفسك» أعلى الشاشة. | Now tap the “Test yourself” icon at the top. |
| 0:36–0:44 | يعرض لك مقطعًا حفظته، ويسأل: «ما المقطع التالي؟». تذكّره أولًا، ثم اضغط «أظهر الإجابة». | It shows a passage you memorized and asks: “What is the next passage?” Recall it first, then tap “Show the answer”. |
| 0:44–0:53 | ثم كن صادقًا: «كنت أعرفه» أو «أحتاج مراجعة». يظهر تشجيع قصير، ويأتي سؤال جديد. | Then be honest: “I knew it” or “I need to review”. A short note appears, and a new question comes. |
| 0:53–1:00 | غدًا: زاد المعاد، فصول السيرة والكتاب كاملًا. | Tomorrow: Zad al-Ma'ad, the Seerah chapters and the full book. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `الواسطية` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10.5 | Side menu › search | result «العقيدة الواسطية» | click | text: العقيدة الواسطية | 1.5 s | Menu closes and the section opens. |
| 6 | 0:12.5 | Wasitiyyah «العقيدة الواسطية» | app bar title | wait_for | text: العقيدة الواسطية | 0.5 s | First open imports the text; wait for «جاري فتح الكتاب…» to go. |
| 7 | 0:14 | Wasitiyyah | counter «0 من 82 مقطعًا» | hover | text: من 82 مقطعًا | 3.0 s |  |
| 8 | 0:17.5 | Wasitiyyah | card «مقطع 1» (label and text) | hover | text: مقطع 1 | 3.5 s |  |
| 9 | 0:22 | Wasitiyyah | button «حفظته» under passage 1 | hover | text: حفظته | 2.0 s | The first «حفظته» on screen is passage 1's. |
| 10 | 0:24.5 | Wasitiyyah | button «حفظته» under passage 1 | click | text: حفظته | 4.0 s | Permanent (KNW-P7). The circle becomes a green check, the button goes, the counter reads «1 من 82 مقطعًا». |
| 11 | 0:30 | Wasitiyyah | quiz icon «اختبر نفسك» (left end of the app bar) | click | name: اختبر نفسك (fallback [-512, 28] px from top-right) | 2.0 s |  |
| 12 | 0:33 | Quiz «اختبر نفسك — الواسطية» | title and the memorized passage box | wait_for | text: ما المقطع التالي؟ | 3.0 s | With only passage 1 memorized, the question is always passage 1; the answer is passage 2 («أما بعد:»). |
| 13 | 0:40 | Quiz | button «أظهر الإجابة» | click | text: أظهر الإجابة | 4.0 s | The next passage appears in a green box. |
| 14 | 0:45 | Quiz | buttons «أحتاج مراجعة» and «كنت أعرفه» | hover | text: أحتاج مراجعة | 2.5 s |  |
| 15 | 0:48 | Quiz | button «كنت أعرفه» | click | text: كنت أعرفه | 5.0 s | Snackbar «أحسنت 🌱»; a new question loads (the same passage again). |
| 16 | 0:53 | Quiz | (hold) | wait |  | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الواسطية: احفظ واختبر نفسك | Al-Wasitiyyah: memorize and test yourself | ዋሲጢያ፦ ሸምድዱና ራስዎን ይፈትኑ |
| 0:06–0:13 | «كل الأقسام» ← «العقيدة الواسطية» | “All sections” → “Al-Aqidah al-Wasitiyyah” | «ሁሉም ክፍሎች» → «አል-ዐቂዳ አል-ዋሲጢያ» |
| 0:13–0:21 | «٠ من ٨٢ مقطعًا» | “0 of 82 passages” | «ከ82 ክፍሎች 0» |
| 0:21–0:29 | «حفظته» ← علامة خضراء | “I memorized it” → green check | «ሸመደድኩት» → አረንጓዴ ምልክት |
| 0:29–0:36 | أيقونة «اختبر نفسك» | The “Test yourself” icon | «ራስህን ፈትን» አዶ |
| 0:36–0:44 | «ما المقطع التالي؟» ← «أظهر الإجابة» | “What is the next passage?” → “Show the answer” | «ቀጣዩ ክፍል ምንድነው?» → «መልሱን አሳይ» |
| 0:44–0:53 | «كنت أعرفه» أو «أحتاج مراجعة» | “I knew it” or “I need to review” | «አውቀው ነበር» ወይም «መከለስ ያስፈልገኛል» |
| 0:53–1:00 | غدًا: زاد المعاد | Tomorrow: Zad al-Ma'ad | ነገ፦ ዛድ አል-መዓድ |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P7 (Medium): «حفظته» can't be undone, and there is no confirm.
- KNW-P8 (Medium): the app-bar title «العقيدة الواسطية» is hardcoded Arabic, even in English or Amharic.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The counter reads «{n} من 82 مقطعًا» (82 sections in the app's text).
- The memorized mark is a green check icon beside «مقطع n»; the «حفظته» button disappears after the tap.
- Filmed with one memorized passage, so the quiz is predictable (passage 1 → «أما بعد:»).

Code: lib/screens/wasitiyyah_screen.dart (_markMemorized, quiz IconButton tooltip mq_title, x_passages_count, x_passage_n, x_memorized_it); lib/screens/wasitiyyah_quiz_screen.dart (_loadQuestion candidates, qz_wasit_title, qz_next_passage, qz_show_answer, mq_need_review / qz_knew_it, _selfReport snackbar mq_good / qz_review_today); lib/repositories/wasitiyyah_repository.dart (markMemorized → startReviewing); lib/services/quran_import_service.dart:_importWasitiyyah; lib/services/app_feature_registry.dart (wasitiyyah names).
