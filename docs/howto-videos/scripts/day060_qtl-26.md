# Day 60 · QTL-26 · الدروس الصوتية: الحلقات / Audio lessons: episodes and YouTube

Amharic title: የድምፅ ትምህርቶች፦ ክፍሎችና ዩቲዩብ (needs native check)

Length: about 64 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Android phone, not the Lenovo.

## Hook

- **Arabic:** سلسلة دروس طويلة؟ التطبيق يتذكّر أين توقفت، وينقلك بين الحلقات.
- **English:** A long lecture series? The app remembers where you stopped and moves you between episodes.
- **Amharic (needs native check):** ረጅም የትምህርት ተከታታይ? መተግበሪያው ያቆሙበትን ያስታውሳል፣ በክፍሎችም መካከል ያንቀሳቅስዎታል።

## Before recording

- Record on the Android phone, not the Lenovo: on Windows a series opens in the browser and this screen never appears.
- Phone online. Arabic UI, Mushaf home. Steps below are phone taps: find by text, or by screen fraction where noted.
- Before recording, open «مدارج السالكين (شرح صوتي)» once, then go back, so the cue loads quickly. If the series already has a saved spot, first tap «من البداية» so it starts at episode 1.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | سلسلة دروس طويلة؟ التطبيق يتذكّر أين توقفت، وينقلك بين الحلقات. | A long lecture series? The app remembers where you stopped and moves you between episodes. |
| 0:06–0:14 | افتح «المكتبة الصوتية» من القائمة، واضغط سلسلة، مثل «مدارج السالكين (شرح صوتي)». | Open the Audio library from the menu and tap a series, such as Madarij as-Salikin. |
| 0:14–0:23 | في الأعلى مشغّل يوتيوب داخل التطبيق، وتحته اسم الشيخ، ورقم الحلقة من مجموعها، وعنوان المقطع. | At the top is a YouTube player inside the app; below it the speaker's name, the episode number out of the total, and the video title. |
| 0:23–0:30 | اضغط «التالية» لتنتقل إلى الحلقة الثانية، و«السابقة» لترجع. | Tap “Next” to go to the second episode, and “Previous” to go back. |
| 0:30–0:39 | انزل إلى قائمة «الحلقات» واضغط أي حلقة، فتتلوّن وتنتقل إليها. | Scroll down to the “Episodes” list and tap any episode; it's highlighted and the player moves to it. |
| 0:39–0:47 | وفي الأعلى أزرار: «افتح هذه الحلقة في يوتيوب»، و«من البداية» للرجوع إلى الحلقة الأولى، ورابط القائمة كاملة. | Up top are buttons: open this episode in YouTube, “From the Beginning” back to episode one, and a link to the whole playlist. |
| 0:47–0:56 | اخرج ثم عُد إلى السلسلة نفسها: تفتح على الحلقة التي تركتها، مع سطر «استؤنف من حيث توقفت آخر مرة». | Leave and come back to the same series: it opens on the episode you left, with “Resumed from where you last stopped”. |
| 0:56–1:04 | وإن منع صاحب المقطع تشغيله خارج يوتيوب، يظهر تنبيه برتقالي وزر «يوتيوب». وغدًا: دفتر الفوائد. | If the owner blocks playing outside YouTube, an orange notice with a “YouTube” button appears. Tomorrow: the benefits notebook. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home), phone | (hold) | wait |  | 5.5 s |  |
| 2 | 0:06 | Mushaf (home), phone | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.2 s |  |
| 3 | 0:07.5 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 4 | 0:08.5 | Side menu › search | search box | type `الصوتية` | focused:  | 1.0 s |  |
| 5 | 0:10 | Side menu › search | result «المكتبة الصوتية» | click | text: المكتبة الصوتية | 1.5 s |  |
| 6 | 0:12 | Audio library «المكتبة الصوتية» | series «مدارج السالكين (شرح صوتي)» | click | text: مدارج السالكين (شرح صوتي) | 2.0 s |  |
| 7 | 0:15 | Audio player «مدارج السالكين (شرح صوتي)» | line «الحلقة 1 من …» | wait_for | text: الحلقة 1 من | 7.5 s | If the video doesn't start by itself, tap play in the player once. |
| 8 | 0:23 | Audio player | «التالية» | click | text: التالية | 3.0 s | Line becomes «الحلقة 2 من …». |
| 9 | 0:26.5 | Audio player | «السابقة» | click | text: السابقة | 3.0 s |  |
| 10 | 0:30 | Audio player | page | scroll {'direction': 'down', 'clicks': 4} | fraction: [0.5, 0.7] | 1.5 s | On the phone: one upward swipe on the lower half. |
| 11 | 0:32.5 | Audio player › «الحلقات» | row «الحلقة 3» | click | text: الحلقة 3 | 6.0 s | Row turns highlighted; the player cues episode 3. |
| 12 | 0:39 | Audio player | page | scroll {'direction': 'up', 'clicks': 4} | fraction: [0.5, 0.7] | 1.0 s |  |
| 13 | 0:40.5 | Audio player | «افتح هذه الحلقة في يوتيوب» / «من البداية» / «افتح القائمة كاملة في يوتيوب» | wait |  | 6.0 s | Only show these buttons; don't tap them (YouTube leaves the app, «من البداية» would undo the resume demo). |
| 14 | 0:47 | Audio player | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.5 s | Leaving saves the position. |
| 15 | 0:49 | Audio library | series «مدارج السالكين (شرح صوتي)» | click | text: مدارج السالكين (شرح صوتي) | 2.0 s |  |
| 16 | 0:51.5 | Audio player | line «استؤنف من حيث توقفت آخر مرة» (episode 3) | wait_for | text: استؤنف من حيث توقفت آخر مرة | 12.0 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | يتذكّر أين توقفت | It remembers where you stopped | ያቆሙበትን ያስታውሳል |
| 0:06–0:14 | «المكتبة الصوتية» ← سلسلة | “Audio library” → a series | «የድምፅ ቤተ መጻሕፍት» → ተከታታይ |
| 0:14–0:23 | المشغّل • الشيخ • «الحلقة n من m» | Player • speaker • “Episode n of m” | ማጫወቻ • ተናጋሪ • «ክፍል n ከ m» |
| 0:23–0:30 | «التالية» و«السابقة» | “Next” and “Previous” | «ቀጣይ» እና «ቀዳሚ» |
| 0:30–0:39 | قائمة «الحلقات» | The “Episodes” list | የ«ክፍሎች» ዝርዝር |
| 0:39–0:47 | يوتيوب • «من البداية» • القائمة كاملة | YouTube • “From the Beginning” • full playlist | ዩቲዩብ • «ከመጀመሪያው» • ሙሉ ዝርዝር |
| 0:47–0:56 | «استؤنف من حيث توقفت آخر مرة» | “Resumed from where you last stopped” | «ካቆሙበት ቀጥሏል» |
| 0:56–1:04 | مقطع ممنوع؟ زر «يوتيوب» • غدًا: دفتر الفوائد | Blocked video? “YouTube” button • tomorrow: notebook | የታገደ? «ዩቲዩብ» ቁልፍ • ነገ፦ የጥቅሞች ማስታወሻ |

## Known bugs on this screen (FIX_PLAN.md)

- QTL-P10 (Medium): on Windows the series opens in the browser, so this player, resume and notes never appear there, with no explanation.

## Windows vs Android

Android only: on Windows (no embedded YouTube) tapping a series opens it in the browser instead.

## Changed from the syllabus after checking the code

- The «من البداية» button is only shown, not tapped, so the resume demo keeps episode 3.
- The blocked-episode card («هذه الحلقة لا تعمل داخل التطبيق…» with a «يوتيوب» button) appears only for an episode whose owner disabled embedding; it is described, not staged.

Code: lib/screens/audio_player_screen.dart (cue/episodes/resume, saveResumePoint; UI: youtube_embed_blocked + youtube_open_short, authorAr, episode_word_label n weekly_progress_middle m, resumed_from_saved_message, previous/next_episode_action, open_episode_in_youtube_action, from_beginning_action, open_full_playlist_action, episodes_header); lib/screens/audio_library_screen.dart _openSeries (hasEmbeddedYoutube); lib/data/audio_series_seed.dart.
