# Day 230 · STR-21 · محتوى المشرف وسجلّي / Book tab: admin content, My library, history, stats

Amharic title: የአስተዳዳሪ ይዘትና መዝገቤ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** في تبويب «الكتاب» أكثر من كتب الشهر: ملفات المشرف ومكتبتك وسجلّك.
- **English:** The Book tab holds more than the month's books: admin files, your library and your history.
- **Amharic (needs native check):** የመጽሐፍ ትሩ ከወሩ መጻሕፍት በላይ ይዟል፦ የአስተዳዳሪ ፋይሎች፣ ቤተ መጻሕፍትዎና መዝገብዎ።

## Before recording

- Start layout «الرئيسية» (tabbed Home with the bottom bar «الرئيسية · الأنشطة · الأهداف · الكتاب · المزيد»): side menu → «ملفي والإعدادات» → start screen, as in day 9. Switch back to the Mushaf start after the tabbed days (223-233).
- Needs a build made with the real config (monthly books feed on, admin has sent at least 4 books, one with a quiz, plus a PDF and a voice note). On a build made from the example config the tab shows the card «كتب الشهر غير مفعّلة في هذه النسخة» with «افتح مكتبة التراث» instead: check which build the Lenovo has before recording, and if it is the example config, record only that card and «مكتبتي».
- «الكتاب» tab open at the top. At least one book in «مكتبتي» (personal library) so the count is above zero.
- Don't open a photo item: it opens in the outside browser.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | في تبويب «الكتاب» أكثر من كتب الشهر: ملفات المشرف ومكتبتك وسجلّك. | The Book tab holds more than the month's books: admin files, your library and your history. |
| 0:06–0:15 | انزل إلى «محتوى آخر من المشرف»: ملفات PDF وصور ورسائل صوتية. اضغط زر التشغيل لتسمع الرسالة الصوتية هنا. | Scroll to More content from the admin: PDFs, photos and voice notes. Press play to hear a voice note right here. |
| 0:15–0:21 | واضغط ملف PDF فيُنزَّل ويُفتح للقراءة. ثم ارجع. | Tap a PDF and it downloads and opens for reading. Then go back. |
| 0:21–0:30 | وفي الأسفل «مكتبتي»: كتبك أنت من جهازك، مرتّبة في أقسام وتُقرأ بلا إنترنت. اضغط «فتح مكتبتي». | At the bottom is My Library: your own books from your device, in sections, readable offline. Tap Open My Library. |
| 0:30–0:34 | ثم ارجع إلى تبويب «الكتاب». | Then go back to the Book tab. |
| 0:34–0:43 | في الأعلى أيقونة الساعة «سجل الإعلانات والبانرات»: كل إعلان وبانر سابق في مكان واحد. | At the top, the clock icon, Announcements and Banners History: every past announcement and banner in one place. |
| 0:43–0:53 | وأيقونة الرسم البياني «إحصائياتي» تفتح «إحصائياتي في القراءة». | The chart icon, My Statistics, opens My Reading Stats. |
| 0:53–1:00 | غدًا: محادثة الرفيق، اسأله أو اطلب منه فتح قسم. | Tomorrow: chatting with the companion, asking it or telling it to open a section. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Book «الكتاب» | (hold) | wait |  | 4.0 s |  |
| 2 | 0:04 | Book | page | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 2.0 s |  |
| 3 | 0:06 | Book | «محتوى آخر من المشرف» | hover | text: محتوى آخر من المشرف | 3.0 s |  |
| 4 | 0:10 | Book | play button of the voice note (mic icon row) | click | offset_from_top_left_px: [40, 0] | 5.0 s | Play button at the end (left) of the voice-note row; position from the dry run. Click again to pause before moving on. |
| 5 | 0:15 | Book | a PDF row (pdf icon) | click | text: .pdf | 4.0 s | Use the PDF item's title as the text find in the dry run. «جارٍ التحميل...» then the viewer opens. |
| 6 | 0:19 | PDF viewer | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 7 | 0:21 | Book | page | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 1.5 s |  |
| 8 | 0:23 | Book | «مكتبتي (n)» | hover | text: مكتبتي ( | 4.0 s |  |
| 9 | 0:27 | Book | «فتح مكتبتي» | click | text: فتح مكتبتي | 3.0 s | «مكتبتي» opens. |
| 10 | 0:30 | My Library «مكتبتي» | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 3.0 s |  |
| 11 | 0:34 | Book | history icon «سجل الإعلانات والبانرات» (app bar) | click | name: سجل الإعلانات والبانرات | 6.0 s |  |
| 12 | 0:40 | History «سجل الإعلانات والبانرات» | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 3.0 s |  |
| 13 | 0:43 | Book | chart icon «إحصائياتي» (app bar) | click | name: إحصائياتي | 7.0 s |  |
| 14 | 0:50 | My reading stats «إحصائياتي في القراءة» | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 3.0 s |  |
| 15 | 0:53 | Book | (hold) | wait |  | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ملفات المشرف • مكتبتي • السجل | Admin files • My Library • history | የአስተዳዳሪ ፋይሎች • ቤተ መጻሕፍቴ • መዝገብ |
| 0:06–0:15 | «محتوى آخر من المشرف» • ▶ رسالة صوتية | More content from the admin • ▶ voice note | «ከአስተዳዳሪው ተጨማሪ ይዘት» • ▶ የድምፅ መልእክት |
| 0:15–0:21 | PDF يُنزَّل ويُفتح | A PDF downloads and opens | PDF ይወርዳል ይከፈታልም |
| 0:21–0:30 | «مكتبتي (n)» ← «فتح مكتبتي» | My Library (n) → Open My Library | «ቤተ መጻሕፍቴ (n)» → «ቤተ መጻሕፍቴን ክፈት» |
| 0:30–0:34 | رجوع | Back | ተመለስ |
| 0:34–0:43 | 🕘 «سجل الإعلانات والبانرات» | 🕘 Announcements & Banners History | 🕘 «የማስታወቂያዎችና ባነሮች ታሪክ» |
| 0:43–0:53 | 📊 «إحصائياتي في القراءة» | 📊 My Reading Stats | 📊 «የንባብ ስታትስቲክሶቼ» |
| 0:53–1:00 | غدًا: محادثة الرفيق | Tomorrow: companion chat | ነገ፦ ከጓደኛ ጋር ውይይት |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P3 (High): on builds made from the example config there is no admin content and no history (feed not set up).

## Windows vs Android

Same on both. A photo item opens in the outside browser on both.

## Changed from the syllabus after checking the code

- Photos open with the system browser (openLink), so the demo plays a voice note and opens a PDF instead.
- The stats screen's title is «إحصائياتي في القراءة»; the icon's tooltip is «إحصائياتي».
- The history screen's title is «سجل الإعلانات والبانرات» (key x_content_history).

Code: lib/screens/book_screen.dart (_contentList more_content_from_admin, _VoicePlayButton, _openContentItem openLink / _downloadAndOpenPdf; _myLibrarySection my_library/open_my_library; app bar tooltips announcements_history, my_stats); lib/screens/content_history_screen.dart; lib/screens/reading_stats_screen.dart; lib/screens/personal_library_screen.dart.
