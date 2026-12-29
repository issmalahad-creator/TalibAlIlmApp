# HANDOFF.md — start here (TalibAlIlmApp · طالب العلم)

Written 2026-12-29 so that any new Claude session, on the Lenovo PC or in the cloud,
can pick up this project without old chats. This file is the front door. The live
details stay where they already are:

- `CLAUDE.md`: the rules and the map.
- `docs/PROJECT_CONTEXT.md`: branches, open PRs, what waits on Ismail, session log.
- `TODO.md`: the phase tracker ("is it done?" lives there).

If this file disagrees with git, GitHub or `docs/PROJECT_CONTEXT.md`, they win. Fix this file.
This project is its own world: nothing from Peak, Nur-Keir or any other project goes in here.

## 1. What it is

An Islamic study companion app for **Windows (main target) and Android**: Quran mushaf
(604 pages), memorization (Hifz) and review, tafsir study, Ruqya, Names of Allah, knowledge
trees, book library with a voice reader, prayer and adhan, 13 languages. Flutter, one Dart
code base, two flavors (`full` and `lite`). Owner and decision maker: Ismail (Esmel).

## 2. Where everything lives

| What | Where |
|---|---|
| Code | GitHub `issmalahad-creator/TalibAlIlmApp` (public), default branch `master` |
| PC checkout | Lenovo **DESKTOP-BHF79SN** (RTX 3050, 4 GB): `F:\TalibAlIlmApp`, worktrees under `.claude\worktrees\` |
| Wrong PC | **DESKTOP-TBEQ9KU** ("the desktop"): no work for this project goes there |
| Public downloads | Releases on this repo (tag `app-v1.0.0`) + page `https://issmalahad-creator.github.io/tak-social/` (repo `tak-social`, file `version.json` drives the in-app update check) |
| Secrets (never commit or print) | `lib/config/app_config.dart` (gitignored), keystore + `key.properties`, any `.env` — on the PC only |
| How-to video scripts | draft PR #28 (`claude/howto-video-scripts`) |

Drive rule (Ismail): do heavy work on the drive with the most free space. The project can
stay on `F:` with big folders linked out to the emptier drive.

## 3. Set up and run (PC)

```bash
export PATH="/c/src/flutter/bin:$PATH"
cd /f/TalibAlIlmApp
git fetch origin && git status          # start from origin/master, not old local branches
flutter pub get
flutter analyze
python tool/build_windows.py --flavor full --mode debug --run     # Windows (main target)
flutter build apk --debug --split-per-abi --flavor full            # Android debug
python tool/build_apk.py --flavor lite|full [--abi arm64-v8a]      # release APKs (never plain flutter build for lite)
```

Every `flutter build/run` needs `--flavor full|lite`. Don't run `flutter test` while a
Windows build runs (both lock `sqlite3.dll`). More traps: `docs/PROJECT_CONTEXT.md` §7.

## 4. How it ships

- Cloud sessions build and test, then push a **draft PR** on a `claude/...` branch.
- The Lenovo session pulls the branch, runs it on Windows and the phone, and may write a
  share of the fixes (especially ones that need a real Windows screen) and run tests.
- Merging: Ismail gave a standing yes (2026-12-15/16) to merge, release and fix Talib when
  checks pass. Still ask before deleting branches, data or anything that can't be undone.
- Release: build with the `tool/` scripts, publish files on GitHub Releases, then raise
  `version` in `tak-social/version.json` (it must match `kAppVersion` and `pubspec.yaml`).

## 5. Where it stands (checked on GitHub 2026-12-29)

`master` = `cfe5f13` (2026-12-23). Open, not merged:

| PR / branch | What | Waits on |
|---|---|---|
| `claude/windows-one-window` (no PR, 7 commits) | One app window on Windows, welcome slides Back + real flags, update check, lite Windows build fix, full books on a new lite install. `app-v1.0.0` was built from this branch (`b40046d`) | A PR and merge; conflicts a little with #32 |
| #33 `claude/scripts-found-fixes` | Five bugs from the how-to scripts; reader skips Quran verses | Review, Lenovo check |
| #32 `claude/journey-a11y-fixes` | Readable names for language card and tasbih count | Lenovo re-run |
| #31 `claude/prayer-reliability` | Adhan the battery saver can't silence, ± minutes per prayer | Ismail said "Not yet" to the Lenovo run |
| #27, #21 | One-person journey checker, click-through checker | Lenovo re-run ("Run it" asked) |
| #28 | 241 how-to video scripts | Lenovo screenshot dry run, phone days, Amharic check |
| #2 | October work, old base | Ask Ismail before merging or closing |

Also waiting on Ismail: phone checks of the Dec 23 merges, listening to the Windows book
reader, Supabase (rotate the leaked database password first). Full list:
`docs/PROJECT_CONTEXT.md` §5.

## 6. Ismail's standing rules for this project (his words)

- "add whatever we add in the Windows application to the app application" / "we will also
  always work on the Windows" (2026-12-17): Windows first, every change ported to Android in
  the same PR.
- "any rendering, any heavy work inside that PC, 3050" and "Don't mix the other desktop with
  the Lenovo PC" (2026-12-17).
- "The peak jobs and talbelalelm deploy and fix and live work no problem" (2026-12-15).
- "make it the most awesome application in the whole world" (2026-12-23): keep improving.
- مساجدنا (mosques platform) is on hold: "We will not work on it. In the future, we will make it" (2026-12-19).
- Religious text is verbatim and sourced (Quran from `assets/quran/quran-uthmani.txt`,
  hadith and scholars from their edition with page). Never from memory.
- Keep messages to other sessions short so they use few tokens.

## 7. What a new session does first

1. Read `CLAUDE.md`, then `docs/PROJECT_CONTEXT.md` §4–§5, then the `TODO.md` main plan.
2. `git fetch origin`; list open PRs (`gh api repos/issmalahad-creator/TalibAlIlmApp/pulls`).
3. Ask Ismail which open item is next (table in §5) unless he already said; don't start a new phase on your own.
4. Before finishing: update `docs/PROJECT_CONTEXT.md` (§4, §5, one line in §8) and this file
   if a fact here changed, in the same branch as the work.
