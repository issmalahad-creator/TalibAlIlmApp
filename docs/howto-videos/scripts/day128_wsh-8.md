# Day 128 · WSH-8 · القبلة بالواقع المعزز / Augmented-reality qibla (phone)

Amharic title: ቂብላ በተጨመረ እውነታ (ስልክ) (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Android phone, not the Lenovo.

## Hook

- **Arabic:** ارفع هاتفك ودع الكاميرا تريك جهة الكعبة أمامك.
- **English:** Lift your phone and let the camera show you where the Kaaba is.
- **Amharic (needs native check):** ስልክዎን ያንሱና ካሜራው የካዕባን አቅጣጫ በፊትዎ ያሳይዎት።

## Before recording

- Record on the Android phone, not the Lenovo. Steps below are phone taps: find by text, or by screen fraction where noted.
- Location already set (GPS allowed once, or a city chosen in «أوقات الصلاة»), so «القبلة» opens straight on its tabs.
- Camera permission NOT yet given to the app, so the system dialog shows once. To reset: Android Settings → Apps → طالب العلم → Permissions → Camera → Ask every time.
- Calibrate the compass before recording (figure 8) so the red «دقة البوصلة ضعيفة» banner does not cover the view. Stand in an open room away from metal and speakers.
- A second phone or a screen recorder films the screen; the person holding the phone turns slowly on the spot.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ارفع هاتفك ودع الكاميرا تريك جهة الكعبة أمامك. | Lift your phone and let the camera show you where the Kaaba is. |
| 0:06–0:13 | افتح «القبلة» من القائمة، ثم اضغط تبويب «الواقع المعزز». | Open Qibla from the menu, then tap the Augmented Reality tab. |
| 0:13–0:21 | يطلب التطبيق إذن الكاميرا مرة واحدة. اسمح به، فترى «جاري تشغيل الكاميرا...» ثم الصورة الحية. | The app asks for camera permission once. Allow it: you see “Starting the camera...”, then the live picture. |
| 0:21–0:30 | إن كانت الكعبة خلفك ظهر سهم على الحافة بعدد الدرجات، ونصّ يقول: استدر يمينًا أو يسارًا حتى تظهر الكعبة. | If the Kaaba is behind you, an arrow at the edge shows the degrees, and a line says turn right or left until the Kaaba appears. |
| 0:30–0:38 | استدر ببطء حتى تظهر دائرة المسجد، ثم حرّك الهاتف حتى تصل الأيقونة للمنتصف. | Turn slowly until the mosque circle appears, then move the phone until the icon reaches the centre. |
| 0:38–0:46 | في الأسفل شكل سجادة صلاة يدور ليشير إلى الكعبة، ويصير أخضر حين تواجهها: «أنت تواجه القبلة الآن». | At the bottom a prayer-rug shape turns to point at the Kaaba, and goes green when you face it: “You are facing the Qibla now”. |
| 0:46–0:55 | زر المعلومات في الأعلى يشرح السجادة: تفرش سجادتك في الاتجاه الذي تشير إليه. اضغط «فهمت». | The info button at the top explains the rug: lay your rug the way it points. Tap “Got it”. |
| 0:55–1:02 | إن لم تصل قراءة البوصلة لا يعرض اتجاهًا أبدًا. وغدًا: صفحة الأذكار. | With no compass reading it shows no direction at all. Tomorrow: the adhkar page. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), phone | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08 | Side menu › search | search box | type `قبلة` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 5 | 0:09 | Side menu › search | result «القبلة» | click | text: القبلة | 1.5 s | Menu closes; «القبلة» on its «البوصلة» tab opens. |
| 6 | 0:10.5 | Qibla «القبلة» › البوصلة | tab «الواقع المعزز» | click | text: الواقع المعزز | 2.0 s |  |
| 7 | 0:13 | Android permission dialog | «While using the app» / «أثناء استخدام التطبيق» | click | fraction: [0.5, 0.62] | 1.5 s | System dialog; its wording depends on the phone's language. Tap the 'while using the app' choice. |
| 8 | 0:15 | Qibla › الواقع المعزز | «جاري تشغيل الكاميرا...» then the live picture | wait_for | text: كم إلى الكعبة | 5.0 s | The bottom card shows the turn line and «N كم إلى الكعبة». |
| 9 | 0:21 | Qibla › الواقع المعزز | (person faces away from the qibla) edge arrow with degrees | wait |  | 9.0 s | Start facing away so the chevron arrow and «استدر يمينًا حتى تظهر الكعبة» or «…يسارًا…» show. |
| 10 | 0:30 | Qibla › الواقع المعزز | (person turns slowly) mosque circle enters the view | wait_for | text: حرّك الهاتف حتى تصل الأيقونة للمنتصف | 8.0 s |  |
| 11 | 0:38 | Qibla › الواقع المعزز | (person centres the circle) rug glyph at the bottom turns green | wait_for | text: أنت تواجه القبلة الآن | 8.0 s | Within 8° the rug goes green and the circle's ring white. |
| 12 | 0:46 | Qibla › الواقع المعزز | info icon «ما معنى السجادة في الواقع المعزز؟» (app bar, left end) | click | name: ما معنى السجادة في الواقع المعزز؟ | 1.0 s | The icon shows only on the AR tab. |
| 13 | 0:47.5 | Dialog «السجادة في الواقع المعزز» | dialog text and rug glyph | wait_for | text: السجادة في الواقع المعزز | 5.5 s |  |
| 14 | 0:53 | Dialog «السجادة في الواقع المعزز» | button «فهمت» | click | text: فهمت | 2.0 s |  |
| 15 | 0:55 | Qibla › الواقع المعزز | (hold on the live view) | wait |  | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الكاميرا تريك جهة الكعبة | The camera shows you the Kaaba's direction | ካሜራው የካዕባን አቅጣጫ ያሳይዎታል |
| 0:06–0:13 | «القبلة» ← «الواقع المعزز» | “Qibla” → “Augmented Reality” | «ቂብላ» → «የተጨመረ እውነታ» |
| 0:13–0:21 | اسمح بالكاميرا مرة واحدة | Allow the camera once | ካሜራውን አንድ ጊዜ ይፍቀዱ |
| 0:21–0:30 | السهم: كم درجة، وإلى أي جهة | The arrow: how many degrees, which way | ቀስቱ፦ ስንት ዲግሪ፣ በየትኛው በኩል |
| 0:30–0:38 | اجعل دائرة المسجد في المنتصف | Bring the mosque circle to the centre | የመስጊዱን ክብ ወደ መሐል ያምጡ |
| 0:38–0:46 | السجادة تخضرّ حين تواجه القبلة | The rug turns green when you face the qibla | ቂብላን ሲጋፈጡ ምንጣፉ አረንጓዴ ይሆናል |
| 0:46–0:55 | ⓘ يشرح السجادة ← «فهمت» | ⓘ explains the rug → “Got it” | ⓘ ምንጣፉን ያብራራል → «ገባኝ» |
| 0:55–1:02 | بلا بوصلة لا اتجاه • غدًا: الأذكار | No compass, no direction • tomorrow: adhkar | ኮምፓስ ከሌለ አቅጣጫ የለም • ነገ፦ አዝካር |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P3 (High): the AR view used to say «أنت تواجه القبلة الآن» with no compass reading — fixed on master (no heading → «لا توجد بيانات من البوصلة», no rug, no circle).
- WSH-P2 (High): the camera did not restart after the app went to the background — fixed on master (it restarts on resume).
- WSH-P12 (Medium): any camera error still shows the permission message «يحتاج هذا الوضع إذن الكاميرا…», even when the camera is just busy.

## Windows vs Android

Android only (needs a back camera and a compass); the tab is hidden on Windows.

## Changed from the syllabus after checking the code

- Master now shows no direction when the compass gives no reading: the bottom line reads «لا توجد بيانات من البوصلة» and the rug and circle are hidden. Added as the last line of narration.
- The bottom card also shows the distance «N كم إلى الكعبة»; a red banner «دقة البوصلة ضعيفة — حرّك الهاتف على شكل ٨ لمعايرتها» appears when accuracy is poor (prep calibrates first).
- The rug is gold until you face the qibla (within 8°), then green.
- Friday check: FIX_PLAN step 2 (AR qibla safety, WSH-P12) is still open; re-check the error message wording if a camera-error fix lands.

Code: lib/screens/qibla_ar_view.dart (_initCamera, didChangeAppLifecycleState, _lowAccuracyWarning ar2_weak, build: hasHeading, facingQibla < 8°, withinFov, _TurnArrow, ar2_turn/ar2_center/qb_facing/qb_no_compass, ar2_distance); lib/screens/qibla_screen.dart (_MethodTabs qibla_tab_ar, info IconButton qibla_ar_rug_help_tooltip, _showArRugHelp qibla_ar_rug_help_dismiss); basic_translations.dart ar2_* and qibla_* keys.
