# Day 133 · WSH-13 · تذكير يومي بذكر / A daily reminder for a dhikr

Amharic title: ለዚክር የዕለት ማስታወሻ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اختر أي باب من الأذكار، والتطبيق يذكّرك به كل يوم في ساعتك.
- **English:** Pick any adhkar chapter, and the app reminds you of it every day at your hour.
- **Amharic (needs native check):** ማንኛውንም የአዝካር ምዕራፍ ይምረጡ፤ መተግበሪያው በየቀኑ በሰዓትዎ ያስታውስዎታል።

## Before recording

- Arabic UI, Mushaf home. Open «الأذكار» from the menu search («الأذكار»); the screen's own title reads «حصن المسلم» (WSH-P16).
- Start on «حصن المسلم». No custom reminder yet for «أذكار النوم» (check «إعدادات التنبيهات» → «أذكار مخصّصة»; delete it there with the bin icon if one is left from a dry run).
- On Windows (master f337aeb) notifications are set up, so no permission sheet appears; on a phone that hasn't allowed notifications, the sheet «هل نذكّرك في الوقت المناسب؟» comes first.
- The hour grid's labels follow the system clock format; the steps click the cell by position (8 PM = bottom row, right-hand cell). Confirm in a dry run.
- Afterwards: remove the reminder again in «إعدادات التنبيهات» if you don't want it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | اختر أي باب من الأذكار، والتطبيق يذكّرك به كل يوم في ساعتك. | Pick any adhkar chapter, and the app reminds you of it every day at your hour. |
| 0:07–0:14 | افتح «أذكار النوم»، واضغط أعلى الصفحة ليظهر الشريط، ثم اضغط الجرس في طرفه. | Open the adhkar for sleep, tap the top of the page to show the bar, then tap the bell at its end. |
| 0:14–0:22 | تظهر نافذة «اختر الساعة» فيها أربع وعشرون ساعة. اضغط الساعة الثامنة مساءً. | A “Pick the hour” window opens with twenty-four hours. Tap eight in the evening. |
| 0:22–0:31 | على الهاتف، إن لم تكن سمحت بالإشعارات من قبل، يسألك التطبيق أولًا: «هل نذكّرك في الوقت المناسب؟». اختر «السماح بالتذكيرات». | On the phone, if you haven't allowed notifications before, the app asks first: “Shall we remind you on time?”. Choose “Allow reminders”. |
| 0:31–0:38 | ثم يظهر سطر التأكيد: «تم إضافة تذكير يومي الساعة 20:00». | Then the confirmation shows: “Daily reminder added at 20:00”. |
| 0:38–0:47 | كل تذكيراتك تجدها في «إعدادات التنبيهات» تحت «أذكار مخصّصة»، مع ساعته وزر الحذف. | All your reminders are in Notification settings under “Custom adhkar”, with the hour and a delete button. |
| 0:47–0:54 | ومن هناك تضيف تذكيرًا آخر بزر «أضف ذكرًا». | From there you can add another with “Add a dhikr”. |
| 0:54–1:00 | غدًا: حفظ الأذكار واختبار نفسك. | Tomorrow: memorising adhkar and testing yourself. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Adhkar «حصن المسلم» | (hold) | wait |  | 6.5 s |  |
| 2 | 0:07 | Adhkar | card «أذكار النوم» | click | text: أذكار النوم | 2.0 s | 15th daily card; scroll 3 clicks first if needed. Text «أذكار النوم» is unique among the cards. |
| 3 | 0:10.5 | Reader «أذكار النوم» | bell icon (left end of the bar) | click | offset_from_top_left_px: [24, 32] | 1.5 s | The bar is still showing (it fades 4 s after the screen opens); if it has faded, click the top strip first. |
| 4 | 0:14 | Dialog «اختر الساعة» | 24-hour grid | wait_for | text: اختر الساعة | 4.0 s | 8 AM cell is highlighted (the default). |
| 5 | 0:19 | Dialog «اختر الساعة» | cell 20:00 / 8 PM (bottom row, right-hand cell) | click | fraction: [0.71, 0.66] | 12.0 s | Grid is 4 per row from the right: 0-3, 4-7 … 20-23. Confirm the position in the dry run. Windows: no sheet, the snackbar appears. Phone only: sheet «هل نذكّرك في الوقت المناسب؟» → «السماح بالتذكيرات» → Android's own dialog. |
| 6 | 0:31 | Reader | snackbar «تم إضافة تذكير يومي الساعة 20:00» | wait_for | text: تم إضافة تذكير يومي | 4.0 s | If the snackbar has already gone, the narration still fits; keep the reader on screen. |
| 7 | 0:35 | Reader | top strip above the dhikr (brings the faded bar back, counts nothing) | click | fraction: [0.5, 0.05] | 0.8 s |  |
| 8 | 0:35.8 | Reader | back arrow (right end of the bar) | click | offset_from_top_right_px: [-32, 32] | 0.8 s |  |
| 9 | 0:36.8 | Adhkar «حصن المسلم» | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 0.8 s |  |
| 10 | 0:38 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 11 | 0:39 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 12 | 0:40 | Side menu › search | search box | type `التنبيهات` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 13 | 0:41 | Side menu › search | result «إعدادات التنبيهات» | click | text: إعدادات التنبيهات | 1.5 s | Menu closes; the notification settings screen «الإشعارات» opens. |
| 14 | 0:42 | Notification settings «الإشعارات» | list | scroll {'direction': 'down', 'clicks': 15} | fraction: [0.5, 0.6] | 2.0 s | Down to «أذكار مخصّصة». |
| 15 | 0:44.5 | Notification settings | row «أذكار النوم … الساعة 20:00» with its bin icon | hover | text: الساعة 20:00 | 3.0 s |  |
| 16 | 0:48 | Notification settings | button «أضف ذكرًا» | hover | text: أضف ذكرًا | 12.0 s | Hover only. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | تذكير يومي بأي باب | A daily reminder for any chapter | ለማንኛውም ምዕራፍ የዕለት ማስታወሻ |
| 0:07–0:14 | «أذكار النوم» ← 🔔 | “Adhkar for sleep” → 🔔 | «የእንቅልፍ አዝካር» → 🔔 |
| 0:14–0:22 | «اختر الساعة»: ٨ مساءً | “Pick the hour”: 8 pm | «ሰዓት ይምረጡ»፦ ምሽት 2 ሰዓት |
| 0:22–0:31 | الهاتف: «السماح بالتذكيرات» مرة واحدة | Phone: “Allow reminders” once | ስልክ፦ «ማስታወሻዎችን ፍቀድ» አንድ ጊዜ |
| 0:31–0:38 | «تم إضافة تذكير يومي الساعة 20:00» | “Daily reminder added at 20:00” | «በ20:00 የዕለት ማስታወሻ ታክሏል» |
| 0:38–0:47 | «إعدادات التنبيهات» ← «أذكار مخصّصة» | “Notification settings” → “Custom adhkar” | «የማሳወቂያ ቅንብሮች» → «ብጁ አዝካር» |
| 0:47–0:54 | «أضف ذكرًا» | “Add a dhikr” | «ዚክር አክል» |
| 0:54–1:00 | غدًا: حفظ الأذكار | Tomorrow: memorising adhkar | ነገ፦ አዝካርን መሸምደድ |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P1 / WSH-P1 (High): notifications never started on Windows — fixed on master (Windows toasts are set up and the permission sheet is skipped there).
- WSH-P20 (Low): the snackbar shows 24-hour time («20:00») while the grid may read 8 PM, and the grid has no Cancel button (press Escape or click outside).
- WSH-P19 (Low): the bell has no tooltip.

## Windows vs Android

Windows: no permission question; the reminder comes as a Windows notification. Android: one permission sheet the first time, then Android's own dialog.

## Changed from the syllabus after checking the code

- Master now sets up Windows notifications, so the permission sheet is skipped on the PC; recorded on Windows (the syllabus said Android only).
- The sheet's button is «السماح بالتذكيرات» (not «السماح»); its line for adhkar reads «لنذكّرك بأذكار الصباح والمساء في وقتها.».
- The list is in «إعدادات التنبيهات» (screen title «الإشعارات») under «أذكار مخصّصة», each row «الساعة H:00» with a bin icon.
- Friday check: on the Lenovo, confirm a reminder set two minutes ahead really pops up as a Windows notification (STR-P1 fix test).

Code: lib/screens/adhkar_category_screen.dart (_addReminder: showHourPicker initialHour 8, ensureNotificationPermission adhkar, adc_reminder_added); lib/widgets/hour_picker.dart (pick_hour_title, 4-column grid); lib/widgets/notification_permission_sheet.dart (notif_perm_title, notif_perm_allow, notif_perm_later); lib/services/notification_service.dart (WindowsInitializationSettings, notificationsEnabled true on desktop); lib/screens/notification_settings_screen.dart (custom_adhkar_section_title, hour_at_label, add_dhikr_reminder_action).
