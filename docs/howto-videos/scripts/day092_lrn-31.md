# Day 92 · LRN-31 · الفهم والتفسير / Understanding what you memorized

Amharic title: የሸመደዱትን መረዳት (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** حفظت الصفحة، فهل فهمتها؟ التطبيق يتابع الاثنين منفصلين.
- **English:** You memorized the page, but did you understand it? The app tracks both separately.
- **Amharic (needs native check):** ገጹን ሸመደዱት፣ ግን ተረዱት? መተግበሪያው ሁለቱንም ለየብቻ ይከታተላል።

## Before recording

- Two memorized pages that are not yet understood: in «كل ما حفظته» (day 102) press «حفظتها» on «صفحة 1» and «صفحة 2». Nothing else memorized is waiting.
- Reset after the take: the «فهمتها» row goes into the understanding_progress table; delete today's rows to film again.
- Mushaf home, Arabic UI.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | حفظت الصفحة، فهل فهمتها؟ التطبيق يتابع الاثنين منفصلين. | You memorized the page, but did you understand it? The app tracks both separately. |
| 0:06–0:13 | من «كل الأقسام» ابحث عن «الفهم» وافتح «الفهم والتفسير». | From “All sections”, search for “understanding” and open “Understanding and tafsir”. |
| 0:13–0:21 | في الأعلى «باقي صفحتان»، ثم أول صفحة حفظتها ولم تفهمها بعد: صفحة 1، سورة الفاتحة. | At the top, how many pages are left, then the first page you memorized but haven't understood: page 1, Al-Fatiha. |
| 0:21–0:29 | تحتها تفسير «المختصر» لآيات هذه الصفحة نفسها. اقرأه بهدوء. | Below it, al-Mukhtasar's tafsir of this very page's ayat. Read it calmly. |
| 0:29–0:36 | اكتب إن شئت في «ملاحظتك الخاصة»، وهي لك وحدك. | If you like, write in “Your private note”; it is for you alone. |
| 0:36–0:44 | ثم اضغط «فهمتها». تظهر الصفحة التالية، وينقص العدد واحدًا. | Then press “I understood it”. The next page appears, and the count drops by one. |
| 0:44–0:50 | وإن لم يبق شيء، تقول لك الشاشة إنك فهمت كل ما حفظته. | When nothing is left, the screen tells you that you understood all you memorized. |
| 0:50–0:55 | الحفظ والفهم خطوتان، ولكل منهما سجلّ. | Memorizing and understanding are two steps, each with its own record. |
| 0:55–1:00 | غدًا: العمل بالقرآن، درس صغير كل يوم. | Tomorrow: living the Quran, one small lesson a day. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu | search box | type `الفهم` | focused:  | 1.5 s | Type at a human pace; one result «الفهم والتفسير» shows. |
| 5 | 0:10.5 | Side menu | result «الفهم والتفسير» | click | text: الفهم والتفسير | 1.5 s | Menu closes and the section opens. |
| 6 | 0:13 | Understanding «الفهم» | line «باقي 2 صفحة» | hover | text: باقي | 3.5 s |  |
| 7 | 0:16.5 | Understanding | heading «صفحة 1 — سورة الفاتحة» | hover | text: صفحة 1 — | 4.5 s |  |
| 8 | 0:21 | Understanding | al-Mukhtasar paragraphs | hover | fraction: [0.5, 0.4] | 3.0 s |  |
| 9 | 0:24 | Understanding | paragraph list | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.45] | 5.0 s |  |
| 10 | 0:29 | Understanding | field «ملاحظتك الخاصة (اختياري)» | click | text: ملاحظتك الخاصة | 0.8 s |  |
| 11 | 0:30.5 | Understanding | note field | type `أراجع معنى الصراط المستقيم.` | focused:  | 5.0 s | Type at a human pace. |
| 12 | 0:37 | Understanding | button «فهمتها» | click | text: فهمتها | 3.0 s | Page 2 (البقرة) loads; the line reads «باقي 1 صفحة». |
| 13 | 0:40.5 | Understanding | heading «صفحة 2 — سورة البقرة» | hover | text: صفحة 2 — | 3.5 s |  |
| 14 | 0:44 | Understanding | (hold) | wait |  | 16.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | حفظت؟ والآن افهم | Memorized? Now understand | ሸመደዱ? አሁን ይረዱ |
| 0:06–0:13 | ابحث: «الفهم والتفسير» | Search: “Understanding and tafsir” | ይፈልጉ፦ «መረዳትና ተፍሲር» |
| 0:13–0:21 | «باقي … صفحة» • صفحة 1 — الفاتحة | “… pages left” • page 1 — Al-Fatiha | «… ገጽ ቀርቷል» • ገጽ 1 — አል-ፋቲሐ |
| 0:21–0:29 | تفسير «المختصر» لآيات الصفحة | al-Mukhtasar on the page's ayat | አል-ሙኽተሰር በገጹ አያዎች ላይ |
| 0:29–0:36 | «ملاحظتك الخاصة (اختياري)» | “Your private note (optional)” | «የግል ማስታወሻዎ (አማራጭ)» |
| 0:36–0:44 | «فهمتها» ← الصفحة التالية | “I understood it” → next page | «ተረዳሁት» → ቀጣዩ ገጽ |
| 0:44–0:50 | لا شيء ينتظر؟ أحسنت | Nothing waiting? Well done | ምንም የሚጠብቅ የለም? በርቱ |
| 0:50–0:55 | الحفظ والفهم: سجلّان | Memorizing, understanding: two records | መሸምደድና መረዳት፦ ሁለት መዝገቦች |
| 0:55–1:00 | غدًا: العمل بالقرآن | Tomorrow: living the Quran | ነገ፦ ቁርኣንን መተግበር |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P1 (High): the tafsir shown did not match the page — fixed on master (the query now filters by the page's ayah range).

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The empty-state message is only narrated; the take starts with two memorized pages so the flow fits in one minute.
- The app bar reads «الفهم»; the menu and search result read «الفهم والتفسير».
- Only al-Mukhtasar is offered and the page's own ayat are not shown (LRN-P27 improvement, not done yet).

Code: lib/screens/understanding_screen.dart (_load, _loadCurrent, _markUnderstood; step_understanding_title, x_pages_left, x_page_from_surah, x_private_note, x_understood, x_understanding_none); lib/repositories/understanding_repository.dart:44 (tafsirForUnit by ayah range); lib/services/app_feature_registry.dart:98.
