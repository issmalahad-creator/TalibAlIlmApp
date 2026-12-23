import json, os, sys, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from days import DAYS as _W1, WINDOW, COMMIT
import glob, importlib.util
DAYS = list(_W1)
for _p in sorted(glob.glob(os.path.join(os.path.dirname(os.path.abspath(__file__)), "days_p*.py"))):
    _s = importlib.util.spec_from_file_location(os.path.basename(_p)[:-3], _p); _m = importlib.util.module_from_spec(_s); _s.loader.exec_module(_m)
    DAYS += _m.DAYS
DAYS.sort(key=lambda d: d["day"])
SKIPPED = [d for d in DAYS if d.get("skip")]
DAYS = [d for d in DAYS if not d.get("skip")]
for d in DAYS: d.setdefault("record_on", "windows")
NEW_COMMIT = "e3abad9/f337aeb"
out = sys.argv[1]
os.makedirs(out, exist_ok=True)

def ts(s):
    s = float(s); m = int(s // 60); r = s - 60 * m
    return f"{m}:{int(r):02d}" if r == int(r) else f"{m}:{r:04.1f}"

AM_NOTE = "Amharic needs a native speaker's check before publishing (written by Claude; the app's own Amharic labels are AI translations too)."

index = []
for d in DAYS:
    n = d["day"]
    fn = f"day{n:03d}_{d['code'].lower()}.md"
    # word-rate check (Arabic)
    for (a, b, ar, en) in d["narration"]:
        w = len(ar.split())
        d.setdefault("_rate", []).append(round(w / max(1, b - a), 2))
    L = []
    L.append(f"# Day {n} · {d['code']} · {d['title']['ar']} / {d['title']['en']}")
    L.append("")
    L.append(f"Amharic title: {d['title']['am']} (needs native check)")
    L.append("")
    L.append(f"Length: about {d['duration_s']} s. Checked against TalibAlIlmApp master {COMMIT if n <= 7 else NEW_COMMIT + ' plus open draft PRs'}. " + ("Record on the Android phone, not the Lenovo." if d["record_on"] == "android" else f"Record on the Lenovo, Windows build, Arabic UI, window {WINDOW['width']}×{WINDOW['height']}."))
    L.append("")
    L.append("## Hook")
    L.append("")
    L.append(f"- **Arabic:** {d['hook']['ar']}")
    L.append(f"- **English:** {d['hook']['en']}")
    L.append(f"- **Amharic (needs native check):** {d['hook']['am']}")
    if d["sources"]:
        L.append("")
        L.append("Sources:")
        for s in d["sources"]: L.append(f"- {s}")
    L.append("")
    L.append("## Before recording")
    L.append("")
    for p in d["prep"]: L.append(f"- {p}")
    L.append("")
    L.append("## Narration (Arabic first)")
    L.append("")
    L.append("| Time | Arabic | English |")
    L.append("|---|---|---|")
    for (a, b, ar, en) in d["narration"]:
        L.append(f"| {ts(a)}–{ts(b)} | {ar} | {en} |")
    L.append("")
    L.append("## Click steps")
    L.append("")
    L.append("| # | At | Screen | Control | Action | Find | Wait | Note |")
    L.append("|---|---|---|---|---|---|---|---|")
    for i, s in enumerate(d["steps"], 1):
        s["n"] = i
        f = s.get("find")
        fs = "" if not f else f"{f['by']}: {f.get('value','')}" + (f" (fallback {f['fallback_offset_from_top_right_px']} px from top-right)" if 'fallback_offset_from_top_right_px' in f else "")
        act = s["action"] + (f" `{s['value']}`" if isinstance(s.get('value'), str) else (f" {s['value']}" if s.get('value') else ""))
        L.append(f"| {i} | {ts(s['t'])} | {s['screen']} | {s['control']} | {act} | {fs} | {s.get('wait_s','')} s | {s.get('note','')} |")
    L.append("")
    L.append("## Captions")
    L.append("")
    L.append(AM_NOTE)
    L.append("")
    L.append("| Time | Arabic | English | Amharic |")
    L.append("|---|---|---|---|")
    for (a, b, *_), (ar, en, am) in zip(d["narration"], d["captions"]):
        L.append(f"| {ts(a)}–{ts(b)} | {ar} | {en} | {am} |")
    L.append("")
    L.append("## Known bugs on this screen (FIX_PLAN.md)")
    L.append("")
    for b in d["bugs"]: L.append(f"- {b}")
    L.append("")
    L.append("## Windows vs Android")
    L.append("")
    L.append(d["windows_vs_android"] or "Same on both.")
    if d["changes_from_syllabus"]:
        L.append("")
        L.append("## Changed from the syllabus after checking the code")
        L.append("")
        for c in d["changes_from_syllabus"]: L.append(f"- {c}")
    L.append("")
    L.append(f"Code: {d['code_refs']}")
    L.append("")
    open(os.path.join(out, fn), "w", encoding="utf-8").write("\n".join(L))
    index.append((n, d["code"], d["title"]["ar"], d["title"]["en"], fn, max(d["_rate"])))

# scripts.json
js = {
    "version": 1,
    "app_commit": COMMIT,
    "window": WINDOW,
    "locale": "ar (right-to-left)",
    "find_kinds": {
        "path": "Program to launch.",
        "text": "Visible text on screen (Flutter semantics label / UI Automation Name). Match on contains.",
        "name": "Accessible name from a tooltip (UI Automation Name). Use the fallback offset if not found.",
        "focused": "The control that has keyboard focus.",
        "fraction": "[x, y] as fractions of the window client area.",
        "fraction_in_drawer": "[x, y] fractions inside the side menu panel (304 px wide, at the right edge in Arabic).",
        "offset_from_top_right_px / offset_from_top_center_px / offset_from_bottom_left_px / offset_from_bottom_center_px": "Pixel offset of the target's centre from that corner or edge of the client area.",
    },
    "actions": {
        "launch": "Start the program.", "wait": "Do nothing for wait_s.", "wait_for": "Poll until find is visible, timeout wait_s.",
        "hover": "Move the pointer smoothly to the target (about 0.4 s), then wait_s.", "click": "Left click, then wait_s.",
        "type": "Type value at a human pace into the focused box, then wait_s.", "scroll": "Mouse wheel over the target.",
    },
    "rule": "Run each video once as a dry run with screenshots to confirm every target, before recording. Steps carry t = seconds from the start of the narration; if a step lands late, shift later ones by the same amount.",
    "videos": [],
    "skipped": [],
}
for d in DAYS:
    js["videos"].append({
        "day": d["day"], "code": d["code"], "title": d["title"], "duration_s": d["duration_s"], "record_on": d["record_on"],
        "prep": d["prep"],
        "narration": [{"start": a, "end": b, "ar": ar, "en": en} for (a, b, ar, en) in d["narration"]],
        "captions": [{"start": a, "end": b, "ar": c[0], "en": c[1], "am": c[2], "am_needs_native_check": True}
                     for (a, b, *_), c in zip(d["narration"], d["captions"])],
        "steps": d["steps"],
        "bugs": d["bugs"],
    })
js["skipped"] = [{"day": d["day"], "code": d["code"], "title": d["title"], "reason": d["skip"]} for d in SKIPPED]
json.dump(js, open(os.path.join(out, "scripts.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)

R = ["# Talib Al-Ilm how-to videos: scripts", "",
     f"Ready-to-record scripts. Days 1 to 7 checked against TalibAlIlmApp master {COMMIT}; later days against master {NEW_COMMIT} plus the open draft PRs that change screens (each script names them).", "",
     "| Day | Code | Video | العنوان | Record on | File |", "|---|---|---|---|---|---|"]
rec = {d["day"]: d["record_on"] for d in DAYS}
for (n, c, ar, en, fn, r) in index:
    R.append(f"| {n} | {c} | {en} | {ar} | {rec[n]} | {fn} |")
for d in SKIPPED:
    R.append(f"| {d['day']} | {d['code']} | {d['title']['en']} | {d['title']['ar']} | skipped: {d['skip']} | |")
R += ["", "- `scripts.json`: every video's narration, captions (ar, en, am) and click steps in one file for the recording script; `record_on` says Lenovo (windows) or the phone (android).",
      "- Amharic captions and titles need a native speaker's check before publishing.",
      "- Every quoted ayah or hadith has its source listed under Sources in its script.",
      "- Days 1 to 3 need a first-launch state (steps in day 1).",
      "- Do a screenshot dry run of each video first; pixel fallbacks assume a 540×960 window in Arabic.", ""]
open(os.path.join(out, "README.md"), "w", encoding="utf-8").write("\n".join(R))
print(len(index), "videos,", len(SKIPPED), "skipped")
