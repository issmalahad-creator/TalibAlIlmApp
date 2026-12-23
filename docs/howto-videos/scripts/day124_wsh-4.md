# Day 124 · WSH-4 · عند تعذّر تحديد الموقع / When the location can't be found

Amharic title: አካባቢ ሊገኝ ሳይችል ሲቀር (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** لا GPS ولا إذن؟ اختر مدينتك من القائمة، وتعمل المواقيت بلا إنترنت.
- **English:** No GPS and no permission? Pick your city from the list, and the times work offline.
- **Amharic (needs native check):** GPS ወይም ፈቃድ የለም? ከዝርዝሩ ከተማዎን ይምረጡ፣ ሰዓቶቹ ያለ ኢንተርኔት ይሠራሉ።

## Before recording

- Windows: Settings → Privacy & security → Location off (turn it back on after recording). No manual location saved in the app.
- Opening «مواقيت الصلاة» then shows the problem view. On a PC its title may read «الموقع مُطفأ في هاتفك» (WSH-P11); the narration doesn't read the title.
- Afterwards «استخدم موقعي» (green banner) clears the chosen city, if the next videos need GPS.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | لا GPS ولا إذن؟ اختر مدينتك من القائمة، وتعمل المواقيت بلا إنترنت. | No GPS and no permission? Pick your city from the list, and the times work offline. |
| 0:07–0:15 | إن تعذّر الموقع ترى رسالة تشرح السبب: الموقع مطفأ، أو لا إذن، أو لم يُحدَّد بعد. | If the location can't be found you see a message with the reason: location off, no permission, or no fix yet. |
| 0:15–0:23 | الزر الأخضر يناسب السبب: يفتح الإعدادات أو يعيد المحاولة، وبعد رجوعك يحاول وحده. | The green button fits the reason: it opens settings or retries, and after you come back it tries again by itself. |
| 0:23–0:30 | والأسهل: اضغط «اختر مدينتك». تُفتح قائمة المدن من الأسفل. | The easiest way: click “Choose your city”. The city list opens from the bottom. |
| 0:30–0:38 | اكتب في «ابحث عن مدينة أو دولة» بالعربية أو الإنجليزية، مثل أديس. | Type in “Search a city or country”, in Arabic or English, for example Addis. |
| 0:38–0:46 | اضغط «أديس أبابا»: تظهر المواقيت فورًا، والقائمة تعمل بلا إنترنت. | Click “Addis Ababa”: the times appear at once, and the list works without internet. |
| 0:46–0:52 | والقبلة تستعمل الشاشة نفسها عند تعذّر الموقع. | The Qibla screen uses the same view when the location can't be found. |
| 0:52–0:58 | غدًا: القبلة على الخريطة. | Tomorrow: the Qibla on the map. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 3.0 s |  |
| 2 | 0:03 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:04.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:05.5 | Side menu › search | search box | type `مواقيت الصلاة` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:07 | Side menu › search | result «مواقيت الصلاة» | click | text: مواقيت الصلاة | 1.5 s | Menu closes and the section opens. |
| 6 | 0:08 | Prayer times › location problem view | icon, title and explanation | wait_for | text: اختر مدينتك | 7.0 s |  |
| 7 | 0:15.5 | Location problem view | green button (e.g. «افتح إعدادات الموقع» / «إعادة المحاولة») | hover | fraction: [0.5, 0.58] | 7.0 s | Hover only: on Windows it would open Windows settings. Confirm its position in the dry run. |
| 8 | 0:23.5 | Location problem view | button «اختر مدينتك» | click | text: اختر مدينتك | 3.0 s | City picker sheet opens. |
| 9 | 0:30 | City picker | search box «ابحث عن مدينة أو دولة» | click | text: ابحث عن مدينة أو دولة | 0.5 s |  |
| 10 | 0:31 | City picker | search box | type `أديس` | focused:  | 6.5 s |  |
| 11 | 0:38.5 | City picker | result «أديس أبابا» (إثيوبيا) | click | text: أديس أبابا | 3.0 s | Sheet closes; the times appear with the green manual banner. |
| 12 | 0:42 | Prayer times | green card and rows | hover | text: القادم | 10.0 s |  |
| 13 | 0:52 | Prayer times | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | لا موقع؟ اختر مدينتك | No location? Pick your city | አካባቢ የለም? ከተማዎን ይምረጡ |
| 0:07–0:15 | مطفأ • بلا إذن • بلا تحديد | Off • no permission • no fix | ጠፍቷል • ፈቃድ የለም • አልተገኘም |
| 0:15–0:23 | زر أخضر حسب السبب | A green button for the reason | በምክንያቱ አረንጓዴ ቁልፍ |
| 0:23–0:30 | «اختر مدينتك» | “Choose your city” | «ከተማዎን ይምረጡ» |
| 0:30–0:38 | «ابحث عن مدينة أو دولة» | “Search a city or country” | «ከተማ ወይም አገር ይፈልጉ» |
| 0:38–0:46 | «أديس أبابا» ← المواقيت فورًا | “Addis Ababa” → times at once | «አዲስ አበባ» → ሰዓቶች ወዲያው |
| 0:46–0:52 | نفس الشاشة في القبلة | Same view in Qibla | በቂብላም ያው ገጽ |
| 0:52–0:58 | غدًا: القبلة على الخريطة | Tomorrow: Qibla on the map | ነገ፦ ቂብላ በካርታ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P11 (Medium): the location texts say «هاتفك» (phone) on Windows too.

## Windows vs Android

On Windows the green button opens Windows location settings and the title may still say «في هاتفك» (WSH-P11). Picking a city is the easiest path on both.

## Changed from the syllabus after checking the code

- The green button is pointed at, not clicked, so the recording stays inside the app.
- Friday check: WSH-P11 (device-neutral wording) is a Medium item; if fixed, the problem view's title and body text change.

Code: lib/widgets/location_problem_view.dart (switch on LocationProblem: loc_off_*, loc_denied_*, loc_nofix_*, actions loc_off_action / loc_open_settings / loc_allow_action / feedback_retry, retry after settings; loc_choose_city; _CityPicker loc_city_search, title c.ar, subtitle countryAr); lib/data/major_cities.dart (أديس أبابا); prayer_times_screen.dart (_noLocation → LocationProblemView).
