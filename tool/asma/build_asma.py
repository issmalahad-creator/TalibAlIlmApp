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
  and المحسن) are cut from the page as printed;
- each Sunnah name gets the text of one hadith that holds it (HADITH below),
  found by number in its Turath edition, with al-Albani's grade from «صحيح
  الجامع» for anything outside al-Bukhari and Muslim. Where none of the six
  collections we hold carries it, the entry is taken as printed in «الجامع
  الصغير وزيادته» with al-Albani's grade under it. A weak grade leaves the
  hadith out; the name and Ibn Uthaymeen's source line stay.

Turath is reachable from GitHub Actions, not from cloud sessions: the
`asma-build` workflow runs this and commits the asset.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'ruqya'))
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

# Sunnah name (folded) → where its hadith is proven.
#   ('c', collection, number, anchor, grade_anchor)  hadith `number` must hold `anchor`;
#        grade_anchor: al-Albani's grade in صحيح الجامع (outside al-Bukhari and Muslim);
#        a tuple tries each in turn; failing that, the grade the edition prints
#        under the hadith itself. An optional sixth item (start, end) cuts a
#        longer passage than the «…» quotation that holds the anchor.
#   ('jami', anchor)  the entry of «الجامع الصغير وزيادته» that holds `anchor`, with
#        al-Albani's grade printed under it (for a hadith outside our six collections).
# The anchor is only how the hadith is found: its text is cut from the page.
HADITH = {
    'الجميل': ('c', 'muslim', 91, 'إن الله جميل يحب الجمال', None),
    'الجواد': ('jami', 'جواد يحب الجود'),
    'الحكم': ('c', 'abudawud', 4955, 'إن الله هو الحكم', 'إن الله هو الحكم'),
    'الحيي': ('c', 'abudawud', 1488, 'حيي كريم', 'إن ربكم حيي كريم'),
    'الرب': ('c', 'muslim', 479, 'فعظموا فيه الرب', None, ('فأما الركوع', 'فعظموا فيه الرب')),
    'الرفيق': ('c', 'bukhari', 6927, 'إن الله رفيق يحب الرفق', None, ('يا عائشة', 'في الأمر كله')),
    'السبوح': ('c', 'muslim', 487, 'سبوح قدوس', None),
    'السيد': ('c', 'abudawud', 4806, 'السيد الله', 'السيد الله'),
    'الشافي': ('c', 'bukhari', 5675, 'اشف وأنت الشافي', None),
    'الطيب': ('c', 'muslim', 1015, 'إن الله طيب لا يقبل إلا طيبا', None),
    'القابض': ('c', 'abudawud', 3451, 'المسعر القابض الباسط', ('المسعر القابض الباسط', 'القابض الباسط الرازق')),
    'الباسط': ('c', 'abudawud', 3451, 'المسعر القابض الباسط', ('المسعر القابض الباسط', 'القابض الباسط الرازق')),
    'المقدم': ('c', 'bukhari', 1120, 'أنت المقدم وأنت المؤخر', None, ('أنت المقدم', 'وأنت المؤخر')),
    'المؤخر': ('c', 'bukhari', 1120, 'أنت المقدم وأنت المؤخر', None, ('أنت المقدم', 'وأنت المؤخر')),
    'المحسن': ('jami', 'محسن يحب الإحسان'),
    'المعطي': ('c', 'bukhari', 3116, 'والله المعطي وأنا القاسم', None),
    'المنان': ('c', 'abudawud', 1495, 'لا إله إلا أنت المنان', ('أنت المنان', 'دعا الله باسمه العظيم'),
               ('اللهم إني أسألك', 'يا حي يا قيوم')),
    'الوتر': ('c', 'bukhari', 6410, 'وتر يحب الوتر', None),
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
    assert {fold(n) for n in NAMES_SUNNAH} == {fold(k) for k in HADITH}, 'HADITH must cover the 18 Sunnah names'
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


def _jami_entry(anchor: str) -> dict:
    """The entry of al-Jami' that holds `anchor`, as printed, with al-Albani's
    grade that stands right under it (not just any grade on the page)."""
    from turath_check import _GRADE, JAMI, CheckError, _search_variants  # noqa: PLC0415
    from lib.turath import page, search  # noqa: PLC0415
    for q in _search_variants(anchor):
        for pid in search(q, JAMI):
            text, meta = page(JAMI, pid)
            span = locate(text, anchor)
            if not span:
                continue
            g = _GRADE.search(text, span[1])
            if not g:
                continue
            prev = text.rfind('[حكم الألباني]', 0, span[0])
            prev = text.find('\n', prev) + 1 if prev >= 0 else 0
            entry = text[prev:g.start()].strip()
            grade, num, where = g.group(1).strip(), to_int(g.group(2)), g.group(3)
            if where != 'صحيح الجامع' or not grade.startswith(('صحيح', 'حسن')):
                raise CheckError(f'al-Albani grades «{anchor}» {grade} ({where} {num}): left out')
            return {'entry': entry, 'page_id': pid, 'meta': meta,
                    'grade': {'grade': grade, 'by': 'الألباني', 'work': 'صحيح الجامع',
                              'number': num, 'jami_page_id': pid}}
    raise CheckError(f'«{anchor}» not found with a grade in al-Jami\'')


def _clean(t: str) -> str:
    t = re.sub(r'⦗[^⦘]*⦘', '', t)
    t = re.sub(r'\(\^?[٠-٩0-9]+\)', '', t)
    t = t.replace('«', '').replace('»', '').replace('"', '')
    return re.sub(r'\s+', ' ', t).strip(' ،,.:')


def sunnah_hadith(name: str, log: list[str]) -> dict:
    """Prove the hadith for one Sunnah name (needs Turath)."""
    from build_ruqya import COLLECTIONS, SAHIHAYN  # noqa: PLC0415
    from turath_check import CheckError, find_hadith, quote_around  # noqa: PLC0415
    spec = {fold(k): v for k, v in HADITH.items()}[fold(name)]
    if spec[0] == 'jami':
        got = _jami_entry(spec[1])
        entry = re.sub(rf'^[{AR_DIGITS}]+\s*-\s*', '', got['entry'])
        log.append(f"  ✓ {name}: al-Jami' p{got['page_id']} — {got['grade']['grade']} "
                   f"(صحيح الجامع {got['grade']['number']}): {entry[:160]}")
        m = got['meta']
        return {'text': _clean(entry), 'book': 'الجامع الصغير وزيادته', 'turath': 21659,
                'page_id': got['page_id'], 'vol': str(m.get('vol', '')), 'page': m.get('page'),
                'grade': got['grade']}
    _, c, n, anchor, grade_anchor, *span_cut = spec
    book, book_name, edition = COLLECTIONS[c]
    found = find_hadith(book, n, anchor, muslim=c == 'muslim')
    if span_cut:
        from turath_check import extract  # noqa: PLC0415
        try:
            text = _clean(extract(found['text'], *span_cut[0]))
        except CheckError:
            text = _clean(extract(found['with_prev'], *span_cut[0]))
    else:
        text = _clean(quote_around(found['text'], found['span']))
    if len(text) <= len(anchor) + 2:
        raise CheckError(f'{name}: no «…» quotation around «{anchor}» in {c} {n}')
    m = found['meta']
    out = {'text': text, 'book': book_name, 'edition': edition, 'n': n, 'turath': book,
           'page_id': found['page_id'], 'vol': str(m.get('vol', '')), 'page': m.get('page')}
    if c not in SAHIHAYN:
        if not grade_anchor:
            raise CheckError(f'{name}: {c} needs a grade')
        from turath_check import albani_grade  # noqa: PLC0415
        tries = grade_anchor if isinstance(grade_anchor, tuple) else (grade_anchor,)
        misses = []
        for ga in tries:
            try:
                out['grade'] = albani_grade(ga)
                break
            except CheckError as e:
                if 'left out' in str(e):
                    raise
                misses.append(str(e))
        else:
            # Not in al-Jami': this edition prints al-Albani's grade under each
            # hadith («[حكم الألباني]: صحيح»); the first one after the anchor is
            # this hadith's own.
            g = re.search(r'\[حكم الألباني\]\s*:?\s*([^\n\[]+)', found['text'][found['span'][1]:])
            if not g:
                raise CheckError('; '.join(misses) + ', and none printed under the hadith')
            grade = g.group(1).strip()
            if not grade.startswith(('صحيح', 'حسن')):
                raise CheckError(f'al-Albani grades {c} {n} {grade}: left out')
            out['grade'] = {'grade': grade, 'by': 'الألباني', 'work': book_name, 'number': n,
                            'under_hadith': True}
    g = out.get('grade')
    log.append(f"  ✓ {name}: {c} {n} p{found['page_id']}"
               f"{' — ' + g['grade'] + ' (' + g['work'] + ' ' + str(g['number']) + ')' if g else ''}: {text[:160]}")
    return out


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

    from turath_check import CheckError  # noqa: PLC0415
    hadith, log, errors = {}, [], []
    for w in printed_s:
        try:
            hadith[w] = sunnah_hadith(w, log)
        except CheckError as e:
            errors.append(f'✗ {w}: {e}')
    print('\n'.join(log))
    if errors:
        raise SystemExit('\n'.join(errors))

    names = []
    for i, w in enumerate(printed_q):
        names.append({'n': i + 1, 'name': w, 'from': 'quran', **{'ayah': ayat[NAMES_QURAN[i]]}})
    for i, (w, d) in enumerate(pairs):
        src = footnotes.get(to_int(d))
        if not src:
            raise SystemExit(f'✗ no footnote {d} for {w}')
        names.append({'n': 82 + i, 'name': w, 'from': 'sunnah', 'source': src, 'hadith': hadith[w]})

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
