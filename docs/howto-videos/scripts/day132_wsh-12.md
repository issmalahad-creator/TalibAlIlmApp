# Day 132 · WSH-12 · أدوات القراءة / Reader tools: share, text size, night mode

Amharic title: የንባብ መሣሪያዎች፦ ማጋራት፣ የጽሑፍ መጠን፣ የሌሊት ሁነታ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اقرأ أذكارك براحة: خط أكبر، وخلفية للّيل، ومشاركة بضغطة.
- **English:** Read your adhkar in comfort: bigger text, a night background, and sharing in one tap.
- **Amharic (needs native check):** አዝካርዎን በምቾት ያንብቡ፦ ትልቅ ጽሑፍ፣ የሌሊት ዳራ፣ በአንድ ንክኪ ማጋራት።

## Before recording

- Arabic UI, Mushaf home. Open «الأذكار» from the menu search («الأذكار»); the screen's own title reads «حصن المسلم» (WSH-P16).
- Start on «حصن المسلم». Text size at the default and night mode off (both are remembered from earlier visits; reset them by hand if needed).
- The bar icons have no tooltips; the steps use positions in the 540×960 window. Check them once in a dry run.
- Share: on Windows a share window opens; close it with Escape. If this build shows no share window, keep the click and cut the pause.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | اقرأ أذكارك براحة: خط أكبر، وخلفية للّيل، ومشاركة بضغطة. | Read your adhkar in comfort: bigger text, a night background, and sharing in one tap. |
| 0:07–0:14 | افتح «أذكار الاستيقاظ من النوم». الأدوات في الشريط العلوي بجانب العنوان. | Open the adhkar for waking up. The tools sit in the top bar beside the title. |
| 0:14–0:22 | أيقونة المشاركة ترسل نصّ الذكر الذي أمامك إلى أي تطبيق تختاره. | The share icon sends the text of the dhikr in front of you to any app you choose. |
| 0:22–0:31 | أيقونة الحرف الصغير تصغّر الخط، والحرف الكبير تكبّره. ويبقى الحجم الذي اخترته في كل مرة. | The small-letter icon makes the text smaller, the big-letter icon larger. The size you pick stays every time. |
| 0:31–0:39 | أيقونة القمر تجعل الخلفية داكنة للقراءة ليلًا، وأيقونة الشمس تعيدها. | The moon icon turns the background dark for reading at night, and the sun icon brings it back. |
| 0:39–0:47 | بعد أربع ثوانٍ يختفي الشريط لتبقى الكلمات وحدها. اضغط أعلى الصفحة فيعود. | After four seconds the bar fades so only the words remain. Tap the top of the page and it returns. |
| 0:47–0:54 | والسهم في طرف الشريط يرجعك إلى «حصن المسلم». | The arrow at the end of the bar takes you back to Hisn al-Muslim. |
| 0:54–1:00 | غدًا: الجرس، وتذكير يومي بأي ذكر. | Tomorrow: the bell, a daily reminder for any dhikr. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Adhkar «حصن المسلم» | (hold) | wait |  | 6.5 s |  |
| 2 | 0:07 | Adhkar | card «أذكار الاستيقاظ من النوم» | click | text: أذكار الاستيقاظ من النوم | 2.0 s |  |
| 3 | 0:14 | Reader | share icon (first icon left of the title) | click | offset_from_top_left_px: [152, 32] | 5.0 s | Share window opens with the dhikr text. |
| 4 | 0:19.5 | Share window | (close it) | key `Escape` |  | 2.0 s |  |
| 5 | 0:22 | Reader | top strip above the dhikr (brings the faded bar back, counts nothing) | click | fraction: [0.5, 0.05] | 0.8 s |  |
| 6 | 0:23.5 | Reader | A− icon (text_decrease) | click | offset_from_top_left_px: [120, 32] | 1.5 s |  |
| 7 | 0:25.5 | Reader | A− icon again | click | offset_from_top_left_px: [120, 32] | 1.5 s |  |
| 8 | 0:27.5 | Reader | A+ icon (text_increase), three times | click {'times': 3, 'interval_s': 0.8} | offset_from_top_left_px: [88, 32] | 1.5 s | Ends one step above the default size. |
| 9 | 0:31 | Reader | top strip above the dhikr (brings the faded bar back, counts nothing) | click | fraction: [0.5, 0.05] | 0.8 s |  |
| 10 | 0:32 | Reader | moon icon (night mode) | click | offset_from_top_left_px: [56, 32] | 3.5 s | Background turns dark; the icon becomes a sun. |
| 11 | 0:36 | Reader, dark | sun icon | click | offset_from_top_left_px: [56, 32] | 3.0 s |  |
| 12 | 0:39 | Reader | (hands off: the bar fades after 4 s) | wait |  | 5.0 s |  |
| 13 | 0:44.5 | Reader | top strip above the dhikr (brings the faded bar back, counts nothing) | click | fraction: [0.5, 0.05] | 0.8 s |  |
| 14 | 0:47.5 | Reader | back arrow (right end of the bar) | hover | offset_from_top_right_px: [-32, 32] | 2.5 s |  |
| 15 | 0:50.5 | Reader | back arrow | click | offset_from_top_right_px: [-32, 32] | 1.5 s |  |
| 16 | 0:52.5 | Adhkar «حصن المسلم» | (hold) | wait |  | 7.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | خط أكبر • خلفية للّيل • مشاركة | Bigger text • night background • share | ትልቅ ጽሑፍ • የሌሊት ዳራ • ማጋራት |
| 0:07–0:14 | الأدوات في الشريط العلوي | The tools are in the top bar | መሣሪያዎቹ ከላይ አሞሌ ላይ ናቸው |
| 0:14–0:22 | المشاركة: نصّ الذكر الحالي | Share: the current dhikr's text | ማጋራት፦ የአሁኑ ዚክር ጽሑፍ |
| 0:22–0:31 | تصغير وتكبير الخط — يُحفظ | Smaller and bigger text — remembered | ጽሑፍ ማሳነስና ማተለቅ — ይታወሳል |
| 0:31–0:39 | القمر: خلفية داكنة • الشمس: فاتحة | Moon: dark background • sun: light | ጨረቃ፦ ጨለማ ዳራ • ፀሐይ፦ ብሩህ |
| 0:39–0:47 | يختفي بعد ٤ ثوانٍ • اضغط أعلى الصفحة | Fades after 4 s • tap the top | ከ4 ሰከንድ በኋላ ይጠፋል • ከላይ ይንኩ |
| 0:47–0:54 | السهم: رجوع | The arrow: back | ቀስቱ፦ ተመለስ |
| 0:54–1:00 | غدًا: تذكير يومي بذكر | Tomorrow: a daily dhikr reminder | ነገ፦ የዕለት ዚክር ማስታወሻ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P19 (Low): the bar icons have no tooltips and the bar fades after 4 s even under the mouse.
- WSH-P31 (Improvement): no Ctrl+/Ctrl− for text size on Windows.

## Windows vs Android

Same icons on both; share opens the Windows share window on the PC and the share sheet on the phone.

## Changed from the syllabus after checking the code

- Text size moves in steps between 85% and 140% and is remembered; the video ends one step larger than the default (reset in prep next time).
- The back arrow is at the right end of the bar (right-to-left layout), not top-left.

Code: lib/screens/adhkar_category_screen.dart (top Row: arrow_back_ios_new, title, _ChromeIconButton share/text_decrease/text_increase/nightlight↔light_mode/notifications_active; _shareCurrentDua; _adjustFont ±0.1; _toggleDarkReading; _resetFocusTimer 4 s); lib/services/adhkar_reading_prefs.dart (minScale 0.85, maxScale 1.4).
