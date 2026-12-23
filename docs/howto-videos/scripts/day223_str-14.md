# Day 223 · STR-14 · بطاقات المدرّب وجلسة اليوم / Coach cards, Today's Session and the shortcut grid

Amharic title: የአሰልጣኝ ካርዶች፣ የዛሬው ክፍለ ጊዜ እና የአቋራጭ ፍርግርግ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** على الصفحة الرئيسية بطاقات تقودك إلى أهم أقسام يومك.
- **English:** Home has cards that lead you to the key parts of your day.
- **Amharic (needs native check):** የመነሻ ገጹ ወደ ዕለትዎ ዋና ክፍሎች የሚመሩ ካርዶች አሉት።

## Before recording

- Start layout «الرئيسية» (tabbed Home with the bottom bar «الرئيسية · الأنشطة · الأهداف · الكتاب · المزيد»): side menu → «ملفي والإعدادات» → start screen, as in day 9. Switch back to the Mushaf start after the tabbed days (223-233).
- Never choose a mosque on this profile, so the «مسجدي» card stays hidden. The Home shortcut grid's last tile is the mosques section, which is on hold: keep it out of frame (see the steps) or blur it in the edit.
- Home tab open, scrolled to the top. Arabic. Some prayer or Quran activity in the last days so the coach card shows a stage and bars.
- Dry run: note how many wheel clicks bring the coach card to the top half and the shortcut grid's first two rows to the bottom of the window.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | على الصفحة الرئيسية بطاقات تقودك إلى أهم أقسام يومك. | Home has cards that lead you to the key parts of your day. |
| 0:06–0:14 | هذه بطاقة المدرّب: مرحلتك، ومهمتك التالية، وثلاثة أشرطة: «الصلاة» و«القرآن» و«الأذكار». | This is the coach card: your stage, your next task, and three bars: Prayer, Quran and Adhkar. |
| 0:14–0:21 | اضغطها فتُفتح شاشة «مدرب العبادة» بخطوتك القادمة، ثم ارجع. | Tap it and the Worship Coach screen opens with your next step. Then go back. |
| 0:21–0:31 | وتحتها ثلاث بطاقات: «مُحرّك الحياة» لخطة يومك، و«تدريب الأخلاق»، و«الرفيق» لتسأله عن تقدّمك. | Below it are three cards: Life Engine for your daily plan, Character training, and Companion to ask about your progress. |
| 0:31–0:38 | اضغط «مُحرّك الحياة» لترى خطّتك، ثم ارجع. | Tap Life Engine to see your plan, then go back. |
| 0:38–0:47 | والزر الأخضر الكبير «جلسة اليوم» يجمع ورد يومك: قراءة، وحفظ، ومراجعة، وفهم، وتطبيق، واختبار. | The big green button, Today's Session, gathers your day: reading, memorizing, review, understanding, application and a quiz. |
| 0:47–0:55 | وتحته شبكة اختصارات: «أوقات الصلاة»، و«اتجاه القبلة»، و«حصن المسلم»، و«علاجاتي»، وغيرها. | Under it is a shortcut grid: Prayer Times, Qibla Direction, Daily Adhkar, My medicines and more. |
| 0:55–1:00 | اضغط «التسبيح» مثالًا. وغدًا: محاسبة الوقت والتقدّم. | Tap Tasbih as an example. Tomorrow: time accountability and progress. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Home «الرئيسية» | (hold on the greeting) | wait |  | 3.0 s |  |
| 2 | 0:03 | Home | page | scroll {'direction': 'down', 'clicks': 8} | fraction: [0.5, 0.6] | 2.0 s | Bring the coach card (white text on green, starts «المرحلة …») to the top half. Adjust clicks from the dry run. |
| 3 | 0:06 | Home | coach card stage line «المرحلة …» | hover | text: المرحلة | 7.0 s | Move down over the task line and the three bars while they are named. |
| 4 | 0:15 | Home | coach card | click | text: المرحلة | 3.0 s | «مدرب العبادة» opens. |
| 5 | 0:18 | Worship Coach «مدرب العبادة» | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 3.0 s |  |
| 6 | 0:21 | Home | card «مُحرّك الحياة» | hover | text: مُحرّك الحياة | 3.0 s |  |
| 7 | 0:24 | Home | card «تدريب الأخلاق» | hover | text: تدريب الأخلاق | 3.0 s |  |
| 8 | 0:27 | Home | card «الرفيق» (tagline «اسأل رفيقك عن تقدمك») | hover | text: اسأل رفيقك عن تقدمك | 4.0 s |  |
| 9 | 0:31 | Home | card «مُحرّك الحياة» | click | text: مُحرّك الحياة | 4.0 s | Screen «مُحرّك الحياة» opens. |
| 10 | 0:35 | Life Engine «مُحرّك الحياة» | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 11 | 0:38 | Home | page | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 1.5 s | Stop with «جلسة اليوم» in the middle and the grid's first TWO rows at the bottom edge; the third row (المكتبة التراثية and the mosques tile) must stay below the window. |
| 12 | 0:40 | Home | button «جلسة اليوم» | hover | text: جلسة اليوم | 7.0 s | Hover only: opening it would add a screen this video doesn't need. |
| 13 | 0:47 | Home | tiles «أوقات الصلاة», «اتجاه القبلة», «حصن المسلم», «علاجاتي» | hover | text: أوقات الصلاة | 8.0 s | Move along the first row. Don't scroll further down. |
| 14 | 0:55 | Home | tile «التسبيح» (second row) | click | text: التسبيح | 3.0 s | «التسبيح» opens. |
| 15 | 0:58 | Tasbih «التسبيح» | (hold) | wait |  | 2.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | بطاقات الرئيسية تقودك إلى يومك | Home cards lead you through your day | የመነሻ ካርዶች ወደ ዕለትዎ ይመሩዎታል |
| 0:06–0:14 | المرحلة • المهمة • الصلاة، القرآن، الأذكار | Stage • task • Prayer, Quran, Adhkar | ደረጃ • ተግባር • ሶላት፣ ቁርኣን፣ አዝካር |
| 0:14–0:21 | اضغط البطاقة: «مدرب العبادة» | Tap the card: Worship Coach | ካርዱን ይንኩ፦ «የአምልኮ አሰልጣኝ» |
| 0:21–0:31 | مُحرّك الحياة • تدريب الأخلاق • الرفيق | Life Engine • Character training • Companion | የሕይወት ሞተር • የስነምግባር ልምምድ • ጓደኛ |
| 0:31–0:38 | «مُحرّك الحياة»: خطة يومك | Life Engine: your daily plan | «የሕይወት ሞተር»፦ የዕለት ዕቅድዎ |
| 0:38–0:47 | «جلسة اليوم»: ست خطوات في جلسة واحدة | Today's Session: six steps in one sitting | «የዛሬው ክፍለ ጊዜ»፦ ስድስት ደረጃዎች በአንድ ጊዜ |
| 0:47–0:55 | شبكة الاختصارات | The shortcut grid | የአቋራጭ ፍርግርግ |
| 0:55–1:00 | غدًا: محاسبة الوقت والتقدّم | Tomorrow: time and progress | ነገ፦ ጊዜና እድገት |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P14 (Low): the coach card refreshes as soon as it is tapped, not after you come back, so changes made inside «مدرب العبادة» show only on the next visit.
- STR-P11 (Low): Home cards are forced right-to-left with a left chevron, which looks wrong in English. Not visible in Arabic.

## Windows vs Android

«اتجاه القبلة» has no compass on Windows; it is only named here, not opened.

## Changed from the syllabus after checking the code

- The coach card has no title of its own: it shows the stage line («المرحلة ١: تثبيت الصلوات» etc.); its screen is titled «مدرب العبادة».
- «جلسة اليوم» is only hovered; its six steps are named from daily_session_screen.dart.
- The grid has 10 tiles in 4 columns; the third row holds «المكتبة التراثية» and the mosques tile (on hold), so the shot stops at the first two rows and the narration names only some tiles.
- «الرفيق» is found by its tagline «اسأل رفيقك عن تقدمك» because the word also appears elsewhere on Home.

Code: lib/screens/home_screen.dart (build: WorshipCoachCard, _LifeEngineCard → LifePlanScreen, _AkhlaqCard → AkhlaqHomeScreen, _CompanionChatCard, _MyMosqueCard self-hides, daily_session FilledButton, NavGrid 10 tiles); lib/widgets/worship_coach_card.dart; lib/repositories/worship_coach_repository.dart (_stageLabel); lib/widgets/nav_tile.dart (crossAxisCount 4); lib/screens/daily_session_screen.dart.
