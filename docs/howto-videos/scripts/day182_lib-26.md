# Day 182 · LIB-26 · كتابان جنبًا إلى جنب / Two books side by side and the notebook pane

Amharic title: ሁለት መጻሕፍት ጎን ለጎን (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** قارن بين كتابين، أو راجع دفترك وأنت تقرأ، في شاشة واحدة.
- **English:** Compare two books, or review your notebook while reading, on one screen.
- **Amharic (needs native check):** ሁለት መጻሕፍትን ያነጻጽሩ፣ ወይም እያነበቡ ደብተርዎን ይከልሱ፣ በአንድ ገጽ።

## Before recording

- Windows only. For this video set the app window to 960×960 (each pane is at least 320 px wide; at 540 px the divider cannot move and the second pane is about 210 px). Frame it into the 9:16 video in editing.
- Library shell with one tab showing the «مدارج السالكين» reader (via the «الكتب الكاملة بلا إنترنت» tile → «افتح الكتاب» → «بدء القراءة»).
- Fallbacks below assume the 960 px width: tab-strip icons from the right edge at x -788 (+), -836 (split), -884 (notebook), -932 (keyboard), y 23.
- Afterwards close the split and the notebook and put the window back to 540×960.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | قارن بين كتابين، أو راجع دفترك وأنت تقرأ، في شاشة واحدة. | Compare two books, or review your notebook while reading, on one screen. |
| 0:06–0:14 | اضغط أيقونة «كتابان جنبًا إلى جنب»، أو Ctrl مع الشرطة المائلة: تنقسم الشاشة لوحين. | Press the “Two books side by side” icon, or Ctrl with the backslash: the screen splits into two panes. |
| 0:14–0:22 | إن كان عندك تبويب واحد يُفتح تبويب ثانٍ تلقائيًا. افتح فيه كتابًا آخر. | If you had one tab, a second one opens by itself. Open another book in it. |
| 0:22–0:30 | الخط الملوَّن أعلى اللوح يدلّك على اللوح الذي تعمل فيه لوحة المفاتيح. اضغط في الآخر لتنقله. | The coloured line above a pane shows which one has the keyboard. Click in the other to move it. |
| 0:30–0:37 | واسحب الفاصل الرفيع بين اللوحين لتوسّع أحدهما. | Drag the thin divider between the panes to widen one of them. |
| 0:37–0:45 | اضغط أيقونة «دفتر الدراسة»، أو Ctrl وShift وN: يُفتح دفترك في لوح جانبي. | Press the “Study notebook” icon, or Ctrl+Shift+N: your notebook opens in a side pane. |
| 0:45–0:54 | اسحب فاصله لتوسّعه، واضغط الأيقونة مرة أخرى لتغلقه. والأيقونة ذهبية ما دامت مفعّلة. | Drag its divider to widen it, and press the icon again to close it. The icon stays gold while it is on. |
| 0:54–1:00 | غدًا: «القراءة بلوحة المفاتيح والفأرة». | Tomorrow: Keyboard and mouse reading. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Library shell, reader «مدارج السالكين» (960×960 window) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Library shell | split icon «كتابان جنبًا إلى جنب (Ctrl+\)» | hover | name: كتابان جنبًا إلى جنب (Ctrl+\) (fallback [-836, 23] px from top-right) | 2.5 s |  |
| 3 | 0:09 | Library shell | split icon | click | name: كتابان جنبًا إلى جنب (Ctrl+\) (fallback [-836, 23] px from top-right) | 2.5 s | Two panes: the reader on the right, a new library tab on the left with the keyboard line above it; the icon turns gold. |
| 4 | 0:14 | Split › left pane (library) | tile «الكتب الكاملة بلا إنترنت» in the left pane | click | text: الكتب الكاملة بلا إنترنت | 2.0 s |  |
| 5 | 0:17 | Split › left pane (full books) | «افتح الكتاب» on the second card «زاد المعاد» | click | fraction: [0.25, 0.62] | 2.0 s | Use the second «افتح الكتاب» (Zad card); check its place in the dry run. |
| 6 | 0:19.5 | Split › left pane (book page «زاد المعاد») | «بدء القراءة» | click | text: بدء القراءة | 2.5 s |  |
| 7 | 0:22 | Split | coloured line above the left pane | hover | fraction: [0.25, 0.055] | 3.0 s |  |
| 8 | 0:25.5 | Split | text of the right pane (Madarij) | click | fraction: [0.75, 0.5] | 4.0 s | The line moves to the right pane. |
| 9 | 0:30 | Split | thin divider between the panes | drag {'to_fraction': [0.4, 0.5]} | fraction: [0.5, 0.5] | 6.0 s | Drag slowly; the right pane widens. |
| 10 | 0:37 | Split | notebook icon «دفتر الدراسة (Ctrl+Shift+N)» | click | name: دفتر الدراسة (Ctrl+Shift+N) (fallback [-884, 23] px from top-right) | 4.0 s | The notebook opens as a side pane at the left; the icon turns gold. |
| 11 | 0:42 | Split + notebook | notebook pane | hover | fraction: [0.15, 0.4] | 3.0 s |  |
| 12 | 0:45 | Split + notebook | notebook divider | drag {'to_offset_from_top_left_px': [460, 480]} | offset_from_top_left_px: [383, 480] | 4.0 s | Divider sits about 380 px from the left edge (notebook width 380). |
| 13 | 0:50 | Split + notebook | notebook icon (close) | click | name: دفتر الدراسة (Ctrl+Shift+N) (fallback [-884, 23] px from top-right) | 4.0 s |  |
| 14 | 0:54 | Split | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كتابان أو كتاب ودفتر في شاشة واحدة | Two books, or a book and notes, on one screen | ሁለት መጻሕፍት ወይም መጽሐፍና ደብተር በአንድ ገጽ |
| 0:06–0:14 | «كتابان جنبًا إلى جنب» Ctrl+\ | “Two books side by side” Ctrl+\ | «ሁለት መጻሕፍት ጎን ለጎን» Ctrl+\ |
| 0:14–0:22 | تبويب ثانٍ تلقائيًا | A second tab opens by itself | ሁለተኛ ትር በራሱ ይከፈታል |
| 0:22–0:30 | الخط الملوّن = لوح لوحة المفاتيح | Coloured line = keyboard pane | ባለቀለም መስመር = የቁልፍ ሰሌዳው ፓነል |
| 0:30–0:37 | اسحب الفاصل | Drag the divider | መከፋፈያውን ይጎትቱ |
| 0:37–0:45 | «دفتر الدراسة» Ctrl+Shift+N | “Study notebook” Ctrl+Shift+N | «የጥናት ደብተር» Ctrl+Shift+N |
| 0:45–0:54 | الأيقونة الذهبية = مفعّل | Gold icon = on | ወርቃማ አዶ = በርቷል |
| 0:54–1:00 | غدًا: لوحة المفاتيح والفأرة | Tomorrow: keyboard and mouse | ነገ፦ የቁልፍ ሰሌዳና አይጥ |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P12 (Low): the notebook pane does not refresh while you highlight, and opens entries inside the narrow pane.
- LIB-P19 (Low): no tests for the split logic.

## Windows vs Android

Windows only.

## Changed from the syllabus after checking the code

- Recorded in a 960×960 window: with the 320 px minimum per pane, the divider cannot move in a 540 px window.
- The second book is opened from the «الكتب الكاملة بلا إنترنت» tile so the take works offline.

Code: lib/screens/desktop/desktop_library_screen.dart:76 (_minPane 320), :90-92 (_splitRatio, _notebookWidth 380), :147-159 (_toggleSplit), :230-279 (_divider, _contentArea, _focusFrame), :340-358 (split/notebook icons, _activeIcon), :385-404 (notebook pane).
