"""«تناسب الآيات» — al-Biqa'i's own words on how each section of a surah
follows from what precedes it, from «نظم الدرر في تناسب الآيات والسور»
(Turath book 9098; al-Biqa'i d. 885 AH, public domain).

The Turath edition splits every surah into sections (level-2 headings = the
section's first ayah, 1331 in all; al-Fatiha and 94-114 are undivided, one
section each from the surah's page). Al-Biqa'i opens a section with the link
to what came before — «ولما كان … قال:» — and then quotes the ayah. That
opening, up to the first ﴿, is what is taken here; nothing else of the
book, and none of the editor's footnotes. A section that opens otherwise
(«ثم …», «وقال الحرالي …», or straight on the ayah) keeps only its page.

    python tool/knowledge/build_nazm_munasabat.py  → assets/knowledge_trees/nazm_munasabat.json

Uses tool/.cache/turath (the same cache as build_zad_tree.py).
"""
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import build_zad_tree as z  # noqa: E402  (shares get() + the Turath cache)

sys.stdout.reconfigure(encoding='utf-8')
BOOK = 9098
ROOT = Path(__file__).resolve().parent.parent.parent
OUT = ROOT / 'assets/knowledge_trees/nazm_munasabat.json'
DIGITS = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
OPENING = re.compile(r'^(?:و|ف)?لما\s')
MAX_PAGES = 3  # an opening longer than three pages is not an opening


def page_text(p):
    t = z.get('page', book_id=BOOK, pg=p).get('text', '')
    t = t.split('_________')[0]            # the editor's footnotes
    t = re.sub(r'\(\^[٠-٩0-9]+\)', '', t)   # footnote marks
    t = re.sub(r'<[^>]+>', '', t)
    return t


def clean(s):
    s = s.replace('\n', ' ')
    s = re.sub(r'\s+', ' ', s).strip()
    return s


def main():
    h = z.headings(BOOK)
    # a surah the edition leaves undivided (al-Fatiha, 94-114) is one section from its first ayah
    items, surah = [], 0
    for i, x in enumerate(h):
        if x['level'] == 1:
            surah += 1
            if i + 1 == len(h) or h[i + 1]['level'] == 1:
                items.append((surah, 1, x['page']))
        else:
            items.append((surah, int(x['title'].translate(DIGITS)), x['page']))
    out, skipped = [], 0
    for surah, ayah, page in items:
        text = ''
        for p in range(page, page + MAX_PAGES):  # only as far as the first quoted ayah
            text += ' ' + page_text(p)
            if '﴿' in text:
                break
        head = clean(text.split('﴿')[0])
        entry = {'s': surah, 'a': ayah, 'page': page}
        if OPENING.match(head) and len(head) >= 30 and '﴿' in text:
            entry['t'] = head.rstrip(' :،')
        else:
            skipped += 1
        out.append(entry)
    assert surah == 114, surah
    OUT.write_text(json.dumps({
        'version': 1,
        'source': {'turath_id': BOOK, 'title': 'نظم الدرر في تناسب الآيات والسور',
                   'author': 'برهان الدين البقاعي (ت 885هـ)'},
        'sections': out,
    }, ensure_ascii=False, separators=(',', ':')), encoding='utf-8')
    lens = sorted(len(e['t']) for e in out if 't' in e)
    print(f'{len(out)} sections, {len(lens)} with an opening, {skipped} without; '
          f'length min {lens[0]} median {lens[len(lens)//2]} p90 {lens[len(lens)*9//10]} max {lens[-1]}; '
          f'{OUT.stat().st_size // 1024} KB')


if __name__ == '__main__':
    main()
