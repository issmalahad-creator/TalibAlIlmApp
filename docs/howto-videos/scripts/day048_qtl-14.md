# Day 48 · QTL-14 · تحميل التلاوات / Download recitations for offline listening

Amharic title: ቅራኣቶችን ከመስመር ውጭ ለማዳመጥ ማውረድ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** بلا إنترنت؟ حمّل التلاوة مسبقًا واستمع في أي مكان.
- **English:** No internet? Download the recitation first and listen anywhere.
- **Amharic (needs native check):** ኢንተርኔት የለም? ቅራኣቱን አስቀድመው አውርደው በየትም ያዳምጡ።

## Before recording

- PC online. Mushaf home in Arabic, top bar showing.
- Nothing downloaded yet for «محمود خليل الحصري» (delete his rows on this screen first if any), so the summary reads «… محمَّل منها 0».
- The video stops the al-Baqara download part-way on purpose; day 49 shows al-Fatiha complete and al-Baqara partial for this reciter. Keep them.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | بلا إنترنت؟ حمّل التلاوة مسبقًا واستمع في أي مكان. | No internet? Download the recitation first and listen anywhere. |
| 0:06–0:13 | من قائمة المصحف، في قسم «الخصائص»، اضغط «تحميل التلاوات». | From the Mushaf menu, in the “Features” section, press “Download recitations”. |
| 0:13–0:20 | في الأعلى شرح: تُحمَّل التلاوة آيةً آية، وهي الملفات نفسها التي يشغّلها المصحف. | At the top it explains: audio comes ayah by ayah, the same files the Mushaf plays. |
| 0:20–0:27 | في «القارئ» اختر «محمود خليل الحصري». ويبدأ عادةً بالقارئ الذي اخترته في المصحف. | Under “Reciter”, choose “Mahmoud Khalil al-Husary”. It usually starts on the reciter you chose in the Mushaf. |
| 0:27–0:35 | «من سورة» الفاتحة، و«إلى سورة» البقرة. والسطر تحتهما: «293 آية في هذا النطاق»، وكم حُمِّل منها. | “From surah” al-Fatiha, “To surah” al-Baqara. The line below: “293 ayat in this range”, and how many are downloaded. |
| 0:35–0:42 | اضغط «تحميل»: يظهر شريط التقدّم و«جارٍ التحميل»، وتنبيه أن تبقي الشاشة مفتوحة. | Press “Download”: a progress bar and “Downloading” appear, with a note to keep the screen open. |
| 0:42–0:50 | تريد التوقف؟ اضغط «إيقاف»: «أُوقف التحميل — ما حُمِّل يبقى». | Want to stop? Press “Stop”: “Download stopped — what was fetched stays”. |
| 0:50–0:57 | وعند الاكتمال: «اكتمل التحميل — تستمع إليها الآن دون إنترنت». وإن كان النطاق محمَّلًا كله يُطفأ الزر. | When it completes: “Download complete — you can listen offline now”. If the whole range is there, the button greys out. |
| 0:57–1:04 | غدًا: إدارة ما حمّلته. | Tomorrow: managing what you downloaded. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | Mushaf menu | row «تحميل التلاوات» (section «الخصائص») | click | text: تحميل التلاوات | 2.0 s | Scroll the menu down a little if the row is below the fold. |
| 4 | 0:10 | Downloads «تحميل التلاوات» | intro «حمّل تلاوة السور…» | hover | text: آيةً آية | 10.0 s |  |
| 5 | 0:20 | Downloads | dropdown under «القارئ» | click | fraction: [0.5, 0.33] | 1.5 s | Shows the saved or first reciter; take y from the dry run. |
| 6 | 0:22 | Reciter list | item «محمود خليل الحصري» | click | text: محمود خليل الحصري | 5.0 s |  |
| 7 | 0:27 | Downloads | «إلى سورة» dropdown «1. الفاتحة» (left) | click | fraction: [0.27, 0.43] | 1.5 s | «من سورة» is the right box and stays «1. الفاتحة». |
| 8 | 0:29 | Surah list | item «2. البقرة» | click | text: 2. البقرة | 2.0 s |  |
| 9 | 0:31 | Downloads | line «293 آية في هذا النطاق · محمَّل منها 0» | hover | text: آية في هذا النطاق | 4.0 s |  |
| 10 | 0:35 | Downloads | button «تحميل» | click | text: تحميل | 2.0 s | «تحميل» is also part of the title; the button is the last match. If the text find lands on the title, click the button by position from the dry run. |
| 11 | 0:37 | Downloads | progress «جارٍ التحميل: d من 293» and «أبقِ هذه الشاشة مفتوحة…» | hover | text: جارٍ التحميل | 5.0 s |  |
| 12 | 0:42 | Downloads | button «إيقاف» | click | text: إيقاف | 2.0 s | Al-Fatiha (7) should be done by now; al-Baqara partial. |
| 13 | 0:45 | Downloads | line «أُوقف التحميل — ما حُمِّل يبقى.» | hover | text: أُوقف التحميل | 12.0 s | The «اكتمل التحميل…» line is only spoken here; it shows when a range finishes. |
| 14 | 0:57 | Downloads | (hold) | wait |  | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | حمّل واستمع بلا إنترنت | Download, listen offline | ያውርዱ፣ ያለ ኢንተርኔት ያዳምጡ |
| 0:06–0:13 | ☰ ← «الخصائص» ← «تحميل التلاوات» | ☰ → “Features” → “Download recitations” | ☰ → «ባህሪያት» → «ቅራኣቶችን አውርድ» |
| 0:13–0:20 | آيةً آية، الملفات نفسها | Ayah by ayah, the same files | አንቀጽ በአንቀጽ፣ ያው ፋይሎች |
| 0:20–0:27 | «القارئ»: الحصري | “Reciter”: al-Husary | «ቃሪእ»፦ አል-ሑሰሪ |
| 0:27–0:35 | الفاتحة ← البقرة: 293 آية | al-Fatiha → al-Baqara: 293 ayat | አል-ፋቲሓ → አል-በቀራ፦ 293 አንቀጾች |
| 0:35–0:42 | «تحميل» • «جارٍ التحميل» | “Download” • “Downloading” | «አውርድ» • «በማውረድ ላይ» |
| 0:42–0:50 | «إيقاف»: ما حُمِّل يبقى | “Stop”: what was fetched stays | «አቁም»፦ የወረደው ይቀራል |
| 0:50–0:57 | «اكتمل التحميل» | “Download complete” | «ማውረድ ተጠናቋል» |
| 0:57–1:04 | غدًا: إدارة المحمَّل | Tomorrow: manage downloads | ነገ፦ የወረዱትን ማስተዳደር |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P17 (Medium): reciter names are Arabic only (the delete half is day 49).

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Surah items read «n. name» (e.g. «2. البقرة»); al-Fatiha to al-Baqara is 7 + 286 = 293 ayat.
- The download is stopped on purpose, so the «اكتمل التحميل» line is spoken, not shown.

Code: lib/screens/recitation_downloads_screen.dart (saved reciter :47-55, _rangeAyat :77-83, _download :95-126, reciter dropdown :158-177, pickers :179-191, summary rdl_summary :193-197, progress / stop / download :199-221, _surahPicker :264-278); lib/screens/mushaf_semantic_reader_screen.dart (menu row rdl_title :1567-1571).
