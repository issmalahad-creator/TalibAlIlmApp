# Day 78 · LRN-17 · دراسة الآية / Ayah Study page: cards and reader

Amharic title: የአንቀጽ ጥናት ገጽ፦ ካርዶችና አንባቢ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** صفحة «دراسة الآية» تجمع كل التفاسير والترجمات لآية واحدة.
- **English:** The Ayah Study page gathers every tafsīr and translation for one ayah.
- **Amharic (needs native check):** የአንቀጽ ጥናት ገጽ ለአንድ አንቀጽ ሁሉንም ተፍሲሮችና ትርጉሞች ይሰበስባል።

Sources:
- Al-Fātiḥa 1:2 and 1:3 — shown in the page banner, not recited. Tafsīr and translation texts are shown on screen with their names, not read aloud.

## Before recording

- Mushaf home on page 1 (Al-Fatiha): press Ctrl+G, type 1, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- Ayah card's tafsīr book left on the default «التفسير الميسر» (restart the app if day 71 changed it).
- Text size «عادي», sepia off.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | صفحة «دراسة الآية» تجمع كل التفاسير والترجمات لآية واحدة. | The Ayah Study page gathers every tafsīr and translation for one ayah. |
| 0:06–0:14 | من بطاقة الآية الثانية في الفاتحة اضغط «التفسير كاملًا». تنفتح الصفحة على الكتاب الذي اخترته. | From the card of Al-Fātiḥa's second ayah, tap “Full tafsīr”. The page opens on the book you chose. |
| 0:14–0:21 | اضغط «كل المصادر» لترى القائمة. في الأعلى الآية، وتحتها «تفسير وترجمة» و«العلوم المرتبطة». | Tap “All Sources” to see the list. The ayah is at the top, with “Tafsir & translation” and “Related sciences” below. |
| 0:21–0:29 | تحت «تفاسير» بطاقات بمقطع من سطرين، ثم الكتب الكاملة باسم المؤلف والسنة. | Under “Tafsir”, cards with a two-line preview, then the full books with author and year. |
| 0:29–0:36 | والكتاب الموسوم «عبر الإنترنت» ليس على جهازك بعد. | A book tagged “online” isn't on your device yet. |
| 0:36–0:44 | وتحت «ترجمات» بطاقات عليها اسم اللغة، وأيقونة الورقة تعني أن معها شرحًا توضيحيًا. | Under “Translations”, cards with the language name; a note icon means an explanatory note comes with it. |
| 0:44–0:52 | اضغط ترجمة لتقرأها كاملة، ومعها «شرح توضيحي من المصدر» إن وُجد. ثم «كل المصادر». | Tap a translation to read it in full, with the explanatory note if there is one. Then “All Sources”. |
| 0:52–1:00 | وفي الأسفل «الآية التالية» و«الآية السابقة». وإن كنت تقرأ مصدرًا، يبقى مفتوحًا عليها. | At the bottom, “Next Ayah” and “Previous Ayah”. If you're reading a source, it stays open on the new ayah. |
| 1:00–1:04 | وغدًا: أدوات صفحة الآية. | Tomorrow: the Ayah Study tools. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 1 | ayah-number mark ② | click | fraction: [0.24, 0.44] | 3.0 s |  |
| 3 | 0:09.5 | Ayah card › «التفسير» | «التفسير كاملًا» | click | text: التفسير كاملًا | 2.0 s |  |
| 4 | 0:12 | Ayah Study «الفاتحة • 2», book reader | title «الفاتحة • 2» | wait_for | text: الفاتحة • 2 | 2.0 s |  |
| 5 | 0:14 | Ayah Study, reader | «كل المصادر» | click | text: كل المصادر | 2.0 s |  |
| 6 | 0:16.5 | Ayah Study, cards | chips «تفسير وترجمة» / «العلوم المرتبطة» under the banner | hover | text: تفسير وترجمة | 7.0 s | Header «تفاسير» and the first preview cards are just below. |
| 7 | 0:23.5 | Ayah Study, cards | list | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.65] | 5.0 s | Book cards: name, «author — year». |
| 8 | 0:29 | Ayah Study, cards | list | scroll {'direction': 'down', 'clicks': 60} | fraction: [0.5, 0.65] | 2.0 s | Down to the «عبر الإنترنت» books near the end of «تفاسير». |
| 9 | 0:31.5 | Ayah Study, cards | a book card tagged «عبر الإنترنت» | hover | text: عبر الإنترنت | 4.5 s |  |
| 10 | 0:36 | Ayah Study, cards | list | scroll {'direction': 'down', 'clicks': 15} | fraction: [0.5, 0.65] | 1.5 s |  |
| 11 | 0:38 | Ayah Study, cards | header «ترجمات» and a card with its language tag | hover | text: ترجمات | 6.0 s | A 📝 icon instead of ‹ marks a card with an explanatory note. |
| 12 | 0:44 | Ayah Study, cards | translation card «Rowwad Translation Center» (English tag) | click | text: Rowwad Translation Center | 5.5 s |  |
| 13 | 0:50 | Ayah Study, reader | «كل المصادر» | click | text: كل المصادر | 2.0 s |  |
| 14 | 0:52 | Ayah Study, cards | card «Rowwad Translation Center» again | click | text: Rowwad Translation Center | 2.0 s | Reopen it so the next step shows the reader staying on the source. |
| 15 | 0:54.5 | Ayah Study, reader | bottom «الآية التالية» | click | text: الآية التالية | 2.0 s |  |
| 16 | 0:57 | Ayah Study «الفاتحة • 3», reader | title «الفاتحة • 3», same source | wait_for | text: الفاتحة • 3 | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل التفاسير والترجمات لآية | Every tafsīr and translation for an ayah | ለአንቀጹ ሁሉም ተፍሲሮችና ትርጉሞች |
| 0:06–0:14 | «التفسير كاملًا» | “Full tafsīr” | «ሙሉ ተፍሲር» |
| 0:14–0:21 | «كل المصادر» | “All Sources” | «ሁሉም ምንጮች» |
| 0:21–0:29 | «تفاسير»: مقاطع وكتب | “Tafsir”: previews and books | «ተፍሲር»፦ ቅንጭቦችና መጻሕፍት |
| 0:29–0:36 | «عبر الإنترنت»: ليس على جهازك | “Online”: not on your device | «በመስመር ላይ»፦ በመሣሪያዎ የለም |
| 0:36–0:44 | «ترجمات» واسم اللغة | “Translations” and the language | «ትርጉሞች» እና ቋንቋው |
| 0:44–0:52 | القارئ و«شرح توضيحي» | The reader and the note | አንባቢውና ማብራሪያው |
| 0:52–1:00 | «الآية التالية» / «السابقة» | “Next Ayah” / “Previous Ayah” | «ቀጣይ አንቀጽ» / «ቀዳሚ» |
| 1:00–1:04 | غدًا: أدوات الصفحة | Tomorrow: the page tools | ነገ፦ የገጹ መሣሪያዎች |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P8 (Medium): «قارن التفاسير» at the top of the list shows only when the ayah has more than one legacy entry.
- LRN-P9 (Medium): the «عبر الإنترنت» book cards open a «(قريبًا)» placeholder.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Reached through «التفسير كاملًا», then «كل المصادر», so the video shows both the reader and the list.
- Several English-language cards share the label «Rowwad Translation Center» (English and Turkish); use the one tagged «English» if the text find hits two.
- Friday check: PR #25 (open) touches ayah_study_screen.dart; re-check the list and «الآية التالية» after it merges. LRN-P8 / LRN-P9 (Medium) fixes would also change the list.

Code: lib/screens/ayah_study_screen.dart (app-bar title «surah • ayah»; _AyahBanner; _FamilySwitcher ql_family_tafsir_translation / ql_related_sciences; _CardsView compare_tafsirs_action when entries > 1, ql_tafsir_section, _EntryCard 2-line preview + language tag + sticky_note icon, _BookCard author — year + ql_online, ql_translation_section; _ReaderView / _BookReaderView all_sources_action, ql_footnote_section; _AyahNavBar previous_ayah_action / next_ayah_action; _goToAyah keeps _readerSource); lib/repositories/quran_search_repository.dart tafsirSources labels.
