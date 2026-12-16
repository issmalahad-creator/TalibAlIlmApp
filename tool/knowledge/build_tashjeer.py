#!/usr/bin/env python3
"""T1/T2 — build a mushajjar (knowledge tree) from a classical matn.

docs/quran/TASHJEER_LIBRARY.md: the tree is the matn's OWN divisions, every
node a VERBATIM quote located in the fetched text by its opening words, with
the printed page. The build fails if a quote is not found exactly once — so
nothing is paraphrased, recalled from memory, or attached to the wrong line.

    python tool/knowledge/build_tashjeer.py nukhba      # one tree
    python tool/knowledge/build_tashjeer.py --all       # every tree
    python tool/knowledge/build_tashjeer.py --check     # rebuild all, compare
                                                        # with the shipped files,
                                                        # write nothing

The trees themselves (titles, openings, pages) are in tashjeer_trees.py.

Text comes from turath.io (cached in tool/.cache/<id>/, fetched only when
missing). Output: assets/knowledge_trees/tashjeer_<id>.json + the index
assets/knowledge_trees/tashjeer_index.json.
"""
from __future__ import annotations

import html
import json
import re
import sys
import unicodedata
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT_DIR = ROOT / "assets/knowledge_trees"
UA = "Mozilla/5.0"
VERSION = 1

sys.path.insert(0, str(Path(__file__).resolve().parent))
from tashjeer_trees import TREES  # noqa: E402  (the data: tool/knowledge/tashjeer_trees.py)


# Harakat, Quranic marks, superscript alif, tatweel — by code point, never
# a typed range (a typed range can silently span every letter).
_TASHKEEL = re.compile("[\\u0610-\\u061A\\u064B-\\u065F\\u0670\\u06D6-\\u06ED\\u0640]")
_AR_DIGITS = str.maketrans("٠١٢٣٤٥٦٧٨٩", "0123456789")


def _norm_char(ch: str) -> str:
    if _TASHKEEL.match(ch):
        return ""
    return {"ى": "ي", "ة": "ه", "أ": "ا", "إ": "ا", "آ": "ا", "ٱ": "ا"}.get(ch, ch)


def norm(s: str) -> str:
    return re.sub(r"\s+", " ", "".join(_norm_char(c) for c in s)).strip()


def _brackets(m: re.Match) -> str:
    inner = m.group(1).strip()
    # A one- or two-word insertion completes the sentence: kept, in its
    # brackets, so it reads as the edition's addition. Longer = commentary.
    return f" [{inner}]" if len(inner.split()) <= 2 else ""


# Honorific ligatures the app's fonts lack (they draw as a box): written out
# as the words they stand for — the same phrase, by Unicode's own name.
# «ﷺ» (U+FDFA) is drawn by the fonts and stays.
_HONORIFICS = {
    0xFD40: "رحمه الله",
    0xFD41: "رضي الله عنه",
    0xFD42: "رضي الله عنها",
    0xFD43: "رضي الله عنهم",
    0xFD44: "رضي الله عنهما",
    0xFD45: "رضي الله عنهن",
    0xFD46: "صلى الله عليه وآله",
    0xFD47: "عليه السلام",
    0xFD48: "عليهم السلام",
    0xFD49: "عليهما السلام",
    0xFD4A: "عليه الصلاة والسلام",
    0xFD4B: "قدس سره",
    0xFD4C: "صلى الله عليه وآله وسلم",
    0xFD4D: "عليها السلام",
    0xFD4E: "تبارك وتعالى",
    0xFD4F: "رحمهم الله",
    0xFDFE: "سبحانه وتعالى",
    0xFDFF: "عز وجل",
}


def _expand_honorifics(text: str) -> str:
    return "".join(f" {_HONORIFICS[ord(c)]} " if ord(c) in _HONORIFICS else c for c in text)


def clean(text: str) -> str:
    text = unicodedata.normalize("NFC", _expand_honorifics(html.unescape(re.sub(r"<[^>]+>", "", text))))
    text = re.sub(r"\(\s*[١-٩0-9]+\s*/\s*[٠-٩0-9]+\s*\)", "", text)  # (١ / ٢٣١) volume marks
    text = re.sub(r"\s*\[([^\]]*)\]", _brackets, text)
    text = text.replace("*", " ").replace("•", " ")
    text = re.sub(r"\s+", " ", text)
    text = re.sub(r"\s+([.،؛:])", r"\1", text)
    # Punctuation left doubled where a bracket was dropped («،،», «،.», «.،»).
    text = re.sub(r"،(\s*،)+", "،", text)
    text = re.sub(r"،\s*\.", ".", text)
    text = re.sub(r"\.\s*،", ".", text)
    return text.strip()


def fetch(tree_id: str, book_id: int, *, footnotes: bool = False,
          pages=None, cache_id: str | None = None, volumes: bool = False) -> list[tuple[list[tuple[int, int]], str]]:
    """The book as ONE continuous text: [(page starts, text)] with a single
    entry, `page starts` = [(offset, printed page)]. A sentence that runs
    across a page — or across an inline mark ⦗٧٢٣⦘ — stays whole.

    footnotes: the edition puts its notes under «_________» on each page and
      numbers them «(١)» inside the matn — both are the editor's, dropped.
    pages: (first, last) turath pages that hold the matn (skips a poem in
      praise, a printer's afterword…) — or a list of such ranges. Pages
      outside them are never fetched: a long commentary (جامع العلوم والحكم,
      1000+ pages) is read only where the tree quotes it.
    cache_id: trees cut from one book share its cache."""
    cache = ROOT / "tool/.cache" / (cache_id or tree_id)
    ranges = [pages] if isinstance(pages, tuple) else (pages or [])
    last = max((b for _, b in ranges), default=1999)
    cache.mkdir(parents=True, exist_ok=True)
    starts: list[tuple[int, int]] = []
    text = ""
    for pg in range(1, last + 1):
        if ranges and not any(a <= pg <= b for a, b in ranges):
            continue
        f = cache / f"{pg}.json"
        if not f.exists():
            url = f"https://api.turath.io/page?book_id={book_id}&pg={pg}&ver=3"
            try:
                f.write_bytes(urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": UA}), timeout=40).read())
            except Exception:
                if ranges:  # inside a known range: skip this page, never end the book early
                    continue
                break
        j = json.loads(f.read_text(encoding="utf-8"))
        raw = j.get("text") or ""
        if not raw.strip():
            f.unlink()
            if ranges:
                continue
            break
        if footnotes:
            raw = raw.split("_________")[0]
            # An editor's heading on a line of its own («[معنى الحديث]:») — not the author's.
            raw = re.sub(r"(?m)^[ \t]*\[[^\]\r\n]*\][ \t]*:?[ \t\r]*$", "", raw)
            # …or marked up as a title span (turath's own heading markup).
            raw = re.sub(r'<span data-type="title"[^>]*>.*?</span>', "", raw, flags=re.S)
            raw = re.sub(r"\s*\(\^?[٠-٩]+\)", "", raw)
            # …or a bare number on the word it annotates: «أنواع١:», «أقسام ١:».
            raw = re.sub("(?<=[\\u0621-\\u0652])\\s?[٠-٩]+(?=\\s*[:،.]|\\s)", "", raw)
        meta = json.loads(j.get("meta") or "{}")
        page = int(meta.get("page") or 0)
        vol = str(meta.get("vol") or "") if volumes else ""
        parts = re.split(r"⦗([٠-٩0-9]+)⦘", raw)
        for i, part in enumerate(parts):
            if i % 2 == 1:
                page = int(part.translate(_AR_DIGITS))
                continue
            t = clean(part)
            if t:
                if text:
                    text += " "
                starts.append((len(text), page if not vol else f"ج{vol} ص {page}", pg))
                text += t
    return [(starts, text)] if text else []


def locate(pages, opening: str, end: str | None, ellipsis: bool = True) -> tuple[str, int, int]:
    """The verbatim quote, its printed page and its Turath `pg` (the reader's
    page id); fails unless found exactly once."""
    want = norm(opening)
    hits = []
    for starts, text in pages:
        idx = [i for i, c in enumerate(text) if _norm_char(c)]  # base chars
        base = "".join(_norm_char(text[i]) for i in idx)
        base_sp = re.sub(r"\s", " ", base)
        start = 0
        while (k := base_sp.find(want, start)) >= 0:
            hits.append((starts, text, idx, base_sp, k))
            start = k + 1
    if len(hits) != 1:
        raise SystemExit(f"«{opening}»: found {len(hits)} times — make the opening unique")
    starts, text, idx, base, k = hits[0]
    if end is None:
        m = re.search(r"[.؛؟]", base[k + len(want):])
        if not m:
            raise SystemExit(f"«{opening}»: no sentence end")
        j = k + len(want) + m.end()
        tail = ""
    else:
        e = base.find(norm(end), k)
        if e < 0 or e - k > 1500:
            raise SystemExit(f"«{opening}»: end «{end}» not found")
        j = e + len(norm(end))
        tail = "" if not ellipsis or end.rstrip().endswith((".", "؛", "؟")) else " …"
    a = idx[k]
    page, pg = [(p, g) for off, p, g in starts if off <= a][-1]
    b = idx[j - 1] + 1
    while b < len(text) and _TASHKEEL.match(text[b]):  # keep the last letter's marks
        b += 1
    quote = text[a:b].strip().rstrip("،:") + tail
    if len(quote) > 1500:
        raise SystemExit(f"«{opening}»: quote too long ({len(quote)})")
    return quote, page, pg


# --check: rebuild into memory and compare with the shipped files.
CHECK = False
DIFFS: list[str] = []


def _emit(path: Path, text: str) -> None:
    if CHECK:
        if not path.exists() or path.read_text(encoding="utf-8") != text:
            DIFFS.append(str(path.relative_to(ROOT)))
        return
    path.write_text(text, encoding="utf-8")


def build(tree_id: str) -> dict:
    spec = TREES[tree_id]
    pages = fetch(tree_id, spec["book_id"], footnotes=spec.get("footnotes", False), pages=spec.get("pages"),
                  cache_id=spec.get("cache"), volumes=spec.get("volumes", False))
    if not pages:
        raise SystemExit(f"{tree_id}: no text")
    ids = {n[0] for n in spec["nodes"]}
    nodes = []
    for nid, parent, rel, title, opening, end, *extra in spec["nodes"]:
        if parent is not None and parent not in ids:
            raise SystemExit(f"{nid}: unknown parent {parent}")
        node = {"id": nid, "parent": parent, "rel": rel, "title": title,
                "quote": "", "locator": "", "source_ref_id": spec["source"]["id"]}
        if opening is not None:
            quote, page, pg = locate(pages, opening, end, spec.get("ellipsis", True))
            # A multi-volume book's pages carry «ج2 ص 611»; a single volume, the page.
            node["quote"], node["locator"] = quote, page if isinstance(page, str) else f"ص {page}"
            node["pg"] = pg  # the Turath reader's page — where a study note on this quote lands
        # extra: {"kind": qism|qawl|manzila|isnad, "opens": [tree ids]} — JAWAMI_AL_KALIM_DESIGN.md §3–4.
        if extra:
            node.update(extra[0])
        nodes.append(node)
    roots = [n for n in nodes if n["parent"] is None]
    if len(roots) != 1:
        raise SystemExit(f"{tree_id}: {len(roots)} roots")
    for n in nodes:
        for t in n.get("opens", []):
            if t not in TREES:
                raise SystemExit(f"{n['id']}: opens unknown tree {t}")
    out = {"version": VERSION, "id": tree_id, "title": spec["title"], "science": spec["science"],
           "turath_book_id": spec["book_id"], "sources": [spec["source"]], "nodes": nodes}
    if "hadith" in spec:
        out["hadith"] = spec["hadith"]
    path = OUT_DIR / f"tashjeer_{tree_id}.json"
    _emit(path, json.dumps(out, ensure_ascii=False, indent=1))
    print(f"{tree_id}: {len(nodes)} nodes -> {path.relative_to(ROOT)}")
    return out


def write_index(built: dict[str, dict]) -> None:
    path = OUT_DIR / "tashjeer_index.json"
    old = json.loads(path.read_text(encoding="utf-8")) if path.exists() else {"trees": []}
    rows = {r["id"]: r for r in old.get("trees", [])}
    for tid, t in built.items():
        rows[tid] = {"id": tid, "title": t["title"], "science": t["science"],
                     "asset": f"assets/knowledge_trees/tashjeer_{tid}.json", "nodes": len(t["nodes"]),
                     "source": t["sources"][0]["name"], "author": t["sources"][0]["author"],
                     **({"hadith": t["hadith"]} if "hadith" in t else {})}
    order = list(TREES)

    def key(r):
        # The fifty in their own order, after the «ما يدور عليه الدين» map.
        if r.get("hadith"):
            return (order.index("jawami_madar"), r["hadith"])
        return (order.index(r["id"]) if r["id"] in order else 999, 0)

    trees = sorted(rows.values(), key=key)
    _emit(path, json.dumps({"version": VERSION, "trees": trees}, ensure_ascii=False, indent=1))


def main() -> None:
    global CHECK
    args = sys.argv[1:]
    CHECK = args == ["--check"]
    todo = list(TREES) if CHECK or args == ["--all"] or not args else args
    write_index({t: build(t) for t in todo})
    if CHECK:
        if DIFFS:
            print(f"{len(DIFFS)} file(s) DIFFER from a fresh build:\n  " + "\n  ".join(DIFFS))
            sys.exit(1)
        print(f"{len(todo)} trees + index: the shipped files match a fresh build")


if __name__ == "__main__":
    main()
