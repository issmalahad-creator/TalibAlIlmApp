# Day 232 · STR-34 · لوحة القيادة / The Command Center

Amharic title: የመቆጣጠሪያ ሰሌዳ (needs native check)

Length: about 56 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** خطة يومك، ومتى تختم، وأين تحتاج جهدًا: كلها في لوحة واحدة.
- **English:** Your plan for today, when you'll finish, and where to push: all on one board.
- **Amharic (needs native check):** የዛሬ ዕቅድዎ፣ መቼ እንደሚጨርሱ፣ የት ጥረት እንደሚያስፈልግ፦ ሁሉም በአንድ ሰሌዳ።

## Before recording

- Start layout «الرئيسية» (tabbed Home with the bottom bar «الرئيسية · الأنشطة · الأهداف · الكتاب · المزيد»): side menu → «ملفي والإعدادات» → start screen, as in day 9. Switch back to the Mushaf start after the tabbed days (223-233).
- A memorization journey in «رحلتي» with a couple of weeks of recorded hifz days, so «توقّع ختمك» shows dates (with too little data it shows the 'not enough data yet' text, which is also fine to record).
- Start on Home; the side menu opens from the bottom tab «المزيد».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | خطة يومك، ومتى تختم، وأين تحتاج جهدًا: كلها في لوحة واحدة. | Your plan for today, when you'll finish, and where to push: all on one board. |
| 0:06–0:14 | اضغط «المزيد» في الأسفل، وابحث عن «رحلتي» وافتحها. ثم اضغط زر «لوحة القيادة». | Tap More at the bottom, search for My Journey and open it. Then tap the Command Center button. |
| 0:14–0:23 | أولًا «خطتك اليوم محسوبة بذكاء»: توزيع تجريبي لدقائق اليوم على مهامك، لا يُلزمك بشيء. | First, Today's Plan, Calculated Smartly: a trial split of today's minutes across your tasks. It commits you to nothing. |
| 0:23–0:33 | ثم «توقّع ختمك»: أفضل حالة، والمتوقَّع، وأسوأ حالة، مبنيّة على أيام حفظك المسجّلة فعلًا. | Then Your Completion Forecast: best case, expected and worst case, built on the hifz days you actually recorded. |
| 0:33–0:42 | وانزل إلى الأعمدة: «إتقان القرآن»، و«استمرارية الأذكار»، و«مراجعات معرفية مستحقة». | Scroll to the pillars: Quran Mastery, Adhkar Streak and Knowledge Reviews Due. |
| 0:42–0:50 | اللوحة للقراءة فقط: تغيّر أرقامها حين تحفظ وتراجع وتذكر الله. | The board is read-only: its numbers change as you memorize, review and keep your adhkar. |
| 0:50–0:56 | غدًا: موضوع من دليل المسلم الجديد. | Tomorrow: a topic from the New Muslim guide. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Home «الرئيسية» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Home | bottom tab «المزيد» | click | text: المزيد | 1.5 s | Side menu opens. |
| 3 | 0:08 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم | 0.5 s |  |
| 4 | 0:09 | Side menu | search box | type `رحلتي` | focused:  | 1.0 s |  |
| 5 | 0:10 | Side menu › search | result «رحلتي» | click | text: رحلتي | 2.0 s | Click the result row, not the typed text in the box. |
| 6 | 0:12 | My Journey «رحلتي» | button «لوحة القيادة» | click | text: لوحة القيادة | 2.0 s | Scroll down first if the button is below the fold (it follows «🎯 رسالتي»). |
| 7 | 0:14 | Command Center «لوحة القيادة» | card «خطتك اليوم محسوبة بذكاء» | hover | text: خطتك اليوم محسوبة بذكاء | 9.0 s | «جاري حساب لوحتك...» shows for a moment first. |
| 8 | 0:23 | Command Center | card «توقّع ختمك» | hover | text: توقّع ختمك | 3.0 s |  |
| 9 | 0:26 | Command Center | «أفضل حالة / المتوقَّع / أسوأ حالة» | hover | text: المتوقَّع | 7.0 s |  |
| 10 | 0:33 | Command Center | page | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 1.5 s |  |
| 11 | 0:35 | Command Center | pillar «إتقان القرآن» | hover | text: إتقان القرآن | 2.5 s |  |
| 12 | 0:37 | Command Center | pillar «استمرارية الأذكار» | hover | text: استمرارية الأذكار | 2.5 s |  |
| 13 | 0:39 | Command Center | pillar «مراجعات معرفية مستحقة» | hover | text: مراجعات معرفية مستحقة | 3.0 s |  |
| 14 | 0:42 | Command Center | (hold) | wait |  | 14.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | خطتك • ختمك • نقاط قوتك | Your plan • your finish • your pillars | ዕቅድዎ • ማጠናቀቂያዎ • ምሰሶዎችዎ |
| 0:06–0:14 | «المزيد» ← «رحلتي» ← «لوحة القيادة» | More → My Journey → Command Center | «ተጨማሪ» → «ጉዞዬ» → «የቁጥጥር ማዕከል» |
| 0:14–0:23 | «خطتك اليوم محسوبة بذكاء» | Today's Plan, Calculated Smartly | «የዛሬው እቅድዎ በብልህነት የተሰላ ነው» |
| 0:23–0:33 | «توقّع ختمك»: أفضل • متوقَّع • أسوأ | Forecast: best • expected • worst | ትንበያ፦ ምርጥ • የሚጠበቀው • መጥፎ |
| 0:33–0:42 | إتقان القرآن • استمرارية الأذكار • مراجعات | Quran Mastery • Adhkar Streak • Reviews Due | የቁርኣን ብቃት • የአዝካር ተከታታይነት • ክለሳዎች |
| 0:42–0:50 | للقراءة فقط | Read-only | ለንባብ ብቻ |
| 0:50–0:56 | غدًا: دليل المسلم الجديد | Tomorrow: the New Muslim guide | ነገ፦ የአዲስ ሙስሊም መመሪያ |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P10 (Low): phase titles on this board are fixed Arabic text in other languages.
- STR-P18 (Low): in the tabbed layout the menu pushes screens on top; not an issue for «رحلتي», which is not a tab.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Reached through the side menu search («رحلتي») instead of the Quran group, which is the standard way; in the tabbed layout the menu opens from «المزيد».
- With too few recorded hifz days the forecast card shows a 'not enough data yet' message instead of dates.
- Draft PR #25 changes «رحلتي» (adds «تعديل الخطة», fixes «كثّف»), not this board; the button «لوحة القيادة» stays.

Code: lib/screens/command_center_screen.dart (todays_plan_smart_title, trial_allocation_suffix, forecast_card_title and labels, forecast_basis_note, quran_mastery_label, adhkar_streak_label, due_knowledge_reviews_label); lib/screens/journey_screen.dart L439 (command_center_label); lib/screens/main_shell.dart («المزيد» opens the drawer).
