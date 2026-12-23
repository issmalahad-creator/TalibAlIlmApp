# Day 127 · WSH-7 · البوصلة ودقتها / The compass and its accuracy (phone)

Amharic title: ኮምፓሱና ትክክለኛነቱ (ስልክ) (needs native check)

Length: about 62 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Android phone, not the Lenovo.

## Hook

- **Arabic:** على الهاتف تضيء البوصلة بالذهبي حين تواجه القبلة.
- **English:** On the phone the compass glows gold when you face the Qibla.
- **Amharic (needs native check):** በስልክ ላይ ቂብላን ሲጋፈጡ ኮምፓሱ በወርቅ ያበራል።

## Before recording

- Record on the Android phone, not the Lenovo. Steps below are phone taps and moves: find by text, or by screen fraction where noted.
- Location allowed (or a city chosen), so «القبلة» opens straight on «البوصلة». Away from metal and magnets; calibrate once with a figure 8 before recording.
- The phone is held flat and turned by hand; film the phone screen (screen recording) and do the turns slowly.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | على الهاتف تضيء البوصلة بالذهبي حين تواجه القبلة. | On the phone the compass glows gold when you face the Qibla. |
| 0:06–0:14 | افتح «القبلة». على الهاتف تبدأ بتبويب «البوصلة». أمسك الهاتف مستويًا. | Open Qibla. On the phone it starts on the Compass tab. Hold the phone flat. |
| 0:14–0:22 | القرص يدور مع حركتك، والإبرة تشير إلى رمز الكعبة. | The dial turns as you move, and the needle points to the Kaaba symbol. |
| 0:22–0:31 | استدر ببطء حتى يضيء القرص بالذهبي، ويهتز الهاتف مرة، وتظهر: «أنت تواجه القبلة الآن». | Turn slowly until the dial glows gold, the phone taps once, and you see: “You are facing the Qibla now”. |
| 0:31–0:39 | بطاقتان تحته: «اتجاه القبلة» بالدرجات واسم الجهة، والثانية كم بقي لتستدير. | Two cards below: the Qibla direction in degrees with its name, and the second shows how far is left to turn. |
| 0:39–0:47 | سطر ملوّن يبيّن دقة البوصلة. إن كانت ضعيفة فحرّك الهاتف على شكل ثمانية. | A coloured line shows the compass accuracy. If it is low, move the phone in a figure eight. |
| 0:47–0:56 | ثم دقة الموقع بالأمتار، وسطر تصحيح الشمال المغناطيسي، وملاحظة تقترح المقارنة مع «المرئية». | Then the location accuracy in metres, the magnetic north correction line, and a note suggesting you compare with the Map tab. |
| 0:56–1:02 | غدًا: القبلة بالواقع المعزز. | Tomorrow: the Qibla in augmented reality. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), phone | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06 | Mushaf (home), phone | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `القبلة` | focused:  | 1.0 s | Type at a human pace, or paste. |
| 5 | 0:10 | Side menu › search | result «القبلة» | click | text: القبلة | 1.5 s | Menu closes and the section opens. |
| 6 | 0:10.5 | Qibla «القبلة» › Compass, phone | tab «البوصلة» (selected) | wait_for | text: البوصلة | 3.5 s |  |
| 7 | 0:14.5 | Qibla › Compass | dial and needle (phone held flat, turned slowly by hand) | wait |  | 7.5 s | By hand: turn the phone a quarter turn and back so the dial visibly rotates. |
| 8 | 0:22.5 | Qibla › Compass | turn until the dial glows gold | wait_for | text: أنت تواجه القبلة الآن | 8.0 s | By hand: turn slowly towards the needle; the phone taps once and «أنت تواجه القبلة الآن 🕋» appears. |
| 9 | 0:31 | Qibla › Compass | list (finger drag up to scroll) | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.75] | 1.0 s |  |
| 10 | 0:32.5 | Qibla › Compass | card «اتجاه القبلة» (degrees + direction name) | hover | text: اتجاه القبلة | 3.0 s | On the phone «hover» = just hold the frame; no tap. |
| 11 | 0:36 | Qibla › Compass | second card «من الشمال» | hover | text: من الشمال | 3.0 s |  |
| 12 | 0:39.5 | Qibla › Compass | coloured accuracy line («دقة عالية…» / «دقة متوسطة…» / «دقة ضعيفة…») | hover | text: دقة | 7.5 s |  |
| 13 | 0:47.5 | Qibla › Compass | list | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.75] | 1.0 s |  |
| 14 | 0:49 | Qibla › Compass | line «صُحّح فرق الشمال المغناطيسي هنا: …» | hover | text: صُحّح فرق الشمال المغناطيسي | 3.5 s | Shown only where the declination is 0.5° or more. |
| 15 | 0:53 | Qibla › Compass | note «ملاحظة: البوصلة تعتمد الشمال المغناطيسي…» | hover | text: ملاحظة: البوصلة | 9.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | يضيء بالذهبي حين تواجه القبلة | Glows gold when you face the Qibla | ቂብላን ሲጋፈጡ በወርቅ ያበራል |
| 0:06–0:14 | الهاتف يبدأ بـ«البوصلة» • أمسكه مستويًا | Phone starts on Compass • hold it flat | ስልኩ በኮምፓስ ይጀምራል • በጠፍጣፋ ይያዙ |
| 0:14–0:22 | القرص يدور • الإبرة إلى الكعبة | The dial turns • needle to the Kaaba | መደወያው ይዞራል • መርፌው ወደ ካዕባ |
| 0:22–0:31 | ذهبي + اهتزاز = تواجه القبلة | Gold + a tap = facing the Qibla | ወርቅ + ንዝረት = ቂብላን ይጋፈጣሉ |
| 0:31–0:39 | «اتجاه القبلة» • كم بقي | “Qibla direction” • how far to turn | «የቂብላ አቅጣጫ» • የቀረው መዞር |
| 0:39–0:47 | دقة ضعيفة؟ حرّكه على شكل 8 | Low accuracy? Move it in a figure 8 | ዝቅተኛ ትክክለኛነት? በ8 ቅርጽ ያንቀሳቅሱ |
| 0:47–0:56 | دقة الموقع • التصحيح • قارن بـ«المرئية» | Location accuracy • correction • compare with Map | የቦታ ትክክለኛነት • ማስተካከያ • ከካርታ ጋር ያወዳድሩ |
| 0:56–1:02 | غدًا: الواقع المعزز | Tomorrow: augmented reality | ነገ፦ የተጨመረ እውነታ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P7 (Medium): the second card is labelled «من الشمال» but shows the turn angle, which changes as you turn.

## Windows vs Android

Android only: the compass tab is hidden on Windows (hasCompass false).

## Changed from the syllabus after checking the code

- The second card's label is «من الشمال» in the code (WSH-P7); the narration describes what it shows (how far to turn), not its label.
- Friday check: WSH-P7 is a Medium item; if the card is relabelled (for example «استدر»), update the caption and step find. Draft PR #25 also changes «القبلة» (the AR tab's no-heading message), not this tab.

Code: lib/screens/qibla_screen.dart (_method compass when hasCompass, _effectiveHeading with declination, _hapticOnQibla 8°/14°, _confidence qb_no_compass / qb_acc_unknown / qb_acc_high/mid/low, _locationConfidence qb_loc_*, _CompassView _DialPainter litUp gold _glowColor, qb_facing, qb_qibla_dir + _cardinalDirection, qb_from_north, qb_declination, qb_manual_loc, qb_point_hint, qb_magnetic_note with qibla_tab_map); PR #25 diff of qibla_ar_view.dart (AR only).
