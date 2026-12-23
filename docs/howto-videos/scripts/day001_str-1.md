# Day 1 · STR-1 · التثبيت وأول تشغيل / Install and first open

Amharic title: መጫን እና የመጀመሪያ መክፈቻ (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master ec84118. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** قال النبي ﷺ: «مَن سَلَكَ طريقًا يلتمسُ فيه علمًا، سهَّل الله له به طريقًا إلى الجنة».
- **English:** The Prophet ﷺ said: “Whoever follows a path seeking knowledge, Allah makes easy for him, through it, a path to Paradise.”
- **Amharic (needs native check):** ነቢዩ ﷺ እንዲህ አሉ፦ «ዕውቀትን ፍለጋ መንገድ የሄደ ሰው፣ አላህ በዚያ ወደ ጀነት የሚያደርሰውን መንገድ ያገራለታል።»

Sources:
- Hadith in the hook: Sahih Muslim no. 2699, from Abu Hurayrah, part of a longer hadith (wording «ومن سلك طريقًا يلتمس فيه علمًا، سهّل الله له به طريقًا إلى الجنة»). The app's own splash tagline uses the same hadith and source (basic_translations.dart, splash_tagline).

## Before recording

- Build the Windows Release app on the Lenovo (build\windows\x64\runner\Release\talib_alilm_app.exe). There is no Windows installer yet.
- For a true first open: back up %APPDATA%\com.sunnahinstitute\talib_alilm_app\shared_preferences.json, then set "flutter.has_seen_onboarding" to false and "flutter.app_ui_language" to "ar". Restore the backup after recording. Check the path exists first; it comes from the app's CompanyName and ProductName.
- Days 1, 2 and 3 can be one continuous take, cut into three videos.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:09 | قال النبي ﷺ: «مَن سَلَكَ طريقًا يلتمسُ فيه علمًا، سهَّل الله له به طريقًا إلى الجنة». رواه مسلم. وهذه أول خطوة في الطريق. | The Prophet ﷺ said: “Whoever follows a path seeking knowledge, Allah makes easy for him, through it, a path to Paradise.” Narrated by Muslim. Here is the first step. |
| 0:09–0:15 | على ويندوز شغّل برنامج طالب العلم، وعلى أندرويد افتح التطبيق بعد تثبيته. | On Windows, run the Talib al-Ilm program. On Android, open the app after installing it. |
| 0:15–0:24 | أول ما تراه شاشة البداية: الشعار، ثم اسم «طالب العلم»، وتحته بطاقة تتغيّر في كل مرة: حديث أو ذكر أو آية أو فائدة، مع مصدرها. | First comes the opening screen: the logo, the name Talib al-Ilm, and under it a card that changes every time: a hadith, a dhikr, an ayah or a benefit, with its source. |
| 0:24–0:34 | تمهّل واقرأها. وفي الأسفل سطر صغير: ما دام التطبيق يستعد ترى «جاري إعداد بيئتك»، وحين يجهز يظهر «اضغط للمتابعة». | Take a moment to read it. At the bottom, a small line says “Setting up your space” while the app gets ready, then “Tap to continue”. |
| 0:34–0:41 | وفي أسفل الشاشة رقم الإصدار: طالب العلم، الإصدار 1.0.0. | At the very bottom is the version: Talib al-Ilm, version 1.0.0. |
| 0:41–0:51 | اضغط في أي مكان على الشاشة لتتابع. في أول تشغيل تنتقل إلى صفحة «اختر لغتك». | Tap anywhere on the screen to continue. On the first open, you go to the “Choose your language” page. |
| 0:51–0:58 | وهذا درس الغد بإذن الله. طالب العلم: رفيقك في طلب العلم. | That is tomorrow's lesson, in sha Allah. Talib al-Ilm: your companion in seeking knowledge. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Windows desktop | talib_alilm_app.exe | launch | path: build\windows\x64\runner\Release\talib_alilm_app.exe | 0.5 s | Start recording just before launch. Resize/move the window to the set size as soon as it appears. |
| 2 | 0:01 | Splash | logo and name «طالب العلم» | wait |  | 3.0 s | Logo rises, name fades in, benefit card appears. |
| 3 | 0:14 | Splash | benefit card (kind label, text, source) | hover | fraction: [0.5, 0.55] | 6.0 s | Slow pointer move onto the card while narration reads it. |
| 4 | 0:24 | Splash | status line above the footer | hover | offset_from_bottom_center_px: [0, -70] | 1.0 s | Shows «جاري إعداد بيئتك…» only if the app is still loading; on a fast start it already reads «اضغط للمتابعة». |
| 5 | 0:25 | Splash | text «اضغط للمتابعة» | wait_for | text: اضغط للمتابعة | 12.0 s | Timeout 12 s. A tap does nothing until this text is showing. |
| 6 | 0:34 | Splash | footer «طالب العلم • الإصدار 1.0.0» | hover | offset_from_bottom_center_px: [0, -22] | 6.0 s |  |
| 7 | 0:44 | Splash | anywhere | click | fraction: [0.5, 0.4] | 0.6 s | The splash fades out. |
| 8 | 0:45 | Choose your language | title «اختر لغتك» | wait_for | text: اختر لغتك | 3.0 s |  |
| 9 | 0:46 | Choose your language | (hold) | wait |  | 12.0 s | Hold on the language page to the end of the narration; stop recording at 58 s. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:09 | «مَن سَلَكَ طريقًا يلتمسُ فيه علمًا، سهَّل الله له به طريقًا إلى الجنة» — رواه مسلم (2699) | “Whoever follows a path seeking knowledge, Allah makes easy for him a path to Paradise.” (Muslim 2699) | «ዕውቀትን ፍለጋ መንገድ የሄደ ሰው፣ አላህ ወደ ጀነት መንገድን ያገራለታል።» (ሙስሊም 2699) |
| 0:09–0:15 | شغّل البرنامج على ويندوز، أو افتح التطبيق على أندرويد | Run the program on Windows, or open the app on Android | በዊንዶውስ ፕሮግራሙን ያስጀምሩ፣ ወይም በአንድሮይድ መተግበሪያውን ይክፈቱ |
| 0:15–0:24 | شاشة البداية: الشعار، والاسم، وبطاقة فائدة تتغيّر كل مرة | Opening screen: logo, name, and a benefit card that changes each time | የመክፈቻ ገጽ፦ አርማ፣ ስም እና በየጊዜው የሚቀየር ጠቃሚ ካርድ |
| 0:24–0:34 | «جاري إعداد بيئتك…» ثم «اضغط للمتابعة» | “Setting up your space…” then “Tap to continue” | «ቦታህን በማዘጋጀት ላይ…» ከዚያ «ለመቀጠል ይንኩ» |
| 0:34–0:41 | طالب العلم • الإصدار 1.0.0 | Talib al-Ilm • Version 1.0.0 | ጣሊብ አል-ዒልም • ስሪት 1.0.0 |
| 0:41–0:51 | اضغط في أي مكان للمتابعة | Tap anywhere to continue | ለመቀጠል የትም ቦታ ይንኩ |
| 0:51–0:58 | غدًا: اختيار اللغة | Tomorrow: choosing your language | ነገ፦ ቋንቋ መምረጥ |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P2 (High): if a first-screen load fails, the splash waits its full 12 s. If «اضغط للمتابعة» takes about 12 s to show, stop and report it rather than recording.
- No Windows installer yet: the app runs from the build folder (syllabus note).

## Windows vs Android

Android 12+ first shows the system splash (logo only), then this one. Windows goes straight to this splash.

## Changed from the syllabus after checking the code

- The status line shows «جاري…» only while the first screen is still loading; on a fast start it goes straight to «اضغط للمتابعة». Narration says this.
- Tapping skips only once the first screen is ready, never earlier.

Code: lib/widgets/brand_splash.dart (min 1.4 s, reading time 2.4–4.2 s, max 12 s, tap _skip); lib/screens/startup_gate.dart; lib/config/app_version.dart (1.0.0).
