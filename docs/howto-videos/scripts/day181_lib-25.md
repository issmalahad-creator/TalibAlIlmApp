# Day 181 · LIB-25 · تبويبات المكتبة على ويندوز / Windows library tabs

Amharic title: በዊንዶውስ ላይ የቤተ መጻሕፍት ትሮች (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** افتح أكثر من كتاب كما تفتح صفحات المتصفح.
- **English:** Open several books the way you open browser tabs.
- **Amharic (needs native check):** ብዙ መጻሕፍትን እንደ አሳሽ ትሮች ይክፈቱ።

## Before recording

- Windows only. Side menu → search «مكتبة التراث» → the library shell opens with one tab «المكتبة».
- Offline is fine: the new tab uses the «الكتب الكاملة بلا إنترنت» tile, not the online search.
- Tab-strip icons at the left end, from the left: keyboard (x 28), notebook (x 76), split (x 124), + (x 172), all at y 23. Fallbacks below assume the 540 px window.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | افتح أكثر من كتاب كما تفتح صفحات المتصفح. | Open several books the way you open browser tabs. |
| 0:06–0:14 | على ويندوز تفتح «مكتبة التراث» داخل شريط داكن: سهم «الخروج من المكتبة»، ثم تبويب «المكتبة». | On Windows the Turath library opens inside a dark strip: the “Leave the library” arrow, then the Library tab. |
| 0:14–0:22 | وفي طرفه الآخر أربع أيقونات: تبويب جديد، وكتابان جنبًا إلى جنب، ودفتر الدراسة، والاختصارات. | At its other end are four icons: new tab, two books side by side, the study notebook, and shortcuts. |
| 0:22–0:30 | اضغط زر الإضافة «تبويب جديد»، أو Ctrl وT: يُفتح تبويب والمؤشر جاهز في مربع البحث. | Press the plus, “New tab”, or Ctrl+T: a tab opens with the cursor ready in the search box. |
| 0:30–0:39 | افتح فيه كتابًا حتى تصل إلى القارئ، فيصير اسم التبويب اسم الكتاب. | Open a book in it until you reach the reader, and the tab takes the book's name. |
| 0:39–0:46 | اضغط التبويب الأول لتنتقل إليه، أو Ctrl وTab لتدور بين التبويبات. | Press the first tab to switch to it, or Ctrl+Tab to cycle through the tabs. |
| 0:46–0:54 | ولإغلاق تبويب اضغط علامة الإغلاق الصغيرة عليه، أو Ctrl وW. وEsc يرجعك خطوة داخل التبويب. | To close a tab press its small close mark, or Ctrl+W. Esc takes you one step back inside the tab. |
| 0:54–1:00 | غدًا: «كتابان جنبًا إلى جنب». | Tomorrow: Two books side by side. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Library shell (one tab «المكتبة») | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Library shell | back arrow «الخروج من المكتبة» (right end of the dark strip) | hover | name: الخروج من المكتبة (fallback [-24, 23] px from top-right) | 3.5 s |  |
| 3 | 0:10 | Library shell | tab «المكتبة» | hover | text: المكتبة | 3.5 s | «المكتبة» also appears in the page title; point at the tab in the strip. |
| 4 | 0:14 | Library shell | the four icons at the left end of the strip | hover | offset_from_top_left_px: [100, 23] | 7.5 s |  |
| 5 | 0:22 | Library shell | + «تبويب جديد (Ctrl+T)» | click | name: تبويب جديد (Ctrl+T) (fallback [-368, 23] px from top-right) | 1.5 s | A second tab «المكتبة» opens; the library search box has the cursor. |
| 6 | 0:25 | Library shell › tab 2 | search box with blinking cursor | hover | focused:  | 4.5 s |  |
| 7 | 0:30 | Library shell › tab 2 | tile «الكتب الكاملة بلا إنترنت» | click | text: الكتب الكاملة بلا إنترنت | 2.0 s |  |
| 8 | 0:32.5 | Full books (in tab 2) | «افتح الكتاب» on «مدارج السالكين» | click | text: افتح الكتاب | 2.0 s |  |
| 9 | 0:35 | Book page (in tab 2) | «بدء القراءة» | click | text: بدء القراءة | 2.0 s | The tab's title changes to «مدارج السالكين». |
| 10 | 0:37.5 | Reader (in tab 2) | tab title «مدارج السالكين» in the strip | hover | offset_from_top_right_px: [-220, 23] | 1.5 s |  |
| 11 | 0:39.5 | Library shell | first tab «المكتبة» | click | offset_from_top_right_px: [-100, 23] | 2.5 s |  |
| 12 | 0:42.5 | Library shell | cycle tabs | key `Ctrl+Tab` | focused:  | 3.0 s | Back on the book tab. |
| 13 | 0:46 | Library shell | small ✕ «إغلاق التبويب» on the book tab | hover | offset_from_top_right_px: [-322, 23] | 3.0 s |  |
| 14 | 0:49.5 | Library shell | close the focused tab | key `Ctrl+W` | focused:  | 4.0 s | One tab is left; its ✕ disappears. |
| 15 | 0:54 | Library shell | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كتب كثيرة مثل تبويبات المتصفح | Many books, like browser tabs | ብዙ መጻሕፍት፣ እንደ አሳሽ ትሮች |
| 0:06–0:14 | «الخروج من المكتبة» • تبويب «المكتبة» | “Leave the library” • the Library tab | «ከቤተ መጻሕፍቱ ውጣ» • የቤተ መጻሕፍት ትር |
| 0:14–0:22 | جديد • جنبًا إلى جنب • الدفتر • الاختصارات | New • Side by side • Notebook • Shortcuts | አዲስ • ጎን ለጎን • ደብተር • አቋራጮች |
| 0:22–0:30 | «تبويب جديد» Ctrl+T | “New tab” Ctrl+T | «አዲስ ትር» Ctrl+T |
| 0:30–0:39 | اسم التبويب = اسم الكتاب | Tab name = book name | የትሩ ስም = የመጽሐፉ ስም |
| 0:39–0:46 | انتقل بالضغط أو Ctrl+Tab | Switch by pressing or Ctrl+Tab | በመጫን ወይም በ Ctrl+Tab ይቀይሩ |
| 0:46–0:54 | إغلاق: ✕ أو Ctrl+W • رجوع: Esc | Close: ✕ or Ctrl+W • Back: Esc | መዝጋት፦ ✕ ወይም Ctrl+W • ተመለስ፦ Esc |
| 0:54–1:00 | غدًا: كتابان جنبًا إلى جنب | Tomorrow: two books side by side | ነገ፦ ሁለት መጻሕፍት ጎን ለጎን |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P24 (Improvement): open tabs are not remembered between sessions.
- LIB-P19 (Low): no tests for the tab open/close/split logic.
- LIB-P18 (Low): empty-state buttons push a second library inside a tab.

## Windows vs Android

Windows only (Android opens the plain library).

## Changed from the syllabus after checking the code

- The new tab is filled from the «الكتب الكاملة بلا إنترنت» tile so the take works offline.
- A tab's ✕ shows only while more than one tab is open; Ctrl+W on the last tab does nothing.

Code: lib/screens/desktop/desktop_library_screen.dart:103-161 (_newTab, _closeTab, _showInFocusedSlot, _cycleTab, _back), :208-228 (_tabView), :281-361 (_tabStrip: dl_exit, dl_library_tab, dl_sc_close_tab, dl_sc_new_tab), :367-377 (shortcuts); lib/screens/turath_reader_screen.dart:115-126 (DesktopTabScope.push(bookName)).
