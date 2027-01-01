"""Offline tests for tool/hadith/validate_isnad.py — run with: python -m pytest tool/tests

The fixture is synthetic (placeholder narrators and texts): it tests the
rules, it is not religious content.
"""
import copy
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'hadith'))

from validate_isnad import COLLECTIONS, main, stats, validate  # noqa: E402

MUSLIM = COLLECTIONS['muslim'][0]
ABUDAWUD = COLLECTIONS['abudawud'][0]


def route(collection, book, chain, number=1):
    return {'collection': collection, 'number': number, 'book': book, 'page': 10,
            'isnad_text': 'حدثنا أ عن ب', 'matn': 'نص تجريبي',
            'chain': [{'narrator': n, 'via': 'عن'} for n in chain] + [{'narrator': 'prophet', 'via': None}],
            'has': ['part one']}


def good():
    return {
        'version': 1,
        'narrators': [
            {'id': 'prophet', 'name': 'رسول الله ﷺ'},
            {'id': 'a', 'name': 'راو أ'},
            {'id': 'b', 'name': 'راو ب'},
            {'id': 'c', 'name': 'صحابي ج'},
        ],
        'hadith': [{
            'id': 'h1', 'status': 'proven', 'anchor': 'نص',
            'routes': [route('muslim', MUSLIM, ['a', 'b', 'c']),
                       route('abudawud', ABUDAWUD, ['b', 'c'], number=2)],
            'comments': [{'by': 'النووي', 'work': 'شرح صحيح مسلم', 'book': 1711, 'page': 5,
                          'quote': 'قول تجريبي'}],
            'grade': {'words': 'صحيح', 'by': 'مسلم', 'work': 'صحيح مسلم', 'book': MUSLIM, 'page': 10},
        }],
    }


def test_good_record_passes():
    assert validate(good()) == []


def test_chain_must_reach_the_prophet():
    d = good()
    d['hadith'][0]['routes'][0]['chain'].pop()
    assert any('must end with' in e for e in validate(d))


def test_unknown_narrator_fails():
    d = good()
    d['hadith'][0]['routes'][0]['chain'][0]['narrator'] = 'zz'
    assert any("unknown narrator 'zz'" in e for e in validate(d))


def test_weak_grade_is_left_out():
    for words in ('ضعيف', 'موضوع', 'باطل لا أصل له', 'ضعيف الإسناد'):
        d = good()
        d['hadith'][0]['grade']['words'] = words
        assert any('stays out of content' in e for e in validate(d)), words


def test_grade_by_a_machine_fails():
    d = good()
    d['hadith'][0]['grade']['by'] = 'Claude'
    assert any('not a machine' in e for e in validate(d))


def test_missing_grade_fails():
    d = good()
    del d['hadith'][0]['grade']
    assert any('no grade' in e for e in validate(d))


def test_outside_sahihayn_needs_another_grader():
    d = good()
    d['hadith'][0]['routes'] = [route('abudawud', ABUDAWUD, ['b', 'c'])]
    assert any('needs another named scholar' in e for e in validate(d))
    d['hadith'][0]['grade'] = {'words': 'صحيح', 'by': 'الألباني', 'work': 'صحيح الجامع',
                               'book': 21659, 'page': 3}
    assert validate(d) == []


def test_comment_needs_quote_and_page():
    d = good()
    d['hadith'][0]['comments'][0]['quote'] = ''
    d['hadith'][0]['comments'][0]['page'] = 0
    errs = validate(d)
    assert any('verbatim «quote»' in e for e in errs)
    assert any('«page»' in e for e in errs)


def test_draft_may_hold_page_zero():
    d = good()
    d['hadith'][0]['status'] = 'draft'
    d['hadith'][0]['routes'][0]['page'] = 0
    assert validate(d) == []
    d['hadith'][0]['status'] = 'proven'
    assert validate(d) != []


def test_wrong_edition_book_fails():
    d = good()
    d['hadith'][0]['routes'][0]['book'] = 999
    assert any('is not the muslim edition' in e for e in validate(d))


def test_aliases_need_a_source():
    d = good()
    d['narrators'][1]['aliases'] = ['اسم آخر']
    assert any('alias_source' in e for e in validate(d))


def test_stats_count_companions_teachers_and_students():
    d = good()
    d['hadith'].append(copy.deepcopy(d['hadith'][0]) | {'id': 'h2', 'status': 'draft'})
    s = stats(d)
    assert s['companions'] == [('صحابي ج', 2)]       # drafts are not counted
    assert dict(s['most_students'])['راو ب'] == 1       # only أ heard from ب
    assert dict(s['most_teachers'])['راو ب'] == 1       # ب heard from ج in both routes: one teacher
    assert s['routes_per_collection'] == {'muslim': 1, 'abudawud': 1}


def test_cli_exit_codes(tmp_path):
    import json
    f = tmp_path / 'r.json'
    f.write_text(json.dumps(good(), ensure_ascii=False), encoding='utf-8')
    assert main([str(f)]) == 0
    bad = good()
    bad['hadith'][0]['grade']['words'] = 'موضوع'
    f.write_text(json.dumps(bad, ensure_ascii=False), encoding='utf-8')
    assert main([str(f), '--stats']) == 1
