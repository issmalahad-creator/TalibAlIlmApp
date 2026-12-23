# Day 122 · WSH-2 · اختيار طريقة الحساب / Choosing the calculation method

Amharic title: የስሌት ዘዴ መምረጥ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** طرق الحساب تختلف في الفجر والعشاء والعصر؛ اختر ما يُعتمد عندك مرة واحدة.
- **English:** Calculation methods differ for Fajr, Isha and Asr; set the one used where you live, once.
- **Amharic (needs native check):** የስሌት ዘዴዎች በፈጅር፣ ዒሻና ዐስር ይለያያሉ፤ በአካባቢዎ የሚሠራበትን አንድ ጊዜ ይምረጡ።

## Before recording

- Start on «أوقات الصلاة» with a location (day 121). Default method «رابطة العالم الإسلامي», Asr «الجمهور (شافعي/مالكي/حنبلي)», high-latitude «تلقائي (موصى به)».
- Afterwards set the method and Asr school back to the values the test profile had.
- The narration states no ruling: it only says the methods give different times.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | طرق الحساب تختلف في الفجر والعشاء والعصر؛ اختر ما يُعتمد عندك مرة واحدة. | Calculation methods differ for Fajr, Isha and Asr; set the one used where you live, once. |
| 0:07–0:14 | في «أوقات الصلاة» اضغط أيقونة الضبط في الأعلى، «طريقة الحساب». تُفتح لوحة من الأسفل. | In Prayer Times click the settings icon at the top, “Calculation Method”. A panel opens from the bottom. |
| 0:14–0:23 | افتح القائمة الأولى: ثلاث عشرة طريقة، منها رابطة العالم الإسلامي، وأم القرى، والهيئة المصرية. | Open the first list: thirteen methods, among them the Muslim World League, Umm al-Qura and the Egyptian authority. |
| 0:23–0:30 | اختر «أم القرى، مكة المكرمة»، فتُحسب المواقيت من جديد خلف اللوحة. | Choose “Umm al-Qura, Makkah”, and the times are recalculated behind the panel. |
| 0:30–0:38 | وتحت «مذهب حساب العصر» خياران: «الجمهور» أو «حنفي». وبالحنفي يأتي العصر متأخرًا قليلًا. | Under “Asr Calculation School” there are two options: “Majority” or “Hanafi”. Hanafi puts Asr a little later. |
| 0:38–0:47 | و«قاعدة خطوط العرض العالية» لا يظهر أثرها إلا بعيدًا عن خط الاستواء، فاتركها «تلقائي». | The “High Latitude Rule” only matters far from the equator, so leave it on “Automatic”. |
| 0:47–0:54 | أغلق اللوحة بالضغط خارجها، فترى السطرين في الأسفل قد تغيّرا. | Close the panel by clicking outside it, and the two lines at the bottom have changed. |
| 0:54–1:00 | غدًا: إدخال الموقع يدويًا. | Tomorrow: entering your location by hand. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Prayer times «أوقات الصلاة» | (hold) | wait |  | 7.5 s |  |
| 2 | 0:08 | Prayer times | sliders icon «طريقة الحساب» (app bar) | click | name: طريقة الحساب | 3.0 s | Sheet «طريقة حساب أوقات الصلاة» opens. |
| 3 | 0:14 | Settings sheet | method dropdown (shows «رابطة العالم الإسلامي») | click | text: رابطة العالم الإسلامي | 7.0 s | The list of 13 methods opens. |
| 4 | 0:23 | Method list | item «أم القرى، مكة المكرمة» | click | text: أم القرى، مكة المكرمة | 6.0 s | Times behind the sheet recalculate. |
| 5 | 0:30.5 | Settings sheet | heading «مذهب حساب العصر» | hover | text: مذهب حساب العصر | 2.5 s |  |
| 6 | 0:33.5 | Settings sheet | option «حنفي» | click | text: حنفي | 4.0 s | Bordered option; the selected one is highlighted. |
| 7 | 0:38.5 | Settings sheet | heading «قاعدة خطوط العرض العالية» | hover | text: قاعدة خطوط العرض العالية | 4.0 s |  |
| 8 | 0:43 | Settings sheet | dropdown «تلقائي (موصى به)» | hover | text: تلقائي (موصى به) | 3.5 s | Not changed. |
| 9 | 0:47.5 | Settings sheet | dimmed area above the sheet | click | fraction: [0.5, 0.06] | 2.0 s | Or press Escape. |
| 10 | 0:50 | Prayer times | list | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 1.5 s |  |
| 11 | 0:51.5 | Prayer times | lines «طريقة الحساب: أم القرى، مكة المكرمة» / «مذهب العصر: حنفي» | hover | text: مذهب العصر: | 8.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | اختر طريقة الحساب مرة واحدة | Set the calculation method once | የስሌት ዘዴውን አንድ ጊዜ ይምረጡ |
| 0:07–0:14 | أيقونة «طريقة الحساب» ← اللوحة | “Calculation Method” icon → the panel | «የስሌት ዘዴ» ምልክት → ፓነሉ |
| 0:14–0:23 | 13 طريقة | 13 methods | 13 ዘዴዎች |
| 0:23–0:30 | «أم القرى، مكة المكرمة» | “Umm al-Qura, Makkah” | «ኡም አል-ቁራ፣ መካ» |
| 0:30–0:38 | العصر: الجمهور أو حنفي | Asr: Majority or Hanafi | ዐስር፦ አብላጫው ወይም ሐነፊ |
| 0:38–0:47 | خطوط العرض العالية: «تلقائي» | High latitude: “Automatic” | ከፍተኛ ኬክሮስ፦ «ራስ-ሰር» |
| 0:47–0:54 | أغلق اللوحة ← السطران تغيّرا | Close the panel → the two lines changed | ፓነሉን ዝጋ → ሁለቱ መስመሮች ተቀይረዋል |
| 0:54–1:00 | غدًا: الموقع يدويًا | Tomorrow: location by hand | ነገ፦ አካባቢ በእጅ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P4 (Medium): changing the method, the madhab or the location doesn't reschedule adhan notifications already set.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The bottom line reads «مذهب العصر: …»; the sheet heading is «مذهب حساب العصر».
- Friday check: WSH-P4 (reschedule adhan after a settings change) is a Medium item; if fixed, a snackbar or new behaviour may appear when the sheet closes.

Code: lib/screens/prayer_times_screen.dart (_openSettingsSheet: calc_method_sheet_title, method DropdownButton with _methodKeys (13 methods, method_* keys), asr_madhab_sheet_title, _BorderedOptionTile jumhoor_madhab_label / hanafi_label, high_latitude_rule_title, high_latitude_rule_desc, hlr_* keys, edit_location_manually_action; setters call _load).
