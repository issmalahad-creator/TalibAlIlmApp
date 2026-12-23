# Day 196 · KNW-8 · الآيات والنسبة وشروط الصحيح / Mizan: ayat, attributions and the five conditions

Amharic title: አንቀጾች፣ ንግግርን ማስጠጋትና አምስቱ መስፈርቶች (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** الميزان يتعرّف أيضًا على الآيات، وينبّهك إلى ما يُنسب إلى النبي ﷺ.
- **English:** The scale also recognises ayat, and alerts you to what is attributed to the Prophet ﷺ.
- **Amharic (needs native check):** ሚዛኑ አንቀጾችንም ያውቃል፣ ለነቢዩ ﷺ የሚነገረውንም ያስጠነቅቃል።

Sources:
- Quran, Surat ash-Sharh 94:5, «فَإِنَّ مَعَ ٱلْعُسْرِ يُسْرًا», copied from assets/quran/quran-uthmani.txt; it is in the pasted text on screen, not read aloud.
- The pasted text attributes nothing specific to the Prophet ﷺ (it only says a speaker did, with no source): no hadith is quoted.
- Ibn Hajar's definition and the five conditions are shown from assets/knowledge_trees/tashjeer_nukhba.json (Nukhbat al-Fikar), not read aloud.

## Before recording

- Windows, 540×960. «ميزان الكلام» open (from «المشجَّرات»), box empty.
- Put this text on the clipboard before the take: قال الخطيب: ﴿فَإِنَّ مَعَ ٱلْعُسْرِ يُسْرًا﴾، ثم قال: قال رسول الله ﷺ في فضل الصبر كلامًا لم يذكر مصدره.
- Dry run: it must give «آية مستشهَد بها» with «الشرح : 5», the note «نُسب في هذا الكلام شيء إلى النبي ﷺ…» and the section «قبل أن تقبل النسبة إلى النبي ﷺ», and no hadith of the fifty.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | الميزان يتعرّف أيضًا على الآيات، وينبّهك إلى ما يُنسب إلى النبي ﷺ. | The scale also recognises ayat, and alerts you to what is attributed to the Prophet ﷺ. |
| 0:06–0:13 | الصق كلامًا فيه آية بين القوسين القرآنيين، واضغط «زِنْه». | Paste words with an ayah between the Quranic brackets, and press Weigh it. |
| 0:13–0:20 | تحت «آية مستشهَد بها» تظهر الآية برسم المصحف، والسورة ورقم الآية. | Under Cited ayah, the ayah appears in the Mushaf's script, with the surah and ayah number. |
| 0:20–0:27 | اضغط بطاقة الآية لتفتح دراسة الآية، ثم ارجع. | Press the ayah card to open its study page, then come back. |
| 0:27–0:36 | وفي الكلام نسبة إلى النبي ﷺ ليست من الخمسين، فيقول لك التطبيق إنه لا يحكم عليها. | The words also attribute something to the Prophet ﷺ that is not among the fifty, and the app says it passes no ruling on it. |
| 0:36–0:45 | وتحتها «قبل أن تقبل النسبة إلى النبي ﷺ»: تعريف ابن حجر في «نخبة الفكر»، وخمسة أسئلة. | Below it, Before accepting an attribution to the Prophet ﷺ: Ibn Hajar's definition in Nukhbat al-Fikar, and five questions. |
| 0:45–0:53 | اضغط سؤالًا مثل «هل سنده متصل؟» ليظهر كلامه بحروفه ورقم صفحته. | Press a question such as Is its chain unbroken? to see his exact words and page. |
| 0:53–1:00 | غدًا: «تعلّم العربية: المسار». | Tomorrow: Learn Arabic: the five-stage path. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | «ميزان الكلام» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | «ميزان الكلام» | box «الصق الكلام هنا» | click | text: الصق الكلام هنا | 0.5 s |  |
| 3 | 0:07.5 | «ميزان الكلام» | paste | key `Ctrl+V` | focused:  | 2.5 s |  |
| 4 | 0:10.5 | «ميزان الكلام» | button «زِنْه» | click | text: زِنْه | 2.5 s |  |
| 5 | 0:13.5 | «ميزان الكلام» results | heading «آية مستشهَد بها» | hover | text: آية مستشهَد بها | 3.0 s |  |
| 6 | 0:17 | «ميزان الكلام» results | ayah card, subtitle «الشرح : 5» | hover | text: الشرح : 5 | 3.0 s |  |
| 7 | 0:20.5 | «ميزان الكلام» results | ayah card | click | text: الشرح : 5 | 3.5 s | Ayah study opens on 94:5. |
| 8 | 0:24.5 | Ayah study 94:5 | back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 9 | 0:27 | «ميزان الكلام» results | note «نُسب في هذا الكلام شيء إلى النبي ﷺ…» | hover | text: نُسب في هذا الكلام | 8.5 s |  |
| 10 | 0:36 | «ميزان الكلام» results | scroll down | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 2.0 s |  |
| 11 | 0:38.5 | «ميزان الكلام» results | heading «قبل أن تقبل النسبة إلى النبي ﷺ» and the definition | hover | text: قبل أن تقبل النسبة | 6.0 s |  |
| 12 | 0:45 | «ميزان الكلام» results | question «هل سنده متصل؟» | click | text: هل سنده متصل؟ | 2.0 s | It opens with Ibn Hajar's words and the page. |
| 13 | 0:47.5 | «ميزان الكلام» results | the opened quote | hover | fraction: [0.5, 0.7] | 5.5 s |  |
| 14 | 0:53.5 | «ميزان الكلام» results | (hold) | wait |  | 6.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الآيات والنسبة إلى النبي ﷺ | Ayat and attributions to the Prophet ﷺ | አንቀጾችና ለነቢዩ ﷺ መስጠት |
| 0:06–0:13 | آية بين ﴿ ﴾ ← «زِنْه» | An ayah in ﴿ ﴾ → Weigh it | አንቀጽ በ﴿ ﴾ → «መዝነው» |
| 0:13–0:20 | «آية مستشهَد بها» | Cited ayah | «የተጠቀሰ አንቀጽ» |
| 0:20–0:27 | بطاقة الآية ← دراسة الآية | Ayah card → ayah study | የአንቀጹ ካርድ → የአንቀጽ ጥናት |
| 0:27–0:36 | ليست من الخمسين: لا حكم | Not among the fifty: no ruling | ከሃምሳዎቹ አይደለም፦ ፍርድ የለም |
| 0:36–0:45 | «قبل أن تقبل النسبة…» • خمسة أسئلة | Before accepting… • five questions | «ከመቀበልዎ በፊት…» • አምስት ጥያቄዎች |
| 0:45–0:53 | «هل سنده متصل؟» | Is its chain unbroken? | «ሰንሰለቱ ያልተቋረጠ ነው?» |
| 0:53–1:00 | غدًا: تعلّم العربية | Tomorrow: learn Arabic | ነገ፦ ዐረብኛ ተማር |

## Known bugs on this screen (FIX_PLAN.md)

- KNW-P5 (Medium): a failed weighing shows no message.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- One pasted text shows the ayah and the attribution together; the plain-text case («لم نجد في هذا الكلام آية ولا حديثًا من الخمسين.») and the 5,000-character note are left out.
- The attribution in the example names no words, so no weak or made-up narration is put on screen.
- Friday check: KNW-P5 (Medium) — re-check the results if Mizan's error handling changes.

Code: lib/screens/knowledge/mizan_screen.dart:72 (kMizanMaxChars), :78-87 (kMizanConditions), :166-186 (_findAyat: exact search, ≤5 hits), :224-246 (_results: «آية مستشهَد بها», «نُسب في هذا الكلام…», «لم نجد…»), :362-385 (_conditions: «قبل أن تقبل النسبة إلى النبي ﷺ», Nukhba quote, five ExpansionTiles); lib/services/mizan/mizan_engine.dart:201-241 (attribution phrases, ﴿…﴾ spans); lib/data/quran_surahs.dart:107.
