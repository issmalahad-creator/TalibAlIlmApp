# Day 86 · LRN-25 · فهرس الموضوعات القرآنية / Topic index: browse and search

Amharic title: የቁርኣን ርዕሶች ማውጫ፦ ማሰስና መፈለግ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أين تكلّم القرآن عن الصبر؟ الفهرس يجمع لك مواضعه.
- **English:** Where does the Quran speak about patience? The index gathers the places for you.
- **Amharic (needs native check):** ቁርኣን ስለ ትዕግሥት የት ተናገረ? ማውጫው ቦታዎቹን ይሰበስብልዎታል።

## Before recording

- App on the Mushaf home, Arabic.
- Data check (bundled Quranpedia topics): searching «الصبر» lists the topic «الصبر» first (42 ayat) with 11 sub-topics, including «الله مع الصابرين».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | أين تكلّم القرآن عن الصبر؟ الفهرس يجمع لك مواضعه. | Where does the Quran speak about patience? The index gathers the places for you. |
| 0:06–0:13 | افتح «كل الأقسام» واكتب «موضوعات»، ثم اختر «موضوعات القرآن». | Open “All sections”, type “topics”, and choose “Quran topics”. |
| 0:13–0:20 | تظهر الموضوعات الأكثر آيات أولًا، وتحت كل موضوع عدد آياته. | The topics with the most ayat come first, each with its number of ayat underneath. |
| 0:20–0:28 | اكتب في «ابحث عن موضوع…»: الصبر. تضيق القائمة على ما فيه هذه الكلمة. | In “Search for a topic…”, type: patience. The list narrows to topics with that word. |
| 0:28–0:36 | اضغط «الصبر». في الأعلى «موضوعات فرعية»، ثم «مواضع الموضوع في القرآن» مجموعةً بحسب السور. | Press “Patience”. At the top are “Sub-topics”, then “Places in the Quran”, grouped by surah. |
| 0:36–0:43 | اضغط موضوعًا فرعيًا، فتنزل مستوى واحدًا إلى صفحته بمواضعه. | Press a sub-topic to go down one level, to its own page and places. |
| 0:43–0:51 | واضغط أي آية في القائمة، فتفتح صفحة دراسة الآية بتفاسيرها. | Press any ayah in the list and the Ayah Study page opens with its tafsirs. |
| 0:51–0:57 | وإن كتبت كلمة لا موضوع لها ترى: لا توجد موضوعات مطابقة. | Type a word with no topic and you'll see: no matching topics. |
| 0:57–1:02 | غدًا: تشجير السور. | Tomorrow: surah trees. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu | search box | type `موضوعات` | focused:  | 1.5 s | Type at a human pace; one result «موضوعات القرآن» shows. |
| 5 | 0:10.5 | Side menu | result «موضوعات القرآن» | click | text: موضوعات القرآن | 1.5 s | Menu closes and the section opens. |
| 6 | 0:13 | Topic index «فهرس الموضوعات القرآنية» | first rows with «N آية» | hover | fraction: [0.5, 0.3] | 7.0 s |  |
| 7 | 0:20 | Topic index | search box «ابحث عن موضوع…» | click | text: ابحث عن موضوع | 0.5 s |  |
| 8 | 0:21 | Topic index | search box | type `الصبر` | focused:  | 6.0 s | Debounce 350 ms; the topic «الصبر» (42 آية) is first. |
| 9 | 0:28 | Topic index | row «الصبر» (first row) | click | fraction: [0.5, 0.17] | 2.0 s | Click the first result row; its title is exactly «الصبر». A text find would also match longer topics. |
| 10 | 0:30 | Topic «الصبر» | «موضوعات فرعية» chips and «مواضع الموضوع في القرآن · 42» | hover | text: مواضع الموضوع في القرآن | 6.0 s |  |
| 11 | 0:36 | Topic «الصبر» | sub-topic chip «الله مع الصابرين» | click | text: الله مع الصابرين | 3.0 s |  |
| 12 | 0:39 | Topic «الله مع الصابرين» | places list | hover | fraction: [0.5, 0.4] | 4.0 s |  |
| 13 | 0:43 | Topic «الله مع الصابرين» | first ayah row («(surah) : (ayah)») | click | fraction: [0.5, 0.3] | 4.0 s | Ayah Study opens for that ayah. |
| 14 | 0:47.5 | Ayah Study | back arrow (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 15 | 0:49 | Topic «الله مع الصابرين» | back arrow (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 16 | 0:50.5 | Topic «الصبر» | back arrow (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 0.5 s | Back on the search list, «الصبر» still typed. |
| 17 | 0:51 | Topic index | search box | click | text: الصبر | 0.3 s |  |
| 18 | 0:51.5 | Topic index | search box | key `Ctrl+A` | focused:  | 0.2 s |  |
| 19 | 0:52 | Topic index | search box | type `زززز` | focused:  | 5.0 s | Shows «لا توجد موضوعات مطابقة». |
| 20 | 0:57 | Topic index | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل مواضع الموضوع في القرآن | Every place a topic appears in the Quran | ርዕሱ በቁርኣን ውስጥ የሚገኝባቸው ቦታዎች ሁሉ |
| 0:06–0:13 | «موضوعات القرآن» من القائمة | “Quran topics” from the menu | ከምናሌው «የቁርኣን ርዕሶች» |
| 0:13–0:20 | الأكثر آيات أولًا | Most ayat first | ብዙ አያ ያላቸው መጀመሪያ |
| 0:20–0:28 | ابحث: الصبر | Search: patience | ፈልግ፦ ትዕግሥት |
| 0:28–0:36 | موضوعات فرعية • مواضع بحسب السور | Sub-topics • Places by surah | ንዑስ ርዕሶች • ቦታዎች በሱራ |
| 0:36–0:43 | الفرعي ينزل مستوى | A sub-topic goes one level down | ንዑስ ርዕስ አንድ ደረጃ ወደታች ይወስዳል |
| 0:43–0:51 | الآية ← صفحة دراسة الآية | Ayah → Ayah Study page | አያ → የአያ ጥናት ገጽ |
| 0:51–0:57 | «لا توجد موضوعات مطابقة» | “No matching topics” | «የሚዛመድ ርዕስ የለም» |
| 0:57–1:02 | غدًا: تشجير السور | Tomorrow: surah trees | ነገ፦ የሱራ ዛፎች |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P21 (Low): a slow broad search can overwrite the results of a newer one. Type the whole word in one go.
- LRN-P26 (Improvement): topic places show only «surah : ayah», not the ayah text.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Menu entry is «موضوعات القرآن»; the screen title is «فهرس الموضوعات القرآنية».
- The opening list is ordered by number of ayat (most first), not by breadth.
- Under each topic the count reads «N آية».

Code: lib/screens/quran_learning/topic_index_screen.dart (_search('') on open, ql_topic_search_hint, 350 ms debounce, ql_topic_no_results, ql_topic_subtopics chips, ql_topic_places · N grouped by surah, _openAyah → AyahStudyScreen); lib/repositories/quran_corpus_repository.dart searchTopics (ORDER BY ayat DESC); assets/quran/corpus/topics.json.gz.
