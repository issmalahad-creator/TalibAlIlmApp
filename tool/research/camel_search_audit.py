"""Audit book search against CAMeL Tools (NYU Abu Dhabi, MIT licence).

Report only: changes no app code and no pack. It reads the bundled book packs and, for every character in
them, compares what the app's search normalizer (search_normalize in tool/build_book_packs.py, which the Dart
side matches) does with what CAMeL Tools' standard Arabic dediacritize + normalize does. A character that the
two treat differently is one where a reader's search can miss a word (for example Persian ی or ک, or Arabic-
Indic digits). Nothing here is bundled in the app.

Setup (only the pure-Python utils are used, so the heavy extras are skipped):
    pip install camel-tools --no-deps
    pip install emoji six
Run:
    python tool/research/camel_search_audit.py [--out audit.md]
"""
import argparse
import collections
import re
import gzip
import sqlite3
import sys
import tempfile
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "tool"))
from build_book_packs import search_normalize  # noqa: E402  (the app's one normalizer)

try:
    from camel_tools.utils.dediac import dediac_ar
    from camel_tools.utils.normalize import normalize_alef_ar, normalize_alef_maksura_ar, normalize_teh_marbuta_ar
except ImportError:  # pragma: no cover
    sys.exit("CAMeL Tools missing: pip install camel-tools --no-deps && pip install emoji six")


NON_LETTER = re.compile(r"[^\u0621-\u064A0-9\s]")


def camel_normalize(s: str) -> str:
    """CAMeL's dediacritize + alef / alef maksura / teh marbuta folding, then the same rule as the app for
    punctuation (it becomes a space), so only letters and marks are compared."""
    s = dediac_ar(s).replace("\u0640", "")  # marks and tatweel
    s = normalize_teh_marbuta_ar(normalize_alef_maksura_ar(normalize_alef_ar(s)))
    s = s.replace("ؤ", "و").replace("ئ", "ي")  # the app folds these too
    return " ".join(NON_LETTER.sub(" ", s).split())


def chars_of(pack: Path):
    with tempfile.NamedTemporaryFile(suffix=".sqlite") as tmp:
        with gzip.open(pack) as src:
            tmp.write(src.read())
        tmp.flush()
        con = sqlite3.connect(tmp.name)
        counts = collections.Counter()
        for (text,) in con.execute("SELECT text FROM pages"):
            counts.update(text or "")
        con.close()
    return counts


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--packs", default=str(ROOT / "assets" / "books" / "packs"))
    ap.add_argument("--out")
    a = ap.parse_args()
    total = collections.Counter()
    packs = sorted(Path(a.packs).glob("*.sqlite.gz"))
    if not packs:
        sys.exit("no packs in " + a.packs)
    for p in packs:
        total.update(chars_of(p))
    rows = []
    for ch, n in total.most_common():
        ours = search_normalize("ب" + ch + "ب")
        camel = camel_normalize("ب" + ch + "ب")
        # what a search sees: dropped (joins the word), space (splits it) or a letter
        if ours != camel and not ch.isspace():
            name = unicodedata.name(ch, "U+%04X" % ord(ch))
            rows.append((n, ch, "U+%04X" % ord(ch), name, ours, camel))
    # invisible format characters (zero-width joiner and the like) that the app turns into a space: they split
    # a word in two, so a search for the whole word misses it
    hidden = [(n, "U+%04X" % ord(ch), unicodedata.name(ch, "?")) for ch, n in total.most_common()
              if unicodedata.category(ch) == "Cf" and search_normalize("ب" + ch + "ب") == "ب ب"]
    lines = ["# Book search vs CAMeL Tools", "", "Packs: " + ", ".join(p.name for p in packs),
             "", "%d characters in the books; %d are treated differently (most used first)." % (len(total), len(rows)), "",
             "| times | char | code | name | app search sees | CAMeL sees |", "|---:|---|---|---|---|---|"]
    for n, ch, code, name, ours, camel in rows:
        lines.append("| %d | %s | %s | %s | `%s` | `%s` |" % (n, ch, code, name, ours, camel))
    lines += ["", "## Invisible characters that split a word in search", ""]
    lines += ["- %s %s: %d times" % (code, name, n) for n, code, name in hidden] or ["- none"]
    text = "\n".join(lines) + "\n"
    if a.out:
        Path(a.out).write_text(text, encoding="utf-8")
    print(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())
