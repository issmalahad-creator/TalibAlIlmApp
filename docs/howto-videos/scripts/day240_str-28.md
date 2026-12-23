# Day 240 · STR-28 · تذكيرات الأذكار / Adhkar reminders and custom dhikr

Amharic title: የአዝካር ማስታወሻዎች (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أذكار الصباح والمساء والنوم: تذكير في وقتها، أو في الساعة التي تختارها.
- **English:** Morning, evening and sleep adhkar: a reminder at their time, or at the hour you choose.
- **Amharic (needs native check):** የጠዋት፣ የማታና የመኝታ አዝካር፦ በሰዓታቸው፣ ወይም በመረጡት ሰዓት ማስታወሻ።

## Before recording

- Start layout back to the Mushaf (default): app opens on the Mushaf home, Arabic, toolbar showing. Sections open from «كل الأقسام» → search box, the standard way.
- In «إشعارات الأذكار»: «أذكار الصباح» and «أذكار المساء» on with «تلقائي»; «أذكار النوم» off. No custom adhkar reminders in the list.
- Afterwards: «أذكار الصباح» back to «تلقائي» (tap it), «أذكار النوم» on, custom list empty (the video deletes its one entry).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | أذكار الصباح والمساء والنوم: تذكير في وقتها، أو في الساعة التي تختارها. | Morning, evening and sleep adhkar: a reminder at their time, or at the hour you choose. |
| 0:06–0:13 | في «إعدادات التنبيهات» انزل إلى «إشعارات الأذكار». | In Notification settings scroll down to Adhkar Notifications. |
| 0:13–0:21 | لكل ذكر مفتاح. فعّل «أذكار النوم»: يظهر تحته زرّان. | Each one has a switch. Turn on Sleep Adhkar: two buttons appear under it. |
| 0:21–0:30 | «تلقائي» يربطه بوقت الصلاة الفعلي: الصباح مع الفجر، والمساء مع العصر، والنوم مع العشاء. | Automatic ties it to the real prayer time: morning with Fajr, evening with Asr, sleep with Isha. |
| 0:30–0:38 | أو اضغط «تحديد وقت يدويًا» تحت «أذكار الصباح»، واختر ساعة: يصبح «وقت مخصّص». | Or tap Set Time Manually under Morning Adhkar and pick an hour: it becomes a custom time. |
| 0:38–0:48 | وتحت «أذكار مخصّصة» اضغط «أضف ذكرًا»، واختر من «اختر الذكر»، مثل «أذكار الاستيقاظ من النوم»، ثم الساعة. | Under Custom Adhkar tap Add a Dhikr, choose one in the list, such as waking-up adhkar, then the hour. |
| 0:48–0:56 | يظهر في القائمة باسمه وساعته. ولحذفه اضغط أيقونة السلة بجانبه. | It appears in the list with its name and hour. To delete it, tap the bin icon beside it. |
| 0:56–1:02 | انتبه: الحذف فوري، بلا سؤال. | Careful: it is deleted at once, without asking. |
| 1:02–1:06 | غدًا: تشخيص الإشعارات. | Tomorrow: notification diagnostics. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:05 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:06 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم | 0.5 s |  |
| 4 | 0:07 | Side menu | search box | type `التنبيهات` | focused:  | 1.0 s |  |
| 5 | 0:08 | Side menu › search | result «إعدادات التنبيهات» | click | text: إعدادات التنبيهات | 2.0 s |  |
| 6 | 0:10 | Notifications «الإشعارات» | page | scroll {'direction': 'down', 'clicks': 12} | fraction: [0.5, 0.6] | 3.0 s | Stop with the heading «إشعارات الأذكار» near the top. |
| 7 | 0:13 | Notifications › adhkar | switch «أذكار النوم» | click | text: أذكار النوم | 8.0 s | «تلقائي» and «تحديد وقت يدويًا» appear under it. |
| 8 | 0:21 | Notifications › adhkar | hint «الافتراضي: وقت الفجر الفعلي» under «أذكار الصباح» | hover | text: الافتراضي: وقت الفجر الفعلي | 4.0 s |  |
| 9 | 0:25 | Notifications › adhkar | hint «الافتراضي: وقت العشاء الفعلي» under «أذكار النوم» | hover | text: الافتراضي: وقت العشاء الفعلي | 5.0 s |  |
| 10 | 0:30 | Notifications › adhkar | «تحديد وقت يدويًا» under «أذكار الصباح» (the first one) | click | text: تحديد وقت يدويًا | 2.0 s | Hour picker «اختر الساعة» opens with 6 highlighted. |
| 11 | 0:32 | Dialog «اختر الساعة» | hour cell 5 («5:00 ص») | click | text: 5:00 ص | 6.0 s | Hour cells are formatted by Flutter's Arabic locale (likely «11:00 م» / «5:00 ص»); if the text isn't found, try Arabic-Indic digits («١١:٠٠ م») or pick the cell from the screenshot: 4 columns, 0–23 from the top right. The button now reads «الساعة 5:00», hint «وقت مخصّص». |
| 12 | 0:38 | Notifications | page | scroll {'direction': 'down', 'clicks': 8} | fraction: [0.5, 0.6] | 1.0 s | To «أذكار مخصّصة» and «أضف ذكرًا». |
| 13 | 0:39 | Notifications › custom adhkar | «أضف ذكرًا» | click | text: أضف ذكرًا | 2.5 s | List dialog «اختر الذكر» opens. |
| 14 | 0:42 | Dialog «اختر الذكر» | «أذكار الاستيقاظ من النوم» | click | text: أذكار الاستيقاظ من النوم | 2.5 s | Third entry of the list. Then «اختر الساعة» (8 highlighted). |
| 15 | 0:45 | Dialog «اختر الساعة» | hour cell 7 («7:00 ص») | click | text: 7:00 ص | 3.0 s | Hour cells are formatted by Flutter's Arabic locale (likely «11:00 م» / «5:00 ص»); if the text isn't found, try Arabic-Indic digits («١١:٠٠ م») or pick the cell from the screenshot: 4 columns, 0–23 from the top right. |
| 16 | 0:48 | Notifications › custom adhkar | row «أذكار الاستيقاظ من النوم — الساعة 7:00» | wait_for | text: أذكار الاستيقاظ من النوم | 4.0 s |  |
| 17 | 0:52 | Notifications › custom adhkar | bin icon on that row (far left in RTL, no tooltip) | click | fraction: [0.09, 0.7] | 4.0 s | No tooltip (STR-P17): pick the bin from a screenshot of the row. The row vanishes at once. |
| 18 | 0:56 | Notifications | (hold on the empty custom list) | wait |  | 10.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الصباح • المساء • النوم | Morning • evening • sleep | ጠዋት • ማታ • መኝታ |
| 0:06–0:13 | «إشعارات الأذكار» | Adhkar Notifications | «የአዝካር ማሳወቂያዎች» |
| 0:13–0:21 | فعّل «أذكار النوم» | Turn on Sleep Adhkar | «የመኝታ አዝካር» ያብሩ |
| 0:21–0:30 | «تلقائي»: الفجر • العصر • العشاء | Automatic: Fajr • Asr • Isha | «ራስ-ሰር»፦ ፈጅር • ዐስር • ዒሻ |
| 0:30–0:38 | «تحديد وقت يدويًا» ← «وقت مخصّص» | Set manually → custom time | «ሰዓት በእጅ ያዘጋጁ» → «ብጁ ሰዓት» |
| 0:38–0:48 | «أضف ذكرًا» ← «اختر الذكر» ← الساعة | Add a Dhikr → choose → hour | «ዚክር ጨምር» → «ዚክር ይምረጡ» → ሰዓት |
| 0:48–0:56 | حذف بأيقونة السلة | Delete with the bin icon | በቆሻሻ ቅርጫት ምልክት ይሰርዙ |
| 0:56–1:02 | الحذف فوري | Deletes at once | ወዲያውኑ ይሰረዛል |
| 1:02–1:06 | غدًا: تشخيص الإشعارات | Tomorrow: diagnostics | ነገ፦ የማሳወቂያ ምርመራ |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P17 (Low): custom dhikr delete has no confirm and no tooltip.
- STR-P1 (High): adhkar reminders never fired on Windows — fixed on master f337aeb (Windows toasts).

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Default times read from the hints: morning «وقت الفجر الفعلي», evening «وقت العصر الفعلي», sleep «وقت العشاء الفعلي».
- The manual hour is set on «أذكار الصباح» (the first «تحديد وقت يدويًا» on the page), so the text find is unambiguous.
- The picked dhikr is «أذكار الاستيقاظ من النوم» from the Hisn al-Muslim list (assets/adhkar/hisn_almuslim.json); its hour picker opens at 8.
- Friday check: STR-P17/STR-P26 — if a confirm or an undo SnackBar is added to the custom dhikr delete, add that tap and drop the 'deletes at once' line.

Code: lib/screens/notification_settings_screen.dart (adhkar_notifications_section_title, _categoryLabelKeys notif_cat_*_title/hint, auto_label, set_time_manually_label, hour_at_label, custom_time_label, custom_adhkar_section_title/subtitle, _addCustomReminder choose_dhikr_title + showHourPicker(initialHour: 8), add_dhikr_reminder_action, _removeCustomReminder delete_outline); lib/widgets/hour_picker.dart pick_hour_title; lib/repositories/adhkar_repository.dart allCategories.
