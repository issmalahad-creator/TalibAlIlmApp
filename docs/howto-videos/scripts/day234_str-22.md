# Day 234 · STR-22 · الملف الشخصي / Profile: your details and photo

Amharic title: መገለጫ፦ ዝርዝሮችዎና ፎቶዎ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اسمك وصورتك يظهران في التحية وعلى شهاداتك. هكذا تضبطهما.
- **English:** Your name and photo appear in the greeting and on your certificates. Here's how to set them.
- **Amharic (needs native check):** ስምዎና ፎቶዎ በሰላምታውና በምስክር ወረቀቶችዎ ላይ ይታያሉ። እንዲህ ያዘጋጇቸው።

## Before recording

- Start layout back to the Mushaf (default): app opens on the Mushaf home, Arabic, toolbar showing. Sections open from «كل الأقسام» → search box, the standard way.
- Profile empty (no name, no photo). Put a small square portrait image at C:\TalibDemo\photo.jpg for the file dialog.
- Use a demo name, not a real person's. Restore your own profile afterwards if needed.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اسمك وصورتك يظهران في التحية وعلى شهاداتك. هكذا تضبطهما. | Your name and photo appear in the greeting and on your certificates. Here's how to set them. |
| 0:06–0:13 | من «كل الأقسام» ابحث عن «ملفي والإعدادات» وافتحه: صفحة «الملف الشخصي». | From All sections, search for Profile & settings and open it: the Profile page. |
| 0:13–0:22 | اضغط «إضافة صورة للشهادات». على ويندوز تُفتح نافذة الملفات، وعلى الهاتف معرض الصور. اختر صورتك. | Tap Add Certificate Photo. On Windows a file window opens; on the phone, the gallery. Choose your photo. |
| 0:22–0:31 | اكتب «الاسم الكامل» و«محل الإقامة». | Type your Full Name and Residence. |
| 0:31–0:40 | من «المسار العلمي» اختر مسارك، مثل: الحديث وعلومه. ثم اكتب «مصدر الدراسة». | From Study Track choose yours, for example Hadith and its sciences. Then type your Study Source. |
| 0:40–0:48 | اضغط «حفظ»: تظهر «تم الحفظ» وتُغلق الصفحة. | Tap Save: Saved appears and the page closes. |
| 0:48–0:55 | ومن الآن تحيّيك الصفحة الرئيسية باسمك، وتُطبع صورتك واسمك على شهاداتك. | From now on Home greets you by name, and your photo and name go on your certificates. |
| 0:55–1:02 | غدًا: التقويم ولغة العناوين وحجم الخط. | Tomorrow: calendar, titles language and font size. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم | 0.5 s |  |
| 4 | 0:08 | Side menu | search box | type `ملفي` | focused:  | 1.5 s |  |
| 5 | 0:10 | Side menu › search | result «ملفي والإعدادات» | click | text: ملفي والإعدادات | 3.0 s | «الملف الشخصي» opens. |
| 6 | 0:13 | Profile «الملف الشخصي» | «إضافة صورة للشهادات» | click | text: إضافة صورة للشهادات | 2.5 s | Windows file dialog opens. |
| 7 | 0:16 | Windows file dialog | file name box | type `C:\TalibDemo\photo.jpg` | focused:  | 1.5 s | The file-name box has focus when the dialog opens. |
| 8 | 0:18 | Windows file dialog | Open | key `Enter` |  | 4.0 s | Photo shows in the circle; the button now reads «تغيير صورة الشهادات». |
| 9 | 0:22 | Profile | field «الاسم الكامل» | click | text: الاسم الكامل | 0.5 s |  |
| 10 | 0:23 | Profile | field «الاسم الكامل» | type `عبد الله أحمد` | focused:  | 3.0 s |  |
| 11 | 0:26 | Profile | field «محل الإقامة» | click | text: محل الإقامة | 0.5 s |  |
| 12 | 0:27 | Profile | field «محل الإقامة» | type `أديس أبابا` | focused:  | 4.0 s |  |
| 13 | 0:31 | Profile | dropdown «المسار العلمي» | click | text: المسار العلمي | 2.0 s |  |
| 14 | 0:33 | Profile › track list | option «الحديث وعلومه» | click | text: الحديث وعلومه | 2.0 s |  |
| 15 | 0:35 | Profile | field «مصدر الدراسة (مثال: الراسخون في العلم)» | click | text: مصدر الدراسة | 0.5 s |  |
| 16 | 0:36 | Profile | field «مصدر الدراسة» | type `الراسخون في العلم` | focused:  | 4.0 s |  |
| 17 | 0:41 | Profile | button «حفظ» | click | text: حفظ | 4.0 s | SnackBar «تم الحفظ»; back on the Mushaf. |
| 18 | 0:48 | Mushaf (home) | (hold) | wait |  | 14.0 s | Optional cut-in from the tabbed Home showing «مرحباً 👋» with the new name, recorded separately. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اسمك وصورتك في التطبيق | Your name and photo in the app | ስምዎና ፎቶዎ በመተግበሪያው |
| 0:06–0:13 | «ملفي والإعدادات» ← «الملف الشخصي» | Profile & settings → Profile | «መገለጫና ቅንብሮች» → «መገለጫ» |
| 0:13–0:22 | «إضافة صورة للشهادات» | Add Certificate Photo | «የምስክር ወረቀት ፎቶ ጨምር» |
| 0:22–0:31 | «الاسم الكامل» • «محل الإقامة» | Full Name • Residence | «ሙሉ ስም» • «መኖሪያ» |
| 0:31–0:40 | «المسار العلمي» • «مصدر الدراسة» | Study Track • Study Source | «የትምህርት መስመር» • «የትምህርት ምንጭ» |
| 0:40–0:48 | «حفظ» ← «تم الحفظ» | Save → Saved | «አስቀምጥ» → «ተቀምጧል» |
| 0:48–0:55 | التحية باسمك • الشهادات | Greeting by name • certificates | በስምዎ ሰላምታ • ምስክር ወረቀቶች |
| 0:55–1:02 | غدًا: التقويم واللغة وحجم الخط | Tomorrow: calendar, language, font size | ነገ፦ የቀን መቁጠሪያ፣ ቋንቋ፣ የፊደል መጠን |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P9 (Low): picking a second, different photo may still show the old one until a restart (same file path, cached image).
- STR-P20 (Low): «حفظ» closes the page, so you can't save and keep editing.

## Windows vs Android

Windows opens the file dialog; Android opens the gallery or file picker.

## Changed from the syllabus after checking the code

- The source field's label is «مصدر الدراسة (مثال: الراسخون في العلم)».
- After «حفظ» the app shows «تم الحفظ» and returns to where you came from (the Mushaf here); the name greeting is on the tabbed Home, shown as an optional cut-in.
- Study tracks come from the app's fixed list (e.g. «القرآن وعلومه», «الحديث وعلومه», «الفقه وأصوله»…).

Code: lib/screens/profile_screen.dart (_pickPhoto FilePicker image, add_certificate_photo/change_certificate_photo, full_name_label, residence_label, study_track_label dropdown, study_source_label, _save saved_confirmation + pop); lib/models/student_profile.dart (studyTracks).
