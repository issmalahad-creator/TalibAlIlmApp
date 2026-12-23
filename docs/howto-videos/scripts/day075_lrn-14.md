# Day 75 · LRN-14 · الروايات والموضوعات / Riwāyāt, topics and missing packs

Amharic title: ሪዋያዎች፣ ርዕሶችና ያልወረዱ ጥቅሎች (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** كيف تُكتب الآية في رواية ورش؟ التطبيق يريك ذلك بضغطة.
- **English:** How is the ayah written in the Warsh riwāya? The app shows you in one tap.
- **Amharic (needs native check):** አንቀጹ በወርሽ ሪዋያ እንዴት ይጻፋል? መተግበሪያው በአንድ ንክኪ ያሳይዎታል።

Sources:
- Al-Fātiḥa 1:2 in the Warsh riwāya is shown on screen, not recited (assets/quran/corpus/riwaya/4.json.gz, «مصحف ورش»).
- Topic «ربّ العالمين» from the Quranpedia topics index (assets/quran/corpus/topics.json.gz).

## Before recording

- Mushaf home on page 1 (Al-Fatiha): press Ctrl+G, type 1, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- Riwāya boxes start with «مصحف حفص — حفص · الأساسية», then other Ḥafṣ scripts, then «مصحف ورش — ورش» and others.
- On the full Windows build every content pack is bundled, so the «محتوى إضافي لهذه الآية — غير محمَّل على جهازك» row does not appear; the narration only mentions it.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | كيف تُكتب الآية في رواية ورش؟ التطبيق يريك ذلك بضغطة. | How is the ayah written in the Warsh riwāya? The app shows you in one tap. |
| 0:06–0:13 | افتح بطاقة الآية الثانية من الفاتحة، ثم «العلوم المرتبطة»، وانزل إلى الأسفل. | Open the card of the second ayah of Al-Fātiḥa, then “Related sciences”, and scroll down. |
| 0:13–0:21 | افتح «الروايات — نصّ الآية في كل قراءة». أولها «مصحف حفص» وبجانبه «الأساسية». | Open “Riwāyāt — the ayah in each reading”. First is the Ḥafṣ muṣḥaf, marked “primary”. |
| 0:21–0:29 | اضغط «مصحف ورش»: تظهر الآية كما تُكتب في هذه الرواية، بخط المصحف. | Tap the Warsh muṣḥaf: the ayah appears as it is written in that riwāya, in Mushaf script. |
| 0:29–0:37 | وتحتها «الموضوعات»: موضوعات هذه الآية في فهرس المعرفة، مثل «ربّ العالمين». | Below it, “Topics”: this ayah's topics in the knowledge index, like “Lord of the worlds”. |
| 0:37–0:45 | اضغط الموضوع: تُغلق البطاقة، وتنفتح صفحته بموضوعاتها الفرعية ومواضعها في القرآن. | Tap the topic: the card closes and its page opens, with its sub-topics and places in the Quran. |
| 0:45–0:51 | اضغط «رجوع» لتعود إلى المصحف. | Press Back to return to the Mushaf. |
| 0:51–0:58 | وإن كان جزء من هذه العلوم غير محمَّل على جهازك، يظهر هنا زر لتحميله مرة واحدة. | If part of these sciences isn't on your device, a button appears here to download it once. |
| 0:58–1:02 | وغدًا: «المصادر» وشريط أدوات البطاقة. | Tomorrow: “Sources” and the card's toolbar. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 1 | ayah-number mark ② | click | fraction: [0.24, 0.44] | 2.5 s |  |
| 3 | 0:09 | Ayah card | chip «العلوم المرتبطة» | click | text: العلوم المرتبطة | 1.5 s |  |
| 4 | 0:11 | Ayah card › «العلوم المرتبطة» | card body | scroll {'direction': 'down', 'clicks': 12} | fraction: [0.5, 0.74] | 2.0 s |  |
| 5 | 0:13 | Ayah card › «العلوم المرتبطة» | header «الروايات — نصّ الآية في كل قراءة» | click | text: الروايات — نصّ الآية | 2.0 s |  |
| 6 | 0:15.5 | Ayah card › «العلوم المرتبطة» | box «مصحف حفص — حفص · الأساسية» | hover | text: الأساسية | 5.5 s |  |
| 7 | 0:21 | Ayah card › «العلوم المرتبطة» | box «مصحف ورش — ورش» | click | text: مصحف ورش | 8.0 s | The ayah appears in the Warsh rasm with its verse marker. |
| 8 | 0:29 | Ayah card › «العلوم المرتبطة» | card body | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.74] | 1.0 s |  |
| 9 | 0:30.5 | Ayah card › «العلوم المرتبطة» | section «الموضوعات» (open) with chip «ربّ العالمين» | hover | text: ربّ العالمين | 6.5 s |  |
| 10 | 0:37 | Ayah card › «العلوم المرتبطة» | topic chip «ربّ العالمين» | click | text: ربّ العالمين | 2.0 s |  |
| 11 | 0:39.5 | Topic page «ربّ العالمين» | app-bar title | wait_for | text: ربّ العالمين | 5.5 s |  |
| 12 | 0:45 | Topic page | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 6.0 s |  |
| 13 | 0:51 | Mushaf, page 1 | (hold on the page) | wait |  | 11.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | الآية برواية ورش | The ayah in the Warsh riwāya | አንቀጹ በወርሽ ሪዋያ |
| 0:06–0:13 | «العلوم المرتبطة» ← انزل | “Related sciences” → scroll down | «ተዛማጅ ዕውቀቶች» → ወደ ታች |
| 0:13–0:21 | «مصحف حفص · الأساسية» | “Ḥafṣ muṣḥaf · primary” | «የሐፍስ ሙስሐፍ · ዋና» |
| 0:21–0:29 | «مصحف ورش» | “Warsh muṣḥaf” | «የወርሽ ሙስሐፍ» |
| 0:29–0:37 | «الموضوعات»: «ربّ العالمين» | “Topics”: “Lord of the worlds” | «ርዕሶች»፦ «የዓለማት ጌታ» |
| 0:37–0:45 | صفحة الموضوع | The topic's page | የርዕሱ ገጽ |
| 0:45–0:51 | «رجوع» | Back | «ተመለስ» |
| 0:51–0:58 | غير محمَّل؟ زر للتحميل | Not on device? A download button | በመሣሪያው የለም? የማውረጃ ቁልፍ |
| 0:58–1:02 | غدًا: المصادر والأدوات | Tomorrow: sources and toolbar | ነገ፦ ምንጮችና መሣሪያዎች |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P7 (Medium): this panel can stay on «···» for good if a corpus file fails to load.

## Windows vs Android

Same on both in the full build; only a lite phone build shows the «غير محمَّل على جهازك» row with a size button, ⏸ and ✕.

## Changed from the syllabus after checking the code

- The missing-pack row and its download sheet are only mentioned, not shown: on the full Windows build all four corpus packs are bundled (assets/quran/corpus/packs), so the row never appears. Show it in a lite-build video.
- In the panel, «الروايات» comes before «الموضوعات».
- Friday check: LRN-P7 (Medium) fix touches AyahCorpusPanel._load.

Code: lib/screens/quran_learning/corpus_panels.dart (_riwayatSection ql_riwayat_section, _RiwayaBox name — rawi · ql_sources_primary, riwayaText in AmiriQuran + marker; _topicsSection ql_topics open:true, ActionChip → onTopicTap; _missingSection pk_missing_section + PackStatusView; _packIds); knowledge_surface.dart onTopicTap → TopicIndexScreen(title: name); lib/widgets/packs/pack_ui.dart PackStatusView; assets/quran/corpus/riwaya_index.json.gz, topics.json.gz (1:2 → «ربّ العالمين»).
