"""Check that every quoted source in the bundled assets is really on its page.

A builder proves its quotes when it runs; this re-proves the SHIPPED files
later, against the source itself, so a hand edit, a merge or a bad rebuild
cannot slip a wording or a page number past us.

    python tool/check_citations.py                # all checkers
    python tool/check_citations.py tashjeer       # one family
    python tool/check_citations.py --offline      # cached pages only

What is checked:
  tashjeer  assets/knowledge_trees/*.json — each node's «quote» on Turath page
            `pg` (or the next/previous page: a quote may run across) of the
            node's source book.
  ruqya     assets/ruqya/ruqya.json — each hadith text on its first
            reference's page, each scholar's quote on its page, each ayah
            equal to the app's mushaf.

Wordings are compared as letter skeletons (lib.arabic.skeleton after NFKC):
harakat, punctuation, spacing, digits and footnote calls do not matter;
letters do. Text in [brackets] is the editor's and is ignored on both sides.
Pages come from tool/.cache/turath (fetched once if missing).
Exit 1 if anything is not found.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
import unicodedata
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from lib import turath  # noqa: E402
from lib.arabic import expand_honorifics, skeleton  # noqa: E402
from lib.quran import uthmani  # noqa: E402

ROOT = Path(__file__).resolve().parents[1]


def sk(s: str) -> str:
    s = unicodedata.normalize('NFKC', expand_honorifics(s))  # honorific ligatures → words
    s = re.sub(r'\[[^\]]*\]', ' ', s)             # editor's insertions
    s = re.sub(r'⦗[^⦘]*⦘', ' ', s)                # inline page marks
    return skeleton(s)


class Offline(Exception):
    pass


_OFFLINE = False


def page_sk(book: int, pg: int, footnotes: bool = False) -> str:
    if _OFFLINE:
        key = turath.CACHE / f'page_book_id{book}_pg{pg}.json'
        if not key.exists():
            raise Offline(f'{book}/{pg} not cached')
    text, _ = turath.page(book, pg, footnotes=footnotes)
    return sk(text)


def window(book: int, pg: int, footnotes: bool = False) -> str:
    """Pages pg-1 … pg+1 joined: a quote may begin or end across a page."""
    parts = []
    for p in (pg - 1, pg, pg + 1):
        if p < 1:
            continue
        try:
            parts.append(page_sk(book, p, footnotes))
        except Offline:
            raise
        except Exception:  # past the book's end
            pass
    return ''.join(parts)


def fragments(quote: str) -> list[str]:
    """The quoted runs: «…» and «...» mark omissions; very short runs say nothing."""
    out = []
    for frag in re.split(r'…|\.\.\.', quote):
        s = sk(frag)
        if len(s) >= 8:
            out.append(s)
    return out


def missing(quote: str, hay: str) -> list[str]:
    return [f for f in fragments(quote) if f not in hay]


# ------------------------------------------------------------------ checkers

def check_tashjeer() -> tuple[int, list[str]]:
    n, bad = 0, []
    for f in sorted((ROOT / 'assets/knowledge_trees').glob('*.json')):
        d = json.loads(f.read_text(encoding='utf-8'))
        if not isinstance(d, dict) or 'nodes' not in d:
            continue
        books = {}
        for s in d.get('sources', []):
            m = re.search(r'/book/(\d+)', s.get('url', ''))
            if m:
                books[s['id']] = int(m.group(1))
        for node in d['nodes']:
            q, pg = node.get('quote'), node.get('pg')
            if not q or not pg:
                continue
            book = books.get(node.get('source_ref_id')) or d.get('turath_book_id')
            if not book:
                bad.append(f'{f.name}:{node["id"]}: no source book')
                continue
            n += 1
            try:
                miss = missing(q, window(book, pg))
                if miss:  # the editor's notes hold some author text in this or that edition
                    miss = missing(q, window(book, pg, footnotes=True))
            except Offline as e:
                bad.append(f'{f.name}:{node["id"]}: {e}')
                continue
            if miss:
                bad.append(f'{f.name}:{node["id"]} (book {book} pg {pg}): not found «{miss[0][:40]}…»')
    return n, bad


def check_ruqya() -> tuple[int, list[str]]:
    d = json.loads((ROOT / 'assets/ruqya/ruqya.json').read_text(encoding='utf-8'))
    quran = uthmani()
    n, bad = 0, []
    for s in d['sections']:
        for i in s['items']:
            for a in i.get('ayat', []):
                n += 1
                if quran.get((a['s'], a['a'])) != a['t']:
                    bad.append(f'ruqya:{i["id"]}: {a["s"]}:{a["a"]} differs from the mushaf')
            refs = i.get('refs') or []
            for field in ('text', 'how'):
                if i.get(field) and refs:
                    n += 1
                    r = refs[0]
                    try:
                        if missing(i[field], window(r['turath'], r['page_id'])):
                            bad.append(f'ruqya:{i["id"]}: {field} not on {r["book"]} page {r["page_id"]}')
                    except Offline as e:
                        bad.append(f'ruqya:{i["id"]}: {e}')
            for q in i.get('quotes', []):
                n += 1
                try:
                    if missing(q['quote'], window(q['turath'], q['page_id'], footnotes=True)):
                        bad.append(f'ruqya:{i["id"]}: quote not on {q["name"]} page {q["page_id"]}')
                except Offline as e:
                    bad.append(f'ruqya:{i["id"]}: {e}')
    return n, bad


CHECKERS = {'tashjeer': check_tashjeer, 'ruqya': check_ruqya}


def main() -> int:
    global _OFFLINE
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('only', nargs='*', help=' | '.join(CHECKERS))
    ap.add_argument('--offline', action='store_true', help='use cached pages only')
    args = ap.parse_args()
    _OFFLINE = args.offline
    unknown = [o for o in args.only if o not in CHECKERS]
    if unknown:
        ap.error(f'unknown checker(s): {unknown}; choose from {list(CHECKERS)}')
    failed = 0
    for name in args.only or CHECKERS:
        n, bad = CHECKERS[name]()
        print(f'{name}: {n - len(bad)}/{n} citations found')
        for b in bad:
            print('  ✗', b)
        failed += len(bad)
    return 1 if failed else 0


if __name__ == '__main__':
    sys.exit(main())
