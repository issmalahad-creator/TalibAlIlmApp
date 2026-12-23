# Day 200 · KNW-12 · فهم لغة القرآن / Arabic stage 5: understanding Quranic text

Amharic title: የዐረብኛ ደረጃ 5፦ የቁርኣንን ቋንቋ መረዳት (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اقرأ الفاتحة كلمةً كلمة، واعرف معنى كل كلمة.
- **English:** Read Al-Fatihah word by word, and learn what each word means.
- **Amharic (needs native check):** አል-ፋቲሓን ቃል በቃል ያንብቡ፤ የእያንዳንዱን ቃል ትርጉም ይወቁ።

Sources:
- Word shown and named in the narration: «الْحَمْدُ» (meaning “all praise”), from Al-Fatihah 1:2. Text and meaning copied from the app's own lesson data, lib/data/arabic_curriculum.dart (quranicTextLessons, surah 1, ayah 2), which is what the screen shows.

## Before recording

- App open on the Mushaf home (default start screen), Arabic.
- Use a test profile, or a profile with no Stage 5 ayat learned: a learned mark cannot be undone (KNW-P7), so the tap in this video is permanent.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اقرأ الفاتحة كلمةً كلمة، واعرف معنى كل كلمة. | Read Al-Fatihah word by word, and learn what each word means. |
| 0:06–0:13 | افتح «كل الأقسام»، واكتب «العربية» في البحث، ثم افتح «تعلّم العربية». | Open “All sections”, type “Arabic” in the search, then open “Learn Arabic”. |
| 0:13–0:20 | في آخر المسار بطاقة «المرحلة ٥: فهم لغة القرآن»، وتحتها عدّاد الآيات. اضغطها. | At the end of the path is the card “Stage 5: understanding the Quran's language”, with an ayah counter. Tap it. |
| 0:20–0:29 | تجد سورتين: «سورة الفاتحة» ثم «سورة الإخلاص». تحت كل سورة بطاقات آياتها، لكل بطاقة رقمها والآية بخط كبير. | There are two surahs: Al-Fatihah, then Al-Ikhlas. Under each are cards for its ayat, each with its number and the ayah in large text. |
| 0:29–0:38 | وتحت الآية كلماتها مفصولة: الكلمة بالعربية، وتحتها معناها بالإنجليزية. مثلًا «الْحَمْدُ»: all praise. | Under the ayah are its words, one by one: the Arabic word with its English meaning below. For example, al-hamdu: all praise. |
| 0:38–0:45 | إذا فهمت الآية فاضغط بطاقتها: تصير خضراء مع علامة صح. | When you understand the ayah, tap its card: it turns green with a check mark. |
| 0:45–0:52 | ارجع إلى المسار: عدّاد المرحلة الخامسة زاد آية. | Go back to the path: the Stage 5 counter has gone up by one ayah. |
| 0:52–0:58 | العلامة لا تُلغى، فاضغط حين تفهم فعلًا. غدًا: مكتبة المشجَّرات. | The mark can't be undone, so tap only when you really understand. Tomorrow: the knowledge trees library. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `العربية` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10.5 | Side menu › search | result «تعلّم العربية» | click | text: تعلّم العربية | 1.5 s | Menu closes and the section opens. |
| 6 | 0:12 | Arabic path «منهج تعلم العربية» | app bar title | wait_for | text: منهج تعلم العربية | 1.0 s |  |
| 7 | 0:13 | Arabic path | stage list | scroll {'direction': 'down', 'clicks': 8} | fraction: [0.5, 0.6] | 1.5 s | Stage 5 is the last stage card, just above the resources button. |
| 8 | 0:15 | Arabic path | card «المرحلة ٥: فهم لغة القرآن» and its «n من 11» line | hover | text: المرحلة ٥: فهم لغة القرآن | 2.5 s |  |
| 9 | 0:18 | Arabic path | card «المرحلة ٥: فهم لغة القرآن» | click | text: المرحلة ٥: فهم لغة القرآن | 1.5 s |  |
| 10 | 0:20 | Stage 5 | heading «سورة الفاتحة (Al-Fatihah (The Opening))» | hover | text: سورة الفاتحة | 4.0 s |  |
| 11 | 0:24 | Stage 5 | first ayah card (number circle, ayah text) | hover | fraction: [0.5, 0.3] | 5.0 s |  |
| 12 | 0:29 | Stage 5 | word chips of ayah 2 | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 2.0 s |  |
| 13 | 0:32 | Stage 5 | chip «الْحَمْدُ / all praise» (ayah 2) | hover | text: all praise | 6.0 s |  |
| 14 | 0:39 | Stage 5 | ayah 2 card (tap on the chip area marks the whole card) | click | text: all praise | 5.5 s | Card turns light green, circle becomes a check. Permanent (KNW-P7). |
| 15 | 0:45 | Stage 5 | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 16 | 0:47 | Arabic path | stage 5 card counter «1 من 11» | hover | text: المرحلة ٥: فهم لغة القرآن | 5.0 s |  |
| 17 | 0:52 | Arabic path | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الفاتحة كلمةً كلمة بمعانيها | Al-Fatihah word by word, with meanings | አል-ፋቲሓ ቃል በቃል ከትርጉሙ ጋር |
| 0:06–0:13 | «كل الأقسام» ← «تعلّم العربية» | “All sections” → “Learn Arabic” | «ሁሉም ክፍሎች» → «ዐረብኛ ተማር» |
| 0:13–0:20 | «المرحلة ٥: فهم لغة القرآن» | “Stage 5: understanding the Quran's language” | «ደረጃ 5፦ የቁርኣንን ቋንቋ መረዳት» |
| 0:20–0:29 | سورتان: الفاتحة والإخلاص | Two surahs: Al-Fatihah and Al-Ikhlas | ሁለት ሱራዎች፦ አል-ፋቲሓ እና አል-ኢኽላስ |
| 0:29–0:38 | كل كلمة ومعناها بالإنجليزية | Each word with its English meaning | እያንዳንዱ ቃል ከእንግሊዝኛ ትርጉሙ ጋር |
| 0:38–0:45 | اضغط البطاقة ← خضراء ✓ | Tap the card → green ✓ | ካርዱን ይንኩ → አረንጓዴ ✓ |
| 0:45–0:52 | العدّاد زاد آية | The counter goes up by one | ቆጣሪው በአንድ ጨመረ |
| 0:52–0:58 | العلامة لا تُلغى • غدًا: المشجَّرات | The mark can't be undone • Tomorrow: knowledge trees | ምልክቱ አይሰረዝም • ነገ፦ የዕውቀት ዛፎች |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P7 (Medium): a learned mark can't be undone, and the whole card is the tap target; a stray click while scrolling counts.
- KNW-P8 (Medium): the stage title and the path cards are Arabic-only, even in English or Amharic.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The surah heading reads «سورة الفاتحة (Al-Fatihah (The Opening))»; meanings are English only.
- Stage 5 has 11 ayat in all (Al-Fatihah 7, Al-Ikhlas 4); the path card shows «n من 11».
- The path card keeps its counter in sync on return (it reloads after the lesson closes).

Code: lib/screens/arabic_quranic_text_lesson_screen.dart (_toggleAyah, AppBar title, _AyahCard); lib/screens/arabic_curriculum_screen.dart (_quranicTextLearned, _load after push); lib/data/arabic_curriculum.dart (quranicTextLessons, curriculumStages); basic_translations feat_arabic, x_arabic_title, x_n_of_total.
