# Day 26 · RDR-17 · المفضلة ودفتر القرآن / Favourites, bookmarks list and the Quran notebook

Amharic title: ተወዳጆች እና የቁርኣን ማስታወሻ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كل ما حفظته في المصحف تجده في مكان واحد.
- **English:** Everything you saved in the Mushaf is in one place.
- **Amharic (needs native check):** በሙስሐፉ ያስቀመጡት ሁሉ በአንድ ቦታ ይገኛል።

## Before recording

- Mushaf home in Arabic on page 10, bars showing.
- Seed: two bookmarks (page 2 green, page 50 blue); two favourite ayat (al-Baqarah 255 and al-Fatiha 5, via long-press → «أضف للمفضلة»); one note in an ayah notebook (as in day 22).
- After recording: remove the seeded bookmarks, favourites and note (or keep them for later days).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كل ما حفظته في المصحف تجده في مكان واحد. | Everything you saved in the Mushaf is in one place. |
| 0:06–0:14 | افتح «قائمة المصحف» وانزل إلى آخر قسم: «المفضلة». | Open the “Mushaf menu” and scroll to the last section: “Favorites”. |
| 0:14–0:22 | اضغط «العلامات المرجعية»: قائمة بصفحاتك المعلّمة بلونها وسورتها. اضغط واحدة لتنتقل إليها. | Tap “Bookmarks”: a list of your marked pages with colour and surah. Tap one to go there. |
| 0:22–0:32 | ثم من القائمة نفسها اضغط «المفضلة»: الآيات التي أضفتها، بنصها واسم السورة ورقم الآية. | Then, from the same menu, tap “Favorites”: the ayat you added, with their text, surah and number. |
| 0:32–0:39 | اضغط آية فيفتح المصحف على صفحتها. | Tap an ayah and the Mushaf opens on its page. |
| 0:39–0:48 | وإن لم تضف شيئًا بعد ترى: «لم تُضِف أي آية للمفضلة بعد». | If you haven't added any yet you see: “No favorite ayat yet”. |
| 0:48–0:55 | وأخيرًا «دفتر القرآن»: كل ما كتبته عن الآيات في دفتر واحد. | Finally the “Quran notebook”: everything you wrote about ayat, in one notebook. |
| 0:55–1:00 | غدًا: راحة القراءة. | Tomorrow: reading comfort. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 10 | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | Mushaf menu | menu list | scroll {'direction': 'down', 'clicks': 25} | fraction: [0.5, 0.65] | 2.0 s | To the bottom: section «المفضلة» with «العلامات المرجعية», «المفضلة», «دفتر القرآن». |
| 4 | 0:10 | Mushaf menu | row «دفتر القرآن» (last row) | hover | text: دفتر القرآن | 4.0 s |  |
| 5 | 0:14 | Mushaf menu | row «العلامات المرجعية» | click | text: العلامات المرجعية | 3.0 s |  |
| 6 | 0:17 | Bookmarks list | row «صفحة ٥٠» | hover | text: صفحة ٥٠ | 2.0 s |  |
| 7 | 0:19 | Bookmarks list | row «صفحة ٥٠» | click | text: صفحة ٥٠ | 3.0 s | Jumps to page 50. |
| 8 | 0:22 | Mushaf (home), page 50 | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.0 s |  |
| 9 | 0:23 | Mushaf menu | menu list | scroll {'direction': 'down', 'clicks': 25} | fraction: [0.5, 0.65] | 2.0 s |  |
| 10 | 0:25 | Mushaf menu | row «المفضلة» (the row, not the gold section header above it) | click | text: المفضلة | 3.0 s | The header and the row share the label (RDR-P12): click the lower one, with the bookmark icon. |
| 11 | 0:28 | Favourites | row «البقرة · 255» | hover | text: البقرة · 255 | 4.0 s |  |
| 12 | 0:32 | Favourites | row «البقرة · 255» | click | text: البقرة · 255 | 16.0 s | The reader opens page 42. Hold while the empty-list message is described (not shown: favourites were seeded). |
| 13 | 0:48 | Mushaf (home), page 42 | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.0 s |  |
| 14 | 0:49 | Mushaf menu | menu list | scroll {'direction': 'down', 'clicks': 25} | fraction: [0.5, 0.65] | 2.0 s |  |
| 15 | 0:51 | Mushaf menu | row «دفتر القرآن» | click | text: دفتر القرآن | 4.0 s | The Quran notebook home with the seeded note. |
| 16 | 0:55 | Quran notebook | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل محفوظاتك في مكان واحد | All you saved in one place | ያስቀመጡት ሁሉ በአንድ ቦታ |
| 0:06–0:14 | «قائمة المصحف» ← قسم «المفضلة» | “Mushaf menu” → “Favorites” section | «የሙስሐፍ ምናሌ» → «ተወዳጆች» ክፍል |
| 0:14–0:22 | «العلامات المرجعية» ← اضغط لتنتقل | “Bookmarks” → tap to go | «ምልክቶች» → ለመሄድ ይንኩ |
| 0:22–0:32 | «المفضلة»: النص + السورة + الرقم | “Favorites”: text + surah + number | «ተወዳጆች»፦ ጽሑፍ + ሱራ + ቁጥር |
| 0:32–0:39 | اضغط آية ← صفحتها | Tap an ayah → its page | አንቀጽ ይንኩ → ገጹ |
| 0:39–0:48 | «لم تُضِف أي آية للمفضلة بعد» | “No favorite ayat yet” | «እስካሁን ምንም አንቀጽ አልጨመሩም» |
| 0:48–0:55 | «دفتر القرآن» | “Quran notebook” | «የቁርኣን ማስታወሻ» |
| 0:55–1:00 | غدًا: راحة القراءة | Tomorrow: reading comfort | ነገ፦ የንባብ ምቾት |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P12 (Low): this «العلامات المرجعية» is an older list (jump only, no ✕), and the section header and its row are both «المفضلة».
- RDR-P14 (Low): the favourites sheet opens bright in night mode.
- RDR-P22 (Improvement): after jumping, the favourite ayah is not lit up on its page.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Favourite rows read «البقرة · 255» (surah name, then the ayah in Western digits).
- Friday check: RDR-P12 may point this «العلامات المرجعية» row at the coloured bookmark sheet and rename the section header; re-check the labels.

Code: lib/screens/mushaf_semantic_reader_screen.dart (menu header favorites_title with rows mushaf_bookmarks → _openBookmarks, favorites_title → _openFavorites (favorites_empty, subtitle surah · ayah, pageForReference), quran_notebook_title → QuranNotebookHomeScreen); lib/screens/quran_notebook_home_screen.dart.
