"""Phase D2 (docs/WINDOWS_DESKTOP_PLAN.md): full books -> offline book packs.

    python -I tool/build_book_packs.py [--src G:\\Automation\\content\\books] [--only madarij,zad]

Input: the page records made by G:\\Automation\\lab\\books\\build_books.py from
al-Maktaba al-Shamela's epub export (<key>.jsonl: n, vol, page, headings, text).

Output, one SQLite file per book, gzipped:
    assets/books/packs/<key>.sqlite.gz     (bundled in full, a content pack in lite)
and the small, always-bundled catalog
    assets/books/books_catalog.json        (titles, provenance, excerpt anchors)

Pack schema (read by lib/services/books/offline_book_store.dart; bump
SCHEMA when it changes):
    meta(k PRIMARY KEY, v)                 book_id, key, title, author, edition, schema, ...
    pages(pg INTEGER PRIMARY KEY, vol, page, headings, text)
        pg       = the Shamela / turath.io page id, the same id the Turath
                   reader, its annotations and notebook already use
        vol/page = the PRINTED volume and page (citations use these, never pg)
        headings = JSON list, the TOC path of the page
        text     = verbatim text with tashkeel; text only, no editors' footnotes
    toc(id INTEGER PRIMARY KEY, pg, level, title)
    pages_fts  FTS5, contentless, rowid = pg, over search_normalize(text)

search_normalize() must stay identical to arabicSearchNormalize() in
lib/services/books/arabic_search_normalizer.dart; test/arabic_search_normalizer_test.dart
checks the two against test/fixtures/arabic_normalize_cases.json, which this
tool writes.

al-Bidaya: the epub numbers its pages 1..13099 but Shamela/turath.io insert
extra pages, so pg = n + offset(n). The offsets are exact segments found
against api.turath.io page metadata (vol, page) on 2026-12-12 and stored in
tool/data/bidaya_pg_segments.json (12 random pages re-checked: all exact).
Where the epub repeats a printed page number (12 pages), the id is moved up
to keep ids increasing and the real printed page comes from
tool/data/bidaya_page_fixes.json.
"""
import argparse
import gzip
import json
import re
import shutil
import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT_DIR = ROOT / "assets" / "books" / "packs"
CATALOG = ROOT / "assets" / "books" / "books_catalog.json"
FIXTURE = ROOT / "test" / "fixtures" / "arabic_normalize_cases.json"
SEGMENTS = ROOT / "tool" / "data" / "bidaya_pg_segments.json"
PAGE_FIXES = ROOT / "tool" / "data" / "bidaya_page_fixes.json"
SCHEMA = 1
DOWNLOADED = "2026-12-11"

BOOKS = {
    "madarij": {"id": 8370, "title": "مدارج السالكين بين منازل إياك نعبد وإياك نستعين", "short": "مدارج السالكين",
                "author": "ابن قيم الجوزية", "death": 751,
                "edition": "دار الكتاب العربي، ت محمد المعتصم بالله البغدادي، ط3 1416هـ"},
    "zad": {"id": 21713, "title": "زاد المعاد في هدي خير العباد", "short": "زاد المعاد",
            "author": "ابن قيم الجوزية", "death": 751,
            "edition": "مؤسسة الرسالة، ت شعيب وعبد القادر الأرنؤوط"},
    "bidaya": {"id": 4445, "title": "البداية والنهاية", "short": "البداية والنهاية",
               "author": "ابن كثير", "death": 774,
               "edition": "دار هجر، ت عبد الله بن عبد المحسن التركي، 1417–1420هـ"},
}

# The excerpts the app already ships: their sections become anchors into the
# full book (D2 "upgrade, don't duplicate").
EXCERPTS = {
    "madarij": ROOT / "assets" / "aqeedah" / "madarij_part1.json",
    "zad": ROOT / "assets" / "fiqh_seerah" / "zad_almaad_vol1.json",
}

TASHKEEL = re.compile(r"[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED\u0640]")
ALEF = re.compile("[إأآٱ]")
NON_LETTER = re.compile(r"[^\u0621-\u064A0-9\s]")
# Arabic-Indic and Extended Arabic-Indic digits are the same digits as 0-9.
DIGITS = str.maketrans("٠١٢٣٤٥٦٧٨٩۰۱۲۳۴۵۶۷۸۹", "01234567890123456789")


def search_normalize(s: str) -> str:
    """Tashkeel and tatweel out; أ إ آ ٱ -> ا, ى -> ي, ة -> ه, ؤ -> و, ئ -> ي;
    Arabic-Indic digits -> 0-9; anything that is not an Arabic letter, a digit
    or space -> space."""
    s = TASHKEEL.sub("", s)
    s = ALEF.sub("ا", s).replace("ى", "ي").replace("ة", "ه").replace("ؤ", "و").replace("ئ", "ي")
    s = s.translate(DIGITS)
    s = NON_LETTER.sub(" ", s)
    return " ".join(s.split())


def pg_for(key: str, n: int, segments) -> int:
    if key != "bidaya":
        return n  # epub page id == Shamela id (checked 2026-12-11/12)
    off = 0
    for start, o in segments:
        if n >= start:
            off = o
        else:
            break
    return n + off


def build_pack(key: str, src: Path, segments) -> dict:
    b = BOOKS[key]
    rows = [json.loads(l) for l in (src / f"{key}.jsonl").open(encoding="utf-8")]
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    tmp = OUT_DIR / f"{key}.sqlite"
    if tmp.exists():
        tmp.unlink()
    con = sqlite3.connect(tmp)
    con.executescript("""
        PRAGMA page_size = 4096;
        CREATE TABLE meta(k TEXT PRIMARY KEY, v TEXT);
        CREATE TABLE pages(pg INTEGER PRIMARY KEY, vol INTEGER, page INTEGER, headings TEXT, text TEXT);
        CREATE TABLE toc(id INTEGER PRIMARY KEY, pg INTEGER, level INTEGER, title TEXT);
        CREATE VIRTUAL TABLE pages_fts USING fts5(plain, content='', tokenize='unicode61 remove_diacritics 0');
    """)
    prev_path: list[str] = []
    seen_pg = set()
    toc_n = 0
    last_pg = 0
    adjusted = []
    # Real printed pages where the epub repeated one (checked against
    # api.turath.io, tool/data/bidaya_page_fixes.json).
    fixes = json.loads(PAGE_FIXES.read_text(encoding="utf-8"))["fixes"] if key == "bidaya" else {}
    for r in rows:
        pg = pg_for(key, r["n"], segments)
        if pg <= last_pg:
            # The epub sometimes repeats a printed page number (al-Bidaya
            # 7/50 twice, the second really 7/51), so the boundary search
            # gives two pages one id. Page ids must strictly increase.
            adjusted.append((r["n"], pg, last_pg + 1))
            pg = last_pg + 1
        assert pg not in seen_pg, (key, r["n"], pg)
        seen_pg.add(pg)
        last_pg = pg
        fix = fixes.get(str(r["n"]))
        if fix:
            assert fix["pg"] == pg, (key, r["n"], fix, pg)
            r = {**r, "vol": fix["printed"][0], "page": fix["printed"][1]}
        path = [h for h in r["headings"] if h]
        con.execute("INSERT INTO pages VALUES(?,?,?,?,?)",
                    (pg, r["vol"], r["page"], json.dumps(path, ensure_ascii=False), r["text"]))
        con.execute("INSERT INTO pages_fts(rowid, plain) VALUES(?,?)", (pg, search_normalize(r["text"])))
        # A TOC entry for every heading level that starts on this page.
        common = 0
        while common < min(len(path), len(prev_path)) and path[common] == prev_path[common]:
            common += 1
        for level in range(common, len(path)):
            con.execute("INSERT INTO toc(pg, level, title) VALUES(?,?,?)", (pg, level, path[level]))
            toc_n += 1
        prev_path = path
    vols = sorted({r["vol"] for r in rows})
    meta = {
        "schema": SCHEMA, "key": key, "book_id": b["id"], "title": b["title"], "author": b["author"],
        "edition": b["edition"], "pages": len(rows), "volumes": len(vols),
        "first_pg": min(seen_pg), "last_pg": max(seen_pg),
        "source": f"المكتبة الشاملة، كتاب {b['id']}", "downloaded": DOWNLOADED,
    }
    con.executemany("INSERT INTO meta VALUES(?,?)", [(k, str(v)) for k, v in meta.items()])
    con.execute("INSERT INTO pages_fts(pages_fts) VALUES('optimize')")
    con.commit()
    con.execute("VACUUM")
    con.close()
    gz = OUT_DIR / f"{key}.sqlite.gz"
    with tmp.open("rb") as fi, gzip.GzipFile(gz, "wb", compresslevel=9, mtime=0) as fo:
        shutil.copyfileobj(fi, fo)
    raw_mb = tmp.stat().st_size / 1e6
    tmp.unlink()
    if adjusted:
        print(f"  {key}: {len(adjusted)} page id(s) moved up to keep ids increasing: {adjusted[:6]}")
    print(f"{key}: {len(rows)} pages, toc {toc_n}, {raw_mb:.1f} MB -> {gz.stat().st_size / 1e6:.1f} MB gz")
    return {**meta, "raw_bytes": int(raw_mb * 1e6), "gz_bytes": gz.stat().st_size, "rows": rows}


def excerpt_anchors(key: str, rows: list[dict], segments) -> list[int | None]:
    """For each excerpt section (in order), the pg in the full book where it
    starts: the first page whose heading path contains the section title, or
    else the first page whose text contains the section's opening words."""
    path = EXCERPTS.get(key)
    if not path or not path.exists():
        return []
    sections = json.loads(path.read_text(encoding="utf-8"))
    norm_rows = [(pg_for(key, r["n"], segments), [search_normalize(h) for h in r["headings"]], search_normalize(r["text"]))
                 for r in rows]
    out: list[int | None] = []
    floor = 0  # sections are in book order: never anchor before the previous one
    window = 120  # ...and never further than this many pages after it
    for s in sections:
        title = _salla(search_normalize(re.sub(r"^.*?:", "", s["title"])))
        body = search_normalize(re.sub(r"\{\{[^}]*\}\}", " ", s.get("text", "")))
        opening = " ".join(body.split()[:10])
        hit = None
        end = min(len(norm_rows), floor + window)
        for i in range(floor, end):
            heads = [_salla(h) for h in norm_rows[i][1]]
            if title and any(title == h or (len(title) > 6 and (title in h or h in title) and len(h) > 6) for h in heads):
                hit = i
                break
        if hit is None and opening:
            for i in range(floor, end):
                if opening in norm_rows[i][2] or (i + 1 < len(norm_rows) and opening in norm_rows[i][2] + " " + norm_rows[i + 1][2][:400]):
                    hit = i
                    break
        if hit is not None:
            floor = hit
            out.append(norm_rows[hit][0])
        else:
            out.append(None)
    found = sum(1 for x in out if x is not None)
    print(f"  {key} excerpt anchors: {found}/{len(out)}")
    return out


def _salla(s: str) -> str:
    """The excerpts write «صلى الله عليه وسلم» where the book has ﷺ (dropped
    by search_normalize): compare titles without it."""
    return " ".join(s.replace("صلي الله عليه وسلم", " ").split())


def write_fixture():
    cases = ["الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ", "إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ", "مَدَارِجُ السَّالِكِينَ",
             "الصَّلَاةُ عَلَى النَّبِيِّ ﷺ", "قال: «لا إله إلا الله»!", "مُؤْمِنٌ وَمَسْئُولٌ وَهُدًى",
             "ٱلرَّحْمَٰنِ", "الجزء 18، ص 523", "زاد المعاد — فصل في هديه ﷺ", "التـــوبة النصوح",
             "حديث ٤٠ والجزء ۱۸", "الصبر? والصبر؟"]
    FIXTURE.parent.mkdir(parents=True, exist_ok=True)
    FIXTURE.write_text(json.dumps([{"in": c, "out": search_normalize(c)} for c in cases], ensure_ascii=False, indent=1) + "\n",
                       encoding="utf-8")


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser()
    ap.add_argument("--src", default=r"G:\Automation\content\books")
    ap.add_argument("--only", default="")
    args = ap.parse_args()
    src = Path(args.src)
    segments = json.loads(SEGMENTS.read_text(encoding="utf-8"))["segments"]
    only = [k for k in args.only.split(",") if k] or list(BOOKS)
    catalog = json.loads(CATALOG.read_text(encoding="utf-8")) if CATALOG.exists() else {"books": []}
    by_key = {b["key"]: b for b in catalog["books"]}
    for key in only:
        info = build_pack(key, src, segments)
        rows = info.pop("rows")
        b = BOOKS[key]
        by_key[key] = {
            "key": key, "book_id": b["id"], "pack": f"book.{key}", "asset": f"assets/books/packs/{key}.sqlite.gz",
            "title": b["title"], "short_title": b["short"], "author": b["author"], "death_hijri": b["death"],
            "edition": b["edition"], "pages": info["pages"], "volumes": info["volumes"],
            "first_pg": info["first_pg"], "schema": SCHEMA,
            "provenance": f"المصدر: المكتبة الشاملة، كتاب {b['id']}؛ الطبعة: {b['edition']}؛ نُزّل {DOWNLOADED}. النص وحده بلا حواشي المحقق.",
            "excerpt_anchors": excerpt_anchors(key, rows, segments),
        }
    catalog = {"schema": SCHEMA, "books": [by_key[k] for k in BOOKS if k in by_key]}
    CATALOG.write_text(json.dumps(catalog, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    write_fixture()
    print("catalog:", CATALOG.relative_to(ROOT))


if __name__ == "__main__":
    main()
