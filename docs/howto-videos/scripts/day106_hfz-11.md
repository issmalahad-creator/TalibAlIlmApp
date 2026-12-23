# Day 106 · HFZ-11 · جلسة اليوم / Today's session checklist

Amharic title: የዛሬ ክፍለ ጊዜ ዝርዝር (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ست خطوات صغيرة كل يوم، وكل خطوة تفتح شاشتها الحقيقية.
- **English:** Six small steps a day, each opening its real screen.
- **Amharic (needs native check):** በቀን ስድስት ትናንሽ እርምጃዎች፤ እያንዳንዱ የራሱን ገጽ ይከፍታል።

## Before recording

- Test profile, Mushaf home, nothing done yet today in «جلسة اليوم» (record before doing any review or marking any page today).
- Clicking «حفظتها» adds a real page to review. On a test profile that's fine; to undo, open the page in «القرآن», click its ✎ and reset it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ست خطوات صغيرة كل يوم، وكل خطوة تفتح شاشتها الحقيقية. | Six small steps a day, and each step opens its real screen. |
| 0:06–0:14 | افتح «جلسة اليوم» من القائمة. في الأعلى زر «جلسة موجّهة بالوقت»، وتحته ست بطاقات. | Open Today's session from the menu. At the top is “Time-Guided Session”, and below it six cards. |
| 0:14–0:22 | الأولى «قراءة»: اقرأ ولو صفحة واحدة، ثم اضغط «أنجزتها» فتظهر علامة خضراء. | The first is Reading: read even one page, then click “Done” and a green check appears. |
| 0:22–0:31 | «الحفظ الجديد» يفتح صفحات «القرآن» بزر «تصفّح القرآن». علّم صفحة بـ«حفظتها» ثم ارجع، فتخضرّ الخطوة. | New Memorization opens the Quran page list with “Browse the Qur'an”. Mark a page “I memorized it”, go back, and the step turns green. |
| 0:31–0:39 | «المراجعة» بزر «ابدأ المراجعة»، و«الفهم» بزر «ابدأ الفهم»، و«التطبيق» بزر «درس اليوم». | Review has “Start Review”, Understanding has “Start Understanding”, and Application has “Today's Lesson”. |
| 0:39–0:46 | والأخيرة «اختبر نفسك» بزر «ابدأ»: سؤال عن الآية التالية. | The last is Test Yourself with “Start”: a question about the next ayah. |
| 0:46–0:54 | رتّبها كما تشاء. وعند إتمام الست يظهر: «أحسنت 🌱 أنجزت جلسة اليوم». | Do them in any order. When all six are done you see: “Well done 🌱 you've completed today's session”. |
| 0:54–1:00 | غدًا: «اختبر نفسك» بالتفصيل. | Tomorrow: Test yourself, in detail. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `جلسة اليوم` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10 | Side menu › search | result «جلسة اليوم» | click | text: جلسة اليوم | 1.5 s | Menu closes and the section opens. |
| 6 | 0:11 | Today's session «جلسة اليوم» | button «جلسة موجّهة بالوقت» | hover | text: جلسة موجّهة بالوقت | 3.0 s |  |
| 7 | 0:16 | Today's session | «أنجزتها» on the «قراءة» card | click | text: أنجزتها | 4.0 s | Button is replaced by a green check. |
| 8 | 0:23 | Today's session | «تصفّح القرآن» on «الحفظ الجديد» | click | text: تصفّح القرآن | 1.5 s |  |
| 9 | 0:25 | Quran pages «القرآن» | first «حفظتها» in the list | click | text: حفظتها | 2.0 s | Snackbar «بارك الله فيك — صفحة N ضمن المراجعة الآن». |
| 10 | 0:28 | Quran pages | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 3.0 s |  |
| 11 | 0:31 | Today's session | «ابدأ المراجعة» | hover | text: ابدأ المراجعة | 2.5 s |  |
| 12 | 0:34 | Today's session | «ابدأ الفهم» | hover | text: ابدأ الفهم | 2.5 s |  |
| 13 | 0:36.5 | Today's session | «درس اليوم» | hover | text: درس اليوم | 2.5 s |  |
| 14 | 0:39 | Today's session | «ابدأ» on the last card «اختبر نفسك» | hover | fraction: [0.15, 0.66] | 7.0 s | Text find «ابدأ» also matches «ابدأ المراجعة»/«ابدأ الفهم»; use the last card's button. Check the position in the dry run. |
| 15 | 0:46 | Today's session | (hold on the list) | wait |  | 14.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ست خطوات يومية | Six daily steps | ስድስት የዕለት እርምጃዎች |
| 0:06–0:14 | «جلسة اليوم»: زر موجّه + ست بطاقات | Today's session: guided button + six cards | የዛሬ ክፍለ ጊዜ፦ የመመሪያ ቁልፍ + ስድስት ካርዶች |
| 0:14–0:22 | «قراءة» ← «أنجزتها» | Reading → “Done” | ንባብ → «ጨርሻለሁ» |
| 0:22–0:31 | «تصفّح القرآن» ← «حفظتها» | “Browse the Qur'an” → “I memorized it” | «ቁርኣንን አስስ» → «ሸምድጃለሁ» |
| 0:31–0:39 | المراجعة • الفهم • التطبيق | Review • Understanding • Application | ክለሳ • መረዳት • ተግባር |
| 0:39–0:46 | «اختبر نفسك» ← «ابدأ» | Test Yourself → “Start” | ራስዎን ይፈትኑ → «ጀምር» |
| 0:46–0:54 | بأي ترتيب • ست = «أحسنت 🌱» | Any order • all six = “Well done 🌱” | በማንኛውም ቅደም ተከተል • ስድስቱም = «ጎበዝ 🌱» |
| 0:54–1:00 | غدًا: «اختبر نفسك» | Tomorrow: Test yourself | ነገ፦ «ራስዎን ይፈትኑ» |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P20 (Low): «أنجزتها» is an honour tick that doesn't open the Mushaf, and done steps lose their button.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Only «قراءة» and «الحفظ الجديد» are done on camera; the other buttons are pointed at (each has its own video).

Code: lib/screens/daily_session_screen.dart (_load, openers, step keys step_*_title/subtitle/action, guided_session_by_time_action, session_all_done_message); lib/screens/quran_browse_screen.dart (qb_title, qb_memorized_btn, qb_marked_snack).
