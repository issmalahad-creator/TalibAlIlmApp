# Day 175 · LIB-19 · إعدادات القارئ الصوتي / Audio reader extras

Amharic title: የድምፅ አንባቢ ተጨማሪዎች (needs native check)

Length: about 66 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** في رأس ورقة الاستماع أزرار صغيرة تجعل الاستماع على مقاسك.
- **English:** At the top of the listening sheet, small buttons make listening fit you.
- **Amharic (needs native check):** በማዳመጫው ሉህ ራስ ላይ ያሉ ትናንሽ አዝራሮች ማዳመጥን እንደ ፍላጎትዎ ያደርጉታል።

## Before recording

- Start in the reader of the day-160 book, opened as library › «الأقسام» › «العقيدة» › first book › «بدء القراءة», so four Esc presses lead back to the library home. Internet on: the library catalogue, book pages and online search come from turath.io.
- Reader on page 12. The voice is ready on this PC: on a lite install open «استماع» once before recording and download the voice pack («كريم (عربي أردني)»), then close the sheet. Sound on, recorder capturing system audio.
- Listen to a few paragraphs before recording, so the cache has a size to show in «مسح ذاكرة الصوت المؤقتة».
- Needs draft PR #14 in the build (voice button «الصوت»). Do not press «أضف صوتًا من ملفاتك»: it opens a file picker.
- Afterwards: auto-advance left ON, sleep timer off.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | في رأس ورقة الاستماع أزرار صغيرة تجعل الاستماع على مقاسك. | At the top of the listening sheet, small buttons make listening fit you. |
| 0:06–0:14 | اضغط أيقونة «الصوت»: قائمة الأصوات، وفيها «كريم (عربي أردني)»، و«أضف صوتًا من ملفاتك». | Press the “Voice” icon: the list of voices, with Kareem (Jordanian Arabic), and “Add a voice from files”. |
| 0:14–0:22 | تضيف منها صوت «Piper» عربيًا بملفّيه، فيجرّبه التطبيق ثم يقرأ به. ويتذكّر الصوت الذي اخترته. | From there you add an Arabic Piper voice with its two files; the app tries it, then reads with it. It remembers the voice you chose. |
| 0:22–0:30 | أيقونة القائمة تشغّل الانتقال التلقائي للصفحة التالية أو توقفه. الاسم يخبرك: «مفعَّل» أو «متوقّف». | The playlist icon turns auto-advance to the next page on or off. Its name tells you: on or off. |
| 0:30–0:38 | والهلال «مؤقّت النوم»: اختر «30 دقيقة» فيمتلئ الهلال، ويتوقّف الصوت بعدها. و«إيقاف المؤقّت» يلغيه. | The moon is the sleep timer: pick 30 minutes and the moon fills; the voice stops after that. “Turn off timer” cancels it. |
| 0:38–0:47 | والمكنسة «مسح ذاكرة الصوت المؤقتة»: تعرض الحجم بالميغابايت، واضغط «مسح» لتوفير المساحة. | The broom, “Clear audio cache”, shows the size in MB; press “Clear” to free the space. |
| 0:47–0:53 | تظهر رسالة «تم مسح ذاكرة الصوت المؤقتة». وما مُسح يُولَّد من جديد عند الحاجة. | “Audio cache cleared” appears. Whatever was cleared is made again when needed. |
| 0:53–1:00 | وإن تعذّر صوت فقرة، تظهر رسالة وزرّ «إعادة المحاولة». | If a paragraph's audio fails, a message and a “Try again” button appear. |
| 1:00–1:06 | غدًا: «مكتبتي في التراث». | Tomorrow: My Heritage library. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Reader, page 12 | headphones icon «استماع» | click | name: استماع | 6.0 s | Wait until the voice reads (the loading tooltip «جاري تجهيز الصوت…» is gone). |
| 2 | 0:07 | Audio sheet | voice icon «الصوت» (header, left of the title) — PR #14 | click | name: الصوت | 3.0 s | Match the tooltip exactly: «مسح ذاكرة الصوت المؤقتة» and the loading hint also contain «الصوت». |
| 3 | 0:11 | Voice sheet | row «كريم (عربي أردني)» (selected; note and licence under it) | hover | text: كريم (عربي أردني) | 4.0 s |  |
| 4 | 0:15.5 | Voice sheet | row «أضف صوتًا من ملفاتك» and its hint (hover only) | hover | text: أضف صوتًا من ملفاتك | 4.0 s |  |
| 5 | 0:20 | Voice sheet | row «كريم (عربي أردني)» (same voice: closes the list, reading goes on) | click | text: كريم (عربي أردني) | 2.0 s |  |
| 6 | 0:25.5 | Audio sheet | playlist icon (tooltip «الانتقال التلقائي للصفحة التالية: مفعَّل») | click | name: الانتقال التلقائي | 3.0 s | Hover first so the tooltip shows; after the click it reads «…: متوقّف». |
| 7 | 0:29 | Audio sheet | playlist icon (back ON) | click | name: الانتقال التلقائي | 1.5 s |  |
| 8 | 0:31 | Audio sheet | moon icon «مؤقّت النوم» | click | name: مؤقّت النوم | 1.0 s |  |
| 9 | 0:32.5 | Audio sheet › timer menu | item «30 دقيقة» | click | text: 30 دقيقة | 2.5 s | The moon fills. («30» is used because «5 دقيقة» also matches «15 دقيقة».) |
| 10 | 0:35.5 | Audio sheet | moon icon | click | name: مؤقّت النوم | 0.8 s |  |
| 11 | 0:36.5 | Audio sheet › timer menu | item «إيقاف المؤقّت» | click | text: إيقاف المؤقّت | 1.5 s |  |
| 12 | 0:39 | Audio sheet | broom icon «مسح ذاكرة الصوت المؤقتة» | click | name: مسح ذاكرة الصوت المؤقتة | 4.5 s | Dialog: «الحجم الحالي: N م.ب.»; an empty cache shows «لا يوجد صوت مخزَّن مؤقّتًا حاليًا.» and no «مسح» button. |
| 13 | 0:44.5 | Dialog | button «مسح» (bottom of the dialog) | click | text: مسح | 1.0 s | The title also contains «مسح»: take the button next to «إلغاء». |
| 14 | 0:47 | Audio sheet | message «تم مسح ذاكرة الصوت المؤقتة.» | wait_for | text: تم مسح ذاكرة الصوت المؤقتة | 5.0 s |  |
| 15 | 0:53 | Audio sheet | the big button area (where «إعادة المحاولة» appears after a failure) | hover | offset_from_bottom_center_px: [-26, -48] | 7.0 s | A failure can't be staged; the narration only describes it. |
| 16 | 1:01 | Audio sheet | dim area above the sheet | click | fraction: [0.5, 0.2] | 4.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | أزرار رأس ورقة الاستماع | The listening sheet's header buttons | የማዳመጫ ሉህ ራስ አዝራሮች |
| 0:06–0:14 | «الصوت» ← «كريم» • «أضف صوتًا» | “Voice” → Kareem • “Add a voice” | «ድምፅ» → ከሪም • «ድምፅ ያክሉ» |
| 0:14–0:22 | صوت Piper عربي بملفّيه | An Arabic Piper voice, two files | የዐረብኛ Piper ድምፅ፣ ሁለት ፋይሎች |
| 0:22–0:30 | الانتقال التلقائي: مفعَّل / متوقّف | Auto-advance: on / off | በራስ መሄድ፦ በርቷል / ጠፍቷል |
| 0:30–0:38 | «مؤقّت النوم» ← «30 دقيقة» | “Sleep timer” → 30 minutes | «የእንቅልፍ ሰዓት ቆጣሪ» → 30 ደቂቃ |
| 0:38–0:47 | المكنسة ← الحجم ← «مسح» | Broom → size → “Clear” | መጥረጊያ → መጠን → «አጽዳ» |
| 0:47–0:53 | «تم مسح ذاكرة الصوت المؤقتة» | “Audio cache cleared” | «የድምፅ ማከማቻ ጸድቷል» |
| 0:53–1:00 | تعذّر؟ «إعادة المحاولة» | Failed? “Try again” | አልተሳካም? «እንደገና ሞክር» |
| 1:00–1:06 | غدًا: «مكتبتي في التراث» | Tomorrow: My Heritage library | ነገ፦ «የቅርስ ቤተ መጻሕፍቴ» |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P6 (Medium): auto-advance stops after one page for offline books and books with no page count («انتهى الاستماع لهذه الوحدة»).
- LIB-P8 (Low): the sheet's ✕ has no tooltip (the sheet is closed by clicking above it).

## Windows vs Android

Same on both: every voice, added ones too, runs through the same offline engine. Adding a voice opens the system file picker.

## Changed from the syllabus after checking the code

- Friday check: open draft PR #14 changes this sheet (voice button «الصوت» in the header, voice list, smoother joins between lines, paragraphs and pages). Scripted WITH #14; once it merges, re-check the header icon order and positions on the Lenovo. If #14 is not merged by recording day, drop the «الصوت» lines.
- Added the voice menu from PR #14: «الصوت» lists «كريم (عربي أردني)» (note «صوت رجل واضح، يعمل بلا إنترنت على Windows وAndroid», licence MIT) and «أضف صوتًا من ملفاتك»; added voices show «أضفته أنت» and a remove button with a confirm.
- The sleep timer uses «30 دقيقة» (a text find for «5 دقيقة» would also hit «15 دقيقة»).
- PR #14 moves the audio cache to a new version, so the size shown after it merges starts again from zero.
- Friday check: LIB-P6 (Medium) may make auto-advance work for offline books; if it changes the playlist icon or its tooltip, re-check steps 23-29.
- The failure message «تعذّر توليد الصوت لهذه الفقرة…» with «إعادة المحاولة» is only described: it can't be staged.

Code: lib/widgets/audio_reader_view.dart on master f337aeb and PR #14 head b6b2b2b (_buildVoiceButton ar_voice → _showVoiceSheet: availableVoices, ar_voice_yours / licence, ar_voice_remove, ar_voice_add + ar_voice_add_hint → _addVoiceFromFiles; _buildAutoAdvanceButton ar_autonext_on / off; _buildSleepTimerButton ar_sleep_timer, ar_n_minutes 5/15/30/60, ar_timer_off; _showClearCacheDialog ar_cache_body / ar_cache_empty / ar_clear / ar_cache_cleared; retry feedback_retry, ar_gen_failed); PR #14 lib/services/tts/tts_voice_registry.dart (Kareem displayName, qualityNote, licence).
