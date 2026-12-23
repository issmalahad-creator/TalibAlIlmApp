# Day 191 · KNW-3 · داخل عقدة الشجرة / Inside a tree node: quote, source, branch

Amharic title: በዛፉ መስቀለኛ ውስጥ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كل عقدة في الشجرة كلام العالم نفسه، برقم الصفحة.
- **English:** Every node in the tree is the scholar's own words, with the page number.
- **Amharic (needs native check):** በዛፉ ያለ እያንዳንዱ መስቀለኛ የሊቁ ራሱ ቃል ነው፣ ከገጹ ቁጥር ጋር።

Sources:
- The quote box shows Ibn Rajab's words from Jami' al-Ulum wal-Hikam as stored in assets/knowledge_trees/tashjeer_hadith_niyyat.json (node «منزلته»); shown on screen, not read aloud.

## Before recording

- Windows, 540×960. Tree «إنما الأعمال بالنيات» open (from «الحديث 1» › «شجرة الحديث»), walk finished or skipped.
- Internet on: «اقرأ الموضع في الكتاب» opens Jami' al-Ulum (turath.io book 10443), which has no offline pack.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كل عقدة في الشجرة كلام العالم نفسه، برقم الصفحة. | Every node in the tree is the scholar's own words, with the page number. |
| 0:06–0:13 | اضغط عقدة «منزلته»: تنزل بطاقة باسمها، وتحته الأصل الذي تتفرّع منه. | Click the node Its standing: a card slides up with its name, and under it the node it branches from. |
| 0:13–0:20 | وشارة نوعها، مثل «منزلته» أو «قسمٌ ذكره» أو «قولٌ منقول». | And a badge for its kind, such as Its standing, A division he states, or A reported view. |
| 0:20–0:28 | ثم مربع «من الشرح» بكلام ابن رجب بحروفه، والكتاب والصفحة تحته. | Then the From the commentary box with Ibn Rajab's exact words, and the book and page under it. |
| 0:28–0:34 | وفي الأسفل فروعها، وعددها بين قوسين. | At the bottom are its branches, with their number in brackets. |
| 0:34–0:42 | اضغط «افتح هذا الفرع»: يُفتح شجرة مستقلة، ومساره تحت العنوان. | Press Open this branch: it opens as its own tree, with its path under the title. |
| 0:42–0:53 | ارجع وافتحها ثانية، واضغط «اقرأ الموضع في الكتاب»: يفتح الكتاب على تلك الصفحة، ويحتاج إنترنت. | Go back, open it again and press Read it in the book: the book opens on that page; this needs internet. |
| 0:53–1:00 | غدًا: «أعد بناء الشجرة». | Tomorrow: Rebuild the tree. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Tree «إنما الأعمال بالنيات» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | Tree | node «منزلته» | click | text: منزلته | 2.0 s | Sheet: «منزلته», «من مباحث: إنما الأعمال بالنيات», «اقرأ الموضع في الكتاب», «افتح هذا الفرع», the kind chip, the quote. |
| 3 | 0:09 | Node sheet «منزلته» | line «من مباحث: إنما الأعمال بالنيات» | hover | text: من مباحث | 4.0 s |  |
| 4 | 0:13.5 | Node sheet | kind chip | hover | fraction: [0.82, 0.69] | 6.0 s | The chip sits under the two buttons; check the place in the dry run. |
| 5 | 0:20 | Node sheet | quote box «من الشرح» | hover | text: من الشرح | 7.0 s |  |
| 6 | 0:28 | Node sheet | children line «أقوال الأئمة في (3)» and chips | hover | text: (3) | 5.0 s | Drag the sheet up a little first if the chips are hidden. |
| 7 | 0:34 | Node sheet | button «افتح هذا الفرع» | click | text: افتح هذا الفرع | 2.5 s |  |
| 8 | 0:37 | Branch tree «منزلته» | path line «إنما الأعمال بالنيات» under the title | hover | fraction: [0.5, 0.045] | 4.5 s |  |
| 9 | 0:42 | Branch tree | back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.5 s |  |
| 10 | 0:44 | Tree | node «منزلته» | click | text: منزلته | 2.0 s |  |
| 11 | 0:46.5 | Node sheet | button «اقرأ الموضع في الكتاب» | click | text: اقرأ الموضع في الكتاب | 4.0 s | The Turath reader opens Jami' al-Ulum on the node's page. |
| 12 | 0:51 | Turath reader «جامع العلوم والحكم…» | (hold) | wait |  | 9.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كلام العالم برقم الصفحة | The scholar's words, with the page | የሊቁ ቃል ከገጹ ጋር |
| 0:06–0:13 | «منزلته» ← «من مباحث: …» | Its standing → branch of … | «ደረጃው» → «ከ… ክፍሎች» |
| 0:13–0:20 | شارة النوع | Kind badge | የዓይነት ምልክት |
| 0:20–0:28 | «من الشرح» • الكتاب والصفحة | From the commentary • book and page | «ከማብራሪያው» • መጽሐፍና ገጽ |
| 0:28–0:34 | الفروع وعددها | Branches and their count | ቅርንጫፎችና ብዛታቸው |
| 0:34–0:42 | «افتح هذا الفرع» • المسار | Open this branch • the path | «ይህን ቅርንጫፍ ክፈት» • መንገዱ |
| 0:42–0:53 | «اقرأ الموضع في الكتاب» (إنترنت) | Read it in the book (internet) | «በመጽሐፉ አንብብ» (ኢንተርኔት) |
| 0:53–1:00 | غدًا: أعد بناء الشجرة | Tomorrow: rebuild the tree | ነገ፦ ዛፉን እንደገና ገንባ |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P8 (Medium): the «من …» line in the sheet is Arabic in every language (meant so, per the code comment).
- LIB-P2 (Medium): in an online book, next page has no last-page limit.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The «شجرة كل حديث» chips (trunk of «ما يدور عليه الدين») are left out to keep to 60 s.
- The node's book and page line comes from the tree data (source name, author, locator).

Code: lib/screens/knowledge/tashjeer_screen.dart:140-146 (_tap), :150-163 (_read), :165-300 (_open sheet: «من …», «اقرأ الموضع في الكتاب», «افتح هذا الفرع», _KindChip, «من الشرح», «شجرة كل حديث», children count), :303-337 (_KindChip); assets/knowledge_trees/tashjeer_hadith_niyyat.json (node manzila: rel مباحثه, kind manzila, pg 52, 3 children «أقوال الأئمة في»).
