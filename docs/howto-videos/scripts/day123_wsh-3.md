# Day 123 · WSH-3 · إدخال الموقع يدويًا / Entering your location by hand

Amharic title: አካባቢን በእጅ ማስገባት (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تعرف إحداثيات مكانك؟ اكتبها بنفسك، فتُحسب المواقيت عليها.
- **English:** Know your coordinates? Type them yourself, and the times use them.
- **Amharic (needs native check):** የቦታዎን መጋጠሚያዎች ያውቃሉ? እራስዎ ይጻፏቸው፣ ሰዓቶቹ በእነሱ ይሰላሉ።

## Before recording

- Start on «أوقات الصلاة» with a GPS location (no manual one saved), so the green banner appears only after saving.
- The video types Addis Ababa's approximate coordinates (9.03, 38.74). Afterwards «استخدم موقعي» clears them, which the video does at the end.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تعرف إحداثيات مكانك؟ اكتبها بنفسك، فتُحسب المواقيت عليها. | Know your coordinates? Type them yourself, and the times use them. |
| 0:06–0:14 | اضغط أيقونة «طريقة الحساب»، ثم في أسفل اللوحة «تعديل الموقع يدويًا». | Click the “Calculation Method” icon, then at the bottom of the panel “Edit Location Manually”. |
| 0:14–0:21 | تُفتح «أدخل موقعك يدويًا». اكتب «خط العرض»، مثل تسعة فاصلة صفر ثلاثة. | “Enter Your Location Manually” opens. Type the latitude, for example nine point zero three. |
| 0:21–0:27 | ثم «خط الطول»: ثمانية وثلاثون فاصلة أربعة وسبعون. | Then the longitude: thirty-eight point seven four. |
| 0:27–0:36 | اضغط «حفظ الموقع». ولو كتبت رقمًا خارج المدى، تظهر رسالة حمراء بالحدود الصحيحة. | Click “Save Location”. If a number is out of range, a red message shows the correct limits. |
| 0:36–0:44 | يظهر في الأعلى شريط أخضر: «يُستخدم موقع مُدخَل يدويًا». والموقع المكتوب يتقدّم على الـGPS. | A green banner appears at the top: “Using a manually entered location”. The typed location wins over GPS. |
| 0:44–0:52 | وللعودة إلى موقعك الحقيقي اضغط «استخدم موقعي» على الشريط. | To go back to your real location, click “Use my location” on the banner. |
| 0:52–0:58 | غدًا: عند تعذّر تحديد الموقع. | Tomorrow: when the location can't be found. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Prayer times «أوقات الصلاة» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | Prayer times | sliders icon «طريقة الحساب» (app bar) | click | name: طريقة الحساب | 2.5 s |  |
| 3 | 0:09.5 | Settings sheet | button «تعديل الموقع يدويًا» (bottom of the sheet) | click | text: تعديل الموقع يدويًا | 3.0 s | The settings sheet closes and «أدخل موقعك يدويًا» opens. |
| 4 | 0:14.5 | Location sheet «أدخل موقعك يدويًا» | field «خط العرض (Latitude)» | click | text: خط العرض (Latitude) | 0.5 s |  |
| 5 | 0:15.5 | Location sheet | latitude field | type `9.03` | focused:  | 4.0 s |  |
| 6 | 0:21.5 | Location sheet | field «خط الطول (Longitude)» | click | text: خط الطول (Longitude) | 0.5 s |  |
| 7 | 0:22.5 | Location sheet | longitude field | type `38.74` | focused:  | 4.5 s |  |
| 8 | 0:28 | Location sheet | button «حفظ الموقع» | click | text: حفظ الموقع | 7.5 s | Sheet closes; the times reload. |
| 9 | 0:36.5 | Prayer times | green banner «يُستخدم موقع مُدخَل يدويًا» | hover | text: يُستخدم موقع مُدخَل يدويًا | 7.0 s |  |
| 10 | 0:45 | Prayer times | «استخدم موقعي» on the banner | click | text: استخدم موقعي | 6.0 s | The banner disappears; times use the PC's location again. |
| 11 | 0:52 | Prayer times | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اكتب إحداثياتك بنفسك | Type your own coordinates | መጋጠሚያዎችዎን እራስዎ ይጻፉ |
| 0:06–0:14 | «طريقة الحساب» ← «تعديل الموقع يدويًا» | Calculation Method → Edit Location Manually | የስሌት ዘዴ → አካባቢን በእጅ አርትዕ |
| 0:14–0:21 | «خط العرض»: 9.03 | Latitude: 9.03 | ኬክሮስ፦ 9.03 |
| 0:21–0:27 | «خط الطول»: 38.74 | Longitude: 38.74 | ኬንትሮስ፦ 38.74 |
| 0:27–0:36 | «حفظ الموقع» • خارج المدى = رسالة | Save Location • out of range = a message | አካባቢ አስቀምጥ • ከክልል ውጭ = መልእክት |
| 0:36–0:44 | المكتوب يتقدّم على GPS | Typed beats GPS | የተጻፈው ከGPS ይቀድማል |
| 0:44–0:52 | «استخدم موقعي» للعودة | “Use my location” to go back | ለመመለስ «አካባቢዬን ተጠቀም» |
| 0:52–0:58 | غدًا: تعذّر الموقع | Tomorrow: no location | ነገ፦ አካባቢ ሳይገኝ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P4 (Medium): a typed location under 5 km from the old one doesn't reschedule adhan notifications.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The out-of-range message is narrated, not triggered, to keep time.
- Friday check: WSH-P4 (reschedule adhan after a location change) is open; re-check the end of the save step if a fix adds a message.

Code: lib/screens/prayer_times_screen.dart (_showManualLocationSheet: enter_location_manually_title/subtitle, latitude_field_label, longitude_field_label, location_invalid_coords, save_location_action; banner manual_location_used_banner + use_my_gps_location → clearManualLocation); lib/services/location_service.dart (manual location returned before GPS).
