# Day 115 · HFZ-20 · خريطتي التعليمية / My learning map

Amharic title: የትምህርት ካርታዬ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** مسارك كله من الصفر إلى التعمّق، في خريطة واحدة بلا أقفال.
- **English:** Your whole path from zero to deep study, on one map with no locks.
- **Amharic (needs native check):** ከዜሮ እስከ ጥልቅ ጥናት ሙሉ መንገድዎ፣ በአንድ ካርታ ያለ ቁልፍ።

## Before recording

- Test profile where the Qaida is not finished, so «أنت هنا» sits on «القاعدة النورانية (قراءة الحروف)» and «حفظ جزء عمّ» shows the gold advice line.
- Start on the Mushaf home.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | مسارك كله من الصفر إلى التعمّق، في خريطة واحدة بلا أقفال. | Your whole path from zero to deep study, on one map with no locks. |
| 0:06–0:14 | افتح «خريطة المنهج» من القائمة، وعنوانها «خريطتي التعليمية». في الأعلى نسبتك وعدد المحطات المكتملة. | Open Curriculum map from the menu; its title is My Learning Map. At the top: your percentage and the stations completed. |
| 0:14–0:22 | وتحتها سطر مهم: «توصية لا قفل — افتح ما تشاء بأي ترتيب». | Below it an important line: “A recommendation, not a lock — open whatever you like, in any order”. |
| 0:22–0:31 | ثلاثة مستويات: المبتدئ، وطالب العلم، والتعمّق العلمي. كل محطة دائرة وبطاقة فيها تقدمك. | Three levels: beginner, student of knowledge, and deep study. Each station is a circle and a card with your progress. |
| 0:31–0:39 | المحطة النابضة عليها «أنت هنا». اضغط بطاقتها «تابع الآن»، فتُفتح القاعدة النورانية. ارجع. | The pulsing station says “You Are Here”. Click its card, “Continue Now”, and the Noorani Qaida opens. Go back. |
| 0:39–0:47 | تحت «حفظ جزء عمّ» سطر ذهبي: يُنصح بإكمال القاعدة أولًا. هذه نصيحة فقط. | Under “Memorize Juz' Amma” is a gold line: finish the Qaida first is recommended. It's only advice. |
| 0:47–0:54 | اضغطها رغم ذلك: تُفتح صفحات القرآن مباشرة. ارجع، فتُحدَّث الخريطة. | Click it anyway: the Quran pages open straight away. Go back, and the map refreshes. |
| 0:54–1:00 | غدًا: أستاذ التحفيظ، قائمة الطلاب. | Tomorrow: Hifz teacher, your class list. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `خريطة المنهج` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10 | Side menu › search | result «خريطة المنهج» | click | text: خريطة المنهج | 1.5 s | Menu closes and the section opens. |
| 6 | 0:11 | Curriculum map «خريطتي التعليمية» | green header (% ring, «مسارك: من الصفر إلى التعمّق») | wait_for | text: مسارك: من الصفر إلى التعمّق | 3.0 s |  |
| 7 | 0:15 | Curriculum map | line «توصية لا قفل — افتح ما تشاء بأي ترتيب» | hover | text: توصية لا قفل | 7.0 s |  |
| 8 | 0:22 | Curriculum map | level title «المستوى الأول: المبتدئ» | hover | text: المستوى الأول: المبتدئ | 8.0 s |  |
| 9 | 0:31 | Curriculum map | card «القاعدة النورانية (قراءة الحروف)» (tag «تابع الآن», badge «أنت هنا») | click | text: القاعدة النورانية (قراءة الحروف) | 1.5 s | Click the card title in level 1; the gold advice line under «حفظ جزء عمّ» also contains this text. |
| 10 | 0:33 | Noorani Qaida «القاعدة النورانية» | app bar title | wait_for | text: القاعدة النورانية | 2.0 s |  |
| 11 | 0:36 | Noorani Qaida | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.5 s |  |
| 12 | 0:39 | Curriculum map | gold line «يُنصح بإكمال «القاعدة النورانية (قراءة الحروف)» أولًا» under «حفظ جزء عمّ» | hover | text: يُنصح بإكمال | 8.0 s |  |
| 13 | 0:47 | Curriculum map | card «حفظ جزء عمّ» | click | text: حفظ جزء عمّ | 1.5 s | Opens «القرآن» (page list). Use the card title in level 1, not the advice line of «حفظ ومراجعة أوسع بالقرآن» in level 2. |
| 14 | 0:49 | Quran pages «القرآن» | app bar title | wait_for | text: القرآن | 2.0 s |  |
| 15 | 0:51.5 | Quran pages | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.5 s |  |
| 16 | 0:54 | Curriculum map | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | مسارك كله بلا أقفال | Your whole path, no locks | ሙሉ መንገድዎ፣ ያለ ቁልፍ |
| 0:06–0:14 | «خريطة المنهج» ← «خريطتي التعليمية» | Curriculum map → My Learning Map | የሥርዓተ ትምህርት ካርታ → የትምህርት ካርታዬ |
| 0:14–0:22 | «توصية لا قفل» | “A recommendation, not a lock” | «ምክር እንጂ ቁልፍ አይደለም» |
| 0:22–0:31 | ثلاثة مستويات • محطات | Three levels • stations | ሦስት ደረጃዎች • ጣቢያዎች |
| 0:31–0:39 | «أنت هنا» ← «تابع الآن» | “You Are Here” → “Continue Now” | «እርስዎ እዚህ ነዎት» → «አሁን ይቀጥሉ» |
| 0:39–0:47 | سطر ذهبي = نصيحة فقط | Gold line = advice only | ወርቃማ መስመር = ምክር ብቻ |
| 0:47–0:54 | تُفتح رغم النصيحة | Opens despite the advice | ምክሩ ቢኖርም ይከፈታል |
| 0:54–1:00 | غدًا: «أستاذ التحفيظ» | Tomorrow: Hifz teacher | ነገ፦ «የሂፍዝ መምህር» |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P22 (Low): items tagged «قريبًا» still open their screen, and «فقه الطهارة والصلاة» opens the New Muslim guide.
- HFZ-P13 (Medium): level and station titles are Arabic only in other UI languages.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Header count reads «{done} من {total} محطة مكتملة» (code), not «محطات».
- Every station has a screen in the code, so the «هذا المحتوى قيد التحضير» snackbar can't be reached; not shown.
- With PR #25, surahs ticked as old hifz count towards «حفظ جزء عمّ»; on a fresh profile it may still read «لم يبدأ بعد».
- Friday check: «حفظ جزء عمّ» and the Quran stations read the page record that draft PR #25 changes; re-check their progress text and the advice line after #25 merges.

Code: lib/screens/curriculum_map_screen.dart (_open per contentType, _currentContentType, curriculum_map_title, your_path_header, weekly_progress_middle, stations_completed_suffix, no_lock_recommendation, tag_*_label, you_are_here_badge, content_coming_soon_message); lib/data/curriculum_levels.dart (level and item titleAr); lib/repositories/curriculum_repository.dart (cur_advise_first, cur_n_of_m, cur_not_started); lib/screens/qaida/qaida_home_screen.dart (feat_qaida); app_feature_registry.dart (curriculum_map).
