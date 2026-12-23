# Day 17 · RDR-8 · البحث في المصحف / Searching the Quran

Amharic title: በቁርኣን ውስጥ መፈለግ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ابحث في القرآن كله بكلمة، بلا تشكيل.
- **English:** Search the whole Quran with a word, no vowel marks needed.
- **Amharic (needs native check):** መላውን ቁርኣን በአንድ ቃል ይፈልጉ፤ አናባቢ ምልክቶች አያስፈልጉም።

## Before recording

- Mushaf home in Arabic, bars showing. Arabic keyboard layout ready (or paste «علم»).
- Do the first search after the app has been open a while, not on a first launch (RDR-P9, fixed in draft PR #24).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ابحث في القرآن كله بكلمة، بلا تشكيل. | Search the whole Quran with a word, no vowel marks needed. |
| 0:06–0:13 | افتح «قائمة المصحف» واضغط «البحث». يمكنك البحث برقم الصفحة أو الجزء أو الحزب، أو بالنص. | Open the “Mushaf menu” and tap “Search”. You can search by page, juzʼ or hizb number, or by text. |
| 0:13–0:22 | اكتب «علم»: تظهر الآيات، ولكل آية اسم السورة ورقمها، وفوقها سطر بعدد السور والآيات وتكرار الكلمة. | Type “ʿilm”: the ayat appear, each with its surah and number, and above them a line counting surahs, ayat and occurrences. |
| 0:22–0:30 | فعّل «بحث مطابق» لتجد الكلمة كاملة فقط، فتتغيّر النتائج والأعداد. | Turn on “Exact match” to find the whole word only; the results and counts change. |
| 0:30–0:38 | واكتب رقمًا مثل ١٢: تظهر ثلاث نتائج: صفحة ١٢، والجزء ١٢، والحزب ١٢. | Type a number like 12: three results appear: page 12, juzʼ 12 and hizb 12. |
| 0:38–0:46 | اضغط أي نتيجة فيفتح المصحف على صفحتها. | Tap any result and the Mushaf opens on its page. |
| 0:46–0:54 | وإن لم يوجد شيء ترى: «لا توجد نتائج». ويُفتح البحث أيضًا من زر البحث في الفهرس. | If nothing matches you see “No results”. Search also opens from the search button in the Index. |
| 0:54–1:00 | غدًا: اضغط على كلمة. | Tomorrow: tap a word. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | Mushaf menu | row «البحث» | click | text: البحث | 1.5 s |  |
| 4 | 0:10 | Search | empty state «ابحث عن طريق …» | hover | text: ابحث عن طريق | 3.0 s | The box «ابحث بالنصوص أو الأرقام» already has the cursor. |
| 5 | 0:13 | Search | search box | type `علم` | focused:  | 2.0 s | Results come 0.3 s after typing stops. |
| 6 | 0:16 | Search | count line «السور: … · الآيات: … · تكرار الكلمة: …» | hover | text: تكرار الكلمة | 3.0 s |  |
| 7 | 0:19 | Search | first result (surah · ayah, then the ayah text) | hover | fraction: [0.5, 0.32] | 3.0 s |  |
| 8 | 0:23 | Search | «بحث مطابق» round checkbox (left of the label) | click | offset_from_top_left_px: [42, 98] | 1.5 s | The label itself does not toggle; click the circle just to its left. Check the spot in the dry run. |
| 9 | 0:25 | Search | count line (smaller numbers now) | hover | text: تكرار الكلمة | 4.5 s |  |
| 10 | 0:30 | Search | search box | key `Ctrl+A` |  | 0.3 s |  |
| 11 | 0:31 | Search | search box | type `12` | focused:  | 1.5 s | Rows «صفحة ١٢», «الجزء 12», «الحزب 12». |
| 12 | 0:33 | Search | rows «الجزء 12» and «الحزب 12» | hover | text: الحزب 12 | 5.0 s |  |
| 13 | 0:39 | Search | row «صفحة ١٢» | click | text: صفحة ١٢ | 3.0 s | Search closes; the reader is on page 12. |
| 14 | 0:43 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.0 s |  |
| 15 | 0:44 | Mushaf menu | row «البحث» | click | text: البحث | 1.5 s |  |
| 16 | 0:46 | Search | search box | type `زكزكزك` | focused:  | 1.5 s |  |
| 17 | 0:48 | Search | «لا توجد نتائج.» | hover | text: لا توجد نتائج | 5.0 s |  |
| 18 | 0:54 | Search | back square button (left end of the top row) | click | offset_from_top_left_px: [39, 35] | 1.0 s |  |
| 19 | 0:55 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ابحث في القرآن كله — بلا تشكيل | Search the whole Quran — no vowel marks | መላውን ቁርኣን ይፈልጉ — ያለ አናባቢ ምልክቶች |
| 0:06–0:13 | ☰ ← «البحث»: صفحة • جزء • حزب • نص | ☰ → “Search”: page • juzʼ • hizb • text | ☰ → «ፍለጋ»፦ ገጽ • ጁዝእ • ሒዝብ • ጽሑፍ |
| 0:13–0:22 | «السور: … · الآيات: … · تكرار الكلمة: …» | “Surahs: … · Ayat: … · Occurrences: …” | «ሱራዎች፦ … · አንቀጾች፦ … · ድግግሞሽ፦ …» |
| 0:22–0:30 | «بحث مطابق»: الكلمة كاملة فقط | “Exact match”: whole word only | «ትክክለኛ ፍለጋ»፦ ሙሉ ቃል ብቻ |
| 0:30–0:38 | ١٢ ← صفحة • جزء • حزب | 12 → page • juzʼ • hizb | 12 → ገጽ • ጁዝእ • ሒዝብ |
| 0:38–0:46 | اضغط نتيجة لتفتح صفحتها | Tap a result to open its page | ገጹን ለመክፈት ውጤቱን ይንኩ |
| 0:46–0:54 | «لا توجد نتائج.» | “No results.” | «ምንም ውጤት የለም።» |
| 0:54–1:00 | غدًا: اضغط على كلمة | Tomorrow: tap a word | ነገ፦ ቃል ይንኩ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P9 (Medium): a failed search left the spinner up for good — fixed in draft PR #24 (it now shows «لا توجد نتائج»).
- RDR-P16 (Low): «الجزء 12» and «الحزب 12» use Western digits beside «صفحة ١٢».
- RDR-P24 (Improvement): no Ctrl+F shortcut into the search yet.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Reached from ☰ «قائمة المصحف» (draft PR #24 label).
- The search box and the back square have no tooltips; the script uses the focused box and the back button's position.

Code: lib/screens/mushaf_search_screen.dart (autofocus TextField hint mushaf_search_hint, 300 ms debounce, _NumberHit page/juz/hizb, search_exact Checkbox, search_counts, no_results, mushaf_search_by + mushaf_search_by_list, back MushafSquareButton); PR #24 try/catch in _run.
