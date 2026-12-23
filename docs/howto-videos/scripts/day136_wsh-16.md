# Day 136 · WSH-16 · الرقية حسب الحاجة / Ruqya by need

Amharic title: እንደ ፍላጎቱ ሩቅያ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** للعين، أو للهمّ، أو للوسوسة: لكل حاجة قسمها.
- **English:** For the evil eye, for worry, for whispers: each need has its own section.
- **Amharic (needs native check):** ለዓይን፣ ለጭንቀት፣ ለወስዋስ፦ ለእያንዳንዱ ፍላጎት የራሱ ክፍል አለ።

Sources:
- No ayah, hadith or scholar's quote is read aloud or put in captions; the sections are only opened and named. Content: the app's assets/ruqya/ruqya.json.

## Before recording

- Arabic UI, Mushaf home. «الرقية الشرعية» opens from the menu search («الرقية»); all its text is bundled (assets/ruqya/ruqya.json), no internet needed. Nothing on screen is read aloud: the narration names sections and buttons only.
- Fresh open (only the Quran section expanded). The steps fold the Quran section first so the topical headers sit close together.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | للعين، أو للهمّ، أو للوسوسة: لكل حاجة قسمها. | For the evil eye, for worry, for whispers: each need has its own section. |
| 0:06–0:14 | في «الرقية الشرعية» اطوِ قسم القرآن، فتظهر العناوين كلها تحت بعضها، وتحت كل عنوان عدد بنوده. | In Ruqya, fold the Quran section and all the headers line up, each with its number of items. |
| 0:14–0:22 | افتح «أدعية الرقية من السنة»: لكل دعاء نصّه، وكيف يُقال، ومصدره. | Open the ruqya duas from the Sunnah: each dua with its text, how it is said, and its source. |
| 0:22–0:30 | وقبل البلاء قسم «التحصين قبل البلاء»: ما يُقال ليحفظك الله. | Before trouble comes, there's the protection section: what to say so Allah keeps you safe. |
| 0:30–0:38 | ثم «العين والحسد»، و«السحر: الوقاية والعلاج»، و«التحصن من الشياطين والجن». | Then the evil eye and envy, sorcery: prevention and cure, and protection from devils and jinn. |
| 0:38–0:46 | وللنفس: «الهم والحزن والكرب»، و«الوسوسة والفزع والغضب والحمى». | For the heart: worry, grief and distress; and whispers, fright, anger and fever. |
| 0:46–0:55 | و«ضوابط الرقية وما يحرم» يبيّن الحدود. وآخرها «ما ذكره العلماء»: كلامهم بنصّه وصفحته، لا من الحديث. | “Rules of ruqya and what is forbidden” sets the limits. Last, “What the scholars said”: their words with the page, not hadith. |
| 0:55–1:02 | غدًا: عدّاد التسبيح. | Tomorrow: the tasbih counter. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08 | Side menu › search | search box | type `الرقية` | focused:  | 1.0 s | Paste if typing Arabic is awkward; the result list updates the same way. |
| 5 | 0:09 | Side menu › search | result «الرقية الشرعية» | click | text: الرقية الشرعية | 1.5 s | Menu closes; «الرقية الشرعية» opens. |
| 6 | 0:10.5 | Ruqya «الرقية الشرعية» | header «القرآن الذي رُقي به» (folds it) | click | text: القرآن الذي رُقي به | 3.0 s |  |
| 7 | 0:14 | Ruqya | header «أدعية الرقية من السنة» (opens it): first dua card shows text in «…», how-to line, chips | click | text: أدعية الرقية من السنة | 6.0 s |  |
| 8 | 0:20.5 | Ruqya | same header (folds it) | click | text: أدعية الرقية من السنة | 1.5 s |  |
| 9 | 0:22.5 | Ruqya | header «التحصين قبل البلاء» (opens it) | click | text: التحصين قبل البلاء | 5.0 s |  |
| 10 | 0:28 | Ruqya | same header (folds it) | click | text: التحصين قبل البلاء | 2.0 s |  |
| 11 | 0:30.5 | Ruqya | headers «العين والحسد», «السحر: الوقاية والعلاج», «التحصن من الشياطين والجن» | hover | text: العين والحسد | 3.5 s |  |
| 12 | 0:34.5 | Ruqya | header «السحر: الوقاية والعلاج» (opens it, left open) | click | text: السحر: الوقاية والعلاج | 5.0 s | Its three cards push the rest down; the next step scrolls. |
| 13 | 0:40 | Ruqya | header «الهم والحزن والكرب» (opens it, left open) | click | text: الهم والحزن والكرب | 6.5 s | Scroll 4–5 clicks first if it is below the fold; «الوسوسة والفزع والغضب والحمى» follows it. |
| 14 | 0:47 | Ruqya | list to the end | scroll {'direction': 'down', 'clicks': 30} | fraction: [0.5, 0.6] | 1.5 s |  |
| 15 | 0:49 | Ruqya | header «ما ذكره العلماء» (opens it) | click | text: ما ذكره العلماء | 2.0 s |  |
| 16 | 0:51.5 | Ruqya › «ما ذكره العلماء» | first quote block (side bar, «…», — book and page) | hover | fraction: [0.5, 0.6] | 10.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | لكل حاجة قسمها | Each need has its section | ለእያንዳንዱ ፍላጎት ክፍሉ |
| 0:06–0:14 | اطوِ القرآن ← العناوين وعدد البنود | Fold the Quran → headers and item counts | ቁርኣኑን ያጥፉ → ርዕሶችና የንጥሎች ብዛት |
| 0:14–0:22 | «أدعية الرقية من السنة» | “Ruqya duas from the Sunnah” | «ከሱና የሩቅያ ዱዓዎች» |
| 0:22–0:30 | «التحصين قبل البلاء» | “Protection before trouble” | «ከችግር በፊት መጠበቅ» |
| 0:30–0:38 | العين • السحر • الشياطين والجن | Evil eye • sorcery • devils and jinn | ዓይን • ሲሕር • ሸይጣንና ጂን |
| 0:38–0:46 | الهم والحزن • الوسوسة والغضب والحمى | Worry and grief • whispers, anger, fever | ጭንቀትና ሐዘን • ወስዋስ፣ ቁጣ፣ ትኩሳት |
| 0:46–0:55 | الضوابط • «ما ذكره العلماء» | The rules • “What the scholars said” | ደንቦቹ • «ዑለማዎች የተናገሩት» |
| 0:55–1:02 | غدًا: عدّاد التسبيح | Tomorrow: the tasbih counter | ነገ፦ የተስቢሕ መቁጠሪያ |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- There are 12 sections, not the six the syllabus listed: also «أصول الرقية», «التحصن من الشياطين والجن» and «اللدغة والسم والنملة». Narration names «التحصن من الشياطين والجن»; «اللدغة والسم والنملة» is passed while scrolling.
- «ما ذكره العلماء» has its own subtitle «من كلام العلماء بنصّه وصفحته، لا من الحديث» and a school icon.
- No dua or ruling is read out; the narration names sections only.

Code: lib/screens/ruqya_screen.dart (_SectionBlock ExpansionTile, ruqya_items / ruqya_ulama_hint, _ItemCard text «…» + how, _QuoteBlock); basic_translations.dart ruqya_sec_* (12 titles); assets/ruqya/ruqya.json section order usul, quran, dua, hisn, ayn, sihr, jinn, ladgha, hamm, waswasa, ahkam, ulama.
