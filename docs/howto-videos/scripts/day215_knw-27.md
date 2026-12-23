# Day 215 · KNW-27 · آيات الأمثلة ومراجعة الشجرة / Usul example verses and tree review

Amharic title: የምሳሌ አንቀጾችና የዛፉ ክለሳ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ما الآيات التي مثّل بها ابن تيمية لأصول التفسير؟ قائمة كاملة، ثم راجع الشجرة من ذاكرتك.
- **English:** Which ayat did Ibn Taymiyya use as examples? A full list, then review the tree from memory.
- **Amharic (needs native check):** ኢብኑ ተይሚያ ለተፍሲር መሠረቶች ምሳሌ ያደረጋቸው አንቀጾች የትኞቹ ናቸው? ሙሉ ዝርዝር፣ ከዚያ ዛፉን ከማስታወስዎ ይከልሱ።

Sources:
- Ayat named, not quoted: Al-Fatihah 1:6 and Al-Baqarah 2:2. The list «آيات الأمثلة» comes from the book examples in assets/quran_learning/usul_tree.json (Ibn Taymiyya, «مقدمة في أصول التفسير»); nothing from it is read aloud.

## Before recording

- Start on the usul tree of Al-Fatihah 6 (reach it as in day 214: Ctrl+G «الفاتحة ٦» → ayah medallion → tree icon). Skip the walk before recording.
- Use a profile that has not rated any usul rebuild card yet, so the first card is new and the rating enrols it (back tomorrow).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | ما الآيات التي مثّل بها ابن تيمية لأصول التفسير؟ قائمة كاملة، ثم مراجعة من ذاكرتك. | Which ayat did Ibn Taymiyya use as examples? A full list, then a review from memory. |
| 0:07–0:14 | في الشجرة، اضغط أيقونة القائمة أعلى الشاشة: «آيات الأمثلة». | In the tree, tap the list icon at the top: “Example verses”. |
| 0:14–0:22 | تجد كل آية جاءت مثالًا في الكتاب، وتحتها الفروع التي توضّحها. وآيتك الحالية مظلّلة. | You find every ayah the book uses as an example, with the branches it shows. Your current ayah is highlighted. |
| 0:22–0:29 | اضغط آية أخرى، مثل «البقرة · 2»: تحلّ شجرتها مكان الشجرة الحالية. | Tap another ayah, such as “Al-Baqarah · 2”: its tree replaces the current one. |
| 0:29–0:36 | الآن اضغط أيقونة القطعة: «أعد بناء الشجرة». تصير الشجرة كلها بطاقات تذكّر. | Now tap the puzzle icon, “Rebuild the tree”. The whole tree becomes recall cards. |
| 0:36–0:44 | في كل بطاقة فرع، وتحته فروعه مخفية. تذكّرها أولًا، ثم اضغط واحدًا لكشفه. | Each card shows a branch with its sub-branches hidden. Recall them first, then tap one to uncover it. |
| 0:44–0:52 | أو اضغط «اكشفها كلّها»، ثم قيّم نفسك: «يحتاج مراجعة» أو «جيد» أو «ممتاز». | Or tap “Uncover them all”, then rate yourself: “Needs review”, “Good” or “Excellent”. |
| 0:52–1:00 | البطاقة التي قيّمتها تعود في موعدها. من الغد افتح «مراجعتي» من القائمة، تجدها تحت «شجرة أصول التفسير». | A card you rated comes back when due. From tomorrow, open “My review cards” in the menu, under the usul tree. |
| 1:00–1:04 | غدًا: التبويبات السفلية في الرئيسية. | Tomorrow: the bottom tabs on Home. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Usul tree «الفاتحة · 6» | (hold) | wait |  | 6.5 s |  |
| 2 | 0:07.5 | Usul tree | list icon «آيات الأمثلة» (left end of the app bar) | hover | name: آيات الأمثلة (fallback [-512, 28] px from top-right) | 2.5 s |  |
| 3 | 0:10.5 | Usul tree | list icon «آيات الأمثلة» | click | name: آيات الأمثلة (fallback [-512, 28] px from top-right) | 3.0 s |  |
| 4 | 0:14 | Sheet «آيات الأمثلة» | highlighted row «الفاتحة · 6» with its branch line | hover | text: الفاتحة · 6 | 4.0 s |  |
| 5 | 0:18.5 | Sheet «آيات الأمثلة» | list | scroll {'direction': 'down', 'clicks': 2} | fraction: [0.5, 0.7] | 3.0 s |  |
| 6 | 0:22.5 | Sheet «آيات الأمثلة» | row «البقرة · 2» | click | text: البقرة · 2 | 3.0 s | The list is in mushaf order, so the first «البقرة · 2…» match is ayah 2 (above 67, 73, 157…). The tree reopens for Al-Baqarah 2. |
| 7 | 0:26 | Usul tree «البقرة · 2» | «تخطٍّ» in the dark pill at the bottom | click | text: تخطٍّ | 3.0 s |  |
| 8 | 0:29.5 | Usul tree «البقرة · 2» | puzzle icon «أعد بناء الشجرة» | click | name: أعد بناء الشجرة (fallback [-464, 28] px from top-right) | 3.0 s |  |
| 9 | 0:33 | Rebuild «أعد بناء الشجرة» | line «تذكّر فروعها قبل أن تكشفها» | hover | text: تذكّر فروعها قبل أن تكشفها | 3.0 s |  |
| 10 | 0:36.5 | Rebuild | dark hexagon (the branch) and the hidden «1 · ؟» hexagons | hover | fraction: [0.5, 0.3] | 3.5 s |  |
| 11 | 0:40.5 | Rebuild | first hidden hexagon «1 · ؟» | click | fraction: [0.55, 0.42] | 3.0 s | PLACEHOLDER position (dry run). It turns into the branch's title. |
| 12 | 0:44.5 | Rebuild | button «اكشفها كلّها» | click | text: اكشفها كلّها | 2.5 s |  |
| 13 | 0:47.5 | Rebuild | buttons «يحتاج مراجعة» / «جيد» / «ممتاز» | hover | text: ممتاز | 2.0 s |  |
| 14 | 0:50 | Rebuild | button «جيد» | click | text: جيد | 2.0 s | Enrols this branch in review (back tomorrow); the next card shows. |
| 15 | 0:52.5 | Rebuild (next card) | (hold) | wait |  | 11.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | آيات الأمثلة ومراجعة الشجرة | Example verses and tree review | የምሳሌ አንቀጾችና የዛፉ ክለሳ |
| 0:07–0:14 | أيقونة «آيات الأمثلة» | The “Example verses” icon | የ«ምሳሌ አንቀጾች» አዶ |
| 0:14–0:22 | كل آية والفروع التي توضّحها | Every ayah and the branches it shows | እያንዳንዱ አንቀጽና የሚያሳያቸው ቅርንጫፎች |
| 0:22–0:29 | «البقرة · 2» ← شجرة جديدة | “Al-Baqarah · 2” → a new tree | «አል-በቀራ · 2» → አዲስ ዛፍ |
| 0:29–0:36 | «أعد بناء الشجرة» | “Rebuild the tree” | «ዛፉን እንደገና ገንባ» |
| 0:36–0:44 | تذكّر ثم اكشف | Recall, then uncover | ያስታውሱ፣ ከዚያ ይግለጡ |
| 0:44–0:52 | «اكشفها كلّها» ← قيّم نفسك | “Uncover them all” → rate yourself | «ሁሉንም ግለጥ» → ራስዎን ይገምግሙ |
| 0:52–1:00 | تعود في «مراجعتي» في موعدها | Comes back in “My review cards” when due | በጊዜው በ«የክለሳ ካርዶቼ» ይመለሳል |
| 1:00–1:04 | غدًا: التبويبات السفلية | Tomorrow: the bottom tabs | ነገ፦ የታችኞቹ ትሮች |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The next-day step is narrated, not filmed: a card rated today is due tomorrow, so «مراجعتي» has no usul section on the recording day.
- In «مراجعتي» (screen title «مراجعتك اليوم») the due cards show under «شجرة أصول التفسير», and tree cards from the knowledge trees under «المشجَّرات».
- The second ayah is «البقرة · 2» (a plain example); the red-edged warnings are not opened (see day 214).

Code: lib/screens/usul/usul_tree_screen.dart (actions: usul_rebuild_title → UsulRebuildScreen, usul_examples_index → _openIndex: selected row, pushReplacement to the tapped ayah); lib/screens/usul/usul_rebuild_screen.dart (usul_rebuild_recall, _Hex hidden «n · ؟», usul_rebuild_reveal_all, _ratingRow rating_needs_review / rating_good / rating_excellent, _rate → startReviewing first time); lib/screens/knowledge_review_screen.dart (usul_tree due section, tashjeer due section); lib/services/app_feature_registry.dart (knowledge_review «مراجعتي»).
