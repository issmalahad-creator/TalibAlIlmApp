# PC tasks for 9 PM Addis (2026-12-16)

For the Claude session on the PC (`DESKTOP-BHF79SN`, checkout `F:\TalibAlIlmApp`).
These are the steps that only the PC can do: a real phone, the Windows
desktop, the real `lib/config/app_config.dart`, local keys and files that
are not on GitHub. Everything else is done in the cloud.

Rules for this list:

- TalibAlIlmApp only. Nothing from another project goes in or out.
- Never commit or print `lib/config/app_config.dart`, keystores,
  `android/key.properties` or `.env`.
- Ask Ismail before deleting a branch, a worktree, a file or any data.
- Report each task as done, failed (with what was seen) or skipped.
- Changes go on a new `claude/...` branch with a draft PR, never straight to
  `master`.

## 0. Get up to date

```bash
cd /f/TalibAlIlmApp
git status            # write down anything uncommitted (task 1)
git fetch origin
git switch master && git pull --ff-only origin master
```

**Done when:** `git log -1` shows the newest `master` commit on GitHub
(at least `7495bd1`, "Names of Allah", or later).

## 1. Check for local work left from Dec 14

The Dec 14 session left the Ruqya commit (`4fc6a5c`) and `tool/lib` + the
citation checker + Python tests uncommitted at the time. PR #3 later merged
all of these into `master`, so this is a check, not a rebuild.

- Run `git status`, `git stash list` and `git branch -vv` in the main
  checkout and in each worktree under `.claude/worktrees/`.
- For each uncommitted file, compare it with `master`
  (`git diff origin/master -- <file>`).
- Files: `tool/lib/`, `tool/check_citations.py`, `tool/tests/`,
  `assets/ruqya/`, `lib/screens/ruqya_screen.dart`.

**Done when:** a short list is reported: "same as master" or "differs" for
each file. Anything that differs and is not in `master` goes on a new
branch and a draft PR. Nothing is deleted without asking Ismail.

## 2. Phone: Ruqya and Names of Allah

Build with the real config (not the placeholder that the cloud uses):

```bash
python tool/build_apk.py --flavor full --abi arm64-v8a
```

Install on Ismail's phone, then check:

- **Ruqya** (Knowledge → الرقية الشرعية): 12 sections, 60 items; each item
  shows its source and grade; copy works; long texts scroll.
- **Names of Allah** (Knowledge → أسماء الله الحسنى): two groups, 81 from the
  Quran and 18 from the Sunnah; each Quran name shows its ayah; each Sunnah
  name shows its source (and, once the hadith PR is merged, the hadith text
  and grade); copy works; search finds "اسماء الله".
- Switch the app language to English and one more language: titles and
  buttons are translated.

Files: `lib/screens/ruqya_screen.dart`, `lib/screens/asma_husna_screen.dart`,
`assets/ruqya/ruqya.json`, `assets/asma/asma_husna.json`.

**Done when:** each check is reported pass or fail, with a screenshot of any
problem.

## 3. Phone: the lite build

```bash
python tool/build_apk.py --flavor lite --abi arm64-v8a
```

Install it beside the full app. Open Ruqya and Names of Allah again: both
work with no download (their assets stay in `lite`).

**Done when:** both screens open in `lite` and the folders that
`LITE_STRIP` removes are back after the build (`git status` clean).

## 4. Windows: Ruqya and Names of Allah

```bash
python tool/build_windows.py --flavor full --mode debug --run
```

- Open Ruqya and Names of Allah in a wide window and a narrow window. Text
  stays readable (Ruqya is capped at 920 px wide).
- Don't run `flutter test` while this build runs (both lock
  `build/native_assets/windows/sqlite3.dll`).

**Done when:** pass or fail is reported for each screen, with screenshots.

## 5. Windows release build

```bash
python tool/build_windows.py --flavor full
```

**Done when:** the build finishes and `build/windows/x64/runner/Release/`
holds the exe that starts. The installer (MSIX or Inno Setup, D5) waits for
Ismail's go-ahead: build nothing for it.

## 6. Signed phone release (only if Ismail asks)

A store-ready APK needs the release keystore and `android/key.properties`,
which live only on the PC. The cloud APKs use a debug key.

- Ask Ismail first whether he wants a signed release tonight.
- If yes: `python tool/build_apk.py --flavor full` and `--flavor lite`;
  check with `apksigner verify --print-certs` that the release key signed
  it. Never upload the keystore or print its passwords.

**Done when:** Ismail said no, or both APKs are signed with the release key.

## 7. BOOK_MAPS.md trees (D3)

The curated book trees (Madarij's منازل, Zad's subjects, al-Bidaya's eras)
are in `G:\Automation\content\books\BOOK_MAPS.md`, which is not on GitHub.

- Copy only that file into the repo as `docs/desktop/BOOK_MAPS.md` (nothing
  else from `G:\Automation`), on a new branch, and open a draft PR.

**Done when:** the PR exists. The cloud then builds the trees from it.

## 8. OpenITI download (D2 importer)

Zenodo is blocked from the cloud. From the PC, check whether
`https://zenodo.org` opens. If it does, report it and wait: downloading the
~6 GB release needs Ismail's yes (disk space, CC BY-NC-SA licence).

**Done when:** "Zenodo reachable" or "not reachable" is reported.

## 9. Mushaf page 92

One word on page 92 («مَا», an-Nisa 91) waits on a look at the printed
mushaf. Ask Ismail to compare it with his printed copy, or show him page 92
in the app.

**Done when:** Ismail's answer is written in `TODO.md`.

## 10. Report

Post one message: each task with done, failed or skipped, and links to any
draft PR. Add one line to `docs/PROJECT_CONTEXT.md` §8.
