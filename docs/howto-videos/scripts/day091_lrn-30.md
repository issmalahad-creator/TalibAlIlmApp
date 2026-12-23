# Day 91 · LRN-30 · عن المصادر / About the sources

Amharic title: ስለ ምንጮቹ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** من أين جاء نصّ القرآن والتفاسير والتلاوات في التطبيق؟ كله مكتوب هنا.
- **English:** Where do the app's Quran text, tafsirs and recitations come from? It's all written here.
- **Amharic (needs native check):** የመተግበሪያው የቁርኣን ጽሑፍ፣ ተፍሲሮችና ቲላዋዎች ከየት መጡ? ሁሉም እዚህ ተጽፏል።

## Before recording

- Mushaf home, Arabic UI.
- Do not click the corpus.quran.com link during the take: on Windows it opens the default browser over the app. Hover it only.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | من أين جاء نصّ القرآن والتفاسير والتلاوات؟ كله مكتوب هنا. | Where do the Quran text, tafsirs and recitations come from? It's all written here. |
| 0:06–0:13 | من «كل الأقسام» ابحث عن «عن المصادر» وافتحها. | From “All sections”, search for “About the sources” and open it. |
| 0:13–0:21 | أولًا «نصّ القرآن»: نص تنزيل برواية حفص عن عاصم، وهو النص الأساسي. | First, “The Quran text”: Tanzil's text in the riwaya of Hafs from ʿAsim, the primary text. |
| 0:21–0:29 | ثم «الصرف والإعراب» من المدوّنة القرآنية، ومعه رابط موقعها ورخصتها. | Then “Morphology and grammar” from the Quranic Arabic Corpus, with a link to its site and its licence. |
| 0:29–0:37 | افتح «التفاسير»: كل كتاب مع مؤلفه، وعليه «مضمّن» أو «عبر الإنترنت». | Open “Tafsirs”: every book with its author, tagged “Bundled” or “Online”. |
| 0:37–0:45 | و«الترجمات» مع تنبيه حقوقها، و«القرّاء» وكلهم عبر الإنترنت. | Then “Translations” with their rights note, and “Reciters”, all of them online. |
| 0:45–0:52 | وفي الأسفل «الروايات» و«طبقات المعرفة» من Quranpedia و«فنّ المصحف». | At the bottom, “Riwayat”, the Quranpedia “Knowledge layers” and “Mushaf art”. |
| 0:52–0:57 | هكذا تعرف مصدر كل نص قبل أن تنقله. | This way you know each text's source before you quote it. |
| 0:57–1:02 | غدًا: الفهم والتفسير لما حفظت. | Tomorrow: understanding what you memorized. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu | search box | type `عن المصادر` | focused:  | 1.5 s | Type at a human pace; one result «عن المصادر» shows. |
| 5 | 0:10.5 | Side menu | result «عن المصادر» | click | text: عن المصادر | 1.5 s | Menu closes and the section opens. |
| 6 | 0:13 | About the sources «عن المصادر» | line «تنزيل (Tanzil) — رواية حفص عن عاصم · 6236 آية» | hover | text: تنزيل (Tanzil) | 8.0 s |  |
| 7 | 0:21 | About the sources | group «الصرف والإعراب» | hover | text: المدوّنة القرآنية | 3.5 s |  |
| 8 | 0:24.5 | About the sources | link «https://corpus.quran.com» | hover | text: https://corpus.quran.com | 4.0 s | Hover only (see prep). |
| 9 | 0:29 | About the sources | expandable «التفاسير · N · M مضمّن» | click | text: التفاسير · | 2.5 s |  |
| 10 | 0:32 | About the sources › tafsirs | book rows with tags «مضمّن» / «عبر الإنترنت» | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 2.5 s |  |
| 11 | 0:35 | About the sources | expandable «التفاسير» | click | text: التفاسير · | 2.0 s | Collapse it again so the next groups come into view. |
| 12 | 0:37 | About the sources | expandable «الترجمات · N» | click | text: الترجمات · | 3.5 s | The rights note «كل ترجمة محفوظة الحقوق لمؤلفها أو ناشرها…» shows first. |
| 13 | 0:41 | About the sources | expandable «الترجمات» | click | text: الترجمات · | 1.0 s |  |
| 14 | 0:42.5 | About the sources | group «القرّاء · N · عبر الإنترنت» | hover | text: القرّاء · | 2.5 s |  |
| 15 | 0:45 | About the sources | list | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 2.5 s |  |
| 16 | 0:47.5 | About the sources | groups «الروايات», «طبقات المعرفة», «فنّ المصحف» | hover | text: طبقات المعرفة | 14.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | مصدر كل نص في التطبيق | Where every text comes from | የእያንዳንዱ ጽሑፍ ምንጭ |
| 0:06–0:13 | ابحث: «عن المصادر» | Search: “About the sources” | ይፈልጉ፦ «ስለ ምንጮቹ» |
| 0:13–0:21 | «نصّ القرآن»: تنزيل، حفص عن عاصم | “Quran text”: Tanzil, Hafs from ʿAsim | «የቁርኣን ጽሑፍ»፦ ታንዚል፣ ሐፍስ ከዓሲም |
| 0:21–0:29 | «الصرف والإعراب» ورخصته | “Morphology and grammar” and its licence | «ሞርፎሎጂና ሰዋስው» እና ፈቃዱ |
| 0:29–0:37 | «التفاسير»: مضمّن أو عبر الإنترنت | “Tafsirs”: bundled or online | «ተፍሲሮች»፦ የተካተተ ወይም በኢንተርኔት |
| 0:37–0:45 | «الترجمات» • «القرّاء» | “Translations” • “Reciters” | «ትርጉሞች» • «ቃሪኦች» |
| 0:45–0:52 | «الروايات» • «طبقات المعرفة» • «فنّ المصحف» | “Riwayat” • “Knowledge layers” • “Mushaf art” | «ሪዋያዎች» • «የእውቀት ንብርብሮች» • «የሙስሐፍ ጥበብ» |
| 0:52–0:57 | اعرف المصدر قبل النقل | Know the source before quoting | ከመጥቀስዎ በፊት ምንጩን ይወቁ |
| 0:57–1:02 | غدًا: الفهم والتفسير | Tomorrow: understanding | ነገ፦ መረዳትና ተፍሲር |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P18 (Low): parts of the source lines are hard-coded Arabic and the screen does not refresh when the language changes.

## Windows vs Android

Links open the default browser on both; on Windows it opens over the app window.

## Changed from the syllabus after checking the code

- The link is hovered, not clicked, so the browser does not cover the recording.
- «الروايات» is a plain group (not expandable); «الترجمات · N» shows no bundled count.

Code: lib/screens/quran_learning/sources_screen.dart (ql_sources_screen_title, _group/_expandGroup: ql_sources_quran_text, ql_sources_grammar + corpus link, ql_sources_tafsir · N · M ql_sources_bundled, ql_sources_translations + ql_sources_ip_note, ql_sources_riwayat, ql_sources_reciters · ql_online, ql_sources_quranpedia_layers, ql_sources_mushaf_art); lib/services/app_feature_registry.dart:105.
