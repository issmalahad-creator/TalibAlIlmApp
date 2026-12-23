# Day 235 · STR-23 · التقويم واللغة وحجم الخط / Profile: calendar, language, font size

Amharic title: የቀን መቁጠሪያ፣ ቋንቋና የፊደል መጠን (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** التاريخ الميلادي، وخط أكبر، ولغة أخرى للعناوين: ثلاثة إعدادات في صفحة واحدة.
- **English:** Gregorian dates, bigger text, another language for titles: three settings on one page.
- **Amharic (needs native check):** የጎርጎርያን ቀናት፣ ትልቅ ፊደል፣ ለርዕሶች ሌላ ቋንቋ፦ ሶስት ቅንብሮች በአንድ ገጽ።

## Before recording

- Start layout back to the Mushaf (default): app opens on the Mushaf home, Arabic, toolbar showing. Sections open from «كل الأقسام» → search box, the standard way.
- Profile already saved (day 234), so the language restart loses nothing. Gregorian switch off, font «عادي».
- Afterwards: Gregorian off, font «عادي», language «العربية».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | التاريخ الميلادي، وخط أكبر، ولغة أخرى للعناوين: ثلاثة إعدادات في صفحة واحدة. | Gregorian dates, bigger text, another language for titles: three settings on one page. |
| 0:07–0:13 | افتح «ملفي والإعدادات» من «كل الأقسام»، وانزل تحت زر «حفظ». | Open Profile & settings from All sections and scroll below the Save button. |
| 0:13–0:22 | فعّل «عرض التواريخ بالتقويم الميلادي»: تظهر التواريخ بالميلادي، ويبقى التخزين بالهجري. | Turn on Show Dates in Gregorian Calendar: dates show in Gregorian, while storage stays Hijri. |
| 0:22–0:31 | تحت «حجم الخط في التطبيق» اختر: صغير، أو عادي، أو كبير، أو أكبر. يتغيّر النص فورًا. | Under App Font Size choose Small, Normal, Large or Larger. The text changes at once. |
| 0:31–0:41 | ومن «لغة العناوين الأساسية» اختر English: يُعاد تشغيل التطبيق بعناوين إنجليزية، ويبقى القرآن والأذكار بالعربية. | From Basic Titles Language choose English: the app restarts with English titles; the Quran and adhkar stay in Arabic. |
| 0:41–0:51 | للعودة افتح Profile & settings، واختر العربية من القائمة نفسها. | To go back, open Profile & settings and choose Arabic from the same list. |
| 0:51–0:58 | تنبيه: احفظ اسمك قبل تغيير اللغة، فإعادة التشغيل لا تحفظ ما لم تحفظه. | Tip: save your name before changing the language; the restart drops anything unsaved. |
| 0:58–1:04 | غدًا: اختصارات الملف الشخصي. | Tomorrow: the Profile shortcuts. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box | click | text: ابحث عن قسم | 0.5 s |  |
| 4 | 0:08 | Side menu | search box | type `ملفي` | focused:  | 1.0 s |  |
| 5 | 0:09 | Side menu › search | result «ملفي والإعدادات» | click | text: ملفي والإعدادات | 2.0 s |  |
| 6 | 0:11 | Profile «الملف الشخصي» | page | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 2.0 s |  |
| 7 | 0:13 | Profile | switch «عرض التواريخ بالتقويم الميلادي» | click | text: عرض التواريخ بالتقويم الميلادي | 9.0 s |  |
| 8 | 0:22 | Profile | chip «أكبر» under «حجم الخط في التطبيق» | click | text: أكبر | 3.0 s | All text grows. |
| 9 | 0:25 | Profile | chip «صغير» | click | text: صغير | 3.0 s |  |
| 10 | 0:28 | Profile | chip «عادي» | click | text: عادي | 3.0 s |  |
| 11 | 0:31 | Profile | dropdown under «لغة العناوين الأساسية» (shows «العربية») | click | text: العربية | 2.0 s | List of 13 languages. |
| 12 | 0:33 | Profile › language list | «English» | click | text: English | 8.0 s | App restarts on the Mushaf home with English titles. |
| 13 | 0:41 | Mushaf (home), English | grid button «All sections» | click | name: All sections | 1.0 s | In English the layout is left-to-right, so the button is at the top-left. |
| 14 | 0:42 | Side menu (English) | search box | type `Profile` | focused:  | 1.0 s | Click the search box first if it doesn't take focus. |
| 15 | 0:44 | Side menu › search | result «Profile & settings» | click | text: Profile & settings | 1.5 s |  |
| 16 | 0:46 | Profile (English) | page | scroll {'direction': 'down', 'clicks': 7} | fraction: [0.5, 0.6] | 1.0 s |  |
| 17 | 0:47 | Profile (English) | dropdown under «Basic Titles Language» (shows «English») | click | text: English | 1.5 s |  |
| 18 | 0:49 | Profile › language list | «العربية» | click | text: العربية | 9.0 s | App restarts in Arabic. |
| 19 | 0:58 | Mushaf (home) | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | التقويم • الخط • اللغة | Calendar • font • language | የቀን መቁጠሪያ • ፊደል • ቋንቋ |
| 0:07–0:13 | «ملفي والإعدادات» ← تحت «حفظ» | Profile & settings → below Save | «መገለጫና ቅንብሮች» → ከ«አስቀምጥ» በታች |
| 0:13–0:22 | «عرض التواريخ بالتقويم الميلادي» | Show Dates in Gregorian Calendar | «ቀናትን በጎርጎርያን ካላንደር አሳይ» |
| 0:22–0:31 | صغير • عادي • كبير • أكبر | Small • Normal • Large • Larger | ትንሽ • መደበኛ • ትልቅ • በጣም ትልቅ |
| 0:31–0:41 | «لغة العناوين الأساسية» ← English | Basic Titles Language → English | «የመሠረታዊ ርዕሶች ቋንቋ» → English |
| 0:41–0:51 | العودة إلى العربية | Back to Arabic | ወደ ዐረብኛ መመለስ |
| 0:51–0:58 | احفظ قبل تغيير اللغة | Save before changing the language | ቋንቋ ከመቀየርዎ በፊት ያስቀምጡ |
| 0:58–1:04 | غدًا: اختصارات الملف الشخصي | Tomorrow: Profile shortcuts | ነገ፦ የመገለጫ አቋራጮች |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P20 (Low): changing the language restarts the app and drops unsaved Profile fields.
- STR-P11 (Low): in English, Home cards stay right-to-left with a left chevron.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The language list is a plain dropdown under «لغة العناوين الأساسية» (13 languages); only navigation titles change, deep Islamic content stays Arabic (basic_titles_language_desc).
- The Gregorian switch's note: storage stays Hijri, only the display changes.
- The way back to Arabic is filmed too, so the recording ends in the normal state.

Code: lib/screens/profile_screen.dart (gregorian_toggle_title/subtitle SwitchListTile, basic_titles_language_label DropdownButton + RestartWidget.restartApp, font_size_label ChoiceChips); lib/services/text_scale_preference_service.dart (0.85/1.0/1.15/1.3, ts_small…ts_larger); lib/l10n/basic_translations.dart supportedLanguages.
