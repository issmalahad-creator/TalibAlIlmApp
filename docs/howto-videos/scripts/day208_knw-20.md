# Day 208 · KNW-20 · مدارج السالكين / Madarij al-Salikin (advanced)

Amharic title: መዳሪጅ አስ-ሳሊኪን (ከፍተኛ ደረጃ) (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** مدارج السالكين لابن القيم: كتاب متقدم، والتطبيق يقول لك ذلك بصراحة.
- **English:** Ibn al-Qayyim's Madarij al-Salikin: an advanced book, and the app tells you so plainly.
- **Amharic (needs native check):** የኢብኑል ቀይም መዳሪጅ አስ-ሳሊኪን፦ ከፍተኛ ደረጃ መጽሐፍ ነው፤ መተግበሪያው በግልጽ ይነግርዎታል።

Sources:
- No text is read aloud. The section shown is «مقدمة الكتاب: هِدَايَةُ الْقُرْآنِ» from the app's part 1 text, assets/aqeedah/madarij_part1.json (71 sections); its full-book page comes from assets/books/books_catalog.json (key madarij, excerpt_anchors[0] = 1).

## Before recording

- App open on the Mushaf home, Arabic.
- Test profile with no Madarij section read: «قرأته» cannot be undone (KNW-P7).
- Internet on, or the offline pack of «مدارج السالكين» on the device.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | مدارج السالكين لابن القيم: كتاب متقدم، والتطبيق يقول لك ذلك بصراحة. | Ibn al-Qayyim's Madarij al-Salikin: an advanced book, and the app tells you so plainly. |
| 0:06–0:13 | افتح «كل الأقسام»، واكتب «مدارج»، ثم افتح «مدارج السالكين». | Open “All sections”, type “Madarij”, then open “Madarij al-Salikin”. |
| 0:13–0:22 | في الأعلى صندوق أخضر: «مستوى متقدم»، يُنصح بإتقان العقيدة والفقه الأساسيين أولًا. لا قفل، والقرار لك. | At the top is a green box: “Advanced level”, master basic creed and fiqh first. Nothing is locked; it's your choice. |
| 0:22–0:28 | وتحته العدّاد: من واحد وسبعين مقطعًا في الجزء الأول. | Below it is the counter: out of seventy-one passages in part one. |
| 0:28–0:36 | اضغط المقطع الأول. اقرأ نصّه، وفي آخره زر «اقرأ هذا الموضع في الكتاب كاملًا». | Tap the first passage. Read its text; at the end is “Read this passage in the full book”. |
| 0:36–0:44 | يفتح الكتاب كله على صفحته. ارجع، ثم اضغط «قرأته». | It opens the whole book at its page. Go back, then tap “I read it”. |
| 0:44–0:52 | يظهر «قرأت هذا المقطع». وفي القائمة صار أمامه علامة خضراء. | “You read this passage” appears. In the list, it now has a green check. |
| 0:52–0:58 | غدًا: باب الأدب، دروس قصيرة للعمل اليومي. | Tomorrow: Good manners, short lessons for daily practice. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `مدارج` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10.5 | Side menu › search | result «مدارج السالكين» | click | text: مدارج السالكين | 1.5 s | Menu closes and the section opens. |
| 6 | 0:13 | Madarij «مدارج السالكين» | green box «مستوى متقدم — يُنصح…» | hover | text: مستوى متقدم | 8.5 s |  |
| 7 | 0:22 | Madarij | counter «0 من 71 مقطعًا — الجزء الأول…» | hover | text: من 71 مقطعًا | 5.5 s |  |
| 8 | 0:28 | Madarij | first section «مقدمة الكتاب: هِدَايَةُ الْقُرْآنِ» | click | text: مقدمة الكتاب | 2.0 s |  |
| 9 | 0:30.5 | Madarij section | section text | scroll {'direction': 'down', 'clicks': 25} | fraction: [0.5, 0.6] | 2.5 s | Long section: scroll to the end where the buttons are. |
| 10 | 0:34 | Madarij section | button «اقرأ هذا الموضع في الكتاب كاملًا» | click | text: اقرأ هذا الموضع في الكتاب كاملًا | 5.0 s | Turath reader opens «مدارج السالكين» at page 1. |
| 11 | 0:39.5 | Turath reader «مدارج السالكين» | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 12 | 0:41.5 | Madarij section | button «قرأته» | click | text: قرأته | 2.0 s | Permanent (KNW-P7). |
| 13 | 0:44 | Madarij section | line «قرأت هذا المقطع 🌱» | hover | text: قرأت هذا المقطع | 3.0 s |  |
| 14 | 0:47.5 | Madarij section | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 15 | 0:49.5 | Madarij | first row with the green check, counter «1 من 71 مقطعًا» | hover | text: مقدمة الكتاب | 2.5 s |  |
| 16 | 0:52 | Madarij | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | مدارج السالكين: مستوى متقدم | Madarij al-Salikin: advanced level | መዳሪጅ አስ-ሳሊኪን፦ ከፍተኛ ደረጃ |
| 0:06–0:13 | «كل الأقسام» ← «مدارج السالكين» | “All sections” → “Madarij al-Salikin” | «ሁሉም ክፍሎች» → «መዳሪጅ አስ-ሳሊኪን» |
| 0:13–0:22 | نصيحة لا قفل — القرار لك | Advice, not a lock — your choice | ምክር እንጂ መቆለፊያ አይደለም — ውሳኔው የእርስዎ |
| 0:22–0:28 | ٧١ مقطعًا في الجزء الأول | 71 passages in part one | በመጀመሪያው ክፍል 71 ክፍሎች |
| 0:28–0:36 | «اقرأ هذا الموضع في الكتاب كاملًا» | “Read this passage in the full book” | «ይህንን ክፍል በሙሉ መጽሐፉ ውስጥ ያንብቡ» |
| 0:36–0:44 | ارجع ← «قرأته» | Back → “I read it” | ይመለሱ → «አነበብኩት» |
| 0:44–0:52 | «قرأت هذا المقطع 🌱» ✓ | “You read this passage 🌱” ✓ | «ይህን ክፍል አንብበሃል 🌱» ✓ |
| 0:52–0:58 | غدًا: باب الأدب | Tomorrow: Good manners | ነገ፦ የሥነ-ምግባር ክፍል |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P7 (Medium): «قرأته» can't be undone.
- KNW-P8 (Medium): the app-bar title «مدارج السالكين» is hardcoded Arabic.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Part 1 has 71 sections; the counter reads «{n} من 71 مقطعًا — الجزء الأول، وبقية الأجزاء تُضاف تباعًا».
- The full warning text: «مستوى متقدم — يُنصح بإتقان العقيدة والفقه الأساسيين أولًا قبل هذا الكتاب. لا يوجد قفل إجباري، القرار لك.»
- Section titles carry full diacritics on screen; the step finds use the undiacritized start «مقدمة الكتاب».

Code: lib/screens/madarij_screen.dart (x_madarij_level box, x_madarij_progress, section ListTile → push); lib/screens/madarij_chapter_screen.dart (FullBookLink bookKey madarij, _markRead, x_read_it / x_read_section); lib/widgets/books/full_book_link.dart; lib/services/quran_import_service.dart:_importMadarij; assets/aqeedah/madarij_part1.json; assets/books/books_catalog.json (madarij excerpt_anchors).
