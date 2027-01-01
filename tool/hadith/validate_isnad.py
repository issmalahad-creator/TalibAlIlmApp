#!/usr/bin/env python3
"""Check a hadith isnad records file (format: .claude/skills/hadith-isnad-research/RECORD_FORMAT.md).

Offline: this checks the SHAPE and the rules (every chain reaches the
Prophet ﷺ, every fact has a Turath book and page, every grade has a named
grader, no weak grade in content). It does not fetch pages; proving each quote
on its page is check_citations.py's job once the records ship as an asset.

    python tool/hadith/validate_isnad.py records.json          # exit 1 on any error
    python tool/hadith/validate_isnad.py records.json --stats  # graph numbers too
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'tool/ruqya'))
from build_ruqya import COLLECTIONS, SAHIHAYN  # noqa: E402

# The six books (+ Ahmad, already used by the Ruqya builder). An-Nasa'i has no
# Turath edition in COLLECTIONS yet: a record using it must still give its book id.
KNOWN = {'bukhari', 'muslim', 'abudawud', 'tirmidhi', 'nasai', 'ibnmajah', 'ahmad'}
PROPHET = 'prophet'
STATUSES = {'draft', 'proven', 'reviewed'}

# Words that mean "not authentic": such a hadith stays out of content.
_WEAK = re.compile(r'ضعيف|واه|موضوع|باطل|لا أصل له|لا يصح|منكر|مكذوب|شاذ')
# A grade must come from a scholar, never from a model.
_MACHINE = re.compile(r'\b(ai|a\.i\.|model|claude|gpt|llm)\b|ذكاء اصطناعي|الذكاء الاصطناعي', re.I)


def _page_ok(v, status: str) -> bool:
    if not isinstance(v, int) or v < 0:
        return False
    return v > 0 or status == 'draft'


def _src_errors(where: str, d: dict, status: str, need_quote: bool = True) -> list[str]:
    out = []
    for k in ('by', 'work'):
        if not str(d.get(k) or '').strip():
            out.append(f'{where}: missing «{k}»')
    if need_quote and not str(d.get('quote') or '').strip():
        out.append(f'{where}: missing the verbatim «quote»')
    if not isinstance(d.get('book'), int) or d.get('book', 0) <= 0:
        out.append(f'{where}: missing Turath «book» id')
    if not _page_ok(d.get('page'), status):
        out.append(f'{where}: missing Turath «page» id')
    if _MACHINE.search(str(d.get('by') or '')):
        out.append(f'{where}: «by» must be a named scholar, not a machine')
    return out


def validate(data: dict) -> list[str]:
    errs: list[str] = []
    narrators = {}
    for i, n in enumerate(data.get('narrators') or []):
        nid = n.get('id')
        where = f'narrator[{i}] {nid!r}'
        if not nid or not str(n.get('name') or '').strip():
            errs.append(f'{where}: needs «id» and «name»')
            continue
        if nid in narrators:
            errs.append(f'{where}: duplicate id')
        narrators[nid] = n
        if n.get('aliases') and not n.get('alias_source'):
            errs.append(f'{where}: aliases need «alias_source» (the rijal page that says they are one man)')
        for j, v in enumerate(n.get('verdicts') or []):
            errs += _src_errors(f'{where} verdict[{j}]', v, 'proven')
    if PROPHET not in narrators:
        errs.append(f'narrators: the fixed id «{PROPHET}» is missing')

    seen = set()
    for i, h in enumerate(data.get('hadith') or []):
        hid = h.get('id') or f'#{i}'
        where = f'hadith {hid}'
        if hid in seen:
            errs.append(f'{where}: duplicate id')
        seen.add(hid)
        status = h.get('status')
        if status not in STATUSES:
            errs.append(f'{where}: status must be one of {sorted(STATUSES)}')
            status = 'draft'
        routes = h.get('routes') or []
        if not routes:
            errs.append(f'{where}: no routes')
        in_sahihayn = False
        for r_i, r in enumerate(routes):
            rw = f'{where} route[{r_i}]'
            c = r.get('collection')
            if c not in KNOWN:
                errs.append(f'{rw}: unknown collection {c!r}')
            elif c in COLLECTIONS and r.get('book') != COLLECTIONS[c][0]:
                errs.append(f'{rw}: book {r.get("book")} is not the {c} edition ({COLLECTIONS[c][0]})')
            in_sahihayn |= c in SAHIHAYN
            if not isinstance(r.get('number'), int) or r['number'] <= 0:
                errs.append(f'{rw}: missing hadith «number» as printed')
            if not isinstance(r.get('book'), int) or r.get('book', 0) <= 0:
                errs.append(f'{rw}: missing Turath «book» id')
            if not _page_ok(r.get('page'), status):
                errs.append(f'{rw}: missing Turath «page» id')
            for k in ('isnad_text', 'matn'):
                if not str(r.get(k) or '').strip():
                    errs.append(f'{rw}: missing «{k}» (verbatim from the page)')
            chain = r.get('chain') or []
            if not chain or chain[-1].get('narrator') != PROPHET:
                errs.append(f'{rw}: chain must end with «{PROPHET}»')
            for link in chain:
                if link.get('narrator') not in narrators:
                    errs.append(f'{rw}: unknown narrator {link.get("narrator")!r}')
        for j, cm in enumerate(h.get('comments') or []):
            errs += _src_errors(f'{where} comment[{j}]', cm, status)
        g = h.get('grade')
        if not g:
            errs.append(f'{where}: no grade (no grade found = leave it out)')
            continue
        errs += _src_errors(f'{where} grade', g, status, need_quote=False)
        words = str(g.get('words') or '')
        if not words.strip():
            errs.append(f'{where} grade: missing the grader\'s «words»')
        elif _WEAK.search(words):
            errs.append(f'{where} grade: «{words}» is not authentic; it stays out of content')
        if not in_sahihayn and g.get('by') in ('البخاري', 'مسلم'):
            errs.append(f'{where} grade: no route is in the Sahihayn, so the grade needs another named scholar')
    return errs


def stats(data: dict) -> dict:
    names = {n['id']: n['name'] for n in data.get('narrators') or [] if 'id' in n}
    companions: Counter = Counter()
    teachers: dict[str, set] = defaultdict(set)
    students: dict[str, set] = defaultdict(set)
    per_collection: Counter = Counter()
    for h in data.get('hadith') or []:
        if h.get('status') not in ('proven', 'reviewed'):
            continue
        for r in h.get('routes') or []:
            per_collection[r.get('collection')] += 1
            chain = [link.get('narrator') for link in r.get('chain') or []]
            if len(chain) >= 2 and chain[-1] == PROPHET:
                companions[chain[-2]] += 1
            for lower, upper in zip(chain, chain[1:]):  # lower heard from upper
                teachers[lower].add(upper)
                students[upper].add(lower)
    return {
        'companions': [(names.get(k, k), v) for k, v in companions.most_common()],
        'most_teachers': sorted(((names.get(k, k), len(v)) for k, v in teachers.items()),
                                key=lambda x: -x[1])[:20],
        'most_students': sorted(((names.get(k, k), len(v)) for k, v in students.items()),
                                key=lambda x: -x[1])[:20],
        'routes_per_collection': dict(per_collection),
    }


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument('records')
    ap.add_argument('--stats', action='store_true')
    a = ap.parse_args(argv)
    data = json.loads(Path(a.records).read_text(encoding='utf-8'))
    errs = validate(data)
    for e in errs:
        print('ERROR', e)
    if a.stats:
        print(json.dumps(stats(data), ensure_ascii=False, indent=2))
    print(f'{len(errs)} error(s)')
    return 1 if errs else 0


if __name__ == '__main__':
    sys.exit(main())
