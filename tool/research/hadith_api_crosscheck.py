"""Check the app's 40 Nawawi hadiths against fawazahmed0/hadith-api (Unlicense).

Report only: changes no app file and bundles nothing (the app keeps its own sourced text; see
LICENSED_CONTENT_SOURCES.md). For each hadith it compares the app's text with hadith-api's Arabic edition of
the same number, after removing tashkeel and punctuation with CAMeL Tools' normalizer (the same one
camel_search_audit.py uses), and lists the hadiths whose wording differs, with the differing words, so a
person can check them against the printed book. It also reports whether hadith-api has gradings for the book
(for an-Nawawi's 40 it has none, so gradings still come from the app's own sources).

Setup: pip install camel-tools --no-deps && pip install emoji six
Run:   python tool/research/hadith_api_crosscheck.py [--min 0.90] [--out report.md]
The hadith-api file is downloaded once from GitHub (raw.githubusercontent.com) into tool/research/.cache/.
"""
import argparse
import difflib
import json
import re
import sys
import urllib.request
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(HERE))
from camel_search_audit import camel_normalize  # noqa: E402

SOURCE = "https://raw.githubusercontent.com/fawazahmed0/hadith-api/1/editions/ara-nawawi.json"
SALLA = re.compile(r"ﷺ|صلى الله عليه و ?سلم|صلي الله عليه و ?سلم")
BRACKETS = re.compile(r"\(([^()]{0,40})\)")  # (رضي الله عنه) in the app's text


def hadith_api(cache: Path) -> dict:
    cache.mkdir(parents=True, exist_ok=True)
    f = cache / "ara-nawawi.json"
    if not f.exists():
        with urllib.request.urlopen(SOURCE, timeout=60) as r:
            f.write_bytes(r.read())
    return json.loads(f.read_text(encoding="utf-8"))


def clean(s: str) -> str:
    s = SALLA.sub(" صلى الله عليه وسلم ", s)
    s = BRACKETS.sub(r" \1 ", s)
    return camel_normalize(s)


def body(app_hadith: str) -> str:
    """The app's entry starts with a title line (الحديث الثاني) before the text."""
    parts = [p for p in app_hadith.split("\n") if p.strip()]
    return " ".join(parts[1:] if parts and parts[0].strip().startswith("الحديث") else parts)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--min", type=float, default=0.90, help="list hadiths below this word similarity")
    ap.add_argument("--out")
    a = ap.parse_args()
    ours = json.loads((ROOT / "assets" / "hadith" / "nawawi40.json").read_text(encoding="utf-8"))
    api = hadith_api(HERE / ".cache")
    theirs = {h["hadithnumber"]: h for h in api["hadiths"]}
    graded = sum(1 for h in api["hadiths"] if h.get("grades"))
    out = ["# an-Nawawi's 40: app text vs hadith-api", "",
           "Source: %s (%d hadiths, %d with gradings)." % (SOURCE, len(theirs), graded), ""]
    low = []
    for i, h in enumerate(ours, start=1):
        t = theirs.get(i)
        if not t:
            low.append((i, 0.0, ["(no hadith %d in hadith-api)" % i]))
            continue
        a_words, b_words = clean(body(h["hadith"])).split(), clean(t["text"]).split()
        sm = difflib.SequenceMatcher(None, a_words, b_words, autojunk=False)
        ratio = sm.ratio()
        if ratio < a.min:
            diffs = []
            for op, i1, i2, j1, j2 in sm.get_opcodes():
                if op != "equal":
                    diffs.append("app «%s» / hadith-api «%s»" % (" ".join(a_words[i1:i2][:8]), " ".join(b_words[j1:j2][:8])))
            low.append((i, ratio, diffs[:6]))
    same = len(ours) - len(low)
    out.append("%d of %d hadiths match at %.0f%% of words or more." % (same, len(ours), a.min * 100))
    out.append("")
    for i, r, diffs in low:
        out.append("## Hadith %d: %.0f%% of words match" % (i, r * 100))
        out += ["- " + d for d in diffs]
        out.append("")
    if graded == 0:
        out.append("hadith-api has no gradings for this book, so gradings keep coming from the app's own sources.")
    text = "\n".join(out) + "\n"
    if a.out:
        Path(a.out).write_text(text, encoding="utf-8")
    print(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())
