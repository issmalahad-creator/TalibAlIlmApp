# Day 77 · LRN-16 · قائمة الآية / Long-press an ayah: study items in the menu

Amharic title: አንቀጹን ተጭነው ይያዙ፦ የጥናት ምናሌ (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** اضغط مطوّلًا على أي آية، فتأتيك أسرع الطرق إلى تفسيرها ودفترها.
- **English:** Press and hold any ayah for the fastest way to its tafsīr and your notebook.
- **Amharic (needs native check):** ማንኛውንም አንቀጽ ተጭነው ይያዙ፤ ወደ ተፍሲሩና ማስታወሻዎ ፈጣኑ መንገድ ይመጣል።

Sources:
- Al-Fātiḥa 1:2 — pressed and shared by the app as «﴿ayah﴾ [الفاتحة: 2]»; not recited in the narration.

## Before recording

- Mushaf home on page 1 (Al-Fatiha): press Ctrl+G, type 1, press Enter, before recording. Bars showing, tajweed colours and night mode off, Arabic UI.
- Windows share: share_plus opens the system share window; close it without sending (Escape or its close button). Test in the dry run; if it misbehaves, cut 44–58 s to show only the menu item.
- Don't tap «أضف للمفضلة» (it would change the favourites list).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | اضغط مطوّلًا على أي آية، فتأتيك أسرع الطرق إلى تفسيرها ودفترها. | Press and hold any ayah for the fastest way to its tafsīr and your notebook. |
| 0:06–0:13 | اضغط على الآية الثانية من الفاتحة وأبقِ إصبعك أو زر الفأرة لحظة. تتلوّن الآية وتظهر قائمة. | Press the second ayah of Al-Fātiḥa and hold your finger or mouse button a moment. The ayah lights up and a menu appears. |
| 0:13–0:21 | فيها: «التفسير»، «الترجمة»، «الاستماع للآية»، «استمع بقارئ آخر»، «أضف للمفضلة»، «أضف إلى دفتري»، «نشر». | It has: Tafsīr, Translation, Listen to ayah, Listen with another reciter, Add to favourites, Add to my notebook, Share. |
| 0:21–0:29 | اضغط «التفسير»: تنفتح بطاقة الآية على التفسير مباشرة. أغلقها بالضغط على الصفحة. | Tap “Tafsīr”: the Ayah card opens straight on tafsīr. Close it by clicking the page. |
| 0:29–0:37 | اضغط مطوّلًا مرة أخرى، واختر «أضف إلى دفتري»: ينفتح «دفتر الآية» ونافذة الإضافة جاهزة. | Press and hold again and choose “Add to my notebook”: the ayah notebook opens with the add sheet ready. |
| 0:37–0:44 | اكتب ملاحظتك هنا، أو اضغط «إلغاء» ثم «رجوع». | Write your note here, or tap “Cancel”, then Back. |
| 0:44–0:52 | واختر «نشر» لترسل نص الآية مع اسم السورة ورقم الآية. | Choose “Share” to send the ayah's text with the surah name and ayah number. |
| 0:52–0:58 | أغلق نافذة المشاركة إن لم ترد الإرسال الآن. | Close the share window if you don't want to send it now. |
| 0:58–1:02 | وغدًا: صفحة «دراسة الآية». | Tomorrow: the Ayah Study page. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), page 1 | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf, page 1 | ayah 2 (on «رَبِّ»): press and hold | long_press 1.0 | fraction: [0.42, 0.44] | 1.0 s | Windows: hold the left mouse button (≥ 0.4 s); right-click does nothing. |
| 3 | 0:08.5 | Ayah menu | menu items | wait_for | text: استمع بقارئ آخر | 4.0 s |  |
| 4 | 0:13 | Ayah menu | item «أضف للمفضلة» (hover only) | hover | text: أضف للمفضلة | 4.0 s |  |
| 5 | 0:17 | Ayah menu | item «نشر» (hover only) | hover | text: نشر | 4.0 s |  |
| 6 | 0:21 | Ayah menu | «التفسير» | click | text: التفسير | 3.0 s |  |
| 7 | 0:24.5 | Ayah card › «التفسير» | «اختر التفسير» line | wait_for | text: اختر التفسير | 2.5 s |  |
| 8 | 0:27 | Ayah card | page area above the card | click | fraction: [0.5, 0.14] | 2.0 s |  |
| 9 | 0:29 | Mushaf, page 1 | ayah 2: press and hold | long_press 1.0 | fraction: [0.42, 0.44] | 1.0 s |  |
| 10 | 0:31 | Ayah menu | «أضف إلى دفتري» | click | text: أضف إلى دفتري | 2.5 s |  |
| 11 | 0:34 | «دفتر الآية» with the add sheet | sheet over the notebook | wait_for | text: إلغاء | 3.0 s |  |
| 12 | 0:37 | «دفتر الآية» add sheet | «إلغاء» | click | text: إلغاء | 3.0 s |  |
| 13 | 0:40.5 | «دفتر الآية» | app-bar back «رجوع» | click | name: رجوع (fallback [-28, 28] px from top-right) | 3.5 s |  |
| 14 | 0:44 | Mushaf, page 1 | ayah 2: press and hold | long_press 1.0 | fraction: [0.42, 0.44] | 1.0 s |  |
| 15 | 0:46 | Ayah menu | «نشر» | click | text: نشر | 6.0 s | Windows share window opens with «﴿…﴾ [الفاتحة: 2]». |
| 16 | 0:52 | System share window | keyboard | key `Escape` |  | 6.0 s | Or click its close button. Nothing is sent. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | ضغط مطوّل: أسرع طريق | Long press: the fastest way | ተጭኖ መያዝ፦ ፈጣኑ መንገድ |
| 0:06–0:13 | أبقِ الضغط لحظة | Hold for a moment | ለአፍታ ይያዙ |
| 0:13–0:21 | سبعة خيارات | Seven options | ሰባት አማራጮች |
| 0:21–0:29 | «التفسير» ← بطاقة الآية | “Tafsīr” → the Ayah card | «ተፍሲር» → የአንቀጹ ካርድ |
| 0:29–0:37 | «أضف إلى دفتري» ← نافذة جاهزة | “Add to my notebook” → sheet ready | «ወደ ማስታወሻዬ አክል» → ዝግጁ ሳጥን |
| 0:37–0:44 | اكتب، أو «إلغاء» | Write, or “Cancel” | ይጻፉ፣ ወይም «ሰርዝ» |
| 0:44–0:52 | «نشر»: الآية مع اسم السورة | “Share”: ayah with surah name | «አጋራ»፦ አንቀጹ ከሱራው ስም ጋር |
| 0:52–0:58 | أغلق نافذة المشاركة | Close the share window | የማጋሪያ መስኮቱን ይዝጉ |
| 0:58–1:02 | غدًا: «دراسة الآية» | Tomorrow: Ayah Study | ነገ፦ የአንቀጽ ጥናት |

## Known bugs on this screen (FIX_PLAN.md)


## Windows vs Android

Windows: hold the left mouse button; «نشر» opens the Windows share window (test). Phone: hold a finger; «نشر» opens the Android share sheet.

## Changed from the syllabus after checking the code

- Labels checked in _onAyahLongPress: «أضف للمفضلة» reads «إزالة من المفضلة» when the ayah is already a favourite.
- Friday check: confirm share_plus 10 opens a share window on Windows; if not, replace 44–58 s with the menu item only.

Code: lib/screens/mushaf_semantic_reader_screen.dart (_onAyahLongPress items ql_domain_tafsir, ql_translation, listen_ayah_action, mushaf_listen_other_reciter, add_to_favorites_action/remove_from_favorites_action, ql_add_to_notebook, share_action; switch: tafsir → showAyahKnowledgeSurface, notebook → _openAyahNotebook(openAdd: true), share → Share.share('﴿text﴾\n[surah: ayah]')); lib/widgets/mushaf_page_view.dart kMushafLongPress 400 ms.
