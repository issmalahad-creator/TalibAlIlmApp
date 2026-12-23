# Day 204 · KNW-16 · السلسلة: المتن والشرح والأدلة / The fiqh chain: matn, sharh, evidence

Amharic title: ሰንሰለቱ፦ ጽሑፍ፣ ማብራሪያ፣ ማስረጃ (needs native check)

Length: about 68 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** من مسألةٍ في المتن إلى شرحها ودليلها، في بطاقة واحدة.
- **English:** From a ruling in the text to its explanation and evidence, in one sheet.
- **Amharic (needs native check):** በጽሑፉ ካለ ጉዳይ ወደ ማብራሪያውና ማስረጃው፣ በአንድ ካርድ።

Sources:
- Ayah named, not quoted: Al-Ma'idah 5:6, the ayah al-Rawd cites for «باب فروض الوضوء وصفته» (assets/knowledge_trees/zad_taharah.json, masala zad.taharah.wudu.1, ayat [[5, 6]]). The screen shows its text from the app's Quran data; the narration does not read it.

## Before recording

- Start on «شجرة الفقه: زاد المستقنع» open on «كتاب الطهارة» (from the menu search, as in day 203). Walk finished.
- Internet on: «المتن والشرح جنبًا إلى جنب» opens two Turath readers (Zad 11230 and al-Rawd 1679), which read turath.io without offline packs.
- The matn, the explanation and the hadith are shown, not read. No ruling is stated in the narration.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | من مسألةٍ في المتن إلى شرحها ودليلها، في بطاقة واحدة. | From a ruling in the text to its explanation and evidence, in one sheet. |
| 0:06–0:12 | في شجرة الفقه، اضغط ورقة «فروضه ستة» في باب الوضوء. | In the fiqh tree, tap the leaf “its obligatory acts are six” in the wudu chapter. |
| 0:12–0:19 | تصعد «السلسلة»، وعنوانها: «كتاب الطهارة · باب فروض الوضوء وصفته». | The chain rises, titled: Book of Purification, chapter on the obligatory acts of wudu. |
| 0:19–0:28 | زر «المتن والشرح جنبًا إلى جنب» يفتح زاد المستقنع والروض المربع متجاورين، كلٌّ عند صفحته. ارجع. | The button “Text and explanation side by side” opens Zad and al-Rawd next to each other, each at its page. Go back. |
| 0:28–0:35 | بطاقة «المتن»: نص المسألة، وتحته كلمة الحكم ملوّنة. | The “Text” card: the ruling's words, with its ruling word in colour below. |
| 0:35–0:43 | بطاقة «الشرح»: شرح الروض لهذه المسألة. «اقرأ الشرح كله» يكمله هنا، و«اقرأ الشرح كاملًا» يفتح الكتاب. | The “Explanation” card: al-Rawd on this ruling. “Read the whole explanation” expands it here; “Read the full explanation” opens the book. |
| 0:43–0:50 | بطاقة «من القرآن»: الآية التي استشهد بها الروض. اضغطها لتفتح صفحة دراسة الآية، ثم ارجع. | The “From the Quran” card: the ayah al-Rawd cites. Tap it to open the ayah study page, then go back. |
| 0:50–0:57 | ثم «الأدلة»: أحاديث الباب كلها من بلوغ المرام، اثنان أولًا، ثم «عرض الكل». | Then “Evidence”: all the chapter's hadith from Bulugh al-Maram, two at first, then “Show all”. |
| 0:57–1:04 | وفي الآخر «شروح أوسع»: اضغط كتابًا ليُفتح عند هذا الباب في مكتبة تراث. | Last, “Fuller commentaries”: tap a book to open it at this chapter in the Turath library. |
| 1:04–1:08 | غدًا: من الآية إلى الفقه. | Tomorrow: from the ayah to fiqh. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Fiqh tree «كتاب الطهارة» | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Fiqh tree «كتاب الطهارة» | leaf «فروضه ستة: غسل الوجه والفم والأنف منه…» under «باب فروض الوضوء وصفته» | click | text: فروضه ستة | 4.0 s | If the leaf is too small to hit, zoom with the wheel over that branch first (dry run). |
| 3 | 0:12 | Chain sheet | title «كتاب الطهارة · باب فروض الوضوء وصفته» | hover | text: كتاب الطهارة · باب فروض الوضوء وصفته | 6.0 s |  |
| 4 | 0:19 | Chain sheet | button «المتن والشرح جنبًا إلى جنب» | click | text: المتن والشرح جنبًا إلى جنب | 5.0 s | Two readers side by side (internet). |
| 5 | 0:25 | Side-by-side readers | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 6 | 0:28 | Chain sheet | card «المتن» and its ruling chip «فرض» | hover | text: المتن | 6.0 s |  |
| 7 | 0:35 | Chain sheet | sheet list | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.75] | 1.5 s | With a mouse the sheet may not resize by dragging (LRN-P11); the wheel scrolls its content. |
| 8 | 0:37 | Chain sheet | «اقرأ الشرح كله» under the «الشرح» card | click | text: اقرأ الشرح كله | 2.5 s |  |
| 9 | 0:40 | Chain sheet | «اقرأ الشرح كاملًا» | hover | text: اقرأ الشرح كاملًا | 2.5 s | Hover only. |
| 10 | 0:43 | Chain sheet | sheet list | scroll {'direction': 'down', 'clicks': 8} | fraction: [0.5, 0.75] | 1.5 s |  |
| 11 | 0:45 | Chain sheet | ayah line «المائدة · 6» in «من القرآن» | click | text: المائدة · 6 | 3.0 s | Ayah study page opens. |
| 12 | 0:48 | Ayah study | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 13 | 0:50 | Chain sheet | sheet list | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.75] | 2.0 s |  |
| 14 | 0:53 | Chain sheet | «عرض الكل (26)» under «الأدلة» | click | text: عرض الكل | 3.0 s |  |
| 15 | 0:57 | Chain sheet | sheet list (to the end) | scroll {'direction': 'down', 'clicks': 40} | fraction: [0.5, 0.75] | 2.0 s |  |
| 16 | 1:00 | Chain sheet | «الشرح الممتع على زاد المستقنع» in «شروح أوسع» | hover | text: الشرح الممتع على زاد المستقنع | 4.0 s | Hover only. |
| 17 | 1:04 | Chain sheet | (hold) | wait |  | 4.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | من المتن إلى الشرح إلى الدليل | From text to explanation to evidence | ከጽሑፍ ወደ ማብራሪያ ወደ ማስረጃ |
| 0:06–0:12 | اضغط ورقة «فروضه ستة» | Tap the leaf “its obligatory acts are six” | «ፈርዶቹ ስድስት ናቸው» የሚለውን ቅጠል ይንኩ |
| 0:12–0:19 | «كتاب الطهارة · باب فروض الوضوء وصفته» | Purification · obligatory acts of wudu | ጠሃራ · የውዱእ ግዴታዎች |
| 0:19–0:28 | «المتن والشرح جنبًا إلى جنب» | “Text and explanation side by side” | «ጽሑፍና ማብራሪያ ጎን ለጎን» |
| 0:28–0:35 | «المتن» وكلمة الحكم ملوّنة | “Text” with the ruling word in colour | «ጽሑፍ» እና ባለ ቀለም የብይን ቃል |
| 0:35–0:43 | «الشرح»: كله هنا، أو في الكتاب | “Explanation”: all here, or in the book | «ማብራሪያ»፦ ሙሉውን እዚህ ወይም በመጽሐፉ |
| 0:43–0:50 | «من القرآن» ← دراسة الآية | “From the Quran” → ayah study | «ከቁርኣን» → የአንቀጹ ጥናት |
| 0:50–0:57 | «الأدلة» من بلوغ المرام • «عرض الكل» | “Evidence” from Bulugh al-Maram • “Show all” | «ማስረጃ» ከቡሉግ አል-መራም • «ሁሉንም አሳይ» |
| 0:57–1:04 | «شروح أوسع» في مكتبة تراث | “Fuller commentaries” in the Turath library | «ሰፋ ያሉ ማብራሪያዎች» በቱራስ ቤተ መጻሕፍት |
| 1:04–1:08 | غدًا: من الآية إلى الفقه | Tomorrow: from the ayah to fiqh | ነገ፦ ከአንቀጹ ወደ ፊቅህ |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P11 (Medium): with a mouse the sheet probably can't be resized by dragging; the wheel scrolls its content instead.

## Windows vs Android

On the phone drag the sheet up or down to resize it and down to close; on Windows scroll with the wheel or press Esc to close.

## Changed from the syllabus after checking the code

- Filmed on the ruling «فروضه ستة…» (masala wudu.1). It has no hadith of its own, so the «من السنة» card does not appear; it shows only for rulings where al-Rawd cites a hadith.
- «عرض الكل» shows the count of the chapter's other hadith: 26 for «باب الوضوء».
- «شروح أوسع» for this chapter lists «الشرح الممتع على زاد المستقنع» and «حاشية الروض المربع».
- Dragging the sheet replaced by wheel scrolling on Windows.

Code: lib/screens/knowledge/fiqh_chain_sheet.dart (_openSideBySide, ft_matn card with _RulingChip, ft_sharh with maxLines 7 + ft_read_more + ft_read_sharh, ft_from_quran tiles → AyahStudyScreen, ft_from_sunnah, ft_evidence + ft_show_all, ft_more_shuruh); assets/knowledge_trees/zad_taharah.json (chapter wudu, bulugh «باب الوضوء» 26 hadith).
