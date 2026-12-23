# Day 135 · WSH-15 · الرقية الشرعية: البنية والنسخ / Ruqya: the structure and copying with source

Amharic title: ሩቅያ፦ አወቃቀሩና ከምንጭ ጋር መቅዳት (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** رقية لا يدخلها ما لا مصدر له: كل بند معه دليله.
- **English:** A ruqya with nothing unsourced in it: every item carries its proof.
- **Amharic (needs native check):** ምንጭ የሌለው ነገር የማይገባበት ሩቅያ፦ እያንዳንዱ ንጥል ማስረጃውን ይዟል።

Sources:
- No ayah or hadith is read aloud or put in captions. Items shown on screen come from the app's assets/ruqya/ruqya.json (ayat from the app's Mushaf text; hadith from al-Bukhari, Muslim, or graded by al-Albani, with numbers).

## Before recording

- Arabic UI, Mushaf home. «الرقية الشرعية» opens from the menu search («الرقية»); all its text is bundled (assets/ruqya/ruqya.json), no internet needed. Nothing on screen is read aloud: the narration names sections and buttons only.
- Fresh open: only «القرآن الذي رُقي به» is expanded (the default).
- The copy button now confirms on itself (a green tick for about 1.6 s) instead of a snackbar (PR #26, merged).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | رقية لا يدخلها ما لا مصدر له: كل بند معه دليله. | A ruqya with nothing unsourced in it: every item carries its proof. |
| 0:06–0:13 | افتح «الرقية الشرعية» من القائمة، أو من بطاقتها في صفحة الأذكار. | Open Ruqya from the menu, or from its card on the adhkar page. |
| 0:13–0:22 | في الأعلى بطاقة «رقية صحيحة، كل بند بمصدره»: من القرآن، أو الصحيحين، أو حديث صحّحه الألباني أو حسّنه. | At the top, the card “Sound ruqya, every item sourced”: from the Quran, the two Sahihs, or a hadith al-Albani graded sound or good. |
| 0:22–0:30 | وتحتها عدد البنود كلها. ثم الأقسام، وأولها «أصول الرقية»، وكل قسم يُفتح ويُطوى بالضغط على عنوانه. | Below it, the count of all items. Then the sections, starting with the basics; tap a header to open or fold it. |
| 0:30–0:39 | قسم «القرآن الذي رُقي به» مفتوح من البداية: الفاتحة وآية الكرسي وغيرهما، بخط المصحف، وتحت الآيات اسم السورة ورقم الآية. | The section of Quran used for ruqya is open from the start: al-Fatiha, Ayat al-Kursi and more, in Mushaf script, with the surah and ayah under them. |
| 0:39–0:47 | زر «انسخ مع المصدر» ينسخ البند ومعه مصدره، ويتحول إلى علامة خضراء لحظة ليؤكد النسخ. | The “Copy with source” button copies the item together with its source, and turns into a green tick for a moment to confirm. |
| 0:47–0:56 | وأسفل البند رقائق المصادر: مرّر عليها لترى الكتاب وطبعته، ورقيقة العلامة تبيّن حكم الحديث. | Under the item are source chips: hover to see the book and its edition; the tick chip shows the hadith's grade. |
| 0:56–1:02 | غدًا: الرقية حسب الحاجة. | Tomorrow: ruqya by need. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08 | Side menu › search | search box | type `الرقية` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 5 | 0:09 | Side menu › search | result «الرقية الشرعية» | click | text: الرقية الشرعية | 1.5 s | Menu closes; «الرقية الشرعية» opens. |
| 6 | 0:11 | Ruqya «الرقية الشرعية» | intro card «رقية صحيحة، كل بند بمصدره» | hover | text: رقية صحيحة، كل بند بمصدره | 10.0 s |  |
| 7 | 0:22 | Ruqya | count line «65 بندًا، كلٌّ بمصدره» | hover | text: بندًا، كلٌّ بمصدره | 3.0 s |  |
| 8 | 0:25.5 | Ruqya | section header «أصول الرقية» (opens it) | click | text: أصول الرقية | 1.8 s |  |
| 9 | 0:27.5 | Ruqya | section header «أصول الرقية» again (folds it) | click | text: أصول الرقية | 2.0 s |  |
| 10 | 0:30 | Ruqya | list | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 1.0 s |  |
| 11 | 0:31.5 | Ruqya › «القرآن الذي رُقي به» | card «الفاتحة» with its [surah ayah] line | hover | text: الفاتحة | 7.0 s |  |
| 12 | 0:40 | Ruqya › «الفاتحة» | copy icon «انسخ مع المصدر» (first on screen, on the «الفاتحة» card) | click | name: انسخ مع المصدر | 6.5 s | Icon turns into a green check for about 1.6 s; tooltip becomes «نُسخ مع مصدره». |
| 13 | 0:47 | Ruqya | list | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 1.0 s | Down to the chips under «الفاتحة» (e.g. «صحيح البخاري (…)»). |
| 14 | 0:48.5 | Ruqya | first book chip «صحيح البخاري (…)» | hover | text: صحيح البخاري | 3.5 s | Tooltip: book — edition (e.g. «صحيح البخاري — ط السلطانية»). |
| 15 | 0:52.5 | Ruqya | list down to «المعوذتان أغنتا عن غيرهما» | scroll {'direction': 'down', 'clicks': 10} | fraction: [0.5, 0.6] | 1.0 s |  |
| 16 | 0:54 | Ruqya | grade chip «صحيح — الألباني، صحيح الجامع (…)» | hover | text: صحيح — الألباني | 8.0 s | If it isn't on screen yet, scroll 2–3 more clicks. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل بند معه دليله | Every item with its proof | እያንዳንዱ ንጥል ከማስረጃው ጋር |
| 0:06–0:13 | القائمة أو بطاقة الأذكار | From the menu or the adhkar card | ከምናሌው ወይም ከአዝካር ካርዱ |
| 0:13–0:22 | القرآن • الصحيحان • ما صحّحه الألباني | Quran • the two Sahihs • graded by al-Albani | ቁርኣን • ሁለቱ ሶሒሆች • በአልባኒ የተረጋገጠ |
| 0:22–0:30 | عدد البنود • اضغط العنوان للفتح والطي | Item count • tap a header to open or fold | የንጥሎች ብዛት • ለመክፈት ወይም ለማጠፍ ርዕሱን ይንኩ |
| 0:30–0:39 | بخط المصحف • [السورة والآية] | Mushaf script • [surah and ayah] | በሙስሐፍ ፊደል • [ሱራና አንቀጽ] |
| 0:39–0:47 | «انسخ مع المصدر» ← ✓ | “Copy with source” → ✓ | «ከምንጩ ጋር ቅዳ» → ✓ |
| 0:47–0:56 | الكتاب والطبعة • حكم الحديث | Book and edition • hadith grade | መጽሐፍና እትም • የሐዲሱ ደረጃ |
| 0:56–1:02 | غدًا: الرقية حسب الحاجة | Tomorrow: ruqya by need | ነገ፦ እንደ ፍላጎቱ ሩቅያ |

## Known bugs on this screen (FIX_PLAN.md)

- Ruqya tiles raised a Flutter error and «الحديث كاملًا» crashed — fixed on master (PR #23).
- The copy confirmation bar covered the list for about 2 s — replaced by a tick on the button (PR #26, merged).

## Windows vs Android

Hover a chip with the mouse on Windows; on the phone, long-press it to see the book and edition.

## Changed from the syllabus after checking the code

- The sections start with «أصول الرقية» (folded); «القرآن الذي رُقي به» is second and open by default.
- PR #26 (merged): copying no longer shows the snackbar «نُسخ مع مصدره»; the button itself turns into a green tick and its tooltip reads «نُسخ مع مصدره».
- The grade chip reads «صحيح — الألباني، <work> (<number>)», not just a ✓.
- Items also have folds «الحديث كاملًا (القصة وسببه)» and «كيف تُفعل: شرح العلماء» where the data has them (not opened in this video).

Code: lib/screens/ruqya_screen.dart (_IntroCard ruqya_intro_title/body/count, _SectionBlock initiallyExpanded quran, _ItemCard CopySourceButton ruqya_copy/ruqya_copied, _AyatBlock [surah ayah], _Chip tooltip book — edition, grade chip); lib/widgets/copy_source_button.dart (1600 ms tick); lib/models/ruqya.dart (itemCount, labels); assets/ruqya/ruqya.json (12 sections, 65 items).
