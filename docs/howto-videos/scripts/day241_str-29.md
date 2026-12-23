# Day 241 · STR-29 · تشخيص الإشعارات / Notification diagnostics

Amharic title: የማሳወቂያ ምርመራ (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Android phone, not the Lenovo.

## Hook

- **Arabic:** تذكير لم يصل؟ صفحة تشخيص الإشعارات تريك السبب.
- **English:** A reminder didn't arrive? The diagnostics page shows you why.
- **Amharic (needs native check):** ማስታወሻ አልደረሰም? የማሳወቂያ ምርመራ ገጹ ምክንያቱን ያሳይዎታል።

## Before recording

- Record on the Android phone, not the Lenovo. Arabic UI, Mushaf home. Steps below are phone taps: find by text, or by screen fraction where noted. Use the phone's screen recorder and crop to the app.
- Notifications and «Alarms & reminders» allowed (as left by day 237); prayer alerts and morning/evening adhkar on, so the list has entries.
- Location allowed and fetched once: open «أوقات الصلاة» before recording so the location row reads «موقع GPS حقيقي».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تذكير لم يصل؟ صفحة «تشخيص الإشعارات» تريك السبب. | A reminder didn't arrive? The Notification Diagnostics page shows you why. |
| 0:06–0:14 | افتح «إعدادات التنبيهات»، واضغط الأيقونة أعلى الصفحة: «تشخيص الإشعارات». | Open Notification settings and tap the icon at the top: Notification Diagnostics. |
| 0:14–0:23 | السطر الأول «إذن الإشعارات»: «ممنوح»، أو غير ممنوح ويحتاج تفعيلًا من إعدادات النظام. | First, Notification Permission: granted, or not granted and needing to be turned on in system settings. |
| 0:23–0:31 | والثاني «الجدولة الدقيقة»: بدونها قد يتأخر تنبيه الصلاة بضع دقائق بسبب توفير البطارية. | Second, Exact Scheduling: without it prayer alerts may be a few minutes late because of battery saving. |
| 0:31–0:39 | ثم «الموقع»: GPS حقيقي أو موقع يدوي. وبلا موقع تُحسب الأوقات بساعات ثابتة. | Then Location: real GPS or a manual one. With no location, times use fixed hours. |
| 0:39–0:49 | وتحتها «الإشعارات المجدولة الآن» مع عددها: لكل تذكير عنوانه ونصّه ورقمه. | Below is Currently Scheduled Notifications with its count: each reminder's title, text and number. |
| 0:49–0:54 | اسحب الصفحة إلى الأسفل لتحديثها. | Pull the page down to refresh it. |
| 0:54–0:58 | غدًا: النسخة الاحتياطية. | Tomorrow: backup and restore. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), phone | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home), phone | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم | 0.5 s |  |
| 4 | 0:08 | Side menu | search box | type `التنبيهات` | focused:  | 1.0 s |  |
| 5 | 0:09 | Side menu › search | result «إعدادات التنبيهات» | click | text: إعدادات التنبيهات | 2.0 s |  |
| 6 | 0:11 | Notifications «الإشعارات» | app-bar icon «تشخيص الإشعارات» | click | name: تشخيص الإشعارات | 3.0 s |  |
| 7 | 0:14 | Diagnostics «تشخيص الإشعارات» | tile «إذن الإشعارات» — «ممنوح» | wait_for | text: إذن الإشعارات | 9.0 s |  |
| 8 | 0:23 | Diagnostics | tile «الجدولة الدقيقة (لتنبيه الصلاة)» | wait_for | text: الجدولة الدقيقة | 8.0 s |  |
| 9 | 0:31 | Diagnostics | card «الموقع» — «موقع GPS حقيقي (…)» | wait_for | text: الموقع | 8.0 s |  |
| 10 | 0:39 | Diagnostics | page: one-finger drag up (scroll down) | drag {'to_fraction': [0.5, 0.4], 'seconds': 0.8} | fraction: [0.5, 0.8] | 2.0 s |  |
| 11 | 0:41 | Diagnostics | heading «الإشعارات المجدولة الآن (n)» and the rows (title, text, #id) | wait_for | text: الإشعارات المجدولة الآن | 6.0 s |  |
| 12 | 0:47 | Diagnostics | page: drag down back to the top | drag {'to_fraction': [0.5, 0.8], 'seconds': 0.8} | fraction: [0.5, 0.4] | 2.0 s |  |
| 13 | 0:49 | Diagnostics | page: pull down from the top to refresh | drag {'to_fraction': [0.5, 0.65], 'seconds': 0.9} | fraction: [0.5, 0.25] | 5.0 s | The refresh spinner shows, then the same rows reload. |
| 14 | 0:54 | Diagnostics | (hold) | wait |  | 4.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | تذكير لم يصل؟ | A reminder didn't arrive? | ማስታወሻ አልደረሰም? |
| 0:06–0:14 | أيقونة «تشخيص الإشعارات» | The diagnostics icon | የ«ማሳወቂያ ምርመራ» ምልክት |
| 0:14–0:23 | «إذن الإشعارات»: «ممنوح» | Notification Permission: Granted | «የማሳወቂያ ፈቃድ»፦ «ተሰጥቷል» |
| 0:23–0:31 | «الجدولة الدقيقة» لتنبيه الصلاة | Exact Scheduling for prayer alerts | ለጸሎት ማንቂያ «ትክክለኛ መርሐ ግብር» |
| 0:31–0:39 | «الموقع»: GPS أو يدوي | Location: GPS or manual | «አካባቢ»፦ GPS ወይም በእጅ |
| 0:39–0:49 | «الإشعارات المجدولة الآن» | Currently Scheduled Notifications | «አሁን የታቀዱ ማሳወቂያዎች» |
| 0:49–0:54 | اسحب للتحديث | Pull to refresh | ለማደስ ይጎትቱ |
| 0:54–0:58 | غدًا: النسخة الاحتياطية | Tomorrow: backup | ነገ፦ ምትኬ |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P8 (Medium): pull-to-refresh is impossible with a mouse on Windows (no mouse drag scroll behaviour).

## Windows vs Android

On Windows both permission rows read granted, the location is usually manual or none, and the list now fills (master schedules Windows toasts) but can't be pulled to refresh with a mouse (STR-P8); filmed on the phone.

## Changed from the syllabus after checking the code

- Syllabus said the Windows list stays empty; with master's Windows notifications it lists the queued reminders too.
- Exact titles: «إذن الإشعارات», «الجدولة الدقيقة (لتنبيه الصلاة)», «الموقع», «الإشعارات المجدولة الآن (n)».
- Friday check: STR-P8/STR-P24 — if mouse drag or a refresh icon is added, this day can be filmed on Windows.

Code: lib/screens/notification_diagnostics_screen.dart (_statusTile notification_permission_title/permission_granted_label/notification_permission_denied_text, exact_alarm_scheduling_title/granted/denied, location_label + real_gps_location_text/manual_location_text/no_location_available_text, scheduled_notifications_count_title, RefreshIndicator onRefresh _load); lib/services/notification_service.dart pendingNotifications.
