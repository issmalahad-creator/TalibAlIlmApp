"""Turath lookups that prove a citation instead of trusting it.

Used by tool/ruqya/build_ruqya.py. Every function either returns text that was
found in the named book, or raises CheckError: nothing is typed from memory.

Pages and searches are cached in tool/.cache/turath (the same folder the
knowledge-tree builders use), so a rebuild works offline once fetched.
"""
from __future__ import annotations

import hashlib
import json
import re
import time
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CACHE = ROOT / 'tool/.cache/turath'

AR_DIGITS = '٠١٢٣٤٥٦٧٨٩'


class CheckError(Exception):
    pass


def ar_num(n: int) -> str:
    return ''.join(AR_DIGITS[int(c)] for c in str(n))


def to_int(ar: str) -> int:
    return int(''.join(str(AR_DIGITS.index(c)) if c in AR_DIGITS else c for c in ar))


# --------------------------------------------------------------------- fetch

def get(path: str, **params) -> dict:
    query = urllib.parse.urlencode({**params, 'ver': 3})
    key = path + '_' + hashlib.sha1(query.encode('utf-8')).hexdigest()[:16]
    if path == 'page':
        key = f"page_book_id{params['book_id']}_pg{params['pg']}"
    f = CACHE / f'{key}.json'
    if f.exists():
        return json.loads(f.read_text(encoding='utf-8'))
    req = urllib.request.Request(f'https://api.turath.io/{path}?{query}',
                                 headers={'User-Agent': 'Mozilla/5.0'})
    for attempt in range(7):
        try:
            with urllib.request.urlopen(req, timeout=40) as r:
                data = json.loads(r.read().decode('utf-8'))
            break
        except Exception as e:
            if attempt == 6:
                raise
            # 429 = the library asks us to slow down: wait properly
            time.sleep((15 if getattr(e, 'code', None) == 429 else 2) * (attempt + 1))
    CACHE.mkdir(parents=True, exist_ok=True)
    f.write_text(json.dumps(data, ensure_ascii=False), encoding='utf-8')
    time.sleep(0.8)  # be gentle with the library
    return data


def page(book: int, page_id: int, footnotes: bool = False) -> tuple[str, dict]:
    """Page text; without the editor's footnotes (below «_________») unless asked."""
    d = get('page', book_id=book, pg=page_id)
    meta = d.get('meta') or {}
    if isinstance(meta, str):
        meta = json.loads(meta)
    text = html_to_text(d.get('text') or '')
    if not footnotes:
        text = text.split('_________')[0]
    return text, meta


def html_to_text(s: str) -> str:
    s = re.sub(r'<[^>]+>', '', s)
    return (s.replace('&quot;', '"').replace('&amp;', '&')
             .replace('&lt;', '<').replace('&gt;', '>'))


def search(q: str, book: int) -> list[int]:
    """page_ids of the hits for q inside one book."""
    d = get('search', q=q, book=book)
    out = []
    for r in d.get('data', []):
        m = json.loads(r['meta']) if isinstance(r['meta'], str) else r['meta']
        out.append(int(m['page_id']))
    return out


# ------------------------------------------------------------- normalisation

_MARKS = re.compile('[ؐ-ًؚ-ٰٟۖ-ۭـ]')
_FOLD = str.maketrans({'أ': 'ا', 'إ': 'ا', 'آ': 'ا', 'ٱ': 'ا', 'ى': 'ي',
                       'ة': 'ه', 'ؤ': 'و', 'ئ': 'ي', 'ء': ''})


def _fold_char(ch: str) -> str:
    if _MARKS.match(ch):
        return ''
    ch = ch.translate(_FOLD)
    if ch.isalpha():
        return ch
    return ' '


def fold(s: str) -> str:
    """Letters only, one space between words: for comparing wordings."""
    return re.sub(r' +', ' ', ''.join(_fold_char(c) for c in s)).strip()


def fold_with_map(s: str) -> tuple[str, list[int]]:
    """fold(s) plus, for every folded char, its index in s."""
    out, idx = [], []
    for i, c in enumerate(s):
        f = _fold_char(c)
        if f == ' ':
            if out and out[-1] == ' ':
                continue
        elif not f:
            continue
        out.append(f)
        idx.append(i)
    return ''.join(out), idx


def locate_all(text: str, quote: str) -> list[tuple[int, int]]:
    """Every span (start, end) of quote inside text, comparing folded wordings."""
    ft, m = fold_with_map(text)
    fq = fold(quote)
    out: list[tuple[int, int]] = []
    if not fq:
        return out
    k = ft.find(fq)
    while k >= 0:
        end = m[k + len(fq) - 1] + 1
        while end < len(text) and (_MARKS.match(text[end]) or text[end] == 'ء'):
            end += 1  # keep the last letter's harakat (and a final hamza)
        out.append((m[k], end))
        k = ft.find(fq, k + 1)
    return out


def locate(text: str, quote: str) -> tuple[int, int] | None:
    spans = locate_all(text, quote)
    return spans[0] if spans else None


# --------------------------------------------------------- hadith by number

# A hadith starts a line: «٥٧٤٣ - حدثنا…»; Muslim prints «٤٦ - (٢١٩١) …» and
# continues a hadith's other chains with «(٢١٩١) …» or «(…)» lines.
# Muslim's edition also prints the hadith's number inside its kitab («٤٦»);
# we keep it, because the edition sometimes repeats a main number.
_MUSLIM = re.compile(r'(?m)^\s*(?:([٠-٩]+)\s*-\s*)?\(([٠-٩]+)\)')
_PLAIN = re.compile(r'(?m)^\s*([٠-٩]+)\s*-\s')


def markers(text: str, muslim: bool) -> list[tuple[int, int, int | None]]:
    if muslim:
        return [(m.start(), to_int(m.group(2)), to_int(m.group(1)) if m.group(1) else None)
                for m in _MUSLIM.finditer(text)]
    return [(m.start(), to_int(m.group(1)), None) for m in _PLAIN.finditer(text)]


def hadith_number_at(book: int, page_id: int, pos: int, muslim: bool) -> tuple[int, int | None] | None:
    """(number, Muslim's in-kitab number) of the hadith running at pos."""
    text, _ = page(book, page_id)
    before = [(n, sub) for p, n, sub in markers(text, muslim) if p <= pos]
    pages_back = 0
    while not before and pages_back < 3:  # the hadith began on an earlier page
        pages_back += 1
        before = [(n, sub) for _, n, sub in markers(page(book, page_id - pages_back)[0], muslim)]
    if not before:
        return None
    n, sub = before[-1]
    if sub is None:  # «(٢١٩١)» continuing a hadith: its sub number is on an earlier line
        for m in reversed(before):
            if m[0] == n and m[1] is not None:
                sub = m[1]
                break
    return n, sub


def _search_variants(anchor: str) -> list[str]:
    words = fold(anchor).split()
    out = [' '.join(words)]
    for n in (5, 4, 3):
        if len(words) > n:
            out.append(' '.join(words[:n]))
            out.append(' '.join(words[-n:]))
    return list(dict.fromkeys(out))


def find_hadith(book: int, number: int, anchor: str, muslim: bool = False) -> dict:
    """Find `anchor` inside hadith `number` of `book`, or raise CheckError."""
    seen: list[str] = []
    for q in _search_variants(anchor):
        for pid in search(q, book):
            text, meta = page(book, pid)
            for span in locate_all(text, anchor):  # a chapter title may repeat the words
                found = hadith_number_at(book, pid, span[0], muslim)
                seen.append(f'{pid}:{found}')
                if found and found[0] == number:
                    # the page before too: a hadith may start there
                    prev, _ = page(book, pid - 1)
                    return {'page_id': pid, 'text': text, 'span': span, 'meta': meta,
                            'sub': found[1], 'with_prev': prev + '\n' + text}
    raise CheckError(f'book {book}: «{anchor}» not found in hadith {number} '
                     f'(found at page:number {seen or "nowhere"})')


def quote_around(text: str, span: tuple[int, int]) -> str:
    """The «…» quotation that contains span, or the span itself."""
    a, b = span
    open_ = text.rfind('«', 0, a + 1)
    close_prev = text.rfind('»', 0, a)
    close = text.find('»', b - 1)
    if open_ >= 0 and open_ > close_prev and close >= 0:
        inner = text[open_ + 1:close]
        if '«' not in inner and len(inner) < 900:
            return inner.strip()
    return text[a:b].strip()


def extract(text: str, start: str, end: str | None) -> str:
    """Source text from `start` through `end` (both located by wording)."""
    s = locate(text, start)
    if not s:
        raise CheckError(f'«{start}» not on the page')
    if not end:
        return quote_around(text, s)
    e = locate(text[s[1]:], end)  # the end words after the start words…
    if e:
        return text[s[0]:s[1] + e[1]].strip()
    e = locate(text[s[0]:], end)  # …or overlapping them (a one-phrase dua)
    if not e:
        raise CheckError(f'«{end}» not after «{start}»')
    return text[s[0]:s[0] + e[1]].strip()


# ------------------------------------------------- al-Albani's grade (Jami')

JAMI = 21659  # الجامع الصغير وزيادته، with «[حكم الألباني]» under every hadith
_GRADE = re.compile(r'\[حكم الألباني\]\s*\(([^)]+)\)\s*انظر حديث رقم:\s*([٠-٩]+)\s*في\s*(صحيح الجامع|ضعيف الجامع)')


def albani_grade(anchor: str) -> dict:
    for q in _search_variants(anchor):
        for pid in search(q, JAMI):
            text, _ = page(JAMI, pid)
            if not locate(text, anchor):
                continue
            m = _GRADE.search(text)
            if not m:
                continue
            grade, num, where = m.group(1).strip(), to_int(m.group(2)), m.group(3)
            if where != 'صحيح الجامع' or not (grade.startswith('صحيح') or grade.startswith('حسن')):
                raise CheckError(f'al-Albani grades «{anchor}» {grade} ({where} {num}): left out')
            return {'grade': grade, 'by': 'الألباني', 'work': 'صحيح الجامع', 'number': num,
                    'jami_page_id': pid}
    raise CheckError(f'no grade by al-Albani found for «{anchor}»')


# ----------------------------------------------------- a scholar's own words

def scholar_quote(book: int, page_id: int, quote: str) -> dict:
    text, meta = page(book, page_id, footnotes=True)  # a scholar may speak in a note
    if not locate(text, quote):
        raise CheckError(f'book {book} page {page_id}: «{quote[:40]}…» not found')
    return {'meta': meta, 'text': text}


# al-Albani's «تخريج الكلم الطيب» (Turath 327): «١٢٤ - (صحيح) وعن …» — used when
# a hadith is not in al-Jami' al-Saghir.
KALIM = 327
_KALIM_ENTRY = re.compile(r'(?m)^\s*([٠-٩]+)\s*-\s*\(([^)]+)\)')


def albani_grade_kalim(anchor: str) -> dict:
    for q in _search_variants(anchor):
        for pid in search(q, KALIM):
            text, _ = page(KALIM, pid)
            span = locate(text, anchor)
            if not span:
                continue
            entries = [m for m in _KALIM_ENTRY.finditer(text) if m.start() <= span[0]]
            if not entries:
                continue
            m = entries[-1]
            grade, num = m.group(2).strip(), to_int(m.group(1))
            if not (grade.startswith('صحيح') or grade.startswith('حسن')):
                raise CheckError(f'al-Albani grades «{anchor}» {grade} (الكلم الطيب {num}): left out')
            return {'grade': grade, 'by': 'الألباني', 'work': 'تخريج الكلم الطيب', 'number': num,
                    'kalim_page_id': pid}
    raise CheckError(f'no grade by al-Albani in تخريج الكلم الطيب for «{anchor}»')
