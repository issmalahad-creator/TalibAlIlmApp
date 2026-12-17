# الرقية الشرعية — «Ruqya» section (2026-12-14, widened 2026-12-15)

Ismail: a dedicated Ruqya section, PC + Android, authentic only, every item with
its source, Quran text never typed by hand, weak items left out; then «make both —
the hadith and what the scholars said».

Ismail, 2026-12-15: «خانة للرقية الشرعية بجميع أنواعها، الموثوق منها، باب خاص» on the
phone and the desktop. Four sections were added (60 items in 12 sections; 65 since 2026-12-17):

| Section | Items |
|---|---|
| `sihr` السحر: الوقاية والعلاج | the Prophet ﷺ healed by dua (Bukhari 5763, Muslim 2189), seven Ajwa dates (5769, 2047), al-Baqara and «البطلة: السحرة» (Muslim 804) |
| `jinn` التحصن من الشياطين والجن | the hundred tahlil «حرزًا من الشيطان» (3293, 2691), dhikr on entering the house (Muslim 2018), doors at night (3304, 2012), the khala' dua (142, 375), the tasmiya with one's wife (6388, 1434) |
| `ladgha` اللدغة والسم والنملة | ruqya from every venom (5741), from the eye, venom and namla (Muslim 2196) |
| `ahkam` ضوابط الرقية وما يحرم | «لا يسترقون… وعلى ربهم يتوكلون» (5705, 218), amulets (Ahmad 17422, صحيح الجامع 6394), the ʿarraf (Muslim 2230), believing a kahin (Ahmad 9536, صحيح الجامع 5939) |
| `usul` (added) | nafth and wiping with the Prophet's own hand (5735, 2192) |

Left out because no al-Albani grade could be found: Abu Dawud 3883 («إن الرقى والتمائم
والتولة شرك») and «النشرة من عمل الشيطان» (Abu Dawud 3868). They can come back only with a
grade the builder finds. Abu Dawud 3885 («اكشف الباس… تراب بطحان») stays out: al-Albani
«ضعيف الإسناد».

## Full stories and how it is done (2026-12-17, version 2)
Ismail (voice): the section read «like small headlines»: the Fatiha entry had no story of
«وما يدريك أنها رقية», «تربة أرضنا» had no word on the saliva and the earth, and some
authentic ruqyas were missing. Now:

- **The whole hadith** for every hadith reference (`refs[].full`): chain, story and words, cut
  from the same Turath pages that prove the number (`full_hadith` in `turath_check.py`; it
  stops at the next number, a «باب»/«كتاب» line, the grade line or the editor's notes).
  On screen: «الحديث كاملًا (القصة وسببه)», closed by default.
- **How it is done** (`sharh`): the commentators' own words, each from a fixed page of
  an-Nawawi's «شرح صحيح مسلم» (Turath 1711) or Ibn Hajar's «فتح الباري» (Turath 1673),
  listed in `SHARH_FOR` in `build_ruqya.py` (17 entries, 22 passages: Fatiha's story and the spitting,
  turba, nafth, adhhib, Jibril's ruqya, the ʿayn wudu, nazra, namla, the evil-eye lessons,
  ajwa, the Prophet's sihr, kursi, the muʿawwidhat, khinzab, the rules of ruqya). On screen:
  «كيف تُفعل: شرح العلماء».
- **New ruqyas** (each al-Albani «صحيح» as printed under the hadith in its own edition,
  `grade: ('under',)`): honey «صدق الله وكذب بطن أخيك» (Bukhari 5684, with an-Nahl 69),
  «اللهم اشف عبدك ينكأ لك عدوا» (Abu Dawud 3107), the Fatiha over the madman three days
  morning and evening, gathering saliva and spitting (Abu Dawud 3420), «اخرج عدو الله»
  (Ibn Majah 3548), and teaching ruqyat an-namla (Abu Dawud 3887).

The screen is shared Dart, so all of this is in the Windows app and the Android app alike.

## Building where Turath is reachable
Cloud sessions can't reach turath.io. `.github/workflows/ruqya-build.yml` runs the builder
on every push that changes `tool/ruqya/**` (not on master) and commits the asset back when
every item passes; failures show as an error annotation on the run. To read a source page
while fixing an item, list `search <book> <words>` or `page <book> <page_id>` lines in
`tool/ruqya/probe_queries.txt`; `ruqya-probe.yml` prints them in its job log.

The screen keeps its lines at 920 px on a wide desktop window, like the book reader.

## Data
`assets/ruqya/ruqya.json` (~156 KB since v2, both flavors, parsed on first open of the
screen only) is **generated** — never edit it by hand:

```
python tool/ruqya/build_ruqya.py          # verify everything, write the asset
python tool/ruqya/build_ruqya.py --check  # verify only
```

The builder writes nothing if any item fails. Each item is proven against Turath
(`tool/ruqya/turath_check.py`, cached in `tool/.cache/turath`):

- **Ayat**: copied from `assets/quran/quran-uthmani.txt`.
- **Hadith**: the anchor words must sit inside the hadith whose printed number is
  cited, in the named edition (Bukhari ط السلطانية 1681, Muslim ت عبد الباقي 1727
  with its in-kitab sub-number, Abu Dawud 1726, Tirmidhi ت بشار 7895, Ibn Majah
  1198, Ahmad ط الرسالة 25794). Text is cut from that page; editors' footnotes
  are excluded.
- **Grades**: outside the two Sahihs, al-Albani's verdict as printed in
  «الجامع الصغير وزيادته» (21659 → صحيح الجامع number), or «تخريج الكلم الطيب»
  (327) when the hadith is not there. Not sahih/hasan → the item is dropped
  (e.g. Ibn Majah 3527 had no locatable grade, «ربنا الله الذي في السماء» is weak).
- **Scholars** (section `ulama`, kept apart, labelled as scholars' practice): each
  quote must appear on the cited page — Ibn Baz, Majmūʿ 21537; Nūr ʿalā al-Darb
  107; al-Qahtani 235 (incl. «لم يرد في استعمال ورق السدر في رقية شيء مرفوع»).

## App
`lib/models/ruqya.dart`, `lib/screens/ruqya_screen.dart`; feature `ruqya` in the
worship group of `app_feature_registry.dart` (drawer + companion on Android and
Windows), plus a card on the Adhkar screen. Strings `feat_ruqya`, `ruqya_*` in 13
languages. Guard: `test/ruqya_data_test.dart`.

## Adding an item
Add it to `SECTIONS`/`SCHOLARS` in `build_ruqya.py` with an anchor phrase, run the
builder, fix what it reports by reading the Turath page — never by loosening a check.
