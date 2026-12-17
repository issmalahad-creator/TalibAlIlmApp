"""Turath lookups that prove a citation instead of trusting it.

Used by tool/ruqya/build_ruqya.py. Every function either returns text that was
found in the named book, or raises CheckError: nothing is typed from memory.

Pages and searches are cached in tool/.cache/turath (the same folder the
knowledge-tree builders use), so a rebuild works offline once fetched.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from lib.arabic import (_MARKS, AR_DIGITS, ar_num, fold, fold_with_map,  # noqa: E402,F401
                        locate, locate_all, to_int)
from lib.turath import CACHE, get, html_to_text, page, search  # noqa: E402,F401


class CheckError(Exception):
    pass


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


# ------------------------------------------------------ the whole hadith

# Lines that end a hadith in these editions: the next chapter title, al-Albani's
# grade (Abu Dawud, Ibn Majah), or Muhammad Fu'ad Abd al-Baqi's glossary notes
# under a Muslim hadith («(سليم) أي لديغ»).
_STOP_LINE = re.compile(r'^\s*(?:\[حكم الألباني\]|\[تعليق|\((?![٠-٩]+\))[^)\n]{1,40}\)\s|[٠-٩]+\s*-?\s*م\s*-)')


def _past(lines, i, at):
    """True once line i lies after the anchor (a blank line before it may be a page break)."""
    return sum(len(x) + 1 for x in lines[:i]) > at


def full_hadith(book: int, number: int, found: dict, muslim: bool = False) -> str:
    """The whole hadith `number` (its story, from its own number to the next
    one), read across the page before and the two after the anchor's page."""
    pid = found['page_id']
    parts = [page(book, p)[0].rstrip() for p in (pid - 1, pid, pid + 1, pid + 2)]
    joined = '\n'.join(parts)
    # printed-page markers («⦗٢٠٨١⦘» with blank lines around) become spaces of
    # the same length, so they neither end the hadith nor move the anchor
    joined = re.sub(r'\s*⦗[^⦘]*⦘\s*', lambda m: ' ' * len(m.group(0)), joined)
    at = len(parts[0]) + 1 + found['span'][0]
    ms = markers(joined, muslim)
    starts = [m for m in ms if m[0] <= at and m[1] == number]
    if not starts:
        raise CheckError(f'book {book}: no start of hadith {number} before the anchor')
    start = starts[-1][0]
    if muslim and starts[-1][2] is None:  # a «(٢٢٠١)» continuation: its first line is earlier
        first = [m for m in ms if m[0] <= start and m[1] == number and m[2] is not None]
        start = first[-1][0] if first else start
    nxt = [m[0] for m in ms if m[0] > start]
    if muslim:  # stop at the next chain, even of the same number
        nxt = [p for p in nxt if p > at] or nxt
    end = nxt[0] if nxt else len(joined)
    lines = joined[start:end].split('\n')
    keep = [lines[0]]
    for i, line in enumerate(lines[1:], 1):
        f = fold(line)
        if (f.startswith(('باب', 'كتاب')) or _STOP_LINE.match(line)
                or (muslim and not line.strip() and keep[-1].strip() and _past(lines, i, at - start))):
            break
        keep.append(line)
    body = '\n'.join(keep)
    body = re.sub(r'(?m)^\s*\[الحديث[^\]]*\]\s*$', '', body)
    if not locate(body, joined[at:found['span'][1] + len(parts[0]) + 1]):
        raise CheckError(f'book {book}: hadith {number} cut before its anchor')
    if len(body) > 7000:
        raise CheckError(f'book {book}: hadith {number} runs {len(body)} chars (end not found)')
    body = re.sub(r'^\s*[٠-٩]+\s*-\s*(?:\([٠-٩]+\)\s*)?', '', body)  # its own number
    return body.strip()


# -------------------------------------- a commentary passage (sharh) by words

SHARH = {
    1711: ('شرح النووي على صحيح مسلم', 'النووي'),
    1673: ('فتح الباري شرح صحيح البخاري', 'ابن حجر العسقلاني'),
}


def sharh_quote(book: int, start: str, end: str, query: str | None = None,
                page_id: int | None = None) -> dict:
    """The commentator's words from `start` through `end`, on one page
    (the given page_id, or the first search hit that holds `start`)."""
    seen = []
    queries = [None] if page_id else ([fold(query)] if query else []) + _search_variants(start)
    for q in queries:
        for pid in ([page_id] if page_id else search(q, book)):
            text, meta = page(book, pid)
            if not locate(text, start):
                seen.append(pid)
                continue
            quote = extract(text, start, end)
            if len(quote) > 2200:
                raise CheckError(f'sharh {book} page {pid}: «{start[:30]}…» runs {len(quote)} chars')
            return {'page_id': pid, 'meta': meta, 'text': quote}
    raise CheckError(f'sharh {book}: «{start[:40]}» not found (pages tried {seen[:8]})')
