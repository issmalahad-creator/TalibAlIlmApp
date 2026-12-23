# Day 167 · LIB-11 · ملاحظة ونسخ ومشاركة / Note, copy and share from a selection

Amharic title: ከምርጫ ማስታወሻ፣ መቅዳት እና ማጋራት (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** من التحديد نفسه: أضف ملاحظة، أو انسخ النص، أو شاركه مع مصدره.
- **English:** From the same selection: add a note, copy the text, or share it with its source.
- **Amharic (needs native check):** ከዚያው ምርጫ፦ ማስታወሻ ያክሉ፣ ጽሑፉን ይቅዱ፣ ወይም ከምንጩ ጋር ያጋሩት።

## Before recording

- Start in the reader of the day-160 book, opened as library › «الأقسام» › «العقيدة» › first book › «بدء القراءة», so four Esc presses lead back to the library home. Internet on: the library catalogue, book pages and online search come from turath.io.
- Reader on page 12 with the green highlight from day 166 (pen colour green). Use three other lines lower on the page.
- Dry run: check what «نشر» opens on Windows (the Windows share window). If nothing opens, keep the click and cut the Esc step.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | من التحديد نفسه: أضف ملاحظة، أو انسخ النص، أو شاركه مع مصدره. | From the same selection: add a note, copy the text, or share it with its source. |
| 0:06–0:14 | حدّد جملة، ثم اضغط أيقونة «أضف ملاحظة» بعد النقاط الملوّنة. | Select a sentence, then press the “Add note” icon after the coloured dots. |
| 0:14–0:22 | تُظلَّل الجملة بلونك الحالي، ويصعد حقل صغير للملاحظة. | The sentence is highlighted in your current colour, and a small note field slides up. |
| 0:22–0:31 | اكتب ملاحظتك، ثم اضغط علامة الصح داخل الحقل، أو أغلقه. تُحفظ وحدها، بلا زر «حفظ». | Write your note, then press the tick inside the field, or close it. It saves itself, no Save button. |
| 0:31–0:39 | حدّد جملة أخرى، واضغط «نسخ»: صار النص في الحافظة، فالصقه حيث شئت. | Select another sentence and press Copy: the text is on the clipboard, paste it anywhere. |
| 0:39–0:48 | وحدّد مرة ثالثة واضغط «نشر»: يُرسَل النص ومعه اسم الكتاب ورقم الصفحة. | Select a third time and press Share: the text goes with the book's name and the page number. |
| 0:48–0:56 | على الهاتف تفتح قائمة المشاركة، وعلى ويندوز نافذة المشاركة في النظام. | On the phone the share menu opens; on Windows, the system's share window. |
| 0:56–1:02 | غدًا: فتح التظليل وتغيير لونه. | Tomorrow: opening a highlight and changing its colour. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Reader, page 12 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Reader | a sentence lower on the page | drag {'to_fraction': [0.35, 0.48], 'seconds': 1.2} | fraction: [0.95, 0.48] | 1.0 s |  |
| 3 | 0:09 | Reader (text selected) | inside the selection | right_click | fraction: [0.65, 0.48] | 1.5 s |  |
| 4 | 0:11 | Reader › colour bar | icon «أضف ملاحظة» | click | name: أضف ملاحظة | 1.5 s |  |
| 5 | 0:15 | Reader › note field (bottom sheet) | field «اكتب ملاحظتك هنا...» | wait_for | text: اكتب ملاحظتك هنا | 2.0 s | The sentence is already highlighted green behind the sheet. |
| 6 | 0:19 | Reader › note field | note field (focused) | type `أعود إليها في المراجعة` | focused:  | 3.0 s | Day 172 searches for «المراجعة». |
| 7 | 0:26 | Reader › note field | ✓ at the left end of the field (no tooltip) | click | fraction: [0.08, 0.93] | 2.0 s | Or Esc. Calibrate in the dry run; the sheet closes and the note is saved. |
| 8 | 0:29 | Reader | the new highlight | hover | fraction: [0.65, 0.48] | 2.0 s |  |
| 9 | 0:32 | Reader | another sentence | drag {'to_fraction': [0.35, 0.56], 'seconds': 1.0} | fraction: [0.95, 0.56] | 1.0 s |  |
| 10 | 0:34 | Reader (text selected) | inside the selection | right_click | fraction: [0.65, 0.56] | 1.0 s |  |
| 11 | 0:35.5 | Reader › colour bar | icon «نسخ» | click | name: نسخ | 3.0 s | Bar closes; text is on the clipboard (nothing else shows). |
| 12 | 0:40 | Reader | a third sentence | drag {'to_fraction': [0.35, 0.64], 'seconds': 1.0} | fraction: [0.95, 0.64] | 1.0 s |  |
| 13 | 0:42 | Reader (text selected) | inside the selection | right_click | fraction: [0.65, 0.64] | 1.0 s |  |
| 14 | 0:43.5 | Reader › colour bar | icon «نشر» | click | name: نشر | 8.0 s | Windows share window opens with the text + «— book، ص 12». Choose nothing. |
| 15 | 0:53 | Windows share window | keyboard Esc (close the share window) | key `Escape` |  | 2.0 s | Skip this step if no share window opened: Esc in the app would leave the reader. |
| 16 | 0:56 | Reader | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ملاحظة • نسخ • نشر | Note • copy • share | ማስታወሻ • ቅዳ • አጋራ |
| 0:06–0:14 | حدّد ← «أضف ملاحظة» | Select → “Add note” | ይምረጡ → «ማስታወሻ ያክሉ» |
| 0:14–0:22 | تظليل + حقل ملاحظة | Highlight + note field | ድምቀት + የማስታወሻ መስክ |
| 0:22–0:31 | ✓ أو أغلق: تُحفظ وحدها | ✓ or close: saved by itself | ✓ ወይም ይዝጉ፦ በራሱ ይቀመጣል |
| 0:31–0:39 | «نسخ» ← الحافظة | “Copy” → clipboard | «ቅዳ» → ቅንጥብ ሰሌዳ |
| 0:39–0:48 | «نشر» ← النص + الكتاب + «ص N» | “Share” → text + book + “p. N” | «አጋራ» → ጽሑፍ + መጽሐፍ + «ገጽ N» |
| 0:48–0:56 | الهاتف: قائمة المشاركة • ويندوز: نافذة النظام | Phone: share menu • Windows: system window | ስልክ፦ የማጋሪያ ዝርዝር • ዊንዶውስ፦ የስርዓት መስኮት |
| 0:56–1:02 | غدًا: فتح التظليل وتغيير لونه | Tomorrow: open and recolour a highlight | ነገ፦ ድምቀትን መክፈት እና ቀለሙን መቀየር |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P13 (Medium): Windows needs a right-click for the bar, and «نشر» on Windows must be checked (share_plus has no Android-style sheet there).
- LIB-P9 (Low): the shared text ends with a hardcoded Arabic «، ص N» in every UI language.

## Windows vs Android

Windows: right-click for the bar; «نشر» opens the Windows share window. Phone: the bar appears by itself; «نشر» opens the share sheet.

## Changed from the syllabus after checking the code

- The note field is a bottom sheet with a ✓ (no tooltip) at its left end; closing it saves too.
- Friday check: LIB-P13 (Medium) may change «نشر» on Windows to copy + a message, and show the bar without a right-click; re-check steps 9-53.

Code: lib/screens/turath_reader_screen.dart (_QuickHighlightBar onNote → _quickHighlight withNote → _quickNote: turath_note_hint, check_circle suffix, saved on close; onCopy Clipboard.setData; onShare Share.share text + «— book، ص N»).
