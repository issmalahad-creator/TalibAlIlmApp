# Day 231 · STR-33 · محادثة الرفيق / Chat with the companion

Amharic title: ከጓደኛ ጋር ውይይት (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اسأل رفيقك عن تقدّمك، أو اطلب منه أن يفتح لك قسمًا.
- **English:** Ask your companion about your progress, or ask it to open a section for you.
- **Amharic (needs native check):** ጓደኛዎን ስለ እድገትዎ ይጠይቁ፣ ወይም ክፍል እንዲከፍትልዎ ይንገሩት።

## Before recording

- Start layout «الرئيسية» (tabbed Home with the bottom bar «الرئيسية · الأنشطة · الأهداف · الكتاب · المزيد»): side menu → «ملفي والإعدادات» → start screen, as in day 9. Switch back to the Mushaf start after the tabbed days (223-233).
- Home tab, Arabic, scrolled so the card «الرفيق» («اسأل رفيقك عن تقدمك») is in view.
- A memorization journey set up in «رحلتي», so the progress question gets a real answer (without one the reply says to create it from «رحلتي»).
- A city chosen in prayer times (for the prayer screen), as in day 5.
- Arabic keyboard layout or paste for the three messages.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اسأل رفيقك عن تقدّمك، أو اطلب منه أن يفتح لك قسمًا. | Ask your companion about your progress, or ask it to open a section for you. |
| 0:06–0:13 | اضغط بطاقة «الرفيق» على الرئيسية. يرحّب بك أولًا، ويتذكّر اسمك إن أخبرته به. | Tap the Companion card on Home. It greets you first, and remembers your name if you tell it. |
| 0:13–0:22 | اكتب في «اكتب رسالتك...»: افتح أوقات الصلاة، ثم اضغط «إرسال». | In Type a message, write: open prayer times, then press Send. |
| 0:22–0:31 | يجيبك: وجدت «مواقيت الصلاة» — هل تفتحه؟ ومعه زر «افتح مواقيت الصلاة». اضغطه. | It answers: found Prayer times — open it? with a button to open it. Tap it. |
| 0:31–0:36 | هذه شاشة «أوقات الصلاة». ارجع إلى المحادثة. | Here is the Prayer Times screen. Go back to the chat. |
| 0:36–0:46 | اسأله: كم أنجزت؟ فيعرض تقدّمك في رحلة الحفظ: الصفحات المتقنة، والأحزاب، ووقت القراءة. | Ask: how much have I done? It shows your memorization journey: pages mastered, hizbs and reading time. |
| 0:46–0:55 | واكتب: أذكار الصباح، فيعرض لك أذكارها، ومعها زر لفتح الأذكار كاملة. | Write: morning adhkar, and it shows them, with a button to open the full adhkar. |
| 0:55–1:02 | غدًا: «لوحة القيادة» وتوقّع ختمك. | Tomorrow: the Command Center and your completion forecast. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Home «الرئيسية» | card «الرفيق» | hover | text: اسأل رفيقك عن تقدمك | 6.0 s |  |
| 2 | 0:06 | Home | card «الرفيق» | click | text: اسأل رفيقك عن تقدمك | 3.0 s | «الرفيق» opens with a greeting bubble. |
| 3 | 0:09 | Companion «الرفيق» | greeting bubble | hover | text: أهلًا | 4.0 s |  |
| 4 | 0:13 | Companion | box «اكتب رسالتك...» | click | text: اكتب رسالتك... | 0.5 s |  |
| 5 | 0:14 | Companion | message box | type `افتح أوقات الصلاة` | focused:  | 4.0 s |  |
| 6 | 0:19 | Companion | send button «إرسال» | click | name: إرسال | 3.0 s | Send icon at the end of the box (tooltip «إرسال»). Enter also sends. |
| 7 | 0:22 | Companion | reply «وجدت «مواقيت الصلاة» — هل تفتحه؟» | hover | text: وجدت | 5.0 s |  |
| 8 | 0:28 | Companion | button «افتح مواقيت الصلاة» | click | text: افتح مواقيت الصلاة | 3.0 s | «أوقات الصلاة» opens. |
| 9 | 0:31 | Prayer times «أوقات الصلاة» | (hold) | wait |  | 2.5 s |  |
| 10 | 0:34 | Prayer times | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 11 | 0:36 | Companion | message box | click | text: اكتب رسالتك... | 0.5 s |  |
| 12 | 0:37 | Companion | message box | type `كم أنجزت؟` | focused:  | 1.5 s |  |
| 13 | 0:39 | Companion | Enter | key `Enter` |  | 7.0 s | Reply lists mastered pages, hizbs, reading time and schedule status. |
| 14 | 0:46 | Companion | message box | click | text: اكتب رسالتك... | 0.5 s |  |
| 15 | 0:47 | Companion | message box | type `أذكار الصباح` | focused:  | 1.5 s |  |
| 16 | 0:49 | Companion | Enter | key `Enter` |  | 6.0 s | Reply shows the morning adhkar category with an open button. Don't read the adhkar aloud. |
| 17 | 0:55 | Companion | (hold) | wait |  | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اسأل الرفيق أو اطلب فتح قسم | Ask the companion or have it open a section | ጓደኛውን ይጠይቁ ወይም ክፍል እንዲከፍት ይንገሩት |
| 0:06–0:13 | بطاقة «الرفيق» ← الترحيب | Companion card → greeting | የ«ጓደኛ» ካርድ → ሰላምታ |
| 0:13–0:22 | «افتح أوقات الصلاة» ← «إرسال» | “Open prayer times” → Send | «የሶላት ሰዓቶችን ክፈት» → «ላክ» |
| 0:22–0:31 | زر «افتح مواقيت الصلاة» | Button: Open Prayer times | ቁልፍ፦ «የሶላት ሰዓቶችን ክፈት» |
| 0:31–0:36 | «أوقات الصلاة» ← رجوع | Prayer Times → back | «የጸሎት ሰዓቶች» → ተመለስ |
| 0:36–0:46 | «كم أنجزت؟»: تقدّم رحلة الحفظ | “How much have I done?”: your journey | «ምን ያህል ሠራሁ?»፦ የሒፍዝ ጉዞዎ |
| 0:46–0:55 | «أذكار الصباح» | “Morning adhkar” | «የጠዋት አዝካር» |
| 0:55–1:02 | غدًا: «لوحة القيادة» | Tomorrow: the Command Center | ነገ፦ «የመቆጣጠሪያ ሰሌዳ» |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P16 (Low): if a reply fails, the chat can stay in its sending state with the button off.
- STR-P10 (Low): companion replies are fixed Arabic or English text in other app languages.

## Windows vs Android

Same on both; Enter sends on Windows.

## Changed from the syllabus after checking the code

- The reply to «افتح أوقات الصلاة» names the section by its menu title: «وجدت «مواقيت الصلاة» — هل تفتحه؟» with the button «افتح مواقيت الصلاة»; the screen it opens is titled «أوقات الصلاة».
- «كم حفظت؟» isn't one of the progress phrases; the demo asks «كم أنجزت؟», which is. The answer needs a journey in «رحلتي».
- The chat never opens a screen by itself; it offers a button.

Code: lib/screens/companion_chat_screen.dart; lib/widgets/companion_chat_body.dart (companion_chat_hint, send tooltip companion_chat_send, onSubmitted); lib/services/companion_chat_session.dart (greetingForOpen, _tryNavigate/_navigateTo companion_nav_found/companion_nav_open, _progressKeywordsAr, _buildProgressReport, _buildAdhkarReplyForQuery); lib/services/companion_navigation_registry.dart; lib/services/app_feature_registry.dart (prayer_times names).
