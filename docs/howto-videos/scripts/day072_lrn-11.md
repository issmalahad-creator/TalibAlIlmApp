# Day 72 · LRN-11 · الترجمة / Translation tab

Amharic title: የትርጉም ትር (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اقرأ معنى الآية بنحو ستين لغة، لغةً بعد لغة.
- **English:** Read the ayah's meaning in about sixty languages, one language at a time.
- **Amharic (needs native check):** የአንቀጹን ትርጉም በስልሳ ያህል ቋንቋዎች፣ አንድ በአንድ ያንብቡ።

Sources:
- Translations of Al-Fātiḥa 1:2 are shown on screen, not read aloud (assets/quran/corpus/translations/*.json.gz; translations_index.json.gz: 138 editions in 60 languages).

## Before recording

- Mushaf home on page 1 (Al-Fatiha): press Ctrl+G, type 1, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- With the Arabic UI the language list starts on English (no Arabic translation editions exist).
- Boxes used: «Sahih International - English translation» and «Sadiq and Sani - Amharic translation» (language «አማርኛ»).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اقرأ معنى الآية بنحو ستين لغة، لغةً بعد لغة. | Read the ayah's meaning in about sixty languages, one language at a time. |
| 0:06–0:13 | اضغط مطوّلًا على الآية الثانية من الفاتحة، ثم اختر «الترجمة». تفتح البطاقة على تبويبها مباشرة. | Press and hold the second ayah of Al-Fātiḥa, then choose “Translation”. The card opens straight on that tab. |
| 0:13–0:21 | تحت «اللغة» تبدأ القائمة بالإنجليزية. وكل ترجمة مربع مغلق يحمل اسمها. | Under “Language”, the list starts with English. Each translation is a closed box with its name. |
| 0:21–0:29 | اضغط مربعًا لتقرأ الترجمة، واضغطه مرة أخرى ليُغلق. | Tap a box to read the translation, and tap it again to close it. |
| 0:29–0:37 | افتح قائمة «اللغة» واختر الأمهرية. تظهر ترجماتها بالطريقة نفسها. | Open the “Language” list and choose Amharic. Its translations show the same way. |
| 0:37–0:44 | اسحب داخل النص لتحدّده، ثم انسخه. | Drag inside the text to select it, then copy it. |
| 0:44–0:52 | وإن وُجد مربع «شرح توضيحي من المصدر» فافتحه: هو تعليق المترجم، منفصل عن الترجمة. | If there's an “Explanatory note from the source” box, open it: it's the translator's note, kept apart from the translation. |
| 0:52–0:58 | وزر «الترجمة» في الأسفل يفتح صفحة «دراسة الآية». | The “Translation” button at the bottom opens the Ayah Study page. |
| 0:58–1:02 | وغدًا: تبويب «التجويد». | Tomorrow: the Tajwīd tab. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 1 | ayah 2 (on «رَبِّ»): press and hold | long_press 1.0 | fraction: [0.42, 0.44] | 0.8 s | Windows: hold the left mouse button; right-click does nothing. |
| 3 | 0:08 | Ayah menu | «الترجمة» | click | text: الترجمة | 2.0 s |  |
| 4 | 0:10.5 | Ayah card › «الترجمة» | label «اللغة» and dropdown «English» | wait_for | text: اللغة | 6.0 s |  |
| 5 | 0:17 | Ayah card › «الترجمة» | edition boxes (closed) | scroll {'direction': 'down', 'clicks': 2} | fraction: [0.5, 0.74] | 3.5 s |  |
| 6 | 0:21 | Ayah card › «الترجمة» | box «Sahih International - English translation» | click | text: Sahih International - English translation | 4.0 s |  |
| 7 | 0:25.5 | Ayah card › «الترجمة» | same box header | click | text: Sahih International - English translation | 3.0 s | Closes it. |
| 8 | 0:29 | Ayah card › «الترجمة» | dropdown «English» | click | text: English | 1.0 s |  |
| 9 | 0:30.5 | Language menu | item «አማርኛ» | click | text: አማርኛ | 1.5 s | Scroll the menu if «አማርኛ» isn't visible (sorted by name after English). |
| 10 | 0:32.5 | Ayah card › «الترجمة» | box «Sadiq and Sani - Amharic translation» | click | text: Sadiq and Sani - Amharic translation | 4.0 s |  |
| 11 | 0:37 | Ayah card › «الترجمة» | opened Amharic text: drag across it | drag {'to_fraction': [0.85, 0.72], 'seconds': 1.0} | fraction: [0.15, 0.72] | 1.5 s | Measure the text line in the dry run. |
| 12 | 0:40 | Ayah card › «الترجمة» | keyboard | key `Ctrl+C` |  | 4.0 s |  |
| 13 | 0:44 | Ayah card › «الترجمة» | box «شرح توضيحي من المصدر» (only if shown for this language) | hover | text: شرح توضيحي من المصدر | 8.0 s | If absent for Amharic on 1:2, hold on the boxes. |
| 14 | 0:52 | Ayah card › «الترجمة» | card body | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.74] | 1.0 s |  |
| 15 | 0:53.5 | Ayah card › «الترجمة» | text button «الترجمة» with the translate icon, under the boxes | click | fraction: [0.8, 0.88] | 2.0 s | Not the tab chip of the same name: the small button at the bottom-right of the list. |
| 16 | 0:56 | Ayah Study «الفاتحة • 2» | chip «تفسير وترجمة» | wait_for | text: تفسير وترجمة | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | نحو ستين لغة | About sixty languages | ስልሳ ያህል ቋንቋዎች |
| 0:06–0:13 | ضغط مطوّل ← «الترجمة» | Press and hold → “Translation” | ተጭነው ይያዙ → «ትርጉም» |
| 0:13–0:21 | «اللغة»: تبدأ بالإنجليزية | “Language”: starts with English | «ቋንቋ»፦ በእንግሊዝኛ ይጀምራል |
| 0:21–0:29 | مربع لكل ترجمة | A box for each translation | ለእያንዳንዱ ትርጉም ሳጥን |
| 0:29–0:37 | اختر «አማርኛ» | Choose “አማርኛ” | «አማርኛ»ን ይምረጡ |
| 0:37–0:44 | حدّد وانسخ | Select and copy | ይምረጡና ይቅዱ |
| 0:44–0:52 | «شرح توضيحي من المصدر» | “Explanatory note from the source” | «ከምንጩ የተገኘ ማብራሪያ» |
| 0:52–0:58 | «الترجمة» ← «دراسة الآية» | “Translation” → Ayah Study | «ትርጉም» → የአንቀጽ ጥናት |
| 0:58–1:02 | غدًا: التجويد | Tomorrow: tajwīd | ነገ፦ ተጅዊድ |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P7 (Medium): the translation panel can stay on «···» for good if its edition list fails to load.

## Windows vs Android

Same on both; select with a mouse drag on Windows, a long-press on the phone.

## Changed from the syllabus after checking the code

- There are 138 editions in 60 languages (not 130+ languages); the narration says «نحو ستين لغة».
- With the Arabic UI the picker starts on English, because no Arabic-language translation edition exists.
- Friday check: LRN-P7 (Medium) fix touches AyahTranslationPanel._init.

Code: lib/screens/quran_learning/corpus_panels.dart (AyahTranslationPanel: ql_choose_language, locale default ui→en, locales sorted en first, _TranslationBox closed by default + SelectableText, _ExplanationBox ql_footnote_section); knowledge_surface.dart translation seg + TextButton translate_action → AyahStudyScreen; mushaf_semantic_reader_screen.dart _onAyahLongPress 'translation' → openTranslation; widgets/mushaf_page_view.dart kMushafLongPress 400 ms.
