# Day 39 · QTL-5 · بطاقة الختمة أثناء القراءة / Use your khatma card while reading

Amharic title: በንባብ ጊዜ የኸትማ ካርድዎን ይጠቀሙ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** سجّل تقدّمك في الختمة بلمسة واحدة، من الصفحة التي أنت عليها.
- **English:** Record your khatma progress in one tap, from the page you are on.
- **Amharic (needs native check):** የኸትማ እድገትዎን ካሉበት ገጽ በአንድ ንክኪ ይመዝግቡ።

## Before recording

- Mushaf home in Arabic, top bar showing, on page 5. The day-35 plan (whole Mushaf, 30 days) has nothing recorded yet; day 37's «ختمة رمضان» also exists.
- Record on the day the plan was made (21 pages today). If days have passed, the wird box shows another end page: type that page at 42 s instead of 21.
- Text finds hit the first card (the day-35 plan); «ختمة رمضان» is below it.
- Afterwards the plan stands at page 21; days 40-41 don't depend on it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | سجّل تقدّمك في الختمة بلمسة واحدة، من الصفحة التي أنت عليها. | Record your khatma progress in one tap, from the page you are on. |
| 0:06–0:14 | وأنت على الصفحة الخامسة في المصحف، اضغط زر الراية لتفتح «الختمات». | While on page five of the Mushaf, press the flag button to open “Completion Plans”. |
| 0:14–0:23 | على البطاقة مصحف مجسّم، وشارة تخبرك: متقدّم أو حسب الخطة أو متأخر قليلًا، ثم النسبة وعدد الصفحات. | The card has a 3D Mushaf and a badge: ahead, on track or a little behind, then the percentage and page count. |
| 0:23–0:31 | وفي مربع «ورد اليوم» صفحاتك بالضبط: «من ص 1 إلى ص 21»، وبجانبه الأيام الباقية. | The “Today's portion” box gives your exact pages, “Page 1 to 21”, with the days left beside it. |
| 0:31–0:39 | اضغط «قرأت حتى ص 5»: ترتفع النسبة، ويبدأ ورد اليوم من الصفحة السادسة. | Press “Read up to p. 5”: the percentage rises and today's portion now starts at page six. |
| 0:39–0:48 | قرأت في مصحف ورقي؟ اضغط «صفحة أخرى»، واكتب رقم الصفحة في «سجّل موضعك»، ثم زر الإدخال. | Read in a paper Mushaf? Press “Another page”, type the page in “Record your position”, then Enter. |
| 0:48–0:55 | كتبنا 21، فاكتمل الورد: «أتممت ورد اليوم ✓». ولا تُقبل صفحة خارج ختمتك. | We typed 21, so the portion is done: “Today's portion completed ✓”. A page outside your khatma is refused. |
| 0:55–1:04 | اضغط «تابع القراءة» فيُغلق كل شيء، ويفتح المصحف على الصفحة التالية. غدًا: قائمة الأوراد. | Press “Continue reading”: everything closes and the Mushaf opens on the next page. Tomorrow: the portions list. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 5 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | flag button «الختمات» | click | name: الختمات (fallback [-464, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | «الختمات» sheet | first card's wird box | wait_for | text: ورد اليوم | 2.0 s |  |
| 4 | 0:14 | «الختمات» sheet | badge, % and «0 من 604» | hover | text: من 604 | 8.0 s | Move from the 3D book to the badge, the % and the page-edge bar. |
| 5 | 0:23 | «الختمات» sheet | line «من ص 1 إلى ص 21» and «باقي … يوم» | hover | text: من ص 1 إلى ص | 7.0 s |  |
| 6 | 0:31 | «الختمات» sheet | button «قرأت حتى ص 5» | click | text: قرأت حتى ص 5 | 3.0 s | Shown only for a page ahead of what is recorded and inside the plan (RDR-P2 fix). |
| 7 | 0:34 | «الختمات» sheet | line «من ص 6 إلى ص 21» | hover | text: من ص 6 | 5.0 s |  |
| 8 | 0:39 | «الختمات» sheet | text button «صفحة أخرى» | click | text: صفحة أخرى | 2.0 s | A field «سجّل موضعك» opens with the cursor in it. |
| 9 | 0:42 | «الختمات» sheet | field «سجّل موضعك» | type `21` | focused:  | 2.0 s |  |
| 10 | 0:45 | «الختمات» sheet | field «سجّل موضعك» | key `Enter` |  | 3.0 s |  |
| 11 | 0:48 | «الختمات» sheet | line «أتممت ورد اليوم ✓» | hover | text: أتممت ورد اليوم | 7.0 s |  |
| 12 | 0:55 | «الختمات» sheet | button «تابع القراءة» | click | text: تابع القراءة | 2.0 s | Sheet closes; the reader jumps to page 22. |
| 13 | 0:58 | Mushaf, page 22 | page | hover | fraction: [0.5, 0.5] | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | تقدّمك بلمسة واحدة | Your progress in one tap | እድገትዎ በአንድ ንክኪ |
| 0:06–0:14 | الصفحة 5 ← زر الراية | Page 5 → flag button | ገጽ 5 → የሰንደቅ ቁልፍ |
| 0:14–0:23 | الشارة • النسبة • الصفحات | Badge • percentage • pages | ምልክት • መቶኛ • ገጾች |
| 0:23–0:31 | «ورد اليوم»: من ص 1 إلى ص 21 | “Today's portion”: page 1 to 21 | «የዛሬ ድርሻ»፦ ከገጽ 1 እስከ 21 |
| 0:31–0:39 | «قرأت حتى ص 5» | “Read up to p. 5” | «እስከ ገጽ 5 አንብቤያለሁ» |
| 0:39–0:48 | «صفحة أخرى» ← اكتب الرقم | “Another page” → type the number | «ሌላ ገጽ» → ቁጥሩን ይጻፉ |
| 0:48–0:55 | «أتممت ورد اليوم ✓» | “Today's portion completed ✓” | «የዛሬውን ድርሻ ጨርሻለሁ ✓» |
| 0:55–1:04 | «تابع القراءة» • غدًا: قائمة الأوراد | “Continue reading” • Tomorrow: portions list | «ንባብ ቀጥል» • ነገ፦ የክፍሎች ዝርዝር |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P2 (High): a khatma card could record a page outside the khatma — fixed (PR #19, merged): «قرأت حتى» shows only for a page ahead inside the plan, and «صفحة أخرى» answers «اكتب صفحة بين 1 و604».

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- «قرأت حتى ص N» appears only when page N is after the recorded page and inside the plan (khatmHintIsRecordable), so the video starts on page 5 with nothing recorded.
- A typed page outside the plan is refused with «اكتب صفحة بين 1 و604»; the field takes up to 3 digits.
- Friday check: the khatma card is in FIX_PLAN's High items (RDR-P2); confirm the badge text and the «قرأت حتى» button after any change to khatm_goal_card_3d.dart.

Code: lib/widgets/khatm/khatm_goal_card_3d.dart (_lastPage :63, _submitTyped :83-100, badge :113-117, wird box khatm_wird_range / khatm_completed_today_label :170-194, «تابع القراءة» :197-212, «قرأت حتى» :214-232, «صفحة أخرى» field :234-262, khatmHintIsRecordable :280); lib/widgets/completion_goal_list_view.dart (_recordProgress :808-811).
