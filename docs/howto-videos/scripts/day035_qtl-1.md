# Day 35 · QTL-1 · ابدأ ختمة في ثلاث لمسات / Start a Quran khatma in three taps

Amharic title: በሦስት ንክኪ የቁርኣን ኸትማ ይጀምሩ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** ختمة كاملة للمصحف؟ ثلاث لمسات تكفي.
- **English:** A whole-Mushaf khatma? Three taps are enough.
- **Amharic (needs native check):** ሙሉ የሙስሐፍ ኸትማ? ሦስት ንክኪዎች ይበቃሉ።

## Before recording

- Mushaf home in Arabic on page 2, top bar showing. No reading khatma yet (delete any with ⋮ → «مسح الخطة»), so the sheet shows the empty message first.
- Keep the plan this video creates: days 39–41 use it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | ختمة كاملة للمصحف؟ ثلاث لمسات تكفي. | A whole-Mushaf khatma? Three taps are enough. |
| 0:06–0:14 | في المصحف اضغط زر الراية في الشريط العلوي: تُفتح «الختمات» بخططك، أو رسالة أن لا خطط بعد. | In the Mushaf, press the flag button in the top bar: “Completion Plans” opens with your plans, or a note that there are none yet. |
| 0:14–0:22 | اضغط زر الإضافة بجانب العنوان: تظهر «خطة ختم جديدة» بمصحف مجسّم وعدد صفحات اليوم. | Press the add button by the title: “New Completion Plan” appears, with a 3D Mushaf and the pages per day. |
| 0:22–0:31 | تفتح على ثلاثين يومًا، أي واحد وعشرين صفحة كل يوم. وتحتها أربع خطط جاهزة. | It opens on thirty days, which is twenty-one pages a day. Below are four ready-made plans. |
| 0:31–0:39 | اضغط «7 يومًا»: سبع وثمانون صفحة يوميًا. واضغط «90 يومًا»: سبع صفحات فقط. | Tap “7 days”: eighty-seven pages a day. Tap “90 days”: only seven pages. |
| 0:39–0:47 | نختار «30 يومًا · جزء يوميًا». وتاريخ «النهاية (المتوقَّعة)» يظهر بالهجري. | We choose “30 days · a juzʼ a day”. The “End (expected)” date shows in Hijri. |
| 0:47–0:55 | انزل واضغط الزر الكبير «إنشاء الخطة»: تُغلق الصفحة وتظهر بطاقة ختمتك في القائمة. | Scroll down and press the big “Create Plan” button: the sheet closes and your khatma card appears in the list. |
| 0:55–1:02 | أغلق القائمة، وتحت الصفحة شريط ختمتك. غدًا: النطاق والمدة وتحزيب الصحابة. | Close the list; your khatma strip is under the page. Tomorrow: range, days and the Companions' division. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | flag button «الختمات» (second from the left in the top bar) | click | name: الختمات (fallback [-464, 24] px from top-right) | 1.5 s |  |
| 3 | 0:08 | «الختمات» sheet | message «لا توجد خطط نشطة…» | hover | text: لا توجد خطط نشطة | 5.0 s |  |
| 4 | 0:14 | «الختمات» sheet | ＋ «إنشاء الخطة» (left end of the sheet title row) | click | name: إنشاء الخطة (fallback [-504, 452] px from top-right) | 1.5 s |  |
| 5 | 0:16 | New Completion Plan | title «خطة ختم جديدة» | wait_for | text: خطة ختم جديدة | 2.0 s |  |
| 6 | 0:18 | New Completion Plan | hero: 3D Mushaf and «21 صفحة» | hover | text: 21 صفحة | 8.0 s |  |
| 7 | 0:26 | New Completion Plan | four preset cards | hover | text: يومًا · جزء يوميًا | 5.0 s |  |
| 8 | 0:31 | New Completion Plan | preset «7 يومًا · تحزيب الصحابة» (right-most card) | click | text: يومًا · تحزيب الصحابة | 3.0 s | Hero shows «87 صفحة». |
| 9 | 0:35 | New Completion Plan | preset «90 يومًا · بهدوء» | click | text: يومًا · بهدوء | 4.0 s | Hero shows «7 صفحة». |
| 10 | 0:39 | New Completion Plan | preset «30 يومًا · جزء يوميًا» | click | text: يومًا · جزء يوميًا | 2.0 s | Back to «21 صفحة». |
| 11 | 0:42 | New Completion Plan | line «النهاية (المتوقَّعة): …» | hover | text: النهاية (المتوقَّعة) | 5.0 s |  |
| 12 | 0:47 | New Completion Plan | sheet | scroll {'direction': 'down', 'clicks': 12} | fraction: [0.5, 0.6] | 2.0 s |  |
| 13 | 0:50 | New Completion Plan | big button «إنشاء الخطة» (bottom) | click | text: إنشاء الخطة | 2.0 s | Wizard closes; the new card shows in «الختمات». |
| 14 | 0:52 | «الختمات» sheet | new khatma card | hover | text: ورد اليوم | 3.0 s |  |
| 15 | 0:56 | «الختمات» sheet | keyboard | key `Escape` |  | 1.5 s |  |
| 16 | 0:58 | Mushaf (home) | khatma strip under the page | hover | fraction: [0.5, 0.93] | 4.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ختمة كاملة في ثلاث لمسات | A whole khatma in three taps | ሙሉ ኸትማ በሦስት ንክኪ |
| 0:06–0:14 | زر الراية ← «الختمات» | Flag button → “Completion Plans” | የሰንደቅ ቁልፍ → «ኸትማዎች» |
| 0:14–0:22 | ＋ ← «خطة ختم جديدة» | + → “New Completion Plan” | + → «አዲስ የኸትማ ዕቅድ» |
| 0:22–0:31 | ٣٠ يومًا = ٢١ صفحة يوميًا | 30 days = 21 pages a day | 30 ቀን = በቀን 21 ገጽ |
| 0:31–0:39 | ٧ أيام ← ٨٧ صفحة • ٩٠ يومًا ← ٧ صفحات | 7 days → 87 pages • 90 days → 7 pages | 7 ቀን → 87 ገጽ • 90 ቀን → 7 ገጽ |
| 0:39–0:47 | «النهاية (المتوقَّعة)» بالهجري | “End (expected)” in Hijri | «መጨረሻ (የሚጠበቀው)» በሂጅራ |
| 0:47–0:55 | «إنشاء الخطة» ← تظهر بطاقتك | “Create Plan” → your card appears | «ዕቅድ ፍጠር» → ካርድዎ ይታያል |
| 0:55–1:02 | غدًا: النطاق والمدة وتحزيب الصحابة | Tomorrow: range, days, Companions' division | ነገ፦ ክልል፣ ቀናትና የሶሓቦች ክፍፍል |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P19 (Low): double-tapping «إنشاء الخطة» can create two plans; click once and wait.
- QTL-P6 (High): the session editor could block «إنشاء» — fixed in draft PR #18 (sessions not used here).

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The wizard opens on 30 days already (21 pages a day, the 30-day preset selected), so the video taps 7 and 90 to show the change, then returns to 30.
- Per-day figures from the code: ceil(604/7)=87, ceil(604/90)=7, ceil(604/30)=21.
- The «ماذا تختم؟» picker is hidden when opened from the reader (Quran reading only).

Code: lib/screens/mushaf_semantic_reader_screen.dart (_openKhatmSheet :1762-1806, flag IconButton :2521-2525, khatma strip); lib/widgets/completion_goal_list_view.dart (openNewCompletionGoalSheet :89, durationDays = 30, presets :166-171, estimatedDailyTarget, create button :520-544, no_active_plans_message).
