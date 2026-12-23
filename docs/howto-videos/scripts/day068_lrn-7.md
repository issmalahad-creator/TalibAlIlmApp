# Day 68 · LRN-7 · الإعراب التفاعلي / Interactive iʿrāb (hand-checked ayah)

Amharic title: መስተጋባራዊ ኢዕራብ (በእጅ የተፈተሸ አንቀጽ) (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** انظر إلى الآية كلها: كل كلمة بوظيفتها، وكيف ترتبط الكلمات ببعضها.
- **English:** See the whole ayah: every word with its role, and how the words connect.
- **Amharic (needs native check):** ሙሉውን አንቀጽ ይመልከቱ፦ እያንዳንዱ ቃል ከሚናው ጋር፣ ቃላቱም እንዴት እንደሚገናኙ።

Sources:
- Al-Fātiḥa 1:2 — the ayah is shown on screen and played by the app (reciter Husary_Muallim_128kbps); the narration names the words «ٱلۡحَمۡدُ», «رَبِّ», «ٱلۡعَٰلَمِينَ» only.
- Roles and relations are the app's hand-checked data (assets/quran_learning/prototype.json, nahw:1:2:1-4, source src:irab-classical).

## Before recording

- Mushaf home on page 1 (Al-Fatiha): press Ctrl+G, type 1, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- Internet on: the ayah audio downloads the first time, then plays from the cache. Volume up for «استماع».

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | انظر إلى الآية كلها: كل كلمة بوظيفتها، وكيف ترتبط الكلمات ببعضها. | See the whole ayah: every word with its role, and how the words connect. |
| 0:06–0:13 | من بطاقة «الحمد» اضغط «الإعراب التفاعلي». في الأعلى الآية، وتحتها كلماتها. | From the “al-ḥamdu” card, tap “Interactive iʿrāb”. The ayah is at the top, its words below. |
| 0:13–0:20 | تحت كل كلمة وظيفتها بخط صغير: مبتدأ، خبر، نعت، مضاف إليه. | Under each word, its role in small type: subject, predicate, adjective, genitive. |
| 0:20–0:28 | اضغط «ربّ»: تتغيّر البطاقة إلى «الوظيفة النحوية» و«العلامة الإعرابية» و«لماذا أُعربت هكذا؟». | Tap “rabb”: the card changes to “Grammatical role”, “Case sign” and “Why is it parsed this way?”. |
| 0:28–0:36 | في الشريط الأخضر «أثر العلامة في النطق». اضغط «استماع» لتسمع الآية بصوت الحصري. | The green strip shows the sign's effect on pronunciation. Tap “Listen” to hear the ayah by al-Ḥuṣarī. |
| 0:36–0:44 | وتحت «علاقتها بما حولها» اضغط علاقة، مثل «مضاف إلى العالمين»، فتُضاء الكلمة المرتبطة. | Under the relations, tap one, like “annexed to al-ʿālamīn”, and the linked word lights up. |
| 0:44–0:51 | وزر السمّاعة في أعلى الشاشة يشغّل الآية أو يوقفها. | The speaker button at the top plays or stops the ayah. |
| 0:51–0:59 | و«أضف إلى دفتري» يفتح نافذة ملاحظة على هذه الكلمة. اضغط «إلغاء» إن لم تُرد. | “Add to my notebook” opens a note sheet for this word. Tap “Cancel” if you don't want one. |
| 0:59–1:04 | وغدًا: إعراب أي آية أخرى. | Tomorrow: iʿrāb for any other ayah. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 1 | word «ٱلۡحَمۡدُ» | click | fraction: [0.66, 0.44] | 2.0 s |  |
| 3 | 0:08.5 | Word card | «الإعراب التفاعلي» | click | text: الإعراب التفاعلي | 1.5 s |  |
| 4 | 0:10.5 | «إعراب الآية — الفاتحة 2» | app-bar title | wait_for | text: إعراب الآية — الفاتحة 2 | 2.5 s |  |
| 5 | 0:13 | iʿrāb screen | word chips with roles «مبتدأ» «خبر (شبه جملة)» «نعت / بدل» «مضاف إليه» | hover | text: نعت / بدل | 7.0 s |  |
| 6 | 0:20 | iʿrāb screen | chip «رَبِّ» (role «نعت / بدل») | click | text: نعت / بدل | 2.0 s |  |
| 7 | 0:22.5 | iʿrāb screen | card row «الوظيفة النحوية: نعت / بدل», «العلامة الإعرابية: الكسرة» | hover | text: الوظيفة النحوية | 5.5 s |  |
| 8 | 0:28 | iʿrāb screen | green strip «أثر العلامة في النطق: الكسرة — …» | hover | text: أثر العلامة في النطق | 3.0 s |  |
| 9 | 0:31.5 | iʿrāb screen | «استماع» in the green strip | click | text: استماع | 4.5 s | The ayah plays (Husary). Let it run under the next lines. |
| 10 | 0:36 | iʿrāb screen | relation chip «مضاف إلى «العالمين»» | click | text: مضاف إلى «العالمين» | 8.0 s | «ٱلۡعَٰلَمِينَ» chip gets a green outline. |
| 11 | 0:44 | iʿrāb screen | app-bar speaker «الاستماع للآية» (shows ⏹ while playing) | click | name: الاستماع للآية | 2.5 s | Stops the audio if it is still playing; otherwise it starts it — then click once more to stop. |
| 12 | 0:47 | iʿrāb screen | page | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 4.0 s |  |
| 13 | 0:51 | iʿrāb screen | «أضف إلى دفتري» (outlined, under the card) | click | text: أضف إلى دفتري | 3.5 s |  |
| 14 | 0:55 | «دفتر الآية» add sheet | «إلغاء» | click | text: إلغاء | 1.5 s |  |
| 15 | 0:57 | «دفتر الآية» | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 7.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | كل كلمة ووظيفتها | Every word and its role | እያንዳንዱ ቃልና ሚናው |
| 0:06–0:13 | «الإعراب التفاعلي» | “Interactive iʿrāb” | «መስተጋባራዊ ኢዕራብ» |
| 0:13–0:20 | مبتدأ • خبر • نعت • مضاف إليه | Subject • predicate • adjective • genitive | ባለቤት • ተሳቢ • ቅጽል • ተጨማሪ |
| 0:20–0:28 | اضغط «ربّ»: لماذا أُعربت هكذا؟ | Tap “rabb”: why this iʿrāb? | «ረብ»ን ይንኩ፦ ለምን እንዲህ? |
| 0:28–0:36 | «أثر العلامة في النطق» ← «استماع» | Effect on pronunciation → “Listen” | በአነባበብ ላይ ያለው ተጽዕኖ → «አዳምጥ» |
| 0:36–0:44 | اضغط علاقة: تُضاء الكلمة | Tap a relation: the word lights up | ግንኙነት ይንኩ፦ ቃሉ ይበራል |
| 0:44–0:51 | 🔊 تشغيل وإيقاف | 🔊 Play and stop | 🔊 ማጫወትና ማቆም |
| 0:51–0:59 | «أضف إلى دفتري» ← «إلغاء» | “Add to my notebook” → “Cancel” | «ወደ ማስታወሻዬ አክል» → «ሰርዝ» |
| 0:59–1:04 | غدًا: إعراب أي آية | Tomorrow: any ayah's iʿrāb | ነገ፦ የማንኛውም አንቀጽ ኢዕራብ |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P6 (Medium): the card can crash on a relation with no target word (not in Al-Fātiḥa today, but a risk as the data grows).

## Windows vs Android

Same on both; the first «استماع» needs internet to fetch the ayah, then it plays offline. If the fetch fails, nothing plays and nothing is shown.

## Changed from the syllabus after checking the code

- «أضف إلى دفتري» opens the «دفتر الآية» page with its add sheet on top (not a sheet over the iʿrāb screen); cancel, then Back.
- The «تعلّم هذا» button also shows on this card when the word has a lesson (it does for «رَبِّ»); the video doesn't press it.
- Friday check: LRN-P6 (Medium) fix touches _IrabCard relations; re-check the relation chips still light the word.

Code: lib/screens/quran_learning/irab_view_screen.dart (title ql_irab_title — surah ayah; IconButton tooltip listen_ayah_action volume_up/stop; _WordChip surface + role_ar; _IrabCard ql_role, ql_sign, ql_why, ql_pron_effect … ql_pron_hint + ql_listen, ql_relations ActionChips → _onRelationTap highlight, ql_learn_this, ql_add_to_notebook → AyahNotebookScreen(openAdd)); _playAyah Husary_Muallim_128kbps via QuranAudioDownloadService; prototype.json nahw:1:2:3 relations.
