"""Windows desktop builder for TalibAlIlmApp (docs/WINDOWS_DESKTOP_PLAN.md, D0).

    python tool/build_windows.py --flavor full                # release
    python tool/build_windows.py --flavor lite --mode debug
    python tool/build_windows.py --flavor full --run          # flutter run -d windows

Flutter desktop has no `--flavor` (no Gradle). The flavor is the same thing it
is on Android: which asset folders ship (FLAVOR_PARITY.md). This tool strips
`LITE_STRIP` for lite exactly like `tool/build_apk.py` does, then builds with
`--dart-define=FLAVOR=<flavor>`. That define only labels the build; no Dart
code reads it (`test/flavor_parity_test.dart` forbids it). The app stays one
app: in lite the stripped content downloads on demand, same code path.

Output: build/windows/x64/runner/<Release|Debug>/.
"""

from __future__ import annotations

import argparse
import subprocess
import sys

from build_apk import BACKUP, LITE_STRIP, ROOT, find_flutter, restore_lite_backup, strip_for_lite


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--flavor", choices=("full", "lite"), required=True)
    ap.add_argument("--mode", choices=("release", "debug"), default="release")
    ap.add_argument("--run", action="store_true", help="flutter run -d windows instead of build")
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    define = f"--dart-define=FLAVOR={args.flavor}"
    if args.run:
        cmd = [find_flutter(), "run", "-d", "windows", f"--{args.mode}", define]
    else:
        cmd = [find_flutter(), "build", "windows", f"--{args.mode}", define]
    print("+", " ".join(cmd))
    if args.dry_run:
        return 0

    restore_lite_backup()  # a previous run may have been killed mid-build
    try:
        if args.flavor == "lite":
            strip_for_lite()
        subprocess.run(cmd, cwd=ROOT, check=True)
    except subprocess.CalledProcessError as e:
        print(f"Build failed: {e}", file=sys.stderr)
        return 1
    finally:
        restore_lite_backup()
        missing = [rel for rel in LITE_STRIP if not (ROOT / rel).is_dir()]
        if missing:
            print(f"WARNING: not restored: {missing} — check {BACKUP}", file=sys.stderr)
    if not args.run:
        folder = "Release" if args.mode == "release" else "Debug"
        print(f"Built: {ROOT / 'build' / 'windows' / 'x64' / 'runner' / folder}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
