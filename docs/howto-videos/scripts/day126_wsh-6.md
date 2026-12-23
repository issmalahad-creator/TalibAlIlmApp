# Day 126 · WSH-6 · القبلة بالشمس / Qibla by the sun

Amharic title: ቂብላ በፀሐይ (needs native check)

Length: about 60 s. Checked against TalibAlIlmApp master e3abad9/f337aeb plus open draft PRs. Record on the Lenovo, Windows build, Arabic UI, window 540×960.

## Hook

- **Arabic:** لا بوصلة معك؟ الشمس وحدها تدلّك على القبلة.
- **English:** No compass with you? The sun alone can show you the Qibla.
- **Amharic (needs native check):** ኮምፓስ የለዎትም? ፀሐይ ብቻዋን ቂብላን ታሳይዎታለች።

## Before recording

- Record in daytime (sun above the horizon at the test location), or the tab shows «الشمس غاربة الآن».
- Start on «القبلة» (Map tab) with a location set.

## Narration (Arabic first)

| Time | Arabic | English |
|---|---|---|
| 0:00–0:06 | لا بوصلة معك؟ الشمس وحدها تدلّك على القبلة. | No compass with you? The sun alone can show you the Qibla. |
| 0:06–0:13 | في «القبلة» اضغط تبويب «الشمس». يحسب التطبيق مكان الشمس الآن من موقعك ووقتك. | In Qibla click the Sun tab. The app works out where the sun is now from your location and time. |
| 0:13–0:21 | بطاقتان: «اتجاه الشمس الآن» بالدرجات، و«ارتفاع الشمس» فوق الأفق. | Two cards: the sun's direction now in degrees, and its height above the horizon. |
| 0:21–0:31 | ثم «طريقة استقبال الشمس»: قف مستقبلًا الشمس، ثم استدر كذا درجة نحو يمينك أو يسارك، والسهم يبيّن الجهة. | Then the facing-the-sun method: stand facing the sun, then turn so many degrees to your right or left; the arrow shows which side. |
| 0:31–0:40 | وإن كانت الشمس قوية على عينيك فبطاقة «أو بطريقة الظل»: انظر إلى ظل عمود أو عصا بدلًا منها. | If the sun is too bright, the card “Or the shadow method”: look at the shadow of a pole or stick instead. |
| 0:40–0:47 | والأرقام تتجدّد كل خمس عشرة ثانية، لأن الشمس تتحرك. | The numbers refresh every fifteen seconds, because the sun moves. |
| 0:47–0:54 | وفي الليل يقول التبويب: «الشمس غاربة الآن»، ويدلّك على تبويب آخر. | At night the tab says “The sun has set” and points you to another tab. |
| 0:54–1:00 | غدًا: البوصلة ودقتها على الهاتف. | Tomorrow: the compass and its accuracy, on the phone. |

## Click steps

| # | At | Screen | Control | Action | Find | Wait | Note |
|---|---|---|---|---|---|---|---|
| 1 | 0:00 | Qibla «القبلة» › Map | (hold) | wait |  | 6.0 s |  |
| 2 | 0:06.5 | Qibla | tab «الشمس» | click | text: الشمس | 6.0 s | Text «الشمس» also appears in the cards once open; before that, the tab is the only match. |
| 3 | 0:13.5 | Qibla › Sun | card «اتجاه الشمس الآن» | hover | text: اتجاه الشمس الآن | 3.5 s |  |
| 4 | 0:17.5 | Qibla › Sun | card «ارتفاع الشمس» | hover | text: ارتفاع الشمس | 3.5 s |  |
| 5 | 0:21.5 | Qibla › Sun | card «طريقة استقبال الشمس» (turn arrow and text) | hover | text: طريقة استقبال الشمس | 9.0 s |  |
| 6 | 0:31 | Qibla › Sun | list | scroll {'direction': 'down', 'clicks': 3} | fraction: [0.5, 0.6] | 1.0 s |  |
| 7 | 0:32.5 | Qibla › Sun | card «أو بطريقة الظل» | hover | text: أو بطريقة الظل | 7.5 s |  |
| 8 | 0:40.5 | Qibla › Sun | the two number cards (they refresh every 15 s) | hover | text: اتجاه الشمس الآن | 6.5 s |  |
| 9 | 0:47.5 | Qibla › Sun | (hold; the night message is narrated only) | wait |  | 12.5 s |  |

## Captions

Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too).

| Time | Arabic | English | Amharic |
|---|---|---|---|
| 0:00–0:06 | القبلة بالشمس وحدها | The Qibla by the sun alone | ቂብላ በፀሐይ ብቻ |
| 0:06–0:13 | تبويب «الشمس» | The Sun tab | የፀሐይ ትር |
| 0:13–0:21 | اتجاه الشمس • ارتفاعها | Sun direction • its height | የፀሐይ አቅጣጫ • ከፍታዋ |
| 0:21–0:31 | استقبل الشمس ثم استدر | Face the sun, then turn | ፀሐይን ይጋፈጡ፣ ከዚያ ይዙሩ |
| 0:31–0:40 | «أو بطريقة الظل» | “Or the shadow method” | «ወይም የጥላ ዘዴ» |
| 0:40–0:47 | تتجدد كل 15 ثانية | Refreshes every 15 seconds | በየ15 ሰከንዱ ይታደሳል |
| 0:47–0:54 | ليلًا: «الشمس غاربة الآن» | At night: “The sun has set” | ማታ፦ «ፀሐይ አሁን ጠልቃለች» |
| 0:54–1:00 | غدًا: البوصلة | Tomorrow: the compass | ነገ፦ ኮምፓሱ |

## Known bugs on this screen (FIX_PLAN.md)

- WSH-P11 (Medium): at night the tab points to «البوصلة», which Windows doesn't have.

## Windows vs Android

Same on both; it needs no sensor at all. At night the message mentions «البوصلة», hidden on Windows (WSH-P11).

## Changed from the syllabus after checking the code

- The night message is narrated, not shown (daytime recording).
- Friday check: WSH-P11 is a Medium item; if fixed, the night message points Windows users to «المرئية».

Code: lib/screens/qibla_screen.dart (_SunView: Timer 15 s, qb_sun_set, qb_sun_only_day, qb_sun_azimuth, qb_sun_altitude, qb_sun_method, qb_sun_turn with qb_right/qb_left and turn icon, qb_shadow_title, qb_shadow_body, qb_sun_benefit; tab qibla_tab_sun).
