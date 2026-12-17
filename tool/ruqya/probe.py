#!/usr/bin/env python3
"""Print Turath pages so a failing ruqya item can be fixed by reading its
source (cloud sessions can't reach turath.io; this runs on Actions).

Lines of tool/ruqya/probe_queries.txt:
    search <book> <words…>   → page ids whose text holds the words, with context
    page <book> <page_id>    → the whole page text (pagefn: with footnotes)
    global <words…>          → hits across the whole library (book ids and names)
    fetch <book> <from> <to> → fetch pages into the cache, print nothing
"""
from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from lib.arabic import fold, locate_all  # noqa: E402
import json  # noqa: E402
from lib.turath import get, page, search  # noqa: E402

sys.stdout.reconfigure(encoding='utf-8')
Q = Path(__file__).with_name('probe_queries.txt')

for line in Q.read_text(encoding='utf-8').splitlines():
    parts = line.split()
    if not parts or parts[0].startswith('#'):
        continue
    print(f'\n===== {line}')
    try:
        if parts[0] == 'global':
            d = get('search', q=fold(' '.join(parts[1:])))
            print('keys:', list(d.keys()))
            for r in d.get('data', [])[:15]:
                m = json.loads(r['meta']) if isinstance(r.get('meta'), str) else r.get('meta')
                print('--', {k: v for k, v in r.items() if k not in ('meta', 'snip', 'text')},
                      m, (r.get('snip') or r.get('text') or '')[:200].replace('\n', ' '))
        elif parts[0] == 'fetch':
            for pid in range(int(parts[2]), int(parts[3]) + 1):
                page(int(parts[1]), pid)
            print('fetched')
        elif parts[0] in ('page', 'pagefn'):
            text, meta = page(int(parts[1]), int(parts[2]), footnotes=parts[0] == 'pagefn')
            print(f"[vol {meta.get('vol')} page {meta.get('page')}]")
            print(text)
        else:
            book, words = int(parts[1]), ' '.join(parts[2:])
            for pid in search(fold(words), book)[:6]:
                text, meta = page(book, pid)
                spans = locate_all(text, words)
                print(f'-- page_id {pid} [vol {meta.get("vol")} page {meta.get("page")}] matches={len(spans)}')
                for a, b in spans[:2]:
                    print('   …' + text[max(0, a - 300):b + 300].replace('\n', ' ⏎ ') + '…')
    except Exception as e:  # keep going: one bad line shouldn't hide the rest
        print(f'ERROR {type(e).__name__}: {e}')
