# Day 213 · KNW-25 · دليل المسلم الجديد / New Muslim guide: wudu, ghusl, istinja, salah

Amharic title: የአዲስ ሙስሊም መመሪያ፦ ውዱእ፣ ገላ መታጠብ፣ ኢስቲንጃእ፣ ሶላት (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** خطوات الطهارة والصلاة لمن أسلم حديثًا، بالعربية والإنجليزية والأمهرية.
- **English:** The steps of purification and prayer for new Muslims, in Arabic, English and Amharic.
- **Amharic (needs native check):** ለአዲስ ሙስሊሞች የጠሃራና የሶላት እርምጃዎች፣ በዐረብኛ፣ በእንግሊዝኛና በአማርኛ።

Sources:
- No step is read aloud and no ruling is stated in the narration: the steps on screen are the app's own guide text, lib/data/new_muslim_guide.dart (topic wudu, 10 steps), shown and named only.

## Before recording

- App open on the Mushaf home, Arabic.
- Use a profile where «الوضوء» is not yet opened (no green check on its card): opening a topic marks it read, and that can't be undone.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | خطوات الطهارة والصلاة لمن أسلم حديثًا، بثلاث لغات. | The steps of purification and prayer for new Muslims, in three languages. |
| 0:06–0:13 | افتح «كل الأقسام»، واكتب «المسلم الجديد»، ثم افتح «دليل المسلم الجديد». | Open “All sections”, type “new Muslim”, then open “New Muslim guide”. |
| 0:13–0:21 | أربع بطاقات برسم توضيحي: الوضوء، والغسل، والاستنجاء، وكيفية الصلاة، وعلى كل بطاقة عدد خطواتها. | Four cards with a drawing: wudu, ghusl, istinja and how to pray, each with its number of steps. |
| 0:21–0:29 | اضغط «الوضوء»: الرسم في الأعلى، وتحته الخطوات مرقّمة بالعربية. | Tap “Wudu”: the drawing is at the top, and below it the numbered steps in Arabic. |
| 0:29–0:36 | اضغط «English» في المفتاح: تتحوّل الخطوات إلى الإنجليزية، من اليسار إلى اليمين. | Tap “English” on the switch: the steps change to English, left to right. |
| 0:36–0:44 | واضغط «አማርኛ»: الخطوات بالأمهرية، مع تنبيه أن الترجمة بمساعدة الذكاء الاصطناعي ولم تُراجَع بعد. | Tap “Amharic”: the steps in Amharic, with a note that the translation is AI-assisted and not yet reviewed. |
| 0:44–0:52 | ارجع إلى الدليل: على بطاقة الوضوء علامة خضراء، فقد فتحتها. | Go back to the guide: the wudu card has a green check, because you opened it. |
| 0:52–0:58 | غدًا: شجرة أصول التفسير لآية واحدة. | Tomorrow: the principles of tafsir tree for one ayah. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `المسلم الجديد` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10.5 | Side menu › search | result «دليل المسلم الجديد» | click | text: دليل المسلم الجديد | 1.5 s | Menu closes and the section opens. |
| 6 | 0:13 | New Muslim guide «دليل المسلم الجديد» | subtitle «خطوات أساسية للطهارة والصلاة…» | hover | text: خطوات أساسية للطهارة والصلاة | 3.0 s |  |
| 7 | 0:16.5 | New Muslim guide | card «الوضوء» with «10 خطوة» | hover | text: 10 خطوة | 2.5 s |  |
| 8 | 0:19 | New Muslim guide | topic cards | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 1.0 s | Shows «الغسل من الجنابة», «الاستنجاء…», «كيفية الصلاة». |
| 9 | 0:20.5 | New Muslim guide | topic cards | scroll {'direction': 'up', 'clicks': 6} | fraction: [0.5, 0.6] | 0.5 s |  |
| 10 | 0:21.5 | New Muslim guide | card «الوضوء» | click | text: الوضوء | 2.0 s | Opening marks the topic read. |
| 11 | 0:24 | Topic «الوضوء» | diagram and step 1 | hover | fraction: [0.5, 0.55] | 5.0 s |  |
| 12 | 0:29.5 | Topic «الوضوء» | segment «English» | click | text: English | 6.0 s | Title becomes «Wudu (Ablution)»; steps left-aligned. |
| 13 | 0:36.5 | Topic «Wudu (Ablution)» | segment «አማርኛ» | click | text: አማርኛ | 2.0 s |  |
| 14 | 0:39 | Topic (Amharic) | note «الترجمة الأمهرية بمساعدة الذكاء الاصطناعي…» | hover | text: الترجمة الأمهرية | 5.0 s |  |
| 15 | 0:44.5 | Topic (Amharic) | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 16 | 0:46.5 | New Muslim guide | card «الوضوء» with its green check | hover | text: الوضوء | 5.5 s |  |
| 17 | 0:52 | New Muslim guide | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الطهارة والصلاة بثلاث لغات | Purification and prayer in 3 languages | ጠሃራና ሶላት በ3 ቋንቋዎች |
| 0:06–0:13 | «كل الأقسام» ← «دليل المسلم الجديد» | “All sections” → “New Muslim guide” | «ሁሉም ክፍሎች» → «የአዲስ ሙስሊም መመሪያ» |
| 0:13–0:21 | ٤ موضوعات، لكلٍّ عدد خطواته | 4 topics, each with its step count | 4 ርዕሶች፣ እያንዳንዱ ከእርምጃዎቹ ብዛት ጋር |
| 0:21–0:29 | «الوضوء»: رسم وخطوات مرقّمة | “Wudu”: drawing and numbered steps | «ውዱእ»፦ ሥዕልና የተቆጠሩ እርምጃዎች |
| 0:29–0:36 | «English» ← من اليسار | “English” → left to right | «English» → ከግራ ወደ ቀኝ |
| 0:36–0:44 | «አማርኛ» — ترجمة لم تُراجَع بعد | “አማርኛ” — not yet reviewed | «አማርኛ» — ገና ያልተከለሰ ትርጉም |
| 0:44–0:52 | علامة خضراء: فتحتها | Green check: you opened it | አረንጓዴ ምልክት፦ ከፍተውታል |
| 0:52–0:58 | غدًا: شجرة أصول التفسير | Tomorrow: the usul al-tafsir tree | ነገ፦ የተፍሲር መሠረቶች ዛፍ |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P8 (Medium): the topic cards show only the Arabic title, and the AI note is Arabic, even in English or Amharic.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Step counts: «الوضوء» 10, «الغسل من الجنابة» 7, «الاستنجاء (آداب قضاء الحاجة)» 6, «كيفية الصلاة» 13 (card reads «{n} خطوة»).
- The Amharic note reads «الترجمة الأمهرية بمساعدة الذكاء الاصطناعي ولم تُراجَع من متحدث أصلي بعد.»
- The topic's title also switches language with the segmented switch.

Code: lib/screens/new_muslim_guide_screen.dart (x_new_muslim, x_new_muslim_sub, _TopicCard GuideDiagram + titleAr + x_steps, read check); lib/screens/guide_topic_screen.dart (markRead in initState, SegmentedButton العربية/English/አማርኛ, Amharic AI note, _direction); lib/data/new_muslim_guide.dart; lib/widgets/guide_diagram.dart.
