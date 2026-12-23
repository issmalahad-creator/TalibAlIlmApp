# Day 110 · HFZ-15 · ابدأ رحلتك / Start your journey

Amharic title: ጉዞዎን ይጀምሩ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** في كم سنة تريد أن تختم حفظ القرآن؟ اختر، والتطبيق يحسب وتيرتك.
- **English:** In how many years do you want to finish memorizing the Quran? Choose, and the app works out your pace.
- **Amharic (needs native check):** ቁርኣንን በስንት ዓመት መሸምደድ ይፈልጋሉ? ይምረጡ፣ መተግበሪያው ፍጥነትዎን ያሰላል።

## Before recording

- A fresh test profile with no journey yet, so «رحلتي» opens on the wizard «ابدأ رحلتك». A journey can't be deleted (with PR #25 it can only be edited), so a retake needs a fresh profile or cleared app data.
- Start on the Mushaf home, Arabic UI.
- The year slider starts at «3.0 سنة» and runs right-to-left (0.5 at the right end, 10 at the left). Find its y position and the x for 2.0 and 0.5 in the dry run.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:07 | في كم سنة تريد أن تختم حفظ القرآن؟ اختر، والتطبيق يحسب وتيرتك. | In how many years do you want to finish memorizing the Quran? Choose, and the app works out your pace. |
| 0:07–0:15 | افتح «رحلتي» من القائمة. أول مرة يظهر «ابدأ رحلتك»، والوتيرة تتكيّف لاحقًا مع أدائك الفعلي. | Open My journey from the menu. The first time you see “Start Your Journey”; the pace adapts later to how you really do. |
| 0:15–0:23 | تحت «في كم سنة تريد ختم حفظ القرآن؟» شريط من نصف سنة إلى عشر سنوات. اسحبه إلى سنتين. | Under “In how many years…?” is a slider from half a year to ten years. Drag it to two years. |
| 0:23–0:30 | ثم «ما مستواك الحالي؟»: مبتدئ أو متوسط أو متقدم. اختر «متوسط». | Then “What is your current level?”: beginner, intermediate or advanced. Choose “Intermediate”. |
| 0:30–0:38 | المربع يحسب لك «الوتيرة المحسوبة»: صفحة إلا قليلًا كل يوم لسنتين. | The box shows your “Calculated pace”: a little under one page a day for two years. |
| 0:38–0:47 | اسحب الشريط إلى نصف سنة: يصير المربع برتقاليًا بتنبيه أن هذه الوتيرة أعلى من المعتاد، ولا يمنعك. | Drag the slider to half a year: the box turns orange, warning that this pace is higher than usual, but it doesn't stop you. |
| 0:47–0:55 | أرجعه إلى سنتين، واكتب إن شئت «التزام شخصي»، ثم اضغط «ابدأ رحلتي». | Put it back to two years, write a personal commitment if you like, then click “Start My Journey”. |
| 0:55–1:02 | تظهر لوحة رحلتك. غدًا: «لوحة رحلتي»، الوتيرة وتكليف اليوم. | Your journey dashboard appears. Tomorrow: the journey dashboard, your pace and today's assignment. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 6.5 s |  |
| 2 | 0:07 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:08.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:09.5 | Side menu › search | search box | type `رحلتي` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:11 | Side menu › search | result «رحلتي» | click | text: رحلتي | 1.5 s | Menu closes and the section opens. |
| 6 | 0:12 | My journey «رحلتي» › wizard | title «ابدأ رحلتك» | wait_for | text: ابدأ رحلتك | 3.0 s |  |
| 7 | 0:16 | My journey › wizard | year slider thumb (at 3.0) | drag {'to_fraction': [0.79, 0.3], 'seconds': 1.0} | fraction: [0.7, 0.3] | 6.0 s | Release when the line under the slider reads «2.0 سنة». RTL: smaller values are to the right. Confirm x and y in the dry run. |
| 8 | 0:24 | My journey › wizard | chip «متوسط» | click | text: متوسط | 5.0 s |  |
| 9 | 0:31 | My journey › wizard | pace box «الوتيرة المحسوبة: 0.83 صفحة/يوم» | hover | text: الوتيرة المحسوبة | 6.5 s |  |
| 10 | 0:39 | My journey › wizard | year slider thumb (at 2.0) | drag {'to_fraction': [0.93, 0.3], 'seconds': 1.0} | fraction: [0.79, 0.3] | 7.0 s | Release at «0.5 سنة». The box turns orange with the warning «هذه وتيرة أعلى مما يحفظه حتى الطالب المتفرغ…». |
| 11 | 0:48 | My journey › wizard | year slider thumb (at 0.5) | drag {'to_fraction': [0.79, 0.3], 'seconds': 1.0} | fraction: [0.93, 0.3] | 1.5 s | Back to «2.0 سنة»; the box turns green again. |
| 12 | 0:50 | My journey › wizard | text box under «التزام شخصي (اختياري)» | click | text: مثال: لو فوّت 3 أيام متتالية | 0.5 s | The hint text is the find; scroll down a little first if the box is below the fold. |
| 13 | 0:51 | My journey › wizard | commitment box | type `أراجع ما حفظت قبل النوم` | focused:  | 1.5 s |  |
| 14 | 0:53.5 | My journey › wizard | button «ابدأ رحلتي» | click | text: ابدأ رحلتي | 2.0 s | The dashboard «أنت اليوم في اليوم 1» appears. |
| 15 | 0:56 | My journey › dashboard | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:07 | حدّد مدتك، والتطبيق يحسب وتيرتك | Pick your length; the app works out your pace | ጊዜዎን ይምረጡ፤ መተግበሪያው ፍጥነትዎን ያሰላል |
| 0:07–0:15 | «رحلتي» ← «ابدأ رحلتك» | My journey → Start Your Journey | ጉዞዬ → ጉዞዎን ይጀምሩ |
| 0:15–0:23 | من 0.5 إلى 10 سنوات ← 2.0 | 0.5 to 10 years → 2.0 | ከ0.5 እስከ 10 ዓመት → 2.0 |
| 0:23–0:30 | مبتدئ • متوسط • متقدم | Beginner • Intermediate • Advanced | ጀማሪ • መካከለኛ • ከፍተኛ |
| 0:30–0:38 | «الوتيرة المحسوبة: 0.83 صفحة/يوم» | “Calculated pace: 0.83 pages/day” | «የተሰላ ፍጥነት፦ 0.83 ገጽ/ቀን» |
| 0:38–0:47 | وتيرة عالية؟ تنبيه فقط، لا منع | Too fast? A warning, not a block | በጣም ፈጣን? ማስጠንቀቂያ ብቻ፣ ክልከላ የለም |
| 0:47–0:55 | «التزام شخصي» ← «ابدأ رحلتي» | Personal commitment → Start My Journey | የግል ቁርጠኝነት → ጉዞዬን ጀምር |
| 0:55–1:02 | غدًا: «لوحة رحلتي» | Tomorrow: the journey dashboard | ነገ፦ «የጉዞዬ ሰሌዳ» |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P11 (Medium): the plan's years could not be changed after «ابدأ رحلتي» — fixed in draft PR #25 («تعديل الخطة» on the dashboard).

## Windows vs Android

Same on both. On Windows the slider is dragged with the mouse; it runs right-to-left in Arabic.

## Changed from the syllabus after checking the code

- The slider starts at 3.0 years (code default), so it is dragged down to 2.0.
- After showing the orange warning at 0.5 years the slider goes back to 2.0 before «ابدأ رحلتي», so the next days use a normal 2-year plan.
- The certificates trophy in the app bar is left for HFZ-23.
- Friday check: draft PR #25 adds «تعديل الخطة» under the status on the dashboard; the wizard itself is unchanged by #14 and #25. Re-check the end frame once #25 merges.

Code: lib/screens/journey_screen.dart (_WizardView: _years = 3, Slider 0.5–10 divisions 19, _realisticDailyPagesMax, _isAmbitious, _create; keys journey_start_title, journey_start_subtitle, journey_years_question, years_label, journey_level_question, level_beginner/intermediate/advanced, calculated_pace_prefix, pages_per_day_label, ambitious_pace_warning, journey_commitment_label, journey_commitment_placeholder, journey_start_button); lib/services/app_feature_registry.dart (journey → feat_journey «رحلتي»); PR #25 diff of journey_screen.dart.
