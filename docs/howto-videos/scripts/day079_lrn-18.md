# Day 79 · LRN-18 · أدوات صفحة الآية / Ayah Study tools: size, sepia, notebook, tree

Amharic title: የአንቀጽ ጥናት መሣሪያዎች፦ መጠን፣ ወረቀት፣ ማስታወሻ፣ ዛፍ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** في أعلى صفحة «دراسة الآية» أربع أدوات صغيرة تجعل القراءة أريح.
- **English:** At the top of the Ayah Study page, four small tools make reading easier.
- **Amharic (needs native check):** በአንቀጽ ጥናት ገጽ አናት ላይ ንባብን የሚያቀሉ አራት ትናንሽ መሣሪያዎች አሉ።

## Before recording

- Start on Ayah Study «الفاتحة • 2» in the cards view: Mushaf page 1 → tap mark ② → «التفسير كاملًا» → «كل المصادر», before recording.
- Text size «عادي», sepia off. The size setting is app-wide: set it back to «عادي» after recording.
- App-bar icons from the left edge (Arabic layout): sepia ☀, «حجم الخط», «دفتري لهذه الآية», «شجرة أصول التفسير». Fallback offsets below assume 48 px buttons; measure in the dry run.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | في أعلى صفحة «دراسة الآية» أربع أدوات صغيرة تجعل القراءة أريح. | At the top of the Ayah Study page, four small tools make reading easier. |
| 0:06–0:14 | اضغط أيقونة «حجم الخط»: تظهر أحجام «صغير» و«عادي» و«كبير» و«أكبر». اختر «كبير». | Tap the “Font Size” icon: sizes Small, Normal, Large and Larger appear. Choose Large. |
| 0:14–0:21 | يكبر النص في الصفحة وفي التطبيق كله. أغلق النافذة، وارجع إلى «عادي» متى شئت. | The text grows on this page and across the app. Close the sheet, and go back to Normal whenever you like. |
| 0:21–0:29 | واضغط الشمس، «الوضع الورقي»: تصير الصفحة بلون الورق، أريح للعين. اضغطها مرة أخرى للرجوع. | Tap the sun, “Sepia Mode”: the page turns paper-coloured, easier on the eyes. Tap again to switch back. |
| 0:29–0:37 | أيقونة الكتاب «دفتري لهذه الآية» تفتح دفتر هذه الآية مباشرة. ثم اضغط «رجوع». | The book icon, “My notebook for this ayah”, opens this ayah's notebook directly. Then press Back. |
| 0:37–0:45 | وأيقونة الشجرة «شجرة أصول التفسير» تريك أصول التفسير في هذه الآية. | The tree icon, “Principles of tafsir tree”, shows the principles of tafsir in this ayah. |
| 0:45–0:52 | اضغط «رجوع» لتعود إلى صفحة الآية. | Press Back to return to the ayah page. |
| 0:52–0:56 | بهذا أكملنا بطاقات الآية وصفحتها. | That completes the ayah cards and the ayah page. |
| 0:56–1:00 | وغدًا: «قارن التفاسير». | Tomorrow: “Compare Tafsirs”. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Ayah Study «الفاتحة • 2», cards | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Ayah Study | app-bar icon «حجم الخط» (Aa) | click | name: حجم الخط | 2.0 s |  |
| 3 | 0:08.5 | Size sheet | chips «صغير» «عادي» «كبير» «أكبر» | wait_for | text: أكبر | 3.0 s |  |
| 4 | 0:12 | Size sheet | chip «كبير» | click | text: كبير | 3.5 s | Text find must hit «كبير», not «أكبر»: use an exact match. |
| 5 | 0:16 | Size sheet | page area above the sheet | click | fraction: [0.5, 0.14] | 5.0 s | Sheet closes; the cards' text is larger. |
| 6 | 0:21 | Ayah Study | app-bar sun «الوضع الورقي» | click | name: الوضع الورقي | 4.5 s |  |
| 7 | 0:26 | Ayah Study, sepia | app-bar sun «الوضع الورقي» again | click | name: الوضع الورقي | 3.0 s |  |
| 8 | 0:29 | Ayah Study | app-bar book «دفتري لهذه الآية» | click | name: دفتري لهذه الآية | 1.5 s |  |
| 9 | 0:31 | «دفتر الآية» | app-bar title | wait_for | text: دفتر الآية | 3.0 s |  |
| 10 | 0:34.5 | «دفتر الآية» | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.5 s |  |
| 11 | 0:37 | Ayah Study | app-bar tree «شجرة أصول التفسير» | click | name: شجرة أصول التفسير | 1.5 s |  |
| 12 | 0:39 | «شجرة أصول التفسير» · «الفاتحة · 2» | app-bar title | wait_for | text: شجرة أصول التفسير | 6.0 s |  |
| 13 | 0:45 | Usul tree | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.5 s |  |
| 14 | 0:48 | Ayah Study «الفاتحة • 2», cards | (hold on the page, text still «كبير») | wait |  | 12.0 s | Set the size back to «عادي» after recording (prep). |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | أربع أدوات في الأعلى | Four tools at the top | ከላይ አራት መሣሪያዎች |
| 0:06–0:14 | «حجم الخط» ← «كبير» | “Font Size” → “Large” | «የቅርጸ-ቁምፊ መጠን» → «ትልቅ» |
| 0:14–0:21 | يكبر في التطبيق كله | It grows across the app | በመተግበሪያው ሁሉ ይጨምራል |
| 0:21–0:29 | ☀ «الوضع الورقي» | ☀ “Sepia Mode” | ☀ «የወረቀት ገጽታ» |
| 0:29–0:37 | 📖 «دفتري لهذه الآية» | 📖 “My notebook for this ayah” | 📖 «ለዚህ አንቀጽ ማስታወሻዬ» |
| 0:37–0:45 | 🌳 «شجرة أصول التفسير» | 🌳 “Principles of tafsir tree” | 🌳 «የተፍሲር መሠረቶች ዛፍ» |
| 0:45–0:52 | «رجوع» | Back | «ተመለስ» |
| 0:52–0:56 | اكتملت بطاقات الآية | Ayah cards: done | የአንቀጹ ካርዶች ተጠናቀቁ |
| 0:56–1:00 | غدًا: «قارن التفاسير» | Tomorrow: “Compare Tafsirs” | ነገ፦ «ትርጓሜዎችን ያወዳድሩ» |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The size icon is a text-fields icon (not «Aa» text); its tooltip is «حجم الخط». Chips are «صغير», «عادي», «كبير», «أكبر», and the size applies to the whole app.
- Friday check: PR #25 (open) touches ayah_study_screen.dart; re-check the four app-bar icons after it merges.

Code: lib/screens/ayah_study_screen.dart (AppBar actions: usul_tree_title, ayah_notebook_open_action, font_size_tooltip → _pickFontSize ChoiceChips TextScalePreferenceService.presets, sepia_mode_tooltip toggles _sepia background 0xFFF5EEDC); lib/services/text_scale_preference_service.dart (ts_small/ts_normal/ts_large/ts_larger); lib/main.dart:267 app-wide scaleNotifier.
