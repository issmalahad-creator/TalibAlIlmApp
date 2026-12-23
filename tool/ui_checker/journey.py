"""«One person» journey for talib_checker.py --journey.

The click-through walk opens every section and presses its buttons one by
one. The journey instead plays one user, أحمد, from the first open: he picks
Arabic, ticks a surah, starts a hifz plan, picks a session time, adds a task,
an activity and a goal, logs his time and his prayer, counts his wird,
copies a ruqya, reads, and changes his settings. After each flow that saves
something he leaves the screen, comes back, and checks it is still there.

The flows live in journey.json (data, so they can grow without code). This
module only checks them (validate) and plays them on a running Checker.
Each flow ends as one of:
  passed        every required step worked
  failed        the section opened but a required step did not work
  not reached   the section or its first control could not be reached
"""
from __future__ import annotations

import datetime as dt
import json
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
DEFAULT_FILE = HERE / "journey.json"

ACTIONS = {"open", "home", "reveal", "tap", "tap_at", "type", "key", "see", "see_not",
           "scroll", "wait", "back", "drag"}
MODIFIERS = {"optional", "unless_see", "unless_see_not", "times", "timeout", "exact", "pick",
             "fallback", "into", "clear", "seek", "starts"}
PASSED, FAILED, NOT_REACHED = "passed", "failed", "not reached"


def load(path: Path | str | None = None) -> dict:
    return json.loads(Path(path or DEFAULT_FILE).read_text(encoding="utf-8"))


def action_of(step: dict) -> str:
    acts = [k for k in step if k in ACTIONS]
    if len(acts) != 1:
        raise ValueError(f"step needs exactly one action, got {acts or 'none'}: {step}")
    return acts[0]


def validate(data: dict, feature_ids: set[str]) -> list[str]:
    """Problems with the flow file, as readable lines (empty list = fine)."""
    out = []
    ids = set()
    for f in data.get("flows", []):
        fid = f.get("id", "?")
        if fid in ids:
            out.append(f"{fid}: duplicate id")
        ids.add(fid)
        if not f.get("title", {}).get("ar") or not f.get("title", {}).get("en"):
            out.append(f"{fid}: needs an Arabic and an English title")
        steps = f.get("steps") or []
        if not steps:
            out.append(f"{fid}: no steps")
        required_checks = 0
        for i, st in enumerate(steps, 1):
            try:
                act = action_of(st)
            except ValueError as e:
                out.append(f"{fid} step {i}: {e}")
                continue
            unknown = set(st) - ACTIONS - MODIFIERS
            if unknown:
                out.append(f"{fid} step {i}: unknown keys {sorted(unknown)}")
            if act == "open" and st["open"] not in feature_ids:
                out.append(f"{fid} step {i}: no section with id {st['open']!r}")
            if act in ("tap_at",) and not _is_point(st[act]):
                out.append(f"{fid} step {i}: tap_at needs [x, y] fractions")
            if "fallback" in st and not _is_point(st["fallback"]):
                out.append(f"{fid} step {i}: fallback needs [x, y] fractions")
            if act == "drag" and not (isinstance(st[act], list) and len(st[act]) == 2
                                      and all(_is_point(p) for p in st[act])):
                out.append(f"{fid} step {i}: drag needs [[x, y], [x, y]]")
            if st.get("pick") not in (None, "first", "last"):
                out.append(f"{fid} step {i}: pick is 'first' or 'last'")
            if act in ("see", "see_not") and not st.get("optional"):
                required_checks += 1
        if steps and required_checks == 0:
            out.append(f"{fid}: no required see/see_not step, so it can't tell passed from failed")
    return out


def _is_point(p) -> bool:
    return isinstance(p, list) and len(p) == 2 and all(isinstance(v, (int, float)) and 0 <= v <= 1 for v in p)


def fill(text: str, persona: dict, stamp: str) -> str:
    test_text = persona.get("test_text", "{stamp}").replace("{stamp}", stamp)
    return text.replace("{test_text}", test_text).replace("{stamp}", stamp)


def labels(value, persona, stamp) -> list[str]:
    vals = value if isinstance(value, list) else [value]
    return [fill(str(v), persona, stamp) for v in vals]


def _grabber():
    """talib_checker's Grabber, whether it runs as a script (__main__) or is imported."""
    import sys
    main = sys.modules.get("__main__")
    if main is not None and hasattr(main, "Grabber"):
        return main.Grabber
    from talib_checker import Grabber
    return Grabber


# ---------------------------------------------------------------- playing
class JourneyPlayer:
    """Plays journey.json on a started Checker (talib_checker.Checker)."""

    def __init__(self, chk, data: dict):
        self.c = chk
        self.data = data
        self.persona = data.get("persona", {})
        self.stamp = dt.datetime.now().strftime("%d%H%M")

    # -- finding
    @staticmethod
    def _matches(name, n, exact, starts):
        name = name.strip()
        if exact:
            return name == n
        if starts:
            return name.startswith(n)
        return n in name

    def _find(self, names, exact, pick, timeout, starts=False):
        c = self.c
        end = time.time() + timeout
        while time.time() < end:
            hits = [h for h in c.uia.everything(c.root())
                    if h["name"] and c._inside(h, c.rect)
                    and any(self._matches(h["name"], n, exact, starts) for n in names)]
            if hits:
                if pick == "last":
                    return max(hits, key=lambda h: (h["rect"][1], h["rect"][0]))
                if pick == "first":
                    return min(hits, key=lambda h: (h["rect"][1], -h["rect"][0]))
                exact_hits = [h for h in hits if h["name"].strip() in names]
                return (exact_hits or hits)[0]
            time.sleep(0.2)
        return None

    def _present(self, names, exact=False, timeout=0.8, starts=False):
        return self._find(names, exact, None, timeout, starts) is not None

    def _seek(self, names, exact, pick, timeout, starts, seek):
        """Find a label, scrolling down up to `seek` times when it is not in view
        (long lists: adhkar chapters, the 99 names, notification settings)."""
        h = self._find(names, exact, pick, timeout, starts)
        for _ in range(int(seek or 0)):
            if h is not None:
                break
            self.c.scroll_at(self.c.point("fraction", [0.5, 0.55]), -3)
            time.sleep(0.6)
            h = self._find(names, exact, pick, 1.5, starts)
        return h

    def visible_names(self, limit=30):
        """What the screen shows, for the report when a step fails."""
        c = self.c
        out = []
        for h in c.uia.everything(c.root()):
            n = (h.get("name") or "").strip().replace("\n", " ")
            if n and len(n) < 70 and n not in out and c._inside(h, c.rect):
                out.append(n)
        return out[:limit]

    def _edit(self, n):
        c = self.c
        edits = [h for h in c.uia.everything(c.root()) if h.get("type") == "Edit" and c._inside(h, c.rect)]
        edits.sort(key=lambda h: (h["rect"][1], -h["rect"][0]))
        return edits[n - 1] if 0 < n <= len(edits) else None

    def _back(self):
        b = self.c.back_button()
        if b is not None:
            self.c.click_at(self.c.center(b))
        else:
            self.c.keys("{ESC}")
        time.sleep(0.8)
        return True

    # -- one step
    def step(self, st) -> tuple[bool, str]:
        c, p, s = self.c, self.persona, self.stamp
        act = action_of(st)
        if "unless_see" in st and self._present(labels(st["unless_see"], p, s)):
            return True, "skipped (already there)"
        if "unless_see_not" in st and not self._present(labels(st["unless_see_not"], p, s)):
            return True, "skipped (already done)"
        timeout = float(st.get("timeout", 5))
        exact = bool(st.get("exact"))
        starts = bool(st.get("starts"))
        seek = st.get("seek", 0)
        if act == "open":
            feat = next((f for f in c.features["features"] if f["id"] == st["open"]), None)
            if feat is None:
                return False, f"no section {st['open']}"
            if not c.go_home():
                return False, "could not get back to the side menu"
            opened = c.open_section(feat)
            if opened[0] is False:
                return False, opened[2][0]
            c.settle(opened[0], c.args.screen_timeout)
            return (not c.drawer_open()), "opened" if not c.drawer_open() else "side menu still open"
        if act == "home":
            return c.go_home(), "home"
        if act == "reveal":
            c.click_at(c.point("fraction", [0.5, 0.5]))
            time.sleep(0.8)
            return True, "tapped the page"
        if act == "tap":
            names = labels(st["tap"], p, s)
            h = self._seek(names, exact, st.get("pick"), timeout, starts, seek)
            if h is None and "fallback" in st:
                xy = c.point("fraction", st["fallback"])
                how = "fallback position"
            elif h is None:
                return False, f"«{names[0]}» not found"
            else:
                xy, how = c.center(h), f"«{h['name'][:40]}»"
            before = _grabber().small(c.shot())
            c.click_at(xy)
            c.settle(before, 4.0)
            return True, f"pressed {how}"
        if act == "tap_at":
            c.click_at(c.point("fraction", st["tap_at"]))
            time.sleep(0.5)
            return True, "pressed position"
        if act == "type":
            into = st.get("into")
            if into and into.startswith("field:"):
                h = self._edit(int(into.split(":")[1]))
                if h is None:
                    return False, f"text box {into} not found"
                c.click_at(c.center(h))
            elif into:
                h = self._seek([fill(into, p, s)], False, None, timeout, False, seek)
                if h is None:
                    return False, f"text box «{into}» not found"
                c.click_at(c.center(h))
            time.sleep(0.3)
            if st.get("clear"):
                c.keys("^a{BACKSPACE}")
            c.type_text(fill(st["type"], p, s))
            time.sleep(0.6)
            return True, "typed"
        if act == "key":
            c.keys(st["key"])
            time.sleep(0.8)
            return True, f"pressed {st['key']}"
        if act == "see":
            names = labels(st["see"], p, s)
            ok = self._seek(names, exact, None, timeout, starts, seek) is not None
            return ok, ("saw " if ok else "did not see ") + f"«{names[0]}»"
        if act == "see_not":
            names = labels(st["see_not"], p, s)
            time.sleep(1.0)
            ok = not self._present(names, exact, 1.0)
            return ok, ("gone: " if ok else "still there: ") + f"«{names[0]}»"
        if act == "scroll":
            c.scroll_at(c.point("fraction", [0.5, 0.55]), -int(st["scroll"]))
            time.sleep(0.6)
            return True, "scrolled"
        if act == "wait":
            time.sleep(min(float(st["wait"]), 15))
            return True, "waited"
        if act == "back":
            return self._back(), "back"
        if act == "drag":
            a, b = (c.point("fraction", pt) for pt in st["drag"])
            c.drag(a, b)
            time.sleep(0.8)
            return True, "dragged"
        return False, f"unknown action {act}"

    # -- one flow
    def flow(self, f) -> dict:
        c = self.c
        log, reached, status, reason = [], False, PASSED, ""
        t0 = time.time()
        for i, st in enumerate(f["steps"], 1):
            for _ in range(int(st.get("times", 1))):
                c.ensure_app()
                try:
                    ok, what = self.step(st)
                except Exception as e:  # a step must never stop the whole journey
                    ok, what = False, f"error: {e}"
                log.append({"step": i, "ok": ok, "what": what, "optional": bool(st.get("optional"))})
                if not ok and not st.get("optional"):
                    try:
                        log[-1]["on_screen"] = self.visible_names()
                    except Exception:
                        pass
                if not ok and not st.get("optional"):
                    break
            if log and not log[-1]["ok"] and not st.get("optional"):
                status = FAILED if reached else NOT_REACHED
                reason = f"step {i}: {log[-1]['what']}"
                break
            act = action_of(st)
            if ok and act not in ("home", "wait") and not str(log[-1]["what"]).startswith("skipped"):
                reached = True
        c.stop_audio()
        seen = next((x.get("on_screen") for x in reversed(log) if x.get("on_screen")), [])
        return {"id": f["id"], "title": f["title"], "codes": f.get("codes", []), "status": status,
                "reason": reason, "on_screen": seen if status != PASSED else [], "seconds": round(time.time() - t0, 1), "steps": log,
                "needs_internet": bool(f.get("needs_internet")), "note": f.get("note", "")}

    def play(self, only=None, skip=None) -> list[dict]:
        results = []
        for f in self.data["flows"]:
            if only and f["id"] not in only:
                continue
            if skip and f["id"] in skip:
                continue
            if f["id"] == "first_open" and not self.c.journey_first_open_pending:
                results.append({"id": f["id"], "title": f["title"], "codes": f.get("codes", []),
                                "status": NOT_REACHED, "reason": "the app was already past its first open",
                                "seconds": 0, "steps": [], "needs_internet": False, "note": ""})
                continue
            r = self.flow(f)
            if f["id"] == "first_open":
                self.c.journey_first_open_pending = False
            ok = r["status"] == PASSED
            self.c.record("journey", f"{r['id']} «{r['title']['ar']}»: {r['status']}"
                          + (f" ({r['reason']})" if r["reason"] else ""), ok, id=r["id"],
                          not_reached=r["status"] == NOT_REACHED)
            results.append(r)
        return results


def summary_lines(results: list[dict], not_reached: list[dict]) -> list[str]:
    n = {k: sum(1 for r in results if r["status"] == k) for k in (PASSED, FAILED, NOT_REACHED)}
    L = ["## Journey (one person, start to finish)", "",
         f"- Flows: {len(results)}; passed {n[PASSED]}, failed {n[FAILED]}, not reached {n[NOT_REACHED]}.", ""]
    for r in results:
        mark = {PASSED: "passed", FAILED: "FAILED", NOT_REACHED: "not reached"}[r["status"]]
        extra = f" — {r['reason']}" if r["reason"] else ""
        if r.get("needs_internet") and r["status"] != PASSED:
            extra += " (needs internet)"
        L.append(f"- **{r['title']['ar']}** ({r['id']}, {', '.join(r['codes'])}): {mark}{extra}")
        if r.get("on_screen"):
            L.append("  - on screen: " + " | ".join(r["on_screen"][:20]))
    L += ["", "### Left out on purpose", ""]
    L += [f"- {x['what']}: {x['why']}" for x in not_reached]
    return L
