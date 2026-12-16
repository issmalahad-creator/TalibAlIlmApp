"""Surah trees — «تشجير التفسير» for all 114 surahs, from sources already in the app.

    python tool/knowledge/build_surah_trees.py   → assets/knowledge_trees/surahs.json

Structure (no title is written by us):
  surah (trunk)
    └─ ruku'  — Tanzil's ruku' divisions (assets/quran/quran-data.js, CC BY 3.0):
                the thematic paragraphs of the mushaf tradition, 556 in all
         └─ group — al-Sa'di's own grouping of the ayat he explains together
                    (assets/quran/tafsir-saadi.jsonl.gz: one text repeated over
                    its ayat = one group)
Labels: each ruku' and group is labelled with the Quranpedia topic that
covers most of its ayat (assets/quran/corpus/topics.json.gz — the index the
app's «فهرس الموضوعات» already uses), most specific first; generic topics
(«الآية [الجملة من القرآن]») are skipped. The ayah range is always shown with
it, and the label is presented as «موضوع» with its source, not as our heading.
The texts (ayat, al-Sa'di, al-Mukhtasar…) are read at runtime from what the
app already has — this file is the skeleton only.
"""
import collections
import gzip
import json
import re
import sys
from pathlib import Path

sys.stdout.reconfigure(encoding='utf-8')
ROOT = Path(__file__).resolve().parent.parent.parent
OUT = ROOT / 'assets/knowledge_trees/surahs.json'
GENERIC = re.compile(r'^(الآية|الآيات)\b')


def quran_meta():
    s = (ROOT / 'assets/quran/quran-data.js').read_text(encoding='utf-8')
    block = s[s.index('QuranData.Sura = ['):]
    block = block[:block.index('];')]
    ayas = [int(m.group(1)) for m in re.finditer(r'\[\s*\d+\s*,\s*(\d+)\s*,', block)]
    rk = s[s.index('QuranData.Ruku = ['):]
    rk = rk[:rk.index('];')]
    rukus = [(int(a), int(b)) for a, b in re.findall(r'\[\s*(\d+)\s*,\s*(\d+)\s*\]', rk)]
    return ayas, rukus


def main():
    ayas, ruku_starts = quran_meta()
    assert len(ayas) == 114 and sum(ayas) == 6236, (len(ayas), sum(ayas))

    saadi = collections.defaultdict(list)
    for line in gzip.open(ROOT / 'assets/quran/tafsir-saadi.jsonl.gz', 'rt', encoding='utf-8'):
        r = json.loads(line)
        saadi[int(r['surah'])].append((int(r['ayah']), r['text']))

    t = json.load(gzip.open(ROOT / 'assets/quran/corpus/topics.json.gz', 'rt', encoding='utf-8'))['rows'][0]
    names = {x['id']: x['name'] for x in t['topics']}
    freq = collections.Counter(l['t'] for l in t['links'])
    by_ayah = collections.defaultdict(list)
    for l in t['links']:
        if not GENERIC.match(names[l['t']]):
            for a in range(l['a1'], l['a2'] + 1):
                by_ayah[(l['s'], a)].append(l['t'])

    def topic(s, a1, a2):
        c = collections.Counter(tid for a in range(a1, a2 + 1) for tid in by_ayah[(s, a)])
        if not c:
            return None
        tid, _ = sorted(c.items(), key=lambda kv: (-kv[1], freq[kv[0]], kv[0]))[0]
        return {'id': tid, 'name': names[tid]}

    surahs = []
    stats = collections.Counter()
    for s in range(1, 115):
        n = ayas[s - 1]
        starts = sorted(a for ss, a in ruku_starts if ss == s) or [1]
        rukus = [(a, (starts[i + 1] - 1) if i + 1 < len(starts) else n) for i, a in enumerate(starts)]
        groups = []
        for a, text in sorted(saadi[s]):
            if groups and groups[-1][2] == text and groups[-1][1] == a - 1:
                groups[-1][1] = a
            else:
                groups.append([a, a, text])
        out_rukus = []
        for r1, r2 in rukus:
            gs = []
            for g1, g2, _ in groups:
                # a group belongs to the ruku' it starts in; clip at the ruku' end
                if r1 <= g1 <= r2:
                    gs.append({'a1': g1, 'a2': min(g2, r2), 'topic': topic(s, g1, min(g2, r2))})
            if gs and gs[0]['a1'] > r1:  # a group that began in the previous ruku' and runs into this one
                gs.insert(0, {'a1': r1, 'a2': gs[0]['a1'] - 1, 'topic': topic(s, r1, gs[0]['a1'] - 1)})
            if not gs:
                gs = [{'a1': r1, 'a2': r2, 'topic': topic(s, r1, r2)}]
            stats['groups'] += len(gs)
            stats['labelled'] += sum(1 for g in gs if g['topic'])
            out_rukus.append({'a1': r1, 'a2': r2, 'topic': topic(s, r1, r2), 'groups': gs})
        stats['rukus'] += len(out_rukus)
        # every ayah of the surah sits in exactly one group
        covered = [a for r in out_rukus for g in r['groups'] for a in range(g['a1'], g['a2'] + 1)]
        assert covered == list(range(1, n + 1)), (s, covered[:20])
        surahs.append({'s': s, 'ayat': n, 'rukus': out_rukus})

    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps({
        'version': 1,
        'sources': {
            'ruku': 'Tanzil quran-data.js (CC BY 3.0): الركوعات',
            'groups': 'تفسير السعدي: تقسيمه للآيات التي فسّرها معًا',
            'topics': 'Quranpedia: فهرس الموضوعات (الموضوع الأكثر تغطية لآيات المقطع)',
        },
        'surahs': surahs,
    }, ensure_ascii=False, separators=(',', ':')), encoding='utf-8')
    print(f"114 surahs, {stats['rukus']} ruku', {stats['groups']} groups "
          f"({stats['labelled']} with a topic) → {OUT.name} ({OUT.stat().st_size // 1024} KB)")


if __name__ == '__main__':
    main()
