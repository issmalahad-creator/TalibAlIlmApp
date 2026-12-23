#!/usr/bin/env python3
"""talib_checker.py: click through every screen of Talib Al-Ilm on Windows.

Launches the Windows build, opens every section of the side menu (the list
comes from the app's own code, see features.json), clicks the controls on
each screen, and writes a report: what worked, what failed, crashes, app log
errors, how long each screen took to appear (lag), and a screenshot of every
step. It is built in the cloud and run on the PC; see RUN.md.

Safety:
  * Refuses to start while the app is already open.
  * Backs up the app's settings file and databases first, and puts them back
    at the end, so the clicks leave no trace in your real data. Nothing is
    deleted: files the run created are moved into the report folder.
  * Never clicks controls whose label reads like delete, clear, reset,
    restore, import, export, backup, share, send, download, buy, sign out,
    save, add or edit (see DENY_* below).
  * Stops cleanly with Ctrl+C, when the mouse is pushed into the top-left
    corner of the screen, or when the time budget runs out, and always
    writes the summary.

Usage (from the repo root, on the PC):
    py tool/ui_checker/talib_checker.py --quick
    py tool/ui_checker/talib_checker.py
    py tool/ui_checker/talib_checker.py --only tasbih,adhkar --max-controls 30
    py tool/ui_checker/talib_checker.py --videos 4-7
"""
from __future__ import annotations

import argparse
import ctypes
import datetime as dt
import json
import os
import re
import shutil
import signal
import subprocess
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
APP_EXE = "talib_alilm_app.exe"
APP_DATA_SUBDIR = Path("com.sunnahinstitute") / "talib_alilm_app"
WINDOW_CLASS = "FLUTTER_RUNNER_WIN32_WINDOW"
DRAWER_WIDTH = 304  # logical px, AppDrawer default
LAG_S = 1.0         # a screen slower than this is flagged as lag
SETTLE_S = 0.45     # the picture must stay still this long to count as "shown"

# Controls never clicked by the inner walk. Long words match anywhere in the
# label; short ones only as the whole label, so «تم» does not catch «تمارين».
DENY_SUBSTR = [
    "حذف", "امسح", "مسح الكل", "إزالة", "ازالة", "إعادة تعيين", "اعادة تعيين", "تصفير", "استعادة", "استرجاع",
    "استيراد", "تصدير", "احتياطي", "تحميل", "تنزيل", "مشاركة", "شارك",
    "إرسال", "ارسال", "أرسل", "ارسل", "شراء", "اشتر", "تبرع", "تسجيل الخروج", "خروج", "احفظ", "حفظ التغييرات",
    "إضافة", "اضافة", "أضف", "اضف", "جديد", "تعديل", "عدّل", "تحرير", "إنهاء", "انهاء", "تسجيل صوت",
    "ابدأ التسجيل", "تيليجرام", "تلغرام", "واتساب", "بريد", "الموقع الإلكتروني", "متصفح", "تثبيت التطبيق",
    "إلغاء الاشتراك", "مسح البيانات", "ختم الختمة", "أعِد جدولة", "اعد جدولة", "نسخ النص",
    "delete", "remove", "clear", "reset", "restore", "import", "export", "backup", "upload", "download",
    "share", "send", "buy", "purchase", "donate", "pay", "sign out", "log out", "logout", "exit", "quit",
    "save", "add ", "new ", "edit ", "rename", "record", "telegram", "whatsapp", "email", "browser",
    "uninstall", "copy", "reschedule", "finish",
]
DENY_EXACT = ["تم", "نعم", "موافق", "إلغاء", "الغاء", "+", "حفظ", "مسح", "نسخ", "رفع", "دفع", "ok", "yes", "done",
              "cancel", "new", "add", "edit", "إغلاق", "close"]

BACK_NAMES = {"ar": ["رجوع", "العودة", "Back"], "en": ["Back"]}
CLOSE_NAMES = {"ar": ["إغلاق", "Close"], "en": ["Close"]}
STOP_AUDIO_NAMES = ["إيقاف", "إيقاف مؤقت", "أوقف", "Pause", "Stop"]
LOG_ERROR_RE = re.compile(
    r"EXCEPTION CAUGHT|Unhandled Exception|Exception:|Error:|═══|RenderFlex overflowed|overflowed by|"
    r"Null check operator|setState\(\) called after dispose|Failed assertion|StackTrace|#0 ",
    re.IGNORECASE)
# Log lines that are not the app's fault and must not fail a step (2026-12-19):
# the Windows engine's accessibility bridge (it logs this once UI Automation,
# i.e. this checker, turns accessibility on), and a server the PC can't reach.
ENGINE_NOISE_RE = re.compile(r"accessibility_bridge\.cc|Failed to update ui::AXTree", re.IGNORECASE)
NETWORK_RE = re.compile(r"SocketException|Failed host lookup|ClientException|HandshakeException|"
                        r"Connection (refused|reset|timed out)|SupabaseMosqueApi", re.IGNORECASE)
# Sections Ismail put on hold: not opened unless named with --only.
ON_HOLD = {"mosques"}


def deny(name: str) -> bool:
    n = (name or "").strip().lower()
    if not n:
        return True
    if n in DENY_EXACT:
        return True
    return any(w in n for w in DENY_SUBSTR)


def now_iso() -> str:
    return dt.datetime.now().isoformat(timespec="seconds")


class Abort(Exception):
    pass


# --------------------------------------------------------------- Win32 bits
class Win:
    def __init__(self):
        self.u32 = ctypes.windll.user32
        try:
            ctypes.windll.shcore.SetProcessDpiAwareness(2)
        except Exception:
            try:
                self.u32.SetProcessDPIAware()
            except Exception:
                pass

    def windows_of(self, pid: int):
        from ctypes import wintypes
        found = []

        @ctypes.WINFUNCTYPE(wintypes.BOOL, wintypes.HWND, wintypes.LPARAM)
        def cb(hwnd, _):
            p = wintypes.DWORD()
            self.u32.GetWindowThreadProcessId(hwnd, ctypes.byref(p))
            if p.value == pid and self.u32.IsWindowVisible(hwnd):
                buf = ctypes.create_unicode_buffer(256)
                self.u32.GetClassNameW(hwnd, buf, 256)
                found.append((hwnd, buf.value))
            return True

        self.u32.EnumWindows(cb, 0)
        return found

    def client_rect(self, hwnd):
        from ctypes import wintypes
        r = wintypes.RECT()
        self.u32.GetClientRect(hwnd, ctypes.byref(r))
        pt = wintypes.POINT(0, 0)
        self.u32.ClientToScreen(hwnd, ctypes.byref(pt))
        return (pt.x, pt.y, pt.x + r.right, pt.y + r.bottom)

    def scale(self, hwnd) -> float:
        try:
            return self.u32.GetDpiForWindow(hwnd) / 96.0
        except Exception:
            return 1.0

    def work_area(self):
        from ctypes import wintypes
        r = wintypes.RECT()
        self.u32.SystemParametersInfoW(0x0030, 0, ctypes.byref(r), 0)  # SPI_GETWORKAREA
        return (r.left, r.top, r.right, r.bottom)

    def size_client(self, hwnd, w, h):
        """Resize so the client area is w×h physical px, top-left of the work area."""
        from ctypes import wintypes
        self.u32.ShowWindow(hwnd, 9)  # SW_RESTORE
        wr, cr = wintypes.RECT(), wintypes.RECT()
        self.u32.GetWindowRect(hwnd, ctypes.byref(wr))
        self.u32.GetClientRect(hwnd, ctypes.byref(cr))
        extra_w = (wr.right - wr.left) - cr.right
        extra_h = (wr.bottom - wr.top) - cr.bottom
        wl, wt, wrr, wb = self.work_area()
        h = min(h, (wb - wt) - extra_h)
        self.u32.MoveWindow(hwnd, wl + 20, wt, w + extra_w, h + extra_h, True)

    def foreground(self, hwnd):
        try:
            self.u32.ShowWindow(hwnd, 9)
            self.u32.SetForegroundWindow(hwnd)
        except Exception:
            pass

    def hung(self, hwnd) -> bool:
        try:
            return bool(self.u32.IsHungAppWindow(hwnd))
        except Exception:
            return False

    def cursor(self):
        from ctypes import wintypes
        pt = wintypes.POINT()
        self.u32.GetCursorPos(ctypes.byref(pt))
        return pt.x, pt.y

    def close(self, hwnd):
        self.u32.PostMessageW(hwnd, 0x0010, 0, 0)  # WM_CLOSE


# ------------------------------------------------------------- screen grabs
class Grabber:
    def __init__(self):
        try:
            import mss  # fast
            self._mss = mss.mss()
        except Exception:
            self._mss = None

    def grab(self, rect):
        from PIL import Image, ImageGrab
        l, t, r, b = rect
        if self._mss is not None:
            shot = self._mss.grab({"left": l, "top": t, "width": r - l, "height": b - t})
            return Image.frombytes("RGB", shot.size, shot.bgra, "raw", "BGRX")
        return ImageGrab.grab(bbox=rect, all_screens=True)

    @staticmethod
    def small(img):
        return img.convert("L").resize((max(1, img.width // 4), max(1, img.height // 4)))

    @staticmethod
    def diff(a, b) -> float:
        from PIL import ImageChops, ImageStat
        if a is None or b is None or a.size != b.size:
            return 255.0
        return ImageStat.Stat(ImageChops.difference(a, b)).mean[0]

    @staticmethod
    def changed(a, b) -> bool:
        """A visible change anywhere, small ones included.

        The window-wide mean alone missed small changes (a chip turning
        green, a tick, a counter going 0 → 1, a popup menu): the Lenovo run of
        2026-12-19 listed 36 such clicks as "nothing visible changed". Also
        count the share of pixels that changed clearly; about a 16 × 16 px
        patch at full size is enough, a blinking text caret is not.
        """
        if Grabber.diff(a, b) > 1.5:
            return True
        from PIL import ImageChops
        d = ImageChops.difference(a, b).point(lambda v: 255 if v > 24 else 0)
        moved = d.histogram()[255]
        return moved >= max(12, int(a.width * a.height * 0.0004))


# ----------------------------------------------------------- UI Automation
class Uia:
    """Thin wrapper over the native UIA API (fast FindAll by name)."""

    CLICKABLE = ("Button", "TabItem", "ListItem", "Hyperlink", "MenuItem", "SplitButton")

    def __init__(self):
        from pywinauto.uia_defines import IUIA
        self.I = IUIA()
        self.iuia = self.I.iuia
        self.dll = self.I.UIA_dll
        self.ct = self.I.known_control_types  # name -> id
        self.ct_name = {v: k for k, v in self.ct.items()}

    def root(self, hwnd):
        return self.iuia.ElementFromHandle(hwnd)

    @staticmethod
    def rect(e):
        r = e.CurrentBoundingRectangle
        return (r.left, r.top, r.right, r.bottom)

    def info(self, e):
        try:
            return {"name": e.CurrentName or "", "type": self.ct_name.get(e.CurrentControlType, str(e.CurrentControlType)),
                    "rect": self.rect(e), "offscreen": bool(e.CurrentIsOffscreen), "enabled": bool(e.CurrentIsEnabled)}
        except Exception:
            return None

    def _all(self, root, cond):
        try:
            arr = root.FindAll(self.dll.TreeScope_Descendants, cond)
        except Exception:
            return []
        out = []
        for i in range(arr.Length):
            inf = self.info(arr.GetElement(i))
            if inf and not inf["offscreen"] and inf["rect"][2] > inf["rect"][0] and inf["rect"][3] > inf["rect"][1]:
                out.append(inf)
        return out

    def by_name(self, root, name):
        cond = self.iuia.CreatePropertyCondition(self.dll.UIA_NamePropertyId, name)
        return self._all(root, cond)

    def clickables(self, root):
        conds = [self.iuia.CreatePropertyCondition(self.dll.UIA_ControlTypePropertyId, self.ct[t])
                 for t in self.CLICKABLE if t in self.ct]
        cond = conds[0]
        for c in conds[1:]:
            cond = self.iuia.CreateOrCondition(cond, c)
        return self._all(root, cond)

    def everything(self, root):
        return self._all(root, self.iuia.CreateTrueCondition())

    def focused_name(self):
        try:
            return self.iuia.GetFocusedElement().CurrentName or ""
        except Exception:
            return ""


# ------------------------------------------------------------------ backup
class DataGuard:
    def __init__(self, out: Path, log):
        self.out = out / "backup"
        self.log = log
        appdata = os.environ.get("APPDATA", "")
        self.data = Path(appdata) / APP_DATA_SUBDIR if appdata else None
        self.saved: list[Path] = []  # paths relative to data dir
        self.before: set[str] = set()

    def _targets(self):
        if not self.data or not self.data.exists():
            return []
        out = []
        for p in self.data.iterdir():
            if p.is_file() and (p.suffix.lower() in (".json", ".db") or "-wal" in p.name or "-shm" in p.name or "-journal" in p.name):
                out.append(p)
        db = self.data / "databases"
        if db.exists():
            out += [p for p in db.rglob("*") if p.is_file()]
        return out

    def backup(self, max_mb: int):
        if not self.data:
            self.log("APPDATA not set; no backup taken")
            return False
        if not self.data.exists():
            self.log(f"No app data yet at {self.data}: first run, nothing to back up")
            return True
        files = self._targets()
        total = sum(p.stat().st_size for p in files) / 1e6
        if total > max_mb:
            raise SystemExit(f"App data to back up is {total:.0f} MB, over --max-backup-mb {max_mb}. Raise the limit or free space.")
        self.out.mkdir(parents=True, exist_ok=True)
        for p in files:
            rel = p.relative_to(self.data)
            dest = self.out / "before_run" / rel
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(p, dest)
            self.saved.append(rel)
        self.before = {str(p.relative_to(self.data)) for p in self.data.rglob("*") if p.is_file()}
        self.log(f"Backed up {len(files)} files ({total:.1f} MB) from {self.data} to {self.out / 'before_run'}")
        return True

    def prefs_path(self) -> Path | None:
        return self.data / "shared_preferences.json" if self.data else None

    def set_prefs(self, values: dict):
        p = self.prefs_path()
        if not p:
            return
        data = {}
        if p.exists():
            try:
                data = json.loads(p.read_text(encoding="utf-8"))
            except Exception:
                self.log("shared_preferences.json unreadable; not changing settings")
                return
        p.parent.mkdir(parents=True, exist_ok=True)
        data.update({f"flutter.{k}": v for k, v in values.items()})
        p.write_text(json.dumps(data, ensure_ascii=False), encoding="utf-8")

    def read_pref(self, key, default=None):
        p = self.prefs_path()
        try:
            return json.loads(p.read_text(encoding="utf-8")).get(f"flutter.{key}", default)
        except Exception:
            return default

    def restore(self):
        if not self.data or not self.saved and not self.before:
            return "nothing to restore"
        moved = []
        # SQLite side files that the run created would not match the restored
        # database: move them (never delete) into the report folder.
        for p in self.data.rglob("*"):
            rel = str(p.relative_to(self.data))
            if p.is_file() and rel not in self.before and ("-wal" in p.name or "-shm" in p.name or "-journal" in p.name):
                dest = self.out / "created_by_run" / rel
                dest.parent.mkdir(parents=True, exist_ok=True)
                shutil.move(str(p), dest)
                moved.append(rel)
        for rel in self.saved:
            src = self.out / "before_run" / rel
            dest = self.data / rel
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(src, dest)
        new_files = sorted({str(p.relative_to(self.data)) for p in self.data.rglob("*") if p.is_file()} - self.before)
        return {"restored": len(self.saved), "moved_side_files": moved, "new_files_left_in_place": new_files[:50]}


# -------------------------------------------------------------- where results go
def roomiest_fixed_drive() -> tuple[str, int] | None:
    """The local fixed drive (no USB stick, CD or network share) with the most free space."""
    if sys.platform != "win32":
        return None
    k32 = ctypes.windll.kernel32
    mask = k32.GetLogicalDrives()
    best = None
    for i in range(26):
        if not mask & (1 << i):
            continue
        root = f"{chr(65 + i)}:\\"
        if k32.GetDriveTypeW(ctypes.c_wchar_p(root)) != 3:  # 3 = DRIVE_FIXED
            continue
        try:
            free = shutil.disk_usage(root).free
        except OSError:
            continue
        if best is None or free > best[1]:
            best = (root, free)
    return best


def results_folder(args) -> Path:
    if args.out:
        return Path(args.out).resolve()
    stamp = dt.datetime.now().strftime("%Y%m%d-%H%M")
    name = f"run-{stamp}-" + ("videos" if args.videos_only else "quick" if args.quick else "full")
    if args.results_root:
        return (Path(args.results_root) / name).resolve()
    best = roomiest_fixed_drive()
    if best:
        return Path(best[0]) / "TalibCheckResults" / name
    return (REPO / "ui_check_results" / name).resolve()


# -------------------------------------------------------------- the checker
class Checker:
    def __init__(self, args):
        self.args = args
        self.out = results_folder(args)
        (self.out / "shots").mkdir(parents=True, exist_ok=True)
        self.steps: list[dict] = []
        self.meta: dict = {"started": now_iso(), "args": vars(args), "restarts": 0}
        self.win = Win()
        self.grab = Grabber()
        self.uia = Uia()
        self.guard = DataGuard(self.out, self.say)
        self.proc = None
        self.hwnd = None
        self.log_file = self.out / "app_log.txt"
        self.log_pos = 0
        self.lang = args.lang
        self.deadline = time.time() + args.max_minutes * 60
        self.features = json.loads((HERE / "features.json").read_text(encoding="utf-8"))
        self.journey_first_open_pending = False
        self.n = 0

    # ---- logging
    def say(self, msg):
        line = f"[{time.strftime('%H:%M:%S')}] {msg}"
        print(line, flush=True)
        with open(self.out / "checker_log.txt", "a", encoding="utf-8") as f:
            f.write(line + "\n")

    def T(self, key):
        """Text of a drawer string in the app's language."""
        return self.features["drawer"][key].get(self.lang) or self.features["drawer"][key]["ar"]

    def title(self, feat):
        return feat["title"].get(self.lang) or feat["title"]["ar"]

    # ---- safety
    def guard_tick(self):
        x, y = self.win.cursor()
        if x <= 2 and y <= 2:
            raise Abort("mouse pushed into the top-left corner")
        if time.time() > self.deadline:
            raise Abort(f"time budget of {self.args.max_minutes} min used up")

    # ---- app process
    def find_exe(self):
        if self.args.exe:
            p = Path(self.args.exe)
            if not p.exists():
                raise SystemExit(f"--exe not found: {p}")
            return p
        for mode in ("Release", "Profile", "Debug"):
            p = REPO / "build" / "windows" / "x64" / "runner" / mode / APP_EXE
            if p.exists():
                return p
        raise SystemExit("No Windows build found. Build it first: py tool/build_windows.py --flavor full")

    @staticmethod
    def app_running():
        try:
            out = subprocess.run(["tasklist", "/FI", f"IMAGENAME eq {APP_EXE}"], capture_output=True, text=True).stdout
            return APP_EXE.lower() in out.lower()
        except Exception:
            return False

    def launch(self):
        exe = self.find_exe()
        self.meta["exe"] = str(exe)
        logf = open(self.log_file, "ab")
        DETACHED = 0x00000008
        t0 = time.time()
        self.proc = subprocess.Popen([str(exe)], cwd=str(exe.parent), stdout=logf, stderr=subprocess.STDOUT,
                                     stdin=subprocess.DEVNULL, creationflags=DETACHED)
        self.hwnd = None
        while time.time() - t0 < 30:
            if self.proc.poll() is not None:
                raise RuntimeError(f"app exited during start, code {self.proc.returncode}")
            for hwnd, cls in self.win.windows_of(self.proc.pid):
                if cls == WINDOW_CLASS:
                    self.hwnd = hwnd
                    break
            if self.hwnd:
                break
            time.sleep(0.05)
        if not self.hwnd:
            raise RuntimeError("app window did not appear within 30 s")
        window_s = time.time() - t0
        s = self.win.scale(self.hwnd)
        self.win.size_client(self.hwnd, int(self.args.width * s), int(self.args.height * s))
        self.win.foreground(self.hwnd)
        time.sleep(0.3)
        self.meta["scale"] = s
        self.meta["client_rect"] = self.win.client_rect(self.hwnd)
        return t0, window_s

    def alive(self):
        return self.proc is not None and self.proc.poll() is None

    def quit_app(self):
        if not self.alive():
            return
        try:
            self.win.close(self.hwnd)
            self.proc.wait(timeout=10)
        except Exception:
            self.say("App did not close in 10 s; ending it")
            self.proc.kill()
            self.proc.wait(timeout=10)

    # ---- geometry
    @property
    def rect(self):
        return self.win.client_rect(self.hwnd)

    @property
    def s(self):
        return self.meta.get("scale", 1.0)

    @property
    def rtl(self):
        return self.lang == "ar"

    def point(self, by, value):
        l, t, r, b = self.rect
        s = self.s
        if by == "fraction":
            return int(l + value[0] * (r - l)), int(t + value[1] * (b - t))
        if by == "fraction_in_drawer":
            dw = DRAWER_WIDTH * s
            dl = r - dw if self.rtl else l
            return int(dl + value[0] * dw), int(t + value[1] * (b - t))
        dx, dy = value[0] * s, value[1] * s
        if by in ("offset_from_top_right_px", "fallback_offset_from_top_right_px"):
            return int(r + dx), int(t + dy)
        if by == "offset_from_top_left_px":
            return int(l + dx), int(t + dy)
        if by == "offset_from_top_center_px":
            return int((l + r) / 2 + dx), int(t + dy)
        if by == "offset_from_bottom_left_px":
            return int(l + dx), int(b + dy)
        if by == "offset_from_bottom_center_px":
            return int((l + r) / 2 + dx), int(b + dy)
        raise ValueError(by)

    def mirror(self, by, value):
        """Offsets are written for the Arabic (right-to-left) layout; flip them for English."""
        if self.rtl or "fraction" in by:
            return self.point(by, value)
        l, t, r, b = self.rect
        dx, dy = value[0] * self.s, value[1] * self.s
        if "top_right" in by:
            return int(l - dx), int(t + dy)
        if "bottom_left" in by:
            return int(r - dx), int(b + dy)
        return self.point(by, value)

    # ---- finding
    def root(self):
        return self.uia.root(self.hwnd)

    def find(self, names, region=None, contains=False, types=None):
        """First visible element whose name is one of names (exact, then contains)."""
        names = [names] if isinstance(names, str) else names
        root = self.root()
        for n in names:
            hits = self.uia.by_name(root, n)
            hits = [h for h in hits if self._inside(h, region) and (not types or h["type"] in types)]
            if hits:
                return hits[0]
        if contains:
            allx = self.uia.everything(root)
            for n in names:
                for h in allx:
                    if n and n in h["name"] and self._inside(h, region) and (not types or h["type"] in types):
                        return h
        return None

    def _inside(self, h, region):
        cx, cy = (h["rect"][0] + h["rect"][2]) / 2, (h["rect"][1] + h["rect"][3]) / 2
        l, t, r, b = region or self.rect
        return l <= cx <= r and t <= cy <= b

    def wait_find(self, names, timeout, **kw):
        end = time.time() + timeout
        while time.time() < end:
            h = self.find(names, **kw)
            if h:
                return h
            time.sleep(0.15)
        return None

    @staticmethod
    def center(h):
        l, t, r, b = h["rect"]
        return int((l + r) / 2), int((t + b) / 2)

    # ---- input
    def click_at(self, xy):
        from pywinauto import mouse
        self.guard_tick()
        self.win.foreground(self.hwnd)
        mouse.click(button="left", coords=xy)

    def drag(self, a, b):
        """Press at a, move to b in small steps, release (text selection, sliders)."""
        from pywinauto import mouse
        self.guard_tick()
        self.win.foreground(self.hwnd)
        mouse.press(button="left", coords=a)
        time.sleep(0.6)  # long-press first, so text selection starts
        for i in range(1, 11):
            mouse.move(coords=(int(a[0] + (b[0] - a[0]) * i / 10), int(a[1] + (b[1] - a[1]) * i / 10)))
            time.sleep(0.03)
        mouse.release(button="left", coords=b)

    def hover_at(self, xy):
        from pywinauto import mouse
        self.guard_tick()
        mouse.move(coords=xy)

    def scroll_at(self, xy, clicks):
        from pywinauto import mouse
        self.guard_tick()
        mouse.scroll(coords=xy, wheel_dist=clicks)

    def keys(self, spec):
        from pywinauto import keyboard
        self.guard_tick()
        self.win.foreground(self.hwnd)
        keyboard.send_keys(spec, pause=0.03)

    def type_text(self, text):
        esc = "".join("{%s}" % c if c in "{}+^%~()[]" else ("{SPACE}" if c == " " else c) for c in text)
        self.keys(esc)

    # ---- timing
    def shot(self):
        return self.grab.grab(self.rect)

    def settle(self, before_small, timeout):
        """Wait until the picture changes and then holds still for SETTLE_S."""
        t0 = time.time()
        first_change = None
        last = before_small
        still_since = None
        hung = False
        while True:
            el = time.time() - t0
            if not self.alive():
                return {"first_change_s": first_change, "shown_s": None, "crashed": True, "hung": hung}
            if self.win.hung(self.hwnd):
                hung = True
            cur = Grabber.small(self.shot())
            if first_change is None and Grabber.changed(cur, before_small):
                first_change = round(el, 3)
            if Grabber.diff(cur, last) < 0.8:
                still_since = still_since or el
                if el - still_since >= SETTLE_S and (first_change is not None or el > 1.5):
                    shown = round(still_since, 3)
                    return {"first_change_s": first_change, "shown_s": shown, "kept_moving": False, "hung": hung,
                            "no_visible_change": first_change is None}
            else:
                still_since = None
            last = cur
            if el > timeout:
                return {"first_change_s": first_change, "shown_s": None, "kept_moving": True, "hung": hung}
            time.sleep(0.03)

    # ---- app log
    def new_log_errors(self):
        try:
            with open(self.log_file, "rb") as f:
                f.seek(self.log_pos)
                chunk = f.read().decode("utf-8", "replace")
                self.log_pos = f.tell()
        except Exception:
            return []
        lines = [ln.strip() for ln in chunk.splitlines() if ln.strip()]
        return [ln[:400] for ln in lines if LOG_ERROR_RE.search(ln)][:30]

    # ---- recording
    def record(self, phase, label, ok, **extra):
        self.n += 1
        shot_name = None
        if self.alive() and not extra.pop("no_shot", False):
            try:
                shot_name = f"shots/{self.n:04d}_{re.sub(r'[^A-Za-z0-9_-]+', '_', phase + '_' + extra.get('id', ''))[:60]}.png"
                self.shot().save(self.out / shot_name)
            except Exception as e:
                shot_name = None
                extra.setdefault("notes", []).append(f"screenshot failed: {e}")
        all_errs = self.new_log_errors()
        engine = [e for e in all_errs if ENGINE_NOISE_RE.search(e)]
        network = [e for e in all_errs if not ENGINE_NOISE_RE.search(e) and NETWORK_RE.search(e)]
        errs = [e for e in all_errs if e not in engine and e not in network]
        if engine:
            extra["engine_notes"] = len(engine)
        if network:
            extra["server_unreachable"] = network[:3]
        t = extra.get("timing") or {}
        limit = extra.pop("lag_limit", LAG_S)
        lag = bool(t.get("shown_s") and t["shown_s"] > limit) or bool(t.get("kept_moving")) or bool(t.get("hung"))
        step = {"n": self.n, "time": now_iso(), "phase": phase, "label": label, "ok": bool(ok) and not errs,
                "lag": lag, "log_errors": errs, "screenshot": shot_name, **extra}
        if not self.alive():
            step["crashed"] = True
            step["ok"] = False
            step["exit_code"] = self.proc.returncode if self.proc else None
        self.steps.append(step)
        flag = "OK " if step["ok"] else "BAD"
        tim = f" {t.get('shown_s')}s" if t.get("shown_s") is not None else (" still moving" if t.get("kept_moving") else "")
        self.say(f"{flag}{' LAG' if lag else ''} {phase}: {label}{tim}{' via fallback' if extra.get('fallback') else ''}")
        self.flush()
        return step

    def flush(self):
        data = {"meta": {**self.meta, "updated": now_iso()}, "steps": self.steps}
        (self.out / "report.json").write_text(json.dumps(data, ensure_ascii=False, indent=1), encoding="utf-8")

    # ---- navigation
    def drawer_button(self, timeout=2.0):
        return self.wait_find(self.T("drawer_title"), timeout, types=("Button",)) or \
            self.wait_find(self.T("drawer_title"), 0.3)

    def back_button(self):
        top = self.rect
        region = (top[0], top[1], top[2], top[1] + int(90 * self.s))
        return self.find(BACK_NAMES[self.lang] + CLOSE_NAMES[self.lang], region=region)

    def is_home(self):
        # Some pushed screens (the Home dashboard section) carry their own
        # «كل الأقسام» button too, so a visible back button means "not home".
        b = self.drawer_button(timeout=0.6)
        return b is not None and not self.drawer_open() and self.back_button() is None

    def drawer_open(self):
        """The side menu shows its search box, or at least its ✕ at the top of the menu panel."""
        if self.find(self.T("drawer_search_hint")) is not None:
            return True
        l, t, r, b = self.drawer_region()
        return self.find(CLOSE_NAMES[self.lang], region=(l, t, r, t + int(80 * self.s))) is not None

    def wait_drawer(self, timeout):
        end = time.time() + timeout
        while time.time() < end:
            if self.drawer_open():
                return True
            time.sleep(0.15)
        return False

    def menu_ready(self):
        """The «كل الأقسام» button is on screen and nothing covers it (no menu, dialog or sheet)."""
        return self.drawer_button(timeout=0.6) is not None and not self.drawer_open()

    def go_home(self, max_tries=9):
        """Back out to a screen where the side menu can be opened.

        Home proper has «كل الأقسام» and no back button. Several pushed screens
        (the Mushaf reader, the Home dashboard) carry «كل الأقسام» too; if
        backing out of them stalls, opening the menu from there is good enough,
        which avoids the app restarts of the 2026-12-19 run. When it stays
        stuck, the screen is logged by its visible labels and a screenshot.
        """
        bar_tried = tap_tried = esc_tried = False
        last_names = None
        for i in range(max_tries):
            if not self.alive():
                return False
            if self.is_home():
                return True
            names = self.screen_names()
            if "تخطي" in names and ({"التالي", "ابدأ الآن"} & names):
                # The welcome slides (first open) have no back button and no
                # menu; «تخطي» finishes them. On 2026-12-19 a missed language
                # tap left the app here and five later flows never started.
                skip = next((h for h in self.uia.everything(self.root())
                             if (h["name"] or "").strip() == "تخطي" and self._inside(h, self.rect)), None)
                if skip is not None:
                    self.click_at(self.center(skip))
                    time.sleep(1.2)
                    continue
            if self.drawer_open():
                self.keys("{ESC}")
            elif (b := self.back_button()) is not None:
                self.click_at(self.center(b))
            elif not esc_tried:
                esc_tried = True
                self.keys("{ESC}")  # closes a dialog, sheet or popup menu
            elif not tap_tried:
                # A full-screen reader (the Mushaf section) hides its top bar
                # until the page is tapped; the next round finds its back button.
                tap_tried = True
                self.click_at(self.point("fraction", [0.5, 0.5]))
            elif self.menu_ready():
                return True
            elif not bar_tried:
                # The Mushaf home hides its top bar; the round button brings it back.
                bar_tried = True
                self.click_at(self.mirror("offset_from_bottom_left_px", [36, -36]))
            else:
                self.click_at(self.mirror("fallback_offset_from_top_right_px", [-28, 28]))
            time.sleep(0.6)
            if names == last_names and self.menu_ready():
                return True  # backing out changes nothing any more, but the menu works here
            last_names = names
        if self.is_home() or self.menu_ready():
            return True
        top = sorted(n for n in (last_names or set()) if len(n) < 60)[:10]
        self.record("stuck", "could not get back to home; visible labels: " + " | ".join(top), False)
        return False

    def open_drawer(self):
        b = self.drawer_button()
        fb = False
        if b:
            self.click_at(self.center(b))
        else:
            fb = True
            self.click_at(self.mirror("fallback_offset_from_top_right_px", [-28, 24]))
        return self.wait_drawer(3.0), fb

    def drawer_region(self):
        l, t, r, b = self.rect
        dw = int(DRAWER_WIDTH * self.s) + 4
        return (r - dw, t, r, b) if self.rtl else (l, t, l + dw, b)

    def open_section(self, feat):
        """Menu → search → tap the result. Returns (ok, used_fallback, notes)."""
        notes, fb = [], False
        ok, f1 = self.open_drawer()
        fb |= f1
        if not ok:
            return False, fb, ["side menu did not open"]
        box = self.find(self.T("drawer_search_hint"))
        if box:
            self.click_at(self.center(box))
        else:
            fb = True
            self.click_at(self.mirror("fallback_offset_from_top_right_px", [-152, 92]))
        time.sleep(0.25)
        title = self.title(feat)
        self.type_text(title)
        time.sleep(0.6)
        region = self.drawer_region()
        hit = self.wait_find(title, 2.5, region=region, types=Uia.CLICKABLE) or self.find(title, region=region)
        if not hit:
            hit = self.find(title, region=region, contains=True)
            if hit:
                notes.append(f"result matched by partial name «{hit['name']}»")
        before = Grabber.small(self.shot())
        if hit:
            self.click_at(self.center(hit))
        else:
            fb = True
            notes.append("result not visible to UI Automation; clicked the first result position")
            self.click_at(self.mirror("fallback_offset_from_top_right_px", [-152, 150]))
        return before, fb, notes

    # ---------------------------------------------------------------- phases
    def phase_start(self):
        if self.app_running():
            raise SystemExit(f"{APP_EXE} is already open. Close it first (data must not change during the run).")
        self.guard.backup(self.args.max_backup_mb)
        prefs = {}
        if self.args.lang:
            prefs["app_ui_language"] = self.args.lang
        if self.args.first_run or self.args.journey:
            prefs["has_seen_onboarding"] = False
        if prefs and self.guard.data and self.guard.data.exists():
            self.guard.set_prefs(prefs)
            self.say(f"Settings for this run: {prefs} (restored at the end)")
        first_run = self.args.first_run or self.args.journey or not self.guard.read_pref("has_seen_onboarding", False)
        t0, window_s = self.launch()
        self.record("startup", "window appeared", True, timing={"shown_s": round(window_s, 3)}, no_shot=True, lag_limit=3.0)
        tap = "اضغط للمتابعة" if self.lang == "ar" else "Tap to continue"
        h = self.wait_find(tap, 15.0, contains=True)
        if h:
            # The splash holds 2.4 to 4.2 s on purpose (brand_splash.dart), so lag here means over 8 s.
            self.record("startup", "splash ready («اضغط للمتابعة»)", True, timing={"shown_s": round(time.time() - t0, 3)},
                        lag_limit=8.0)
            self.click_at(self.point("fraction", [0.5, 0.4]))
        else:
            self.record("startup", "splash «tap to continue» text not seen in 15 s", False, fallback=True,
                        notes=["clicked the splash anyway"])
            self.click_at(self.point("fraction", [0.5, 0.4]))
        if first_run and self.args.journey:
            self.journey_first_open_pending = True  # the journey's first flow walks it, as a user would
            return
        if first_run:
            self.phase_onboarding()
        home = self.drawer_button(timeout=15.0)
        self.record("startup", "home screen ready (button «كل الأقسام»)", home is not None,
                    timing={"shown_s": round(time.time() - t0, 3)}, lag_limit=10.0,
                    notes=[] if home else ["the «كل الأقسام» button was not found by name"])

    def phase_onboarding(self):
        lang_title = "اختر لغتك"
        h = self.wait_find(lang_title, 6.0, contains=True)
        self.record("onboarding", "language page", h is not None)
        card = self.find("العربية") if self.lang == "ar" else self.find("English")
        if card:
            self.click_at(self.center(card))
        else:
            self.record("onboarding", "language card not found", False)
            return
        nxt = "التالي" if self.lang == "ar" else "Next"
        start = "ابدأ الآن" if self.lang == "ar" else "Start now"
        for i in range(6):
            before = Grabber.small(self.shot())
            b = self.wait_find(start, 1.0) or self.wait_find(nxt, 2.0)
            if not b:
                self.record("onboarding", f"slide {i + 1}: no «{nxt}» button", False)
                return
            is_start = b["name"] == start
            self.click_at(self.center(b))
            t = self.settle(before, 6.0)
            self.record("onboarding", f"slide {i + 1}: «{b['name']}»", True, timing=t)
            if is_start:
                return

    def phase_home(self):
        """The Mushaf home: page turns, go-to, bar toggle."""
        if not self.go_home():
            self.record("home", "could not reach the home screen", False)
            return
        self.win.foreground(self.hwnd)
        time.sleep(0.4)
        for label, key in [("next page (←)", "{LEFT}"), ("previous page (→)", "{RIGHT}"),
                           ("Page Down", "{PGDN}"), ("Page Up", "{PGUP}")]:
            before = Grabber.small(self.shot())
            self.keys(key)
            t = self.settle(before, 4.0)
            self.record("home", f"Mushaf {label}", not t.get("no_visible_change"), timing=t,
                        notes=["the page did not change"] if t.get("no_visible_change") else [])
        before = Grabber.small(self.shot())
        self.keys("^g")
        t = self.settle(before, 4.0)
        self.record("home", "Ctrl+G opens «انتقل إلى»", not t.get("no_visible_change"), timing=t)
        self.keys("{ESC}")
        time.sleep(0.5)
        for i in range(2):
            before = Grabber.small(self.shot())
            self.click_at(self.mirror("offset_from_bottom_left_px", [36, -36]))
            t = self.settle(before, 3.0)
            self.record("home", f"show/hide bar button ({i + 1})", True, timing=t)
        self.go_home()

    def phase_sections(self):
        feats = self.features["features"]
        if self.args.only:
            want = set(self.args.only.split(","))
            feats = [f for f in feats if f["id"] in want]
        if self.args.skip:
            skip = set(self.args.skip.split(","))
            feats = [f for f in feats if f["id"] not in skip]
        if not self.args.only:
            feats = [f for f in feats if f["id"] not in ON_HOLD]
        for feat in feats:
            self.ensure_app()
            if not self.go_home():
                # Restart and still test this section: before 2026-12-19 the
                # section was skipped, so «الحفظ», «الكتاب» and «التنزيلات
                # والمساحة» were never opened after the Mushaf and Home screens.
                self.restart(f"stuck away from home before {feat['id']}")
                if not self.go_home():
                    self.record("section", f"{feat['id']}: could not get back to home first", False, id=feat["id"])
                    continue
            opened = self.open_section(feat)
            if opened[0] is False:
                self.record("section", f"{feat['id']} «{self.title(feat)}»: {opened[2][0]}", False,
                            id=feat["id"], fallback=opened[1])
                continue
            before, fb, notes = opened
            t = self.settle(before, self.args.screen_timeout)
            still_home = self.drawer_open()
            ok = self.alive() and not still_home and not t.get("no_visible_change")
            if still_home:
                notes.append("the side menu was still open after the tap")
            if t.get("kept_moving"):
                notes.append(f"the screen was still moving after {self.args.screen_timeout} s (spinner or animation)")
            self.record("section", f"{feat['id']} «{self.title(feat)}»", ok, id=feat["id"], timing=t,
                        fallback=fb, notes=notes)
            if not self.alive():
                self.restart("crash")
                continue
            if self.args.max_controls > 0 and feat["id"] not in ("mushaf",) and ok:
                self.walk_controls(feat)
            self.stop_audio()

    def screen_names(self):
        return {h["name"] for h in self.uia.everything(self.root()) if h["name"]}

    def walk_controls(self, feat):
        base_img = Grabber.small(self.shot())
        base_names = self.screen_names()
        ctrls, seen, unlabelled = [], set(), 0
        for h in self.uia.clickables(self.root()):
            if not self._inside(h, self.rect):
                continue
            key = (h["name"], h["rect"][0] // 8, h["rect"][1] // 8)
            if key in seen:
                continue
            seen.add(key)
            if not h["name"].strip():
                unlabelled += 1
                continue
            if h["name"] in BACK_NAMES[self.lang] + CLOSE_NAMES[self.lang]:
                continue
            if h["name"] == self.T("drawer_title"):
                continue
            ctrls.append(h)
        skipped = [h["name"] for h in ctrls if deny(h["name"])]
        todo = [h for h in ctrls if not deny(h["name"])][: self.args.max_controls]
        self.record("controls", f"{feat['id']}: {len(ctrls)} labelled controls, {unlabelled} without a label, "
                    f"{len(skipped)} skipped as unsafe, clicking {len(todo)}", True, id=feat["id"],
                    controls=[h["name"][:60] for h in ctrls], skipped_unsafe=skipped, unlabelled=unlabelled, no_shot=True)
        for h in todo:
            self.ensure_app()
            # Find it again: an earlier click may have moved or hidden it.
            cur = [x for x in self.uia.by_name(self.root(), h["name"]) if self._inside(x, self.rect)]
            if not cur:
                self.record("control", f"{feat['id']} › «{h['name'][:50]}»: no longer on screen", True,
                            id=feat["id"], skipped=True, no_shot=True)
                continue
            target = min(cur, key=lambda x: abs(x["rect"][1] - h["rect"][1]) + abs(x["rect"][0] - h["rect"][0]))
            before = Grabber.small(self.shot())
            self.click_at(self.center(target))
            tm = self.settle(before, self.args.screen_timeout)
            outcome = "nothing visible changed" if tm.get("no_visible_change") else "changed"
            self.record("control", f"{feat['id']} › «{h['name'][:50]}» ({h['type']})", self.alive(), id=feat["id"],
                        timing=tm, outcome=outcome)
            if not self.alive():
                self.restart("crash")
                return
            self.undo_to(feat, base_img, base_names, keep_tabs=h["type"] == "TabItem")

    def undo_to(self, feat, base_img, base_names, keep_tabs):
        """Close whatever the click opened and get back to the section screen."""
        for _ in range(3):
            if keep_tabs:
                return
            now = Grabber.small(self.shot())
            if Grabber.diff(now, base_img) < 3.0:
                return
            names = self.screen_names()
            overlap = len(names & base_names) / max(1, len(base_names | names))
            if overlap > 0.5:
                return  # same screen, changed in place
            if self.is_home():
                break
            self.keys("{ESC}")
            time.sleep(0.5)
            names = self.screen_names()
            if len(names & base_names) / max(1, len(base_names | names)) > 0.5:
                return
            bb = self.back_button()
            if bb:
                self.click_at(self.center(bb))
                time.sleep(0.6)
        if self.is_home():
            self.say(f"  back at home; opening {feat['id']} again")
            opened = self.open_section(feat)
            if opened[0] is not False:
                self.settle(opened[0], self.args.screen_timeout)

    def stop_audio(self):
        h = self.find(STOP_AUDIO_NAMES)
        if h:
            self.click_at(self.center(h))
            time.sleep(0.3)

    # ---- video dry run (scripts.json)
    def phase_videos(self):
        path = Path(self.args.video_scripts)
        data = json.loads(path.read_text(encoding="utf-8"))
        lo, hi = (int(x) for x in (self.args.videos.split("-") + [self.args.videos])[:2])
        speed = self.args.video_wait_factor
        for v in data["videos"]:
            if not lo <= v["day"] <= hi:
                continue
            if v["day"] <= 3:
                self.record("video", f"day {v['day']} {v['code']}: needs a first-run app; covered by --first-run", True,
                            id=v["code"], skipped=True, no_shot=True)
                continue
            self.ensure_app()
            self.go_home()
            for st in v["steps"]:
                self.video_step(v, st, speed)
            self.go_home()

    def video_step(self, v, st, speed):
        act, f = st["action"], st.get("find") or {}
        label = f"day {v['day']} {v['code']} #{st['n']} {act} «{st['control'][:50]}»"
        found_by, xy, ok = None, None, True
        if act == "launch":
            return
        if f.get("by") in ("text", "name"):
            h = self.wait_find(f["value"], 3.0 if act != "wait_for" else st.get("wait_s", 5), contains=True)
            if h:
                found_by, xy = "uia", self.center(h)
            else:
                fb = [k for k in f if k.startswith("fallback_")]
                if fb:
                    found_by, xy = "fallback", self.mirror(fb[0], f[fb[0]])
                else:
                    ok = act == "hover"
                    found_by = "not found"
        elif f.get("by") == "focused":
            found_by = "focused"
        elif f.get("by"):
            found_by, xy = "position", self.point(f["by"], f["value"])
        before = Grabber.small(self.shot())
        tm = None
        if act in ("click",) and xy:
            self.click_at(xy)
            tm = self.settle(before, 6.0)
        elif act == "hover" and xy:
            self.hover_at(xy)
            time.sleep(min(st.get("wait_s", 1), 6) * speed)
        elif act == "scroll" and xy:
            val = st.get("value") or {}
            n = int(val.get("clicks", 3))
            self.scroll_at(xy, -n if val.get("direction") == "down" else n)
            time.sleep(0.6)
        elif act == "type":
            self.type_text(str(st.get("value", "")))
            time.sleep(0.8)
        elif act == "wait":
            time.sleep(min(st.get("wait_s", 1), 12) * speed)
        elif act == "wait_for":
            ok = found_by == "uia"
        if act == "click" and not xy:
            ok = False
        self.record("video", label, ok, id=v["code"], found_by=found_by, fallback=found_by == "fallback",
                    timing=tm or {}, no_shot=act in ("wait", "hover", "type"))

    # ---- journey
    def phase_journey(self):
        import journey
        data = journey.load(self.args.journey_file)
        bad = journey.validate(data, {f["id"] for f in self.features["features"]})
        if bad:
            raise SystemExit("journey file has problems:\n  " + "\n  ".join(bad))
        only = set(self.args.only.split(",")) if self.args.only else None
        skip = set(self.args.skip.split(",")) if self.args.skip else None
        self.say(f"Journey: {len(data['flows'])} flows as «{data['persona'].get('name', '')}»")
        results = journey.JourneyPlayer(self, data).play(only=only, skip=skip)
        self.meta["journey"] = {"results": results, "not_reached": data.get("not_reached", [])}
        (self.out / "journey.json").write_text(json.dumps(self.meta["journey"], ensure_ascii=False, indent=1),
                                               encoding="utf-8")

    # ---- recovery
    def ensure_app(self):
        if not self.alive():
            self.restart("app not running")

    def restart(self, why):
        self.meta["restarts"] += 1
        if self.meta["restarts"] > self.args.max_restarts:
            raise Abort(f"too many restarts ({why})")
        self.say(f"Restarting the app ({why})")
        self.quit_app()
        t0, _ = self.launch()
        tap = "اضغط للمتابعة" if self.lang == "ar" else "Tap to continue"
        self.wait_find(tap, 15.0, contains=True)
        self.click_at(self.point("fraction", [0.5, 0.4]))
        self.drawer_button(timeout=15.0)
        self.record("restart", f"app restarted after: {why}", True, timing={"shown_s": round(time.time() - t0, 3)},
                    lag_limit=10.0)

    # ---- run
    def run(self):
        status = "finished"
        recorder = None
        if self.args.record:
            recorder = ScreenRecorder(self.out, self.args.ffmpeg, self.args.record_fps,
                                      self.args.record_height, self.say)
            self.meta["recording"] = recorder.start()
        try:
            self.phase_start()
            if self.args.journey:
                self.phase_journey()
            elif not self.args.no_home:
                self.phase_home()
            if self.args.videos and not self.args.journey:
                self.phase_videos()
            if not self.args.videos_only and not self.args.journey:
                self.phase_sections()
        except (Abort, KeyboardInterrupt) as e:
            status = f"stopped: {e or 'Ctrl+C'}"
            self.say(status)
        except Exception as e:
            import traceback
            status = f"checker error: {e}"
            self.say(status)
            (self.out / "checker_error.txt").write_text(traceback.format_exc(), encoding="utf-8")
        finally:
            try:
                self.quit_app()
            except Exception as e:
                self.say(f"closing the app failed: {e}")
            if self.args.no_restore:
                self.meta["restore"] = "skipped (--no-restore)"
            else:
                try:
                    self.meta["restore"] = self.guard.restore()
                except Exception as e:
                    self.meta["restore"] = f"FAILED: {e}. Backup is in {self.guard.out / 'before_run'}"
            if recorder:
                try:
                    self.meta["recording"] = recorder.stop()
                except Exception as e:
                    self.meta["recording"] = f"stopping ffmpeg failed: {e}"
            self.meta["status"] = status
            self.meta["finished"] = now_iso()
            self.new_log_errors()
            self.flush()
            write_summary(self.out, self.meta, self.steps)
            contact_sheet(self.out, self.steps)
            self.say(f"Report: {self.out / 'report.md'}")
        return 0 if status == "finished" else 1


# ------------------------------------------------------------------ screen recording
class ScreenRecorder:
    """Records the desktop with ffmpeg while the checker runs.

    ffmpeg runs as its own plain program (no Claude, no network). It is
    never installed by the checker: if it isn't found, the run goes on
    without a video. The file stays in the local results folder.
    """

    def __init__(self, out: Path, ffmpeg: str | None, fps: int, height: int, say):
        self.say = say
        self.path = out / "screen_recording.mp4"
        self.log_path = out / "screen_recording_ffmpeg.log"
        self.fps, self.height = fps, height
        self.exe = ffmpeg or shutil.which("ffmpeg")
        if self.exe and not Path(self.exe).exists() and not shutil.which(self.exe):
            self.exe = None
        self.proc = None
        self.log = None
        self.started = None

    def command(self) -> list[str]:
        return [
            self.exe, "-hide_banner", "-loglevel", "warning", "-y",
            "-f", "gdigrab", "-framerate", str(self.fps), "-draw_mouse", "1", "-i", "desktop",
            # even width, at most `height` px tall: an hour stays a few hundred MB
            "-vf", f"scale=-2:'min({self.height},ih)'",
            "-c:v", "libx264", "-preset", "veryfast", "-crf", "30", "-pix_fmt", "yuv420p",
            "-movflags", "+faststart",
            str(self.path),
        ]

    def start(self) -> str:
        if not self.exe:
            msg = ("ffmpeg not found, so no screen recording this run. Put ffmpeg.exe on PATH "
                   "or pass --ffmpeg C:\\path\\to\\ffmpeg.exe; the checker never installs it.")
            self.say(msg)
            return "skipped: ffmpeg not found"
        self.log = open(self.log_path, "w", encoding="utf-8")
        flags = getattr(subprocess, "CREATE_NO_WINDOW", 0)
        try:
            self.proc = subprocess.Popen(self.command(), stdin=subprocess.PIPE, stdout=self.log,
                                         stderr=subprocess.STDOUT, creationflags=flags)
        except OSError as e:
            self.log.close()
            self.say(f"Could not start ffmpeg ({e}); carrying on without a recording.")
            return f"skipped: {e}"
        time.sleep(1.0)
        if self.proc.poll() is not None:
            self.log.close()
            self.say(f"ffmpeg stopped at once (see {self.log_path.name}); carrying on without a recording.")
            return f"failed: ffmpeg exited {self.proc.returncode}"
        self.started = time.time()
        self.say(f"Recording the screen to {self.path}")
        return "recording"

    def stop(self) -> dict | str:
        if not self.proc:
            return "not recorded"
        try:
            if self.proc.poll() is None:
                try:
                    self.proc.stdin.write(b"q")  # ffmpeg's own clean stop: the file stays playable
                    self.proc.stdin.flush()
                except OSError:
                    pass
                try:
                    self.proc.wait(timeout=30)
                except subprocess.TimeoutExpired:
                    self.proc.terminate()
                    try:
                        self.proc.wait(timeout=10)
                    except subprocess.TimeoutExpired:
                        self.proc.kill()
        finally:
            if self.log:
                self.log.close()
        size = self.path.stat().st_size if self.path.exists() else 0
        info = {"file": self.path.name, "minutes": round((time.time() - (self.started or time.time())) / 60, 1),
                "mb": round(size / 1e6, 1), "ffmpeg_exit": self.proc.returncode}
        self.say(f"Recording saved: {self.path} ({info['mb']} MB)")
        return info


# ------------------------------------------------------------------ report
def write_summary(out: Path, meta: dict, steps: list[dict]):
    sec = [s for s in steps if s["phase"] == "section"]
    bad = [s for s in steps if not s["ok"] and not s.get("skipped")]
    lag = [s for s in steps if s.get("lag")]
    fb = sorted({s.get("id") or s["label"] for s in steps if s.get("fallback")})
    crashes = [s for s in steps if s.get("crashed")]
    unl = [(s["id"], s["unlabelled"]) for s in steps if s["phase"] == "controls" and s.get("unlabelled")]
    times = [s["timing"]["shown_s"] for s in sec if (s.get("timing") or {}).get("shown_s") is not None]
    L = ["# Talib Al-Ilm click-through report", "",
         f"Run {meta.get('started')} to {meta.get('finished')}, {meta.get('status')}.",
         f"App: `{meta.get('exe')}`, window {meta.get('client_rect')}, scale {meta.get('scale')}, restarts {meta.get('restarts')}.",
         f"Data restore: {json.dumps(meta.get('restore'), ensure_ascii=False)}",
         f"Screen recording: {json.dumps(meta.get('recording', 'off (use --record)'), ensure_ascii=False)}", "",
         "## Summary", "",
         f"- Steps: {len(steps)}; problems: {len(bad)}; lag over {LAG_S:g} s: {len(lag)}; crashes: {len(crashes)}.",
         f"- Sections opened: {sum(1 for s in sec if s['ok'])} of {len(sec)}"
         + (f" (on hold, not opened: {', '.join(sorted(ON_HOLD))})." if not meta.get('args', {}).get('only') else "."),
         f"- Engine accessibility log lines (not counted as problems): {sum(s.get('engine_notes', 0) for s in steps)}.",
         f"- Steps where a server could not be reached (not counted as problems): "
         f"{sum(1 for s in steps if s.get('server_unreachable'))}."]
    if times:
        L.append(f"- Section open time: median {sorted(times)[len(times) // 2]:.2f} s, slowest {max(times):.2f} s.")
    if meta.get("journey"):
        import journey
        L += [""] + journey.summary_lines(meta["journey"]["results"], meta["journey"]["not_reached"])
    L += ["", "## Problems", ""]
    for s in bad:
        L.append(f"- #{s['n']} {s['phase']}: {s['label']}" + (f" — {'; '.join(s.get('notes', []))}" if s.get("notes") else "")
                 + (f" — log: `{s['log_errors'][0][:160]}`" if s.get("log_errors") else "")
                 + (f" ([shot]({s['screenshot']}))" if s.get("screenshot") else ""))
    if not bad:
        L.append("- None.")
    L += ["", f"## Lag (screen took over {LAG_S:g} s to settle, kept moving, or Windows marked the app not responding)", ""]
    for s in sorted(lag, key=lambda s: -((s.get("timing") or {}).get("shown_s") or 99)):
        t = s.get("timing") or {}
        L.append(f"- {s['label']}: {t.get('shown_s', 'still moving')} s" + (" (not responding)" if t.get("hung") else "")
                 + (f" ([shot]({s['screenshot']}))" if s.get("screenshot") else ""))
    if not lag:
        L.append("- None.")
    L += ["", "## Screens reached by coordinate fallback (not visible to UI Automation)", ""]
    L += [f"- {x}" for x in fb] or ["- None."]
    L += ["", "## Controls without an accessible label (screen readers and automation cannot see what they do)", ""]
    L += [f"- {i}: {n}" for i, n in unl] or ["- None."]
    L += ["", "## Every section", "", "| Section | Result | Shown after (s) | Screenshot |", "|---|---|---|---|"]
    for s in sec:
        t = s.get("timing") or {}
        link = f"[png]({s['screenshot']})" if s.get("screenshot") else ""
        res = ("ok" if s["ok"] else "PROBLEM") + (" LAG" if s.get("lag") else "")
        L.append(f"| {s['label']} | {res} | {t.get('shown_s', '—')} | {link} |")
    L += ["", "Full details: `report.json`. App output: `app_log.txt`. Contact sheet: `contact_sheet.png`."]
    (out / "report.md").write_text("\n".join(L) + "\n", encoding="utf-8")


def contact_sheet(out: Path, steps: list[dict]):
    try:
        from PIL import Image, ImageDraw
    except Exception:
        return
    shots = [s for s in steps if s["phase"] == "section" and s.get("screenshot")]
    if not shots:
        return
    tw, th, cols = 180, 320, 8
    rows = (len(shots) + cols - 1) // cols
    sheet = Image.new("RGB", (cols * tw, rows * (th + 18)), "white")
    d = ImageDraw.Draw(sheet)
    for i, s in enumerate(shots):
        try:
            im = Image.open(out / s["screenshot"]).convert("RGB")
            im.thumbnail((tw, th))
            x, y = (i % cols) * tw, (i // cols) * (th + 18)
            sheet.paste(im, (x, y))
            d.text((x + 2, y + th + 2), (s.get("id") or "")[:26], fill="red" if not s["ok"] else "black")
        except Exception:
            pass
    sheet.save(out / "contact_sheet.png")


def parse(argv=None):
    ap = argparse.ArgumentParser(description="Click through every screen of Talib Al-Ilm on Windows and report bugs and lag.")
    ap.add_argument("--exe", help="path to talib_alilm_app.exe (default: build/windows/x64/runner/Release)")
    ap.add_argument("--out", help="exact report folder (default: <drive with most free space>:\\TalibCheckResults\\run-<date>-<kind>)")
    ap.add_argument("--results-root", help="put the run folder under this folder instead of the roomiest drive")
    ap.add_argument("--lang", choices=("ar", "en"), default="ar", help="app language for the run (restored after)")
    ap.add_argument("--quick", action="store_true", help="open every section but click no controls inside (about 10 min)")
    ap.add_argument("--max-controls", type=int, default=12, help="controls to click per screen (default 12)")
    ap.add_argument("--only", help="comma list of section ids (see features.json)")
    ap.add_argument("--skip", help="comma list of section ids to leave out")
    ap.add_argument("--first-run", action="store_true", help="also walk the splash, language page and welcome slides")
    ap.add_argument("--no-home", action="store_true", help="skip the Mushaf home checks")
    ap.add_argument("--videos", help="dry-run the video click steps for these days, e.g. 4-7")
    ap.add_argument("--videos-only", action="store_true", help="with --videos: skip the section walk")
    ap.add_argument("--video-scripts", default=str(HERE / "video_scripts" / "week1.json"))
    ap.add_argument("--video-wait-factor", type=float, default=0.25, help="shorten hover/wait pauses in the dry run")
    ap.add_argument("--width", type=int, default=540, help="window client width in logical px")
    ap.add_argument("--height", type=int, default=960, help="window client height in logical px (shrunk to fit the screen)")
    ap.add_argument("--screen-timeout", type=float, default=8.0, help="seconds to wait for a screen to settle")
    ap.add_argument("--max-minutes", type=float, default=90.0, help="stop cleanly after this long")
    ap.add_argument("--max-restarts", type=int, default=5)
    ap.add_argument("--max-backup-mb", type=int, default=2000)
    ap.add_argument("--journey", action="store_true",
                    help="play one user from the first open through real flows (journey.json) instead of the walk")
    ap.add_argument("--journey-file", help="another journey file (default tool/ui_checker/journey.json)")
    ap.add_argument("--record", action="store_true",
                    help="record the screen to <out>/screen_recording.mp4 with ffmpeg (must already be installed)")
    ap.add_argument("--ffmpeg", help="path to ffmpeg.exe if it is not on PATH")
    ap.add_argument("--record-fps", type=int, default=8, help="recording frame rate (default 8)")
    ap.add_argument("--record-height", type=int, default=720, help="recording height in px (default 720)")
    ap.add_argument("--no-restore", action="store_true", help="leave the run's settings and data changes in place")
    a = ap.parse_args(argv)
    if a.quick:
        a.max_controls = 0
    return a


def main(argv=None):
    try:
        sys.stdout.reconfigure(encoding="utf-8")
    except Exception:
        pass
    args = parse(argv)
    if sys.platform != "win32":
        print("This checker drives the Windows app; run it on the PC (see RUN.md).")
        return 2
    chk = Checker(args)
    signal.signal(signal.SIGINT, signal.default_int_handler)
    best = roomiest_fixed_drive()
    if best and not (args.out or args.results_root):
        chk.say(f"Drive with the most free space: {best[0]} ({best[1] / 1e9:.0f} GB free).")
    chk.say(f"Results go to {chk.out}. Hands off the mouse and keyboard; push the mouse into the top-left corner to stop.")
    time.sleep(3)
    return chk.run()


if __name__ == "__main__":
    sys.exit(main())
