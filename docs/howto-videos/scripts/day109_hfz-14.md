# Day 109 · HFZ-14 · المراحل والتقييم / Guided session: phases and reflection

Amharic title: የተመራ ክፍለ ጊዜ፦ ደረጃዎችና ግምገማ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** خمس مراحل واحدة بعد الأخرى، ثم سؤال واحد عن جلستك.
- **English:** Five phases one after another, then one question about your session.
- **Amharic (needs native check):** አምስት ደረጃዎች አንዱ ከሌላው በኋላ፣ ከዚያ ስለ ክፍለ ጊዜዎ አንድ ጥያቄ።

## Before recording

- Start on the guided session picker («جلسة اليوم» → «جلسة موجّهة بالوقت»), «30 د» selected.
- At least one memorized page, so the quiz phase has a question.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | خمس مراحل، واحدة بعد الأخرى، ثم سؤال واحد عن جلستك. | Five phases, one after another, then one question about your session. |
| 0:06–0:14 | اضغط «ابدأ الجلسة». في الأعلى «المرحلة 1 من 5»، ثم اسم المرحلة و«الوقت المقترح». | Click “Start the session”. At the top: “Step 1 of 5”, then the phase name and the suggested time. |
| 0:14–0:22 | تحتها وصف قصير، ونصيحة خضراء مثل: اقرأ ما راجعته سابقًا بصوت مسموع قبل أن تنتقل. | Below are a short description and a green tip, such as: read what you reviewed before aloud before moving on. |
| 0:22–0:30 | اضغط «افتح الشاشة»: تُفتح «المراجعة» نفسها. أنجز ما تستطيع، ثم ارجع. | Click “Open the screen”: the real Review opens. Do what you can, then go back. |
| 0:30–0:38 | اضغط «التالي». مرحلة «تكرار» بلا زر، فيها التعليمات فقط. و«السابق» يرجعك خطوة. | Click “Next”. The Repetition phase has no button, only its instruction. “Previous” goes back one step. |
| 0:38–0:46 | في المرحلة الأخيرة يصبح الزر «إنهاء الجلسة». اضغطه. | On the last phase the button becomes “Finish the session”. Click it. |
| 0:46–0:54 | «كيف كانت جلستك اليوم؟»: اختر «مناسبة»، واكتب ملاحظة إن شئت، ثم «إنهاء الجلسة». | “How was your session today?”: choose “Just right”, add a note if you like, then “Finish the session”. |
| 0:54–1:00 | تظهر: «أحسنت 🌱 أنجزت جلستك اليوم». اضغط «تم». غدًا: «ابدأ رحلتك». | You see: “Well done 🌱 you finished today's session”. Click “Done”. Tomorrow: Start your journey. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Guided session (picker) | (hold) | wait |  | 6.0 s |  |
| 2 | 0:07 | Guided session (picker) | button «ابدأ الجلسة» | click | text: ابدأ الجلسة | 1.5 s |  |
| 3 | 0:09 | Guided session › phase 1 | «المرحلة 1 من 5», phase name and time | hover | text: المرحلة 1 من 5 | 5.0 s |  |
| 4 | 0:15 | Guided session › phase 1 | green tip box 🌿 | hover | text: اقرأ ما راجعته سابقًا | 7.0 s |  |
| 5 | 0:23 | Guided session › phase 1 | button «افتح الشاشة» | click | text: افتح الشاشة | 1.5 s | Opens «المراجعة». |
| 6 | 0:25 | Review «المراجعة» | app bar title | wait_for | text: المراجعة | 2.5 s |  |
| 7 | 0:28 | Review | back arrow «رجوع» (top-right of the app bar) | click | name: رجوع (fallback [-28, 28] px from top-right) | 2.0 s |  |
| 8 | 0:31 | Guided session › phase 1 | button «التالي» | click | text: التالي | 1.5 s | Phase 2 «حفظ جديد». |
| 9 | 0:33 | Guided session › phase 2 | button «التالي» | click | text: التالي | 3.0 s | Phase 3 «تكرار»: no «افتح الشاشة» button. |
| 10 | 0:37 | Guided session › phase 3 | button «السابق» | hover | text: السابق | 1.5 s |  |
| 11 | 0:39 | Guided session › phase 3 | button «التالي» | click | text: التالي | 1.5 s | Phase 4 «تسميع». |
| 12 | 0:41 | Guided session › phase 4 | button «التالي» | click | text: التالي | 2.0 s | Phase 5 «فهم»; the button reads «إنهاء الجلسة». |
| 13 | 0:43.5 | Guided session › phase 5 | button «إنهاء الجلسة» | click | text: إنهاء الجلسة | 2.5 s |  |
| 14 | 0:47 | Guided session › reflection | chip «مناسبة» | click | text: مناسبة | 1.5 s |  |
| 15 | 0:49 | Guided session › reflection | note box «ملاحظة (اختياري)...» | type `ركّزت جيدًا اليوم` | text: ملاحظة (اختياري)... | 2.0 s |  |
| 16 | 0:52 | Guided session › reflection | button «إنهاء الجلسة» | click | text: إنهاء الجلسة | 3.0 s | Dialog «أحسنت 🌱 أنجزت جلستك اليوم». |
| 17 | 0:57 | Dialog | button «تم» | click | text: تم | 2.0 s | Screen closes back to «جلسة اليوم». |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | خمس مراحل ثم تقييم | Five phases, then a reflection | አምስት ደረጃዎች ከዚያ ግምገማ |
| 0:06–0:14 | «المرحلة 1 من 5» • الوقت المقترح | “Step 1 of 5” • suggested time | «ደረጃ 1 ከ5» • የተጠቆመ ጊዜ |
| 0:14–0:22 | وصف ونصيحة 🌿 | Description and a 🌿 tip | መግለጫና 🌿 ምክር |
| 0:22–0:30 | «افتح الشاشة» يفتح الشاشة الحقيقية | “Open the screen” opens the real screen | «ገጹን ክፈት» እውነተኛውን ገጽ ይከፍታል |
| 0:30–0:38 | «التالي» • «السابق» • «تكرار» بلا زر | “Next” • “Previous” • Repetition has no button | «ቀጣይ» • «ያለፈ» • ድግግሞሽ ቁልፍ የለውም |
| 0:38–0:46 | المرحلة الأخيرة: «إنهاء الجلسة» | Last phase: “Finish the session” | የመጨረሻ ደረጃ፦ «ክፍለ ጊዜውን ጨርስ» |
| 0:46–0:54 | سهلة • مناسبة • صعبة | Easy • Just right • Hard | ቀላል • ተስማሚ • ከባድ |
| 0:54–1:00 | «تم» • غدًا: «ابدأ رحلتك» | “Done” • Tomorrow: Start your journey | «ተከናውኗል» • ነገ፦ «ጉዞዎን ይጀምሩ» |

## Known bugs on this screen (FIX_PLAN.md)

- HFZ-P21 (Low): no phase timer, and «تكرار» has no tool though a repetition counter exists elsewhere.

## Windows vs Android

Same on both.

Code: lib/screens/guided_session_screen.dart (_openPhaseScreen: quick_review → ReviewScreen, new_memorization → QuranBrowseScreen, recitation_test → quiz, understanding; repetition none; gs_step, gs_suggested_time, gs_tip_quick_review, gs_open_screen, gs_next, gs_prev, gs_finish, gs_how_was, gs_easy/gs_moderate/gs_hard, gs_note_hint, gs_done_dialog, feedback_done).
