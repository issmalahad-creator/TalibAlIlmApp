"""Offline tests for the mushajjarat: the tree data (tool/knowledge/tashjeer_trees.py)
and the shipped assets (assets/knowledge_trees/) must agree.

The quotes themselves are proven against Turath by build_tashjeer.py when it runs
and by check_citations.py later; these tests need no network and catch a tree
edited without a rebuild, or an asset edited by hand.
"""
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'tool/knowledge'))

from tashjeer_trees import TREES  # noqa: E402

ASSETS = ROOT / 'assets/knowledge_trees'


def _asset(tid):
    return json.loads((ASSETS / f'tashjeer_{tid}.json').read_text(encoding='utf-8'))


def test_every_tree_is_well_formed():
    for tid, spec in TREES.items():
        ids = [n[0] for n in spec['nodes']]
        assert len(ids) == len(set(ids)), f'{tid}: duplicate node id'
        roots = [n for n in spec['nodes'] if n[1] is None]
        assert len(roots) == 1, f'{tid}: {len(roots)} roots'
        for n in spec['nodes']:
            assert n[1] is None or n[1] in ids, f'{tid}/{n[0]}: unknown parent {n[1]}'
            extra = n[6] if len(n) > 6 else {}
            for t in extra.get('opens', []):
                assert t in TREES, f'{tid}/{n[0]}: opens unknown tree {t}'
        for key in ('title', 'science', 'book_id', 'source', 'nodes'):
            assert key in spec, f'{tid}: no {key}'


def test_shipped_trees_match_the_data():
    for tid, spec in TREES.items():
        a = _asset(tid)
        assert (a['id'], a['title'], a['science'], a['turath_book_id']) == \
            (tid, spec['title'], spec['science'], spec['book_id']), tid
        assert a['sources'] == [spec['source']], f'{tid}: source differs'
        assert a.get('hadith') == spec.get('hadith'), f'{tid}: hadith number differs'
        got = [(n['id'], n['parent'], n['rel'], n['title']) for n in a['nodes']]
        want = [tuple(n[:4]) for n in spec['nodes']]
        assert got == want, f'{tid}: nodes differ from the data, rebuild it'
        for n, s in zip(a['nodes'], spec['nodes']):
            quoted = s[4] is not None
            assert bool(n['quote']) == quoted, f'{tid}/{n["id"]}: quote present={bool(n["quote"])}'
            if quoted:
                assert n['locator'] and 'pg' in n, f'{tid}/{n["id"]}: no page'
            extra = s[6] if len(s) > 6 else {}
            for k, v in extra.items():
                assert n.get(k) == v, f'{tid}/{n["id"]}: {k} differs'


def test_index_lists_every_tree_once():
    idx = json.loads((ASSETS / 'tashjeer_index.json').read_text(encoding='utf-8'))
    ids = [r['id'] for r in idx['trees']]
    assert sorted(ids) == sorted(TREES), 'index and data list different trees'
    for r in idx['trees']:
        assert r['nodes'] == len(TREES[r['id']]['nodes']), f'{r["id"]}: node count'
        assert (ROOT / r['asset']).exists(), r['asset']
