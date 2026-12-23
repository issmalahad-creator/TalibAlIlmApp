# Day 221 · STR-12 · فائدة اليوم وتفعيل التذكيرات / Daily benefit and reminders card

Amharic title: የዕለቱ ጥቅምና ማስታወሻዎችን ማብራት (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Android phone, not the Lenovo.

## Hook

- **Arabic:** فائدة جديدة كل يوم بمصدرها، وتذكيرات تفعّلها أنت متى شئت.
- **English:** A new benefit every day with its source, and reminders you turn on when you choose.
- **Amharic (needs native check):** በየቀኑ አዲስ ጥቅም ከምንጩ ጋር፣ እና እርስዎ በፈለጉ ጊዜ የሚያበሯቸው ማስታወሻዎች።

Sources:
- Nothing is read aloud. The benefit card shows an item the app picks each launch (hadith, dhikr, ayah or benefit) with its own source line; it is shown and named only.

## Before recording

- Record on the Android phone, not the Lenovo: on Windows the app needs no notification permission, so the «فعّل التذكيرات» card never shows there.
- Android 13 or later, app installed, tabbed layout («الرئيسية»), Arabic. Notification permission not yet granted and the card not dismissed: on a used phone, clear the app's data or reinstall, and set the start screen to «الرئيسية» again.
- Do not tap «لاحقًا» on the card: it hides the card for good.
- Afterwards: notifications are allowed; to film again, revoke the permission in Android settings.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | فائدة جديدة كل يوم بمصدرها، وتذكيرات تفعّلها أنت متى شئت. | A new benefit every day with its source, and reminders you turn on when you choose. |
| 0:06–0:14 | تحت بطاقة القرآن بطاقة الفائدة: حديث اليوم، أو آية، أو ذكر، أو فائدة، ومعها مصدرها. | Below the Quran card is the benefit card: a hadith, an ayah, a dhikr or a benefit of the day, with its source. |
| 0:14–0:21 | اضغط أيقونة «نسخ»: يُنسخ النص مع مصدره، لتشاركه كما هو. | Tap the “Copy” icon: the text is copied with its source, to share it as it is. |
| 0:21–0:27 | واضغط «أخرى»: تظهر فائدة غيرها. | Tap “Another”: a different one appears. |
| 0:27–0:35 | تحتها بطاقة «فعّل التذكيرات»: لنذكّرك بوردك وأذكارك ومراجعتك، بلا إزعاج. | Below it is the “Turn on reminders” card: to remind you of your wird, adhkar and review, without noise. |
| 0:35–0:43 | اضغط «تفعيل»: تسألك الشاشة «هل نذكّرك في الوقت المناسب؟». اضغط «السماح بالتذكيرات». | Tap “Turn on”: the screen asks “Shall we remind you at the right time?” Tap “Allow reminders”. |
| 0:43–0:50 | ثم اسمح في نافذة الهاتف: تختفي البطاقة، فالتذكيرات صارت مفعّلة. | Then allow in the phone's own dialog: the card disappears, because reminders are now on. |
| 0:50–0:55 | وانتبه: «لاحقًا» يخفي البطاقة نهائيًا. | Note: “Later” hides the card for good. |
| 0:55–1:00 | غدًا: بطاقات الرفيق والصلاة والرحلة. | Tomorrow: the companion, prayer and journey cards. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Home «الرئيسية» (phone) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Home | benefit card label («حديث اليوم» / «آية اليوم» / «ذكر اليوم» / «فائدة اليوم») | hover | fraction: [0.5, 0.42] | 8.0 s | Phone: no hover; hold the shot. The label changes each launch, so no text find. |
| 3 | 0:14.5 | Home | copy icon «نسخ» on the benefit card | click | name: نسخ | 6.0 s | Snackbar «نُسخ النص مع مصدره» for 2 s. Fallback position from the dry-run screenshot. |
| 4 | 0:21.5 | Home | button «أخرى» | click | text: أخرى | 5.0 s | Another benefit fades in. |
| 5 | 0:27 | Home | page | scroll {'direction': 'down', 'clicks': 2} | fraction: [0.5, 0.6] | 1.5 s | Phone: a short swipe up. |
| 6 | 0:29 | Home | card «فعّل التذكيرات» and its reason line | wait_for | text: فعّل التذكيرات | 6.0 s |  |
| 7 | 0:35.5 | Home | button «تفعيل» | click | text: تفعيل | 2.5 s |  |
| 8 | 0:38.5 | Sheet «هل نذكّرك في الوقت المناسب؟» | button «السماح بالتذكيرات» | click | text: السماح بالتذكيرات | 4.0 s | Android's own permission dialog opens. |
| 9 | 0:43 | Android permission dialog | «Allow» (or «السماح», in the phone's language) | click | text: Allow | 4.0 s | The card disappears from Home. |
| 10 | 0:47.5 | Home | where the card was | wait |  | 2.5 s |  |
| 11 | 0:50 | Home | (hold) | wait |  | 10.0 s | «لاحقًا» is only named in the narration; it is not tapped. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | فائدة اليوم والتذكيرات | Daily benefit and reminders | የዕለቱ ጥቅምና ማስታወሻዎች |
| 0:06–0:14 | بطاقة الفائدة مع مصدرها | The benefit card, with its source | የጥቅሙ ካርድ ከምንጩ ጋር |
| 0:14–0:21 | «نسخ» ← «نُسخ النص مع مصدره» | “Copy” → “Copied with its source” | «ቅዳ» → «ከምንጩ ጋር ተቀድቷል» |
| 0:21–0:27 | «أخرى» ← فائدة جديدة | “Another” → a new one | «ሌላ» → አዲስ |
| 0:27–0:35 | «فعّل التذكيرات» | “Turn on reminders” | «ማስታወሻዎችን አብራ» |
| 0:35–0:43 | «تفعيل» ← «السماح بالتذكيرات» | “Turn on” → “Allow reminders” | «አብራ» → «ማስታወሻዎችን ፍቀድ» |
| 0:43–0:50 | اسمح في نافذة الهاتف | Allow in the phone's dialog | በስልኩ መስኮት ይፍቀዱ |
| 0:50–0:55 | «لاحقًا» يخفيها نهائيًا | “Later” hides it for good | «በኋላ» ለዘለቄታው ይደብቀዋል |
| 0:55–1:00 | غدًا: الرفيق والصلاة والرحلة | Tomorrow: companion, prayer, journey | ነገ፦ ጓደኛ፣ ሶላትና ጉዞ |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P19 (Low): some reminder messages say “phone” settings, also on Windows.

## Windows vs Android

On Windows the card does not appear: Windows needs no notification permission, so reminders count as on from the start.

## Changed from the syllabus after checking the code

- Recorded on Android: since the merged Windows notification fix, the card is hidden on Windows (notificationsEnabled is true on desktop), so the permission flow can only be filmed on the phone.
- The copy icon's tooltip is «نسخ»; the snackbar reads «نُسخ النص مع مصدره».
- The card's reason line: «لنذكّرك بما خطّطت له: وردك، أذكارك، ومراجعتك — بلا إزعاج، وتتحكم بكل نوع من الإعدادات.»

Code: lib/widgets/daily_benefit_card.dart (benefit_today_<kind>, _copy → benefit_copied snackbar, benefit_copy tooltip, benefit_another); lib/widgets/enable_reminders_card.dart (_check: dismissedKey + isAllowed, _dismiss notif_invite_later, _enable); lib/widgets/notification_permission_sheet.dart (ensureNotificationPermission, _prime notif_perm_title / notif_perm_allow / notif_perm_later); lib/services/notification_service.dart (notificationsEnabled: desktop → true, _windowsInit).
