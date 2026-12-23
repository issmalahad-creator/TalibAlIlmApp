# Day 163 · LIB-7 · حجم الخط والوضع الليلي / Text size and night mode

Amharic title: የፊደል መጠን እና የሌሊት ሁነታ (needs native check)

Length: about 56 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اقرأ براحة: كبّر الخط، أو اقلب الصفحة إلى الوضع الليلي.
- **English:** Read in comfort: enlarge the text, or switch the page to night mode.
- **Amharic (needs native check):** በምቾት ያንብቡ፦ ፊደሉን ያሳድጉ፣ ወይም ገጹን ወደ የሌሊት ሁነታ ይቀይሩ።

## Before recording

- Start in the reader of the day-160 book, opened as library › «الأقسام» › «العقيدة» › first book › «بدء القراءة», so four Esc presses lead back to the library home. Internet on: the library catalogue, book pages and online search come from turath.io.
- Reader on page 12, day mode, text size «عادي».
- Afterwards set the size back to «عادي» (it is shared by every reading screen) and leave day mode on.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اقرأ براحة: كبّر الخط، أو اقلب الصفحة إلى الوضع الليلي. | Read in comfort: enlarge the text, or switch the page to night mode. |
| 0:06–0:13 | اضغط النقاط الثلاث في أعلى اليسار، ثم «حجم الخط». | Press the three dots at the top left, then “Font size”. |
| 0:13–0:22 | تظهر أربعة أحجام: «صغير» و«عادي» و«كبير» و«أكبر». اختر «كبير»، فيكبر النص فورًا. | Four sizes appear: Small, Normal, Large and Larger. Pick Large and the text grows at once. |
| 0:22–0:29 | هذا الحجم مشترك مع شاشات القراءة الأخرى في التطبيق. | This size is shared with the app's other reading screens. |
| 0:29–0:37 | أغلق النافذة، ثم من النقاط الثلاث اختر «الوضع الليلي»: خلفية داكنة ونص فاتح. | Close the panel, then from the three dots choose “Night mode”: a dark page with light text. |
| 0:37–0:45 | وللعودة: النقاط الثلاث، ثم «وضع نهاري». | To go back: the three dots, then “Day mode”. |
| 0:45–0:51 | وعلى ويندوز: «Ctrl» مع «=» يكبّر، ومع «-» يصغّر. | On Windows: Ctrl with = enlarges, with - shrinks. |
| 0:51–0:56 | غدًا: حفظ الصفحة في المفضلة. | Tomorrow: saving a page to Favorites. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Reader, page 12 | (hold) | wait |  | 5.0 s |  |
| 2 | 0:07 | Reader | ⋮ menu (far left of the app bar, no tooltip) | click | offset_from_top_left_px: [24, 74] | 1.0 s |  |
| 3 | 0:09 | Reader › ⋮ menu | item «حجم الخط» | click | text: حجم الخط | 1.5 s |  |
| 4 | 0:13 | Sheet: size chips | chip «عادي» (selected) | wait_for | text: عادي | 1.0 s |  |
| 5 | 0:15 | Sheet: size chips | chips «صغير» «عادي» «كبير» «أكبر» | hover | text: صغير | 3.0 s |  |
| 6 | 0:18.5 | Sheet: size chips | chip «كبير» | click | text: كبير | 4.0 s | Text behind the sheet grows at once. |
| 7 | 0:29 | Sheet: size chips | dim area above the sheet | click | fraction: [0.5, 0.2] | 1.0 s |  |
| 8 | 0:31 | Reader | ⋮ menu | click | offset_from_top_left_px: [24, 74] | 1.0 s |  |
| 9 | 0:32.5 | Reader › ⋮ menu | item «الوضع الليلي» | click | text: الوضع الليلي | 4.0 s | Page body turns dark; the app bar stays light (LIB-P11). |
| 10 | 0:38 | Reader (night) | ⋮ menu | click | offset_from_top_left_px: [24, 74] | 1.0 s |  |
| 11 | 0:39.5 | Reader › ⋮ menu | item «وضع نهاري» | click | text: وضع نهاري | 4.0 s |  |
| 12 | 0:46 | Reader | keyboard Ctrl+= | key `Ctrl+=` |  | 2.0 s | Large → Larger. |
| 13 | 0:48.5 | Reader | keyboard Ctrl+- | key `Ctrl+-` |  | 2.0 s | Back to Large. |
| 14 | 0:51 | Reader | (hold) | wait |  | 5.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | حجم الخط والوضع الليلي | Text size and night mode | የፊደል መጠን እና የሌሊት ሁነታ |
| 0:06–0:13 | ⋮ ← «حجم الخط» | ⋮ → “Font size” | ⋮ → «የፊደል መጠን» |
| 0:13–0:22 | «صغير» • «عادي» • «كبير» • «أكبر» | Small • Normal • Large • Larger | ትንሽ • መደበኛ • ትልቅ • በጣም ትልቅ |
| 0:22–0:29 | حجم واحد لكل شاشات القراءة | One size for all reading screens | ለሁሉም የንባብ ገጾች አንድ መጠን |
| 0:29–0:37 | ⋮ ← «الوضع الليلي» | ⋮ → “Night mode” | ⋮ → «የሌሊት ሁነታ» |
| 0:37–0:45 | ⋮ ← «وضع نهاري» | ⋮ → “Day mode” | ⋮ → «የቀን ሁነታ» |
| 0:45–0:51 | ويندوز: Ctrl+= • Ctrl+- | Windows: Ctrl+= • Ctrl+- | ዊንዶውስ፦ Ctrl+= • Ctrl+- |
| 0:51–0:56 | غدًا: حفظ الصفحة في المفضلة | Tomorrow: bookmark a page | ነገ፦ ገጽን በተወዳጆች ማስቀመጥ |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P11 (Low): night mode is not saved (each new reader opens in day mode) and darkens only the page body, not the app bar or sheets.

## Windows vs Android

Same on both. Windows also has Ctrl+= / Ctrl+- for the size.

## Changed from the syllabus after checking the code

- The ⋮ menu is at the top LEFT (RTL); the night item shows a sun icon with «الوضع الليلي», then «وضع نهاري».

Code: lib/screens/turath_reader_screen.dart (PopupMenuButton: night_mode / x_day_mode, font_size_tooltip → _pickFontSize ChoiceChips); lib/services/text_scale_preference_service.dart (presets 0.85/1.0/1.15/1.3, ts_small / ts_normal / ts_large / ts_larger); lib/widgets/reading_keys.dart (Ctrl+= / Ctrl+-).
