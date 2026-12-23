# Day 9 · STR-9 · تغيير شاشة البداية / Switch the start layout

Amharic title: የመነሻ ገጹን መቀየር (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** المصحف أولًا، أو لوحة يومك بتبويبات؟ اختر شاشة البداية التي تناسبك.
- **English:** The Mushaf first, or your day's dashboard with tabs? Pick the start screen that suits you.
- **Amharic (needs native check):** መጀመሪያ ሙስሐፉ ወይስ የቀንዎ ዳሽቦርድ ከትሮች ጋር? የሚስማማዎትን የመነሻ ገጽ ይምረጡ።

## Before recording

- Mushaf home in Arabic, start screen «المصحف» (the default). The video ends back on «المصحف».
- Arabic keyboard layout ready for typing «ملفي» in the menu search (or paste it).

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | المصحف أولًا، أو لوحة يومك بتبويبات؟ اختر شاشة البداية التي تناسبك. | The Mushaf first, or your day's dashboard with tabs? Pick the start screen that suits you. |
| 0:06–0:14 | افتح «كل الأقسام»، واكتب في البحث «ملفي»، ثم اضغط «ملفي والإعدادات». | Open “All sections”, type “profile” in the search, then tap “Profile & settings”. |
| 0:14–0:22 | تفتح صفحة «الملف الشخصي». انزل تحت زر الحفظ حتى ترى «شاشة البداية». | The Profile page opens. Scroll below the Save button until you see “Start screen”. |
| 0:22–0:30 | خياران: «المصحف» وهو الأصل، و«الرئيسية». وتحتهما: كل أقسام التطبيق في القائمة الجانبية في الحالتين. | Two choices: “Mushaf”, the default, and “Home”. Under them: every section stays in the side menu either way. |
| 0:30–0:38 | اضغط «الرئيسية»، ثم ارجع: صار التطبيق لوحة اليوم، وفي الأسفل تبويبات. | Tap “Home”, then go back: the app is now the day's dashboard, with tabs at the bottom. |
| 0:38–0:46 | الرئيسية، والأنشطة، والأهداف، والكتاب، و«المزيد» الذي يفتح القائمة الجانبية نفسها. | Home, Activities, Goals, Book, and “More”, which opens the same side menu. |
| 0:46–0:55 | وللعودة: اضغط «المزيد»، وافتح «ملفي والإعدادات»، ثم اضغط «المصحف». | To switch back: tap “More”, open “Profile & settings”, then tap “Mushaf”. |
| 0:55–1:00 | غدًا نبدأ جولة المصحف: نظرة أولى عليه. | Tomorrow we start the Mushaf tour: a first look. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Mushaf (home) | (hold) | wait |  | 5.0 s |  |
| 2 | 0:06 | Mushaf (home) | grid button «كل الأقسام» | click | name: كل الأقسام (fallback [-28, 24] px from top-right) | 1.0 s |  |
| 3 | 0:07 | Side menu | search box «ابحث عن قسم…» | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.8 s |  |
| 4 | 0:08 | Side menu › search | search box | type `ملفي` | focused:  | 2.0 s | One result «ملفي والإعدادات». |
| 5 | 0:11 | Side menu › search | result «ملفي والإعدادات» | click | text: ملفي والإعدادات | 1.5 s |  |
| 6 | 0:14 | Profile «الملف الشخصي» | app bar title | wait_for | text: الملف الشخصي | 2.0 s |  |
| 7 | 0:17 | Profile | page | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 3.0 s | Stop when «شاشة البداية» is mid-screen. |
| 8 | 0:22 | Profile › «شاشة البداية» | segments «المصحف» (selected) and «الرئيسية» | hover | text: شاشة البداية | 3.5 s |  |
| 9 | 0:26 | Profile › «شاشة البداية» | hint «كل أقسام التطبيق في القائمة الجانبية في الحالتين.» | hover | text: في الحالتين | 4.0 s |  |
| 10 | 0:31 | Profile › «شاشة البداية» | segment «الرئيسية» | click | text: الرئيسية | 1.5 s | Saved at once; the shell under this page switches. |
| 11 | 0:33 | Profile | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.5 s |  |
| 12 | 0:35 | Home (tabbed layout) | bottom tab «الأنشطة» | wait_for | text: الأنشطة | 3.0 s |  |
| 13 | 0:38 | Home (tabbed layout) | bottom tabs, right to left | hover | fraction: [0.5, 0.965] | 8.0 s | Move slowly from the right tab to «المزيد» on the left. |
| 14 | 0:46 | Home (tabbed layout) | bottom tab «المزيد» | click | text: المزيد | 1.0 s | Opens the side menu. |
| 15 | 0:47 | Side menu | search box | click | text: ابحث عن قسم… (fallback [-152, 92] px from top-right) | 0.5 s |  |
| 16 | 0:48 | Side menu › search | search box | type `ملفي` | focused:  | 1.0 s |  |
| 17 | 0:49 | Side menu › search | result «ملفي والإعدادات» | click | text: ملفي والإعدادات | 1.0 s |  |
| 18 | 0:50 | Profile | page | scroll {'direction': 'down', 'clicks': 6} | fraction: [0.5, 0.6] | 1.5 s |  |
| 19 | 0:52 | Profile › «شاشة البداية» | segment «المصحف» | click | text: المصحف | 1.0 s |  |
| 20 | 0:53 | Profile | back arrow | click | name: رجوع (fallback [-28, 28] px from top-right) | 1.0 s |  |
| 21 | 0:55 | Mushaf (home) | (hold) | wait |  | 5.0 s | Back on the Mushaf. |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | المصحف أم لوحة اليوم؟ أنت تختار | The Mushaf or the dashboard? You choose | ሙስሐፉ ወይስ ዳሽቦርዱ? እርስዎ ይመርጣሉ |
| 0:06–0:14 | «كل الأقسام» ← ابحث «ملفي» ← «ملفي والإعدادات» | “All sections” → search “profile” → “Profile & settings” | «ሁሉም ክፍሎች» → «መገለጫ» ይፈልጉ → «መገለጫና ቅንብሮች» |
| 0:14–0:22 | انزل إلى «شاشة البداية» | Scroll to “Start screen” | ወደ «የመጀመሪያ ገጽ» ይውረዱ |
| 0:22–0:30 | «المصحف» أو «الرئيسية» — الأقسام كلها في القائمة دائمًا | “Mushaf” or “Home” — every section stays in the menu | «ሙስሐፍ» ወይም «መነሻ» — ሁሉም ክፍሎች በምናሌው ውስጥ ይቆያሉ |
| 0:30–0:38 | اضغط «الرئيسية» ثم ارجع | Tap “Home”, then go back | «መነሻ»ን ይንኩ፣ ከዚያ ይመለሱ |
| 0:38–0:46 | الرئيسية • الأنشطة • الأهداف • الكتاب • المزيد | Home • Activities • Goals • Book • More | መነሻ • እንቅስቃሴዎች • ግቦች • መጽሐፍ • ተጨማሪ |
| 0:46–0:55 | للعودة: «المزيد» ← «ملفي والإعدادات» ← «المصحف» | Back: “More” → “Profile & settings” → “Mushaf” | ለመመለስ፦ «ተጨማሪ» → «መገለጫና ቅንብሮች» → «ሙስሐፍ» |
| 0:55–1:00 | غدًا: نظرة أولى على المصحف | Tomorrow: a first look at the Mushaf | ነገ፦ ሙስሐፉን በመጀመሪያ እይታ |

## Known bugs on this screen (FIX_PLAN.md)

- STR-P2 (High): Home could stay on its loading skeleton if one read failed — fixed in draft PR #20.
- STR-P18 (Low): in the tabbed layout, opening «الرئيسية», «الأنشطة», «الأهداف» or «الكتاب» from the menu stacks a second copy over the tab. Use the bottom tabs.

## Windows vs Android

Same on both.

## Changed from the syllabus after checking the code

- The Profile page title is «الملف الشخصي»; its menu entry is «ملفي والإعدادات». «شاشة البداية» sits below the «حفظ» button.
- Switching back uses «المزيد» (it opens the side menu) and the menu search; the syllabus's avatar route was not used.
- Home now loads reliably with draft PR #20 merged.

Code: lib/screens/profile_screen.dart (nav_profile title, SegmentedButton start_screen_mushaf / start_screen_home, start_screen_hint); lib/services/start_screen_preference_service.dart (ValueNotifier); lib/screens/main_shell.dart (_TabbedHome tabs, «المزيد» opens the drawer).
