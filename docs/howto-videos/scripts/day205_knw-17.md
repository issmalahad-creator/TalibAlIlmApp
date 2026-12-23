# Day 205 · KNW-17 · من الآية إلى الفقه / From an ayah to the fiqh tree

Amharic title: ከአንቀጹ ወደ ፊቅህ ዛፍ (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** في أي مسائل الفقه استُدلّ بهذه الآية؟ اعرف ذلك من المصحف نفسه.
- **English:** Which fiqh rulings use this ayah as evidence? Find out from the Mushaf itself.
- **Amharic (needs native check):** ይህ አንቀጽ በየትኞቹ የፊቅህ ጉዳዮች ማስረጃ ሆነ? ከሙስሐፉ ራሱ ይወቁ።

Sources:
- Ayah named, not quoted: Al-Ma'idah 5:6. Its fiqh links come from assets/knowledge_trees/ayah_links.json key "5:6": «باب فروض الوضوء وصفته» and «باب التيمم» in «كتاب الطهارة».

## Before recording

- App open on the Mushaf home, Arabic, toolbar showing.
- Dry run: note where the ayah-end medallion of Al-Ma'idah 6 sits on page 108 in the 540×960 window, and put that position in the medallion step.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | في أي مسائل الفقه استُدلّ بهذه الآية؟ اعرف ذلك من المصحف نفسه. | Which fiqh rulings use this ayah as evidence? Find out from the Mushaf itself. |
| 0:06–0:14 | اضغط Ctrl وG، واكتب «المائدة ٦»، ثم اضغط نتيجة الآية. | Press Ctrl+G, type “Al-Ma'idah 6”, then tap the ayah result. |
| 0:14–0:21 | في الصفحة، اضغط رقم الآية السادسة في آخرها: تصعد بطاقة الآية. | On the page, tap the number at the end of ayah six: the ayah card rises. |
| 0:21–0:30 | تحت الآية سطر بأيقونة الشجرة: «في الفقه: استُدلّ بها في»، وتحته رقاقتان: باب فروض الوضوء، وباب التيمم. | Under the ayah is a line with a tree icon, “In fiqh: cited as evidence in”, with two chips: the wudu chapter and the tayammum chapter. |
| 0:30–0:38 | اضغط الأولى: تُفتح شجرة الفقه على كتاب الطهارة، وتصعد سلسلة المسألة مباشرة. | Tap the first: the fiqh tree opens on the Book of Purification, and the ruling's chain rises straight away. |
| 0:38–0:45 | وفي السلسلة ترى هذه الآية نفسها في بطاقة «من القرآن». | In the chain you see this same ayah in the “From the Quran” card. |
| 0:45–0:52 | أغلق البطاقة لترى مكان المسألة في الشجرة بين أخواتها. | Close the sheet to see where the ruling sits in the tree, among the others. |
| 0:52–0:58 | غدًا: العقيدة الواسطية، احفظ واختبر نفسك. | Tomorrow: al-Aqidah al-Wasitiyyah, memorize and test yourself. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | keyboard | key `Ctrl+G` |  | 1.0 s | Opens the «انتقل إلى» sheet. |
| 3 | 0:07.5 | Go to «انتقل إلى» | search box | type `المائدة ٦` | focused:  | 2.0 s | If the box is not focused, click it first. |
| 4 | 0:10.5 | Go to | result «المائدة – آية ٦» | click | text: آية | 3.0 s | The only result with the word «آية». Reader jumps to page 108. |
| 5 | 0:15 | Mushaf, page 108 | ayah-end medallion of ayah 6 | click | fraction: [0.5, 0.5] | 4.0 s | PLACEHOLDER position: take it from the dry-run screenshot. The ayah lights up and the sheet rises. |
| 6 | 0:21 | Ayah sheet (المائدة 6) | line «في الفقه: استُدلّ بها في» (tree icon) | hover | text: في الفقه: استُدلّ بها في | 4.0 s |  |
| 7 | 0:25 | Ayah sheet | chips «الطهارة · باب فروض الوضوء وصفته» and «الطهارة · باب التيمم» | hover | text: باب التيمم | 5.0 s |  |
| 8 | 0:31 | Ayah sheet | chip «الطهارة · باب فروض الوضوء وصفته» | click | text: باب فروض الوضوء وصفته | 5.0 s | Fiqh tree opens on «كتاب الطهارة» and the chain sheet opens on the ruling «فروضه ستة…». |
| 9 | 0:38 | Chain sheet | sheet list | scroll {'direction': 'down', 'clicks': 10} | fraction: [0.5, 0.75] | 2.0 s |  |
| 10 | 0:40 | Chain sheet | «من القرآن» card with «المائدة · 6» | hover | text: المائدة · 6 | 5.0 s |  |
| 11 | 0:46 | Chain sheet | (close the sheet) | key `Escape` |  | 1.0 s |  |
| 12 | 0:47.5 | Fiqh tree «كتاب الطهارة» | branch «باب فروض الوضوء وصفته» | hover | text: باب فروض الوضوء وصفته | 4.5 s |  |
| 13 | 0:52 | Fiqh tree | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | من المصحف إلى مسائل الفقه | From the Mushaf to fiqh rulings | ከሙስሐፉ ወደ ፊቅህ ጉዳዮች |
| 0:06–0:14 | Ctrl+G ← «المائدة ٦» | Ctrl+G → “Al-Ma'idah 6” | Ctrl+G → «አል-ማኢዳ 6» |
| 0:14–0:21 | اضغط رقم الآية | Tap the ayah number | የአንቀጹን ቁጥር ይንኩ |
| 0:21–0:30 | «في الفقه: استُدلّ بها في» | “In fiqh: cited as evidence in” | «በፊቅህ፦ ማስረጃ የሆነበት» |
| 0:30–0:38 | الرقاقة ← الشجرة والسلسلة معًا | The chip → tree and chain together | ቺፑ → ዛፉና ሰንሰለቱ አብረው |
| 0:38–0:45 | الآية نفسها في «من القرآن» | The same ayah under “From the Quran” | ያው አንቀጽ በ«ከቁርኣን» ስር |
| 0:45–0:52 | أغلق لترى مكان المسألة | Close to see the ruling's place | የጉዳዩን ቦታ ለማየት ይዝጉ |
| 0:52–0:58 | غدًا: العقيدة الواسطية | Tomorrow: al-Wasitiyyah | ነገ፦ አል-ዋሲጢያ |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Ctrl+G is the Windows shortcut; on the phone tap the surah title in the top bar to open «انتقل إلى».

## Changed from the syllabus after checking the code

- For Al-Ma'idah 6 the line shows two chips: «الطهارة · باب فروض الوضوء وصفته» and «الطهارة · باب التيمم».
- The chain sheet opens on the first linked ruling (masala) when there is one, else on the chapter.
- Reached with Ctrl+G «المائدة ٦» (go to ayah) instead of paging.

Code: lib/screens/knowledge/fiqh_chain_sheet.dart (FiqhAyahLinks, ft_cited_in, ActionChip label '${kitab without كتاب} · ${title}', push FiqhTreeScreen with openChapterId/openMasalaId); lib/screens/knowledge/fiqh_tree_screen.dart (_load auto-open via addPostFrameCallback); lib/screens/quran_learning/knowledge_surface.dart:776; lib/widgets/mushaf/mushaf_go_to_sheet.dart (GoToKind.ayah label); assets/knowledge_trees/ayah_links.json.
