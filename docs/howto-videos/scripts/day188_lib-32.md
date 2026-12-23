# Day 188 · LIB-32 · المكتبة الصوتية / Audio library (YouTube series)

Amharic title: የድምፅ ቤተ መጻሕፍት (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** دروس وسلاسل صوتية من يوتيوب، في مكان واحد.
- **English:** Lessons and audio series from YouTube, in one place.
- **Amharic (needs native check):** ከዩቲዩብ ትምህርቶችና የድምፅ ተከታታዮች፣ በአንድ ቦታ።

## Before recording

- Windows, 540×960, Mushaf home, internet on (the covers are YouTube thumbnails). No series under «سلاسلي الخاصة».
- Put the YouTube link of one of your own lesson playlists on the clipboard before the take (the step pastes it with Ctrl+V). Do not show a link that is not yours to share.
- Do not click a curated series on Windows: it opens the browser.
- The custom card's bin has no tooltip: its fraction is a dry-run estimate.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | دروس وسلاسل صوتية من يوتيوب، في مكان واحد. | Lessons and audio series from YouTube, in one place. |
| 0:06–0:13 | افتح «المكتبة الصوتية» من القائمة. عنوانها: «كتب صوتية من اليوتيوب». | Open the audio library from the menu. Its title: Audiobooks from YouTube. |
| 0:13–0:21 | سلاسل مختارة: لكل بطاقة غلاف، واسم المؤلف ونوعها، ووصف قصير. | Chosen series: each card has a cover, the author and type, and a short description. |
| 0:21–0:28 | على الهاتف تُشغَّل داخل التطبيق، وعلى Windows تُفتح في المتصفح. | On the phone they play inside the app; on Windows they open in the browser. |
| 0:28–0:38 | لتضيف سلسلتك اضغط «+» «أضف سلسلة»، واكتب «اسم السلسلة أو الدرس»، والصق رابط يوتيوب. | To add your own, press + Add a Series, type the series or lesson name, and paste a YouTube link. |
| 0:38–0:45 | اضغط «إضافة»: تظهر تحت «سلاسلي الخاصة»، وعليها «قائمة تشغيل» أو «فيديو واحد». | Press Add: it appears under My Own Series, marked Playlist or Single Video. |
| 0:45–0:53 | ولحذفها اضغط السلة، ثم «حذف». لا يُحذف شيء من يوتيوب. | To remove it, press the bin, then Delete. Nothing is deleted from YouTube. |
| 0:53–1:00 | غدًا: «الأربعون النووية: التصفح والحفظ». | Tomorrow: Forty Hadith: browse and mark memorized. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.2 s |  |
| 2 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 3 | 0:08.2 | Side menu › search | search box | type `الصوتية` | focused:  | 1.2 s | Type at a human pace, or paste. |
| 4 | 0:10 | Side menu › search | result «المكتبة الصوتية» | click | text: المكتبة الصوتية | 1.5 s | Click the result row in the list, not the text typed in the box. |
| 5 | 0:13.5 | «كتب صوتية من اليوتيوب» | card «البداية والنهاية» | hover | text: البداية والنهاية | 4.0 s |  |
| 6 | 0:18 | «كتب صوتية من اليوتيوب» | card «مدارج السالكين (شرح صوتي)» | hover | text: مدارج السالكين (شرح صوتي) | 9.0 s | Hover only: a click opens the browser on Windows. |
| 7 | 0:28 | «كتب صوتية من اليوتيوب» | + «أضف سلسلة» | click | name: أضف سلسلة (fallback [-512, 28] px from top-right) | 1.5 s |  |
| 8 | 0:30 | Dialog «أضف سلسلة صوتية» | field «اسم السلسلة أو الدرس» | click | text: اسم السلسلة أو الدرس | 0.3 s |  |
| 9 | 0:30.5 | Dialog «أضف سلسلة صوتية» | name field | type `دروس الفجر` | focused:  | 2.0 s |  |
| 10 | 0:33 | Dialog «أضف سلسلة صوتية» | field «رابط يوتيوب (فيديو أو قائمة تشغيل)» | click | text: رابط يوتيوب (فيديو أو قائمة تشغيل) | 0.3 s |  |
| 11 | 0:33.5 | Dialog «أضف سلسلة صوتية» | link field: paste | key `Ctrl+V` | focused:  | 4.0 s |  |
| 12 | 0:38 | Dialog «أضف سلسلة صوتية» | button «إضافة» | click | text: إضافة | 2.0 s |  |
| 13 | 0:40.5 | «كتب صوتية من اليوتيوب» | header «سلاسلي الخاصة» and the new card | hover | text: سلاسلي الخاصة | 4.0 s | The card reads «دروس الفجر» with «قائمة تشغيل». |
| 14 | 0:45.5 | «كتب صوتية من اليوتيوب» | bin on the «دروس الفجر» card (no tooltip) | click | fraction: [0.07, 0.62] | 2.5 s | Check the place in the dry run; dialog «حذف السلسلة». |
| 15 | 0:49 | Dialog «حذف السلسلة» | button «حذف» | click | text: حذف | 4.0 s | The bottom button, not the title «حذف السلسلة» or the first word of the message. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | سلاسل صوتية من يوتيوب | Audio series from YouTube | ከዩቲዩብ የድምፅ ተከታታዮች |
| 0:06–0:13 | «كتب صوتية من اليوتيوب» | Audiobooks from YouTube | «ከዩቲዩብ የድምጽ መጻሕፍት» |
| 0:13–0:21 | غلاف • المؤلف • وصف | Cover • author • description | ሽፋን • ደራሲ • መግለጫ |
| 0:21–0:28 | الهاتف: في التطبيق • Windows: المتصفح | Phone: in app • Windows: browser | ስልክ፦ በመተግበሪያ • Windows፦ በአሳሽ |
| 0:28–0:38 | «أضف سلسلة» ← الاسم والرابط | Add a Series → name and link | «ተከታታይ ጨምር» → ስምና አገናኝ |
| 0:38–0:45 | «سلاسلي الخاصة» | My Own Series | «የራሴ ተከታታዮች» |
| 0:45–0:53 | السلة ← «حذف» | Bin → Delete | ቆሻሻ መጣያ → «ሰርዝ» |
| 0:53–1:00 | غدًا: الأربعون النووية | Tomorrow: the Forty Hadith | ነገ፦ አርባዑ ሐዲሶች |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P10 (Medium): on Windows a series opens in the browser, so resume, prev/next and episode notes are phone-only, with no note saying so.
- LIB-P8 (Low): the custom series' bin has no tooltip.

## Windows vs Android

The phone plays a series inside the app with YouTube's player; Windows opens it in the browser.

## Changed from the syllabus after checking the code

- Friday check: QTL-P10 (Medium) — if Windows gets the in-app player screen, add a click on a series and show it.
- No series is played on Windows (it would leave the app for the browser); the video only shows the list and the add/delete flow.
- The link is pasted from the clipboard so no link is written in the script.

Code: lib/screens/audio_library_screen.dart:46-95 (_addCustomSeries, validation «تأكد من إدخال الاسم ورابط يوتيوب صحيح»), :97-114 (_deleteCustomSeries), :118-124 (_openSeries, hasEmbeddedYoutube), :127-192 (build), :218-247 (_SeriesCard bin); lib/data/audio_series_seed.dart:34-56.
