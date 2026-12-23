# Day 170 · LIB-14 · قلم التظليل / The highlighter pen

Amharic title: የማድመቂያ ብዕር (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** قلم التظليل: ظلّل وأنت تقرأ، بلا تحديد ولا قوائم.
- **English:** The highlighter pen: highlight as you read, with no selecting and no menus.
- **Amharic (needs native check):** የማድመቂያ ብዕር፦ እያነበቡ ያድምቁ፣ ያለ ምርጫ እና ያለ ዝርዝር።

## Before recording

- Start in the reader of the day-160 book, opened as library › «الأقسام» › «العقيدة» › first book › «بدء القراءة», so four Esc presses lead back to the library home. Internet on: the library catalogue, book pages and online search come from turath.io.
- Reader on page 13 (Ctrl+G → 13), no highlights there yet; pen colour green (from day 166).
- Keep the red highlights at the end: day 172 filters by «مهم جدًا».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | قلم التظليل: ظلّل وأنت تقرأ، بلا تحديد ولا قوائم. | The highlighter pen: highlight as you read, with no selecting and no menus. |
| 0:06–0:14 | اضغط الزرّ الملوّن المستدير أسفل الصفحة، واسمه «قلم التظليل». | Press the round coloured button at the bottom of the page, called “Highlighter pen”. |
| 0:14–0:22 | يظهر شريط في أعلى الصفحة: القلم، وخمسة ألوان، وزر الإغلاق، وتحتها طريقة الاستعمال. | A bar appears at the top of the page: the pen, five colours, a close button, and how to use it below. |
| 0:22–0:29 | اضغط النقطة الحمراء، فيصير القلم أحمر: «مهم جدًا». | Press the red dot and the pen turns red: “Very important”. |
| 0:29–0:37 | اسحب على السطر من بدايته، فيتلوّن تحت يدك ويُحفظ مباشرة. | Drag along a line from its start; it colours under your hand and is saved straight away. |
| 0:37–0:45 | وانقر نقرتين على كلمة، فتتظلّل جملتها كاملة. | Double-click a word and its whole sentence is highlighted. |
| 0:45–0:52 | واضغط على تظليل موجود، فتفتح ورقته كما تعلّمت. | Click an existing highlight and its sheet opens, as you learned. |
| 0:52–0:57 | اضغط علامة الإغلاق «تم» للخروج من وضع القلم. | Press the close mark, “Done”, to leave pen mode. |
| 0:57–1:02 | غدًا: ملاحظة على الصفحة كلها. | Tomorrow: a note on the whole page. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Reader, page 13 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Reader | round pen button «قلم التظليل» (bottom left, green now) | hover | name: قلم التظليل | 2.0 s | Tooltip «قلم التظليل» shows. |
| 3 | 0:10 | Reader | pen button | click | name: قلم التظليل | 1.5 s |  |
| 4 | 0:12 | Reader (pen mode) | hint «اسحب إصبعك على السطر ليتظلّل…» | wait_for | text: اسحب إصبعك على السطر | 2.0 s |  |
| 5 | 0:15 | Reader (pen mode) | pen bar: pen icon and five dots | hover | fraction: [0.72, 0.175] | 3.5 s |  |
| 6 | 0:19 | Reader (pen mode) | the hint line under the dots | hover | text: اسحب إصبعك على السطر | 3.0 s |  |
| 7 | 0:23 | Reader (pen mode) | red dot (fourth from the right, after the pen icon) | click | fraction: [0.55, 0.175] | 5.0 s | The chosen dot grows. The colour dots have no names (LIB-P22): in RTL they run, from the right, yellow «فائدة», blue «شرح», green «للحفظ والمراجعة», red «مهم جدًا», purple «سؤال / إشكال». Calibrate the position in the dry run. |
| 8 | 0:30 | Reader (pen mode) | one text line, dragged sideways from its right end | drag {'to_fraction': [0.3, 0.33], 'seconds': 1.6} | fraction: [0.95, 0.33] | 4.0 s | Paints red as it goes; saved when the mouse is released. Start sideways (a vertical start would not paint). |
| 9 | 0:38 | Reader (pen mode) | a word in the middle of the page | click {'count': 2} | fraction: [0.6, 0.47] | 5.0 s | Double-click (two quick clicks): the whole sentence turns red. |
| 10 | 0:46 | Reader (pen mode) | the red line from step 30 | click | fraction: [0.6, 0.33] | 1.5 s |  |
| 11 | 0:48 | Sheet «علامة دراسة» (type «مهم جدًا») | sheet | wait_for | text: مهم جدًا | 1.5 s |  |
| 12 | 0:50 | Sheet «علامة دراسة» | dim area above the sheet | click | fraction: [0.5, 0.2] | 2.0 s |  |
| 13 | 0:53 | Reader (pen mode) | ✕ at the left end of the pen bar (tooltip «تم») | click | name: تم | 2.0 s | The pen bar goes; the pen button is back, red. |
| 14 | 0:56 | Reader, page 13 | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | قلم التظليل: بلا تحديد | Highlighter pen: no selecting | የማድመቂያ ብዕር፦ ያለ ምርጫ |
| 0:06–0:14 | الزر المستدير «قلم التظليل» | Round button “Highlighter pen” | ክብ አዝራር «የማድመቂያ ብዕር» |
| 0:14–0:22 | القلم • خمسة ألوان • ✕ | Pen • five colours • ✕ | ብዕር • አምስት ቀለሞች • ✕ |
| 0:22–0:29 | الأحمر = «مهم جدًا» | Red = “Very important” | ቀይ = «በጣም አስፈላጊ» |
| 0:29–0:37 | اسحب على السطر ← يُحفظ | Drag along the line → saved | በመስመሩ ላይ ይጎትቱ → ይቀመጣል |
| 0:37–0:45 | نقرتان ← الجملة كلها | Double-click → the whole sentence | ሁለቴ ጠቅ → ዓረፍተ ነገሩ በሙሉ |
| 0:45–0:52 | اضغط تظليلًا ← ورقته | Click a highlight → its sheet | ድምቀትን ይጫኑ → ሉሁ |
| 0:52–0:57 | «تم» ← خروج من القلم | “Done” → leave pen mode | «ተከናውኗል» → ከብዕር ሁነታ ውጣ |
| 0:57–1:02 | غدًا: ملاحظة على الصفحة كلها | Tomorrow: a note on the whole page | ነገ፦ በገጹ በሙሉ ላይ ማስታወሻ |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Windows: drag sideways with the mouse to paint and double-click a word; the wheel scrolls. Phone: a sideways stroke paints, an up/down swipe scrolls the page, as the hint says.

## Changed from the syllabus after checking the code

- Windows uses a double-click where the phone uses a double-tap.
- The pen colour and the selection bar share one remembered colour.

Code: lib/screens/turath_reader_screen.dart (FloatingActionButton.small tooltip turath_pen_mode; _PenBar turath_pen_hint, close tooltip turath_highlight_done; PenPageText onPaint → _quickHighlight, onTapHighlight); lib/widgets/annotated_page_text.dart (PenPageText: onPan paint, onTapUp open, onDoubleTap sentenceAt).
