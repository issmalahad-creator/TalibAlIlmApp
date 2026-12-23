# Day 237 · STR-25 · حالة الإشعارات وإشعار تجريبي / Notifications: status and test

Amharic title: የማሳወቂያ ሁኔታና የሙከራ ማሳወቂያ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Android phone, not the Lenovo.

## Hook

- **Arabic:** هل تصلك التذكيرات فعلًا؟ صفحة الإشعارات تخبرك، وتجرّبها لك.
- **English:** Do your reminders really arrive? The notifications page tells you, and tests it for you.
- **Amharic (needs native check):** ማስታወሻዎችዎ በእርግጥ ይደርሳሉ? የማሳወቂያዎች ገጽ ይነግርዎታል፣ ይሞክርልዎታልም።

## Before recording

- Record on the Android phone, not the Lenovo. Arabic UI, Mushaf home. Steps below are phone taps: find by text, or by screen fraction where noted. Use the phone's screen recorder and crop to the app.
- Notifications allowed for the app, prayer alerts on («تنبيه أوقات الصلاة»), but the Android «Alarms & reminders» (المنبهات والتذكيرات) permission for Talib al-Ilm turned OFF in phone settings, so the status card shows the orange row «تنبيهات الصلاة قد تتأخر بضع دقائق» with «إصلاح».
- Clear old notifications from the shade before recording.
- Afterwards: leave «Alarms & reminders» on (day 241 needs it).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | هل تصلك التذكيرات فعلًا؟ صفحة «الإشعارات» تخبرك، وتجرّبها لك. | Do your reminders really arrive? The Notifications page tells you, and tests it for you. |
| 0:07–0:14 | افتح «كل الأقسام»، واكتب «التنبيهات»، ثم اضغط «إعدادات التنبيهات». | Open All sections, type 'notifications', then tap Notification settings. |
| 0:14–0:23 | في الأعلى بطاقة الحالة: «الإشعارات مسموحة»، أو متوقفة ومعها زر «إصلاح» يطلب الإذن. | At the top is the status card: notifications allowed, or off with a Fix button that asks for permission. |
| 0:23–0:34 | وتحتها سطر تنبيهات الصلاة. إن قرأت «قد تتأخر بضع دقائق» فاضغط «إصلاح»، ثم «افتح الإعدادات». | Below it is the prayer-alert row. If it says they may be a few minutes late, tap Fix, then Open settings. |
| 0:34–0:42 | فعّل مفتاح «المنبهات والتذكيرات» في أندرويد، ثم ارجع: يصبح السطر «في وقتها بالضبط». | Turn on Android's Alarms & reminders switch and come back: the row now says exactly on time. |
| 0:42–0:51 | الآن اضغط «أرسل إشعارًا تجريبيًا»، وانظر في شريط الإشعارات: «هكذا ستصلك التذكيرات». | Now tap Send a test notification and look in the notification bar: 'This is how reminders will reach you'. |
| 0:51–0:57 | وإن لم يصل شيء، فأيقونة «تشخيص الإشعارات» أعلى الصفحة تبحث عن السبب. | If nothing arrives, the Notification Diagnostics icon at the top looks for the reason. |
| 0:57–1:02 | غدًا: تنبيه الصلاة والأذان وساعات الهدوء. | Tomorrow: prayer alerts, the adhan and quiet hours. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), phone | (hold) | wait |  | 7.0 s |  |
| 2 | 0:07 | Mushaf (home), phone | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:08 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم | 0.5 s |  |
| 4 | 0:09 | Side menu | search box | type `التنبيهات` | focused:  | 1.0 s |  |
| 5 | 0:10 | Side menu › search | result «إعدادات التنبيهات» | click | text: إعدادات التنبيهات | 2.0 s |  |
| 6 | 0:14 | Notifications «الإشعارات» | status card «الإشعارات مسموحة» | wait_for | text: الإشعارات مسموحة | 8.0 s |  |
| 7 | 0:23 | Notifications | orange row «تنبيهات الصلاة قد تتأخر بضع دقائق» | wait_for | text: تنبيهات الصلاة قد تتأخر بضع دقائق | 3.0 s |  |
| 8 | 0:26 | Notifications | «إصلاح» on that row | click | text: إصلاح | 2.5 s | Sheet «لتصل تنبيهات الصلاة في وقتها بالضبط» opens. |
| 9 | 0:29 | Sheet «لتصل تنبيهات الصلاة في وقتها بالضبط» | «افتح الإعدادات» | click | text: افتح الإعدادات | 4.5 s | Android's «Alarms & reminders» screen opens. |
| 10 | 0:34 | Android settings «المنبهات والتذكيرات» | permission switch | click | text: المنبهات والتذكيرات | 2.5 s | The switch's wording depends on the Android version; tap the switch itself by hand if the text isn't found. |
| 11 | 0:37 | Android settings | system back | key `Back` |  | 2.0 s |  |
| 12 | 0:39 | Notifications | row «تنبيهات الصلاة في وقتها بالضبط» | wait_for | text: تنبيهات الصلاة في وقتها بالضبط | 3.0 s |  |
| 13 | 0:42 | Notifications | «أرسل إشعارًا تجريبيًا» | click | text: أرسل إشعارًا تجريبيًا | 2.5 s | SnackBar «أُرسل — انظر في شريط الإشعارات». |
| 14 | 0:45 | Phone status bar | notification shade: one-finger drag down from the top edge | drag {'to_fraction': [0.5, 0.6], 'seconds': 0.8} | fraction: [0.5, 0.01] | 4.5 s | The test notification «هكذا ستصلك التذكيرات ✓» shows in the shade. |
| 15 | 0:50 | Notification shade | system back | key `Back` |  | 1.0 s |  |
| 16 | 0:51 | Notifications | app-bar icon «تشخيص الإشعارات» (shield with a tick) | long_press 1.0 | name: تشخيص الإشعارات | 5.0 s | A long press shows its tooltip; don't open it (that is day 241). |
| 17 | 0:57 | Notifications | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | هل تصلك التذكيرات؟ | Do your reminders arrive? | ማስታወሻዎችዎ ይደርሳሉ? |
| 0:07–0:14 | «إعدادات التنبيهات» | Notification settings | «የማሳወቂያ ቅንብሮች» |
| 0:14–0:23 | «الإشعارات مسموحة» أو «إصلاح» | Allowed, or Fix | «ማሳወቂያዎች ተፈቅደዋል» ወይም «አስተካክል» |
| 0:23–0:34 | تنبيه الصلاة قد يتأخر ← «إصلاح» | Prayer alerts may be late → Fix | የጸሎት ማንቂያ ሊዘገይ ይችላል → «አስተካክል» |
| 0:34–0:42 | «المنبهات والتذكيرات» ← في وقتها بالضبط | Alarms & reminders → exactly on time | «ማንቂያዎችና ማስታወሻዎች» → በትክክለኛ ሰዓቱ |
| 0:42–0:51 | «أرسل إشعارًا تجريبيًا» | Send a test notification | «የሙከራ ማሳወቂያ ላክ» |
| 0:51–0:57 | «تشخيص الإشعارات» يبحث عن السبب | Diagnostics finds the reason | «የማሳወቂያ ምርመራ» ምክንያቱን ይፈልጋል |
| 0:57–1:02 | غدًا: الصلاة والأذان والهدوء | Tomorrow: prayer, adhan, quiet hours | ነገ፦ ጸሎት፣ አዛንና የፀጥታ ሰዓቶች |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P1 (High): notifications never started on Windows while the UI kept asking — fixed on master f337aeb (Windows toasts with WindowsInitializationSettings).
- STR-P19 (Low): «Phone» wording on Windows (the denied hint says phone settings).

## Windows vs Android

Windows now shows real toasts: the card reads allowed, the exact row always reads on time (no permission there), and the test toast appears at the screen corner, outside the recorded window; filmed on the phone for the «إصلاح» flow and the shade.

## Changed from the syllabus after checking the code

- Syllabus said the Windows status always reads off; master now initialises Windows notifications, so that is no longer true.
- «إصلاح» is shown on the exact-alarm row by staging «Alarms & reminders» off (the notifications row has no «إصلاح» when allowed).
- The diagnostics icon is only pointed at with a long press (tooltip), not opened.
- Friday check: STR-P19 «phone» wording and the Windows behaviour of this card, in case notification fixes land.

Code: lib/screens/notification_settings_screen.dart (_PermissionStatusCard: notif_status_on/off, notif_exact_on/off, notif_fix_action, notif_test_action; _sendTest → notif_test_sent; app-bar notification_diagnostics_tooltip); lib/widgets/notification_permission_sheet.dart (_ensureExactAlarms: notif_exact_title, notif_exact_open); lib/services/notification_service.dart (showTestNotification n_test_title/n_test_body, _windowsInit, isDesktop → permission true); lib/services/app_feature_registry.dart feat_notification_settings.
