# Day 54 · QTL-20 · البحث في القرآن مع التفسير / Search the Quran with tafsir

Amharic title: ቁርኣንን ከተፍሲር ጋር መፈለግ (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ابحث في القرآن بكلمة أو برقم آية، واقرأ تفسيرها في المكان نفسه.
- **English:** Search the Quran by a word or an ayah number, and read its tafsir right there.
- **Amharic (needs native check):** ቁርኣንን በቃል ወይም በአንቀጽ ቁጥር ይፈልጉ፣ ተፍሲሩንም እዚያው ያንብቡ።

Sources:
- Al-Baqara 2:255 (Ayat al-Kursi): named and shown on screen from the app's own data; not read out.

## Before recording

- Start on «ورد اليوم» with «مسار السلوك مع ابن القيّم» selected (left by day 53).
- Page 42 not yet in memorization (its «احفظ هذه الصفحة» snackbar is the end of the video). This marks page 42 memorized today.
- Don't click a result card's body: it closes the search and returns to «ورد اليوم» (QTL-P13).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ابحث في القرآن بكلمة أو برقم آية، واقرأ تفسيرها في المكان نفسه. | Search the Quran by a word or an ayah number, and read its tafsir right there. |
| 0:06–0:13 | في «ورد اليوم» اختر «مسار تدبّر مع ابن كثير»، واضغط بند قراءة التفسير. | In “Today's wird”, choose the Ibn Kathir reflection path and tap the tafsir reading item. |
| 0:13–0:20 | تفتح «البحث في القرآن» والمؤشر في المربع، ولا حاجة للتشكيل. | “Search the Quran” opens with the cursor in the box, and no vowel marks are needed. |
| 0:20–0:28 | اكتب «الصبر»: بعد لحظة يظهر عدد النتائج، ثم بطاقة لكل آية بسورتها ورقمها وصفحتها. | Type “patience”: a moment later the number of results appears, then a card per ayah with its surah, number and page. |
| 0:28–0:35 | أو اكتب السورة ورقم الآية، «البقرة 255»، فتظهر آية الكرسي وحدها. | Or type the surah and ayah number, “al-Baqara 255”, and Ayat al-Kursi appears alone. |
| 0:35–0:43 | اضغط عنوان التفسير في البطاقة، «التفسير المختصر»، فيتّسع نصّه تحت الآية. | Tap the tafsir title on the card, “al-Mukhtasar”, and its text opens under the ayah. |
| 0:43–0:50 | ومن «اللغة:» اختر English، فيصير «التفسير:» ترجمة إنجليزية. وللعربية خمسة تفاسير. | From “Language:” pick English and “Tafsir:” becomes an English translation. Arabic has five tafsirs. |
| 0:50–0:58 | واضغط «احفظ هذه الصفحة»: تُسجَّل صفحة الآية في حفظك، وتظهر في مراجعاتك القادمة. | Press “Memorize this page”: the ayah's page joins your memorization and shows up in your next reviews. |
| 0:58–1:06 | ولا تضغط البطاقة نفسها، فهي تغلق البحث الآن. غدًا: سجّل ما حفظت. | Don't tap the card itself; for now it closes the search. Tomorrow: mark what you memorized. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Today's wird «ورد اليوم» | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Today's wird | dropdown «مسار السلوك مع ابن القيّم» | click | text: مسار السلوك مع ابن القيّم | 1.5 s |  |
| 3 | 0:08 | Wird list | item «مسار تدبّر مع ابن كثير» | click | text: مسار تدبّر مع ابن كثير | 2.0 s |  |
| 4 | 0:10 | Today's wird | item «قراءة تفسير الآيات التي قرأتها اليوم» | click | text: قراءة تفسير الآيات | 3.0 s |  |
| 5 | 0:13 | Quran search «البحث في القرآن» | hint «لا حاجة للتشكيل…» | hover | text: لا حاجة للتشكيل | 7.0 s |  |
| 6 | 0:20 | Quran search | search box (focused) | type `الصبر` | focused:  | 2.0 s | Results come 0.35 s after typing stops. |
| 7 | 0:23 | Quran search | «n نتيجة» and the first cards | hover | text: نتيجة | 5.0 s |  |
| 8 | 0:28 | Quran search | search box | key `Ctrl+A` |  | 0.5 s |  |
| 9 | 0:29 | Quran search | search box | type `البقرة 255` | focused:  | 3.0 s |  |
| 10 | 0:32 | Quran search | card «سورة البقرة — آية 255» «صفحة 42» | hover | text: سورة البقرة — آية 255 | 3.0 s |  |
| 11 | 0:35 | Quran search | tafsir title «التفسير المختصر» at the bottom of the card | click | fraction: [0.5, 0.62] | 8.0 s | The same words are in the «التفسير:» dropdown above, so click the card's tile by position from the dry run; never the card body. |
| 12 | 0:43 | Quran search | dropdown «العربية» after «اللغة:» | click | text: العربية | 1.5 s |  |
| 13 | 0:45 | Language list | item «English» | click | text: English | 5.0 s | «التفسير:» shows «Rowwad Translation Center»; the results reload. |
| 14 | 0:50 | Quran search | button «احفظ هذه الصفحة» on the card | click | text: احفظ هذه الصفحة | 2.0 s |  |
| 15 | 0:52 | Quran search | snackbar «سُجّلت صفحة 42 ضمن حفظك — …» | wait_for | text: سُجّلت صفحة 42 | 6.0 s |  |
| 16 | 0:58 | Quran search | (hold) | wait |  | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | بكلمة أو برقم آية | By word or ayah number | በቃል ወይም በአንቀጽ ቁጥር |
| 0:06–0:13 | «مسار تدبّر مع ابن كثير» | “Reflection path with Ibn Kathir” | «ከኢብኑ ከሢር ጋር የተደብር መንገድ» |
| 0:13–0:20 | «البحث في القرآن» • بلا تشكيل | “Search the Quran” • no vowel marks | «ቁርኣንን ፈልግ» • ያለ ሐረካት |
| 0:20–0:28 | «الصبر» ← «n نتيجة» | “patience” → “n results” | «ትዕግስት» → «n ውጤቶች» |
| 0:28–0:35 | «البقرة 255» | “al-Baqara 255” | «አል-በቀራ 255» |
| 0:35–0:43 | «التفسير المختصر» ← النص | “al-Mukhtasar” → its text | «አል-ሙኽተሰር» → ጽሑፉ |
| 0:43–0:50 | «اللغة:» English | “Language:” English | «ቋንቋ፦» English |
| 0:50–0:58 | «احفظ هذه الصفحة» | “Memorize this page” | «ይህን ገጽ ሐፍዝ አድርግ» |
| 0:58–1:06 | لا تضغط البطاقة • غدًا: سجّل ما حفظت | Don't tap the card • Tomorrow: mark pages | ካርዱን አይንኩ • ነገ፦ የሐፈዙትን ይመዝግቡ |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P13 (Medium): the search screen is reachable only from the Ibn Kathir wird path, and tapping a result just closes it.
- QTL-P14 (Medium): that path's reading item can never be marked done.
- QTL-P27 (Low): the language starts at Arabic whatever the app language, and results stop at 300 without a note.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The default tafsir is «التفسير المختصر» (defaultTafsirSource almukhtasar); Arabic has five sources, so the video expands the default instead of switching to السعدي.
- Switching «اللغة:» re-anchors «التفسير:» to that language's first source.
- Friday check: QTL-P13 (Medium) — if the result tap is fixed to open the Mushaf, add it back and drop the «لا تضغط البطاقة» line.

Code: lib/screens/quran_search_screen.dart (_onChanged debounce :49-59, _onTafsirSourceChanged :61-65, _onLanguageChanged :71-79, _runSearch :81-90, box + hints :95-115, dropdowns :117-145, results + qs_count :158-192, memorize snackbar :201-207, _ResultCard :210-292); lib/repositories/quran_search_repository.dart (tafsirSources :45-70, defaultTafsirSource :108, languageLabels :112); lib/screens/wird_screen.dart (ibn_kathir → QuranSearchScreen :88).
