# Day 82 · LRN-21 · دفتر الآية: الإضافة / Ayah notebook: write your first entry

Amharic title: የአያ ማስታወሻ፦ የመጀመሪያ ግቤትዎን ይጻፉ (needs native check)

Length: about 65 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ما تتعلّمه عن الآية يضيع إن لم تكتبه. دفتر الآية يحفظه لك.
- **English:** What you learn about an ayah is lost if you don't write it down. The ayah notebook keeps it.
- **Amharic (needs native check):** ስለ አያ የሚማሩት ካልጻፉት ይጠፋል። የአያ ማስታወሻ ደብተሩ ይጠብቅልዎታል።

## Before recording

- Open the Ayah Study page for البقرة 144: Mushaf → Ctrl+G «انتقل إلى» → page 22 → click the number of ayah 144 → in the ayah card choose the tab «الترجمة» → press the button «الترجمة» under the panel. The page opens with the title «البقرة • 144» and the chip «تفسير وترجمة» selected.
- The notebook for البقرة 144 must be empty: use a test profile, or delete old entries for this ayah first.
- Arabic keyboard layout ready (Win+Space), or paste the sentence into the box.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ما تتعلّمه عن الآية يضيع إن لم تكتبه. دفتر الآية يحفظه لك. | What you learn about an ayah is lost if you don't write it down. The ayah notebook keeps it. |
| 0:06–0:13 | في صفحة دراسة الآية اضغط أيقونة الكتاب في الأعلى: «دفتري لهذه الآية». | On the Ayah Study page, press the book icon at the top: “My notebook for this ayah”. |
| 0:13–0:20 | في الأعلى الآية، وتحتها: لا مداخل بعد، أضف أول ما تعلّمته. | The ayah is at the top, and under it: nothing yet, add the first thing you learned. |
| 0:20–0:28 | اضغط «إضافة إلى دفتر الآية»، واكتب في المربع ما فهمته بكلماتك. | Press “Add to ayah notebook” and write what you understood, in your own words. |
| 0:28–0:37 | اختر نوع المدخل: «فائدة» مثلًا. و«المزيد» يُظهر سبعة أنواع أخرى، منها فائدة لغوية وفقهية. | Choose the entry type, “Benefit” for example. “More” shows seven other types, such as linguistic and fiqh points. |
| 0:37–0:45 | ثم صفة ما كتبت: «نقل» عن كتاب، أو «فهمي»، أو «استنباط»، أو «سؤال». | Then what kind of writing it is: “Quoted” from a book, “My understanding”, “Derived”, or “Question”. |
| 0:45–0:52 | وأضف وسمًا إن شئت، مثل «القبلة»، لتجمع المداخل المتشابهة لاحقًا. | Add a tag if you like, such as “Qibla”, to group similar entries later. |
| 0:52–0:59 | زر «حفظ» لا يعمل حتى تكتب نصًا. اضغطه، فيظهر: أُضيف إلى دفتر الآية. | “Save” stays off until you type something. Press it, and you see: added to the ayah notebook. |
| 0:59–1:05 | غدًا: أضف مصدر الفائدة إلى المدخل. | Tomorrow: add the source of what you learned. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Ayah Study «البقرة • 144» | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Ayah Study | book icon (tooltip «دفتري لهذه الآية»), third icon from the left end of the app bar (actions sit on the left in Arabic) | hover | name: دفتري لهذه الآية (fallback [-416, 28] px from top-right) | 2.5 s |  |
| 3 | 0:09 | Ayah Study | book icon «دفتري لهذه الآية» | click | name: دفتري لهذه الآية (fallback [-416, 28] px from top-right) | 3.0 s | «دفتر الآية» opens, subtitle «البقرة — آية 144». |
| 4 | 0:13 | Ayah notebook «دفتر الآية» | ayah card and the empty line | hover | text: لا مداخل بعد | 6.5 s |  |
| 5 | 0:20 | Ayah notebook | floating button «إضافة إلى دفتر الآية» (bottom) | click | text: إضافة إلى دفتر الآية | 1.5 s | Sheet opens with the cursor in the text box. |
| 6 | 0:22 | Ayah notebook › add sheet | text box «اكتب هنا ما تعلّمته عن هذه الآية...» | type `أراجع تفسير هذه الآية في درس الغد، وأكتب ما فهمته هنا.` | focused:  | 5.0 s | A neutral demo sentence; no quotation and no claim about the meaning. |
| 7 | 0:28 | Ayah notebook › add sheet | type chip «فائدة» | click | text: فائدة | 3.0 s | Match the chip whose whole label is «فائدة» (not «فائدة لغوية»; those appear only after «المزيد»). |
| 8 | 0:31 | Ayah notebook › add sheet | chip «المزيد» | click | text: المزيد | 5.5 s | Seven more types appear; «المزيد» disappears. |
| 9 | 0:37 | Ayah notebook › add sheet | stance chip «فهمي» | click | text: فهمي | 7.5 s |  |
| 10 | 0:45 | Ayah notebook › add sheet | tag box «وسم (اختياري)…» | click | text: وسم (اختياري) | 0.5 s |  |
| 11 | 0:46 | Ayah notebook › add sheet | tag box | type `القبلة` | focused:  | 5.5 s |  |
| 12 | 0:52 | Ayah notebook › add sheet | button «حفظ» | hover | text: حفظ | 3.0 s |  |
| 13 | 0:55 | Ayah notebook › add sheet | button «حفظ» | click | text: حفظ | 4.0 s | Sheet closes, snackbar «أُضيف إلى دفتر الآية», the entry card shows «فائدة · فهمي · القبلة». |
| 14 | 0:59 | Ayah notebook | (hold on the new entry) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اكتب ما تتعلّمه عن كل آية | Write down what you learn about each ayah | ስለ እያንዳንዱ አያ የሚማሩትን ይጻፉ |
| 0:06–0:13 | أيقونة الكتاب: «دفتري لهذه الآية» | Book icon: “My notebook for this ayah” | የመጽሐፍ ምልክት፦ «የዚህ አያ ማስታወሻዬ» |
| 0:13–0:20 | «لا مداخل بعد» | “Nothing yet” | «እስካሁን ምንም የለም» |
| 0:20–0:28 | «إضافة إلى دفتر الآية» ثم اكتب | “Add to ayah notebook”, then write | «ወደ አያ ማስታወሻ ጨምር» ከዚያ ይጻፉ |
| 0:28–0:37 | النوع: فائدة • «المزيد» لسبعة أخرى | Type: Benefit • “More” for seven others | ዓይነት፦ ጥቅም • ለሌሎች ሰባት «ተጨማሪ» |
| 0:37–0:45 | نقل • فهمي • استنباط • سؤال | Quoted • Mine • Derived • Question | የተጠቀሰ • የእኔ ግንዛቤ • የተገኘ • ጥያቄ |
| 0:45–0:52 | وسم اختياري لجمع المتشابه | Optional tag to group similar entries | ተመሳሳይ ግቤቶችን ለመሰብሰብ አማራጭ መለያ |
| 0:52–0:59 | «حفظ» ← أُضيف إلى دفتر الآية | “Save” → added to the ayah notebook | «አስቀምጥ» → ወደ አያ ማስታወሻ ታክሏል |
| 0:59–1:05 | غدًا: مصدر الفائدة | Tomorrow: the source | ነገ፦ ምንጩ |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P16 (Low): the ayah card's «أضف إلى دفتري» opens the notebook list instead of the add sheet. This video enters from the Ayah Study icon and presses the add button itself.
- LRN-P23 (Low): a failed save leaves «حفظ» greyed with no message.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Entered from the Ayah Study page's app-bar icon (tooltip «دفتري لهذه الآية»), since the ayah card's button doesn't open the sheet (LRN-P16).
- The add button is a floating button at the bottom with the label «إضافة إلى دفتر الآية».
- Tag hint text is «وسم (اختياري): عقيدة، بلاغة، الطهارة...»; recent-tag chips appear only once you have tags.

Code: lib/screens/ayah_notebook_screen.dart (FloatingActionButton ayah_notebook_add_action; ayah_notebook_empty; _openEntrySheet: body hint, primary/secondary type chips, ayah_entry_more_types, stance chips, topic hint, save disabled while body empty, ayah_entry_saved_toast); lib/models/ayah_study_entry.dart (AyahEntryTypes, AyahEntryStances); lib/screens/ayah_study_screen.dart (app-bar icon ayah_notebook_open_action).
