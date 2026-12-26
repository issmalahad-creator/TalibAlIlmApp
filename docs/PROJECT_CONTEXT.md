# PROJECT_CONTEXT.md — where TalibAlIlmApp stands right now

This file lets any Claude session, on the PC or in the cloud, pick up the work
without re-reading old conversations. It is **kept current by every session**:
see "How to update this file" at the end, and the `project-context` skill.

- `CLAUDE.md` = the rules and the map (stable).
- `TODO.md` = the phase tracker (authoritative for "what is done").
- **This file** = the live state: branches, open pull requests, what waits on
  Ismail, how the machines share the work, and a short log of recent sessions.

If this file and `TODO.md` disagree about whether something is done, `TODO.md`
and the code win. Fix this file.

---

## 1. Who and where

- **Owner:** Ismail. All decisions are his. Sessions ask before any push,
  merge, delete, or anything that leaves the machine, unless he has said yes
  to that kind of step (see §3).
- **Repo:** `issmalahad-creator/TalibAlIlmApp` on GitHub, **public** (Ismail,
  2026-12-14: "public no problem"). Default branch `master`.
- **PC:** Windows, `DESKTOP-BHF79SN`, checkout at `F:\TalibAlIlmApp`
  (worktrees under `.claude/worktrees/`). Android device testing and Windows
  desktop runs happen here. Toolchain: see `CLAUDE.md` → Running / building.
- **Cloud:** Claude Code cloud sessions clone from GitHub. They can build,
  run `flutter analyze` / `flutter test` / Python tests, and push draft PRs.
  They cannot reach Ismail's phone, and Turath (turath.io) may be unreachable
  from there (the `rebuild-check` workflow runs it on GitHub instead).

## 2. Read order for a new session

1. `CLAUDE.md` (rules, flavors, lightweight gate, one phase at a time).
2. This file, §4 and §5 (current branches and what waits on Ismail).
3. `TODO.md`, the section «الخطة الرئيسية حتى نهاية المشروع».
4. The skill for the area you touch (`.claude/skills/`): `quran-engineering`,
   `app-translations`, `lightweight-feature-rules`, `content-packs`,
   `database-migrations`, `turath-study-annotations`, and so on.

## 3. How the work is split (Ismail, 2026-12-14)

To keep the PC sessions light:

- **Cloud sessions do the heavy work:** build the feature, run the tests, push
  a **draft PR** on a new `claude/...` branch. Never push to `master`, never
  merge. Ismail said yes to this (push test branches and draft PRs) on
  2026-12-14.
- **PC sessions only put things in place:** `git fetch`, check out the PR
  branch, run it on the phone / Windows, report what they see. They do not
  rebuild work the cloud already did.
- **Merging is Ismail's decision**, one PR at a time, in the order in §4.
- Nothing from any other project goes into this repo, and nothing from this
  repo goes into another project's repo.

## 4. Branches and pull requests (as of 2026-12-25)

On 2026-12-15/16 Ismail gave a standing yes to merge, release and fix
TalibAlIlmApp without asking first, as long as checks pass. Still ask before
deleting branches, data or anything that can't be undone.

GitHub `master` now holds everything that was on the PC and in the cloud:

| PR | Branch → base | What it holds | State |
|---|---|---|---|
| #3 | `claude/cool-rubin-7d644c` → `master` | The 52 PC commits (J5 jawami trees, ش7, ش4, reader R5b/R5c…), the Ruqya section (45 verified items), `tool/lib` + citation checker + Python tests in CI | Merged 2026-12-15 (fe655f3) |
| #5 | `claude/tashjeer-data-split` → `master` | Tree data moved out of `build_tashjeer.py`, `--check` rebuild, `rebuild-check` workflow, probe scripts archived | Merged 2026-12-15 (5df01d1) |
| #4 | `claude/zealous-blackburn-656505` → `master` | Windows desktop D0–D2: runs on Windows, library shell, offline books with FTS5 search | Merged 2026-12-16 (d7dd998) |
| #6 | `claude/d3-library-trees` → `master` | D3 first slice: every Zad ruling opens at its page in Zad and al-Rawd, side by side | Merged 2026-12-16 (a7880b7) |
| #8 | `claude/ruqya-all-kinds` → `master` | Ruqya of all kinds: 60 items in 12 sections (adds sorcery, jinn, stings, rulings on amulets and fortune-tellers), built and proven on Turath by the `ruqya-build` Actions workflow | Merged 2026-12-16 (7337aff) |
| #7 | `claude/project-context` → `master` | This file, the `project-context` skill, the CLAUDE.md rule | Merged with this update |
| #22 | PC → `master` | Windows reminders, right tafsir in understanding, qibla without a compass | Merged |
| #29 | `claude/fix-honorific-signs` → `master` | «رحمه الله» and 18 more signs show in heritage books and are read aloud with the right words | Merged 2026-12-23 (0637d91) |
| #15–#20, #23, #24, #26 | nine fix branches → `master` | Certificates, undo before delete, Tahfeez stop/resume, goal sessions, Warsh reciter, Home loading, Ruqya folds, search and range, adhan preview | Merged 2026-12-23 (f337aeb), tested together first: 1052 tests |
| #21, then #27 | `claude/ui-click-checker` → `master`; the journey → #21's branch | Click-through checker; one-person journey. `journey.json` needs its script fixes (8 failed flows were the script, not the app) | Draft |
| #28 | → `master` | How-to video scripts, first 84 of 244 | Draft |
| #25 | `claude/hifz-one-record` → `master` | One memorization record (HFZ-P1, his decision of 2026-12-19), schedule follows real progress with re-plan (P8), «كثّف» writes the target (P10), edit journey plan (P11), quiz weak spot (P12), engine tests (P24) | Merged 2026-12-23 (4651b81), reviewed on the PC with #14: 1096 tests, Windows and Android builds |
| #14 | `claude/hifz-and-smooth-reader` → `master` | Smoother book reader voice, a voice menu with adding Piper voices from files (Windows + Android), Hifz session: repeat, echo pause, weak ayat, hide levels | Merged 2026-12-23. On Windows it stopped after the first sentence; fixed by the next row |
| `claude/reader-handover-windows` | → `master` | Windows: the book reader keeps reading when the next sentence is already loaded (the player's file lock no longer stops it) | Merged with this update |
| `claude/windows-one-window` | → `master` | Windows: opening the app twice shows the open window instead of a second copy on the same database; window place saved at once; split view never squeezes a reader. Windows and Android: the welcome slides have a Back button, and the language cards show real flags Also on both: the update check (`version.json` on the download page, once a day after Home, silent offline, «later» quiet for three days; settings row «updates»). | Pushed 2026-12-25, no pull request, not merged |
| #2 | `claude/epic-ptolemy-go9vb4` → `claude/new-session-k4uf6u` | October work (recitation rebuild, hifz schedule, tour fixes, reader R5b). Its base #1 was merged 2026-10-30 | Open since Oct. Its 30 commits are not in `master` by hash; similar work is in `master` under other hashes. Ask Ismail before merging or closing it |

**Cloud builds that need Turath:** turath.io is blocked from the cloud
sandbox but reachable from GitHub Actions. `ruqya-build.yml` rebuilds and
proves `assets/ruqya/ruqya.json` on any non-master push that touches
`tool/ruqya/**`; `ruqya-probe.yml` prints Turath search hits into the job log.
See `docs/RUQYA.md`.

**PC sessions:** the merged branches are now part of `master`. Before new
work on the PC: `git fetch origin` and start from `origin/master`, not from
the old local branches. **Tonight's PC list (9 PM Addis, 2026-12-16):**
`docs/PC_TASKS_9PM.md`.

## 5. Waiting on Ismail

- **Phone checks (⏳ in `TODO.md`):** about ten built-and-tested features never
  confirmed on his phone (reader R2, tafsir recitation, hifz schedule, backup
  restore, medicine reminders, Ruqya…), and since 2026-12-23 what was
  merged that day: ten fixes (#15–#20, #23, #24, #26, #29), the smooth reader
  voice and Hifz session (#14) and the one memorization record (#25). Ruqya (65 items since 2026-12-17,
  with the whole hadith and the commentators' «how it is done») is in
  `master` for both the phone and Windows; neither has been opened on a real
  device yet (Lenovo PC for Windows).
- **Missing books (TODO stage د1):** Asma al-Husna is done (#10, Ibn
  Uthaymeen's 99 names from al-Qawa'id al-Muthla, his choice of 2026-12-16),
  and each of the 18 Sunnah names now shows a hadith that holds it, proven on
  Turath with al-Albani's grade outside the two Sahihs. `nawawi40.json` has
  no clear sharh source. The D2 OpenITI importer can't run from the cloud
  (Zenodo blocked) and the BOOK_MAPS.md trees live on the PC.
- **Reader voice and Hifz (2026-12-17, draft PR #14):**
  listening test of the smoother reader on Windows and the phone, adding a
  Piper voice from files on both, the new Hifz session controls on both,
  full builds. All on the Lenovo. His own voice: keep recording
  (`docs/audio-reader/VOICES.md` §4).
- **Decisions:** what the Home screen's goals are; which task system stays;
  one morning notification instead of several.
- **Desktop:** D4, D5 and W1 wait for his go-ahead (`docs/WINDOWS_DESKTOP_PLAN.md`). D3 still has: the BOOK_MAPS.md trees, a tree from the
  reader's highlights, image/PDF export.
- **Knowledge tree:** ش5 waits on the «زاد وبلوغ» lesson list; ش6 and the rest
  of ش7 (المعاملات onward) after it.
- **Mushaf:** one word on page 92 («مَا», an-Nisa 91) waits on a look at the
  printed mushaf.
- **Blocked on him:** Supabase QC5b/QC6 (rotate the leaked database password
  first). All mosque («مساجدنا») work is paused by his decision of 2026-11-12.

## 6. Rules that are easy to break

- Religious text is **verbatim and sourced**: Quran from
  `assets/quran/quran-uthmani.txt`, hadith and scholars from their edition
  (Turath book id + page), checked by a build tool. Never typed from memory,
  never paraphrased. Leave out what has no authentic source.
- **Windows is the main build target; every feature or fix added for Windows
  is ported to Android in the same change** (Ismail, 2026-12-17). Shared Dart
  serves both; say in the PR that both were checked.
- New UI text goes through `basicText()` in all 13 languages from the first
  line (`app-translations` skill).
- Every new feature answers the 10-question gate of
  `lightweight-feature-rules` in its plan, and ships in both `full` and `lite`.
- `lib/config/app_config.dart`, keystores, `key.properties` and `.env` files
  never get committed or printed.
- `flutter build` / `flutter run` always need `--flavor full|lite`; release
  APKs come from `tool/build_apk.py`.

## 7. Known traps

- Turath rate-limits: use `tool/lib` (cached client with backoff), not a new
  fetcher.
- Honorific ligatures U+FD40–FD4F have no NFKC decomposition; `tool/lib/arabic`
  expands them. Without it, quote checks report false misses.
- On Windows, don't run `flutter test` while a Windows build runs: both lock
  `build/native_assets/windows/sqlite3.dll`.
- A worktree can lack untracked files the tests need (TTS assets); copy them
  from the main checkout, don't commit them.

---

## 8. Session log (newest first, one entry per session that changed something)

Format: `date · where (PC session title / cloud) · what changed · branch or PR · what's next`.

- **2026-12-26 (PC):** public downloads (Ismail: "Publish the links"): release `app-v1.0.0` built from `b40046d`, page https://issmalahad-creator.github.io/tak-social/ . Main links are the lite builds (Android 186 MB, Windows 134 MB); the full builds (690 / 637 MB) are second links. The lite Windows build had never worked: a folder named in `pubspec.yaml` but moved away stops MSBuild, so `strip_for_lite()` now leaves empty folders. Known: an ayah opened in the first minute of a new install says "no data" until the first-run import ends.
- **2026-12-26 (PC):** in-app update check on Windows and Android (`lib/services/app_update_service.dart`). To announce a release: publish the files on GitHub Releases, then raise `version` in `version.json` of the `tak-social` pages site. `kAppVersion`, `pubspec.yaml` and that file must agree. Lightweight gate: one request of under 20 KB, after Home, no database, no permission, nothing kept in memory.
- **2026-12-25 (PC):** Welcome slides fixed before filming the how-to videos: a Back button on every slide, the phone's back key goes one slide back, a mouse can drag the slides, and the 13 language flags are pictures (`assets/flags/`, 43 KB) because Windows has no flag emoji. Checked in the real Windows app and on the Android emulator; 1106 tests. Branch `claude/windows-one-window`. Pull request #32 edits the same language cards, so expect a small conflict.
- 2026-12-24 · PC · Three Windows bugs found in a review with GPT: two copies
  of the app could write to one database, a move or resize just before closing
  was lost, and split view with the notebook squeezed one reader in a small
  window · 1102 tests pass, tried in the real Windows app · Android needs none
  of them (no windows there) · `claude/windows-one-window`.
- 2026-12-23 · PC · Book reader on Windows stopped after the first sentence:
  the second player holds the next sentence's file open, and the cache failed
  when it touched that file. Fixed, 3 new tests (1099 pass), 11 parts read in
  a row in a real book. Seen, not changed: the reader also speaks footnote
  numbers and quoted Quran verses (#33 is about the verses) ·
  `claude/reader-handover-windows` · Ismail judges the sound, then #33.
- 2026-12-23 · PC · Reviewed and merged #29, nine small fixes (#15–#20, #23,
  #24, #26), then #14 and #25. Fixed on the way: a stopped ayah's late download
  played over the next one; a level change cut a long journey plan to 10
  years. Known small flaw from #16: deleting two items within 5 s can
  show the second one again briefly (nothing is lost) · `master` 4651b81 ·
  listen to the reader, phone check, then #21 and #27.
- 2026-12-19 · cloud · Hifz: one memorization record (surah ticks follow
  pages; ticking offers review; old ticks kept and offered as old hifz;
  reviews and 3×3 count as check-in), schedule measures what was memorized
  and re-plans, «كثّف» and «تعديل الخطة» in رحلتي, quiz logs weak pages,
  20 engine tests · #25 (stacked on #14) · Windows and
  phone look on the Lenovo.
- 2026-12-17 · cloud · Reader voice made smooth (PDF line joins, better
  cuts, letter variants, pauses by punctuation, gapless two-player playback),
  voice menu + add a Piper voice from files, `docs/audio-reader/VOICES.md`;
  Hifz page session: repeat ×1/×3/×5, echo pause, weak ayat, tap to hear,
  hide levels with word-by-word reveal; Windows and Android alike · draft PR
  #14 · Lenovo listening test and builds.
- 2026-12-17 · cloud · Ruqya v2: whole hadith (story) for all hadith refs,
  an-Nawawi/Ibn Hajar «how it is done» for 17 entries (`SHARH_FOR`), 5 new
  graded ruqyas (65 items); Windows→Android rule in CLAUDE.md ·
  `claude/ruqya-full-stories` · real-device check on the Lenovo and phone.

- 2026-12-16 · cloud · Names of Allah: hadith text for the 18 Sunnah names
  (`HADITH` in `tool/asma/build_asma.py`, proven by `asma-build`; al-Jawad and
  al-Muhsin from al-Jami' with al-Albani's grade) · see TODO · phone and
  Windows check at 9 PM.
- 2026-12-16 · cloud · PC task list for 9 PM (`docs/PC_TASKS_9PM.md`): phone and
  Windows checks of Ruqya and Names of Allah, Dec 14 leftovers, signed release
  on his word, BOOK_MAPS.md, Zenodo, mushaf p92 · this PR · PC session at 9 PM.
- 2026-12-16 · cloud · Names of Allah screen (Knowledge, phone and Windows):
  Ibn Uthaymeen's 99 names, 81 with a proven ayah and 18 with his sources,
  built on Actions by `asma-build` · #10 · hadith text for the Sunnah names.

- 2026-12-16 · cloud · Ruqya widened to all kinds: sorcery, jinn, stings and
  rulings, 60 items proven on Turath through a new `ruqya-build` Actions
  workflow; three items with no al-Albani grade left out; the list stays
  readable on wide desktop windows · #8 merged · phone and Windows check;
  Asma al-Husna source choice (§5).

- 2026-12-16 · cloud · Merged #3, #5 (2026-12-15), #4, #6 and #7 into
  `master` on Ismail's standing yes; every merge had green checks, and stacked
  PRs were brought up to date with `master` and re-checked first · `master` ·
  PC sessions fetch and start from `origin/master`.
- 2026-12-14 · cloud · Wrote this file, the `project-context` skill and the
  CLAUDE.md rule to keep it current · #7 · each session
  updates §4, §5 and this log when it finishes.
- 2026-12-14 · cloud · D3 first slice: Zad rulings open at their page in Zad
  and al-Rawd · #6 · rest of D3 in §5.
- 2026-12-14 · cloud · Tree data split out of `build_tashjeer.py`, rebuild
  check, probes archived · #5.
- 2026-12-14 · PC "Project completion and fixes" · Ruqya section (`4fc6a5c`),
  `tool/lib` + citation checker (`d7f521c`): 1,302 tree quotes and 137 Ruqya
  citations all found on their pages · pushed as #3 and #4 · phone check of
  Ruqya.

## How to update this file

At the end of any session that changed code, data, branches or decisions:

1. Update §4 (branches/PRs) and §5 (what waits on Ismail) to match reality.
   Remove what is finished; don't let lists grow stale.
2. Add one line at the top of §8. Keep §8 to the last ~15 entries; older
   history lives in `TODO.md` and git.
3. Commit this file **with the work it describes**, in the same branch.
4. Write in plain words. No secrets, tokens, passwords or private data.
