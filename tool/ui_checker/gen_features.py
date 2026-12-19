#!/usr/bin/env python3
"""Builds features.json for talib_checker.py from the app's own code.

Reads the side menu's list (lib/services/app_feature_registry.dart) and the
menu titles (feat_<id> in lib/l10n/basic_translations.dart), so the checker
walks exactly the sections the menu shows, in menu order.

Run from the repo root after a section is added or renamed:
    python tool/ui_checker/gen_features.py
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
REG = ROOT / "lib/services/app_feature_registry.dart"
TR = ROOT / "lib/l10n/basic_translations.dart"
OUT = Path(__file__).resolve().parent / "features.json"
LANGS = ("ar", "en")


def translations(keys):
    text = TR.read_text(encoding="utf-8")
    out = {}
    for key in keys:
        m = re.search(r"'" + re.escape(key) + r"'\s*:\s*\{([^}]*)\}", text)
        if not m:
            continue
        body = m.group(1)
        out[key] = {}
        for lang in LANGS:
            lm = re.search(r"'" + lang + r"'\s*:\s*'((?:[^'\\]|\\.)*)'", body)
            if lm:
                out[key][lang] = lm.group(1).replace("\\'", "'")
    return out


def main():
    reg = REG.read_text(encoding="utf-8")
    feats = re.findall(r"AppFeature\('([a-z0-9_]+)',\s*AppFeatureGroup\.([a-z]+),", reg)
    groups = re.search(r"enum AppFeatureGroup \{([^}]*)\}", reg).group(1)
    groups = [g.strip() for g in groups.split(",") if g.strip()]
    keys = [f"feat_{i}" for i, _ in feats] + [f"feat_group_{g}" for g in groups]
    keys += ["drawer_title", "drawer_search_hint", "drawer_no_match"]
    tr = translations(keys)
    missing = [k for k in keys if k not in tr]
    data = {
        "source": "lib/services/app_feature_registry.dart + lib/l10n/basic_translations.dart",
        "drawer": {k: tr.get(k, {}) for k in ("drawer_title", "drawer_search_hint", "drawer_no_match")},
        "groups": [{"id": g, "title": tr.get(f"feat_group_{g}", {})} for g in groups],
        "features": [{"id": i, "group": g, "title": tr.get(f"feat_{i}", {})} for i, g in feats],
    }
    OUT.write_text(json.dumps(data, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"{len(feats)} sections -> {OUT.name}" + (f"; missing titles: {missing}" if missing else ""))
    return 0


if __name__ == "__main__":
    sys.exit(main())
