# Day 22 · RDR-13 · قائمة الضغط المطوّل (٢) / Long-press menu: listen and notebook

Amharic title: በረጅሙ ሲጫኑ የሚወጣ ምናሌ (፪) (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** من قائمة الآية تستطيع أن تستمع من أي آية، وأن تكتب عنها.
- **English:** From the ayah menu you can listen from any ayah, and write about it.
- **Amharic (needs native check):** ከአንቀጹ ምናሌ ከማንኛውም አንቀጽ ጀምሮ ማዳመጥና ስለሱ መጻፍ ይችላሉ።

## Before recording

- Mushaf home in Arabic on page 2 (al-Baqarah 1–5), bars showing, listen bar closed, internet on (recitation downloads per ayah).
- Reciter set to «مشاري العفاسي» and repeat «×1» (keys flutter.quran_reading_reciter and flutter.mushaf_repeat_ayah in %APPDATA%\com.sunnahinstitute\talib_alilm_app\shared_preferences.json).
- Dry run: note a word of al-Baqarah 2 (AYAH2_WORD) and one of al-Baqarah 4 (AYAH4_WORD).
- After recording: set the reciter back to «مشاري العفاسي» (the pick is remembered) and delete the note added to al-Baqarah 2 in «دفتر الآية».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | من قائمة الآية تستطيع أن تستمع من أي آية، وأن تكتب عنها. | From the ayah menu you can listen from any ayah, and write about it. |
| 0:06–0:15 | اضغط مطوّلًا على آية، ثم «الاستماع للآية»: يفتح شريط الاستماع وتبدأ التلاوة منها. | Press and hold an ayah, then “Listen to Ayah”: the listen bar opens and recitation starts from it. |
| 0:15–0:22 | والآية التي تُتلى الآن تتلوّن، ثم تتابع التلاوة الآيات بعدها. | The ayah being recited lights up, then the recitation carries on with the next ayat. |
| 0:22–0:31 | اضغط مطوّلًا على آية أخرى واختر «استمع بقارئ آخر»: تظهر قائمة القرّاء وعلامة صح عند قارئك. | Press and hold another ayah and choose “Listen with another reciter”: the reciters list shows a tick on yours. |
| 0:31–0:38 | اختر قارئًا، فتبدأ التلاوة من تلك الآية بصوته. | Pick a reciter and the recitation starts from that ayah in his voice. |
| 0:38–0:47 | ومن القائمة اختر «أضف إلى دفتري»: يفتح «دفتر الآية» جاهزًا لكتابة فائدة. | From the menu choose “Add to my notebook”: the “Ayah notebook” opens, ready for a note. |
| 0:47–0:54 | اكتب ما تعلّمته واضغط «حفظ». | Write what you learned and tap “Save”. |
| 0:54–1:00 | غدًا: شريط الاستماع بالتفصيل. | Tomorrow: the listening bar in detail. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 2 | (hold) | wait |  | 4.0 s |  |
| 2 | 0:04 | Mushaf (home), page 2 | a word of al-Baqarah 2 | long_press 0.8 | fraction: [0.6, 0.38] | 2.0 s |  |
| 3 | 0:07 | Ayah menu | row «الاستماع للآية» | click | text: الاستماع للآية | 8.0 s | Listen bar opens; «جارٍ تحميل التلاوة…» briefly, then al-Baqarah 2 is recited and lit. |
| 4 | 0:15 | Mushaf + listen bar | reciter name «مشاري العفاسي» in the bar | hover | text: مشاري العفاسي | 7.0 s | Let it run on into ayah 3. |
| 5 | 0:22 | Mushaf + listen bar | a word of al-Baqarah 4 | long_press 0.8 | fraction: [0.55, 0.62] | 2.0 s |  |
| 6 | 0:24 | Ayah menu | row «استمع بقارئ آخر» | click | text: استمع بقارئ آخر | 2.5 s | The reciter list opens; the current one has a ✓. |
| 7 | 0:27 | Reciter list | ✓ on «مشاري العفاسي» | hover | fraction: [0.12, 0.62] | 4.0 s | Point at the tick of the first row (set the fraction in the dry run). |
| 8 | 0:31 | Reciter list | «محمود خليل الحصري» | click | text: محمود خليل الحصري | 7.0 s | Recitation starts again from al-Baqarah 4 with al-Ḥuṣarī. |
| 9 | 0:38 | Mushaf + listen bar | ✕ at the left end of the bar | click | offset_from_bottom_left_px: [30, -30] | 1.0 s | Stop the audio before the notebook. |
| 10 | 0:39 | Mushaf (home), page 2 | a word of al-Baqarah 2 | long_press 0.8 | fraction: [0.6, 0.38] | 1.5 s |  |
| 11 | 0:41 | Ayah menu | row «أضف إلى دفتري» | click | text: أضف إلى دفتري | 3.0 s | «دفتر الآية» opens with the add sheet already up. |
| 12 | 0:44 | Ayah notebook › add sheet | text box «اكتب هنا ما تعلّمته عن هذه الآية...» | click | text: اكتب هنا ما تعلّمته | 3.0 s |  |
| 13 | 0:47 | Ayah notebook › add sheet | text box | type `أراجع هذه الآية مع ورد الغد.` | focused:  | 3.0 s |  |
| 14 | 0:51 | Ayah notebook › add sheet | «حفظ» | click | text: حفظ | 3.0 s | Message «أُضيف إلى دفتر الآية»; the entry shows in the list. |
| 15 | 0:54 | Ayah notebook | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 6.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | استمع واكتب من قائمة الآية | Listen and write from the ayah menu | ከአንቀጹ ምናሌ ያዳምጡ እና ይጻፉ |
| 0:06–0:15 | «الاستماع للآية» ← تبدأ التلاوة منها | “Listen to Ayah” → recitation starts here | «አንቀጹን አዳምጥ» → ቂርኣቱ ከዚህ ይጀምራል |
| 0:15–0:22 | الآية المتلوّة تتلوّن | The recited ayah lights up | የሚቀራው አንቀጽ ይደምቃል |
| 0:22–0:31 | «استمع بقارئ آخر» ← قائمة القرّاء | “Another reciter” → the reciters list | «በሌላ ቃሪእ አዳምጥ» → የቃሪኦች ዝርዝር |
| 0:31–0:38 | اختر قارئًا ← يبدأ من الآية | Pick a reciter → starts at the ayah | ቃሪእ ይምረጡ → ከአንቀጹ ይጀምራል |
| 0:38–0:47 | «أضف إلى دفتري» ← «دفتر الآية» | “Add to my notebook” → “Ayah notebook” | «ወደ ማስታወሻዬ ጨምር» → «የአንቀጽ ማስታወሻ» |
| 0:47–0:54 | اكتب ← «حفظ» | Write → “Save” | ይጻፉ → «አስቀምጥ» |
| 0:54–1:00 | غدًا: شريط الاستماع | Tomorrow: the listening bar | ነገ፦ የማዳመጫ አሞሌ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P1 (High): the Warsh reciter had no audio — fixed in PR #19 (merged); it is now «إبراهيم الدوسري — رواية ورش (تختلف عن نص المصحف)». Don't pick it here: its text differs from this Mushaf.
- RDR-P14 (Low): the reciter list opens bright in night mode.
- RDR-P15 (Low): reciter names are Arabic only in every UI language.

## Windows vs Android

Same on both; on Windows hold the left mouse button for the menu.

## Changed from the syllabus after checking the code

- «أضف إلى دفتري» opens «دفتر الآية» with its add sheet already open (openAdd: true); its text box hint is «اكتب هنا ما تعلّمته عن هذه الآية...», saved with «حفظ».
- Choosing a reciter stops the current recitation and restarts from the pressed ayah; the choice is remembered.
- Deleting a notebook entry now shows «حُذف المدخل» with «تراجع» (PR #16, merged) — useful for the reset.

Code: lib/screens/mushaf_semantic_reader_screen.dart (_onAyahLongPress cases listen / reciter / notebook, _listenFrom, _pickReciter (✓ on _reciterId), _openAyahNotebook openAdd); lib/services/quran_audio/everyayah_provider.dart (reciter names); lib/screens/ayah_notebook_screen.dart (ayah_notebook_title, ayah_entry_body_hint, save_action, ayah_entry_saved_toast, entry_deleted_undo).
