# Day 2 · STR-2 · اختيار اللغة / Choose your language

Amharic title: ቋንቋዎን ይምረጡ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master ec84118. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** تطبيق واحد بثلاث عشرة لغة، منها العربية والإنجليزية والأمهرية.
- **English:** One app in thirteen languages, including Arabic, English and Amharic.
- **Amharic (needs native check):** አንድ መተግበሪያ በአሥራ ሦስት ቋንቋዎች፣ ዐረብኛ፣ እንግሊዝኛ እና አማርኛን ጨምሮ።

## Before recording

- Start on the «اختر لغتك» page in Arabic (end of the day 1 take, or reset the onboarding flag as in day 1, launch, and tap the splash).
- This video picks English, so the app stays in English afterwards. Before day 3, reset again: set "flutter.app_ui_language" to "ar" and "flutter.has_seen_onboarding" to false (from your backup copy), then restore the backup after the last take.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | تطبيق واحد بثلاث عشرة لغة، منها العربية والإنجليزية والأمهرية. ولغتك تختارها من أول صفحة. | One app in thirteen languages, including Arabic, English and Amharic. You pick yours on the very first page. |
| 0:06–0:15 | بعد شاشة البداية، في أول تشغيل، تظهر صفحة «اختر لغتك»: بطاقة لكل لغة، عليها علمها واسمها بلغتها. | After the opening screen, on the first open, you see “Choose your language”: one card per language, with its flag and its own name. |
| 0:15–0:22 | البطاقة المظلّلة هي اللغة الحالية، والعربية هي الأصل. | The highlighted card is the current language. Arabic is the default. |
| 0:22–0:30 | في الأعلى زر «تخطي»: يتجاوز التعريف كله ويدخلك إلى التطبيق مباشرة. | At the top is “Skip”: it jumps over the whole introduction and takes you straight into the app. |
| 0:30–0:37 | وفي الأسفل نقاط تبيّن أين أنت، وزر «التالي» يكمل باللغة الحالية. | At the bottom, dots show where you are, and “Next” carries on in the current language. |
| 0:37–0:48 | اضغط على لغة، مثل English: يتحوّل التطبيق كله فورًا، ويتبدّل اتجاه الشاشة، وينتقل وحده إلى الشريحة الأولى. | Tap a language, like English: the whole app switches at once, the screen direction flips, and it moves on to the first slide by itself. |
| 0:48–0:55 | وتستطيع تغيير اللغة لاحقًا من «ملفي والإعدادات» في القائمة. | You can change the language later from “Profile & settings” in the menu. |
| 0:55–1:00 | غدًا: شرائح التعريف الخمس. | Tomorrow: the five welcome slides. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Choose your language | title «🌐 اختر لغتك» | wait_for | text: اختر لغتك | 2.0 s |  |
| 2 | 0:06 | Choose your language | language grid (2 columns) | hover | fraction: [0.5, 0.35] | 2.0 s |  |
| 3 | 0:09 | Choose your language | language grid | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.5] | 1.5 s | Mouse wheel. Shows all 13 cards. A mouse drag will not scroll on Windows. |
| 4 | 0:12 | Choose your language | language grid | scroll {'direction': 'up', 'clicks': 5} | fraction: [0.5, 0.5] | 1.0 s |  |
| 5 | 0:15 | Choose your language | card «العربية» (selected, first card on the right) | hover | text: العربية | 5.0 s |  |
| 6 | 0:22 | Choose your language | button «تخطي» (top-left corner) | hover | text: تخطي | 6.0 s | Hover only. Do NOT click: it ends onboarding. |
| 7 | 0:30 | Choose your language | page dots (6) | hover | offset_from_bottom_center_px: [0, -108] | 2.5 s |  |
| 8 | 0:33 | Choose your language | button «التالي» | hover | text: التالي | 3.0 s | Hover only. |
| 9 | 0:40 | Choose your language | card «English» (left of «العربية») | click | text: English | 1.0 s | App turns English and left-to-right, then slides to «Welcome to Talib al-Ilm 👋». |
| 10 | 0:42 | Welcome slide 1 (English) | title «Welcome to Talib al-Ilm 👋» | wait_for | text: Welcome to Talib al-Ilm | 3.0 s |  |
| 11 | 0:45 | Welcome slide 1 (English) | (hold) | wait |  | 15.0 s | Hold to 60 s. Do not press Next. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | 13 لغة، منها العربية والإنجليزية والأمهرية | 13 languages, including Arabic, English and Amharic | 13 ቋንቋዎች፣ ዐረብኛ፣ እንግሊዝኛ እና አማርኛን ጨምሮ |
| 0:06–0:15 | «اختر لغتك»: بطاقة لكل لغة مع علمها | “Choose your language”: one card per language, with its flag | «ቋንቋዎን ይምረጡ»፦ ለእያንዳንዱ ቋንቋ ከሰንደቅ ዓላማው ጋር አንድ ካርድ |
| 0:15–0:22 | المظلّلة هي اللغة الحالية | The highlighted card is the current language | የደመቀው ካርድ የአሁኑ ቋንቋ ነው |
| 0:22–0:30 | «تخطي» يدخلك إلى التطبيق مباشرة | “Skip” takes you straight into the app | «ዝለል» በቀጥታ ወደ መተግበሪያው ያስገባዎታል |
| 0:30–0:37 | النقاط تبيّن مكانك، و«التالي» يكمل | Dots show where you are; “Next” carries on | ነጥቦቹ ያሉበትን ያሳያሉ፤ «ቀጣይ» ይቀጥላል |
| 0:37–0:48 | اضغط لغة: يتحوّل التطبيق كله فورًا | Tap a language: the whole app switches at once | ቋንቋ ይንኩ፦ መተግበሪያው በሙሉ ወዲያው ይቀየራል |
| 0:48–0:55 | غيّرها لاحقًا من «ملفي والإعدادات» | Change it later in “Profile & settings” | በኋላ በ«መገለጫና ቅንብሮች» ይቀይሩት |
| 0:55–1:00 | غدًا: شرائح التعريف | Tomorrow: the welcome slides | ነገ፦ የመግቢያ ስላይዶች |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P8: onboarding has no Back button and a mouse drag does not move pages on Windows, so after picking English you cannot return to this page in the same run.
- STR-P10 (Low): some texts stay Arabic in other languages (activity categories, study tracks, some journey labels). Not on this page.
- Translations other than Arabic and English are AI-made and not reviewed by native speakers (note in basic_translations.dart).

## Windows vs Android

Same on both. On Android the grid scrolls with a finger; on Windows use the mouse wheel.

## Changed from the syllabus after checking the code

- «تخطي» sits at the top-left on every onboarding page and finishes onboarding, so it is hovered, not clicked.
- «التالي» on this page keeps the current language (Arabic by default).

Code: lib/screens/onboarding_screen.dart (_pickLanguage, Skip at Alignment.topLeft, _LanguagePickerPage 2-column grid); lib/l10n/basic_translations.dart supportedLanguages (13).
