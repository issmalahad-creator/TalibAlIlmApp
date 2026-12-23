# Day 33 · RDR-24 · جولة في القائمة: الختمة والتحفيظ / Menu tour: khatma and memorisation tools

Amharic title: የምናሌ ጉብኝት፦ የኸትማና የሐፍዝ መሣሪያዎች (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أدوات الختمة والحفظ كلها تبدأ من داخل المصحف.
- **English:** Every khatma and memorization tool starts from inside the Mushaf.
- **Amharic (needs native check):** ሁሉም የኸትማና የሐፍዝ መሣሪያዎች ከሙስሐፉ ውስጥ ይጀምራሉ።

## Before recording

- Mushaf home in Arabic on page 2 (the 3×3 screen opens on the page you are on). Top bar showing.
- No journey or hifz plan is needed; empty screens are fine for a quick look.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | أدوات الختمة والحفظ كلها تبدأ من داخل المصحف. هذه جولة سريعة. | Every khatma and memorization tool starts from inside the Mushaf. Here's a quick tour. |
| 0:06–0:14 | افتح قائمة المصحف. تحت «الختمة» أربعة أسطر: الختمات، ورحلتي، وأيام القراءة، والجلسة بمؤقّت. | Open the Mushaf menu. Under “Khatma” are four rows: plans, My Journey, Reading days, and the timed session. |
| 0:14–0:22 | اضغط «رحلتي»: هنا خطة حفظك الطويلة ومهمة اليوم. ارجع بسهم الرجوع. | Press “My Journey”: your long memorization plan and today's task. Go back with the back arrow. |
| 0:22–0:30 | وتحت «التحفيظ»: «التحفيظ الصوتي» لتسمع وتردّد خلف القارئ، ولها دروس قادمة. | Under “Memorization”: “Audio memorization” to listen and repeat after a reciter, with its own lessons coming. |
| 0:30–0:38 | اضغط «سمِّع»: تختار تسميع هذه الصفحة كاملة، أو تفتح سجل أخطاء التسميع. | Press “Recite”: choose to recite this whole page, or open the recitation mistakes log. |
| 0:38–0:46 | و«احفظ هذه الصفحة (٣×٣)» تفتح جلسة حفظ للصفحة التي أنت عليها. | “Memorize this page (3×3)” opens a memorization session for the page you're on. |
| 0:46–0:54 | وأخيرًا «جدول الحفظ» لخطة الحفظ اليومية. لكل شاشة من هذه دروسها الخاصة. | Last, “Hifz schedule” for your daily plan. Each of these screens has its own lessons. |
| 0:54–1:00 | غدًا: بقية القائمة، التحميل والمعرفة. | Tomorrow: the rest of the menu, downloads and knowledge. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | Mushaf menu | section «الختمة» rows | hover | text: أيام القراءة | 5.0 s | Move over «الختمات», «رحلتي», «أيام القراءة», «جلسة قراءة بمؤقّت». |
| 4 | 0:14 | Mushaf menu | row «رحلتي» | click | text: رحلتي | 4.0 s | «رحلتي» screen opens. |
| 5 | 0:19 | My Journey «رحلتي» | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 6 | 0:22 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 7 | 0:24 | Mushaf menu | row «التحفيظ الصوتي» | hover | text: التحفيظ الصوتي | 6.0 s | Hover only; day 43 opens it. |
| 8 | 0:30 | Mushaf menu | row «سمِّع» | click | text: سمِّع | 2.0 s | Menu closes; a small sheet with two rows opens. |
| 9 | 0:32 | Recite sheet | rows «تسميع الصفحة كاملة» (صفحة 2) and «سجل أخطاء التسميع» | hover | text: تسميع الصفحة كاملة | 4.0 s |  |
| 10 | 0:36 | Recite sheet | keyboard | key `Escape` |  | 1.5 s | Closes the sheet without opening anything (speech needs the phone). |
| 11 | 0:38 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 12 | 0:40 | Mushaf menu | row «احفظ هذه الصفحة (٣×٣)» | click | text: احفظ هذه الصفحة | 4.0 s | Opens «حفظ الصفحة · صفحة ٢». |
| 13 | 0:45 | Memorize page «حفظ الصفحة» | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.5 s |  |
| 14 | 0:47 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 15 | 0:49 | Mushaf menu | row «جدول الحفظ» | hover | text: جدول الحفظ | 5.0 s |  |
| 16 | 0:55 | Mushaf menu | keyboard | key `Escape` |  | 5.0 s | Close the menu. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | أدوات الختمة والحفظ داخل المصحف | Khatma and hifz tools inside the Mushaf | የኸትማና የሐፍዝ መሣሪያዎች በሙስሐፉ ውስጥ |
| 0:06–0:14 | «الختمة»: الختمات • رحلتي • أيام القراءة • المؤقّت | “Khatma”: plans • My Journey • Reading days • Timer | «ኸትማ»፦ ዕቅዶች • ጉዞዬ • የንባብ ቀናት • ቆጣሪ |
| 0:14–0:22 | «رحلتي»: خطتك ومهمة اليوم | “My Journey”: your plan and today's task | «ጉዞዬ»፦ ዕቅድዎና የዛሬ ተግባር |
| 0:22–0:30 | «التحفيظ الصوتي»: استمع وردّد | “Audio memorization”: listen and repeat | «የድምፅ ሐፍዝ»፦ ያዳምጡና ይድገሙ |
| 0:30–0:38 | «سمِّع»: الصفحة كاملة أو سجل الأخطاء | “Recite”: whole page or mistakes log | «አንብብ»፦ ሙሉ ገጽ ወይም የስህተት መዝገብ |
| 0:38–0:46 | «احفظ هذه الصفحة (٣×٣)» | “Memorize this page (3×3)” | «ይህን ገጽ ሐፍዝ ያድርጉ (3×3)» |
| 0:46–0:54 | «جدول الحفظ»: خطتك اليومية | “Hifz schedule”: your daily plan | «የሐፍዝ መርሐ ግብር»፦ የዕለት ዕቅድዎ |
| 0:54–1:00 | غدًا: التحميل والمعرفة | Tomorrow: downloads and knowledge | ነገ፦ ማውረድና ዕውቀት |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P8 (Medium): ☰ tooltip «الفهرس» — fixed in draft PR #24 («قائمة المصحف»).
- QTL-P9 (Medium): on Windows page recitation says this phone has no speech service; the recite sheet is only shown, not used.
- HFZ-P1 (High): the 3×3 page session and «الحفظ» kept separate records — fixed in draft PR #25.

## Windows vs Android

Same menu on both; reciting from memory («سمِّع») works only on the phone.

## Changed from the syllabus after checking the code

- «الختمة» has four rows: «الختمات», «رحلتي», «أيام القراءة», «جلسة قراءة بمؤقّت». «أيام القراءة» is only pointed at (day 42 covers it).
- «التحفيظ الصوتي» and «جدول الحفظ» are hovered, not opened, to fit 60 s; the recite sheet is closed with Escape.
- The 3×3 screen gains repeat, echo, weak-ayah and hide-level tools with draft PR #14 (not shown here).

Code: lib/screens/mushaf_semantic_reader_screen.dart (_openMenu :1308, khatma rows :1512-1535, tahfeez rows :1536-1559, _openReciteSheet :538-568); lib/screens/journey_screen.dart (title my_journey); lib/screens/page_hifz_session_screen.dart (hz3_title); basic_translations.dart recite_menu, hz3_menu, hs_title, tahfeez_audio_action.
