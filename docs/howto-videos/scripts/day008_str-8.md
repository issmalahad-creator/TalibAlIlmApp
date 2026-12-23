# Day 8 · STR-8 · التثبيت والأخيرة / Pin sections and see recent ones

Amharic title: ክፍሎችን መሰካት እና የቅርብ ጊዜዎቹን ማየት (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ثبّت أقسامك المفضلة في أعلى القائمة، وارجع إلى آخر ما فتحت بضغطة.
- **English:** Pin your favourite sections to the top of the menu, and get back to the last ones you opened in one tap.
- **Amharic (needs native check):** የሚወዷቸውን ክፍሎች ከምናሌው አናት ላይ ይሰኩ፣ የቅርብ ጊዜ የከፈቷቸውንም በአንድ ንክኪ ያግኙ።

## Before recording

- Mushaf home in Arabic.
- So the «المثبّتة» card starts empty and shows its hint: back up %APPDATA%\com.sunnahinstitute\talib_alilm_app\shared_preferences.json, then remove "flutter.drawer_pinned" and "flutter.drawer_recent" (app closed). Restore the backup after recording if you want your own pins back.
- Open the menu once before recording: fold «القرآن» and open «العبادة», then close the menu. Group open/closed state is kept between opens in the same run (check in the dry run; if not, add a click on «القرآن» and «العبادة» before t=14).
- Do not open «المصحف» from the menu (RDR-P13).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ثبّت أقسامك المفضلة في أعلى القائمة، وارجع إلى آخر ما فتحت بضغطة. | Pin your favourite sections to the top of the menu, and get back to the last ones you opened in one tap. |
| 0:06–0:14 | افتح «كل الأقسام». تحت بطاقة «اليوم» بطاقة «المثبّتة»، وفيها تلميح: اضغط مطوّلًا على أي قسم لتثبيته هنا. | Open “All sections”. Under the Today card is the Pinned card, with a hint: long-press any section to pin it here. |
| 0:14–0:24 | في مجموعة «العبادة» اضغط مطوّلًا على «الأذكار». على ويندوز: اضغط زر الفأرة الأيسر وأبقه لحظة. | In the Worship group, long-press “Adhkar”. On Windows: press the left mouse button and hold it a moment. |
| 0:24–0:32 | تظهر رسالة: ثُبّت «الأذكار» في أعلى القائمة. ويظهر القسم في «المثبّتة»، ودبوس ذهبي بجانب اسمه. | A message says “Adhkar” is pinned to the top. The section shows under Pinned, with a gold pin beside its name. |
| 0:32–0:41 | والآن افتح قسمًا آخر، مثل «التسبيح»، ثم ارجع وافتح القائمة من جديد. | Now open another section, like “Tasbih”, then go back and open the menu again. |
| 0:41–0:49 | تحت «المثبّتة» قائمة «الأخيرة»: آخر ثلاثة أقسام فتحتها، وأحدثها في الأعلى. | Under Pinned is “Recent”: the last three sections you opened, newest first. |
| 0:49–0:56 | ولإلغاء التثبيت اضغط مطوّلًا على القسم مرة أخرى: أُزيل «الأذكار» من المثبّتة. | To unpin, long-press the section again: “Adhkar” is removed from Pinned. |
| 0:56–1:00 | غدًا: تغيير شاشة البداية. | Tomorrow: changing the start screen. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | Side menu | hint in the «المثبّتة» card «اضغط مطوّلًا على أي قسم لتثبيته هنا.» | hover | text: اضغط مطوّلًا على أي قسم | 5.0 s |  |
| 4 | 0:14 | Side menu | section «الأذكار» in the open «العبادة» group | hover | text: الأذكار | 2.0 s | If «العبادة» is still folded, click its title first. |
| 5 | 0:18 | Side menu | section «الأذكار» | long_press 1.0 | text: الأذكار | 1.0 s | Hold, don't click: a click opens the section. The menu stays open. |
| 6 | 0:24 | Side menu | message «ثُبّت «الأذكار» في أعلى القائمة» | wait_for | text: في أعلى القائمة | 2.0 s | The message (2 s) shows at the bottom of the window, partly behind the menu; that's fine. |
| 7 | 0:26 | Side menu | «الأذكار» row in «المثبّتة» with the gold pin | hover | fraction_in_drawer: [0.5, 0.3] | 5.0 s |  |
| 8 | 0:33 | Side menu | section «التسبيح» (group «العبادة») | click | text: التسبيح | 1.5 s | Menu closes; «التسبيح» opens. |
| 9 | 0:35 | Tasbih «التسبيح» | app bar title | wait_for | text: التسبيح | 2.0 s |  |
| 10 | 0:38 | Tasbih | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 11 | 0:40 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 12 | 0:42 | Side menu | «الأخيرة» header and «التسبيح» under it | hover | text: الأخيرة | 7.0 s |  |
| 13 | 0:50 | Side menu | pinned «الأذكار» (first row of «المثبّتة») | long_press 1.0 | text: الأذكار | 1.0 s |  |
| 14 | 0:52 | Side menu | message «أُزيل «الأذكار» من المثبّتة» | wait_for | text: من المثبّتة | 2.0 s |  |
| 15 | 0:55 | Side menu | (hold) | wait |  | 5.0 s | The hint is back in «المثبّتة». |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ثبّت المفضلة، وارجع إلى الأخيرة | Pin favourites, get back to recent ones | ተወዳጆችን ይሰኩ፣ ወደ የቅርብ ጊዜዎቹ ይመለሱ |
| 0:06–0:14 | «المثبّتة»: اضغط مطوّلًا على أي قسم لتثبيته هنا | “Pinned”: long-press any section to pin it here | «የተሰኩ»፦ እዚህ ለመሰካት ማንኛውንም ክፍል ተጭነው ይያዙ |
| 0:14–0:24 | اضغط مطوّلًا على «الأذكار» (ويندوز: أبقِ الزر الأيسر) | Long-press “Adhkar” (Windows: hold the left button) | «አዝካር»ን ተጭነው ይያዙ (ዊንዶውስ፦ የግራ ቁልፉን ይያዙ) |
| 0:24–0:32 | ثُبّت «الأذكار» في أعلى القائمة 📌 | “Adhkar” pinned to the top 📌 | «አዝካር» ከላይ ተሰክቷል 📌 |
| 0:32–0:41 | افتح «التسبيح»، ثم ارجع | Open “Tasbih”, then come back | «ተስቢሕ»ን ይክፈቱ፣ ከዚያ ይመለሱ |
| 0:41–0:49 | «الأخيرة»: آخر ٣ أقسام فتحتها | “Recent”: the last 3 sections you opened | «የቅርብ ጊዜ»፦ የከፈቷቸው የመጨረሻዎቹ 3 ክፍሎች |
| 0:49–0:56 | اضغط مطوّلًا مرة أخرى لإلغاء التثبيت | Long-press again to unpin | መሰካቱን ለማንሳት እንደገና ተጭነው ይያዙ |
| 0:56–1:00 | غدًا: شاشة البداية | Tomorrow: the start screen | ነገ፦ የመነሻ ገጽ |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P24 (Improvement): no keyboard shortcut for the menu on Windows; pinning needs a mouse hold.

## Windows vs Android

Long-press is a mouse hold of about half a second on Windows, a touch-and-hold on Android.

## Changed from the syllabus after checking the code

- «حصن المسلم» is only a search keyword: the menu section is «الأذكار», and the pin messages use that name, so the video pins «الأذكار».
- «الأخيرة» sits inside the same «المثبّتة» card, under the pinned rows, and lists the last 3 sections opened, newest first.
- The gold pin shows on the section's row wherever it appears (pinned card, its group, search results).

Code: lib/widgets/app_drawer.dart (_togglePin snackbar drawer_pinned_done / drawer_unpinned_done, _FeatureTile trailing push_pin gold, pinned card with drawer_pin_hint, drawer_recent); lib/services/drawer_prefs.dart (recentMax 3, pushRecent newest first); lib/services/app_feature_registry.dart (adhkar names list).
