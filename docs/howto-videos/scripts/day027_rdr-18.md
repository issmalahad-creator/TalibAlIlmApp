# Day 27 · RDR-18 · راحة القراءة / Reading comfort: night mode, page colour, text size

Amharic title: የንባብ ምቾት (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اجعل المصحف مريحًا لعينيك، وكل اختيار يبقى محفوظًا.
- **English:** Make the Mushaf easy on your eyes; every choice is remembered.
- **Amharic (needs native check):** ሙስሐፉን ለዓይንዎ ምቹ ያድርጉት፤ እያንዳንዱ ምርጫ ይታወሳል።

## Before recording

- Mushaf home in Arabic on page 3, bars showing; night mode off, paper «original», app text size «عادي», keep-screen-on off.
- Dry run: open ☰ and scroll so «الخصائص» shows; note the y of the paper circles (PAPER) after that scroll.
- After recording: night off, paper original, size «عادي» (the steps end there; check).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اجعل المصحف مريحًا لعينيك، وكل اختيار يبقى محفوظًا. | Make the Mushaf easy on your eyes; every choice is remembered. |
| 0:06–0:14 | افتح «قائمة المصحف» وانزل إلى قسم «الخصائص». | Open the “Mushaf menu” and scroll to the “Features” section. |
| 0:14–0:22 | فعّل «الوضع الليلي»: صفحة داكنة وحروف فاتحة للقراءة في الليل. ثم أطفئه. | Turn on “Night mode”: a dark page and light letters for reading at night. Then turn it off. |
| 0:22–0:31 | و«لون المصحف»: خمس دوائر للورق: الأصلي، والكريمي، والأخضر الهادئ، والأزرق الهادئ، والرملي. | “Page colour”: five paper circles: original, cream, soft green, soft blue and sand. |
| 0:31–0:40 | و«حجم الخط في التطبيق»: كل اختيار مكتوب بحجمه. يغيّر التفسير والترجمة ولوحة الكلمة. | “App Font Size”: each choice is drawn at its own size. It changes tafsīr, translations and the word panel. |
| 0:40–0:47 | أما صفحة المصحف نفسها فتُكبَّر بإصبعين على الهاتف. | The Mushaf page itself is zoomed with two fingers on the phone. |
| 0:47–0:55 | و«إبقاء الشاشة مضاءة أثناء القراءة» يمنع الهاتف من إطفاء الشاشة. يعمل على أندرويد. | “Keep screen on while reading” stops the phone turning the screen off. It works on Android. |
| 0:55–1:02 | غدًا: وضع التجويد. | Tomorrow: tajwīd colouring. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 3 | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | ☰ «قائمة المصحف» | click | name: قائمة المصحف (fallback [-512, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | Mushaf menu | menu list | scroll {'direction': 'down', 'clicks': 10} | fraction: [0.5, 0.65] | 2.0 s |  |
| 4 | 0:10 | Mushaf menu | section header «الخصائص» | hover | text: الخصائص | 4.0 s |  |
| 5 | 0:14 | Mushaf menu | switch «الوضع الليلي» | click | text: الوضع الليلي | 4.0 s | Page and menu turn dark. |
| 6 | 0:18 | Mushaf menu (night) | switch «الوضع الليلي» | click | text: الوضع الليلي | 4.0 s |  |
| 7 | 0:22 | Mushaf menu | cream circle | click | fraction: [0.665, 0.55] | 2.5 s |  |
| 8 | 0:25 | Mushaf menu | soft green circle | click | fraction: [0.5, 0.55] | 2.0 s |  |
| 9 | 0:27 | Mushaf menu | sand circle | click | fraction: [0.167, 0.55] | 2.0 s |  |
| 10 | 0:29 | Mushaf menu | original circle (✓ returns there) | click | fraction: [0.83, 0.55] | 2.0 s |  |
| 11 | 0:31 | Mushaf menu | size pill «كبير» | click | text: كبير | 3.0 s |  |
| 12 | 0:34 | Mushaf menu | size pill «أكبر» | click | text: أكبر | 3.0 s |  |
| 13 | 0:37 | Mushaf menu | size pill «عادي» | click | text: عادي | 3.0 s |  |
| 14 | 0:40 | Mushaf menu | hint «… صفحة المصحف تُكبَّر بإصبعين.» | hover | text: صفحة المصحف تُكبَّر بإصبعين | 7.0 s |  |
| 15 | 0:47 | Mushaf menu | switch «إبقاء الشاشة مضاءة أثناء القراءة» | hover | text: إبقاء الشاشة مضاءة أثناء القراءة | 8.0 s | Hover only (it does nothing on Windows). |
| 16 | 0:55 | Mushaf menu | keyboard | key `Escape` |  | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | راحة القراءة — تُحفظ اختياراتك | Reading comfort — choices remembered | የንባብ ምቾት — ምርጫዎ ይታወሳል |
| 0:06–0:14 | «قائمة المصحف» ← «الخصائص» | “Mushaf menu” → “Features” | «የሙስሐፍ ምናሌ» → «ባሕሪያት» |
| 0:14–0:22 | «الوضع الليلي» | “Night mode” | «የሌሊት ሁነታ» |
| 0:22–0:31 | «لون المصحف»: خمسة ألوان للورق | “Page colour”: five paper tones | «የገጽ ቀለም»፦ አምስት የወረቀት ቀለሞች |
| 0:31–0:40 | «حجم الخط في التطبيق» | “App Font Size” | «የመተግበሪያው የፊደል መጠን» |
| 0:40–0:47 | صفحة المصحف: بإصبعين | The Mushaf page: two fingers | የሙስሐፉ ገጽ፦ በሁለት ጣት |
| 0:47–0:55 | «إبقاء الشاشة مضاءة» — أندرويد | “Keep screen on” — Android | «ማያው እንደበራ ይቆይ» — አንድሮይድ |
| 0:55–1:02 | غدًا: وضع التجويد | Tomorrow: tajwīd colouring | ነገ፦ የተጅዊድ ቀለም |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P4 (Medium): on Windows the page cannot be zoomed (no Ctrl+wheel, no + / −).
- RDR-P6 (Low): «إبقاء الشاشة مضاءة» is shown on Windows but does nothing there.
- RDR-P14 (Low): with night mode on, the word/ayah cards and several sheets still open bright.

## Windows vs Android

«إبقاء الشاشة مضاءة» only works on Android (Windows follows its own sleep settings); page zoom is a two-finger gesture on the phone only.

## Changed from the syllabus after checking the code

- Size pills are «صغير», «عادي», «كبير», «أكبر»; the hint reads «للتفسير والترجمة ولوحة الكلمة وكل نصوص التطبيق. صفحة المصحف تُكبَّر بإصبعين.»
- Order in «الخصائص» (code): «الاستماع للآية», «تحميل التلاوات», «الوضع الليلي», «إبقاء الشاشة مضاءة أثناء القراءة», «وضع التجويد», «لون المصحف», «حجم الخط في التطبيق».
- Friday check: RDR-P4 (Medium) may add zoom on Windows and change the pinch hint; RDR-P6 may hide the keep-screen-on row on Windows.

Code: lib/screens/mushaf_semantic_reader_screen.dart (_openMenu header mushaf_section_features: toggle night_mode (_setNight), keep_screen_on (ScreenAwake), mushaf_tajweed_mode, mushaf_paper_color + _tones (5), font_size_label + _sizePill (TextScalePreferenceService presets ts_small / ts_normal / ts_large / ts_larger), mushaf_font_size_hint); lib/services/screen_awake.dart; lib/services/text_scale_preference_service.dart.
