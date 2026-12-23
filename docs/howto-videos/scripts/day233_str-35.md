# Day 233 · STR-35 · موضوع في دليل المسلم الجديد / New Muslim guide topic

Amharic title: በአዲስ ሙስሊም መመሪያ ውስጥ ያለ ርዕስ (needs native check)

Length: about 56 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أساسيات العبادة خطوة بخطوة، بالعربية والإنجليزية والأمهرية.
- **English:** The basics of worship step by step, in Arabic, English and Amharic.
- **Amharic (needs native check):** የአምልኮ መሠረታዊ ነገሮች ደረጃ በደረጃ፣ በዐረብኛ፣ በእንግሊዝኛና በአማርኛ።

Sources:
- No text quoted. The wudu steps are shown on screen only (lib/data/new_muslim_guide.dart, written as simplified beginner steps); the narration does not read them or state any ruling.

## Before recording

- Start layout «الرئيسية» (tabbed Home with the bottom bar «الرئيسية · الأنشطة · الأهداف · الكتاب · المزيد»): side menu → «ملفي والإعدادات» → start screen, as in day 9. Switch back to the Mushaf start after the tabbed days (223-233).
- Home tab, Arabic. After this day, switch the start layout back to the Mushaf (days 234-244 start there).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | أساسيات العبادة خطوة بخطوة، بالعربية والإنجليزية والأمهرية. | The basics of worship step by step, in Arabic, English and Amharic. |
| 0:06–0:14 | اضغط «المزيد»، وابحث عن «دليل المسلم الجديد» وافتحه. تحت كل موضوع عدد خطواته. | Tap More, search for New Muslim guide and open it. Each topic shows its number of steps. |
| 0:14–0:20 | اضغط موضوع «الوضوء». | Tap the Wudu topic. |
| 0:20–0:27 | في الأعلى رسم توضيحي للموضوع، وتحته شريط اللغات. | At the top is a diagram of the topic, with the language bar below it. |
| 0:27–0:35 | ثم الخطوات مرقّمة بالترتيب. انزل لتقرأها واحدة بعد أخرى. | Then the steps, numbered in order. Scroll down to read them one by one. |
| 0:35–0:41 | اضغط English: تتحوّل الخطوات والعنوان إلى الإنجليزية. | Tap English: the steps and the title switch to English. |
| 0:41–0:50 | واضغط አማርኛ: تظهر الخطوات بالأمهرية، مع تنبيه أنها مترجمة بمساعدة الذكاء الاصطناعي ولم تُراجَع بعد. | Tap Amharic: the steps appear in Amharic, with a note that they were translated with AI help and not yet reviewed. |
| 0:50–0:56 | غدًا نبدأ الإعدادات: ملفك الشخصي وصورتك. | Tomorrow we start the settings: your profile and photo. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Home «الرئيسية» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Home | bottom tab «المزيد» | click | text: المزيد | 1.5 s |  |
| 3 | 0:08 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم | 0.5 s |  |
| 4 | 0:09 | Side menu | search box | type `المسلم الجديد` | focused:  | 1.0 s |  |
| 5 | 0:10 | Side menu › search | result «دليل المسلم الجديد» | click | text: دليل المسلم الجديد | 2.0 s |  |
| 6 | 0:12 | New Muslim guide «دليل المسلم الجديد» | topic card with «… خطوة» | hover | text: خطوة | 2.0 s |  |
| 7 | 0:14 | New Muslim guide | topic «الوضوء» | click | text: الوضوء | 3.0 s | Topic screen titled «الوضوء». |
| 8 | 0:20 | Topic «الوضوء» | diagram at the top | hover | fraction: [0.5, 0.22] | 4.0 s |  |
| 9 | 0:24 | Topic | language bar «العربية | English | አማርኛ» | hover | text: العربية | 3.0 s |  |
| 10 | 0:27 | Topic | steps list | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.65] | 3.0 s |  |
| 11 | 0:31 | Topic | steps list | scroll {'direction': 'up', 'clicks': 4} | fraction: [0.5, 0.65] | 3.5 s | Back up so the language bar is visible. |
| 12 | 0:35 | Topic | segment «English» | click | text: English | 6.0 s | Title becomes «Wudu (Ablution)»; steps go left-to-right. |
| 13 | 0:41 | Topic | segment «አማርኛ» | click | text: አማርኛ | 3.0 s |  |
| 14 | 0:44 | Topic | note «الترجمة الأمهرية بمساعدة الذكاء الاصطناعي…» | hover | text: الترجمة الأمهرية | 5.0 s |  |
| 15 | 0:49 | Topic | segment «العربية» | click | text: العربية | 1.0 s |  |
| 16 | 0:50 | Topic | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | خطوة بخطوة بثلاث لغات | Step by step in three languages | ደረጃ በደረጃ በሶስት ቋንቋዎች |
| 0:06–0:14 | «المزيد» ← «دليل المسلم الجديد» | More → New Muslim guide | «ተጨማሪ» → «የአዲስ ሙስሊም መመሪያ» |
| 0:14–0:20 | موضوع «الوضوء» | The Wudu topic | የ«ውዱእ» ርዕስ |
| 0:20–0:27 | رسم توضيحي • العربية | English | አማርኛ | Diagram • العربية | English | አማርኛ | ሥዕላዊ መግለጫ • العربية | English | አማርኛ |
| 0:27–0:35 | خطوات مرقّمة | Numbered steps | በቁጥር የተደረደሩ ደረጃዎች |
| 0:35–0:41 | English | English | እንግሊዝኛ |
| 0:41–0:50 | አማርኛ • ترجمة بمساعدة الذكاء الاصطناعي | Amharic • AI-assisted translation | አማርኛ • በሰው ሠራሽ አስተውሎት የታገዘ ትርጉም |
| 0:50–0:56 | غدًا: الملف الشخصي | Tomorrow: your profile | ነገ፦ መገለጫዎ |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The topic screen's title follows the chosen language (e.g. «الوضوء» → «Wudu (Ablution)» → «ውዱእ (የአካል ንጽሕና)»).
- The Amharic note reads «الترجمة الأمهرية بمساعدة الذكاء الاصطناعي ولم تُراجَع من متحدث أصلي بعد.» and appears only when Amharic is chosen.
- Topic cards show «{n} خطوة»; reached through the menu search instead of the knowledge group.

Code: lib/screens/guide_topic_screen.dart (GuideDiagram, SegmentedButton ar/en/am, Amharic note); lib/screens/new_muslim_guide_screen.dart (x_new_muslim, _TopicCard x_steps); lib/data/new_muslim_guide.dart (wudu: 10 steps).
