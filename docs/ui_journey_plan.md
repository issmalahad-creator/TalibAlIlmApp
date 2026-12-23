# One-person journey through Talib Al-Ilm (plan)

Asked by Ismail on 2026-12-19: the click-through walk presses buttons one screen at a time, so it can miss real use. The journey plays **one user from the first open** and does what a real student does, then comes back to check that what he saved is still there.

Run it on the Lenovo with `py tool\ui_checker\talib_checker.py --journey --record` (see `tool/ui_checker/RUN.md`). It backs up the app's data first and puts it back at the end, as the walk does.

## The person

**أحمد**: A new student who installs Talib Al-Ilm on Windows, picks Arabic, and in one sitting sets up memorization, his day, his worship and his reading, then checks that what he saved is still there. Everything he types carries «رحلة الفحص {stamp}» (the time of the run), so the checks find his own entries.

## The flows, in order

Each flow ends as **passed** (every required step worked and the saved state shows), **failed** (it reached the screen but a step or check failed) or **not reached** (the section or its first control could not be reached). Optional steps never fail a flow.

| # | Flow | Syllabus | What he does | How it checks |
|---|---|---|---|---|
| 1 | أول تشغيل: اللغة والشرائح — First open: language and welcome slides | STR-1, STR-2, STR-3 | «العربية», «التالي», «ابدأ الآن» | sees «اختر لغتك»; sees «كل الأقسام» |
| 2 | المصحف: الانتقال إلى سورة — Mushaf: go to a surah | RDR-1, RDR-5 | key ^g, types «الكهف», «الكهف» | sees «انتقل إلى»; sees «الكهف» |
| 3 | المصحف: علامة على الصفحة — Mushaf: bookmark the page | RDR-16, RDR-17 | «ضع علامة على هذه الصفحة», «أخضر», «ضع علامة على هذه الصفحة», «إزالة العلامة» | sees «العلامات المرجعية» |
| 4 | المصحف: الاستماع للآية — Mushaf: listen | RDR-14 | «الاستماع للآية», «تشغيل / إيقاف مؤقت», «إيقاف التلاوة» | sees «إيقاف التلاوة»; «إيقاف التلاوة» gone |
| 5 | المصحف: وضع التجويد — Mushaf: tajweed colours on and off | RDR-19 | «الفهرس», «الخصائص», «وضع التجويد», «الفهرس», «الخصائص», «وضع التجويد» | sees «تجويد» |
| 6 | إنشاء ختمة باسم وتذكير — Create a khatma with a name and reminder | QTL-1, QTL-3, RDR-21, RDR-22 | «الختمات», «إنشاء الخطة», «30 يومًا», types «ختمة {test_text}», «الوقت», «حسنًا», «إنشاء الخطة» | sees «ختمة {test_text}» |
| 7 | الحفظ: تعليم سورة وتسجيل اليوم — Hifz: tick a surah and log today | HFZ-1, HFZ-2 | opens «hifz», types «الملك», «الملك», «سجّلت اليوم» | sees «تم تسجيل اليوم» |
| 8 | جدول الحفظ: اختيار خطة وبدؤها — Hifz schedule: choose and start a plan | HFZ-3, HFZ-4 | opens «hifz_schedule», «من الناس», «19 شهرًا», «ابدأ الخطة اليوم», «تعديل الخطة», opens «hifz_schedule» | sees «ورد اليوم» |
| 9 | وقت الحفظ: جلسة موجّهة بالوقت — Hifz time: a guided session by minutes | HFZ-13, HFZ-14 | opens «daily_session», «جلسة موجّهة بالوقت», «45 د», «ابدأ الجلسة» | sees «حفظ جديد» |
| 10 | جلسة اليوم: القراءة وحفظ صفحة — Today's session: reading done, mark a page | HFZ-11, QTL-21, HFZ-7 | opens «daily_session», «أنجزتها», «تصفّح القرآن», «حفظتها», opens «daily_session» | sees «ضمن المراجعة»; «أنجزتها» gone |
| 11 | مراجعة الحفظ والتقييم — Daily review and rating | HFZ-8, HFZ-10 | opens «review», «ممتاز» | sees «قيّم مراجعتك» |
| 12 | اختبر نفسك: ما الآية التالية؟ — Self-quiz: what comes next? | HFZ-12 | opens «daily_session», «ابدأ», «تلميح كلمة», «أظهر الإجابة كاملة», «كنت أعرفها» | sees «ما الآية التالية؟» |
| 13 | رحلتي: البدء وتكليف اليوم — My journey: start it and today's assignment | HFZ-15, HFZ-16, HFZ-17 | opens «journey», «متوسط», types «{test_text}», «ابدأ رحلتي», «أعِد التخطيط», «أكمل بوتيرتي الحالية», opens «journey» | sees «تكليف اليوم» |
| 14 | الورد اليومي: الاستغفار — Today's wird: count istighfar | QTL-19 | opens «wird», «الاستغفار», opens «wird» | sees «/ 100» |
| 15 | مهام اليوم: إضافة مهمة بوقت — Tasks: add a task with a time | STR-16, STR-17 | opens «daily_tasks», «مهمة جديدة», types «مهمة {test_text}», «بدون وقت محدد», «حسنًا», «إضافة المهمة», opens «daily_tasks» | sees «مهمة {test_text}» |
| 16 | الأنشطة: إضافة نشاط — Activities: add an activity | STR-18 | opens «activities», «إضافة نشاط», types «نشاط {test_text}», «إضافة», opens «activities» | sees «نشاط {test_text}» |
| 17 | الأهداف: هدف جديد وخطوة — Goals: a new goal and one step | STR-19 | opens «goals», «هدف جديد», types «هدف {test_text}», types «5», «حفظ», opens «goals» | sees «هدف {test_text}» |
| 18 | وقتي: تسجيل الساعات — My time: log today's hours | WSH-35 | opens «time_awareness», types «7», types «2», «حفظ» | sees «استفدت» |
| 19 | الأذكار: قراءة الذكر والعدّ — Adhkar: read and count | WSH-9, WSH-10 | opens «adhkar», «أذكار الصباح والمساء» | sees «أذكار الصباح» |
| 20 | التسبيح: عبارة وهدف وعدّ — Tasbih: phrase, target, count | WSH-17 | opens «tasbih», «سبحان الله», «33» | sees «3» |
| 21 | مواقيت الصلاة: اختيار المدينة — Prayer times: pick a city | WSH-1, WSH-3, WSH-4 | opens «prayer_times», «اختر مدينتك», types «أديس», «أديس أبابا», opens «prayer_times» | sees «القادم» |
| 22 | رفيق الصلاة: تسجيل صلاة الفجر — Prayer log: log Fajr | WSH-19 | opens «salah», «الفجر», «صليتها في وقتها» | sees «صليتها في وقتها» |
| 23 | الرقية: النسخ مع المصدر — Ruqya: copy with source | WSH-15, WSH-16 | opens «ruqya», «انسخ مع المصدر» | sees «رقية صحيحة»; sees «نُسخ مع مصدره» |
| 24 | أسماء الله الحسنى: فتح اسم ونسخه — Names of Allah: open a name and copy it | WSH-27 | opens «asma_husna», «الرحمن», «انسخ مع المصدر» | sees «نُسخ مع مصدره» |
| 25 | مكتبة التراث: كتاب وتظليل وملاحظة — Heritage library: a book, a highlight, a note | LIB-1, LIB-2, LIB-4, LIB-6, LIB-10, LIB-11 | opens «turath_library», types «رياض الصالحين», key {ENTER}, «رياض الصالحين», «اقرأ», «أضف ملاحظة», types «{test_text}» | sees «رياض الصالحين» |
| 26 | الأربعون النووية: حفظ حديث — Forty Hadith: mark one memorized | KNW-1 | opens «hadith», «الحديث 1», «حفظته» | sees «من 42» |
| 27 | شجرة الفقه: فتح باب — Fiqh tree: open a chapter | KNW-15, KNW-16 | opens «fiqh_tree», «الطهارة» | sees «المياه» |
| 28 | ملفي والإعدادات: حجم الخط — Profile and settings: font size | STR-22, STR-23, STR-24 | opens «profile», «كبير», «عادي» | sees «حجم الخط» |
| 29 | التنبيهات: إشعار تجريبي وصوت الأذان — Notifications: test notification and adhan sound | STR-25, STR-26 | opens «notification_settings», «أرسل إشعارًا تجريبيًا», «تجربة صوت الأذان», «إيقاف» | sees «إيقاف»; sees «تجربة صوت الأذان» |
| 30 | النسخة الاحتياطية: الشاشة فقط — Backup: screen only | STR-30 | opens «backup» | sees «احفظ نسخة الآن»; sees «استعادة من ملف» (Looks only: saving a backup opens the system share sheet and restoring needs a file picker; both leave the app.) |
| 31 | التنزيلات والمساحة: الشاشة فقط — Downloads and storage: screen only | STR-31 | opens «downloads» | sees «تستخدم التنزيلات» (Looks only: no pack is downloaded (size and network).) |

Flows that save something (hifz plan, journey, wird, task, activity, goal, prayer city) leave the screen and open it again before the last check.

## What the journey can't reach, and why

- **مساجدنا (KNW-28 to KNW-30)**: on hold by Ismail's decision of 2026-12-19; not opened.
- **Compass and AR qibla (WSH-7, WSH-8)**: phone sensors and camera; a Windows PC has none.
- **Location by GPS (WSH-1 permission dialog)**: Windows has no GPS here; the journey picks a city instead.
- **Saving and restoring a backup (STR-30 steps 2 to 5)**: opens the system share sheet or a file picker outside the app.
- **Adding a PDF, importing a voice (LIB-29, voice menu)**: needs the Windows file picker.
- **Audio library episodes (QTL-26, LIB-32)**: open YouTube in the browser on Windows.
- **Downloading packs and recitations (STR-31, QTL-14)**: large downloads over the network; the screens are only opened.
- **Companion chat (STR-33)**: needs its online service.
- **Hifz teacher Excel export (HFZ-22)**: saves a file outside the app.
- **A reminder actually firing at its time (STR-26, WSH-13)**: the journey can't wait for the clock; it sends a test notification instead.
- **Android-only system screens (permissions, exact alarms)**: the journey runs on Windows.

## How it stays honest

- Steps find controls by their visible label (UI Automation). A position is used only where a flow says `fallback`, and the step log says so.
- After the run, `report.md` has a Journey section (one line per flow) and `journey.json` has every step.
- Log lines from the Windows engine's accessibility bridge (`Failed to update ui::AXTree`) and from a server the PC can't reach are counted separately and never fail a step.
- If the checker can't get back to the side menu, it records which screen it was stuck on (its visible labels and a screenshot) instead of restarting silently.

## Adding a flow

Flows live in `tool/ui_checker/journey.json`; `steps_help` there lists every step type. `python -m pytest tool/tests` checks the file (known sections, one action per step, every flow has a required check). Use the labels from `/mnt/project-files/talib-howto/syllabus.json` (the how-to syllabus, 244 entries) so the journey and the how-to videos say the same thing.
