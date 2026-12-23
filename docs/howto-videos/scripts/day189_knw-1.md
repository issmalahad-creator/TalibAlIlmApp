# Day 189 · KNW-1 · الأربعون النووية: التصفح والحفظ / Forty Hadith: browse and mark memorized

Amharic title: አርባዑ ሐዲሶች፦ ማሰስና መሸምደድ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** الأحاديث الأربعون النووية في التطبيق، وتسجيل ما حفظته منها.
- **English:** The Forty Hadith of an-Nawawi in the app, and a record of the ones you memorized.
- **Amharic (needs native check):** የኢማም ነወዊ አርባ ሐዲሶች በመተግበሪያው፣ የሸመደዷቸውም መዝገብ።

Sources:
- Hadith 1 text is shown on screen only (not read aloud): assets/hadith/nawawi40.json, entry 1, as the app displays it.

## Before recording

- Windows, 540×960, Mushaf home.
- No hadith marked memorized (clear hadith_progress, or use a fresh profile), so the counter reads «0 من 42 حديثًا». The first mark earns no milestone (they start at 10).
- Keep hadith 1 marked memorized for day 193.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | الأحاديث الأربعون النووية في التطبيق، وتسجيل ما حفظته منها. | The Forty Hadith of an-Nawawi in the app, and a record of the ones you memorized. |
| 0:06–0:13 | اكتب «الأحاديث» في بحث القائمة، واضغط النتيجة. | Type Hadith in the menu search and click the result. |
| 0:13–0:20 | في الأعلى عدّاد: صفر من اثنين وأربعين حديثًا. | At the top a counter: zero of forty-two hadiths. |
| 0:20–0:28 | البطاقات من «الحديث 1» إلى «الحديث 42»، ودائرة فارغة لما لم تحفظه. | The cards run from Hadith 1 to Hadith 42, with an empty circle for those not memorized. |
| 0:28–0:37 | اضغط «الحديث 1»: يظهر نصه، وتحته «شجرة الحديث» و«زِن كلامًا عن هذا الحديث» و«حفظته». | Click Hadith 1: its text appears, with Hadith tree, Weigh words about this hadith, and I memorized it. |
| 0:37–0:45 | حفظته؟ اضغط «حفظته»: تصير الدائرة علامة خضراء، ويصير العدّاد واحدًا. | Memorized it? Press I memorized it: the circle turns into a green check and the counter becomes one. |
| 0:45–0:53 | وعند كل عشرة أحاديث، ثم عند الأربعين كاملة، تظهر لك بطاقة احتفال. | Every ten hadiths, and then the whole forty, bring a celebration card. |
| 0:53–1:00 | غدًا: «شجرة الحديث وأزرار المرور». | Tomorrow: the hadith tree and its walk controls. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.2 s |  |
| 2 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 3 | 0:08.2 | Side menu › search | search box | type `الأحاديث` | focused:  | 1.2 s | Type at a human pace, or paste. |
| 4 | 0:10 | Side menu › search | result «الأحاديث» | click | text: الأحاديث | 1.5 s | Click the result row in the list, not the text typed in the box. |
| 5 | 0:13.5 | «الأربعين النووية» | counter «0 من 42 حديثًا» | hover | text: من 42 حديثًا | 6.0 s |  |
| 6 | 0:20.5 | «الأربعين النووية» | list: wheel down | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 3.0 s |  |
| 7 | 0:24 | «الأربعين النووية» | list: wheel back up | scroll {'direction': 'up', 'clicks': 5} | fraction: [0.5, 0.6] | 3.0 s |  |
| 8 | 0:28 | «الأربعين النووية» | card «الحديث 1» | click | text: الحديث 1 | 2.5 s | The first card (a contains-match also fits «الحديث 10»–«الحديث 19» further down; take the top one). |
| 9 | 0:31 | «الحديث 1» expanded | button «شجرة الحديث» | hover | text: شجرة الحديث | 2.5 s |  |
| 10 | 0:34 | «الحديث 1» expanded | button «زِن كلامًا عن هذا الحديث» | hover | text: زِن كلامًا عن هذا الحديث | 3.0 s |  |
| 11 | 0:37.5 | «الحديث 1» expanded | button «حفظته» | click | text: حفظته | 2.5 s | The button goes away; the circle becomes a green check. |
| 12 | 0:41 | «الأربعين النووية» | counter «1 من 42 حديثًا» | hover | text: من 42 حديثًا | 4.0 s |  |
| 13 | 0:45.5 | «الحديث 1» expanded | card «الحديث 1» (collapse) | click | text: الحديث 1 | 7.0 s |  |
| 14 | 0:53 | «الأربعين النووية» | (hold) | wait |  | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الأربعون النووية وما حفظته | The Forty and what you memorized | አርባዎቹና የሸመደዱት |
| 0:06–0:13 | القائمة › «الأحاديث» | Menu › Hadith | ማውጫ › «ሐዲሥ» |
| 0:13–0:20 | «0 من 42 حديثًا» | 0 of 42 hadiths | ከ42 ሐዲሶች 0 |
| 0:20–0:28 | دائرة فارغة = لم تحفظه | Empty circle = not memorized | ባዶ ክብ = ያልተሸመደደ |
| 0:28–0:37 | النص • «شجرة الحديث» • «حفظته» | Text • Hadith tree • I memorized it | ጽሑፍ • «የሐዲሱ ዛፍ» • «ሸመደድኩት» |
| 0:37–0:45 | علامة خضراء • «1 من 42» | Green check • 1 of 42 | አረንጓዴ ምልክት • ከ42 1 |
| 0:45–0:53 | كل عشرة: احتفال | Every ten: a celebration | በየአሥሩ፦ ደስታ |
| 0:53–1:00 | غدًا: شجرة الحديث | Tomorrow: the hadith tree | ነገ፦ የሐዲሱ ዛፍ |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P2 (Medium): each hadith's commentary is loaded but never shown.
- KNW-P7 (Medium): «حفظته» cannot be undone.
- KNW-P8 (Medium): the title «الأربعين النووية» is Arabic in every language.
- KNW-P9 (Low): if the tree index fails to load, «شجرة الحديث» and «زِن كلامًا…» vanish silently.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Friday check: KNW-P2 and KNW-P7 (Medium) touch this screen; if a commentary block or an «unmark» control is added, re-script steps 3–4.
- The celebration is not shown: the first milestone comes at ten hadiths.
- The screen's title is «الأربعين النووية»; the menu item is «الأحاديث».

Code: lib/screens/hadith_screen.dart:45-68 (_load, _markMemorized), :72-85 (title, quiz icon «اختبر نفسك»), :90-145 (counter x_hadith_count, ExpansionTile, «شجرة الحديث», «زِن كلامًا عن هذا الحديث», «حفظته»); lib/repositories/milestone_repository.dart:45, :205-230.
