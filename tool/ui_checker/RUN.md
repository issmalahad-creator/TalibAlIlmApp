# UI click-through checker: how to run it on the Lenovo

The checker opens every section of the side menu (62 today, listed in
`features.json`), clicks the safe controls on each screen, and writes a report
with problems, crashes, app log errors, lag (a screen that takes over 1 s to
settle) and a screenshot of every step. It was written in the cloud; the
Windows PC only runs it.

While it runs it uses the real mouse and keyboard: leave the PC alone. To stop
it, push the mouse into the **top-left corner** of the screen, or press Ctrl+C
in the terminal. It always closes the app, puts your settings and data back,
and writes the report.

## 1. Once: get the branch, build, install the libraries

PowerShell, in the repo folder (`F:\TalibAlIlmApp`):

```powershell
git fetch origin
git checkout claude/ui-click-checker
git pull
py tool\build_windows.py --flavor full
py -m pip install -r tool\ui_checker\requirements.txt
```

Close Talib Al-Ilm if it is open. The checker refuses to start while it is.

## 2. Quick pass: open every section (about 10 minutes)

```powershell
py tool\ui_checker\talib_checker.py --quick --record
```

## 3. Full pass: also click the controls inside each screen (about 45 minutes)

```powershell
py tool\ui_checker\talib_checker.py --record
```

## One-person journey (`--journey`)

```powershell
py tool\ui_checker\talib_checker.py --journey --record
```

Instead of pressing every button screen by screen, the checker plays one
user from the very first open (language page, welcome slides) through 32
real flows: ticking a surah, starting a hifz plan, a timed session, today's
session, review, the self-quiz, رحلتي, the wird, tasks, activities, goals,
وقتي, the Mushaf (go to, bookmark, listening, tajweed, a khatma), adhkar,
tasbih, prayer times and the prayer log, Ruqya, the Names of Allah, the
heritage library, hadith, the fiqh tree, settings, notifications, backup and
downloads. It types real text, leaves, comes back and checks that what it
saved is still there. `report.md` gets a Journey section with each flow as
passed, failed or not reached; a step that fails also lists the names that
were on screen, so a wrong button name is easy to fix. The plan is `docs/ui_journey_plan.md`; the
flows are `tool/ui_checker/journey.json`. `--only tasks,goals` plays some
flows only. مساجدنا is on hold and never opened.

## Where the results go

Each run makes its own folder on the PC's **fixed drive with the most free
space** (USB sticks and network drives are skipped), for example
`G:\TalibCheckResults\run-20261219-0950-quick\`. The checker prints the drive
and the folder when it starts. The repo stays where it is.

- `--results-root D:\Somewhere` puts the run folder under another folder.
- `--out D:\Somewhere\exact_folder` sets the exact folder.

**The results stay on the PC.** They are not committed or pushed: the
screenshots and the video can show your own app data, and the repo is
public. `.gitignore` also keeps out `ui_check_results/`, `TalibCheckResults/`
and any `screen_recording*.mp4`, in case a folder ends up inside the repo.

## Screen recording (`--record`)

With `--record` the checker starts **ffmpeg** as a separate plain program when
the run begins and stops it cleanly when the run ends, also when you stop it
early (mouse into the top-left corner, or Ctrl+C). The video is
`screen_recording.mp4` in the run folder: the whole desktop, 8 frames a
second, 720 px tall, roughly a few hundred MB for an hour. Close anything
private on the screen first, because the whole desktop is recorded.

- Recording uses no Claude usage: nothing watches the screen, ffmpeg just
  writes the file.
- ffmpeg has to be installed already. If it isn't on PATH, pass
  `--ffmpeg C:\path\to\ffmpeg.exe`. If it can't be found, the checker says so
  and runs without a recording; it never installs anything.
- `--record-fps 15` or `--record-height 1080` give a smoother or sharper
  video (and a bigger file).

Optional extras:

```powershell
# the splash, language page and welcome slides too
py tool\ui_checker\talib_checker.py --quick --first-run --record
# dry-run the week-1 video click steps (days 4 to 7)
py tool\ui_checker\talib_checker.py --videos 4-7 --videos-only --record
# one or two sections only
py tool\ui_checker\talib_checker.py --only tasbih,adhkar --max-controls 30
```

## What it does to your data

- Before starting it copies `%APPDATA%\com.sunnahinstitute\talib_alilm_app\shared_preferences.json`
  and the `databases` folder into `<results>\backup\before_run\` (inside the run folder).
- For the run it sets the app language to Arabic (the click positions assume
  the Arabic layout); `--lang en` runs it in English.
- At the end it copies the backed-up files back. It deletes nothing: any
  SQLite side file the run created is moved into `<results>\backup\created_by_run\`,
  and new files are listed in the report. `--no-restore` keeps the run's changes.
- It never clicks controls labelled like delete, clear, reset, restore, import,
  export, backup, share, send, download, buy, sign out, save, add or edit
  (`DENY_SUBSTR` / `DENY_EXACT` in `talib_checker.py`).

If something went wrong with the restore, the report says so, and the backup
is in `<results>\backup\before_run\`: copy it back into
`%APPDATA%\com.sunnahinstitute\talib_alilm_app\` with the app closed.

## Reading the report

`report.md` lists: problems, lag, screens that needed coordinate fallbacks
(Flutter widgets that UI Automation could not see by name), controls with no
accessible label, and a table of every section with its time and screenshot.
`report.json` has every step; `app_log.txt` is the app's own output;
`contact_sheet.png` shows all section screens side by side for the design
review.

Timing is most honest on the Release build. The Debug build is slower on
purpose; use it (`--exe build\windows\x64\runner\Debug\talib_alilm_app.exe`)
only when you want fuller error text in `app_log.txt`.

## The cloud half

`test/ui_smoke/all_sections_smoke_test.dart` opens the same 62 sections in a
Flutter widget test (no device) and records exceptions and overflowing rows
in `build/ui_smoke/report.json`. It runs with the normal `flutter test`.

After adding or renaming a section, refresh the list:
`py tool\ui_checker\gen_features.py`.
