# Day 244 · STR-32 · الدعم والتواصل / Support and FAQ

Amharic title: ድጋፍና ግንኙነት (needs native check)

Length: about 68 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** في آخر حلقة من السلسلة: صفحة الدعم، لتصلنا رسالتك ونسمع رأيك.
- **English:** In the last video of the series: the Support page, so your message reaches us.
- **Amharic (needs native check):** በተከታታዩ የመጨረሻ ክፍል፦ መልእክትዎ እንዲደርሰን የድጋፍ ገጹ።

## Before recording

- Start layout back to the Mushaf (default): app opens on the Mushaf home, Arabic, toolbar showing. Sections open from «كل الأقسام» → search box, the standard way.
- Use the build made with the private config (real Telegram bot): the line «نموذج التواصل غير مفعّل في هذه النسخة…» must NOT show and «إرسال» must be active. If the line shows, this is the wrong build: rebuild with the private config before recording.
- The message really reaches the admin Telegram chats: type the test text from the steps so the admins know it came from the recording.
- Online, so the FAQ feed loads. If the feed has its own questions, click the first one instead of the built-in «كيف أغيّر لغة التطبيق؟».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | في آخر حلقة من السلسلة: صفحة الدعم، لتصلنا رسالتك ونسمع رأيك. | In the last video of the series: the Support page, so your message reaches us. |
| 0:07–0:13 | افتح «كل الأقسام»، واكتب «الدعم»، ثم اضغط «الدعم والتواصل». | Open All sections, type 'support', then tap Support & contact. |
| 0:13–0:21 | في الأعلى: «هذا التطبيق وقفٌ لوجه الله تعالى»، أُعدّ بلا مقابل. | At the top: this app is a waqf, for the sake of Allah, built without charge. |
| 0:21–0:31 | تحت «تواصل معنا» اكتب مشكلة أو اقتراحًا أو سؤالًا، ثم اضغط «إرسال»: تصل رسالتك مباشرة إلى المشرفين. | Under Contact Us write a problem, a suggestion or a question, then tap Send: it goes straight to the maintainers. |
| 0:31–0:37 | إن نجح الإرسال ظهر «تم إرسال رسالتك»، وإن تعذّر بقي نصّك لتعيد المحاولة. | If it's sent you see 'Your message was sent'; if not, your text stays so you can try again. |
| 0:37–0:45 | وفي «الأسئلة الشائعة» اضغط أي سؤال ليظهر جوابه، مثل: «كيف أغيّر لغة التطبيق؟». | In Frequently Asked Questions tap any question to see its answer, such as how to change the app language. |
| 0:45–0:53 | وبهذا تمّت السلسلة: من المصحف والحفظ، إلى العلم والأذكار والإعدادات، خطوة كل يوم. | And so the series is complete: from the Mushaf and hifz to knowledge, adhkar and settings, one step a day. |
| 0:53–1:01 | شكرًا لأنك تعلّمت معنا. شارك التطبيق مع من تحب، وأرسل لنا رأيك من هذه الصفحة. | Thank you for learning with us. Share the app with those you love, and send us your thoughts from this page. |
| 1:01–1:08 | نسأل الله أن ينفعك بما تعلّمت، وأن يجعل هذا العمل خالصًا لوجهه. في أمان الله. | We ask Allah to benefit you through what you learned and to make this work sincerely for Him. Go in Allah's care. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 7.0 s |  |
| 2 | 0:07 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:08 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم | 0.5 s |  |
| 4 | 0:09 | Side menu | search box | type `الدعم` | focused:  | 1.0 s |  |
| 5 | 0:10 | Side menu › search | result «الدعم والتواصل» | click | text: الدعم والتواصل | 2.0 s |  |
| 6 | 0:12 | Support «الدعم والأسئلة الشائعة» | intro card «هذا التطبيق وقفٌ لوجه الله تعالى» | hover | text: هذا التطبيق وقفٌ لوجه الله تعالى | 9.0 s |  |
| 7 | 0:21 | Support | message box «اكتب رسالتك هنا…» under «تواصل معنا» | click | text: اكتب رسالتك هنا | 1.0 s |  |
| 8 | 0:22 | Support | message box | type `رسالة تجريبية من تسجيل فيديو الشرح الأخير: جزاكم الله خيرًا على التطبيق.` | focused:  | 5.0 s |  |
| 9 | 0:27 | Support | «إرسال» | click | text: إرسال | 4.0 s | Button shows «جارٍ الإرسال...» for a moment. |
| 10 | 0:31 | Support | SnackBar «تم إرسال رسالتك، جزاك الله خيراً» | wait_for | text: تم إرسال رسالتك | 6.0 s | If «تعذر الإرسال…» shows instead, the text stays in the box; keep recording, the narration covers both. |
| 11 | 0:37 | Support | page | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 1.5 s |  |
| 12 | 0:39 | Support › «الأسئلة الشائعة» | question «كيف أغيّر لغة التطبيق؟» | click | text: كيف أغيّر لغة التطبيق؟ | 6.0 s | Built-in answer when the feed is empty; with a real feed, click its first question. The answer folds open. |
| 13 | 0:45 | Support | page | scroll {'direction': 'up', 'clicks': 8} | fraction: [0.5, 0.6] | 2.0 s |  |
| 14 | 0:47 | Support | intro card «هذا التطبيق وقفٌ لوجه الله تعالى» (closing shot) | hover | text: هذا التطبيق وقفٌ لوجه الله تعالى | 14.0 s |  |
| 15 | 1:01 | Support | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 16 | 1:03 | Mushaf (home) | (hold on the Mushaf: end of the series) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | آخر حلقة: الدعم والتواصل | Last video: support and contact | የመጨረሻ ክፍል፦ ድጋፍና ግንኙነት |
| 0:07–0:13 | «كل الأقسام» ← «الدعم والتواصل» | All sections → Support & contact | «ሁሉም ክፍሎች» → «ድጋፍና ግንኙነት» |
| 0:13–0:21 | «هذا التطبيق وقفٌ لوجه الله تعالى» | This app is a waqf for Allah | «ይህ መተግበሪያ ለአላህ ብሎ የተሰጠ ዋቅፍ ነው» |
| 0:21–0:31 | «تواصل معنا» ← «إرسال» | Contact Us → Send | «ያግኙን» → «ላክ» |
| 0:31–0:37 | «تم إرسال رسالتك» | Your message was sent | «መልእክትዎ ተልኳል» |
| 0:37–0:45 | «الأسئلة الشائعة» | Frequently Asked Questions | «ተደጋግመው የሚጠየቁ ጥያቄዎች» |
| 0:45–0:53 | تمّت السلسلة، خطوة كل يوم | The series is complete, a step a day | ተከታታዩ ተጠናቀቀ፣ በቀን አንድ እርምጃ |
| 0:53–1:01 | شكرًا لأنك تعلّمت معنا | Thank you for learning with us | ከእኛ ጋር ስለተማሩ እናመሰግናለን |
| 1:01–1:08 | في أمان الله | Go in Allah's care | በአላህ ጥበቃ ይሁኑ |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P3 (High): support form always failed and the FAQ was empty on builds with the example config — fixed on master f337aeb (merged PR #20: honest notice, Send off, built-in FAQ).

## Windows vs Android

Same on both. On a build without the private config the screen says the form isn't set up and «إرسال» stays off.

## Changed from the syllabus after checking the code

- The app bar reads «الدعم والأسئلة الشائعة»; the menu entry is «الدعم والتواصل».
- PR #20 (merged): on a build without a real bot, the notice «نموذج التواصل غير مفعّل في هذه النسخة…» shows and «إرسال» is disabled; a failed send keeps the typed text; an empty feed shows two built-in answers («كيف أغيّر لغة التطبيق؟», «كيف أرى شرح استخدام التطبيق مرة أخرى؟»).
- Last video: the final three segments close the series instead of pointing to tomorrow.
- Friday check: confirm the Lenovo's build has the private config (STR-P3/STR-P27), or this day films the not-set-up notice.

Code: lib/screens/support_screen.dart (support_title, support_intro_title/body, contact_us_header, support_form_not_set_up when !TelegramService.configured, support_message_hint, send_action/sending_in_progress, support_send_success/failure, faq_header, faqWithFallback faq_builtin_language/tour); lib/services/telegram_service.dart (configured); lib/services/app_feature_registry.dart feat_support.
