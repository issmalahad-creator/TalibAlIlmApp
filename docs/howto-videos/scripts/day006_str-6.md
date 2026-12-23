# Day 6 · STR-6 · المجموعات / Groups: open, close, go

Amharic title: ቡድኖች፦ መክፈት፣ መዝጋት፣ መሄድ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master ec84118. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اثنان وستون قسمًا في سبع مجموعات. هكذا تصل إلى أيٍّ منها.
- **English:** Sixty-two sections in seven groups. Here's how to reach any of them.
- **Amharic (needs native check):** ስልሳ ሁለት ክፍሎች በሰባት ቡድኖች። ወደ ማንኛቸውም እንዲህ ይደርሳሉ።

## Before recording

- Mushaf home in Arabic. Before recording, open the menu once and make sure «القرآن» is the only open group (fold any others).
- Do not open «المصحف» from the menu in any recording (RDR-P13).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اثنان وستون قسمًا في سبع مجموعات. هكذا تصل إلى أيٍّ منها. | Sixty-two sections in seven groups. Here's how to reach any of them. |
| 0:06–0:14 | افتح «كل الأقسام»، وانزل تحت بطاقة «اليوم» وبطاقة «المثبّتة». | Open “All sections” and scroll past the Today card and the Pinned card. |
| 0:14–0:26 | هذه المجموعات السبع: القرآن، والعبادة، والصحة، والعلم والمكتبة، وحياتي وخطتي، والمساجد والرفيق، والإعدادات. والرقم الصغير تحت كل اسم هو عدد أقسامها. | Here are the seven groups: Quran, Worship, Health, Knowledge and library, My life and plan, Mosques and companion, and Settings. The small number under each name is how many sections it holds. |
| 0:26–0:33 | مجموعة القرآن مفتوحة من البداية. اضغط على اسمها فتنطوي. | The Quran group starts open. Tap its name and it folds away. |
| 0:33–0:40 | اضغط على «العبادة» فتنفتح، وترى أقسامها: مواقيت الصلاة، والقبلة، والأذكار، وغيرها. | Tap “Worship” and it opens: Prayer times, Qibla, Adhkar and more. |
| 0:40–0:48 | اضغط على قسم، مثل «التسبيح»: تُغلق القائمة ويُفتح القسم مباشرة. | Tap a section, like “Tasbih”: the menu closes and the section opens. |
| 0:48–0:55 | وللرجوع اضغط سهم الرجوع في الأعلى، فتعود إلى المصحف. | To go back, press the back arrow at the top, and you're back on the Mushaf. |
| 0:55–1:00 | غدًا: كيف تجد أي قسم بالبحث. | Tomorrow: finding any section by searching. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.5 s |  |
| 3 | 0:09 | Side menu | menu list | scroll {'direction': 'down', 'clicks': 3} | fraction_in_drawer: [0.5, 0.6] | 1.5 s | Bring the «القرآن» card to the top half. |
| 4 | 0:14 | Side menu | group «القرآن» (count 18 under the name) | hover | text: القرآن | 2.0 s |  |
| 5 | 0:16 | Side menu | group «القرآن» title | click | text: القرآن | 1.0 s | Fold it now so all seven group cards fit on screen during the list. If the narration order matters more, swap with the t=26 step. |
| 6 | 0:17 | Side menu | seven group cards | hover | fraction_in_drawer: [0.5, 0.55] | 9.0 s | Move slowly down the cards as each name is read. |
| 7 | 0:26 | Side menu | group «القرآن» title | click | text: القرآن | 1.5 s | Opens it again (shows it starts open). |
| 8 | 0:28 | Side menu | group «القرآن» title | click | text: القرآن | 3.0 s | Folds it. |
| 9 | 0:33 | Side menu | group «العبادة» title | click | text: العبادة | 1.0 s |  |
| 10 | 0:34 | Side menu › العبادة | sections «مواقيت الصلاة», «القبلة», «الأذكار» | hover | text: مواقيت الصلاة | 5.0 s |  |
| 11 | 0:40 | Side menu › العبادة | section «التسبيح» | hover | text: التسبيح | 2.0 s |  |
| 12 | 0:43 | Side menu › العبادة | section «التسبيح» | click | text: التسبيح | 1.5 s | Menu closes; screen «التسبيح» opens. |
| 13 | 0:45 | Tasbih «التسبيح» | app bar title | wait_for | text: التسبيح | 3.0 s |  |
| 14 | 0:50 | Tasbih | back arrow (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.5 s |  |
| 15 | 0:52 | Mushaf (home) | (hold) | wait |  | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ٦٢ قسمًا في ٧ مجموعات | 62 sections in 7 groups | 62 ክፍሎች በ7 ቡድኖች |
| 0:06–0:14 | تحت «اليوم» و«المثبّتة» | Below “Today” and “Pinned” | ከ«ዛሬ» እና «የተሰኩ» በታች |
| 0:14–0:26 | القرآن ١٨ • العبادة ٨ • الصحة ١ • العلم والمكتبة ١٩ • حياتي وخطتي ٩ • المساجد والرفيق ٢ • الإعدادات ٥ | Quran 18 • Worship 8 • Health 1 • Knowledge & library 19 • My life & plan 9 • Mosques & companion 2 • Settings 5 | ቁርኣን 18 • አምልኮ 8 • ጤና 1 • እውቀትና ቤተ መጻሕፍት 19 • ሕይወቴና ዕቅዴ 9 • መስጊዶችና ጓደኛ 2 • ቅንብሮች 5 |
| 0:26–0:33 | اضغط اسم المجموعة لطيّها | Tap a group's name to fold it | ለማጠፍ የቡድኑን ስም ይንኩ |
| 0:33–0:40 | اضغط «العبادة» لفتحها | Tap “Worship” to open it | ለመክፈት «አምልኮ»ን ይንኩ |
| 0:40–0:48 | اضغط قسمًا ليُفتح مباشرة | Tap a section to open it | ክፍሉን ለመክፈት ይንኩት |
| 0:48–0:55 | سهم الرجوع يعيدك إلى المصحف | The back arrow returns you to the Mushaf | የመመለሻ ቀስቱ ወደ ሙስሐፉ ይመልስዎታል |
| 0:55–1:00 | غدًا: البحث عن قسم | Tomorrow: searching for a section | ነገ፦ ክፍልን መፈለግ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P13 (Medium): «المصحف» in the menu opens a second reader on top of the home reader. Don't tap it in recordings.
- WSH-P16 (Low): several menu names differ from their screen titles (e.g. «مواقيت الصلاة» opens «أوقات الصلاة», «الأذكار» opens «حصن المسلم»). The demo uses «التسبيح», whose title matches.
- STR-P18 (Low): only in the tabbed Home layout, the menu opens a second copy of tab screens. Not this layout.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Section name is «مواقيت الصلاة», not «أوقات الصلاة»; the demo opens «التسبيح» instead, so the title matches.
- Group counts checked: القرآن 18, العبادة 8, الصحة 1, العلم والمكتبة 19, حياتي وخطتي 9, المساجد والرفيق 2, الإعدادات 5 (62 in all).
- A «المثبّتة» card sits between «اليوم» and the groups (empty one says «اضغط مطوّلًا على أي قسم لتثبيته هنا.»).

Code: lib/widgets/app_drawer.dart (ExpansionTile per AppFeatureGroup, initiallyExpanded quran, count subtitle, _open pops then pushes); lib/services/app_feature_registry.dart (62 features).
