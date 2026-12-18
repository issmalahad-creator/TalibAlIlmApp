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
py tool\ui_checker\talib_checker.py --quick --out ui_check_results\quick
```

## 3. Full pass: also click the controls inside each screen (about 45 minutes)

```powershell
py tool\ui_checker\talib_checker.py --out ui_check_results\full
```

Optional extras:

```powershell
# the splash, language page and welcome slides too
py tool\ui_checker\talib_checker.py --quick --first-run --out ui_check_results\first_run
# dry-run the week-1 video click steps (days 4 to 7)
py tool\ui_checker\talib_checker.py --videos 4-7 --videos-only --out ui_check_results\videos
# one or two sections only
py tool\ui_checker\talib_checker.py --only tasbih,adhkar --max-controls 30
```

## 4. Send the results back

Commit the results folder to its own branch, so Claude can read it from GitHub:

```powershell
git checkout -b ui-check-results
git add -f ui_check_results
git commit -m "UI checker results"
git push -u origin ui-check-results
git checkout claude/ui-click-checker
```

(`ui_check_results/` is in `.gitignore`, so `-f` is needed; the screenshots
are a few MB.)

## What it does to your data

- Before starting it copies `%APPDATA%\com.sunnahinstitute\talib_alilm_app\shared_preferences.json`
  and the `databases` folder into `<results>\backup\before_run\`.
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
