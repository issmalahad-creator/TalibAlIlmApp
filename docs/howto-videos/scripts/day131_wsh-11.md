# Day 131 · WSH-11 · الصباح أو المساء أو الكل / Morning, evening or all

Amharic title: ጠዋት፣ ማታ ወይም ሁሉም (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أذكار الصباح والمساء في باب واحد، والتطبيق يعرف أيّهما وقتك.
- **English:** Morning and evening adhkar share one chapter, and the app knows which is yours now.
- **Amharic (needs native check):** የጠዋትና የማታ አዝካሮች በአንድ ምዕራፍ ናቸው፤ መተግበሪያው አሁን የትኛው እንደሆነ ያውቃል።

## Before recording

- Arabic UI, Mushaf home. Open «الأذكار» from the menu search («الأذكار»); the screen's own title reads «حصن المسلم» (WSH-P16).
- Start on «حصن المسلم». Record in the afternoon or evening (after 15:00) so «تلقائي» opens «المساء»; then the «الصباح» tap shows a real change. If recording in the morning, swap the narration's order of «الصباح» and «المساء».
- Set the mode back to «تلقائي» before recording if an earlier session left it on another choice (the choice is remembered).
- Chip positions below are fractions for the 540×960 window; confirm them in a dry run (the chip labels also appear inside the chapter title, so a text find could hit the title).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | أذكار الصباح والمساء في باب واحد، والتطبيق يعرف أيّهما وقتك. | Morning and evening adhkar share one chapter, and the app knows which is yours now. |
| 0:07–0:14 | افتح «أذكار الصباح والمساء»، واضغط الشريط العلوي إن اختفى؛ يختفي بعد أربع ثوانٍ. | Open the morning and evening adhkar, and tap the top strip if it has faded; it fades after four seconds. |
| 0:14–0:23 | تحت العنوان أربعة اختيارات: «تلقائي» و«الصباح» و«المساء» و«الكل». في «تلقائي» يُحدَّد ما اختارته الساعة بإطار خفيف. | Under the title are four choices: Auto, Morning, Evening and All. Under Auto, the one the clock picked has a light outline. |
| 0:23–0:30 | المساء من الثالثة عصرًا حتى الثالثة فجرًا، والصباح في باقي اليوم. | Evening runs from three in the afternoon to three at night; morning is the rest of the day. |
| 0:30–0:38 | اضغط «الصباح»: تُحمَّل القائمة من جديد بألفاظ الصباح، وبما يخصّه من الأذكار. | Tap “Morning”: the list reloads with the morning wording and the adhkar that belong to it. |
| 0:38–0:45 | واضغط «الكل» لتقرأ الباب كله قائمة واحدة. ويتذكر التطبيق اختيارك. | Tap “All” to read the whole chapter as one list. The app remembers your choice. |
| 0:45–0:54 | وتحت الاختيارات أشرطة صغيرة للتقدم، وسطر: «الدعاء» ورقمه من المجموع، والوقت المتبقي تقريبًا. | Below the choices are small progress segments and a line: the dua's number out of the total, and the time left, roughly. |
| 0:54–1:00 | غدًا: أدوات القراءة. | Tomorrow: the reading tools. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Adhkar «حصن المسلم» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:07 | Adhkar | card «أذكار الصباح والمساء» | click | text: أذكار الصباح والمساء | 2.0 s | 14th daily card; scroll 3 clicks first if needed. |
| 3 | 0:10 | Reader «أذكار الصباح والمساء» | (wait for the bar to fade) | wait |  | 2.5 s |  |
| 4 | 0:12.5 | Reader | top strip above the dhikr (not the dhikr text) | click | fraction: [0.5, 0.05] | 1.5 s | Brings the bar back without counting. Repeat this click before each later step if the bar has faded. |
| 5 | 0:15 | Reader | chips row «تلقائي | الصباح | المساء | الكل» | hover | fraction: [0.5, 0.085] | 7.0 s | «تلقائي» solid; «المساء» outlined (after 15:00). |
| 6 | 0:22.5 | Reader | top strip (keep the bar visible) | click | fraction: [0.5, 0.05] | 7.0 s |  |
| 7 | 0:30 | Reader | chip «الصباح» (second from the right) | click | fraction: [0.565, 0.085] | 3.0 s | List reloads; the first dhikr changes to its morning wording. |
| 8 | 0:34 | Reader | dhikr text (morning wording) | hover | fraction: [0.5, 0.3] | 3.0 s |  |
| 9 | 0:38 | Reader | top strip | click | fraction: [0.5, 0.05] | 1.0 s |  |
| 10 | 0:39.5 | Reader | chip «الكل» (leftmost) | click | fraction: [0.31, 0.085] | 5.0 s | Counter now shows the whole chapter (…من 25). |
| 11 | 0:45 | Reader | top strip | click | fraction: [0.5, 0.05] | 1.0 s |  |
| 12 | 0:46.5 | Reader | progress segments and line «الدعاء 1 من N · ⏱ mm:ss متبقٍ» | hover | text: متبقٍ | 7.0 s |  |
| 13 | 0:54 | Reader | chip «تلقائي» (rightmost), to leave the setting as it was | click | text: تلقائي | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | الصباح والمساء في باب واحد | Morning and evening in one chapter | ጠዋትና ማታ በአንድ ምዕራፍ |
| 0:07–0:14 | الشريط يختفي بعد ٤ ثوانٍ — اضغط ليعود | The bar fades after 4 s — tap to bring it back | አሞሌው ከ4 ሰከንድ በኋላ ይጠፋል — ለመመለስ ይንኩ |
| 0:14–0:23 | تلقائي • الصباح • المساء • الكل | Auto • Morning • Evening • All | ራስ-ሰር • ጠዋት • ማታ • ሁሉም |
| 0:23–0:30 | المساء: ٣ عصرًا ← ٣ فجرًا | Evening: 3 pm → 3 am | ማታ፦ ከ9 ሰዓት ቀን → 9 ሰዓት ሌሊት |
| 0:30–0:38 | «الصباح»: ألفاظ الصباح | “Morning”: morning wording | «ጠዋት»፦ የጠዋት አገላለጽ |
| 0:38–0:45 | «الكل»: الباب كاملًا • يُحفظ اختيارك | “All”: the whole chapter • choice kept | «ሁሉም»፦ ሙሉ ምዕራፉ • ምርጫዎ ይቀመጣል |
| 0:45–0:54 | «الدعاء n من m» • ⏱ متبقٍ | “Dua n of m” • ⏱ left | «ዱዓ n ከ m» • ⏱ የቀረ |
| 0:54–1:00 | غدًا: أدوات القراءة | Tomorrow: reading tools | ነገ፦ የንባብ መሣሪያዎች |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P19 (Low): the bar fades after 4 s even while the mouse rests on it; the steps click the top strip to bring it back.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- «الصباح» and «المساء» load each session's own wording and leave out adhkar that belong only to the other; «الكل» is the whole chapter in the book's order.
- The choice is remembered between visits (key adhkar_session_mode); the video ends back on «تلقائي».
- The time-left part shows only while today's reading isn't done yet.

Code: lib/screens/adhkar_category_screen.dart (_defaultSession h>=15||h<3, _modePrefKey, _switchSession, _SessionToggle chips adc_session_*, soft outline under auto, _ProgressBar, adc_dua_counter + adc_remaining, _resetFocusTimer 4 s); basic_translations.dart adc_* keys.
