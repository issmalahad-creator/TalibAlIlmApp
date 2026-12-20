# Day 7 · STR-7 · البحث عن قسم / Search the menu

Amharic title: በምናሌው ውስጥ መፈለግ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master ec84118. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** لا تبحث بعينك بين اثنين وستين قسمًا. اكتب اسمه فقط.
- **English:** Don't hunt through sixty-two sections. Just type the name.
- **Amharic (needs native check):** በስልሳ ሁለት ክፍሎች መካከል በዓይንዎ አይፈልጉ። ስሙን ብቻ ይጻፉ።

## Before recording

- Mushaf home in Arabic. Arabic keyboard layout available on Windows (switch with Win+Space); the script types Arabic and English text.
- If typing Arabic through the keyboard layout is awkward for the recording script, paste the text into the box instead (the result list updates the same way).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | لا تبحث بعينك بين اثنين وستين قسمًا. اكتب اسمه فقط. | Don't hunt through sixty-two sections. Just type the name. |
| 0:06–0:13 | افتح «كل الأقسام»، واضغط مربع «ابحث عن قسم…» في الأعلى. | Open “All sections” and click the “Find a section…” box at the top. |
| 0:13–0:22 | اكتب «قبله» بالهاء: تظهر «القبلة». البحث لا يهتم بالهمزة ولا بالتاء المربوطة ولا بالتشكيل. | Type “qibla” in Arabic, even ending with ha: “Qibla” appears. Search ignores hamza, ta marbuta and vowel marks. |
| 0:22–0:29 | امسح بزر الإلغاء، واكتب «صلاه»: يظهر قسمان، «مواقيت الصلاة» و«رفيق الصلاة». | Clear it with the ✕ and type “salah”: two sections appear, Prayer times and Prayer companion. |
| 0:29–0:37 | والبحث يعمل بالإنجليزية أيضًا: اكتب backup، فيظهر قسم «النسخة الاحتياطية». | It works in English too: type backup, and the Backup section appears. |
| 0:37–0:44 | وإن كتبت اسمًا غير موجود ترى: «لا يوجد قسم بهذا الاسم». | Type something that isn't there and you'll see: “No section with that name”. |
| 0:44–0:52 | اكتب «تسبيح» واضغط النتيجة: تُغلق القائمة ويُفتح قسم التسبيح. | Type “tasbih” and tap the result: the menu closes and Tasbih opens. |
| 0:52–1:00 | وكل قسم تفتحه يظهر تحت «الأخيرة» في أعلى القائمة. وهذا درس الغد. | Every section you open appears under “Recent” at the top of the menu. That's tomorrow's lesson. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.5 s |  |
| 3 | 0:09 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 3.0 s |  |
| 4 | 0:14 | Side menu › search | search box | type `قبله` | focused:  | 1.0 s | Type at a human pace (about 6 letters per second). The Today card and groups disappear; one result «القبلة». |
| 5 | 0:16 | Side menu › search | result «القبلة» | hover | text: القبلة | 6.0 s | Hover only. Don't open Qibla on Windows (no compass). |
| 6 | 0:22 | Side menu › search | clear ✕ inside the search box (left end) | click | offset_from_top_right_px: [-268, 92] | 1.0 s | The ✕ has no tooltip; use the position. Alternatively select-all and Delete. |
| 7 | 0:24 | Side menu › search | search box | type `صلاه` | focused:  | 4.0 s | Two results: «مواقيت الصلاة», «رفيق الصلاة». |
| 8 | 0:29 | Side menu › search | clear ✕ | click | offset_from_top_right_px: [-268, 92] | 1.0 s |  |
| 9 | 0:31 | Side menu › search | search box | type `backup` | focused:  | 5.0 s | Switch to the English keyboard layout first, or paste. One result «النسخة الاحتياطية». |
| 10 | 0:37 | Side menu › search | clear ✕ | click | offset_from_top_right_px: [-268, 92] | 1.0 s |  |
| 11 | 0:39 | Side menu › search | search box | type `زكزكزك` | focused:  | 4.0 s | Shows «لا يوجد قسم بهذا الاسم». |
| 12 | 0:44 | Side menu › search | clear ✕ | click | offset_from_top_right_px: [-268, 92] | 1.0 s |  |
| 13 | 0:46 | Side menu › search | search box | type `تسبيح` | focused:  | 2.0 s | One result «التسبيح». |
| 14 | 0:49 | Side menu › search | result «التسبيح» | click | text: التسبيح | 1.5 s | Menu closes; «التسبيح» opens. |
| 15 | 0:51 | Tasbih «التسبيح» | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 16 | 0:53 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s | The search box is empty again (menu rebuilds each open). |
| 17 | 0:55 | Side menu | «الأخيرة» list in the «المثبّتة» card, showing «التسبيح» | hover | text: الأخيرة | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اكتب اسم القسم بدل البحث بعينك | Type the section's name instead of hunting | ከመፈለግ ይልቅ የክፍሉን ስም ይጻፉ |
| 0:06–0:13 | مربع «ابحث عن قسم…» | The “Find a section…” box | የ«ክፍል ፈልግ…» ሳጥን |
| 0:13–0:22 | «قبله» ← «القبلة» (الهمزة والتاء المربوطة لا تهمّ) | “قبله” → “Qibla” (hamza and ta marbuta don't matter) | «قبله» → «ቂብላ» (ሀምዛ እና ታ መርቡጣ ግድ የላቸውም) |
| 0:22–0:29 | «صلاه» ← قسمان | “صلاه” → two sections | «صلاه» → ሁለት ክፍሎች |
| 0:29–0:37 | بالإنجليزية أيضًا: backup | English works too: backup | በእንግሊዝኛም ይሰራል፦ backup |
| 0:37–0:44 | «لا يوجد قسم بهذا الاسم» | “No section with that name” | «በዚህ ስም ክፍል የለም» |
| 0:44–0:52 | اضغط النتيجة لتفتح القسم | Tap the result to open the section | ክፍሉን ለመክፈት ውጤቱን ይንኩ |
| 0:52–1:00 | ما تفتحه يظهر تحت «الأخيرة» • غدًا | What you open shows under “Recent” • tomorrow | የከፈቱት በ«የቅርብ ጊዜ» ስር ይታያል • ነገ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P5 (Medium): Windows never shows the qibla bearing in degrees, and there is no compass on the PC, so the Qibla result is only hovered.
- STR-P24 (Improvement): no Ctrl+K shortcut to jump into the search box yet.
- STR-P21 (Low): no automated tests for the menu search normalisation; this video is a good manual check.

## Windows vs Android

Windows uses the physical keyboard; Android shows the on-screen keyboard.

## Changed from the syllabus after checking the code

- Typing «قبلة» or «قبله» shows «القبلة» (the section's real title), not «اتجاه القبلة».
- Added «صلاه» (two results) and an ending that opens «التسبيح» and shows it under «الأخيرة».
- Search matches the title in the current language, Arabic and English, plus extra keywords; it is not case-sensitive.

Code: lib/widgets/app_drawer.dart (_matches, drawer_search_hint, clear suffixIcon, drawer_no_match); lib/utils/arabic_normalize.dart; lib/services/app_feature_registry.dart names lists; lib/services/drawer_prefs.dart (recent).
