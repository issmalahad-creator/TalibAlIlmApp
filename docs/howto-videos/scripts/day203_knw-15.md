# Day 203 · KNW-15 · شجرة الفقه / Fiqh tree of Zad al-Mustaqni'

Amharic title: የዛድ አል-ሙስተቅኒዕ የፊቅህ ዛፍ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كتابٌ كامل من الفقه في شجرة واحدة، بأبوابه ومسائله.
- **English:** A whole book of fiqh in one tree, with its chapters and rulings.
- **Amharic (needs native check):** አንድ ሙሉ የፊቅህ መጽሐፍ በአንድ ዛፍ፣ ከምዕራፎቹና ከጉዳዮቹ ጋር።

## Before recording

- App open on the Mushaf home, Arabic.
- The narration names the colour legend only; it does not read any ruling. Leaves stay on screen without being read.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كتابٌ كامل من الفقه في شجرة واحدة، بأبوابه ومسائله. | A whole book of fiqh in one tree, with its chapters and rulings. |
| 0:06–0:13 | من «كل الأقسام» اكتب «شجرة الفقه»، وافتح «شجرة الفقه: زاد المستقنع». | From “All sections”, type “fiqh tree” and open “Fiqh tree: Zad al-Mustaqni'”. |
| 0:13–0:21 | تُفتح على «كتاب الطهارة». وفي الأعلى صفّ الكتب: الطهارة، الصلاة، الجنائز، الزكاة، الصيام، المناسك. | It opens on the Book of Purification. At the top is a row of books: purification, prayer, funerals, zakah, fasting, hajj. |
| 0:21–0:29 | تحته سطر المصادر: المتن زاد المستقنع، والشرح الروض المربع، والأدلة بلوغ المرام. | Under it is the sources line: the text is Zad al-Mustaqni', the explanation al-Rawd al-Murbi', the evidence Bulugh al-Maram. |
| 0:29–0:40 | الأبواب فروع، والمسائل أوراقها. لون أيقونة الورقة من كلمة الحكم في المتن: داكنة لـ«يجب»، خضراء لـ«يُسنّ»، كهرمانية لـ«يُكره»، حمراء لـ«يحرم»، ورمادية لغيرها. | Chapters are branches, rulings are leaves. A leaf's icon colour comes from the text's ruling word: dark for “must”, green for “sunnah”, amber for “disliked”, red for “forbidden”, grey for the rest. |
| 0:40–0:47 | اضغط «الصلاة» في صفّ الكتب: تُبنى الشجرة من جديد لكتاب الصلاة. | Tap “Prayer” in the row of books: the tree rebuilds for the Book of Prayer. |
| 0:47–0:54 | واضغط بابًا أو ورقة: تصعد سلسلة المسألة، من المتن إلى الدليل. | Tap a chapter or a leaf: the ruling's chain rises, from the text to the evidence. |
| 0:54–1:00 | وهذا درس الغد: السلسلة، المتن والشرح والأدلة. | That's tomorrow's lesson: the chain, text, explanation and evidence. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `شجرة الفقه` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10.5 | Side menu › search | result «شجرة الفقه: زاد المستقنع» | click | text: شجرة الفقه: زاد المستقنع | 1.5 s | Menu closes and the section opens. |
| 6 | 0:12 | Fiqh tree «كتاب الطهارة» | app bar title «كتاب الطهارة» | wait_for | text: كتاب الطهارة | 2.0 s |  |
| 7 | 0:14 | Fiqh tree | kitab chip row (الطهارة … المناسك) | hover | offset_from_top_center_px: [0, 80] | 7.0 s | If the last chip «المناسك» is cut off at 540 px, that's LRN-P11; the narration still names all six. |
| 8 | 0:21 | Fiqh tree | sources line «المتن: زاد المستقنع للحجاوي · …» | hover | text: المتن: زاد المستقنع | 8.0 s |  |
| 9 | 0:29 | Fiqh tree | chapter branches | hover | fraction: [0.5, 0.4] | 4.0 s |  |
| 10 | 0:33 | Fiqh tree | leaf icons (coloured marks on the leaves) | hover | fraction: [0.5, 0.65] | 7.0 s | Move slowly over a few leaves; don't click. |
| 11 | 0:41 | Fiqh tree | chip «الصلاة» (second chip from the right) | click | text: الصلاة | 3.0 s | If the text find hits a leaf instead, use offset_from_top_right_px [-150, 80]. Title becomes «كتاب الصلاة». |
| 12 | 0:44 | Fiqh tree «كتاب الصلاة» | app bar title | wait_for | text: كتاب الصلاة | 2.0 s |  |
| 13 | 0:48 | Fiqh tree «كتاب الصلاة» | chapter node «باب الأذان والإقامة» | click | text: باب الأذان والإقامة | 4.0 s | The chain sheet rises. |
| 14 | 0:53 | Chain sheet | (close the sheet) | key `Escape` |  | 1.0 s |  |
| 15 | 0:55 | Fiqh tree «كتاب الصلاة» | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كتاب فقه كامل في شجرة | A whole fiqh book in one tree | ሙሉ የፊቅህ መጽሐፍ በአንድ ዛፍ |
| 0:06–0:13 | «شجرة الفقه: زاد المستقنع» | “Fiqh tree: Zad al-Mustaqni'” | «የፊቅህ ዛፍ፦ ዛድ አል-ሙስተቅኒዕ» |
| 0:13–0:21 | ستة كتب في الصفّ العلوي | Six books in the top row | በላይኛው ረድፍ ስድስት መጻሕፍት |
| 0:21–0:29 | المتن • الشرح • الأدلة | Text • explanation • evidence | ጽሑፍ • ማብራሪያ • ማስረጃ |
| 0:29–0:40 | لون الورقة من كلمة الحكم في المتن | Leaf colour = the text's ruling word | የቅጠሉ ቀለም = በጽሑፉ ያለው የብይን ቃል |
| 0:40–0:47 | «الصلاة» ← شجرة كتاب الصلاة | “Prayer” → the Book of Prayer tree | «ሶላት» → የሶላት መጽሐፍ ዛፍ |
| 0:47–0:54 | اضغط بابًا أو ورقة ← السلسلة | Tap a chapter or leaf → the chain | ምዕራፍ ወይም ቅጠል ይንኩ → ሰንሰለቱ |
| 0:54–1:00 | غدًا: المتن والشرح والأدلة | Tomorrow: text, explanation, evidence | ነገ፦ ጽሑፍ፣ ማብራሪያ፣ ማስረጃ |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P17 (Improvement): no legend for the leaf colours on screen; this video explains it instead.
- KNW-P6 (Medium): if one kitab fails to load, the error screen hides the chip row and there is no retry.
- LRN-P11 (Medium): the kitab chip row is horizontal; with a mouse a cut-off chip needs Shift+wheel or a wider window.

## Windows vs Android

Same tree on both; on Windows the chip row can't be dragged with the mouse (Shift+wheel), on the phone swipe it.

## Changed from the syllabus after checking the code

- Chip labels drop the word «كتاب»: «الطهارة», «الصلاة», «الجنائز», «الزكاة», «الصيام», «المناسك».
- The video taps a chapter node («باب الأذان والإقامة»); a chapter opens the chain too, without the matn card.
- The colour legend is named by ruling word only, as a legend; no ruling is read.

Code: lib/screens/knowledge/fiqh_tree_screen.dart (rulingStyle, leafLabel, _pick, _load, _open, ChoiceChip row with replaceFirst('كتاب '), ft_sources_line); assets/knowledge_trees/index.json (6 kitabs); assets/knowledge_trees/zad_salah.json (chapters).
