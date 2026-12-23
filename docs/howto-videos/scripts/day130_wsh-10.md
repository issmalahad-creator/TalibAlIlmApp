# Day 130 · WSH-10 · قراءة الذكر وعدّه / Reading and counting a dhikr

Amharic title: ዚክርን ማንበብና መቁጠር (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** لا تحتاج أن تعدّ بأصابعك: التطبيق يعدّ معك.
- **English:** No need to count on your fingers: the app counts with you.
- **Amharic (needs native check):** በጣቶችዎ መቁጠር አያስፈልግም፤ መተግበሪያው አብሮዎት ይቆጥራል።

## Before recording

- Arabic UI, Mushaf home. Open «الأذكار» from the menu search («الأذكار»); the screen's own title reads «حصن المسلم» (WSH-P16).
- Start on «حصن المسلم». Don't open «الأذكار بعد السلام من الصلاة» earlier on the recording day: it must start at «الدعاء 1 من 8», not done today.
- The chapter has 8 adhkar counted 1, 1, 1, 1, 3, 1, 10 and 1 times (from the app's data). The steps click the dhikr text; never click the bar at the top.
- Clicks on the text only: the bar at the top fades after 4 s and comes back on any click.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | لا تحتاج أن تعدّ بأصابعك: التطبيق يعدّ معك. | No need to count on your fingers: the app counts with you. |
| 0:06–0:13 | في «حصن المسلم» اضغط بطاقة «الأذكار بعد السلام من الصلاة». | In Hisn al-Muslim, tap the card for the adhkar after the prayer. |
| 0:13–0:21 | يظهر الذكر بخط كبير، وتحته دائرة فيها عدد المرات الباقية. اضغط على الذكر نفسه. | The dhikr shows in large text, with a circle below holding the times left. Tap the dhikr itself. |
| 0:21–0:30 | مع كل ضغطة ينقص العدد. وعند الصفر تصير الدائرة علامة صح، ثم ينتقل التطبيق إلى الذكر التالي وحده. | Each tap lowers the count. At zero the circle becomes a check, then the app moves to the next dhikr by itself. |
| 0:30–0:38 | على الهاتف تشعر بنقرة خفيفة مع كل عدّة، فتبقى عينك على الكلمات. وتحت بعض الأذكار سطر صغير بمصدرها. | On the phone you feel a light tap with each count, so your eyes stay on the words. Some adhkar have a small source line below. |
| 0:38–0:46 | الذكر الذي يتكرر عشر مرات تضغطه عشرًا، والدائرة تعدّ عنك. | A dhikr said ten times, you tap ten times; the circle keeps count for you. |
| 0:46–0:54 | بعد آخر ذكر تظهر صفحة الإتمام: «ما شاء الله»، و«أتممت» مع اسم الباب. اضغط «تم». | After the last dhikr comes the completion page: “Ma sha Allah” and “You completed” with the chapter's name. Tap “Done”. |
| 0:54–1:00 | افتحه مرة أخرى اليوم: يُفتح في وضع «مراجعة». وإن خرجت في منتصفه عدت إليه. | Open it again today and it opens in review mode. Leave halfway, and you come back to that spot. |
| 1:00–1:04 | غدًا: الصباح أو المساء أو الكل. | Tomorrow: morning, evening or all. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Adhkar «حصن المسلم» | (hold) | wait |  | 6.0 s |  |
| 2 | 0:07 | Adhkar | card «الأذكار بعد السلام من الصلاة» | click | text: الأذكار بعد السلام من الصلاة | 2.0 s | 12th daily card; scroll down 3 clicks first if it is below the fold. |
| 3 | 0:10 | Reader «الأذكار بعد السلام من الصلاة» | line «الدعاء 1 من 8» | wait_for | text: الدعاء 1 من 8 | 4.0 s |  |
| 4 | 0:15 | Reader | counter circle «1» under the text | hover | fraction: [0.5, 0.42] | 6.0 s | Circle position depends on text length; hover only. |
| 5 | 0:22 | Reader | dhikr text (upper card area) | click | fraction: [0.5, 0.2] | 1.6 s | 1 → ✓ and «تم — اسحب للمتابعة»; next dhikr slides in after about 0.9 s. |
| 6 | 0:24 | Reader | dhikr text (items 2, 3, 4: one count each) | click {'times': 3, 'interval_s': 1.6} | fraction: [0.5, 0.2] | 1.6 s | Three single clicks 1.6 s apart, so each page has slid in before the next click. |
| 7 | 0:30 | Reader, «الدعاء 5 من 8» | dhikr text (counted 3 times) | click {'times': 3, 'interval_s': 0.6} | fraction: [0.5, 0.2] | 1.6 s | Circle 3 → 2 → 1 → ✓. |
| 8 | 0:35 | Reader, «الدعاء 6 من 8» | dhikr text, then hover its source footnote | click | fraction: [0.5, 0.2] | 2.5 s |  |
| 9 | 0:39 | Reader, «الدعاء 7 من 8» | dhikr text (counted 10 times) | click {'times': 10, 'interval_s': 0.5} | fraction: [0.5, 0.2] | 2.0 s | Circle counts 10 → ✓. |
| 10 | 0:46 | Reader, «الدعاء 8 من 8» | dhikr text (last, one count) | click | fraction: [0.5, 0.2] | 1.5 s |  |
| 11 | 0:48 | Completion page | «ما شاء الله» and «أتممت الأذكار بعد السلام من الصلاة» | wait_for | text: ما شاء الله | 4.0 s |  |
| 12 | 0:52.5 | Completion page | full-width button «تم» under «جزاك الله خيرًا 🌿» | click | fraction: [0.5, 0.375] | 1.5 s | A text find for «تم» would also hit «أتممت …»; use the button's position (confirm in the dry run). Back on «حصن المسلم»; the card now shows ✓ and 🔥. |
| 13 | 0:55 | Adhkar | card «الأذكار بعد السلام من الصلاة» | click | text: الأذكار بعد السلام من الصلاة | 1.5 s |  |
| 14 | 0:57 | Reader (review) | line «مراجعة — 1 من 8», circle already ✓ | wait_for | text: مراجعة | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | التطبيق يعدّ معك | The app counts with you | መተግበሪያው አብሮዎት ይቆጥራል |
| 0:06–0:13 | «الأذكار بعد السلام من الصلاة» | “Adhkar after the prayer” | «ከሶላት በኋላ ያሉ አዝካሮች» |
| 0:13–0:21 | الدائرة = المرات الباقية • اضغط الذكر | Circle = times left • tap the dhikr | ክቡ = የቀሩ ጊዜያት • ዚክሩን ይንኩ |
| 0:21–0:30 | عند الصفر ✓ ثم التالي وحده | At zero ✓, then the next by itself | ዜሮ ላይ ✓፣ ከዚያ ቀጣዩ በራሱ |
| 0:30–0:38 | نقرة خفيفة على الهاتف • سطر المصدر | A light tap on the phone • source line | በስልክ ቀላል ንዝረት • የምንጭ መስመር |
| 0:38–0:46 | عشر مرات؟ الدائرة تعدّ عنك | Ten times? The circle counts for you | አሥር ጊዜ? ክቡ ይቆጥርልዎታል |
| 0:46–0:54 | «ما شاء الله» ← «تم» | “Ma sha Allah” → “Done” | «ማሻአላህ» → «ተከናውኗል» |
| 0:54–1:00 | «مراجعة» • يكمل من حيث توقفت | “Review” • resumes where you stopped | «ክለሳ» • ካቆሙበት ይቀጥላል |
| 1:00–1:04 | غدًا: الصباح أو المساء أو الكل | Tomorrow: morning, evening or all | ነገ፦ ጠዋት፣ ማታ ወይም ሁሉም |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P8 (Medium): with a mouse you can't swipe back or forward between adhkar on Windows (no drag scrolling, no ‹ › buttons or arrow keys); the video uses auto-advance only.
- WSH-P31 (Improvement): no Space or Enter key to count on Windows.
- New, not in FIX_PLAN: after a resume, the adhkar before the resume point keep their full count, so finishing the rest shows the completion page but never marks the chapter done today (no ✓ or 🔥). adhkar_category_screen.dart _load sets every item's remaining count to repeatCount while _tap needs every count at 0. The video does the chapter in one go.

## Windows vs Android

Same flow. Haptic taps on Android only; on Windows moving between adhkar without counting needs a swipe, which a mouse can't do in this build.

## Changed from the syllabus after checking the code

- Uses «الأذكار بعد السلام من الصلاة» (8 adhkar, counts 1 to 10) so a full chapter, its completion page and review mode fit in one take.
- The hint under the circle reads «اضغط للتكرار» before zero and «تم — اسحب للمتابعة» at zero; the auto-advance waits about 0.45 s, then slides.
- The completion page shows «ما شاء الله», «أتممت <chapter>», «جزاك الله خيرًا 🌿» and a «تم» button.
- Resume is narrated, not shown, because of the new bug above.
- Friday check: WSH-P8 (Medium, mouse swipe and ‹ › buttons) may land soon; if it does, add the arrows to this video.

Code: lib/screens/adhkar_category_screen.dart (_load resume + _remaining, _tap haptics + completion, _advanceAfterDone 450 ms, _resetFocusTimer 4 s, adc_dua_counter/adc_review_counter, _AdhkarItemCard adc_tap_repeat/adc_done_swipe/footnote, _CompletionPage adc_completed + feedback_done); lib/repositories/adhkar_repository.dart (resumePosition same-day); assets/adhkar/hisn_almuslim.json repeat counts.
