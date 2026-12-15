"""Arabic text helpers shared by the tool/ builders.

fold() compares wordings: diacritics, tatweel and Quranic marks dropped, alif /
ya / ta-marbuta / hamza seats unified, punctuation to single spaces. locate()
finds a quote in a page and returns the span in the ORIGINAL text, so the
vocalised wording can be cut out as printed.
"""
from __future__ import annotations

import re

AR_DIGITS = '٠١٢٣٤٥٦٧٨٩'


def ar_num(n: int) -> str:
    return ''.join(AR_DIGITS[int(c)] for c in str(n))


def to_int(ar: str) -> int:
    return int(''.join(str(AR_DIGITS.index(c)) if c in AR_DIGITS else c for c in ar))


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


def skeleton(s: str) -> str:
    """fold() without spaces: for quotes whose punctuation/spacing was cleaned."""
    return fold(s).replace(' ', '')


# Honorific ligatures (U+FD40–FD4F, FDFE, FDFF) have no Unicode decomposition,
# so NFKC leaves them: the builders write them out as these words.
HONORIFICS = {
    0xFD40: 'رحمه الله', 0xFD41: 'رضي الله عنه', 0xFD42: 'رضي الله عنها',
    0xFD43: 'رضي الله عنهم', 0xFD44: 'رضي الله عنهما', 0xFD45: 'رضي الله عنهن',
    0xFD46: 'صلى الله عليه وآله', 0xFD47: 'عليه السلام', 0xFD48: 'عليهم السلام',
    0xFD49: 'عليهما السلام', 0xFD4A: 'عليه الصلاة والسلام', 0xFD4B: 'قدس سره',
    0xFD4C: 'صلى الله عليه وآله وسلم', 0xFD4D: 'عليها السلام', 0xFD4E: 'تبارك وتعالى',
    0xFD4F: 'رحمهم الله', 0xFDFE: 'سبحانه وتعالى', 0xFDFF: 'عز وجل',
}


def expand_honorifics(text: str) -> str:
    return ''.join(f' {HONORIFICS[ord(c)]} ' if ord(c) in HONORIFICS else c for c in text)
