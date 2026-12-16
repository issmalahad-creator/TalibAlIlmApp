# الرقية الشرعية — «Ruqya» section (2026-12-14)

Ismail: a dedicated Ruqya section, PC + Android, authentic only, every item with
its source, Quran text never typed by hand, weak items left out; then «make both —
the hadith and what the scholars said».

## Data
`assets/ruqya/ruqya.json` (~37 KB, both flavors, parsed on first open of the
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
