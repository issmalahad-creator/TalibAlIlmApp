# Day 87 · LRN-26 · تشجير السور / Surah tree: the tree itself

Amharic title: የሱራ ዛፍ፦ ዛፉ ራሱ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** السورة كلها شجرة أمامك: الجذع والفروع والأوراق.
- **English:** The whole surah as a tree in front of you: trunk, branches and leaves.
- **Amharic (needs native check):** ሱራው በሙሉ ፊትዎ ላይ እንደ ዛፍ፦ ግንድ፣ ቅርንጫፎችና ቅጠሎች።

## Before recording

- App on the Mushaf home. «تشجير السور» from the menu opens on الفاتحة.
- In the surah list, يوسف is the 12th row; one or two wheel clicks bring it into view.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | السورة كلها شجرة أمامك: الجذع والفروع والأوراق. | The whole surah as a tree in front of you: trunk, branches and leaves. |
| 0:06–0:13 | افتح «كل الأقسام» واكتب «تشجير»، ثم اختر «تشجير السور». تبدأ بالفاتحة. | Open “All sections”, type “tree”, and choose “Surah trees”. It starts with al-Fatiha. |
| 0:13–0:22 | اقرأ السطر تحت العنوان: الفروع ركوعات المصحف، والأوراق آيات فسّرها السعدي معًا، والموضوع من فهرس Quranpedia. | Read the line under the title: branches are the mushaf's rukuʿ sections, leaves are ayat al-Saʿdi explains together, the topic is from Quranpedia's index. |
| 0:22–0:30 | تمرّ نبضة ذهبية على الشجرة. أوقفها بـ«إيقاف»، وتابعها بـ«متابعة»، أو اضغط «تخطٍّ». | A gold pulse walks the tree. Stop it with “Pause”, continue with “Resume”, or press “Skip”. |
| 0:30–0:36 | وبعد انتهائها يظهر «أعد المرور» لتعيدها من البداية. | When it ends, “Walk again” appears to replay it from the start. |
| 0:36–0:44 | كبّر بعجلة الفأرة، واسحب الشجرة لتتنقّل فيها. وعلى الهاتف استعمل إصبعين. | Zoom with the mouse wheel and drag the tree to move around it. On the phone, use two fingers. |
| 0:44–0:52 | ولتغيير السورة اضغط أيقونة القائمة «اختر سورة»، واختر «يوسف». تُبنى الشجرة من جديد. | To change surah, press the list icon “Choose a surah” and pick Yusuf. The tree is built again. |
| 0:52–0:57 | العنوان يتغير إلى: تشجير السور، يوسف. | The title changes to: Surah trees, Yusuf. |
| 0:57–1:02 | غدًا: مقصود السورة. | Tomorrow: the surah's purpose. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu | search box | type `تشجير` | focused:  | 1.5 s | Type at a human pace; one result «تشجير السور» shows. |
| 5 | 0:10.5 | Side menu | result «تشجير السور» | click | text: تشجير السور | 1.5 s | Menu closes and the section opens. |
| 6 | 0:12.5 | Surah tree «تشجير السور · الفاتحة» | sources line under the title | hover | text: الفروع: ركوعات المصحف | 9.0 s | The walk starts by itself; let it run. |
| 7 | 0:22 | Surah tree | walk pill button «إيقاف» (bottom) | click | text: إيقاف | 2.5 s |  |
| 8 | 0:25 | Surah tree | walk pill button «متابعة» | click | text: متابعة | 2.0 s |  |
| 9 | 0:27.5 | Surah tree | walk pill button «تخطٍّ» | click | text: تخطٍّ | 2.5 s | Whole tree lit; the pill shows «أعد المرور». |
| 10 | 0:30 | Surah tree | pill button «أعد المرور» | click | text: أعد المرور | 6.0 s |  |
| 11 | 0:36 | Surah tree | tree canvas | scroll {'direction': 'up', 'clicks': 3} | fraction: [0.5, 0.55] | 2.5 s | Wheel zoom inside the InteractiveViewer; if the wheel pans instead, hold Ctrl in the dry run. |
| 12 | 0:39 | Surah tree | tree canvas | drag {'to_fraction': [0.4, 0.5]} | fraction: [0.6, 0.55] | 2.5 s | Drag to pan. |
| 13 | 0:42 | Surah tree | tree canvas | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.55] | 2.0 s |  |
| 14 | 0:44 | Surah tree | list icon (tooltip «اختر سورة»), left end of the app bar | click | name: اختر سورة (fallback [-512, 28] px from top-right) | 1.5 s |  |
| 15 | 0:45.5 | Surah tree › surah list | list | scroll {'direction': 'down', 'clicks': 2} | fraction: [0.5, 0.7] | 1.5 s |  |
| 16 | 0:47 | Surah tree › surah list | row «يوسف» | click | text: يوسف | 5.0 s | Loading view, then the new tree. |
| 17 | 0:52 | Surah tree «تشجير السور · يوسف» | app bar title | wait_for | text: يوسف | 5.0 s |  |
| 18 | 0:57 | Surah tree | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | السورة شجرة: جذع وفروع وأوراق | A surah as a tree: trunk, branches, leaves | ሱራ እንደ ዛፍ፦ ግንድ፣ ቅርንጫፎች፣ ቅጠሎች |
| 0:06–0:13 | «تشجير السور» — تبدأ بالفاتحة | “Surah trees” — starts with al-Fatiha | «የሱራ ዛፎች» — በአል-ፋቲሓ ይጀምራል |
| 0:13–0:22 | فروع: ركوعات • أوراق: مقاطع السعدي | Branches: rukuʿ • Leaves: al-Saʿdi's groups | ቅርንጫፎች፦ ሩኩዕ • ቅጠሎች፦ የአስ-ሰዕዲ ክፍሎች |
| 0:22–0:30 | «إيقاف» • «متابعة» • «تخطٍّ» | “Pause” • “Resume” • “Skip” | «አቁም» • «ቀጥል» • «ዝለል» |
| 0:30–0:36 | «أعد المرور» | “Walk again” | «እንደገና ሂድ» |
| 0:36–0:44 | العجلة للتكبير والسحب للتنقل | Wheel to zoom, drag to move | ለማጉላት ዊል፣ ለመንቀሳቀስ ይጎትቱ |
| 0:44–0:52 | «اختر سورة» ← يوسف | “Choose a surah” → Yusuf | «ሱራ ይምረጡ» → ዩሱፍ |
| 0:52–0:57 | «تشجير السور · يوسف» | “Surah trees · Yusuf” | «የሱራ ዛፎች · ዩሱፍ» |
| 0:57–1:02 | غدًا: مقصود السورة | Tomorrow: the surah's purpose | ነገ፦ የሱራው ዓላማ |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P20 (Low): while a tree loads, the text says «جاري تجهيز الدرس…» (the lesson loading text).
- LRN-P13 (Low): the Mushaf ☰ tooltip says «الفهرس» though it opens the whole menu; this video uses the side menu instead.

## Windows vs Android

Windows: zoom with the mouse wheel and pan by dragging; phone: pinch and drag.

## Changed from the syllabus after checking the code

- The sources line reads «الفروع: ركوعات المصحف (Tanzil) · الأوراق: الآيات كما فسّرها السعدي معًا · الموضوع: الأكثر تغطيةً من فهرس Quranpedia».
- Demo surah after the picker is يوسف (close to the top of the list).

Code: lib/screens/knowledge/surah_tree_screen.dart (title feat_surah_tree · surah, st_pick_surah icon, _pickSurah list, st_sources_line, loading_lesson); lib/widgets/knowledge_tree_3d.dart (InteractiveViewer minScale/maxScale, _WalkControls usul_walk_pause / resume / skip / replay).
