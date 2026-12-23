# Day 104 · HFZ-9 · الاحتفال بالشهادة ومشاركتها / Earn a certificate: celebration and share

Amharic title: ሰርተፍኬት ማግኘት፦ ደስታና ማጋራት (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** شهادة تقدير تحمل اسمك عند كل إنجاز حقيقي.
- **English:** A certificate with your name for every real milestone.
- **Amharic (needs native check):** ለእያንዳንዱ እውነተኛ ስኬት ስምዎን የያዘ የምስጋና ሰርተፍኬት።

## Before recording

- Test profile, Arabic, Mushaf home. Set a name (and photo if wanted) in «ملفي والإعدادات» so the card shows it.
- Earn one surah certificate before recording (needs PR #25): in «الحفظ» tick «الفلق», «الناس» and «الإخلاص» and choose «حفظ قديم» each time (page 604 joins review only when all three surahs on it are ticked; old hifz is stored as established).
- Certificates are checked when a page is marked or a review is rated, so then open «القرآن» (side menu search «جلسة اليوم» → «تصفّح القرآن») and mark any one page «حفظتها». The celebration may pop up there: close it. Check in «الشهادات» that chip «114» is green before recording.
- Dry run the share once: on Windows the share dialog must open (HFZ-P4). If the button stays on «جارٍ التجهيز...», cut the take after the click.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | شهادة تقدير تحمل اسمك عند كل إنجاز حقيقي. هكذا تبدو. | A certificate with your name for every real milestone. This is how it looks. |
| 0:06–0:14 | تظهر الشهادة وحدها عندما تُتقن سورة أو جزءًا كاملًا، وتستطيع فتحها متى شئت من «الشهادات». | It appears by itself when you master a whole surah or juzʼ, and you can open it any time from Certificates. |
| 0:14–0:22 | افتح «الشهادات» من القائمة، وانزل إلى قسم «السور»، واضغط رقم السورة الأخضر. | Open Certificates from the menu, scroll down to the Surahs section, and click the green surah number. |
| 0:22–0:32 | تُعتم الشاشة ويتطاير الاحتفال. وكلما كبر الإنجاز طال الاحتفال، وأكبره لختم القرآن كاملًا. | The screen dims and confetti flies. The bigger the milestone, the longer the celebration; the biggest is for the whole Quran. |
| 0:32–0:41 | على البطاقة: «شهادة تقدير»، واسمك وصورتك من ملفك، وعنوان الشهادة، والتوقيع، وتاريخ الإنجاز. | On the card: “Certificate of Appreciation”, your name and photo from your profile, the title, the signature and the date earned. |
| 0:41–0:50 | اضغط «مشاركة الشهادة»: يظهر «جارٍ التجهيز...»، ثم نافذة المشاركة بصورة الشهادة. | Click “Share Certificate”: “Preparing...” shows, then the share window opens with the certificate image. |
| 0:50–0:56 | أغلق نافذة المشاركة، ثم اضغط «إغلاق» أو خارج البطاقة. | Close the share window, then click “Close” or outside the card. |
| 0:56–1:00 | غدًا: «مراجعتي»، قائمة واحدة لكل ما يستحق المراجعة. | Tomorrow: My review, one list of everything due. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `الشهادات` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10 | Side menu › search | result «الشهادات» | click | text: الشهادات | 1.5 s | Menu closes and the section opens. |
| 6 | 0:11 | Certificates «شهاداتي» | app bar title | wait_for | text: شهاداتي | 2.0 s |  |
| 7 | 0:14 | Certificates | list | scroll {'direction': 'down', 'clicks': 10} | fraction: [0.5, 0.6] | 2.0 s | Stop when the «السور» chips and chip «114» are on screen. |
| 8 | 0:18 | Certificates | section title «السور» | hover | text: السور | 2.0 s |  |
| 9 | 0:20 | Certificates | green chip «114» (trophy icon) | click | text: 114 | 2.0 s | Celebration opens: confetti, then the dark certificate card. |
| 10 | 0:22 | Celebration overlay | (confetti) | wait |  | 10.0 s |  |
| 11 | 0:32 | Celebration overlay | certificate card | hover | text: شهادة تقدير | 8.0 s |  |
| 12 | 0:41 | Celebration overlay | button «مشاركة الشهادة» | click | text: مشاركة الشهادة | 2.0 s | Label turns «جارٍ التجهيز...». |
| 13 | 0:44 | Windows share dialog | (share dialog opens) | wait |  | 6.0 s | Do not pick a target; just show it. |
| 14 | 0:50 | Windows share dialog | close the share dialog | key `Escape` | focused:  | 2.0 s |  |
| 15 | 0:53 | Celebration overlay | button «إغلاق» | click | text: إغلاق | 1.5 s |  |
| 16 | 0:56 | Certificates | (hold) | wait |  | 4.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | شهادة باسمك لكل إنجاز حقيقي | A certificate in your name for each real milestone | ለእያንዳንዱ እውነተኛ ስኬት በስምዎ ሰርተፍኬት |
| 0:06–0:14 | تظهر عند إتقان سورة أو جزء | Appears when you master a surah or juzʼ | ሱራ ወይም ጁዝእ ሲያጠናቅቁ ይታያል |
| 0:14–0:22 | «الشهادات» ← «السور» ← الرقم الأخضر | Certificates → Surahs → green number | ሰርተፍኬቶች → ሱራዎች → አረንጓዴ ቁጥር |
| 0:22–0:32 | احتفال أطول للإنجاز الأكبر | Bigger milestone, longer celebration | ትልቅ ስኬት፣ ረጅም ደስታ |
| 0:32–0:41 | اسمك • العنوان • التوقيع • التاريخ | Your name • title • signature • date | ስምዎ • ርዕስ • ፊርማ • ቀን |
| 0:41–0:50 | «مشاركة الشهادة» ← صورة PNG | “Share Certificate” → a PNG image | «ሰርተፍኬቱን አጋራ» → የPNG ምስል |
| 0:50–0:56 | «إغلاق» أو اضغط خارجها | “Close” or click outside | «ዝጋ» ወይም ከውጭ ይጫኑ |
| 0:56–1:00 | غدًا: «مراجعتي» | Tomorrow: My review | ነገ፦ «የእኔ ክለሳ» |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P2 (High): a reopened certificate printed today's date — fixed in draft PR #15 (shows the earned date).
- HFZ-P4 (Medium): the share button can stay stuck on «جارٍ التجهيز...» if the Windows share fails.
- HFZ-P5 (Medium): the certificate can only be shared, never saved to a file.
- HFZ-P18 (Low): the celebration after «حفظتها» can never fire for a newly marked page (certificates need mastered pages).
- HFZ-P1 (High): ticks in «الحفظ» never reached certificates — fixed in draft PR #25 (ticked surahs can be added as old hifz).

## Windows vs Android

Android opens the phone share sheet; Windows opens the Windows share dialog. Neither offers save-to-file.

## Changed from the syllabus after checking the code

- Filmed by reopening an earned certificate in «الشهادات», as the syllabus suggests; the earned date shows thanks to draft PR #15.
- Test data uses PR #25: ticking a surah in «الحفظ» and choosing «حفظ قديم» stores its pages as established, which is what a surah certificate needs.

Code: lib/widgets/celebration_overlay.dart (showCelebration, _share, labels share_certificate_action / preparing_share_message / onboarding_close / celebration_progress_message); lib/widgets/certificate_card.dart (certificate_of_appreciation_title, certificate_awarded_to_label, default_user_name, signature_label, app_signature_name, date_label); lib/screens/certificates_screen.dart (_onTap, chip label = surah number); lib/repositories/milestone_repository.dart (titles, checkQuranMilestones: established or station ≥ 6); pr_ui_changes.txt #15, #25.
