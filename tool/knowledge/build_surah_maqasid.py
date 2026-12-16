"""«مقاصد السور» — al-Biqa'i's own «مقصودها» section for every surah, from
«مصاعد النظر للإشراف على مقاصد السور» (Turath book 1404; al-Biqa'i d. 885 AH,
public domain). Only the author's words: the modern editor's footnotes
(below «_________») and footnote marks are dropped.

    python tool/knowledge/build_surah_maqasid.py  → assets/knowledge_trees/surah_maqasid.json

Uses tool/.cache/turath (the same cache as build_zad_tree.py).
"""
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import build_zad_tree as z  # noqa: E402  (shares get() + the Turath cache)

sys.stdout.reconfigure(encoding='utf-8')
BOOK = 1404
ROOT = Path(__file__).resolve().parent.parent.parent
OUT = ROOT / 'assets/knowledge_trees/surah_maqasid.json'
TITLE = re.compile(r'<span data-type="title"[^>]*>(.*?)</span>')


def page_text(p):
    t = z.get('page', book_id=BOOK, pg=p).get('text', '')  # past the last page: nothing
    t = t.split('_________')[0]                   # the editor's footnotes
    t = re.sub(r'\(\^[٠-٩0-9]+\)', '', t)          # footnote marks
    return t


def clean(s):
    s = re.sub(r'<[^>]+>', '', s)
    s = s.replace('\n', ' ')
    s = re.sub(r'\s+', ' ', s).strip()
    return s.lstrip('.، ')


def main():
    h = z.headings(BOOK)
    surahs = [x for x in h if x['level'] == 1 and x['title'].startswith('سورة')]
    assert len(surahs) == 114, len(surahs)
    last_page = max(x['page'] for x in h) + 8
    out, missing = [], []
    for i, s in enumerate(surahs):
        start = s['page']
        end = surahs[i + 1]['page'] if i + 1 < 114 else last_page
        # the surah's text, title spans kept as markers
        text = '\n'.join(page_text(p) for p in range(start, end + 1))
        # begin at this surah's own title (a page may hold the previous surah's end)
        k = text.find(f'>{s["title"]}</span>')
        text = text[k:] if k >= 0 else text
        nxt = surahs[i + 1]['title'] if i + 1 < 114 else None
        if nxt:
            j = text.find(f'>{nxt}</span>')
            text = text[:j] if j >= 0 else text
        parts = TITLE.split(text)  # [pre, title1, body1, title2, body2, …]
        maqsud = None
        for t, body in zip(parts[1::2], parts[2::2]):
            if t.strip().startswith('مقصود'):
                maqsud = clean(body)
                break
        if maqsud is None:
            # 4 surahs have no «مقصودها» heading: the sentence «ومقصودها …» in the body
            flat = clean(TITLE.sub(' ', text))
            m = re.search(r'(?:و|ف)?مقصودها\s*[:،]?.*', flat)
            maqsud = m.group(0) if m else None
            # stop at the virtues paragraph if it follows in the same run
            if maqsud:
                maqsud = re.split(r'\s(?:و?أما فضائلها|فضائلها:)', maqsud)[0].strip()
        if maqsud:  # the heading word repeated inline: «مقصودها ومقصودها: …»
            maqsud = re.sub(r'^مقصودها\s+(?=(?:و|ف)?مقصودها)', '', maqsud)
        if not maqsud:
            missing.append(s['title'])
            continue
        out.append({'s': i + 1, 'title': s['title'], 'text': maqsud, 'page': start})
    OUT.write_text(json.dumps({
        'version': 1,
        'source': {'turath_id': BOOK, 'title': 'مصاعد النظر للإشراف على مقاصد السور',
                   'author': 'برهان الدين البقاعي (ت 885هـ)'},
        'surahs': out,
    }, ensure_ascii=False, separators=(',', ':')), encoding='utf-8')
    lens = sorted(len(x['text']) for x in out)
    print(f'{len(out)}/114 surahs, missing {missing}; text length min {lens[0]} median {lens[len(lens)//2]} max {lens[-1]}; '
          f'{OUT.stat().st_size // 1024} KB')


if __name__ == '__main__':
    main()
