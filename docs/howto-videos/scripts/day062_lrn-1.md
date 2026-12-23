# Day 62 · LRN-1 · بطاقة الكلمة / Tap a word: the Word card

Amharic title: ቃል ይንኩ፦ የቃሉ ካርድ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اضغط أي كلمة في المصحف، فتنفتح بطاقة فيها كل ما يعرفه التطبيق عنها.
- **English:** Tap any word in the Mushaf and a card opens with everything the app knows about it.
- **Amharic (needs native check):** በሙስሐፉ ውስጥ ማንኛውንም ቃል ይንኩ፤ መተግበሪያው ስለ ቃሉ የሚያውቀውን ሁሉ የያዘ ካርድ ይከፈታል።

Sources:
- Al-Fātiḥa 1:2, word 1 «ٱلۡحَمۡدُ» — named and tapped, not recited (text as in assets/mushaf/mushaf_layout.json.gz, page 1).

## Before recording

- Mushaf home on page 1 (Al-Fatiha): press Ctrl+G, type 1, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- Restart the app just before recording: the card remembers the last tab used in a session, and this video needs it to open on «المعنى».
- No word selected and no card open at the start.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اضغط أي كلمة في المصحف، فتنفتح لك بطاقة فيها كل ما يعرفه التطبيق عنها. | Tap any word in the Mushaf and a card opens with everything the app knows about it. |
| 0:06–0:13 | اضغط كلمة «الحمد» في الفاتحة. ترتفع بطاقة بحافة ذهبية، والصفحة ظاهرة خلفها. | Tap the word “al-ḥamdu” in Al-Fātiḥa. A gold-edged card rises, with the page still visible behind it. |
| 0:13–0:21 | في أعلاها الكلمة بخط المصحف، وتحتها اسم السورة ورقم الآية وترتيب الكلمة فيها. | At its top is the word in Mushaf script, then the surah, the ayah number and the word's place in it. |
| 0:21–0:30 | ثم أربعة أزرار: «المعنى» و«الصرف» و«النحو والإعراب» و«القراءات». أول مرة تفتح على «المعنى». | Then four buttons: “Meaning”, “Morphology”, “Grammar & iʿrāb” and “Qirāʾāt”. The first time, it opens on “Meaning”. |
| 0:30–0:38 | اضغط أي زر لتنتقل بين العلوم، دون أن تغادر الصفحة. | Tap any button to move between the sciences without leaving the page. |
| 0:38–0:46 | على الهاتف اسحب البطاقة إلى الأعلى لتكبر. وعلى الحاسوب حرّك عجلة الفأرة داخلها. | On the phone, drag the card up to enlarge it. On the computer, use the mouse wheel inside it. |
| 0:46–0:54 | لإغلاقها اضغط على الصفحة فوقها، فتُغلق ويزول تظليل الكلمة. | To close it, click the page above it: it closes and the word is no longer highlighted. |
| 0:54–1:00 | وغدًا: تبويب «المعنى» والجذر. | Tomorrow: the Meaning tab and the root. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 1 | word «ٱلۡحَمۡدُ» (ayah 2, first word) | click | fraction: [0.66, 0.44] | 1.0 s |  |
| 3 | 0:07.5 | Word card | header «الفاتحة 2 · ترتيب الكلمة في الآية 1» | wait_for | text: ترتيب الكلمة في الآية | 5.0 s |  |
| 4 | 0:13 | Word card | header line under the word | hover | text: ترتيب الكلمة في الآية | 7.5 s |  |
| 5 | 0:21 | Word card | chip «المعنى» (selected) | hover | text: المعنى | 4.0 s |  |
| 6 | 0:25 | Word card | chip «القراءات» | hover | text: القراءات | 4.5 s |  |
| 7 | 0:30 | Word card | chip «الصرف» | click | text: الصرف | 4.0 s |  |
| 8 | 0:34 | Word card | chip «المعنى» | click | text: المعنى | 3.5 s |  |
| 9 | 0:38 | Word card | card body | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.74] | 4.0 s | If the wheel grows the card, good; if it only scrolls the text, that is what the narration says. |
| 10 | 0:42 | Word card | card body | scroll {'direction': 'up', 'clicks': 3} | fraction: [0.5, 0.74] | 3.5 s |  |
| 11 | 0:46 | Word card | page area above the card | click | fraction: [0.5, 0.14] | 1.5 s | Card closes; «ٱلۡحَمۡدُ» is no longer highlighted. |
| 12 | 0:48 | Mushaf, page 1 | (hold on the page) | wait |  | 11.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اضغط كلمة: بطاقة كاملة عنها | Tap a word: a full card about it | ቃል ይንኩ፦ ስለሱ ሙሉ ካርድ |
| 0:06–0:13 | اضغط «الحمد» | Tap “al-ḥamdu” | «አል-ሐምዱ»ን ይንኩ |
| 0:13–0:21 | «الفاتحة 2 · ترتيب الكلمة في الآية 1» | “Al-Fātiḥa 2 · word 1 in the ayah” | «አል-ፋቲሓ 2 · በአንቀጹ የቃሉ ቅደም ተከተል 1» |
| 0:21–0:30 | المعنى • الصرف • النحو • القراءات | Meaning • Morphology • Grammar • Qirāʾāt | ትርጉም • ሰርፍ • ሰዋሰው • ቅርኣኣት |
| 0:30–0:38 | تنقّل دون مغادرة الصفحة | Switch without leaving the page | ገጹን ሳይለቁ ይቀያይሩ |
| 0:38–0:46 | الهاتف: اسحب • الحاسوب: العجلة | Phone: drag • PC: mouse wheel | ስልክ፦ ይጎትቱ • ኮምፒውተር፦ ጎማ |
| 0:46–0:54 | اضغط الصفحة فوقها لتُغلق | Click the page above to close | ለመዝጋት ከላይ ያለውን ገጽ ይንኩ |
| 0:54–1:00 | غدًا: المعنى والجذر | Tomorrow: meaning and root | ነገ፦ ትርጉምና ሥር |

## Known bugs on this screen (FIX_PLAN.md)

- LRN-P11 (Medium): on Windows the card can't be resized by dragging with the mouse (no mouse drag-scroll in the app).
- LRN-P7 (Medium): the card's corpus part can stay on «···» for good if a file fails to load.

## Windows vs Android

Phone: drag the card up and down with a finger. Windows: the mouse can't drag it, so the wheel scrolls inside it and a click above closes it.

## Changed from the syllabus after checking the code

- The drag-to-enlarge step is narrated for the phone only; on Windows the video uses the mouse wheel (LRN-P11).
- Friday check: if LRN-P11 is fixed (mouse drag on the card), re-record 38–46 s as a real drag on the grab handle.

Code: lib/screens/quran_learning/knowledge_surface.dart (showWordKnowledgeSurface, _show DraggableScrollableSheet 0.62/0.42/0.92, barrierColor, _WordSurface header with mushaf_word_order_label, _wordTabs ql_word_meaning/ql_domain_sarf/ql_domain_nahw/ql_qiraat, static _lastTab); lib/screens/mushaf_semantic_reader_screen.dart _onWord (clears the highlight unless 'applied').
