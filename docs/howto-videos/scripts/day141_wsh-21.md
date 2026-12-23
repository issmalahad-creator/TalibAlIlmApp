# Day 141 · WSH-21 · مكتبة الصلاة وقصصها ومصادرها / Prayer library, stories and resources

Amharic title: የሶላት ቤተ መጻሕፍት፣ ታሪኮቹና ምንጮቹ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** وراء سجل الصلاة مكتبة صغيرة تعلّمك صلاتك.
- **English:** Behind the prayer log is a small library that teaches you your prayer.
- **Amharic (needs native check):** ከሶላት መዝገቡ ጀርባ ሶላትዎን የሚያስተምር ትንሽ ቤተ መጻሕፍት አለ።

## Before recording

- Arabic UI, Mushaf home. «رفيق الصلاة» opens from the menu search («رفيق الصلاة»); its screen title is «إقامة الصلاة» (WSH-P16). Use a test profile: a logged prayer can be changed but never cleared (WSH-P24).
- Start on «إقامة الصلاة». Lesson «ما الركن؟» not yet marked read (a read mark can't be removed, WSH-P24; use a test profile).
- Lessons and stories are shown, not read aloud (the lessons state rulings; the video only names titles).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | وراء سجل الصلاة مكتبة صغيرة تعلّمك صلاتك. | Behind the prayer log is a small library that teaches you your prayer. |
| 0:06–0:13 | في أسفل «إقامة الصلاة» ثلاثة أزرار. اضغط «مكتبة إقامة الصلاة». | At the bottom of Establishing the prayer are three buttons. Tap the prayer library. |
| 0:13–0:22 | الدروس مرتبة في أبواب: أركان الصلاة، وواجباتها، وسننها، ومبطلاتها، والخشوع، وغيرها. | The lessons are grouped by chapter: the pillars of prayer, its obligations, its sunnahs, what breaks it, focus, and more. |
| 0:22–0:30 | كل درس ظاهر كاملًا. اضغطه حين تقرؤه، فيخضرّ وتظهر عليه علامة صح. | Each lesson shows in full. Tap it once you've read it, and it turns green with a check mark. |
| 0:30–0:38 | ارجع، واضغط «قصص الأولين في الصلاة»: قصص مشهورة عن خشوع السلف في صلاتهم. | Go back and tap the stories of the early generations: well-known accounts of their focus in prayer. |
| 0:38–0:46 | وفي أولها تنبيه: هي تذكير وقدوة من كتب السيرة والزهد، لا نصّ حديث مُدقَّق السند. | A note at the top says they're reminders from books of biography and asceticism, not hadith with a checked chain. |
| 0:46–0:54 | ارجع، واضغط «مصادر موصى بها»: كتب للتعمق، لكل كتاب مؤلفه وسطر عنه. | Go back and tap the recommended resources: books to go deeper, each with its author and a line about it. |
| 0:54–1:00 | غدًا: مدرّب العبادة. | Tomorrow: the worship coach. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Prayer companion «إقامة الصلاة» | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Prayer companion | list to the bottom | scroll {'direction': 'down', 'clicks': 10} | fraction: [0.5, 0.6] | 2.0 s |  |
| 3 | 0:08.5 | Prayer companion | button «مكتبة إقامة الصلاة» | click | text: مكتبة إقامة الصلاة | 3.5 s |  |
| 4 | 0:13 | Prayer library «مكتبة إقامة الصلاة» | chapter «أركان الصلاة» and its lessons | hover | text: أركان الصلاة | 4.0 s |  |
| 5 | 0:17.5 | Prayer library | list (chapter headers pass) | scroll {'direction': 'down', 'clicks': 8} | fraction: [0.5, 0.6] | 2.0 s |  |
| 6 | 0:20 | Prayer library | list back to the top | scroll {'direction': 'up', 'clicks': 8} | fraction: [0.5, 0.6] | 3.0 s |  |
| 7 | 0:23.5 | Prayer library | lesson card «ما الركن؟» | click | text: ما الركن؟ | 6.5 s | Card turns green with a check; tapping again does nothing (WSH-P24). |
| 8 | 0:30 | Prayer library | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 9 | 0:31.5 | Prayer companion | button «قصص الأولين في الصلاة» | click | text: قصص الأولين في الصلاة | 2.0 s |  |
| 10 | 0:34 | Stories «قصص الأولين في الصلاة» | first story card | hover | fraction: [0.5, 0.4] | 4.0 s |  |
| 11 | 0:38.5 | Stories | intro line «قصص مشهورة متداولة في كتب السيرة والزهد…» | hover | text: قصص مشهورة متداولة | 7.0 s |  |
| 12 | 0:46 | Stories | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 13 | 0:47.5 | Prayer companion | button «مصادر موصى بها» | click | text: مصادر موصى بها | 2.0 s |  |
| 14 | 0:50 | Resources «مصادر موصى بها» | first book card with «المؤلف: …» and its note | hover | text: المؤلف: | 10.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | مكتبة تعلّمك صلاتك | A library that teaches your prayer | ሶላትዎን የሚያስተምር ቤተ መጻሕፍት |
| 0:06–0:13 | «مكتبة إقامة الصلاة» | “The prayer library” | «የሶላት ቤተ መጻሕፍት» |
| 0:13–0:22 | الأركان • الواجبات • السنن • المبطلات • الخشوع | Pillars • obligations • sunnahs • invalidators • focus | ሩክኖች • ግዴታዎች • ሱናዎች • አፍራሾች • ኹሹዕ |
| 0:22–0:30 | اضغط الدرس بعد قراءته ← ✓ | Tap a lesson once read → ✓ | ካነበቡ በኋላ ትምህርቱን ይንኩ → ✓ |
| 0:30–0:38 | «قصص الأولين في الصلاة» | “Stories of the early ones in prayer” | «የቀደምቶች የሶላት ታሪኮች» |
| 0:38–0:46 | تذكير وقدوة، لا حديث مُسند | Reminders, not sourced hadith | ማስታወሻዎች እንጂ ሰነድ ያለው ሐዲስ አይደሉም |
| 0:46–0:54 | «مصادر موصى بها» • المؤلف | “Recommended resources” • author | «የሚመከሩ ምንጮች» • ደራሲ |
| 0:54–1:00 | غدًا: مدرّب العبادة | Tomorrow: the worship coach | ነገ፦ የዒባዳ አሰልጣኝ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P24 (Low): a lesson's read mark can't be removed.
- WSH-P25 (Low): lessons, stories and resources are Arabic-only in other languages.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Lessons don't expand: each card shows its full text; a tap only marks it read (green with ✓).
- The stories screen opens with a note that these are well-known accounts from biography and asceticism books, not verified hadith; the narration says so.
- Resources show «المؤلف: <name>» and a short note per book.

Code: lib/screens/salah_library_screen.dart (_toggle mark-read only, x_salah_library); lib/screens/salah_stories_screen.dart (x_salah_stories, x_salah_stories_intro); lib/screens/salah_resources_screen.dart (x_recommended, x_salah_res_intro, x_author); lib/data/salah_content.dart (categories and lessons); lib/screens/salah_tracker_screen.dart (three OutlinedButtons).
