# Day 202 · KNW-14 · دراسة شجرة متن / Studying a matn tree (Nukhba / Ajurrumiyya)

Amharic title: የአንድ ጽሑፍ ዛፍ ማጥናት (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** من المتن كله إلى باب واحد، ثم إلى صفحته في الكتاب.
- **English:** From the whole text to one chapter, then to its page in the book.
- **Amharic (needs native check):** ከጽሑፉ ሙሉ ወደ አንድ ምዕራፍ፣ ከዚያ በመጽሐፉ ወዳለው ገጹ።

## Before recording

- App open on the Mushaf home, Arabic.
- Internet on: «اقرأ الموضع في الكتاب» opens the Turath reader, which reads turath.io when the book's offline pack is not on the PC (al-Ajurrumiyya, turath book 11371).
- The matn quote in the sheet is shown, not read out.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | من المتن كله إلى باب واحد، ثم إلى صفحته في الكتاب. | From the whole text to one chapter, then to its page in the book. |
| 0:06–0:13 | افتح «المشجَّرات» من «كل الأقسام»، واضغط «الآجرومية». | Open “Knowledge trees” from “All sections”, and tap al-Ajurrumiyya. |
| 0:13–0:20 | يمرّ ضوء على فروع الشجرة. انتظره، أو اضغط «تخطٍّ» في الأسفل. | A light runs along the tree's branches. Wait for it, or tap “Skip” at the bottom. |
| 0:20–0:30 | اضغط فرع «أقسام الكلام». تظهر بطاقة: «من أبواب: الآجرومية»، ثم «من المتن» بكلام ابن آجرّوم نفسه ورقم صفحته. | Tap the branch “Parts of speech”. A card appears: “one of the chapters of al-Ajurrumiyya”, then “From the matn” with Ibn Ajurrum's own words and the page. |
| 0:30–0:38 | اضغط «افتح هذا الفرع»: يصير الباب جذعًا، وتحت العنوان المسار: «الآجرومية». | Tap “Open this branch”: the chapter becomes the trunk, and the path under the title shows al-Ajurrumiyya. |
| 0:38–0:46 | اضغط «الاسم وعلاماته»، ثم «اقرأ الموضع في الكتاب»: تُفتح صفحته في قارئ تراث. | Tap “The noun and its signs”, then “Read the place in the book”: its page opens in the Turath reader. |
| 0:46–0:54 | ارجع مرة. وزر القطعة في الأعلى، «أعد بناء الشجرة»، يجعل هذا الفرع وحده بطاقات تذكّر. | Go back once. The puzzle button at the top, “Rebuild the tree”, turns just this branch into recall cards. |
| 0:54–1:02 | والطريقة نفسها في «نخبة الفكر» و«الورقات» و«العقيدة الواسطية». غدًا: شجرة الفقه. | It works the same in Nukhba, al-Waraqat and al-Wasitiyyah. Tomorrow: the fiqh tree. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `المشجرات` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10.5 | Side menu › search | result «المشجَّرات» | click | text: المشجَّرات | 1.5 s | Menu closes and the section opens. |
| 6 | 0:11.5 | Knowledge trees | card «الآجرومية» | click | text: الآجرومية | 1.5 s |  |
| 7 | 0:13 | Tree «الآجرومية» | walking light on the branches | wait |  | 3.0 s |  |
| 8 | 0:16 | Tree «الآجرومية» | «تخطٍّ» in the dark pill at the bottom | click | text: تخطٍّ | 4.0 s | The pill then shows «أعد المرور». |
| 9 | 0:20 | Tree «الآجرومية» | node «أقسام الكلام» | click | text: أقسام الكلام | 2.0 s |  |
| 10 | 0:22 | Node sheet «أقسام الكلام» | line «من أبواب: الآجرومية» | hover | text: من أبواب | 3.0 s |  |
| 11 | 0:25 | Node sheet | quote box «من المتن» with the page line | hover | text: من المتن | 5.0 s |  |
| 12 | 0:31 | Node sheet | button «افتح هذا الفرع» | click | text: افتح هذا الفرع | 2.0 s |  |
| 13 | 0:33 | Branch «أقسام الكلام» | breadcrumb «الآجرومية» under the title | hover | offset_from_top_center_px: [0, 40] | 5.0 s | The walk replays on the new trunk; it can run while the narration continues. |
| 14 | 0:38 | Branch «أقسام الكلام» | node «الاسم وعلاماته» | click | text: الاسم وعلاماته | 2.5 s |  |
| 15 | 0:41 | Node sheet «الاسم وعلاماته» | button «اقرأ الموضع في الكتاب» | click | text: اقرأ الموضع في الكتاب | 5.0 s | Turath reader opens at the page (needs internet without the offline pack). |
| 16 | 0:46 | Turath reader | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 17 | 0:48 | Branch «أقسام الكلام» | puzzle button «أعد بناء الشجرة» (left end of the app bar) | hover | name: أعد بناء الشجرة (fallback [-512, 28] px from top-right) | 6.0 s | Hover only; the rebuild screen was its own video (KNW-4). |
| 18 | 0:54 | Branch «أقسام الكلام» | (hold) | wait |  | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | من المتن إلى الباب إلى الصفحة | From the text to the chapter to the page | ከጽሑፉ ወደ ምዕራፉ ወደ ገጹ |
| 0:06–0:13 | «المشجَّرات» ← «الآجرومية» | “Knowledge trees” → al-Ajurrumiyya | «የዕውቀት ዛፎች» → አጁሩሚያ |
| 0:13–0:20 | انتظر الضوء أو «تخطٍّ» | Wait for the light, or “Skip” | ብርሃኑን ይጠብቁ ወይም «ዝለል» |
| 0:20–0:30 | «من المتن»: كلام المؤلف ورقم الصفحة | “From the matn”: the author's words and page | «ከጽሑፉ»፦ የደራሲው ቃልና ገጹ |
| 0:30–0:38 | «افتح هذا الفرع» ← الباب جذعًا | “Open this branch” → chapter as trunk | «ይህን ቅርንጫፍ ክፈት» → ምዕራፉ ግንድ ይሆናል |
| 0:38–0:46 | «اقرأ الموضع في الكتاب» | “Read the place in the book” | «ቦታውን በመጽሐፉ አንብብ» |
| 0:46–0:54 | «أعد بناء الشجرة» لهذا الفرع | “Rebuild the tree” for this branch | ለዚህ ቅርንጫፍ «ዛፉን እንደገና ገንባ» |
| 0:54–1:02 | نخبة • الورقات • الواسطية • غدًا: شجرة الفقه | Nukhba • Waraqat • Wasitiyyah • Tomorrow: fiqh tree | ኑኽባ • ወረቃት • ዋሲጢያ • ነገ፦ የፊቅህ ዛፍ |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P18 (Improvement): zoom is mouse wheel or pinch only; no zoom buttons or keyboard keys on the tree.
- KNW-P19 (Improvement): no search inside a tree.
- KNW-P15 (Low): the rebuild screen shows «جاري تجهيز صفحات القرآن…» while loading a matn tree (not shown here).

## Windows vs Android

Same on both; on the phone pinch to zoom the tree, on Windows use the mouse wheel.

## Changed from the syllabus after checking the code

- Filmed on al-Ajurrumiyya. Its first-level branches are its chapters, so the sheet line reads «من أبواب: الآجرومية» (Nukhba's reads «من أقسام: نخبة الفكر»).
- After «اقرأ الموضع في الكتاب» the video goes back once (to the branch), where the puzzle button rebuilds only that branch; going back twice would rebuild the whole matn.

Code: lib/screens/knowledge/tashjeer_screen.dart (breadcrumb path in AppBar title, _open sheet: rel line, tsj_read_in_book, tsj_open_branch, tsj_from_matn quote box, tsj_rebuild action); lib/widgets/knowledge_tree_3d.dart (_WalkControls: usul_walk_skip/replay); assets/knowledge_trees/tashjeer_ajurrumiyya.json (turath_book_id 11371, nodes kalam/ism).
