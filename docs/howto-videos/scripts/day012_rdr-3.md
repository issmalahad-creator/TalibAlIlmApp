# Day 12 · RDR-3 · العودة إلى حيث توقفت / Leaving and coming back to the same page

Amharic title: ወዳቆሙበት ገጽ መመለስ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اترك المصحف متى شئت؛ سيعيدك دائمًا إلى حيث توقفت.
- **English:** Leave the Mushaf whenever you like; it always brings you back to where you stopped.
- **Amharic (needs native check):** ሙስሐፉን በፈለጉ ጊዜ ይተዉት፤ ሁልጊዜ ወዳቆሙበት ይመልስዎታል።

## Before recording

- Mushaf home in Arabic, vertical view, on an early page (e.g. page 3). Arabic keyboard layout ready (or paste «الكهف»).
- The recording script must relaunch talib_alilm_app.exe at the same window place and size after Alt+F4. If that is hard, record two takes and join them at t=29.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اترك المصحف متى شئت؛ سيعيدك دائمًا إلى حيث توقفت. | Leave the Mushaf whenever you like; it always brings you back to where you stopped. |
| 0:06–0:14 | اذهب إلى أي صفحة. هنا نكتب «الكهف» في «انتقل إلى» فنصل إلى أول السورة. | Go to any page. Here we type “al-Kahf” in “Go to” and land at the start of the surah. |
| 0:14–0:22 | افتح قسمًا آخر من «كل الأقسام»، مثل «التسبيح»، ثم ارجع بسهم الرجوع. | Open another section from “All sections”, like “Tasbih”, then come back with the back arrow. |
| 0:22–0:29 | تجد المصحف على الصفحة نفسها: الجزء الخامس عشر، سورة الكهف. | The Mushaf is on the same page: juzʼ fifteen, Surat al-Kahf. |
| 0:29–0:38 | والآن أغلق البرنامج تمامًا، ثم شغّله من جديد واضغط شاشة البداية. | Now close the program completely, then start it again and tap the opening screen. |
| 0:38–0:47 | يفتح المصحف على الصفحة نفسها، وقد تظهر لحظةً رسالة: «تابعتَ من حيث توقفت» مع رقم الصفحة. | The Mushaf opens on the same page, and a message may flash: “Continuing where you stopped” with the page number. |
| 0:47–0:55 | فللتطبيق موضع واحد يُحفظ كلما قلّبت صفحة، فلا تحتاج إلى تذكّره. | The app keeps one place, saved every time you turn a page, so you never need to remember it. |
| 0:55–1:00 | غدًا: تكبير الصفحة على الهاتف. | Tomorrow: zooming the page on the phone. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | keyboard | key `Ctrl+G` |  | 1.5 s | Opens «انتقل إلى». |
| 3 | 0:08 | Go to «انتقل إلى» | search box | click | text: صفحة، سورة | 0.5 s | Hint text «صفحة، سورة، «البقرة ٢٥٥»، جزء ١٧…». |
| 4 | 0:09 | Go to | search box | type `الكهف` | focused:  | 2.0 s | First result «الكهف» with «صفحة ٢٩٣». |
| 5 | 0:12 | Go to | keyboard | key `Enter` |  | 2.0 s | Goes to the best match. |
| 6 | 0:14 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 0.8 s |  |
| 7 | 0:15 | Side menu | search box | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 8 | 0:16 | Side menu › search | search box | type `تسبيح` | focused:  | 1.5 s |  |
| 9 | 0:18 | Side menu › search | result «التسبيح» | click | text: التسبيح | 2.0 s |  |
| 10 | 0:20 | Tasbih «التسبيح» | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.5 s |  |
| 11 | 0:22 | Mushaf (home) | title «الجزء 15» / «الكهف» | hover | offset_from_top_right_px: [-110, 24] | 6.0 s |  |
| 12 | 0:30 | Mushaf (home) | keyboard | key `Alt+F4` |  | 1.5 s | The app closes. |
| 13 | 0:32 | Windows desktop | talib_alilm_app.exe | launch | path: build\windows\x64\runner\Release\talib_alilm_app.exe | 0.5 s | Same window place and size as before. |
| 14 | 0:33 | Splash | text «اضغط للمتابعة» | wait_for | text: اضغط للمتابعة | 8.0 s | Usually 4–6 s. |
| 15 | 0:39 | Splash | anywhere | click | fraction: [0.5, 0.4] | 1.0 s |  |
| 16 | 0:40 | Mushaf (home) | title «الجزء 15» / «الكهف» | hover | offset_from_top_right_px: [-110, 24] | 7.0 s | If the resume message is still showing at the bottom, it is in shot; it lasts 2 s and may end under the splash. |
| 17 | 0:48 | Mushaf (home) | page | hover | fraction: [0.5, 0.5] | 7.0 s |  |
| 18 | 0:55 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | يعيدك دائمًا إلى حيث توقفت | Always back to where you stopped | ሁልጊዜ ወዳቆሙበት ይመልስዎታል |
| 0:06–0:14 | «انتقل إلى» ← «الكهف» | “Go to” → “al-Kahf” | «ወደ … ሂድ» → «አል-ካህፍ» |
| 0:14–0:22 | افتح قسمًا آخر، ثم ارجع | Open another section, then come back | ሌላ ክፍል ይክፈቱ፣ ከዚያ ይመለሱ |
| 0:22–0:29 | الصفحة نفسها: الجزء ١٥، الكهف | Same page: juzʼ 15, al-Kahf | ያው ገጽ፦ ጁዝእ 15፣ አል-ካህፍ |
| 0:29–0:38 | أغلق البرنامج ثم شغّله من جديد | Close the program, then start it again | ፕሮግራሙን ይዝጉ፣ ከዚያ እንደገና ያስጀምሩት |
| 0:38–0:47 | «تابعتَ من حيث توقفت · صفحة …» | “Continuing where you stopped · page …” | «ካቆሙበት ቀጠሉ · ገጽ …» |
| 0:47–0:55 | موضع واحد يُحفظ مع كل صفحة | One place, saved with every page | በእያንዳንዱ ገጽ የሚቀመጥ አንድ ቦታ |
| 0:55–1:00 | غدًا: تكبير الصفحة | Tomorrow: zooming the page | ነገ፦ ገጹን ማጉላት |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P13 (Low): «المصحف» in the side menu opens a second reader on top of the home reader. This video does not use it.
- RDR-P16 (Low): the top-bar juzʼ shows Western digits («الجزء 15»).

## Windows vs Android

Same on both. On Android, closing from the recent-apps list and reopening resumes the same way.

## Changed from the syllabus after checking the code

- Leaving is shown with another section («التسبيح») and with closing the program, not by opening a second reader from «المصحف» in the menu (RDR-P13).
- The resume message lasts 2 s and is shown as the screen builds, so it may already be gone when the opening screen clears; narration says it «may» show.
- The page is saved on every page change (mushafLastPage + shared preference), not on exit.

Code: lib/screens/mushaf_semantic_reader_screen.dart (_setCurrent saves _lastPagePrefKey and mushafLastPage; initState resume + mushaf_resumed snackbar 2 s; _followLastPage); lib/widgets/mushaf/mushaf_go_to_sheet.dart (onSubmitted → hits.first); lib/widgets/mushaf/go_to_query.dart; lib/screens/startup_gate.dart (MainShell builds under the splash).
