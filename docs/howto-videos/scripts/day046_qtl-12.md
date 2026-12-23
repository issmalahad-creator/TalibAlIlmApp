# Day 46 · QTL-12 · أعِد هذه الآية / Fix the ayat you missed

Amharic title: ያመለጡዎትን አንቀጾች ያስተካክሉ (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Android phone, not the Lenovo.

## Hook

- **Arabic:** أخطأت في آية؟ لا تُعد الصفحة كلها، أعد الآية وحدها.
- **English:** Got an ayah wrong? Don't redo the whole page, just that ayah.
- **Amharic (needs native check):** አንቀጽ ተሳሳቱ? ሙሉ ገጹን ሳይሆን ያንን አንቀጽ ብቻ ይድገሙ።

Sources:
- Page 604: recited live by the person recording; the narration quotes no ayah.

## Before recording

- Record on the Android phone, not the Lenovo (speech recognition, as day 45).
- Start on day 45's results screen for page 604: score shown, one ayah card with «فيها خطأ» (al-Falaq), and «لم تصل إليها: n كلمة» under the cards.
- Steps below are phone taps: find by text, or by screen fraction where noted.
- Stay on the screen at the end: day 47 opens the log from here.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | أخطأت في آية؟ لا تُعد الصفحة كلها، أعد الآية وحدها. | Got an ayah wrong? Don't redo the whole page, just that ayah. |
| 0:06–0:14 | تحت النتيجة بطاقة لكل آية: علامة صح و«تامّة»، أو تنبيه مع «فيها خطأ» أو «فيها زيادة». | Under the score, one card per ayah: a check and “complete”, or a warning with “has a mistake” or “has extra words”. |
| 0:14–0:21 | وإن توقفت قبل آخر الصفحة يظهر سطر «لم تصل إليها»، وهذه لا تُحسب خطأ. | If you stopped before the end of the page, a “not reached” line appears, and those don't count as mistakes. |
| 0:21–0:29 | في بطاقة الآية الخاطئة اضغط «أعِد هذه الآية». يستمع الهاتف لهذه الآية فقط. | On the card with the mistake, tap “Redo this ayah”. The phone listens for that ayah only. |
| 0:29–0:37 | اقرأها مرة أخرى بتأنٍّ، ثم اضغط «إيقاف»، فتتحدّث البطاقة والنتيجة. | Recite it again carefully, then tap “Stop”; the card and the score update. |
| 0:37–0:44 | ولا يُحفظ إلا ما قرأته فعلًا، فالكلمات التي لم تصل إليها لا تدخل سجلك. | Only what you actually recited is saved; words you didn't reach never enter your log. |
| 0:44–0:52 | وتحت النتيجة رابط «سجل أخطاء التسميع» لترى أخطاءك كلها. | Under the score is the “Recitation mistakes log” link, to see all your mistakes. |
| 0:52–0:58 | غدًا: سجل الأخطاء. | Tomorrow: the mistakes log. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Recitation results, phone | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Recitation results | ayah cards | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 2.0 s | On the phone: one short swipe up so the cards are in view. |
| 3 | 0:08 | Recitation results | card «تامّة» | hover | text: تامّة | 3.0 s |  |
| 4 | 0:11 | Recitation results | card «فيها خطأ» | hover | text: فيها خطأ | 3.0 s |  |
| 5 | 0:14 | Recitation results | line «لم تصل إليها: n كلمة — لا تُحسب خطأ» | hover | text: لم تصل إليها | 7.0 s |  |
| 6 | 0:21 | Recitation results | «أعِد هذه الآية» on the «فيها خطأ» card | click | text: أعِد هذه الآية | 2.0 s | «أستمع...» appears; only that ayah is listened for. |
| 7 | 0:23 | Recitation | status «أستمع» | wait_for | text: أستمع | 1.0 s |  |
| 8 | 0:24 | Recitation | (reciter recites the ayah correctly) | wait |  | 8.0 s |  |
| 9 | 0:32 | Recitation | red button «إيقاف» | click | text: إيقاف | 3.0 s |  |
| 10 | 0:35 | Recitation results | the card, now «تامّة», and the new «النتيجة» | hover | text: النتيجة | 9.0 s |  |
| 11 | 0:44 | Recitation results | link «سجل أخطاء التسميع» under the score | hover | text: سجل أخطاء التسميع | 14.0 s | Shown only while some ayah still has a mistake; if the redo fixed every ayah, the link is gone: say the line over the score. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | أعد الآية وحدها | Redo just that ayah | ያንን አንቀጽ ብቻ ይድገሙ |
| 0:06–0:14 | «تامّة» • «فيها خطأ» • «فيها زيادة» | “Complete” • “mistake” • “extra” | «ሙሉ» • «ስህተት አለው» • «ትርፍ አለው» |
| 0:14–0:21 | «لم تصل إليها» ليست خطأ | “Not reached” isn't a mistake | «ያልደረሱበት» ስህተት አይደለም |
| 0:21–0:29 | «أعِد هذه الآية» | “Redo this ayah” | «ይህን አንቀጽ ድገም» |
| 0:29–0:37 | اقرأ ← «إيقاف» ← تتحدّث النتيجة | Recite → “Stop” → score updates | ያንብቡ → «አቁም» → ውጤቱ ይዘምናል |
| 0:37–0:44 | يُحفظ ما قرأته فقط | Only what you recited is saved | ያነበቡት ብቻ ይቀመጣል |
| 0:44–0:52 | «سجل أخطاء التسميع» | “Recitation mistakes log” | «የንባብ ስህተቶች መዝገብ» |
| 0:52–0:58 | غدًا: سجل الأخطاء | Tomorrow: the mistakes log | ነገ፦ የስህተቶች መዝገብ |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P9 (Medium): no speech recognition on Windows; recorded on the phone.

## Windows vs Android

Android only for now (speech recognition), as day 45.

## Changed from the syllabus after checking the code

- The «سجل أخطاء التسميع» link appears under the score only while at least one ayah card is not «تامّة».

Code: lib/screens/page_recitation_screen.dart (_redoAyah :237-243, _buildAyahResults :361-394, _ayahOk / _ayahLabel :396-402, score + log link :470-482).
