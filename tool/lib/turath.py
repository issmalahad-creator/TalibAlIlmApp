"""A cached, polite client for api.turath.io (v3).

Every page and search is stored in tool/.cache/turath (gitignored), so a
rebuild works offline once fetched. HTTP 429 backs off for real.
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
