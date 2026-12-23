# Day 37 · QTL-3 · لون الختمة وغلافها واسمها وتذكيرها / Colour, cover, name and reminder

Amharic title: የኸትማው ቀለም፣ ሽፋን፣ ስምና ማስታወሻ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** لكل ختمة شخصيتها: لون وغلاف واسم ووقت تذكير.
- **English:** Each khatma has its own character: colour, cover, name and reminder time.
- **Amharic (needs native check):** እያንዳንዱ ኸትማ የራሱ መለያ አለው፦ ቀለም፣ ሽፋን፣ ስምና የማስታወሻ ሰዓት።

## Before recording

- Mushaf home in Arabic, top bar showing; the day-35 plan exists.
- This video creates a second plan «ختمة رمضان»; day 41 deletes it, so keep it until then.
- Windows: reminders never fire on the PC yet (QTL-P8); the narration says so.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | لكل ختمة شخصيتها: لون وغلاف واسم ووقت تذكير. | Each khatma has its own character: colour, cover, name and reminder time. |
| 0:06–0:13 | افتح «خطة ختم جديدة» من زر الراية ثم زر الإضافة، وانزل إلى «اسم الختمة». | Open “New Completion Plan” from the flag and add buttons, and scroll to “Plan name”. |
| 0:13–0:21 | خمس دوائر ملوّنة: أزرق وبرتقالي وبنّي وأحمر وأخضر فاتح. يتلوّن المصحف المجسّم وزر الإنشاء معها. | Five colour coins: blue, orange, brown, red and light green. The 3D Mushaf and the Create button take the colour. |
| 0:21–0:28 | وتحتها ثلاثة تصاميم للغلاف. اضغط واحدًا فيتغير غلاف المصحف في الأعلى. | Below them, three cover designs. Tap one and the Mushaf cover at the top changes. |
| 0:28–0:36 | الاسم مكتوب مسبقًا: «ختمتي» مع تاريخ اليوم بالهجري. امسحه واكتب «ختمة رمضان». | The name is pre-filled: “My Khatm” with today's Hijri date. Clear it and type “Ramadan khatma”. |
| 0:36–0:44 | وتحت «الإيقاع والتذكير» يبقى «وقت التذكير» مفعّلًا. اضغط «الوقت» واختر الساعة، ثم «حسنًا». | Under “Rhythm & reminder”, “Reminder time” stays on. Press “Time”, pick the hour, then “OK”. |
| 0:44–0:52 | التذكير يصلك على الهاتف، أما على ويندوز فلا تصل التنبيهات بعد، وإصلاحها في الخطة. | The reminder reaches you on the phone; on Windows notifications don't arrive yet, and a fix is planned. |
| 0:52–0:58 | اضغط «إنشاء الخطة» فتظهر ختمتك الجديدة بلونها وغلافها. | Press “Create Plan” and your new khatma appears with its colour and cover. |
| 0:58–1:04 | غدًا: توزيع الورد على الصلوات. | Tomorrow: splitting the daily portion across prayer times. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | flag button «الختمات» | click | name: الختمات (fallback [-464, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | «الختمات» sheet | ＋ «إنشاء الخطة» | click | name: إنشاء الخطة (fallback [-504, 452] px from top-right) | 2.0 s |  |
| 4 | 0:10 | New Completion Plan | sheet | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.6] | 2.0 s | Until «اسم الختمة» with its coins and covers is in the middle; keep the 3D book visible if possible. |
| 5 | 0:13 | New Completion Plan › name | orange coin (2nd from the right) | click | fraction: [0.65, 0.4] | 3.0 s | Coins are evenly spaced; blue is right-most in Arabic. Confirm y in the dry run. |
| 6 | 0:17 | New Completion Plan › name | light green coin (left-most) | click | fraction: [0.2, 0.4] | 4.0 s |  |
| 7 | 0:21 | New Completion Plan › name | cover design 2 (middle) | click | fraction: [0.5, 0.5] | 3.0 s |  |
| 8 | 0:24 | New Completion Plan › name | cover design 3 (left) | click | fraction: [0.28, 0.5] | 4.0 s |  |
| 9 | 0:28 | New Completion Plan › name | name field (pre-filled «ختمتي - …») | click | text: ختمتي | 1.0 s |  |
| 10 | 0:30 | New Completion Plan › name | name field | key `Ctrl+A` |  | 0.5 s |  |
| 11 | 0:31 | New Completion Plan › name | name field | type `ختمة رمضان` | focused:  | 4.0 s |  |
| 12 | 0:36 | New Completion Plan › rhythm | row «الوقت» (under «وقت التذكير», shows 8:00 PM) | click | text: الوقت | 4.0 s | Time picker dialog opens. Optionally pick 9 on the dial; the default 8:00 PM is fine. |
| 13 | 0:41 | Time picker | button «حسنًا» | click | text: حسنًا | 3.0 s | Flutter's Arabic OK label; check it in the dry run. |
| 14 | 0:52 | New Completion Plan | sheet | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 1.5 s |  |
| 15 | 0:54 | New Completion Plan | big button «إنشاء الخطة» | click | text: إنشاء الخطة | 2.0 s |  |
| 16 | 0:56 | «الختمات» sheet | new card «ختمة رمضان» | hover | text: ختمة رمضان | 8.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | لون • غلاف • اسم • تذكير | Colour • cover • name • reminder | ቀለም • ሽፋን • ስም • ማስታወሻ |
| 0:06–0:13 | «اسم الختمة» | “Plan name” | «የዕቅድ ስም» |
| 0:13–0:21 | خمسة ألوان يتلوّن بها المصحف | Five colours for the Mushaf | ሙስሐፉ የሚቀባባቸው አምስት ቀለሞች |
| 0:21–0:28 | ثلاثة تصاميم للغلاف | Three cover designs | ሦስት የሽፋን ንድፎች |
| 0:28–0:36 | اكتب اسمًا: «ختمة رمضان» | Type a name: “Ramadan khatma” | ስም ይጻፉ፦ «የረመዳን ኸትማ» |
| 0:36–0:44 | «وقت التذكير» ← «الوقت» ← «حسنًا» | “Reminder time” → “Time” → “OK” | «የማስታወሻ ሰዓት» → «ሰዓት» → «እሺ» |
| 0:44–0:52 | ويندوز: التنبيهات لا تصل بعد | Windows: notifications don't arrive yet | ዊንዶውስ፦ ማሳወቂያዎች ገና አይደርሱም |
| 0:52–0:58 | «إنشاء الخطة» | “Create Plan” | «ዕቅድ ፍጠር» |
| 0:58–1:04 | غدًا: توزيع الورد على الصلوات | Tomorrow: portions across prayer times | ነገ፦ ዕለታዊ ድርሻን በሶላቶች ማከፋፈል |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P8 (Medium): goal reminders probably never fire on Windows. The narration says so.
- RDR-P7 (Medium): the khatma reminder switch is accepted on Windows but nothing is scheduled.
- STR-P1 (High): notifications don't fire on Windows at all yet.

## Windows vs Android

Reminders are scheduled only on Android; on Windows the time is saved but nothing rings.

## Changed from the syllabus after checking the code

- The default reminder time is 8:00 PM (20:00) and stays if not changed; the video may keep it.
- This plan («ختمة رمضان») is kept for day 41's delete demo.

Code: lib/widgets/completion_goal_list_view.dart (colour coins :447-452, kKhatmTabColors, covers MushafCoverStyle :456-464, name pre-fill khatm_default_name_prefix :129, reminder switch/time :498-516, _syncReminders :787-804).
