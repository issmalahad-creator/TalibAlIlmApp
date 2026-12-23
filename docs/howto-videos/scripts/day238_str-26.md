# Day 238 · STR-26 · تنبيه الصلاة والأذان وساعات الهدوء / Prayer alerts, adhan and quiet hours

Amharic title: የጸሎት ማንቂያ፣ አዛንና የፀጥታ ሰዓቶች (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تنبيه لكل صلاة، بصوت الأذان إن شئت، مع ساعات هدوء لا يزعجك فيها شيء.
- **English:** An alert for every prayer, with the adhan if you like, and quiet hours when nothing disturbs you.
- **Amharic (needs native check):** ለእያንዳንዱ ጸሎት ማንቂያ፣ ከፈለጉ በአዛን ድምፅ፣ ምንም የማይረብሽዎት የፀጥታ ሰዓቶችም።

## Before recording

- Start layout back to the Mushaf (default): app opens on the Mushaf home, Arabic, toolbar showing. Sections open from «كل الأقسام» → search box, the standard way.
- In «إعدادات التنبيهات»: «تنبيه أوقات الصلاة» on, «صوت الأذان» off, «ساعات الهدوء» off with its window at 22:00–6:00 (the default).
- Speakers on and system audio recorded: the adhan preview plays for about five seconds.
- Afterwards: «صوت الأذان» off, quiet hours set back to 22–6 (button → 10:00 م, then 6:00 ص) and switched off.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تنبيه لكل صلاة، بصوت الأذان إن شئت، مع ساعات هدوء لا يزعجك فيها شيء. | An alert for every prayer, with the adhan if you like, and quiet hours when nothing disturbs you. |
| 0:06–0:12 | افتح «إعدادات التنبيهات»، وانظر إلى البطاقة الثانية. | Open Notification settings and look at the second card. |
| 0:12–0:20 | «تنبيه أوقات الصلاة»: الأوقات الخمسة محسوبة من موقعك. أوقفه، ثم شغّله من جديد. | Prayer Time Alerts: all five times, from your location. Turn it off, then on again. |
| 0:20–0:29 | فعّل «صوت الأذان» ليكون الأذان صوت التنبيه، وهو تسجيل حر الحقوق يعمل بلا إنترنت. | Turn on Adhan Sound so the alert plays the adhan, a royalty-free recording that works offline. |
| 0:29–0:37 | اضغط «تجربة صوت الأذان» لتسمعه الآن، ثم «إيقاف». | Tap Preview Adhan Sound to hear it now, then Stop. |
| 0:37–0:45 | والآن فعّل «ساعات الهدوء»: لا يُجدوَل فيها تذكير قابل للتحريك، بل يُؤخَّر إلى نهايتها. | Now turn on Quiet Hours: no movable reminder is scheduled inside them; it waits until they end. |
| 0:45–0:55 | اضغط زر «من الساعة 22:00 إلى 6:00»، واختر ساعة البداية، ثم ساعة النهاية. | Tap the 'From 22:00 to 6:00' button, pick the start hour, then the end hour. |
| 0:55–1:00 | يتغيّر الزر إلى الفترة الجديدة فورًا. | The button shows the new window at once. |
| 1:00–1:04 | غدًا: التذكيرات التشجيعية. | Tomorrow: encouragement reminders. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:05 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:06 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم | 0.5 s |  |
| 4 | 0:07 | Side menu | search box | type `التنبيهات` | focused:  | 1.0 s |  |
| 5 | 0:08 | Side menu › search | result «إعدادات التنبيهات» | click | text: إعدادات التنبيهات | 2.0 s |  |
| 6 | 0:10 | Notifications «الإشعارات» | second card «تنبيه أوقات الصلاة» | hover | text: تنبيه أوقات الصلاة | 2.0 s |  |
| 7 | 0:12 | Notifications | switch «تنبيه أوقات الصلاة» (off) | click | text: تنبيه أوقات الصلاة | 3.0 s | The adhan rows fold away. |
| 8 | 0:15 | Notifications | switch «تنبيه أوقات الصلاة» (on) | click | text: تنبيه أوقات الصلاة | 5.0 s | «صوت الأذان» and the preview button come back. |
| 9 | 0:20 | Notifications | switch «صوت الأذان» | click | text: صوت الأذان | 9.0 s | Text match: the switch title «صوت الأذان», not the button «تجربة صوت الأذان» under it. |
| 10 | 0:29 | Notifications | button «تجربة صوت الأذان» | click | text: تجربة صوت الأذان | 5.0 s | Adhan plays; the button turns into «إيقاف». |
| 11 | 0:34 | Notifications | button «إيقاف» | click | text: إيقاف | 3.0 s |  |
| 12 | 0:37 | Notifications | switch «ساعات الهدوء» | click | text: ساعات الهدوء | 8.0 s | The window button appears under it. |
| 13 | 0:45 | Notifications | button «من الساعة 22:00 إلى 6:00» | click | text: من الساعة 22:00 | 2.5 s | Dialog «بداية وقت الهدوء» opens (22 highlighted). |
| 14 | 0:48 | Dialog «بداية وقت الهدوء» | hour cell 23 («11:00 م») | click | text: 11:00 م | 3.0 s | Hour cells are formatted by Flutter's Arabic locale (likely «11:00 م» / «5:00 ص»); if the text isn't found, try Arabic-Indic digits («١١:٠٠ م») or pick the cell from the screenshot: 4 columns, 0–23 from the top right. Next dialog: «نهاية وقت الهدوء». |
| 15 | 0:51 | Dialog «نهاية وقت الهدوء» | hour cell 5 («5:00 ص») | click | text: 5:00 ص | 4.0 s | Hour cells are formatted by Flutter's Arabic locale (likely «11:00 م» / «5:00 ص»); if the text isn't found, try Arabic-Indic digits («١١:٠٠ م») or pick the cell from the screenshot: 4 columns, 0–23 from the top right. |
| 16 | 0:55 | Notifications | button now «من الساعة 23:00 إلى 5:00» | wait_for | text: من الساعة 23:00 | 5.0 s |  |
| 17 | 1:00 | Notifications | (hold) | wait |  | 4.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | تنبيه الصلاة • الأذان • الهدوء | Prayer alerts • adhan • quiet hours | የጸሎት ማንቂያ • አዛን • ፀጥታ |
| 0:06–0:12 | «إعدادات التنبيهات» | Notification settings | «የማሳወቂያ ቅንብሮች» |
| 0:12–0:20 | «تنبيه أوقات الصلاة» | Prayer Time Alerts | «የጸሎት ሰዓት ማንቂያ» |
| 0:20–0:29 | «صوت الأذان» • بلا إنترنت | Adhan Sound • works offline | «የአዛን ድምፅ» • ያለ ኢንተርኔት |
| 0:29–0:37 | «تجربة صوت الأذان» ← «إيقاف» | Preview → Stop | «የአዛን ድምፅ ይሞክሩ» → «አቁም» |
| 0:37–0:45 | «ساعات الهدوء» | Quiet Hours | «የፀጥታ ሰዓቶች» |
| 0:45–0:55 | ساعة البداية ← ساعة النهاية | Start hour → end hour | የመጀመሪያ ሰዓት → የመጨረሻ ሰዓት |
| 0:55–1:00 | الفترة الجديدة على الزر | The new window on the button | አዲሱ ጊዜ በቁልፉ ላይ |
| 1:00–1:04 | غدًا: التذكيرات التشجيعية | Tomorrow: encouragement reminders | ነገ፦ የማበረታቻ ማስታወሻዎች |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P1 (High): on Windows prayer alerts never fired — fixed on master f337aeb (Windows toasts).

## Windows vs Android

The adhan preview plays on both (the Windows audio error is fixed by merged PR #26's MP3 preview); scheduled prayer alerts now fire on both, on Windows as toasts.

## Changed from the syllabus after checking the code

- PR #26 (merged): the preview uses an MP3, so «تجربة صوت الأذان» plays on Windows and a failed play shows «تعذّر تشغيل صوت الأذان على هذا الجهاز».
- The two hour pickers are titled «بداية وقت الهدوء» and «نهاية وقت الهدوء» (quiet_hours_from/to), not «اختر الساعة».
- Quiet hours push movable reminders to the window's end (QuietHoursPrefs), said in the narration.

Code: lib/screens/notification_settings_screen.dart (prayer_notification_title/subtitle, adhan_sound_title/subtitle, _playTestAdhan test_adhan_sound_action ↔ stop_action, quiet_hours_title/subtitle, _pickQuietWindow from_hour_prefix/to_hour_prefix); lib/widgets/hour_picker.dart (showHourPicker, 4×6 grid, formatTimeOfDay); lib/services/quiet_hours_prefs.dart (default 22–6, push to end hour).
