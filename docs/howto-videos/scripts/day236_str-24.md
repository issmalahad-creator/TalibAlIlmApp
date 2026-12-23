# Day 236 · STR-24 · اختصارات الملف الشخصي / Profile shortcut grid

Amharic title: የመገለጫ አቋራጮች (needs native check)

Length: about 56 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** في أسفل الملف الشخصي صفحة اختصارات ثانية لأقسامك المهمة.
- **English:** At the bottom of Profile is a second page of shortcuts to key sections.
- **Amharic (needs native check):** ከመገለጫው በታች ወደ ዋና ክፍሎች የሚወስድ ሁለተኛ የአቋራጭ ገጽ አለ።

## Before recording

- Start layout back to the Mushaf (default): app opens on the Mushaf home, Arabic, toolbar showing. Sections open from «كل الأقسام» → search box, the standard way.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | في أسفل الملف الشخصي صفحة اختصارات ثانية لأقسامك المهمة. | At the bottom of Profile is a second page of shortcuts to key sections. |
| 0:06–0:12 | افتح «ملفي والإعدادات»، وانزل إلى آخر الصفحة. | Open Profile & settings and scroll to the end of the page. |
| 0:12–0:22 | ثلاثة وعشرون اختصارًا: «رحلتي»، و«خطط ختمي»، و«أستاذ التحفيظ»، و«التزامي الشخصي»، و«محاسبة الوقت». | Twenty-three shortcuts: My Journey, My Completion Plans, Hifz Teacher, My Personal Commitment and Time Accountability. |
| 0:22–0:30 | ثم كتب المنهج، و«التجويد»، و«أوقات الصلاة»، و«حصن المسلم»، و«ورد اليوم»، و«دليل المسلم الجديد». | Then the study books, Tajweed, Prayer Times, Daily Adhkar, Today's Wird and the New Muslim Guide. |
| 0:30–0:38 | وفي آخرها الإعدادات: «الإشعارات»، و«النسخة الاحتياطية»، و«التنزيلات والمساحة»، و«الدعم والأسئلة الشائعة». | And at the end, the settings: Notifications, Backup, Downloads & storage, and Support & FAQ. |
| 0:38–0:44 | اضغط «الإشعارات» لتراها، ثم ارجع. | Tap Notifications to see it, then go back. |
| 0:44–0:50 | واضغط «التنزيلات والمساحة»، ثم ارجع. | Tap Downloads & storage, then go back. |
| 0:50–0:56 | غدًا: حالة الإشعارات وإشعار تجريبي. | Tomorrow: notification status and a test notification. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:05 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:06 | Side menu | search box | click | text: ابحث عن قسم | 0.5 s |  |
| 4 | 0:07 | Side menu | search box | type `ملفي` | focused:  | 1.0 s |  |
| 5 | 0:08 | Side menu › search | result «ملفي والإعدادات» | click | text: ملفي والإعدادات | 2.0 s |  |
| 6 | 0:10 | Profile «الملف الشخصي» | page | scroll {'direction': 'down', 'clicks': 15} | fraction: [0.5, 0.6] | 2.0 s | Bring the grid's first rows into view. |
| 7 | 0:12 | Profile › grid | tiles «رحلتي», «خطط ختمي», «أستاذ التحفيظ», «التزامي الشخصي», «محاسبة الوقت» | hover | text: رحلتي | 10.0 s | Move along the tiles as they are named. |
| 8 | 0:22 | Profile › grid | tiles «التجويد», «أوقات الصلاة», «حصن المسلم», «ورد اليوم», «دليل المسلم الجديد» | hover | text: التجويد | 7.0 s |  |
| 9 | 0:29 | Profile | page | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 1.0 s |  |
| 10 | 0:30 | Profile › grid | last row «الإشعارات», «النسخة الاحتياطية», «التنزيلات والمساحة», «الدعم والأسئلة الشائعة» | hover | text: النسخة الاحتياطية | 8.0 s |  |
| 11 | 0:38 | Profile › grid | tile «الإشعارات» | click | text: الإشعارات | 3.5 s | «الإشعارات» opens. |
| 12 | 0:42 | Notifications «الإشعارات» | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 13 | 0:44 | Profile › grid | tile «التنزيلات والمساحة» | click | text: التنزيلات والمساحة | 3.5 s |  |
| 14 | 0:48 | Downloads & storage «التنزيلات والمساحة» | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 15 | 0:50 | Profile | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | صفحة اختصارات ثانية | A second shortcut page | ሁለተኛ የአቋራጭ ገጽ |
| 0:06–0:12 | انزل إلى آخر «الملف الشخصي» | Scroll to the end of Profile | ወደ «መገለጫ» መጨረሻ ይውረዱ |
| 0:12–0:22 | رحلتي • خطط ختمي • أستاذ التحفيظ… | My Journey • Completion Plans • Hifz Teacher… | ጉዞዬ • የማጠናቀቂያ እቅዶቼ • የሂፍዝ አስተማሪ… |
| 0:22–0:30 | التجويد • أوقات الصلاة • حصن المسلم… | Tajweed • Prayer Times • Daily Adhkar… | ተጅዊድ • የጸሎት ሰዓቶች • የዕለት ተዘክሮዎች… |
| 0:30–0:38 | الإشعارات • النسخة الاحتياطية • التنزيلات • الدعم | Notifications • Backup • Downloads • Support | ማሳወቂያዎች • ምትኬ • ውርዶች • ድጋፍ |
| 0:38–0:44 | «الإشعارات» ← رجوع | Notifications → back | «ማሳወቂያዎች» → ተመለስ |
| 0:44–0:50 | «التنزيلات والمساحة» ← رجوع | Downloads & storage → back | «ውርዶችና ማከማቻ» → ተመለስ |
| 0:50–0:56 | غدًا: حالة الإشعارات | Tomorrow: notification status | ነገ፦ የማሳወቂያ ሁኔታ |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Counted 23 tiles in profile_screen.dart's NavGrid; the study books are «الأربعين النووية», «العقيدة الواسطية», «زاد المعاد», «مدارج السالكين», «باب الأدب» and «منهج تعلم العربية»; the grid also has «إقامة الصلاة», «كتب صوتية» and «اتجاه القبلة».
- The support tile reads «الدعم والأسئلة الشائعة» (its screen is «الدعم والتواصل»).

Code: lib/screens/profile_screen.dart (NavGrid 23 NavTileData: my_journey … support_faq; notifications_title → NotificationSettingsScreen; downloads_title → DownloadsScreen).
