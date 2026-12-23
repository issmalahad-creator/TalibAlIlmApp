# Day 183 · LIB-27 · القراءة بلوحة المفاتيح والفأرة / Keyboard and mouse reading on Windows

Amharic title: በቁልፍ ሰሌዳና በአይጥ ማንበብ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اقرأ كتابًا كاملًا ويداك على لوحة المفاتيح.
- **English:** Read a whole book with your hands on the keyboard.
- **Amharic (needs native check):** እጆችዎ በቁልፍ ሰሌዳው ላይ ሆነው ሙሉ መጽሐፍ ያንብቡ።

## Before recording

- Windows, 540×960. Library shell with one tab: the «مدارج السالكين» reader open on page 10 (via the «الكتب الكاملة بلا إنترنت» tile). Click once on the page text so the reader has the keyboard.
- Text size is a global setting: the video steps it up twice and back down twice, so it ends where it started.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اقرأ كتابًا كاملًا ويداك على لوحة المفاتيح. | Read a whole book with your hands on the keyboard. |
| 0:06–0:14 | السهم الأيسر أو Page Down للصفحة التالية، والسهم الأيمن أو Page Up للسابقة، على اتجاه الكتاب العربي. | Left arrow or Page Down for the next page, right arrow or Page Up for the previous, the Arabic book direction. |
| 0:14–0:22 | وبعجلة الفأرة: انزل إلى آخر الصفحة، واستمر، فتنقلب الصفحة التالية، صفحة مع كل دفعة. | With the mouse wheel: scroll to the bottom of the page, keep going, and the next page turns, one per notch. |
| 0:22–0:29 | Ctrl وF يفتح البحث داخل الكتاب، وEsc يرجعك. | Ctrl+F opens search inside the book, and Esc brings you back. |
| 0:29–0:37 | Ctrl وG يفتح «اذهب إلى صفحة»: اكتب الرقم واضغط «اذهب»، أو «إلغاء». | Ctrl+G opens “Go to page”: type the number and press Go, or Cancel. |
| 0:37–0:44 | Ctrl مع علامة يساوي يكبّر الخط، وCtrl مع الشرطة يصغّره. | Ctrl with the equals sign enlarges the text, and Ctrl with the minus makes it smaller. |
| 0:44–0:54 | ونسيت اختصارًا؟ اضغط أيقونة لوحة المفاتيح في الشريط: «اختصارات لوحة المفاتيح» كلها في قائمة. ثم «إغلاق». | Forgot a shortcut? Press the keyboard icon in the strip: all the keyboard shortcuts in one list. Then Close. |
| 0:54–1:00 | غدًا: «مكتبتي: الأقسام». | Tomorrow: My library: folders. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Library shell › reader «مدارج السالكين» p.10 | (hold) | wait |  | 6.0 s |  |
| 2 | 0:07 | Reader | next page | key `ArrowLeft` | focused:  | 2.0 s |  |
| 3 | 0:09.5 | Reader | next page | key `PageDown` | focused:  | 2.0 s |  |
| 4 | 0:12 | Reader | previous page | key `ArrowRight` | focused:  | 2.0 s |  |
| 5 | 0:14.5 | Reader | page text: wheel down to the bottom, then one more notch | scroll {'direction': 'down', 'clicks': 12} | fraction: [0.5, 0.55] | 6.0 s | Scroll one notch about every 0.4 s; at the bottom a notch turns the page (0.45 s cooldown). |
| 6 | 0:22 | Reader | search inside the book | key `Ctrl+F` | focused:  | 3.5 s | Book search screen opens inside the tab. |
| 7 | 0:26 | Book search | back within the tab | key `Escape` | focused:  | 2.5 s |  |
| 8 | 0:29 | Reader | go to page | key `Ctrl+G` | focused:  | 3.0 s | Dialog «اذهب إلى صفحة» with the current page number. |
| 9 | 0:32.5 | Dialog «اذهب إلى صفحة» | button «إلغاء» | hover | text: اذهب | 2.5 s |  |
| 10 | 0:35 | Dialog «اذهب إلى صفحة» | button «إلغاء» | click | text: إلغاء | 2.0 s |  |
| 11 | 0:37.5 | Reader | click the text so the reader has the keyboard | click | fraction: [0.5, 0.55] | 0.5 s |  |
| 12 | 0:38.5 | Reader | larger text ×2 | key `Ctrl+=` | focused:  | 1.5 s | Press twice, 1 s apart. |
| 13 | 0:41.5 | Reader | smaller text ×2 | key `Ctrl+-` | focused:  | 2.0 s | Press twice, 1 s apart, back to the start size. |
| 14 | 0:44.5 | Library shell | keyboard icon «اختصارات لوحة المفاتيح» (far left of the strip) | click | name: اختصارات لوحة المفاتيح (fallback [-512, 23] px from top-right) | 1.0 s |  |
| 15 | 0:46 | Dialog «اختصارات لوحة المفاتيح» | shortcut list | hover | text: تبويب جديد | 6.0 s |  |
| 16 | 0:52.5 | Dialog | button «إغلاق» | click | text: إغلاق | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | القراءة بلوحة المفاتيح | Reading with the keyboard | በቁልፍ ሰሌዳ ማንበብ |
| 0:06–0:14 | ← / PgDn التالية • → / PgUp السابقة | ← / PgDn next • → / PgUp previous | ← / PgDn ቀጣይ • → / PgUp ቀዳሚ |
| 0:14–0:22 | العجلة في آخر الصفحة تقلبها | Wheel at the page end turns it | በገጹ መጨረሻ ያለው መሽከርከሪያ ይገልጠዋል |
| 0:22–0:29 | Ctrl+F بحث • Esc رجوع | Ctrl+F search • Esc back | Ctrl+F ፍለጋ • Esc ተመለስ |
| 0:29–0:37 | Ctrl+G «اذهب إلى صفحة» | Ctrl+G “Go to page” | Ctrl+G «ወደ ገጽ ሂድ» |
| 0:37–0:44 | Ctrl+= تكبير • Ctrl+- تصغير | Ctrl+= larger • Ctrl+- smaller | Ctrl+= ማተለቅ • Ctrl+- ማሳነስ |
| 0:44–0:54 | أيقونة لوحة المفاتيح: كل الاختصارات | Keyboard icon: every shortcut | የቁልፍ ሰሌዳ አዶ፦ ሁሉም አቋራጮች |
| 0:54–1:00 | غدًا: «مكتبتي: الأقسام» | Tomorrow: My library: folders | ነገ፦ የእኔ ቤተ መጻሕፍት፦ ክፍሎች |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P2 (Medium): on an online book ← and the wheel go past the last page into a network error (this video uses an offline book).

## Windows vs Android

Keys and the wheel are inert on a phone; swipe and the on-screen buttons do the same there.

## Changed from the syllabus after checking the code

- The go-to-page dialog is titled «اذهب إلى صفحة» with buttons «إلغاء» and «اذهب»; its box does not take focus by itself, so the script cancels it.
- Ctrl+= and Ctrl+- step the app's global text size presets.

Code: lib/widgets/reading_keys.dart (bindings: PageDown/ArrowLeft next, PageUp/ArrowRight prev, Ctrl+F, Ctrl+G, Ctrl+=/-; wheel at the edge with 450 ms cooldown); lib/screens/turath_reader_screen.dart:693-707 (_pickPage), :834-846 (ReadingKeys); lib/screens/desktop/desktop_library_screen.dart:163-206 (_showShortcuts), :373-374 (Esc/Alt+← back).
