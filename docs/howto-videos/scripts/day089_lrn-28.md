# Day 89 · LRN-28 · سلسلة المقطع / Surah tree: a section's chain

Amharic title: የሱራ ዛፍ፦ የአንድ ክፍል ሰንሰለት (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ورقة واحدة في الشجرة تفتح لك كل ما يخص مقطعها.
- **English:** One leaf of the tree opens everything about its section.
- **Amharic (needs native check):** በዛፉ ላይ ያለ አንድ ቅጠል ስለ ክፍሉ ያለውን ሁሉ ይከፍታል።

## Before recording

- Surah tree open on يوسف (as at the end of days 87-88), walk finished or skipped, About sheet closed.
- Zoom so the second branch (7–20) and its leaves are visible; the demo leaf is «11–14 · بإلهام النبوة تتكلم الأبوة» (4 ayat, so «عرض الكل (4)» shows under al-Mukhtasar).
- Internet on: «اقرأه في الكتاب» opens al-Biqaʿi's book in the Turath reader online. The card «تناسب الآيات» shows here because al-Biqaʿi starts a section at ayah 12.
- The sheet loads ayah by ayah (LRN-P19): wait for the spinner to go before the take continues.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ورقة واحدة في الشجرة تفتح لك كل ما يخص مقطعها. | One leaf of the tree opens everything about its section. |
| 0:06–0:13 | الأغصان ركوعات المصحف، والأوراق مقاطع السعدي. اضغط ورقة «11–14». | Branches are the mushaf's rukuʿ, leaves are al-Saʿdi's sections. Press the leaf “11–14”. |
| 0:13–0:21 | تُفتح بطاقة باسم السورة ومدى الآيات، وتحته شريحة «موضوع» من فهرس Quranpedia. | A sheet opens with the surah and the ayah range, and under it a “Topic” chip from the Quranpedia index. |
| 0:21–0:29 | أولًا بطاقة «الآيات» بنصّها، ثم «تناسب الآيات» من البقاعي، مع «اقرأه في الكتاب». | First the “Ayat” card with their text, then “How the ayat connect” from al-Biqaʿi, with “Read it in the book”. |
| 0:29–0:37 | بعدها تفسير «السعدي»، ثم «المختصر» آيةً آية. يظهر ثلاث آيات، و«عرض الكل» يكمل الباقي. | Then al-Saʿdi's tafsir, then al-Mukhtasar ayah by ayah. Three ayat show, and “Show all” adds the rest. |
| 0:37–0:45 | وفي «موضوعات هذه الآيات» شرائح تفتح كل موضوع في فهرس الموضوعات. | Under “Topics of these ayat”, chips open each topic in the topic index. |
| 0:45–0:51 | وإن استُدلّ بآية منها في الفقه ظهرت شرائح «في الفقه». | If one of them is cited in fiqh, “In fiqh” chips appear too. |
| 0:51–0:57 | وفي الأسفل «ادرس هذه الآيات مفصّلةً» يفتح صفحة دراسة الآية. | At the bottom, “Study these ayat in depth” opens the Ayah Study page. |
| 0:57–1:02 | غدًا: من الآية في المصحف إلى مكانها في التشجير. | Tomorrow: from an ayah in the mushaf to its place in the tree. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Surah tree «تشجير السور · يوسف» | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Surah tree | branch «7–20 · …» | hover | text: 7–20 | 3.0 s |  |
| 3 | 0:10 | Surah tree | leaf «11–14 · بإلهام النبوة تتكلم الأبوة» | click | text: 11–14 | 3.0 s | Chain sheet rises to 70 % of the window; wait for the spinner to go. |
| 4 | 0:13 | Surah tree › chain sheet | title «يوسف · الآيات 11–14» | hover | text: يوسف · الآيات | 3.5 s |  |
| 5 | 0:17 | Surah tree › chain sheet | chip «موضوع: بإلهام النبوة تتكلم الأبوة» | hover | text: موضوع: | 4.0 s |  |
| 6 | 0:21 | Surah tree › chain sheet | sheet content | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.7] | 2.5 s |  |
| 7 | 0:24 | Surah tree › chain sheet | card «تناسب الآيات» with «عند الآية 12» | hover | text: تناسب الآيات | 2.5 s |  |
| 8 | 0:26.5 | Surah tree › chain sheet | button «اقرأه في الكتاب» | hover | text: اقرأه في الكتاب | 2.5 s | Hover only; day 88 showed the book opening. |
| 9 | 0:29 | Surah tree › chain sheet | sheet content | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.7] | 3.0 s |  |
| 10 | 0:33 | Surah tree › chain sheet | button «عرض الكل (4)» under «المختصر» | click | text: عرض الكل | 4.0 s | The fourth ayah's al-Mukhtasar paragraph appears. |
| 11 | 0:37 | Surah tree › chain sheet | sheet content | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.7] | 2.0 s |  |
| 12 | 0:39.5 | Surah tree › chain sheet | card «موضوعات هذه الآيات» (chips) | hover | text: موضوعات هذه الآيات | 11.0 s | If «في الفقه: استُدلّ بها في» chips show under it, move the mouse over them at t=45. |
| 13 | 0:51 | Surah tree › chain sheet | button «ادرس هذه الآيات مفصّلةً» | click | text: ادرس هذه الآيات مفصّلةً | 3.5 s | Ayah Study opens at يوسف 11 (the section's first ayah). |
| 14 | 0:55 | Ayah Study «يوسف • 11» | back arrow (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.5 s | Back to the tree with the sheet still open. |
| 15 | 0:57 | Surah tree › chain sheet | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل المقطع في ورقة واحدة | A whole section in one leaf | ሙሉ ክፍል በአንድ ቅጠል |
| 0:06–0:13 | اضغط ورقة «11–14» | Press the leaf “11–14” | ቅጠል «11–14»ን ይጫኑ |
| 0:13–0:21 | السورة • المدى • «موضوع» | Surah • range • “Topic” | ሱራ • ክልል • «ርዕስ» |
| 0:21–0:29 | «الآيات» ثم «تناسب الآيات» | “Ayat”, then “How the ayat connect” | «አያዎች»፣ ከዚያ «የአያዎቹ ትስስር» |
| 0:29–0:37 | السعدي • المختصر • «عرض الكل» | al-Saʿdi • al-Mukhtasar • “Show all” | አስ-ሰዕዲ • አል-ሙኽተሰር • «ሁሉንም አሳይ» |
| 0:37–0:45 | «موضوعات هذه الآيات» | “Topics of these ayat” | «የእነዚህ አያዎች ርዕሶች» |
| 0:45–0:51 | «في الفقه» إن وُجد | “In fiqh”, when there is one | «በፊቅህ»፣ ካለ |
| 0:51–0:57 | «ادرس هذه الآيات مفصّلةً» | “Study these ayat in depth” | «እነዚህን አያዎች በዝርዝር ያጥኑ» |
| 0:57–1:02 | غدًا: من الآية إلى التشجير | Tomorrow: from ayah to tree | ነገ፦ ከአያ ወደ ዛፉ |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P19 (Low): the chain sheet loads ayah by ayah behind one spinner, and errors look like 'no data'.
- LRN-P20 (Low): «ادرس هذه الآيات مفصّلةً» opens only the section's first ayah.

## Windows vs Android

Same on both; on the phone the sheet is dragged up with a finger instead of scrolled with the wheel.

## Changed from the syllabus after checking the code

- Card order in the code: «الآيات», «تناسب الآيات» (only when al-Biqaʿi starts a section inside the span), «السعدي», «المختصر», «موضوعات هذه الآيات», then the fiqh chips and the study button.
- Under the topic chip the sheet also repeats a one-line «مقصود السورة: …»; not narrated.
- Demo leaf يوسف 11–14 chosen from assets/knowledge_trees/surahs.json so «عرض الكل (4)» appears.

Code: lib/screens/knowledge/surah_tree_screen.dart (SurahChainSheet: st_ayat, st_topic, st_munasaba + st_at_ayah, st_read_in_book, st_saadi, st_mukhtasar, ft_show_all, st_topics_here, FiqhAyahLinks ft_cited_in, st_study_ayah → AyahStudyScreen(span.a1)); lib/models/surah_tree.dart (NazmSection.startingIn); assets/knowledge_trees/surahs.json, nazm_munasabat.json.
