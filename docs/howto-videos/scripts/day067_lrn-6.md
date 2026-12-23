# Day 67 · LRN-6 · الدرس العلمي / A grammar lesson and «طبّق»

Amharic title: የሰዋሰው ትምህርትና «ተግብር» (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تعلّم القاعدة، ثم عُد إلى الكلمة نفسها في المصحف لتطبّقها.
- **English:** Learn the rule, then go straight back to the same word in the Mushaf to apply it.
- **Amharic (needs native check):** ደንቡን ይማሩ፣ ከዚያ ለመተግበር በሙስሐፉ ወዳለው ያው ቃል ይመለሱ።

Sources:
- Lesson «المبتدأ والخبر» (concept:nahw:mubtada_khabar, assets/quran_learning/prototype.json): its blocks, including a Quranic example from Al-Ikhlāṣ 112:2, are shown on screen, not read aloud.
- Al-Fātiḥa 1:2, word «ٱلۡحَمۡدُ» — named, not recited.

## Before recording

- Mushaf home on page 1 (Al-Fatiha): press Ctrl+G, type 1, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- The Ayah notebook for 1:2 may already hold entries from earlier videos; that's fine, nothing is saved here.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تعلّم القاعدة، ثم عُد إلى الكلمة نفسها في المصحف لتطبّقها. | Learn the rule, then go straight back to the same word in the Mushaf to apply it. |
| 0:06–0:13 | من بطاقة «الحمد» اضغط «تعلّم هذا». ينفتح درس «المبتدأ والخبر». | From the “al-ḥamdu” card, tap “Learn this”. The lesson “Subject and predicate” opens. |
| 0:13–0:21 | أوله «تعريف موجز»، ثم «التعريف / القاعدة»، وتحت كل فقرة اسم مصدرها. | It starts with “In brief”, then “Definition / rule”, each paragraph with its source under it. |
| 0:21–0:29 | ثم «أمثلة قرآنية» و«التطبيق»: يريك القاعدة في الآية التي جئت منها. | Then “Quranic examples” and “Application”: the rule in the very ayah you came from. |
| 0:29–0:36 | وإن كان الدرس لم يكتمل بعد، يخبرك سطر في الأعلى أنه قيد الإعداد. | If a lesson isn't finished yet, a line at the top tells you it's being prepared. |
| 0:36–0:43 | في الأسفل مربع «المصادر»: اسم الكتاب وطبعته وترخيصه. | At the bottom, the “Sources” box: the book's name, edition and licence. |
| 0:43–0:51 | زر «أضف إلى دفتري» يفتح دفتر الآية ونافذة الإضافة جاهزة. اضغط «إلغاء» ثم «رجوع». | “Add to my notebook” opens the ayah notebook with the add sheet ready. Tap “Cancel”, then Back. |
| 0:51–0:58 | واضغط «طبّق ما تعلمت في القرآن»: تعود إلى المصحف، والكلمة ما زالت مظلّلة. | Now tap “Apply what you learned in the Quran”: you're back in the Mushaf, the word still highlighted. |
| 0:58–1:02 | وغدًا: الإعراب التفاعلي. | Tomorrow: interactive iʿrāb. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 1 | word «ٱلۡحَمۡدُ» | click | fraction: [0.66, 0.44] | 2.0 s |  |
| 3 | 0:08.5 | Word card | «تعلّم هذا» | click | text: تعلّم هذا | 1.5 s |  |
| 4 | 0:10.5 | Lesson «المبتدأ والخبر» | app-bar title | wait_for | text: المبتدأ والخبر | 2.5 s |  |
| 5 | 0:13 | Lesson | block label «تعريف موجز» | hover | text: تعريف موجز | 3.5 s |  |
| 6 | 0:17 | Lesson | block label «التعريف / القاعدة» | hover | text: التعريف / القاعدة | 4.0 s | Its source line sits under the paragraph. |
| 7 | 0:21 | Lesson | page | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.55] | 1.0 s |  |
| 8 | 0:22.5 | Lesson | block label «التطبيق» | hover | text: التطبيق | 6.5 s | «أمثلة قرآنية» is just above it. |
| 9 | 0:29 | Lesson | (hold; this lesson has no «قيد الإعداد» line) | wait |  | 7.0 s |  |
| 10 | 0:36 | Lesson | page | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.55] | 1.0 s |  |
| 11 | 0:37.5 | Lesson | box «المصادر» (• name (edition) — licence) | hover | text: المصادر | 5.5 s |  |
| 12 | 0:43 | Lesson | bottom button «أضف إلى دفتري» | click | text: أضف إلى دفتري | 3.0 s |  |
| 13 | 0:46.5 | «دفتر الآية» with the add sheet | «إلغاء» | click | text: إلغاء | 1.5 s |  |
| 14 | 0:48.5 | «دفتر الآية» | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.5 s |  |
| 15 | 0:51 | Lesson | bottom button «طبّق ما تعلمت في القرآن» | click | text: طبّق ما تعلمت في القرآن | 1.5 s |  |
| 16 | 0:53 | Mushaf, page 1 | «ٱلۡحَمۡدُ» still highlighted | wait |  | 9.0 s | Lesson and word card both close with 'applied'; the highlight stays. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | تعلّم ثم طبّق | Learn, then apply | ይማሩ፣ ከዚያ ይተግብሩ |
| 0:06–0:13 | «تعلّم هذا» ← «المبتدأ والخبر» | “Learn this” → the lesson | «ይህን ተማር» → ትምህርቱ |
| 0:13–0:21 | «تعريف موجز» • «التعريف / القاعدة» | “In brief” • “Definition / rule” | «በአጭሩ» • «ትርጓሜ / ደንብ» |
| 0:21–0:29 | «أمثلة قرآنية» • «التطبيق» | “Quranic examples” • “Application” | «ቁርኣናዊ ምሳሌዎች» • «ተግባራዊነት» |
| 0:29–0:36 | درس قيد الإعداد؟ سطر يخبرك | Lesson not ready? A line says so | ትምህርቱ ዝግጁ አይደለም? መስመር ይነግርዎታል |
| 0:36–0:43 | «المصادر»: كتاب • طبعة • ترخيص | “Sources”: book • edition • licence | «ምንጮች»፦ መጽሐፍ • እትም • ፈቃድ |
| 0:43–0:51 | «أضف إلى دفتري» ← «إلغاء» | “Add to my notebook” → “Cancel” | «ወደ ማስታወሻዬ አክል» → «ሰርዝ» |
| 0:51–0:58 | «طبّق…»: عودة إلى الكلمة | “Apply…”: back to the word | «ተግብር…»፦ ወደ ቃሉ መመለስ |
| 0:58–1:02 | غدًا: الإعراب التفاعلي | Tomorrow: interactive iʿrāb | ነገ፦ መስተጋባራዊ ኢዕራብ |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P5 (Medium): a lesson whose concept is missing spins forever with no message.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- This lesson's blocks are «تعريف موجز», «التعريف / القاعدة», «أمثلة قرآنية», «التطبيق»; no «الشرح» or «أمثلة» block in it.
- The add sheet's buttons are «إلغاء» and «حفظ»; the video cancels.
- Friday check: LRN-P5 (Medium) touches this screen; re-check the lesson layout after the fix.

Code: lib/screens/quran_learning/learning_lesson_screen.dart (title c.titleAr, ql_lesson_stub when status stub/missing, ql_block_short_def, _blockLabel ql_block_definition/explanation/example/quranic_example/application, _SourcesFooter ql_sources, bottom bar ql_add_to_notebook → AyahNotebookScreen(openAdd), ql_apply_in_quran → pop 'applied'); knowledge_surface.dart _learn pops 'applied'; mushaf_semantic_reader_screen.dart _onWord keeps selection on 'applied'; ayah_notebook_screen.dart cancel_action/save_action.
