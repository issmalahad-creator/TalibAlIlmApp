# Day 103 · HFZ-8 · المراجعة وتقييمها / Daily review and the three ratings

Amharic title: የዕለት ክለሳና ሦስቱ ደረጃዎች (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ما حفظته يُراجَع في وقته، وتقييمك يحدّد موعده التالي.
- **English:** What you memorized comes back on time, and your rating sets its next date.
- **Amharic (needs native check):** የሸመደዱት በጊዜው ይመለሳል፣ ደረጃዎም ቀጣዩን ቀን ይወስናል።

## Before recording

- Build with draft PR #25 (which includes PR #14) until both are merged: these days show «الحفظ» with one memorization record. Base data for days 96-103: in «الحفظ» tick the 22 short surahs «الضحى» … «الناس» and choose «حفظ قديم» in each dialog (their pages join review as established old hifz).
- The day before recording, mark three pages «حفظتها» in «كل ما حفظته» (for example pages 3, 4 and 5). They are due today at station 1.
- Aim for exactly three pages due today so the take ends on «أحسنت — أنجزت كل مراجعات اليوم»; old-hifz pages from the base data may add one or two (badge «منزل»): rate those «جيد» off camera first, or keep rating until the queue is empty.
- Optional: set a reward in «التزامي الشخصي» to show the green box at the end.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ما حفظته يُراجَع في وقته، وتقييمك يحدّد موعده التالي. | What you memorized comes back on time, and your rating sets its next date. |
| 0:06–0:13 | من «كل الأقسام» ابحث عن «مراجعة الحفظ» وافتحها. | From “All sections”, search for “Hifz review” and open it. |
| 0:13–0:21 | في الأعلى «باقي» وعدد الصفحات. البطاقة: رقم الصفحة، ونوعها سبق أو سبقي أو منزل، ومن أين إلى أين، وأول آية. | At the top, how many are left. The card: the page number, its type, where it runs from and to, and its first ayah. |
| 0:21–0:29 | سمّع الصفحة غيبًا، ثم تحت «قيّم مراجعتك» اضغط «ممتاز». ترتقي الصفحة مرحلة، وتأتي التالية. | Recite the page from memory, then under “Rate your review” press “Excellent”. The page moves up a stage, and the next one comes. |
| 0:29–0:36 | المراحل بعد يوم، ثم ثلاثة، وسبعة، وأربعة عشر، وثلاثين، وستين، ثم «راسخة» كل ثلاثين يومًا. | The stages come after one day, then three, seven, fourteen, thirty and sixty, then “Established” every thirty days. |
| 0:36–0:42 | و«جيد» يبقي الصفحة في مرحلتها، فتعود بعد مدّتها. | “Good” keeps the page at its stage, so it comes back after that stage's interval. |
| 0:42–0:50 | و«يحتاج مراجعة» يسألك عن الخطأ بالذات. اكتبه واضغط «تسجيل». تعود الصفحة بعد ثلاثة أيام، ويُحفظ خطؤك. | “Needs review” asks about the exact mistake. Write it and press “Record”. The page returns in three days, and your mistake is saved. |
| 0:50–0:56 | وحين تنتهي ترى «أحسنت — أنجزت كل مراجعات اليوم». | When you finish you see “Well done — you completed all of today's reviews”. |
| 0:56–1:01 | وكل مراجعة تسجّل يومك في «الحفظ» تلقائيًا. | And every review logs your day in “Memorization” by itself. |
| 1:01–1:06 | غدًا: الاحتفال بالشهادة ومشاركتها. | Tomorrow: the certificate celebration and sharing it. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu | search box | type `مراجعة الحفظ` | focused:  | 1.5 s | Type at a human pace; one result «مراجعة الحفظ» shows. |
| 5 | 0:10.5 | Side menu | result «مراجعة الحفظ» | click | text: مراجعة الحفظ | 1.5 s | Menu closes and the section opens. |
| 6 | 0:13 | Review «المراجعة» | line «باقي 3» | hover | text: باقي | 2.5 s |  |
| 7 | 0:16 | Review | card: «صفحة …», badge, line «من سورة … إلى سورة …», first ayah | hover | text: إلى سورة | 5.0 s |  |
| 8 | 0:21 | Review | prompt «قيّم مراجعتك:» | hover | text: قيّم مراجعتك | 3.5 s |  |
| 9 | 0:25 | Review | button «ممتاز» | click | text: ممتاز | 4.0 s | Next page slides in; «باقي 2». |
| 10 | 0:29 | Review | (hold) | wait |  | 7.0 s |  |
| 11 | 0:37 | Review | button «جيد» | click | text: جيد | 5.0 s | Next page; «باقي 1». |
| 12 | 0:42.5 | Review | button «يحتاج مراجعة» | click | text: يحتاج مراجعة | 1.5 s | Dialog «أي خطأ بالذات؟ (اختياري)», hint «مثلًا: تعثرت بآية ٥», field focused. |
| 13 | 0:44.5 | Review › note dialog | note field | type `تعثرت بآية ٣` | focused:  | 2.5 s | Enter does not submit (HFZ-P19); click «تسجيل». |
| 14 | 0:47.5 | Review › note dialog | button «تسجيل» | click | text: تسجيل | 2.5 s |  |
| 15 | 0:50 | Review | message «أحسنت — أنجزت كل مراجعات اليوم» | wait_for | text: أنجزت كل مراجعات اليوم | 6.0 s | With a reward set, a green box adds «قلت لنفسك: … — اذهب ونفّذها 🎉». |
| 16 | 0:56 | Review | (hold) | wait |  | 10.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | المراجعة في وقتها | Review on time | ክለሳ በጊዜው |
| 0:06–0:13 | ابحث: «مراجعة الحفظ» | Search: “Hifz review” | ይፈልጉ፦ «የሂፍዝ ክለሳ» |
| 0:13–0:21 | «باقي …» • صفحة • سبق/سبقي/منزل | “… left” • page • new/recent/old | «… ቀርቷል» • ገጽ • አዲስ/የቅርብ/የቆየ |
| 0:21–0:29 | «ممتاز» = مرحلة أعلى | “Excellent” = next stage | «እጅግ ጥሩ» = ቀጣይ ደረጃ |
| 0:29–0:36 | ١ • ٣ • ٧ • ١٤ • ٣٠ • ٦٠ يومًا | 1 • 3 • 7 • 14 • 30 • 60 days | 1 • 3 • 7 • 14 • 30 • 60 ቀናት |
| 0:36–0:42 | «جيد» = المرحلة نفسها | “Good” = same stage | «ጥሩ» = ያው ደረጃ |
| 0:42–0:50 | «يحتاج مراجعة» ← الخطأ ← «تسجيل» | “Needs review” → mistake → “Record” | «ክለሳ ያስፈልገዋል» → ስህተቱ → «መዝግብ» |
| 0:50–0:56 | «أحسنت — أنجزت كل مراجعات اليوم» | “Well done — all reviews done” | «በርቱ — የዛሬ ክለሳዎች ሁሉ ተጠናቀቁ» |
| 0:56–1:01 | المراجعة تسجّل يومك | A review logs your day | ክለሳ ቀንዎን ይመዘግባል |
| 1:01–1:06 | غدًا: الشهادة ومشاركتها | Tomorrow: the certificate | ነገ፦ ሰርተፍኬቱ |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P19 (Low): the card shows only the first ayah, with no way to open the page; the note dialog has no Cancel and Enter does not submit.
- HFZ-P1 (High): reviews did not count for the streak in «الحفظ» — fixed in draft PR #25.

## Windows vs Android

In the note dialog, Enter does not submit on Windows; click «تسجيل».

## Changed from the syllabus after checking the code

- Draft PR #25: every rating also logs today in «الحفظ» (streak); the station table and review rules are unchanged.
- «يحتاج مراجعة» drops the page to station 2 (3 days) and writes the note to mistake_log.
- The queue is today's due pages plus at most 5 older overdue ones.
- Friday check: PR #25 open — after merge re-check that a review here turns «الحفظ»'s button into «تم تسجيل اليوم ✓».

Code: lib/screens/review_screen.dart (review_title, remaining_count_prefix, page_word_prefix + hifz category badge, from_surah_prefix / to_surah_prefix, rate_your_review_prompt, rating_excellent / good / needs_review, _askForNote review_mistake_note_title / hint + record_action, completed_all_reviews_message, reward_reminder_prefix / suffix, no_reviews_due_message); lib/repositories/memorization_repository.dart (_stationDays [1,3,7,14,30,60], _needsReviewFallbackStation 2, recordReview → mistake_log, dueToday maxExtra 5); PR #25 memorization_repository.dart (_checkIn on review).
