"""Check one part file: python3 check_part.py days_p02.py"""
import sys, importlib.util, re
p = sys.argv[1]
spec = importlib.util.spec_from_file_location("m", p); m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
D = m.DAYS
ACTS = {"launch","wait","wait_for","hover","click","type","scroll","key","long_press","right_click","drag"}
FINDS = {"path","text","name","focused","fraction","fraction_in_drawer","offset_from_top_right_px","offset_from_top_center_px",
         "offset_from_bottom_left_px","offset_from_bottom_center_px","offset_from_top_left_px","offset_from_bottom_right_px"}
errs = []
for d in D:
    n = d.get("day"); e = lambda s: errs.append(f"day {n}: {s}")
    for k in ["day","code","title","duration_s","record_on","hook","sources","prep","narration","captions","steps","bugs","windows_vs_android","changes_from_syllabus","code_refs"]:
        if k not in d: e(f"missing {k}")
    if d.get("skip"): continue
    if set(d["title"]) != {"ar","en","am"} or set(d["hook"]) != {"ar","en","am"}: e("title/hook need ar, en, am")
    if d.get("record_on") not in ("windows","android","both"): e("record_on must be windows/android/both")
    if not 48 <= d["duration_s"] <= 72: e(f"duration {d['duration_s']} outside 50-70")
    nar = d["narration"]
    if len(nar) != len(d["captions"]): e("captions count != narration count")
    prev = 0
    for (a,b,ar,en) in nar:
        if a != prev: e(f"narration gap/overlap at {a}")
        if b <= a: e(f"bad segment {a}-{b}")
        r = len(ar.split())/(b-a)
        if r > 2.6: e(f"Arabic too fast {a}-{b}: {r:.1f} words/s")
        prev = b
    if nar and nar[-1][1] != d["duration_s"]: e(f"narration ends {nar[-1][1]} != duration {d['duration_s']}")
    for c in d["captions"]:
        if len(c) != 3 or not all(c): e("caption must be (ar, en, am)")
    lt = -1
    for s in d["steps"]:
        if s.get("action") not in ACTS: e(f"bad action {s.get('action')}")
        if s.get("t",-1) < lt: e(f"step times go backwards at t={s.get('t')}")
        lt = s.get("t",0)
        if s["t"] > d["duration_s"]: e(f"step after end t={s['t']}")
        for k in ("screen","control"): 
            if not s.get(k): e(f"step t={s['t']} missing {k}")
        f = s.get("find")
        if s["action"] in ("click","hover","long_press","right_click","scroll","type") and not f: e(f"step t={s['t']} {s['action']} needs find")
        if f and f.get("by") not in FINDS: e(f"bad find kind {f.get('by')}")
    if not d["steps"]: e("no steps")
print(f"{p}: {len(D)} days, {len(errs)} problems"); [print(" -", x) for x in errs]
sys.exit(1 if errs else 0)
