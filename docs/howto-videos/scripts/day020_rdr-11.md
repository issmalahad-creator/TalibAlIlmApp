# Day 20 · RDR-11 · تبويبات بطاقة الآية / The ayah sheet tabs

Amharic title: የአንቀጽ ካርዱ ትሮች (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** في بطاقة الآية خمسة تبويبات. لنمرّ عليها واحدًا واحدًا.
- **English:** The ayah card has five tabs. Let's go through them one by one.
- **Amharic (needs native check):** የአንቀጽ ካርዱ አምስት ትሮች አሉት። አንድ በአንድ እንያቸው።

## Before recording

- Mushaf home in Arabic on page 2 (al-Baqarah 1–5), bars showing, internet on.
- Dry run: in «الترجمة» open «اللغة» and find «አማርኛ» (near the end of the list; scroll the menu down). Its two editions are «Sadiq and Sani - Amharic translation» and «الترجمة الأمهرية».
- After recording: nothing to reset (the language choice is not saved).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | في بطاقة الآية خمسة تبويبات. لنمرّ عليها واحدًا واحدًا. | The ayah card has five tabs. Let's go through them one by one. |
| 0:06–0:15 | اضغط «الترجمة» واختر من «اللغة» لغتك، مثل الأمهرية. كل ترجمة في صندوق مغلق، اضغطه لتقرأ. | Tap “Translation” and pick your language under “Language”, such as Amharic. Each edition is a closed box: tap to read. |
| 0:15–0:23 | وقد يظهر تحتها «شرح توضيحي من المصدر». وزر «الترجمة» في الأسفل يفتح صفحة الآية. | An “Explanatory note from the source” may show below. The “Translation” button at the bottom opens the ayah page. |
| 0:23–0:31 | في «التجويد» ترى أحكام الآية مجمّعة حسب ألوانها، ومع بعضها «الدرس» يفتح درسه. | In “Tajwīd” you see the ayah's rules grouped by colour; some carry “Lesson”, which opens its lesson. |
| 0:31–0:39 | و«العلوم المرتبطة» تعرض مقتطفات: سبب النزول، والإعراب من الكتب، والغريب، والفوائد، وغيرها. | “Related sciences” shows excerpts: occasion of revelation, iʿrāb from the books, rare words, reflections and more. |
| 0:39–0:45 | و«المصادر» تذكر الكتب التي أُخذت منها البيانات. | “Sources” lists the books the data comes from. |
| 0:45–0:55 | وفي أسفل البطاقة: «أضف إلى دفتري»، وأيقونة «شجرة أصول التفسير»، و«إعراب الآية». | At the bottom of the card: “Add to my notebook”, the “Principles of tafsir tree” icon, and “Iʿrāb of the ayah”. |
| 0:55–1:02 | أغلق البطاقة. غدًا: قائمة الضغط المطوّل. | Close the card. Tomorrow: the long-press menu. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 2 | medallion after al-Baqarah 2 | click | fraction: [0.3, 0.4] | 5.5 s | The ayah card rises on the tafsir chip. |
| 2 | 0:06 | Ayah card | chip «الترجمة» | click | text: الترجمة | 1.5 s |  |
| 3 | 0:08 | Ayah card › الترجمة | «اللغة» list (shows «English») | click | text: English | 1.0 s |  |
| 4 | 0:09 | Language menu | menu list | scroll {'direction': 'down', 'clicks': 15} | fraction: [0.5, 0.5] | 1.0 s |  |
| 5 | 0:10 | Language menu | «አማርኛ» | click | text: አማርኛ | 1.5 s |  |
| 6 | 0:12 | Ayah card › الترجمة | edition box «الترجمة الأمهرية» | click | text: الترجمة الأمهرية | 10.5 s | The box opens with the Amharic text; hold through the next line. A note box shows only where the source has one. |
| 7 | 0:23 | Ayah card | chip «التجويد» | click | text: التجويد | 2.0 s |  |
| 8 | 0:25 | Ayah card › التجويد | first «الدرس» on a rule row | hover | text: الدرس | 6.0 s |  |
| 9 | 0:31 | Ayah card | chip «العلوم المرتبطة» | click | text: العلوم المرتبطة | 2.0 s |  |
| 10 | 0:33 | Ayah card › العلوم المرتبطة | card body | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.75] | 3.0 s |  |
| 11 | 0:36 | Ayah card › العلوم المرتبطة | card body | scroll {'direction': 'up', 'clicks': 3} | fraction: [0.5, 0.75] | 2.0 s | Back up so the chips are in view. |
| 12 | 0:39 | Ayah card | chip «المصادر» | click | text: المصادر | 6.0 s |  |
| 13 | 0:45 | Ayah card footer | «أضف إلى دفتري» | hover | text: أضف إلى دفتري | 3.0 s |  |
| 14 | 0:48 | Ayah card footer | tree icon «شجرة أصول التفسير» | hover | name: شجرة أصول التفسير (fallback [-420, 930] px from top-right) | 3.0 s |  |
| 15 | 0:51 | Ayah card footer | «إعراب الآية» | hover | text: إعراب الآية | 4.0 s |  |
| 16 | 0:55 | Ayah card | dimmed page above the card | click | fraction: [0.5, 0.05] | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | خمسة تبويبات في بطاقة الآية | Five tabs in the ayah card | በአንቀጽ ካርዱ ውስጥ አምስት ትሮች |
| 0:06–0:15 | «الترجمة» ← «اللغة» ← صندوق لكل ترجمة | “Translation” → “Language” → a box per edition | «ትርጉም» → «ቋንቋ» → ለእያንዳንዱ ትርጉም ሳጥን |
| 0:15–0:23 | «شرح توضيحي من المصدر» | “Explanatory note from the source” | «ከምንጩ የተገኘ ማብራሪያ» |
| 0:23–0:31 | «التجويد»: الأحكام حسب الألوان + «الدرس» | “Tajwīd”: rules by colour + “Lesson” | «ተጅዊድ»፦ ሕጎች በቀለም + «ትምህርት» |
| 0:31–0:39 | «العلوم المرتبطة»: مقتطفات من الكتب | “Related sciences”: excerpts from the books | «ተዛማጅ ዕውቀቶች»፦ ከመጻሕፍት ቅንጭቦች |
| 0:39–0:45 | «المصادر» | “Sources” | «ምንጮች» |
| 0:45–0:55 | دفتري • شجرة أصول التفسير • إعراب الآية | My notebook • Tafsir tree • Iʿrāb | ማስታወሻዬ • የተፍሲር መርሆዎች ዛፍ • ኢዕራብ |
| 0:55–1:02 | غدًا: قائمة الضغط المطوّل | Tomorrow: the long-press menu | ነገ፦ በረጅሙ ሲጫኑ የሚወጣው ምናሌ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P14 (Low): with night mode on, this card still opens bright.
- RDR-P15 (Low): tajweed family names show in Arabic in every UI language.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The translation language defaults to the app language if it has editions, else «English»; Arabic UI therefore opens on «English».
- The note box is titled «شرح توضيحي من المصدر» and shows only where the source has a note for this ayah and language.
- The bottom button of the translation tab is «الترجمة» (key translate_action) and opens the ayah study page.

Code: lib/screens/quran_learning/knowledge_surface.dart (_segbar ql_domain_tafsir / ql_translation / ql_domain_tajweed / ql_related_sciences / ql_sources; _segBody translation → AyahTranslationPanel + translate_action, uloom → AyahCorpusPanel, sources list; _tajweedFamilies ql_open_lesson; _actionBar ql_add_to_notebook, usul_tree_title, ql_irab_title); lib/screens/quran_learning/corpus_panels.dart (AyahTranslationPanel ql_choose_language, _TranslationBox, _ExplanationBox ql_footnote_section; AyahCorpusPanel ql_asbab / ql_iraab_prose / ql_ghareeb_ayah / ql_faidah / ql_topics); assets/quran/corpus/translations_index.json.gz (am: «አማርኛ», two editions).
