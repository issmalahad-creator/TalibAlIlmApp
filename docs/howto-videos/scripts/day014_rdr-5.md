# Day 14 · RDR-5 · انتقل إلى بالكتابة / Go to by typing

Amharic title: በመጻፍ ወደ … መሄድ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** خانة واحدة تفهم رقم الصفحة واسم السورة والآية والجزء.
- **English:** One box that understands a page number, a surah name, an ayah and a juzʼ.
- **Amharic (needs native check):** የገጽ ቁጥርን፣ የሱራ ስምን፣ አንቀጽን እና ጁዝእን የሚረዳ አንድ ሳጥን።

## Before recording

- Mushaf home in Arabic, bars showing, any page. Arabic keyboard layout ready (or paste the Arabic texts).
- Digits are typed as 323 / 255; Arabic-Indic digits work the same.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | خانة واحدة تفهم رقم الصفحة واسم السورة والآية والجزء. | One box that understands a page number, a surah name, an ayah and a juzʼ. |
| 0:06–0:13 | اضغط اسم الجزء والسورة في أعلى المصحف، أو Ctrl+G على ويندوز، فتفتح «انتقل إلى». | Tap the juzʼ and surah name at the top of the Mushaf, or Ctrl+G on Windows, and “Go to” opens. |
| 0:13–0:21 | اكتب ٣٢٣ فتظهر «صفحة ٣٢٣» ومعها اسم سورتها وجزئها. اضغطها فينتقل المصحف. | Type 323: “Page 323” appears with its surah and juzʼ. Tap it and the Mushaf jumps. |
| 0:21–0:29 | افتح من جديد واكتب «الكهف»: تظهر السورة ورقم أول صفحاتها. | Open it again and type “al-Kahf”: the surah appears with its first page. |
| 0:29–0:37 | ولآية بعينها اكتب «البقرة ٢٥٥» أو ٢:٢٥٥، فتظهر: البقرة، آية ٢٥٥. | For a specific ayah, type “al-Baqarah 255” or 2:255, and you get al-Baqarah, ayah 255. |
| 0:37–0:44 | وتقبل أيضًا «جزء ١٧» و«حزب ٣٣»، بالأرقام العربية أو الإنجليزية. | It also takes “juzʼ 17” and “hizb 33”, in Arabic or Western digits. |
| 0:44–0:52 | وإن كتبت ما لا يُفهم ترى: لا نتيجة، جرّب رقم صفحة أو اسم سورة. وزر الإغلاق يمسح الخانة. | If it can't understand you, you see: no result, try a page number or a surah name. The ✕ clears the box. |
| 0:52–1:00 | وزر Enter يذهب إلى أفضل نتيجة. غدًا: عجلة الصفحات وشبكة الأجزاء. | Enter goes to the best match. Tomorrow: the page wheel and the juzʼ grid. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:07 | Mushaf (home) | juzʼ and surah title | click | offset_from_top_right_px: [-110, 24] | 1.5 s |  |
| 3 | 0:09 | Go to «انتقل إلى» | title «انتقل إلى» | wait_for | text: انتقل إلى | 3.0 s |  |
| 4 | 0:13 | Go to | search box (hint «صفحة، سورة، «البقرة ٢٥٥»، جزء ١٧…») | click | text: صفحة، سورة | 0.5 s |  |
| 5 | 0:14 | Go to | search box | type `323` | focused:  | 2.0 s | One result, highlighted: «صفحة ٣٢٣» with its surah and juzʼ under it. |
| 6 | 0:17 | Go to | result «صفحة ٣٢٣» | click | text: صفحة ٣٢٣ | 3.0 s | Sheet closes; the reader is on page 323. |
| 7 | 0:21 | Mushaf (home) | juzʼ and surah title | click | offset_from_top_right_px: [-110, 24] | 1.0 s |  |
| 8 | 0:22 | Go to | search box | click | text: صفحة، سورة | 0.5 s |  |
| 9 | 0:23 | Go to | search box | type `الكهف` | focused:  | 1.5 s |  |
| 10 | 0:25 | Go to | result «الكهف» («صفحة ٢٩٣») | hover | text: الكهف | 4.0 s |  |
| 11 | 0:29 | Go to | search box | key `Ctrl+A` |  | 0.3 s |  |
| 12 | 0:30 | Go to | search box | type `البقرة 255` | focused:  | 2.0 s |  |
| 13 | 0:33 | Go to | result «البقرة – آية ٢٥٥» | hover | text: آية ٢٥٥ | 4.0 s |  |
| 14 | 0:37 | Go to | search box | key `Ctrl+A` |  | 0.3 s |  |
| 15 | 0:38 | Go to | search box | type `جزء 17` | focused:  | 2.5 s | Result «الجزء ١٧» with its page. |
| 16 | 0:41 | Go to | search box | key `Ctrl+A` |  | 0.3 s |  |
| 17 | 0:42 | Go to | search box | type `حزب 33` | focused:  | 2.0 s | Result «الحزب ٣٣». |
| 18 | 0:44 | Go to | search box | key `Ctrl+A` |  | 0.3 s |  |
| 19 | 0:45 | Go to | search box | type `زكزكزك` | focused:  | 3.0 s |  |
| 20 | 0:48 | Go to | message «لا نتيجة. جرّب رقم صفحة أو اسم سورة» | hover | text: لا نتيجة | 2.5 s |  |
| 21 | 0:51 | Go to | search box | key `Ctrl+A` |  | 0.3 s | The ✕ in the box has no tooltip; select-all + typing replaces the text instead. |
| 22 | 0:52 | Go to | search box | type `البقرة 255` | focused:  | 1.5 s |  |
| 23 | 0:54 | Go to | keyboard | key `Enter` |  | 6.0 s | Jumps to al-Baqarah 255's page (page 42). |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | صفحة • سورة • آية • جزء • حزب — في خانة واحدة | Page • surah • ayah • juzʼ • hizb — in one box | ገጽ • ሱራ • አንቀጽ • ጁዝእ • ሒዝብ — በአንድ ሳጥን |
| 0:06–0:13 | اضغط العنوان أو Ctrl+G ← «انتقل إلى» | Tap the title or Ctrl+G → “Go to” | ርዕሱን ይንኩ ወይም Ctrl+G → «ወደ … ሂድ» |
| 0:13–0:21 | ٣٢٣ ← «صفحة ٣٢٣» | 323 → “Page 323” | 323 → «ገጽ 323» |
| 0:21–0:29 | «الكهف» ← السورة وأول صفحاتها | “al-Kahf” → the surah and its first page | «አል-ካህፍ» → ሱራው እና የመጀመሪያ ገጹ |
| 0:29–0:37 | «البقرة ٢٥٥» أو 2:255 | “al-Baqarah 255” or 2:255 | «አል-በቀራ 255» ወይም 2:255 |
| 0:37–0:44 | «جزء ١٧» • «حزب ٣٣» | “juzʼ 17” • “hizb 33” | «ጁዝእ 17» • «ሒዝብ 33» |
| 0:44–0:52 | «لا نتيجة. جرّب رقم صفحة أو اسم سورة» | “No result. Try a page number or a surah name” | «ውጤት የለም። የገጽ ቁጥር ወይም የሱራ ስም ይሞክሩ» |
| 0:52–1:00 | Enter ← أفضل نتيجة • غدًا: العجلة والأجزاء | Enter → best match • Tomorrow: wheel and juzʼ grid | Enter → ምርጡ ውጤት • ነገ፦ ጎማው እና የጁዝእ ፍርግርግ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P22 (Improvement): after «البقرة ٢٥٥» the reader opens the page but does not light up the ayah.
- RDR-P16 (Low): the top-bar juzʼ uses Western digits while results use Arabic-Indic.

## Windows vs Android

Ctrl+G opens it on Windows; on the phone tap the title.

## Changed from the syllabus after checking the code

- 323 gives a single result (page only): juzʼ and surah results by number appear only for 1–30 and 1–114.
- The ✕ in the box has no tooltip for the automation, so the script clears with Ctrl+A and retypes.

Code: lib/widgets/mushaf/mushaf_go_to_sheet.dart (mushaf_go_to_title, _SearchField hint mushaf_go_to_search_hint + clear IconButton, _results: page / juz / hizb / surah / «name – آية n», primary first, onSubmitted → hits.first, mushaf_go_to_no_match); lib/widgets/mushaf/go_to_query.dart (parseGoToQuery); lib/widgets/reading_keys.dart (Ctrl+G).
