# Day 242 · STR-30 · النسخة الاحتياطية / Backup and restore

Amharic title: ምትኬና መመለስ (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** حفظك ومراجعتك وملاحظاتك في ملف واحد، تنقله إلى أي جهاز.
- **English:** Your hifz, reviews and notes in one file you can take to any device.
- **Amharic (needs native check):** ሂፍዝዎ፣ ክለሳዎና ማስታወሻዎችዎ በአንድ ፋይል፣ ወደ ማንኛውም መሣሪያ ይወስዱታል።

## Before recording

- Start layout back to the Mushaf (default): app opens on the Mushaf home, Arabic, toolbar showing. Sections open from «كل الأقسام» → search box, the standard way.
- Before recording, on this same profile: tap «احفظ نسخة الآن» once, close the share window, and copy the newest talib-alilm-backup-*.json from %TEMP% to C:\TalibVideo\talib-alilm-backup.json. Restoring it later puts back exactly the same data.
- The card then reads «آخر نسخة: …» (green). The orange «مرّ شهر أو أكثر — احفظ نسخة جديدة.» only appears after 30 days; it is described, not staged.
- The restore restarts the app; nothing to reset afterwards (same data).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | حفظك ومراجعتك وملاحظاتك في ملف واحد، تنقله إلى أي جهاز. | Your hifz, reviews and notes in one file you can take to any device. |
| 0:06–0:12 | افتح «النسخة الاحتياطية» من «كل الأقسام». | Open Backup & restore from All sections. |
| 0:12–0:20 | في الأعلى ما يحويه الملف، وبطاقة «آخر نسخة». وإن مرّ شهر، تنبّهك بلون برتقالي. | At the top: what the file holds, and the Last backup card. After a month it warns you in orange. |
| 0:20–0:29 | اضغط «احفظ نسخة الآن»: تفتح نافذة المشاركة، فأرسل الملف لنفسك أو ضعه في Drive. المهم أن يكون خارج الجهاز. | Tap Back up now: the share window opens; send the file to yourself or put it in Drive. What matters is that it leaves the device. |
| 0:29–0:37 | القرآن والتفاسير والكتب ليست في الملف، فهي تأتي مع التطبيق. | The Quran, tafsir and books are not in the file; they come with the app. |
| 0:37–0:45 | وعلى الجهاز الجديد اضغط «استعادة من ملف»، واختر الملف. | On the new device, tap Restore from a file and choose the file. |
| 0:45–0:54 | يسألك «استعادة هذه النسخة؟» مع تاريخها وما فيها، وينبّهك أنها ستحلّ محل بياناتك الحالية. | It asks 'Restore this backup?' with its date and contents, and warns that it replaces your current data. |
| 0:54–1:01 | اضغط «استعِد»، ثم «أعد التشغيل»: يعود كل شيء كما كان. | Tap Restore, then Restart: everything comes back as it was. |
| 1:01–1:06 | غدًا: التنزيلات والمساحة. | Tomorrow: downloads and storage. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم | 0.5 s |  |
| 4 | 0:08 | Side menu | search box | type `النسخة` | focused:  | 1.0 s |  |
| 5 | 0:09 | Side menu › search | result «النسخة الاحتياطية» | click | text: النسخة الاحتياطية | 2.0 s |  |
| 6 | 0:12 | Backup «النسخة الاحتياطية» | intro text and card «آخر نسخة: …» | hover | text: آخر نسخة | 8.0 s |  |
| 7 | 0:20 | Backup | «احفظ نسخة الآن» | click | text: احفظ نسخة الآن | 6.0 s | The Windows share window opens over the app. |
| 8 | 0:26 | Windows share window | keyboard | key `Escape` |  | 3.0 s | Close it without choosing a target (the file for the restore is already in C:\TalibVideo). |
| 9 | 0:29 | Backup | note «القرآن والتفاسير والكتب ليست في الملف…» | hover | text: القرآن والتفاسير والكتب ليست في الملف | 8.0 s |  |
| 10 | 0:37 | Backup | «استعادة من ملف» | click | text: استعادة من ملف | 2.5 s | Windows' Open dialog; the file-name box has focus. |
| 11 | 0:40 | Windows Open dialog | file-name box | type `C:\TalibVideo\talib-alilm-backup.json` | focused:  | 1.0 s |  |
| 12 | 0:42 | Windows Open dialog | keyboard | key `Enter` |  | 3.0 s |  |
| 13 | 0:45 | Dialog «استعادة هذه النسخة؟» | date, «فيها: …» counts and the orange warning | wait_for | text: استعادة هذه النسخة؟ | 9.0 s |  |
| 14 | 0:54 | Dialog «استعادة هذه النسخة؟» | «استعِد» | click | text: استعِد | 3.0 s | Dialog «تمت الاستعادة. سيُعاد تشغيل التطبيق…». |
| 15 | 0:57 | Dialog «تمت الاستعادة» | «أعد التشغيل» | click | text: أعد التشغيل | 4.0 s | The app restarts on the Mushaf home. |
| 16 | 1:01 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | بياناتك في ملف واحد | Your data in one file | መረጃዎ በአንድ ፋይል |
| 0:06–0:12 | «النسخة الاحتياطية» | Backup & restore | «ምትኬና መመለስ» |
| 0:12–0:20 | «آخر نسخة» • تنبيه بعد شهر | Last backup • warning after a month | «የመጨረሻ ምትኬ» • ከወር በኋላ ማሳሰቢያ |
| 0:20–0:29 | «احفظ نسخة الآن» ← خارج الجهاز | Back up now → off the device | «አሁን ምትኬ ያስቀምጡ» → ከመሣሪያው ውጭ |
| 0:29–0:37 | القرآن والكتب ليست في الملف | Quran and books aren't in the file | ቁርኣንና መጻሕፍት በፋይሉ ውስጥ የሉም |
| 0:37–0:45 | «استعادة من ملف» | Restore from a file | «ከፋይል መልስ» |
| 0:45–0:54 | «استعادة هذه النسخة؟» | Restore this backup? | «ይህን ምትኬ ይመልሱ?» |
| 0:54–1:01 | «استعِد» ← «أعد التشغيل» | Restore → Restart | «መልስ» → «እንደገና አስጀምር» |
| 1:01–1:06 | غدًا: التنزيلات والمساحة | Tomorrow: downloads and storage | ነገ፦ ውርዶችና ማከማቻ |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P7 (Medium): on Windows «احفظ نسخة الآن» goes through the share sheet and the file only sits in the temp folder.
- STR-P19 (Low): backup texts speak of the phone («خارج الهاتف», «في هذا الهاتف») on Windows too.

## Windows vs Android

Saving opens the share sheet on both; on Windows it may not offer saving to a folder (STR-P7). Restore uses the file dialog on both.

## Changed from the syllabus after checking the code

- On Windows the share window is shown and closed; the restore uses a file prepared beforehand from %TEMP% (STR-P7).
- The stale (30-day) warning is described, not staged: a fresh backup is needed for the restore.
- Narration says «خارج الجهاز» rather than the on-screen «خارج الهاتف».
- Friday check: STR-P7/STR-P25 — if a desktop «Save as…» replaces the share window, film the save dialog and drop the %TEMP% copy from prep.

Code: lib/screens/backup_screen.dart (_export: temp file + Share.shareXFiles; _import: FilePicker.pickFiles, backup_restore_q, backup_file_date, backup_file_holds, backup_restore_warn, backup_restore_do, backup_restore_ok, backup_restart → RestartWidget.restartApp; stale ≥ 30 days backup_stale; backup_note_content); lib/services/app_feature_registry.dart feat_backup.
