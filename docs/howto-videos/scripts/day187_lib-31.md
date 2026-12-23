# Day 187 · LIB-31 · دفتر الفوائد وسجل التطبيق / PDF benefits notebook and practice log

Amharic title: የጥቅሞች ማስታወሻና የተግባር መዝገብ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** لكل كتاب دفتر: فوائد تكتبها، وسجلّ لما طبّقته منه.
- **English:** Every book has a notebook: benefits you write, and a log of what you practised from it.
- **Amharic (needs native check):** ለእያንዳንዱ መጽሐፍ ደብተር አለ፦ የሚጽፏቸው ጥቅሞችና የተገበሩት መዝገብ።

## Before recording

- Windows, 540×960. PDF viewer open on «متن العقيدة الواسطية», page 5 (so the note carries «صفحة 5»). Its notebook is empty.
- The note box's position is a dry-run estimate (sheet at 85 % height); check the fraction before the take.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | لكل كتاب دفتر: فوائد تكتبها، وسجلّ لما طبّقته منه. | Every book has a notebook: benefits you write, and a log of what you practised from it. |
| 0:06–0:13 | اضغط أيقونة الكتاب في الأعلى: «دفتر الفوائد وسجل التطبيق». | Press the book icon at the top: Benefits notebook and practice log. |
| 0:13–0:21 | تحت «دفتر الفوائد» أسئلة جاهزة. اضغط سؤالًا فيُكتب في المربع. | Under Benefits notebook are ready questions. Press one and it is written into the box. |
| 0:21–0:30 | اكتب فائدتك، ثم «حفظ الملاحظة»: يصبح الزر «تم حفظ ملاحظتك». | Write your benefit, then Save Note: the button turns into Your note is saved. |
| 0:30–0:37 | وتظهر بطاقتها تحت «ملاحظاتك» ومعها رقم الصفحة. | Its card appears under Your notes with the page number. |
| 0:37–0:46 | وفي «سجل التطبيق» اختر سؤالًا أو اكتب ما طبّقته، ثم «حفظ التطبيق». | In Practice log pick a question or write what you practised, then Save practice. |
| 0:46–0:54 | على كل بطاقة: القلم للتعديل، والسلة للمسح بعد التأكيد. | On every card: the pencil to edit, and the bin to delete after a confirmation. |
| 0:54–1:00 | غدًا: «المكتبة الصوتية». | Tomorrow: the audio library. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | PDF viewer «متن العقيدة الواسطية» p.5 | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | PDF viewer | book icon «دفتر الفوائد وسجل التطبيق» | click | name: دفتر الفوائد وسجل التطبيق (fallback [-404, 28] px from top-right) | 6.0 s | A tall sheet: «دفتر الفوائد», its hint, four question chips, the note box. |
| 3 | 0:13.5 | Notebook sheet | chip «ما الفكرة التي لفتت انتباهك في هذه الصفحات؟» | click | text: ما الفكرة التي لفتت انتباهك | 3.0 s | Click the chip (the first match); the question appears in the box. |
| 4 | 0:17 | Notebook sheet | note box (below the chips) | click | fraction: [0.5, 0.45] | 0.3 s |  |
| 5 | 0:17.5 | Notebook sheet | note box: cursor to the end | key `Ctrl+End` | focused:  | 0.3 s |  |
| 6 | 0:18 | Notebook sheet | note box | type `أراجع هذه الصفحات مع شيخي هذا الأسبوع.` | focused:  | 3.0 s |  |
| 7 | 0:22 | Notebook sheet | button «حفظ الملاحظة» | click | text: حفظ الملاحظة | 3.5 s | The button shows «تم حفظ ملاحظتك». |
| 8 | 0:30 | Notebook sheet | the new card under «ملاحظاتك», tag «صفحة 5» | hover | text: أراجع هذه الصفحات | 6.0 s |  |
| 9 | 0:37 | Notebook sheet | scroll to «سجل التطبيق» | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 2.0 s |  |
| 10 | 0:40 | Notebook sheet | chip «خُلق تريد أن تبدأ بتطبيقه غدًا» | click | text: خُلق تريد أن تبدأ بتطبيقه غدًا | 2.0 s |  |
| 11 | 0:43 | Notebook sheet | button «حفظ التطبيق» | click | text: حفظ التطبيق | 3.0 s | The button shows «تم حفظ سجل التطبيق»; a card appears under «سجلّك». |
| 12 | 0:46.5 | Notebook sheet | scroll down to the «سجلّك» card | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 2.0 s |  |
| 13 | 0:49 | Notebook sheet | pencil and bin at the end of the card | hover | text: خُلق تريد أن تبدأ بتطبيقه غدًا | 5.0 s | The two small icons have no tooltip; the hover only frames the card. |
| 14 | 0:54 | Notebook sheet | (hold) | wait |  | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | دفتر لكل كتاب | A notebook for every book | ለእያንዳንዱ መጽሐፍ ደብተር |
| 0:06–0:13 | «دفتر الفوائد وسجل التطبيق» | Benefits notebook & practice log | የጥቅሞች ማስታወሻና የተግባር መዝገብ |
| 0:13–0:21 | اضغط سؤالًا جاهزًا | Press a ready question | ዝግጁ ጥያቄ ይጫኑ |
| 0:21–0:30 | «حفظ الملاحظة» ← «تم حفظ ملاحظتك» | Save Note → Your note is saved | «ማስታወሻ አስቀምጥ» → «ተቀምጧል» |
| 0:30–0:37 | «ملاحظاتك» مع «صفحة 5» | Your notes with “Page 5” | «ማስታወሻዎችህ» ከ«ገጽ 5» ጋር |
| 0:37–0:46 | «سجل التطبيق» ← «حفظ التطبيق» | Practice log → Save practice | «የተግባር መዝገብ» → «ተግባሩን አስቀምጥ» |
| 0:46–0:54 | القلم تعديل • السلة مسح | Pencil edit • bin delete | እርሳስ ማረም • ቆሻሻ መጣያ መሰረዝ |
| 0:54–1:00 | غدًا: المكتبة الصوتية | Tomorrow: audio library | ነገ፦ የድምፅ ቤተ መጻሕፍት |

## Known bugs on this screen (FIX_PLAN.md)

- LIB-P15 (Low): the delete dialog labels cancel «تراجع»; the practice hint repeats the first chip.
- LIB-P10 (Low): «دفتر الفوائد» here is a different notebook from the heritage library's «دفتر الفوائد».

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The practice entry is saved from a chip without typing, to keep the take short; the narration says you can write instead.
- Edit and delete are pointed at, not pressed: the icons have no tooltip and the delete dialog's cancel is labelled «تراجع» (LIB-P15).

Code: lib/screens/book_viewer_screen.dart:21-23 (prompt keys), :88-100 (_openNotebook), :203-210 (_saveReflection), :233-246 (_deleteReflection), :295-406 (sheet build), :409-450 (_EntryCard).
