#!/usr/bin/env python3
"""Build assets/asma/asma_husna.json: the names of Allah as Ibn Uthaymeen
gathered them in «القواعد المثلى» (Turath 8874, pages 15–16), on Ismail's choice
of 2026-12-16 («من القران وابن عثيمين»).

Nothing is typed from memory:
- the 81 names «من كتاب الله» and the 18 «من سنة رسول الله ﷺ» are read from the
  Turath page itself and must match NAMES below word for word (folded);
- each Sunnah name keeps the source Ibn Uthaymeen gives in his own footnote;
- each Quran name gets one ayah from the app's own quran-uthmani.txt, and the
  builder proves the ayah holds the name's word (AYAT below only chooses which
  ayah; the text is the mushaf's);
- his notes (the hadith that lists 99 names is weak; his hesitation over الحفي
  and المحسن) are cut from the page as printed.

Turath is reachable from GitHub Actions, not from cloud sessions: the
`asma-build` workflow runs this and commits the asset.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from lib.arabic import AR_DIGITS, fold, locate, to_int  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / 'assets/asma/asma_husna.json'
QURAN = ROOT / 'assets/quran/quran-uthmani.txt'
BOOK = 8874  # القواعد المثلى في صفات الله وأسمائه الحسنى — ابن عثيمين
PG_WEAK, PG_QURAN, PG_SUNNAH = 18, 19, 20  # Turath page ids (printed pages 14, 15, 16)

# The list as the book prints it (checked against the page on every build).
NAMES_QURAN = '''الله الأحد الأعلى الأكرم الإله الأول الآخر الظاهر الباطن البارئ البر البصير
التواب الجبار الحافظ الحسيب الحفيظ الحفي الحق المبين الحكيم الحليم الحميد الحي
القيوم الخبير الخالق الخلاق الرؤوف الرحمن الرحيم الرزاق الرقيب السلام السميع الشاكر
الشكور الشهيد الصمد العالم العزيز العظيم العفو العليم العلي الغفار الغفور الغني
الفتاح القادر القاهر القدوس القدير القريب القوي القهار الكبير الكريم اللطيف المؤمن
المتعالي المتكبر المتين المجيب المجيد المحيط المصور المقتدر المقيت الملك المليك المولى
المهيمن النصير الواحد الوارث الواسع الودود الوكيل الولي الوهاب'''.split()
NAMES_SUNNAH = '''الجميل الجواد الحكم الحيي الرب الرفيق السبوح السيد الشافي الطيب القابض
الباسط المقدم المؤخر المحسن المعطي المنان الوتر'''.split()

# name → (surah, ayah, the word as it stands in that ayah). The builder proves it.
AYAT = {
    'الله': (59, 22, 'الله'), 'الأحد': (112, 1, 'أحد'), 'الأعلى': (87, 1, 'الأعلى'),
    'الأكرم': (96, 3, 'الأكرم'), 'الإله': (2, 163, 'إله'), 'الأول': (57, 3, 'الأول'),
    'الآخر': (57, 3, 'والآخر'), 'الظاهر': (57, 3, 'والظاهر'), 'الباطن': (57, 3, 'والباطن'),
    'البارئ': (59, 24, 'البارئ'), 'البر': (52, 28, 'البر'), 'البصير': (42, 11, 'البصير'),
    'التواب': (2, 37, 'التواب'), 'الجبار': (59, 23, 'الجبار'), 'الحافظ': (12, 64, 'حافظا'),
    'الحسيب': (4, 86, 'حسيبا'), 'الحفيظ': (11, 57, 'حفيظ'), 'الحفي': (19, 47, 'حفيا'),
    'الحق': (22, 6, 'الحق'), 'المبين': (24, 25, 'المبين'), 'الحكيم': (2, 32, 'الحكيم'),
    'الحليم': (2, 225, 'حليم'), 'الحميد': (31, 26, 'الحميد'), 'الحي': (2, 255, 'الحي'),
    'القيوم': (2, 255, 'القيوم'), 'الخبير': (6, 18, 'الخبير'), 'الخالق': (59, 24, 'الخالق'),
    'الخلاق': (15, 86, 'الخلاق'), 'الرؤوف': (2, 143, 'لرءوف'), 'الرحمن': (1, 3, 'الرحمن'),
    'الرحيم': (1, 3, 'الرحيم'), 'الرزاق': (51, 58, 'الرزاق'), 'الرقيب': (5, 117, 'الرقيب'),
    'السلام': (59, 23, 'السلام'), 'السميع': (42, 11, 'السميع'), 'الشاكر': (2, 158, 'شاكر'),
    'الشكور': (35, 30, 'شكور'), 'الشهيد': (5, 117, 'شهيد'), 'الصمد': (112, 2, 'الصمد'),
    'العالم': (59, 22, 'عالم'), 'العزيز': (59, 23, 'العزيز'), 'العظيم': (2, 255, 'العظيم'),
    'العفو': (4, 43, 'عفوا'), 'العليم': (2, 32, 'العليم'), 'العلي': (2, 255, 'العلي'),
    'الغفار': (38, 66, 'الغفار'), 'الغفور': (10, 107, 'الغفور'), 'الغني': (31, 26, 'الغني'),
    'الفتاح': (34, 26, 'الفتاح'), 'القادر': (6, 65, 'القادر'), 'القاهر': (6, 18, 'القاهر'),
    'القدوس': (59, 23, 'القدوس'), 'القدير': (30, 54, 'القدير'), 'القريب': (2, 186, 'قريب'),
    'القوي': (42, 19, 'القوي'), 'القهار': (13, 16, 'القهار'), 'الكبير': (13, 9, 'الكبير'),
    'الكريم': (82, 6, 'الكريم'), 'اللطيف': (67, 14, 'اللطيف'), 'المؤمن': (59, 23, 'المؤمن'),
    'المتعالي': (13, 9, 'المتعال'), 'المتكبر': (59, 23, 'المتكبر'), 'المتين': (51, 58, 'المتين'),
    'المجيب': (11, 61, 'مجيب'), 'المجيد': (11, 73, 'مجيد'), 'المحيط': (41, 54, 'محيط'),
    'المصور': (59, 24, 'المصور'), 'المقتدر': (54, 55, 'مقتدر'), 'المقيت': (4, 85, 'مقيتا'),
    'الملك': (59, 23, 'الملك'), 'المليك': (54, 55, 'مليك'), 'المولى': (8, 40, 'المولى'),
    'المهيمن': (59, 23, 'المهيمن'), 'النصير': (8, 40, 'النصير'), 'الواحد': (13, 16, 'الواحد'),
    'الوارث': (15, 23, 'الوارثون'), 'الواسع': (2, 115, 'واسع'), 'الودود': (85, 14, 'الودود'),
    'الوكيل': (3, 173, 'الوكيل'), 'الولي': (42, 9, 'الولي'), 'الوهاب': (38, 9, 'الوهاب'),
}

NOTE_WEAK = 'ولم يصح عن النبي ﷺ تعيين هذه الأسماء، والحديث المروي عنه تعيينها ضعيف.'
NOTE_COUNT_START, NOTE_COUNT_END = 'هذا ما اخترناه بالتتبع', 'وقد ذكره شيخ الإسلام من الأسماء.'


def key(word: str) -> str:
    """Compare words across scripts: the Uthmani mushaf writes many alifs small
    (dropped by fold) and hamza seats differ, so alif and hamza leave the key."""
    return re.sub('[اء]', '', fold(word.replace('ء', ''))).replace('وو', 'و')


def load_quran() -> dict[tuple[int, int], str]:
    out = {}
    for line in QURAN.read_text(encoding='utf-8').splitlines():
        p = line.split('|', 2)
        if len(p) == 3:
            out[(int(p[0]), int(p[1]))] = p[2]
    return out


def ayah_for(name: str, quran: dict) -> dict:
    s, a, word = AYAT[name]
    text = quran[(s, a)]
    if key(word) not in {key(w) for w in fold(text.replace('ء', '')).split()}:
        raise SystemExit(f'✗ {name}: {s}:{a} does not hold «{word}»')
    if key(name.removeprefix('ال')).rstrip('ي') not in key(word):  # المتعالي → المتعال
        raise SystemExit(f'✗ {name}: «{word}» is not this name')
    return {'surah': s, 'ayah': a, 'word': word, 'text': text}


def check_quran_only() -> dict:
    """The part that needs no network: every ayah proven. Run with --quran."""
    quran = load_quran()
    assert len(NAMES_QURAN) == 81 and len(NAMES_SUNNAH) == 18
    missing = set(NAMES_QURAN) - set(AYAT)
    if missing:
        raise SystemExit(f'✗ no ayah chosen for {sorted(missing)}')
    return {n: ayah_for(n, quran) for n in NAMES_QURAN}


def cut(text: str, start: str, end: str) -> str:
    a = locate(text, start)
    b = locate(text, end)
    if not a or not b:
        raise SystemExit(f'✗ could not find «{start}…{end}» on the page')
    return text[a[0]:b[1]].strip()


def main() -> None:
    ayat = check_quran_only()
    if '--quran' in sys.argv:
        print(f'✓ {len(ayat)} ayat proven against quran-uthmani.txt')
        return
    from lib.turath import page  # network (Actions only)

    weak_page, _ = page(BOOK, PG_WEAK)
    if not locate(weak_page, NOTE_WEAK):
        raise SystemExit('✗ the note on the weak hadith is not on page 14')
    a = locate(weak_page, NOTE_WEAK)
    note_weak = weak_page[a[0]:a[1]]

    q_page, q_meta = page(BOOK, PG_QURAN)
    body = q_page.split('فمن كتاب الله تعالى:', 1)
    if len(body) != 2:
        raise SystemExit('✗ «فمن كتاب الله تعالى:» not found on page 15')
    printed_q = [w for w in re.split(r'[\s.…]+', body[1]) if w]
    if [fold(w) for w in printed_q] != [fold(n) for n in NAMES_QURAN]:
        raise SystemExit(f'✗ Quran names on the page differ from NAMES_QURAN:\n{printed_q}')

    s_page, s_meta = page(BOOK, PG_SUNNAH, footnotes=True)
    main_text, _, notes = s_page.partition('_________')
    line = main_text.split('ومن سنة رسول الله ﷺ:', 1)[1].lstrip().split('\n', 1)[0]
    pairs = re.findall(rf'(\S+?)([{AR_DIGITS}]+)', line)
    printed_s = [w for w, _ in pairs]
    if [fold(w) for w in printed_s] != [fold(n) for n in NAMES_SUNNAH]:
        raise SystemExit(f'✗ Sunnah names on the page differ from NAMES_SUNNAH:\n{printed_s}')
    footnotes = {to_int(m.group(1)): m.group(2).strip()
                 for m in re.finditer(rf'(?m)^\s*([{AR_DIGITS}]+)\s+(.+)$', notes)}
    note_count = cut(main_text, NOTE_COUNT_START, NOTE_COUNT_END)

    names = []
    for i, w in enumerate(printed_q):
        names.append({'n': i + 1, 'name': w, 'from': 'quran', **{'ayah': ayat[NAMES_QURAN[i]]}})
    for i, (w, d) in enumerate(pairs):
        src = footnotes.get(to_int(d))
        if not src:
            raise SystemExit(f'✗ no footnote {d} for {w}')
        names.append({'n': 82 + i, 'name': w, 'from': 'sunnah', 'source': src})

    data = {
        'book': 'القواعد المثلى في صفات الله وأسمائه الحسنى',
        'author': 'محمد بن صالح العثيمين',
        'turath_book': BOOK,
        'pages': [int(q_meta.get('page', 15)), int(s_meta.get('page', 16))],
        'note_weak': note_weak,
        'note_count': note_count,
        'names': names,
    }
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(data, ensure_ascii=False, separators=(',', ':')) + '\n', encoding='utf-8')
    print(f'✓ {len(names)} names (81 Quran, 18 Sunnah) → {OUT.relative_to(ROOT)} '
          f'({OUT.stat().st_size / 1024:.1f} KB)')


if __name__ == '__main__':
    main()
