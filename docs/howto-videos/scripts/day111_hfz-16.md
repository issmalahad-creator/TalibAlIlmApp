# Day 111 · HFZ-16 · لوحة رحلتي / Journey dashboard: pace and today's assignment

Amharic title: የጉዞዬ ሰሌዳ፦ ፍጥነትና የዛሬ ሥራ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** أين أنت من خطتك اليوم؟ وما صفحتك التالية؟ لوحة رحلتي تجيبك.
- **English:** Where are you in your plan today, and what is your next page? The journey dashboard tells you.
- **Amharic (needs native check):** ዛሬ ከዕቅድዎ የት ነዎት? ቀጣዩ ገጽዎስ? የጉዞ ሰሌዳው ይነግርዎታል።

## Before recording

- Needs draft PR #25 (on top of #14) for «تعديل الخطة».
- Test profile with the journey from day 110 (2 years, «متوسط»). Start on «رحلتي» (side menu search).
- Clicking «حفظتها» adds a real page to review; fine on a test profile.
- The status badge will read «في الموعد» on a new plan. «أعِد التخطيط» shows only when you are behind, so it is narrated, not clicked.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | أين أنت من خطتك اليوم؟ وما صفحتك التالية؟ لوحة رحلتي تجيبك. | Where are you in your plan today, and what is your next page? The journey dashboard tells you. |
| 0:07–0:15 | في الأعلى «أنت اليوم في اليوم»، وشارة الحالة: متقدّم أو في الموعد أو متأخر عن الخطة. | At the top: “You're on day…”, and the status badge: ahead, on track, or behind plan. |
| 0:15–0:22 | تحتها سطر «الوتيرة الحالية»: كم صفحة يوميًا، وكم بقي، وفي كم يومًا. | Below it, the current pace line: pages a day, how many are left, and in how many days. |
| 0:22–0:31 | اضغط «تعديل الخطة»: غيّر السنوات الباقية أو مستواك، وترى الوتيرة الجديدة قبل الحفظ. اضغط «حفظ». | Click “Edit plan”: change the years left or your level, and see the new pace before saving. Click “Save”. |
| 0:31–0:40 | وإن تأخرت يظهر «أعِد التخطيط»: أكمل بوتيرتك ويتأخر الموعد، أو كثّف لتحفظ الموعد نفسه. | If you fall behind, “Re-plan” appears: keep your pace and the end date moves, or intensify to keep the same date. |
| 0:40–0:48 | البطاقة الخضراء «تكليف اليوم»: رقم الصفحة، والسورة، ومن أي آية تبدأ. | The green card “Today's Assignment”: the page number, the surah, and the ayah to start from. |
| 0:48–0:56 | اضغط «ابدأ الحفظ»: تُفتح صفحتك. اضغط «حفظتها» ثم ارجع، فينتقل التكليف إلى الصفحة التالية. | Click “Start Memorizing”: your page opens. Click “I memorized it”, go back, and the assignment moves to the next page. |
| 0:56–1:02 | غدًا: الإتقان والروابط والتزامي. | Tomorrow: mastery, links and your commitment. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | My journey «رحلتي» › dashboard | (hold) | wait |  | 7.0 s |  |
| 2 | 0:07 | My journey | «أنت اليوم في اليوم 1» and the status badge | hover | text: أنت اليوم في اليوم | 7.5 s |  |
| 3 | 0:15 | My journey | grey line «الوتيرة الحالية: …» | hover | text: الوتيرة الحالية | 6.5 s |  |
| 4 | 0:22 | My journey | button «تعديل الخطة» (PR #25) | click | text: تعديل الخطة | 1.5 s |  |
| 5 | 0:24 | Dialog «تعديل الخطة» | slider under «كم سنة بقيت للختم؟» | drag {'to_fraction': [0.55, 0.45], 'seconds': 1.0} | fraction: [0.62, 0.45] | 3.0 s | Move it a little (to about 2.5 years); the line under it shows the years and the new pages per day. Confirm the slider's position in the dry run. |
| 6 | 0:28.5 | Dialog «تعديل الخطة» | button «حفظ» | click | text: حفظ | 2.5 s | Snackbar «حُفظت الخطة»; the dashboard reloads. |
| 7 | 0:31 | My journey | (hold while «أعِد التخطيط» is narrated) | wait |  | 9.0 s | «أعِد التخطيط» shows only when behind; not on this profile. |
| 8 | 0:40 | My journey | green card «تكليف اليوم» | hover | text: تكليف اليوم | 8.0 s |  |
| 9 | 0:48 | My journey | button «ابدأ الحفظ» | click | text: ابدأ الحفظ | 1.5 s | «القرآن» opens with today's page featured. |
| 10 | 0:50 | Quran pages «القرآن» | «حفظتها» on the featured page | click | text: حفظتها | 2.5 s | Snackbar «بارك الله فيك — صفحة N ضمن المراجعة الآن». Use the featured card's button (the first «حفظتها» in the list). |
| 11 | 0:53 | Quran pages | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.5 s |  |
| 12 | 0:56 | My journey | «تكليف اليوم» now shows the next page | hover | text: تكليف اليوم | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | خطتك وصفحتك التالية في لوحة واحدة | Your plan and next page on one board | ዕቅድዎና ቀጣዩ ገጽ በአንድ ሰሌዳ |
| 0:07–0:15 | اليوم رقم… • متقدّم / في الموعد / متأخر | Day number • ahead / on track / behind | የቀን ቁጥር • ቀድሟል / በጊዜው / ኋላ ቀርቷል |
| 0:15–0:22 | «الوتيرة الحالية» والباقي | Current pace and what's left | የአሁኑ ፍጥነትና የቀረው |
| 0:22–0:31 | «تعديل الخطة»: السنوات والمستوى | “Edit plan”: years and level | «ዕቅድ አርትዕ»፦ ዓመታትና ደረጃ |
| 0:31–0:40 | متأخر؟ «أعِد التخطيط»: أكمل أو كثّف | Behind? “Re-plan”: continue or intensify | ኋላ ቀርተዋል? «እንደገና እቅድ»፦ ቀጥል ወይም አጠናክር |
| 0:40–0:48 | «تكليف اليوم»: صفحة • سورة • آية | “Today's Assignment”: page • surah • ayah | «የዛሬ ሥራ»፦ ገጽ • ሱራ • አንቀጽ |
| 0:48–0:56 | «ابدأ الحفظ» ← «حفظتها» | “Start Memorizing” → “I memorized it” | «መሸምደድ ጀምር» → «ሸመደድኩት» |
| 0:56–1:02 | غدًا: الإتقان والروابط | Tomorrow: mastery and links | ነገ፦ ብቃትና ማገናኛዎች |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P10 (Medium): «كثّف للوصول للهدف الأصلي» only closed the dialog — fixed in draft PR #25 (it sets the new daily target and says «هدفك اليومي الآن …، والموعد كما هو»).
- HFZ-P11 (Medium): the plan could not be edited — fixed in draft PR #25 («تعديل الخطة»).
- HFZ-P1 (High): ticks in «الحفظ» never reached رحلتي — fixed in draft PR #25.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Draft PR #25 adds «تعديل الخطة» (years left + level, with a live pace line; snackbar «حُفظت الخطة»), shown on camera instead of the re-plan dialog.
- «أعِد التخطيط» appears only when the status is «متأخر عن الخطة», which a new plan never is, so its two choices are narrated over the dashboard. With PR #25 «كثّف» really changes the daily target.
- The advice boxes (💡 difficulty, gold mastery gate) only appear with enough history; not shown.
- Friday check: when #25 merges, confirm where «تعديل الخطة» sits (under the status line), the dialog's slider position, and the snackbar text «حُفظت الخطة».

Code: lib/screens/journey_screen.dart (_DashboardView: day_number_prefix, _scheduleLabel schedule_ahead/on_track/behind, current_pace_label, remaining_prefix, replan_button, _showReplanChoices behind_schedule_title / continue_current_pace_title / intensify_title, today_assignment_label, page_label, surah_word, from_ayah_label, max_realistic_pace_label, start_memorizing_button → QuranBrowseScreen(highlightUnitId)); lib/repositories/completion_goal_repository.dart (behind = pace > 1.15 × daily target); PR #25 diff: _editPlan (journey_edit_plan, journey_years_left, slider 0.25–10, journey_plan_saved), intensifyToOriginalTarget (journey_intensified); lib/screens/quran_browse_screen.dart (qb_memorized_btn, qb_marked_snack).
