# Day 118 · HFZ-23 · شهاداتي / My certificates

Amharic title: የምስክር ወረቀቶቼ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كل الشهادات التي يمكنك نيلها، معروضة لك من اليوم الأول.
- **English:** Every certificate you can earn, shown to you from day one.
- **Amharic (needs native check):** ሊያገኟቸው የሚችሏቸው ሁሉም የምስክር ወረቀቶች ከመጀመሪያው ቀን ጀምሮ ይታያሉ።

## Before recording

- Test profile with the surah certificate «114» earned (see day 104's prep; needs draft PR #25) and everything else locked. Start on «رحلتي».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كل الشهادات التي يمكنك نيلها، معروضة لك من اليوم الأول. | Every certificate you can earn, shown to you from day one. |
| 0:06–0:13 | في «رحلتي» اضغط الكأس في الأعلى. في رأس «شهاداتي»: حصلت على كذا من كذا شهادة. | In My journey click the trophy at the top. At the top of My Certificates: you earned so many of so many. |
| 0:13–0:23 | الأقسام: ختم القرآن، والأربعون النووية، ودفعات الأحاديث، وأذكار الصباح والمساء، والأجزاء، والسور، والعربية، والصوتيات، والتجويد. | The sections: the whole Quran, the Forty Nawawi, hadith sets, morning and evening adhkar, juz', surahs, Arabic, audio notes and tajweed. |
| 0:23–0:31 | المقفلة رمادية بقفل. مرّر الفأرة على رقم لترى اسم الشهادة كاملًا، وعلى الهاتف اضغط مطوّلًا. | Locked ones are grey with a lock. Hover over a number to see the certificate's full name; on the phone, long-press. |
| 0:31–0:39 | اضغط شهادة مقفلة: تخبرك رسالة بما تكمله لتفتحها. | Click a locked certificate: a message tells you what to complete to unlock it. |
| 0:39–0:47 | والمكتسبة خضراء بكأس. اضغط رقم السورة الأخضر، فيعود الاحتفال وبطاقة الشهادة. | Earned ones are green with a trophy. Click the green surah number, and the celebration and certificate card come back. |
| 0:47–0:54 | منها «مشاركة الشهادة»، أو اضغط «إغلاق». | From there, “Share Certificate”, or click “Close”. |
| 0:54–1:00 | غدًا: اختبار الكتاب. | Tomorrow: the book quiz. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | My journey «رحلتي» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | My journey | trophy icon «شهاداتي» (app bar) | click | name: شهاداتي | 2.0 s |  |
| 3 | 0:09 | Certificates «شهاداتي» | line «حصلت على 1 من … شهادة» | hover | text: حصلت على | 4.0 s |  |
| 4 | 0:13.5 | Certificates | list | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 4.0 s | Pass slowly over the section titles down to «الأجزاء». |
| 5 | 0:18 | Certificates | section «الأجزاء» | hover | text: الأجزاء | 4.0 s |  |
| 6 | 0:23 | Certificates | locked chip «29» in «الأجزاء» | hover | text: 29 | 7.0 s | Tooltip «شهادة إتمام حفظ الجزء 29». If «29» also matches a surah chip, use the one under «الأجزاء». |
| 7 | 0:31 | Certificates | locked chip «29» | click | text: 29 | 7.0 s | Snackbar «🔒 أكمل "إتمام حفظ الجزء 29" لتفتح هذه الشهادة». |
| 8 | 0:38.5 | Certificates | list | scroll {'direction': 'down', 'clicks': 8} | fraction: [0.5, 0.6] | 1.5 s | Until chip «114» (end of «السور») is visible. |
| 9 | 0:40.5 | Certificates | green chip «114» | click | text: 114 | 6.0 s | Celebration overlay with the certificate card (earned date, PR #15). |
| 10 | 0:47 | Celebration overlay | button «مشاركة الشهادة» | hover | text: مشاركة الشهادة | 3.0 s |  |
| 11 | 0:50.5 | Celebration overlay | button «إغلاق» | click | text: إغلاق | 3.0 s |  |
| 12 | 0:54 | Certificates | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل الشهادات من اليوم الأول | Every certificate from day one | ሁሉም ሰርተፍኬቶች ከመጀመሪያው ቀን |
| 0:06–0:13 | الكأس ← «شهاداتي» • العدد | Trophy → My Certificates • the count | ዋንጫ → ሰርተፍኬቶቼ • ብዛት |
| 0:13–0:23 | تسعة أقسام | Nine sections | ዘጠኝ ክፍሎች |
| 0:23–0:31 | مقفلة رمادية • مرّر لترى الاسم | Locked is grey • hover for the name | የተቆለፈ ግራጫ • ስሙን ለማየት ያንዣብቡ |
| 0:31–0:39 | اضغط المقفلة: ما الذي تكمله | Click a locked one: what to complete | የተቆለፈውን ይጫኑ፦ ምን ማጠናቀቅ |
| 0:39–0:47 | الخضراء تعيد الاحتفال | Green ones replay the celebration | አረንጓዴዎቹ ደስታውን ይደግማሉ |
| 0:47–0:54 | «مشاركة الشهادة» • «إغلاق» | “Share Certificate” • “Close” | «ሰርተፍኬቱን አጋራ» • «ዝጋ» |
| 0:54–1:00 | غدًا: اختبار الكتاب | Tomorrow: the book quiz | ነገ፦ የመጽሐፍ ፈተና |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P2 (High): a reopened certificate showed today's date — fixed in PR #15 (merged).
- HFZ-P4 (Medium): the share button can stay on «جارٍ التجهيز...» if sharing fails on Windows.
- HFZ-P13 (Medium): certificate titles are Arabic only in other UI languages.

## Windows vs Android

Tooltips show on mouse hover on Windows and on long-press on Android. Sharing: Windows share dialog vs phone share sheet.

## Changed from the syllabus after checking the code

- Opened from the trophy in «رحلتي»'s app bar (the menu item is «الشهادات»).
- The locked snackbar uses straight quotes: «🔒 أكمل "…" لتفتح هذه الشهادة».
- Friday check: surah and juzʼ certificates depend on the page record that draft PR #25 joins with «الحفظ»; re-check that chip «114» is still earned on the test profile after #25 merges.

Code: lib/screens/certificates_screen.dart (ct_title, ct_count, sections ct_full_quran, ct_arbain, ct_hadith_batches, ct_adhkar_streak, index_tab_juz, index_tab_surahs, ct_arabic, ct_audio_notes, ql_domain_tajweed; _onTap → showCelebration or ct_locked; _MilestoneChip Tooltip(message: title), label = referenceId for surah/juz); lib/repositories/milestone_repository.dart (titles «شهادة إتمام حفظ الجزء N»); journey_screen.dart (app bar tooltip my_certificates_label); lib/widgets/celebration_overlay.dart (share_certificate_action, onboarding_close).
