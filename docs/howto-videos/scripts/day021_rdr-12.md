# Day 21 · RDR-12 · قائمة الضغط المطوّل (١) / Long-press menu: read, favourite, share

Amharic title: በረጅሙ ሲጫኑ የሚወጣ ምናሌ (፩) (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اضغط مطوّلًا على أي كلمة في الآية، فتظهر قائمة الآية.
- **English:** Press and hold any word of an ayah and the ayah menu appears.
- **Amharic (needs native check):** በአንቀጹ ውስጥ ያለን ማንኛውንም ቃል ረጅም ጊዜ ይጫኑ፤ የአንቀጹ ምናሌ ይወጣል።

## Before recording

- Mushaf home in Arabic on page 2 (al-Baqarah 1–5), bars showing.
- al-Baqarah 2 must NOT be a favourite yet (if it is, long-press it and choose «إزالة من المفضلة» before recording).
- Dry run: note a word of al-Baqarah 2 (AYAH2_WORD), and check where the menu card opens (above or below the ayah) so SHEET_OUTSIDE is an empty spot away from it.
- «نشر» opens the Windows share window; it closes with Esc. Make sure no real app is picked.
- After recording: remove al-Baqarah 2 from favourites (long-press → «إزالة من المفضلة»).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اضغط مطوّلًا على أي كلمة في الآية، فتظهر قائمة الآية. | Press and hold any word of an ayah and the ayah menu appears. |
| 0:06–0:14 | تتلوّن الآية، وتظهر بطاقة فيها سبعة أوامر، من «التفسير» إلى «نشر». | The ayah lights up and a card shows seven actions, from “Tafsīr” to “Share”. |
| 0:14–0:22 | «التفسير» يفتح بطاقة الآية على التفسير، و«الترجمة» يفتحها على الترجمة مباشرة. | “Tafsīr” opens the ayah card on the tafsīr, and “Translation” opens it straight on the translation. |
| 0:22–0:31 | اضغط «أضف للمفضلة»، فتظهر رسالة: «أُضيفت الآية إلى المفضلة». | Tap “Add to Favorites” and a message says: “Ayah added to favorites”. |
| 0:31–0:38 | اضغط مطوّلًا مرة أخرى: صار السطر «إزالة من المفضلة». | Press and hold again: the row now reads “Remove from Favorites”. |
| 0:38–0:47 | و«نشر» يرسل نص الآية مع اسم السورة ورقم الآية إلى أي تطبيق. | “Share” sends the ayah text with the surah name and ayah number to any app. |
| 0:47–0:55 | لإغلاق القائمة دون اختيار، اضغط في أي مكان خارجها. | To close the menu without choosing, tap anywhere outside it. |
| 0:55–1:02 | غدًا: الاستماع والدفتر من القائمة نفسها. | Tomorrow: listening and the notebook from the same menu. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 2 | (hold) | wait |  | 4.0 s |  |
| 2 | 0:04 | Mushaf (home), page 2 | a word of al-Baqarah 2 | long_press 0.8 | fraction: [0.6, 0.38] | 2.0 s | Hold the left mouse button; the ayah lights up and the cream menu card opens. |
| 3 | 0:07 | Ayah menu | the seven rows (pointer on «الاستماع للآية») | hover | text: الاستماع للآية | 7.0 s |  |
| 4 | 0:14 | Ayah menu | row «التفسير» | click | text: التفسير | 6.0 s | The ayah card opens on the tafsir chip; «الترجمة» (not clicked) opens it on the translation chip. |
| 5 | 0:20 | Ayah card | dimmed page above the card | click | fraction: [0.5, 0.05] | 2.0 s |  |
| 6 | 0:22 | Mushaf (home), page 2 | a word of al-Baqarah 2 | long_press 0.8 | fraction: [0.6, 0.38] | 1.5 s |  |
| 7 | 0:24 | Ayah menu | row «أضف للمفضلة» | click | text: أضف للمفضلة | 7.0 s | Message «أُضيفت الآية إلى المفضلة» at the bottom. |
| 8 | 0:31 | Mushaf (home), page 2 | a word of al-Baqarah 2 | long_press 0.8 | fraction: [0.6, 0.38] | 1.5 s |  |
| 9 | 0:33 | Ayah menu | row «إزالة من المفضلة» | hover | text: إزالة من المفضلة | 4.0 s | Hover only; it stays a favourite until the reset. |
| 10 | 0:37 | Ayah menu | keyboard | key `Escape` |  | 1.0 s | Closes the menu. |
| 11 | 0:38 | Mushaf (home), page 2 | a word of al-Baqarah 2 | long_press 0.8 | fraction: [0.6, 0.38] | 1.5 s |  |
| 12 | 0:40 | Ayah menu | row «نشر» | click | text: نشر | 5.0 s | The Windows share window opens with «﴿…﴾ [البقرة: 2]». Pick nothing. |
| 13 | 0:45 | Windows share window | keyboard | key `Escape` |  | 2.0 s |  |
| 14 | 0:47 | Mushaf (home), page 2 | a word of al-Baqarah 2 | long_press 0.8 | fraction: [0.6, 0.38] | 2.0 s |  |
| 15 | 0:50 | Ayah menu | empty spot outside the card | click | fraction: [0.5, 0.05] | 12.0 s | The menu closes and the highlight clears; hold to the end. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | اضغط مطوّلًا على كلمة | Press and hold a word | ቃልን ረጅም ጊዜ ይጫኑ |
| 0:06–0:14 | سبعة أوامر للآية | Seven actions for the ayah | ለአንቀጹ ሰባት ትዕዛዞች |
| 0:14–0:22 | «التفسير» • «الترجمة» | “Tafsīr” • “Translation” | «ተፍሲር» • «ትርጉም» |
| 0:22–0:31 | «أضف للمفضلة» | “Add to Favorites” | «ወደ ተወዳጆች ጨምር» |
| 0:31–0:38 | الآن: «إزالة من المفضلة» | Now: “Remove from Favorites” | አሁን፦ «ከተወዳጆች አስወግድ» |
| 0:38–0:47 | «نشر»: النص + السورة + الرقم | “Share”: text + surah + number | «አጋራ»፦ ጽሑፉ + ሱራው + ቁጥሩ |
| 0:47–0:55 | اضغط خارج القائمة لإغلاقها | Tap outside to close | ለመዝጋት ከምናሌው ውጭ ይንኩ |
| 0:55–1:02 | غدًا: الاستماع والدفتر | Tomorrow: listening and the notebook | ነገ፦ ማዳመጥ እና ማስታወሻ |

## Known bugs on this screen (FIX_PLAN.md)

- RDR-P15 (Low): the shared text always uses the Arabic surah name.
- RDR-P23 (Improvement): no «نسخ / Copy» row in this menu yet.
- RDR-P24 (Improvement): no right-click for this menu on Windows yet; hold the left button.

## Windows vs Android

On Windows hold the left mouse button and «نشر» opens the Windows share window; on the phone press and hold with a finger and the Android share sheet opens.

## Changed from the syllabus after checking the code

- Menu rows checked in code, in order: «التفسير», «الترجمة», «الاستماع للآية», «استمع بقارئ آخر», «أضف للمفضلة» (or «إزالة من المفضلة»), «أضف إلى دفتري», «نشر».
- The video opens «التفسير» only; «الترجمة» is named, not clicked, to keep to time.
- Friday check: RDR-P23/P24 (Copy row, right-click) are on FIX_PLAN; if added, mention them.

Code: lib/screens/mushaf_semantic_reader_screen.dart (_onAyahLongPress: items ql_domain_tafsir, ql_translation, listen_ayah_action, mushaf_listen_other_reciter, add_to_favorites_action / remove_from_favorites_action, ql_add_to_notebook, share_action; snackbars ayah_added_favorite / ayah_removed_favorite; Share.share format); lib/widgets/mushaf/mushaf_ayah_menu.dart; lib/widgets/mushaf_page_view.dart (long-press hit).
