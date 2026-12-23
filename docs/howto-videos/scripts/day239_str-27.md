# Day 239 · STR-27 · التذكيرات التشجيعية / Encouraging reminders

Amharic title: የማበረታቻ ማስታወሻዎች (needs native check)

Length: about 56 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** التطبيق يرسل تذكيرات تشجيعية من نفسه. أنت تختار أيّها، وكم مرة في اليوم.
- **English:** The app sends encouraging reminders on its own. You choose which ones, and how many a day.
- **Amharic (needs native check):** መተግበሪያው በራሱ የማበረታቻ ማስታወሻዎችን ይልካል። የትኞቹንና በቀን ስንት እንደሆኑ እርስዎ ይመርጣሉ።

## Before recording

- Start layout back to the Mushaf (default): app opens on the Mushaf home, Arabic, toolbar showing. Sections open from «كل الأقسام» → search box, the standard way.
- All four encouragement switches on; «الحد الأقصى في اليوم» at 2 (the default). Quiet hours window 22–6 (reset after day 238).
- Afterwards: all four on, limit 2 (the video ends there).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | التطبيق يرسل تذكيرات تشجيعية من نفسه. أنت تختار أيّها، وكم مرة. | The app sends encouraging reminders on its own. You choose which, and how often. |
| 0:06–0:13 | في «إعدادات التنبيهات» انزل إلى «تذكيرات تشجيعية». لا تصل في ساعات الهدوء، ولا فوق الحد اليومي. | In Notification settings scroll to Encouragement reminders. They never come in quiet hours or above the daily limit. |
| 0:13–0:24 | أربعة مفاتيح: «الحفظ» بعد يوم من آخر تسجيل، و«محاسبة الوقت» كل مساء، و«رسالة الرفيق»، و«العودة للقراءة» بعد ثلاثة أيام. | Four switches: Memorisation a day after your last check-in, Time accountability every evening, Companion message, and Back to reading after three days. |
| 0:24–0:32 | أوقف «رسالة الرفيق» مثلًا: يُلغى المجدول منها أيضًا. ثم شغّلها من جديد. | Turn off Companion message, for example: one already queued is cancelled too. Then turn it back on. |
| 0:32–0:42 | وفي الأسفل «الحد الأقصى في اليوم»: اثنان في البداية. اضغط زائد حتى أربعة، أو ناقص حتى واحد. | At the bottom is Most per day: two to start with. Tap plus up to four, or minus down to one. |
| 0:42–0:50 | هذا الحد للتذكيرات الأربعة وحدها، لا لتنبيه الصلاة ولا للأذكار. | This limit is for these four reminders only, not for prayer alerts or adhkar. |
| 0:50–0:56 | غدًا: تذكيرات الأذكار. | Tomorrow: adhkar reminders. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:05 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:06 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم | 0.5 s |  |
| 4 | 0:07 | Side menu | search box | type `التنبيهات` | focused:  | 1.0 s |  |
| 5 | 0:08 | Side menu › search | result «إعدادات التنبيهات» | click | text: إعدادات التنبيهات | 2.0 s |  |
| 6 | 0:09 | Notifications «الإشعارات» | page | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 1.5 s | Bring the whole «تذكيرات تشجيعية» card into view. |
| 7 | 0:11 | Notifications | card title «تذكيرات تشجيعية» and its subtitle | hover | text: تذكيرات تشجيعية | 2.0 s |  |
| 8 | 0:13 | Notifications › encouragement | switch «الحفظ» | hover | text: بعد يوم من آخر تسجيل حفظ | 3.0 s |  |
| 9 | 0:16 | Notifications › encouragement | switch «محاسبة الوقت» | hover | text: كل مساء الساعة 21:00 | 3.0 s |  |
| 10 | 0:19 | Notifications › encouragement | switch «رسالة الرفيق» | hover | text: رسالة الرفيق | 2.5 s |  |
| 11 | 0:21.5 | Notifications › encouragement | switch «العودة للقراءة» | hover | text: العودة للقراءة | 2.5 s |  |
| 12 | 0:24 | Notifications › encouragement | switch «رسالة الرفيق» (off) | click | text: رسالة الرفيق | 4.0 s |  |
| 13 | 0:28 | Notifications › encouragement | switch «رسالة الرفيق» (on) | click | text: رسالة الرفيق | 4.0 s |  |
| 14 | 0:32 | Notifications › encouragement | row «الحد الأقصى في اليوم» (2) | hover | text: الحد الأقصى في اليوم | 3.0 s |  |
| 15 | 0:35 | Notifications › encouragement | ⊕ (2 → 3) | click | fraction: [0.1, 0.62] | 1.0 s | The ⊖ / ⊕ icons have no tooltip: in RTL the label is on the right, then ⊖, the number, and ⊕ on the far left. Check the fraction against a screenshot after the scroll. |
| 16 | 0:36 | Notifications › encouragement | ⊕ (3 → 4, then greyed) | click | fraction: [0.1, 0.62] | 2.0 s |  |
| 17 | 0:38 | Notifications › encouragement | ⊖ (4 → 3 → 2) | click | fraction: [0.3, 0.62] | 1.0 s | Click twice in total (this step and the next). |
| 18 | 0:39 | Notifications › encouragement | ⊖ (3 → 2) | click | fraction: [0.3, 0.62] | 3.0 s | Ends at 2, the default. |
| 19 | 0:42 | Notifications | (hold on the card) | wait |  | 14.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | تذكيرات يرسلها التطبيق من نفسه | Reminders the app sends itself | መተግበሪያው በራሱ የሚልካቸው ማስታወሻዎች |
| 0:06–0:13 | «تذكيرات تشجيعية» | Encouragement reminders | «የማበረታቻ ማስታወሻዎች» |
| 0:13–0:24 | الحفظ • محاسبة الوقت • الرفيق • القراءة | Hifz • time • companion • reading | ሂፍዝ • ጊዜ • ጓደኛ • ንባብ |
| 0:24–0:32 | أوقف «رسالة الرفيق» ثم شغّلها | Companion message off, then on | «የጓደኛ መልእክት» ያጥፉ፣ ከዚያ ያብሩ |
| 0:32–0:42 | «الحد الأقصى في اليوم»: 1 إلى 4 | Most per day: 1 to 4 | «በቀን ከፍተኛው»፦ ከ1 እስከ 4 |
| 0:42–0:50 | ليس للصلاة ولا للأذكار | Not for prayer or adhkar | ለጸሎትም ለአዝካርም አይደለም |
| 0:50–0:56 | غدًا: تذكيرات الأذكار | Tomorrow: adhkar reminders | ነገ፦ የአዝካር ማስታወሻዎች |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The card is titled «تذكيرات تشجيعية»; each switch has a subtitle (after a day, 21:00, 20:00 when useful, after 3 days), read in the narration.
- The limit row is «الحد الأقصى في اليوم» with ⊖/⊕ icon buttons (no tooltips); the video goes up to 4 and back to 2, not down to 1.
- Turning a switch off also cancels the one already queued (cancelEncouragement), said in the narration.

Code: lib/screens/notification_settings_screen.dart (_EncouragementSection: enc_section_title/subtitle, enc_hifz/timelog/companion/reading titles and subs, enc_cap_label, cap 1–4; _toggleEncouragement → cancelEncouragement); lib/services/notification_policy.dart (Encouragement enum, defaultCap 2).
