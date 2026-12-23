# Day 222 · STR-13 · بطاقات الرفيق والصلاة والرحلة / Companion, prayer countdown, journey and review cards

Amharic title: የጓደኛ፣ የሶላት ቆጠራ፣ የጉዞና የክለሳ ካርዶች (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ماذا تفعل الآن؟ بطاقات الرئيسية تقترح عليك الخطوة التالية.
- **English:** What should you do now? The Home cards suggest your next step.
- **Amharic (needs native check):** አሁን ምን ያድርጉ? የመነሻው ካርዶች ቀጣዩን እርምጃ ይጠቁሙዎታል።

## Before recording

- Tabbed layout, app open on the Home tab, Arabic.
- Location set (Prayer Times → choose the city by hand on Windows), or the prayer card stays hidden.
- At least one review item due today (for example the Wasitiyyah passage or the usul card from earlier videos), or the «مراجعتك اليوم» card is hidden; then skip that step.
- Dry run: note what «ابدأ الآن» opens today (it follows the companion's suggestion).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ماذا تفعل الآن؟ بطاقات الرئيسية تقترح عليك الخطوة التالية. | What should you do now? The Home cards suggest your next step. |
| 0:06–0:14 | انزل قليلًا إلى «رفيق طالب العلم». اضغط «ابدأ الآن»: تُفتح المهمة المقترحة. ارجع. | Scroll a little to “Talib al-Ilm's Companion”. Tap “Start Now”: the suggested task opens. Go back. |
| 0:14–0:21 | واضغط «تحدث مع الرفيق»: تُفتح المحادثة لتسأله. ارجع. | Tap “Chat with Companion”: the chat opens so you can ask. Go back. |
| 0:21–0:30 | بطاقة الصلاة: اسم الصلاة القادمة وعدّ تنازلي حيّ بالساعات والدقائق والثواني، ووقتها بجانبه. | The prayer card: the next prayer's name and a live countdown in hours, minutes and seconds, with its time beside it. |
| 0:30–0:37 | علامتا «القرآن» و«الأذكار» تبيّنان ما أنجزت اليوم. واضغط «القبلة» لفتح اتجاهها. ارجع. | The “Qur'an” and “Adhkar” marks show what you've done today. Tap “Qibla” to open its direction. Go back. |
| 0:37–0:46 | بطاقة «رحلتك اليومية» تقترح ما يناسب الوقت، مثل أذكار الصباح، ومدّتها بالدقائق. اضغطها: تُفتح القائمة. ارجع. | The “Your daily journey” card suggests what fits the time, like the morning adhkar, and how many minutes. Tap it: the list opens. Go back. |
| 0:46–0:53 | وبطاقة «مراجعتك اليوم» تظهر حين يستحق شيء المراجعة، مع عدده. | The “Today's Review” card shows when something is due, with how many. |
| 0:53–0:58 | اضغطها: تُفتح كل مراجعاتك المستحقة في مكان واحد. | Tap it: all your due reviews open in one place. |
| 0:58–1:04 | غدًا: بطاقات المدرّب وجلسة اليوم. | Tomorrow: the coach cards and Today's Session. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Home «الرئيسية» | (hold) | wait |  | 5.0 s |  |
| 2 | 0:05 | Home | page | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 1.5 s | Bring «رفيق طالب العلم» and the prayer card into view. |
| 3 | 0:07 | Home | companion card «رفيق طالب العلم» → «ابدأ الآن» | click | text: ابدأ الآن | 4.0 s | Opens the suggested task (Mushaf or a review). |
| 4 | 0:11.5 | Suggested task | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 5 | 0:14 | Home | button «تحدث مع الرفيق» | click | text: تحدث مع الرفيق | 4.0 s |  |
| 6 | 0:18.5 | Companion chat | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 7 | 0:21 | Home | prayer card: «{الصلاة} بعد», countdown HH:MM:SS and «(time)» | hover | fraction: [0.6, 0.55] | 8.5 s | PLACEHOLDER position over the countdown (dry run); a text find on «بعد» is too loose. The countdown ticks every second. |
| 8 | 0:30 | Home | status marks «القرآن» and «الأذكار» | hover | text: الأذكار | 2.5 s |  |
| 9 | 0:33 | Home | «القبلة» on the prayer card | click | text: القبلة | 2.0 s | Qibla screen opens (bearing only on Windows). |
| 10 | 0:35.5 | Qibla | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 11 | 0:37.5 | Home | page | scroll {'direction': 'down', 'clicks': 2} | fraction: [0.5, 0.6] | 1.0 s |  |
| 12 | 0:39 | Home | card «رحلتك اليومية» (e.g. «أذكار الصباح», «⏱ ~n دقائق فقط») | click | text: رحلتك اليومية | 4.0 s | The adhkar list for that time opens. |
| 13 | 0:43.5 | Adhkar list | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 14 | 0:46 | Home | card «مراجعتك اليوم» with «n عنصرًا يستحق المراجعة» | hover | text: يستحق المراجعة | 6.5 s | Hidden when nothing is due: then hold on the page. |
| 15 | 0:53 | Home | card «مراجعتك اليوم» | click | text: يستحق المراجعة | 5.0 s | «مراجعتك اليوم» opens with every due section. |
| 16 | 0:58 | Today's Review «مراجعتك اليوم» | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | البطاقات تقترح خطوتك التالية | The cards suggest your next step | ካርዶቹ ቀጣዩን እርምጃ ይጠቁማሉ |
| 0:06–0:14 | «رفيق طالب العلم» ← «ابدأ الآن» | “Companion” → “Start Now” | «ጓደኛ» → «አሁን ጀምር» |
| 0:14–0:21 | «تحدث مع الرفيق» | “Chat with Companion” | «ከጓደኛ ጋር ይወያዩ» |
| 0:21–0:30 | الصلاة القادمة وعدّ تنازلي حيّ | Next prayer and a live countdown | ቀጣዩ ሶላትና ቀጥታ ቆጠራ |
| 0:30–0:37 | «القرآن» • «الأذكار» • «القبلة» | “Qur'an” • “Adhkar” • “Qibla” | «ቁርኣን» • «አዝካር» • «ቂብላ» |
| 0:37–0:46 | «رحلتك اليومية» ← القائمة | “Your daily journey” → the list | «የዕለት ጉዞህ» → ዝርዝሩ |
| 0:46–0:53 | «مراجعتك اليوم» حين يستحق شيء | “Today's Review” when something is due | «የዛሬ ክለሳዎ» የደረሰ ሲኖር |
| 0:53–0:58 | كل المراجعات في مكان واحد | All due reviews in one place | ሁሉም ክለሳዎች በአንድ ቦታ |
| 0:58–1:04 | غدًا: المدرّب وجلسة اليوم | Tomorrow: coach and Today's Session | ነገ፦ አሰልጣኙና የዛሬ ክፍለ ጊዜ |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P16 (Low): the companion chat can stay on “sending” after an error.
- STR-P10 (Low): «رحلتك اليومية» labels such as «أذكار الصباح» are Arabic in every language.

## Windows vs Android

The prayer card is hidden until a location is set; on Windows set the city by hand. «القبلة» shows only the bearing on Windows (no compass).

## Changed from the syllabus after checking the code

- «القرآن» and «الأذكار» on the prayer card are status marks (ticked when done today), not buttons; only «القبلة» and the countdown area are tappable (the countdown opens Prayer Times).
- The countdown line reads «{prayer} بعد» with HH:MM:SS and the time in brackets.
- The review card reads «مراجعتك اليوم» / «{n} عنصرًا يستحق المراجعة» and shows only when something is due.

Code: lib/widgets/companion_card.dart (companion_caption_prefix, companion_start_now → _onStart, companion_chat_with_him → _onChat); lib/widgets/daily_companion_card.dart (_available needs a location, after_prayer_suffix, _countdown, _StatusChip consistency_quran_label / consistency_dhikr_label, qibla_word_label → onOpenQibla, countdown InkWell → onOpenPrayerTimes); lib/widgets/daily_journey_card.dart (x_daily_journey, x_only_minutes → AdhkarCategoryScreen); lib/widgets/knowledge_review_entry_card.dart (knowledge_review_title, x_due_items); lib/screens/home_screen.dart (card order).
