# Day 121 · WSH-1 · مواقيت الصلاة في لمحة / Prayer times at a glance

Amharic title: የሶላት ሰዓቶች በጨረፍታ (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** الصلاة القادمة، ومواقيت اليوم الست، ومسار الشمس، في شاشة واحدة.
- **English:** The next prayer, today's six times and the sun's path, on one screen.
- **Amharic (needs native check):** የሚቀጥለው ሶላት፣ የዛሬ ስድስት ሰዓቶችና የፀሐይ መንገድ በአንድ ገጽ።

## Before recording

- Windows: Settings → Privacy & security → Location on, and allowed for desktop apps, so the app finds the PC's location. No manual location saved (if the green banner «يُستخدم موقع مُدخَل يدويًا» shows, click «استخدم موقعي» first).
- If Windows can't find a location, the location problem view appears (day 124): click «اختر مدينتك» → «أديس أبابا» before recording; the green banner then shows at the top, which is fine.
- Record in daytime so the sun (not the crescent) is on the arc. Start on the Mushaf home.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | الصلاة القادمة، ومواقيت اليوم الست، ومسار الشمس، في شاشة واحدة. | The next prayer, today's six times and the sun's path, on one screen. |
| 0:06–0:13 | افتح «مواقيت الصلاة» من القائمة. لحظة: «جاري حساب مواقيت الصلاة لموقعك...». | Open Prayer times from the menu. A moment: “Calculating prayer times for your location...”. |
| 0:13–0:20 | البطاقة الخضراء في الأعلى: اسم الصلاة القادمة، ووقتها بخط كبير. | The green card at the top: the name of the upcoming prayer and its time in large type. |
| 0:20–0:29 | تحتها مسار الشمس: ست علامات من الفجر إلى العشاء، والقادمة مرفوعة بالذهبي، والشمس حيث الوقت الآن. | Below it, the sun's path: six markers from Fajr to Isha, the next one raised in gold, the sun where now is. |
| 0:29–0:35 | وفي الليل يظهر هلال مكان الشمس. | At night a crescent takes the sun's place. |
| 0:35–0:44 | ثم الصفوف الستة: الفجر، والشروق، والظهر، والعصر، والمغرب، والعشاء. والصلاة الحالية مظللة بالأخضر. | Then the six rows: Fajr, Sunrise, Dhuhr, Asr, Maghrib and Isha. The current prayer is shaded green. |
| 0:44–0:52 | وفي الأسفل سطران رماديان: طريقة الحساب، ومذهب العصر. | At the bottom, two grey lines: the calculation method and the Asr school. |
| 0:52–0:58 | غدًا: اختيار طريقة الحساب. | Tomorrow: choosing the calculation method. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `مواقيت الصلاة` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10 | Side menu › search | result «مواقيت الصلاة» | click | text: مواقيت الصلاة | 1.5 s | Menu closes and the section opens. |
| 6 | 0:10.5 | Prayer times «أوقات الصلاة» | app bar title | wait_for | text: أوقات الصلاة | 3.0 s | The loading line may flash by too fast to see. |
| 7 | 0:14 | Prayer times | green card (next prayer «… القادم» and its time) | hover | text: القادم | 6.0 s |  |
| 8 | 0:21 | Prayer times | sun arc under the card | hover | fraction: [0.5, 0.33] | 8.0 s | Adjust y to the arc in the dry run. |
| 9 | 0:30 | Prayer times | sun arc (crescent end) | hover | fraction: [0.12, 0.33] | 4.5 s |  |
| 10 | 0:35 | Prayer times | row «الفجر» | hover | text: الفجر | 3.0 s |  |
| 11 | 0:38.5 | Prayer times | row «العشاء» | hover | text: العشاء | 5.0 s |  |
| 12 | 0:44 | Prayer times | list | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 1.5 s |  |
| 13 | 0:46 | Prayer times | grey line «طريقة الحساب: …» | hover | text: طريقة الحساب: | 3.0 s |  |
| 14 | 0:49 | Prayer times | grey line «مذهب العصر: …» | hover | text: مذهب العصر: | 3.0 s |  |
| 15 | 0:52 | Prayer times | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | القادمة • الست • مسار الشمس | Next • the six • the sun's path | የሚቀጥለው • ስድስቱ • የፀሐይ መንገድ |
| 0:06–0:13 | «مواقيت الصلاة» ← «أوقات الصلاة» | Prayer times → Prayer Times screen | የሶላት ሰዓቶች → ገጹ |
| 0:13–0:20 | القادمة ووقتها | The upcoming prayer and its time | የሚቀጥለው ሶላትና ሰዓቱ |
| 0:20–0:29 | ست علامات • القادمة بالذهبي | Six markers • the next in gold | ስድስት ምልክቶች • የሚቀጥለው በወርቅ |
| 0:29–0:35 | ليلًا: هلال | At night: a crescent | ማታ፦ ጨረቃ |
| 0:35–0:44 | الحالية مظللة بالأخضر | The current one shaded green | የአሁኑ በአረንጓዴ |
| 0:44–0:52 | طريقة الحساب • مذهب العصر | Calculation method • Asr school | የስሌት ዘዴ • የዐስር መድሀብ |
| 0:52–0:58 | غدًا: طريقة الحساب | Tomorrow: the calculation method | ነገ፦ የስሌት ዘዴ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P16 (Low): the menu item «مواقيت الصلاة» opens a screen titled «أوقات الصلاة».

## Windows vs Android

Same screen. Windows takes the location from Windows Location services; Android asks for location permission the first time.

## Changed from the syllabus after checking the code

- The bottom line reads «مذهب العصر: …» (code key asr_madhab_label_prefix), not «مذهب حساب العصر» (that is the settings sheet's heading).
- The crescent is narrated over the arc's end; a daytime recording shows the sun.
- Friday check: WSH-P16 (one name for the screen) is open in FIX_PLAN; re-check the title after any rename.

Code: lib/screens/prayer_times_screen.dart (_load → LocationProblemView when no location; prayer_times title, calc_method_tooltip, calculating_prayer_times_message, _prayerNameFor + next_prayer_suffix «القادم», SunArc3D, _PrayerRow active = current prayer, calc_method_label_prefix, asr_madhab_label_prefix, prayer_* keys); lib/widgets/prayer/sun_arc_3d.dart (six markers, next raised in gold, crescent at night); app_feature_registry.dart (prayer_times «مواقيت الصلاة»).
