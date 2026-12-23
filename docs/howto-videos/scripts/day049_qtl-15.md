# Day 49 · QTL-15 · إدارة المحمَّل / See and delete downloaded audio

Amharic title: የወረዱ ድምፆችን ማየትና መሰረዝ (needs native check)

Length: about 58 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** التلاوات المحمّلة تأخذ مساحة. هنا تراها وتحذف ما لا تحتاجه.
- **English:** Downloaded recitations take space. Here you see them and delete what you don't need.
- **Amharic (needs native check):** የወረዱ ቅራኣቶች ቦታ ይይዛሉ። እዚህ ያያቸዋል፣ የማያስፈልገውንም ይሰርዛሉ።

## Before recording

- Start on «تحميل التلاوات» (☰ → «تحميل التلاوات») with «محمود خليل الحصري» selected: al-Fatiha complete and al-Baqara partial from day 48.
- «سعود الشريم» has nothing downloaded on this PC (delete his rows first if any).
- The video deletes al-Baqara for al-Husary; al-Fatiha stays.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | التلاوات المحمّلة تأخذ مساحة. هنا تراها وتحذف ما لا تحتاجه. | Downloaded recitations take space. Here you see them and delete what you don't need. |
| 0:06–0:13 | في «تحميل التلاوات» انزل إلى «المحمَّل لهذا القارئ»، وبجانبه «المجموع» بالميغابايت. | In “Download recitations”, scroll to “Downloaded for this reciter”, with the “Total” in megabytes beside it. |
| 0:13–0:21 | لكل سورة سطر: علامة للمكتملة أو سهم للناقصة، ثم عدد آياتها المحمّلة وحجمها. | Each surah has a row: a mark if complete or an arrow if partial, then its downloaded ayat and size. |
| 0:21–0:28 | هنا الفاتحة كاملة، والبقرة ناقصة لأننا أوقفنا تحميلها في الدرس السابق. | Here al-Fatiha is complete and al-Baqara partial, because we stopped it in the last video. |
| 0:28–0:35 | غيّر «القارئ» فتتبدّل القائمة، أو تقرأ: «لا شيء محمَّل لهذا القارئ بعد.» | Change the “Reciter” and the list switches, or reads: “Nothing downloaded for this reciter yet.” |
| 0:35–0:42 | ارجع إلى الحصري، واضغط سلة المهملات بجانب البقرة. | Go back to al-Husary and press the bin beside al-Baqara. |
| 0:42–0:50 | انتبه: الحذف فوري بلا سؤال، وينقص «المجموع» مباشرة. | Careful: it deletes at once with no question, and the “Total” drops straight away. |
| 0:50–0:58 | غدًا: إحصاءات المصحف، واختر ما تعدّه. | Tomorrow: Mushaf statistics, and choosing what to count. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Downloads «تحميل التلاوات» (الحصري) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Downloads | page | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 2.0 s |  |
| 3 | 0:08 | Downloads | header «المحمَّل لهذا القارئ» and «المجموع: … MB» | hover | text: المجموع | 5.0 s |  |
| 4 | 0:13 | Downloads | row «1. الفاتحة» «7 من 7 آية · …» | hover | text: 7 من 7 آية | 8.0 s |  |
| 5 | 0:21 | Downloads | row «2. البقرة» «d من 286 آية · …» | hover | text: من 286 آية | 7.0 s |  |
| 6 | 0:28 | Downloads | page | scroll {'direction': 'up', 'clicks': 5} | fraction: [0.5, 0.5] | 1.0 s |  |
| 7 | 0:29 | Downloads | reciter dropdown «محمود خليل الحصري» | click | text: محمود خليل الحصري | 1.5 s |  |
| 8 | 0:31 | Reciter list | item «سعود الشريم» | click | text: سعود الشريم | 1.5 s |  |
| 9 | 0:33 | Downloads | line «لا شيء محمَّل لهذا القارئ بعد.» | hover | text: لا شيء محمَّل | 2.0 s | Scroll down 2 clicks first if it is below the fold. |
| 10 | 0:35 | Downloads | reciter dropdown «سعود الشريم» | click | text: سعود الشريم | 1.5 s |  |
| 11 | 0:37 | Reciter list | item «محمود خليل الحصري» | click | text: محمود خليل الحصري | 1.5 s |  |
| 12 | 0:39 | Downloads | page | scroll {'direction': 'down', 'clicks': 5} | fraction: [0.5, 0.6] | 1.5 s |  |
| 13 | 0:42 | Downloads | 🗑 «حذف» on the «2. البقرة» row (left end) | click | fraction: [0.06, 0.8] | 3.0 s | The first «حذف» by name is al-Fatiha's, so click al-Baqara's by position from the dry run. |
| 14 | 0:45 | Downloads | «المجموع» (smaller) and the al-Fatiha row only | hover | text: المجموع | 13.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ما حمّلته ومساحته | What you downloaded, and its size | ያወረዱትና መጠኑ |
| 0:06–0:13 | «المحمَّل لهذا القارئ» • «المجموع» | “Downloaded for this reciter” • “Total” | «ለዚህ ቃሪእ የወረደ» • «ድምር» |
| 0:13–0:21 | ✓ مكتملة • ⤓ ناقصة | ✓ complete • ⤓ partial | ✓ ሙሉ • ⤓ ያልተሟላ |
| 0:21–0:28 | الفاتحة كاملة • البقرة ناقصة | al-Fatiha complete • al-Baqara partial | አል-ፋቲሓ ሙሉ • አል-በቀራ ያልተሟላ |
| 0:28–0:35 | «لا شيء محمَّل لهذا القارئ بعد.» | “Nothing downloaded for this reciter yet.” | «ለዚህ ቃሪእ እስካሁን ምንም አልወረደም።» |
| 0:35–0:42 | 🗑 «حذف» بجانب البقرة | 🗑 “Delete” beside al-Baqara | 🗑 «ሰርዝ» ከአል-በቀራ አጠገብ |
| 0:42–0:50 | الحذف فوري بلا سؤال | Deletes at once, no question | ያለ ጥያቄ ወዲያው ይሰርዛል |
| 0:50–0:58 | غدًا: إحصاءات المصحف | Tomorrow: Mushaf statistics | ነገ፦ የሙስሐፍ ስታቲስቲክስ |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P17 (Medium): deleting a downloaded surah has no confirmation; reciter names are Arabic only. The narration warns about it.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- Rows read «n. name» with «d من n آية · size»; the leading icon is offline_pin (complete) or downloading (partial).
- Friday check: QTL-P17 is a Medium item; if a confirm is added, insert its button before 45 s.

Code: lib/screens/recitation_downloads_screen.dart (_deleteSurah :128-131, _size :133-141, list header rdl_downloaded_title / rdl_total :223-228, rdl_none :231-235, rows + tooltip rdl_delete :236-255).
