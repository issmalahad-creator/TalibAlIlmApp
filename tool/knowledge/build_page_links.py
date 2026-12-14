#!/usr/bin/env python3
"""D3 (docs/WINDOWS_DESKTOP_PLAN.md) — which tree nodes cite a page.

The reverse of «every node opens its page»: for each book page id that a
shipped tree points at, the nodes that point there, so the Turath reader
can show «في التشجيرات» under that page. Built only from the shipped trees
(no network, no new words):

  - a mushajjar node with a `pg` in its tree's `turath_book_id`;
  - a Zad al-Mustaqni' chapter: its al-Rawd page, its Zad page, and the
    larger commentaries it links (الشرح الممتع، حاشية ابن قاسم);
  - a Zad ruling: its Zad page and its al-Rawd page.

    python tool/knowledge/build_page_links.py           # writes the asset
    python tool/knowledge/build_page_links.py --check   # fails if stale

Output: assets/knowledge_trees/page_links.json, kept small (it is bundled):
  {"version": 1,
   "trees": [[asset, tree title], ...],
   "pages": {"<book_id>:<pg>": [[tree #, node id, label, kind, open], ...]}}
  kind: t (mushajjar node) | c (fiqh chapter) | m (fiqh ruling)
  open: the node a mushajjar opens as its trunk, or a ruling's chapter id
  label: the node's title; a ruling's first words (its text is in the tree)
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
TREES = ROOT / 'assets/knowledge_trees'
OUT = TREES / 'page_links.json'


def tashjeer_links():
    index = json.loads((TREES / 'tashjeer_index.json').read_text(encoding='utf-8'))
    for entry in index['trees']:
        asset = entry['asset']
        tree = json.loads((ROOT / asset).read_text(encoding='utf-8'))
        book = tree.get('turath_book_id')
        if not book:
            continue
        has_children = {n['parent'] for n in tree['nodes'] if n.get('parent')}
        for n in tree['nodes']:
            if n.get('pg') is None:
                continue
            # the screen opens a branch as its trunk; a leaf opens inside its parent
            focus = n['id'] if n['id'] in has_children else n.get('parent')
            yield (book, n['pg']), {
                'asset': asset, 'tree': tree['title'], 'node': n['id'], 'title': n['title'],
                'kind': 'tashjeer', **({'focus': focus} if focus else {}),
            }


def fiqh_links():
    index = json.loads((TREES / 'index.json').read_text(encoding='utf-8'))
    for entry in index['trees']:
        asset = entry['asset']
        tree = json.loads((ROOT / asset).read_text(encoding='utf-8'))
        zad = tree['sources']['zad']['turath_id']
        rawd = tree['sources']['rawd']['turath_id']
        for c in tree['chapters']:
            chapter = {'asset': asset, 'tree': tree['title'], 'node': c['id'], 'title': c['title'],
                       'kind': 'fiqh_chapter', 'chapter': c['id']}
            yield (rawd, c['sharh']['page']), chapter
            if c.get('zad_page'):
                yield (zad, c['zad_page']), chapter
            for m in c.get('more', []):
                if m.get('page'):
                    yield (m['turath_id'], m['page']), chapter
            for m in c['masail']:
                masala = {'asset': asset, 'tree': tree['title'], 'node': m['id'], 'title': m['text'],
                          'kind': 'fiqh_masala', 'chapter': c['id']}
                if m.get('page'):
                    yield (zad, m['page']), masala
                if m.get('rawd_page'):
                    yield (rawd, m['rawd_page']), masala


KIND = {'tashjeer': 't', 'fiqh_chapter': 'c', 'fiqh_masala': 'm'}


def label(text, words=8):
    w = text.rstrip('.،:').split(' ')
    return ' '.join(w) if len(w) <= words else ' '.join(w[:words]) + '…'


def build():
    trees: list[list[str]] = []
    pages: dict[str, list] = {}
    for (book, pg), link in [*tashjeer_links(), *fiqh_links()]:
        key = [link['asset'], link['tree']]
        if key not in trees:
            trees.append(key)
        t = trees.index(key)
        kind = KIND[link['kind']]
        row = [t, link['node'], label(link['title']) if kind == 'm' else link['title'], kind,
               link.get('focus') if kind == 't' else (link['chapter'] if kind == 'm' else None)]
        rows = pages.setdefault(f'{book}:{pg}', [])
        if all(r[0] != t or r[1] != row[1] for r in rows):
            rows.append(row if row[4] is not None else row[:4])
    ordered = dict(sorted(pages.items(), key=lambda kv: tuple(map(int, kv[0].split(':')))))
    return json.dumps({'version': 1, 'trees': trees, 'pages': ordered}, ensure_ascii=False, separators=(',', ':')) + '\n'


def main():
    text = build()
    if '--check' in sys.argv:
        shipped = OUT.read_text(encoding='utf-8') if OUT.exists() else ''
        if shipped != text:
            print(f'{OUT.relative_to(ROOT)} is stale: run tool/knowledge/build_page_links.py')
            sys.exit(1)
        print('page_links.json matches the trees')
        return
    OUT.write_text(text, encoding='utf-8')
    data = json.loads(text)
    n = sum(len(v) for v in data['pages'].values())
    print(f'{OUT.relative_to(ROOT)}: {len(data["pages"])} pages, {n} links ({len(text) // 1024} KB)')


if __name__ == '__main__':
    main()
