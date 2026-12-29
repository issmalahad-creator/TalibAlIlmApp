# CLAUDE.md — TalibAlIlmApp (طالب العلم)

New session (PC or cloud): read `HANDOFF.md` first (where things live, current state, first steps).

Single reference for this project. Read this before touching any code — same discipline as the sibling `DawahReportApp` and `Ethiopian_HMIS` projects.

## Keep the project context current (every session, PC or cloud)

**`docs/PROJECT_CONTEXT.md` is the live state of the project**: branches and open PRs, what waits on Ismail, how the PC and cloud sessions share the work, and a short session log. Read it at the start of every session (after this file). **Before finishing any session that changed code, data, branches or decisions, update it** (§4, §5 and one line in §8) and commit it in the same branch as the work. The `project-context` skill has the exact steps.

## What this app is becoming

This started as a near-clone of `DawahReportApp` (same architecture, forked early). As of 2026-08-15 it is being rebuilt into a Quran memorization/understanding/application companion — full product spec, database schema, algorithms, and phased build order live in **[`QURAN_COMPANION_ROADMAP.md`](QURAN_COMPANION_ROADMAP.md)**. Read that file in full before writing any feature code. Don't re-derive the plan from scratch or from memory — the roadmap is long and was built deliberately (including real web research for every scholar/text named in it); trust it over improvisation.

**The foundational architecture for the entire Quran experience — "أقوى مصحف في العالم", the interactive mushaf that contains everything (iʿrāb, ṣarf, tajwīd, tafsīr, asbāb, nāsikh, غريب, فوائد, قراءات, translations, topics, athar, fatāwā), offline-first + online-extended — is [`docs/quran/MUSHAF_MASTER_ARCHITECTURE.md`](docs/quran/MUSHAF_MASTER_ARCHITECTURE.md).** It is the north-star that umbrellas `MUSHAF_ENGINE_REBUILD.md` (rendering), `QURAN_CORPUS_INTEGRATION.md` (the Quranpedia corpus), `QURAN_LEARNING_ARCHITECTURE.md` (pedagogy) and `SUPABASE_ARCHITECTURE.md` (cloud mirror). 10 layers, one identity spine (canonical Hafs `(surah, ayah, wordIndex)`), a phased master build order A→G. Read it before any Quran/mushaf architecture decision. **Phased — one phase at a time; the rendering engine (Phase A) finishes and is proven on 604/604 + device before the corpus phases start.**

**Before building or changing any Quran/mushaf feature, load the `quran-engineering` skill** (`.claude/skills/quran-engineering/SKILL.md`) — it fronts a permanent engineering knowledge base in **[`docs/quran/`](docs/quran/)** (SOURCES, KNOWLEDGE, MUSHAF_ENGINEERING, MUSHAF_MASTER_ARCHITECTURE, MUSHAF_ENGINE_REBUILD, QURAN_CORPUS_INTEGRATION, QURAN_DATA_MODEL, QURAN_LAYOUT, QURAN_INTERACTION, QURAN_TERMINOLOGY, ERRATA) that records the correct model, the source of truth, the right identity, and the mistakes already made for mushaf rendering/layout, Uthmani vs imlaei vs normalized text, word/ayah identity, markers, tajweed, qira'at, hifz, and the Ayah Notebook.

The **Quran Learning Engine** design (the mushaf as a teaching surface: tap a word → sourced ṣarf/naḥw/tajwīd/tafsīr → learn in the notebook → apply back on the page; deterministic, no AI, no quizzes) lives in **[`docs/QURAN_LEARNING_ARCHITECTURE.md`](docs/QURAN_LEARNING_ARCHITECTURE.md)** + `QURAN_DATA_CONTRACTS.md` + `QURAN_SOURCES_AND_LICENSES.md` + `QURAN_DATA_VALIDATION.md` + `QURAN_LEARNING_ROADMAP.md`. **Design only — not approved for build. First code is the Prototype (roadmap §P).**

## Where the project stands (updated 2026-08-25)

`TODO.md` is the authoritative live tracker — phase by phase, with commit hashes and verification notes. This section is only a compass, not a duplicate of it.

**Substantially done**: the core Quran companion — memorization/review engine (Ebbinghaus 6-station), daily session, understanding/application pillars, journey plan, level map, worship/prayer coach, companion chat, app-wide translation coverage, and Phase 71's real Mushaf page rendering (own-engine layout for all 604 pages, now being progressively replaced page-by-page with real Madinah-Mushaf art — 120/604 done as of this date, waiting on the rest from Ismail) plus Phase 72's ayah-centered tafsir study mode (source cards, reader, compare — cross-source search still open).

**Planned, not started yet, in this order** (see `TODO.md` for full numbered sub-steps of each): Phase 73 — deterministic Dawah/debate coach (no live AI, pre-authored objection trees + real cited answers + fuzzy-match scoring). Phase 74 — "مساجدنا" multi-tenant mosque platform (Telegram bot admin + backend API + database — a real architecture shift from this app's current offline-only design, needs an explicit infra decision before it starts). Phase 75 — ongoing research-grounded quality bar, not a one-time task.

**Not yet scoped into TODO.md phases at all**: the roadmap's "مكتبة النصوص الإسلامية" pillar (`QURAN_COMPANION_ROADMAP.md` §4.9) — 40 Nawawi Hadiths + Ibn Uthaymeen's explanation, Aqeedah Wasitiyyah, Zad al-Ma'ad excerpts, Madarij al-Salikin, full Fiqh/purification + prayer method, Hisn al-Muslim adhkar, Qaida Noorania, Asma-ul-Husna. This is most of the app's eventual scope and hasn't been started.

## One app, two flavors (Ismail 2026-09-29)

Every feature ships in **both** `full` and `lite` — same Dart code, no flavor branches; only the bundled assets differ (content packs). Rules + guard test: [`docs/architecture/FLAVOR_PARITY.md`](docs/architecture/FLAVOR_PARITY.md), `test/flavor_parity_test.dart`.

## Lightweight by architecture (Ismail 2026-09-27)

Before adding **any** feature, dataset, asset, background job, permission prompt or startup work, load the `lightweight-feature-rules` skill and answer its 10-question gate in the plan. New features are welcome; unplanned weight is not.

## The one rule that prevents scatter

**Work exactly one phase at a time, in the order listed in `TODO.md`.** Do not start Phase N+1 work while Phase N is incomplete or unverified, even if it looks quick. The roadmap covers an enormous final scope (Quran + Hadith + Aqeedah + Fiqh + more) — the only way this actually ships is strict sequencing, not parallel partial progress on five things at once. `TODO.md` in this folder is the live checklist; update it the moment a phase step finishes, before starting the next one.

## Git discipline

Baseline commit `a10664d` ("Baseline before Quran Companion rebuild") is the pre-rebuild reference point — the app in its original DawahReportApp-clone form. This project had **zero commits** before that baseline; there is no earlier history to fall back on. After finishing any phase step: verify the app still builds and `flutter analyze` is clean, then commit with a message naming the phase (e.g. "Phase -1: remove Report feature"). If something breaks, `git diff a10664d` (or the last known-good phase commit) is the fastest way to see what changed.

`lib/config/app_config.dart` is gitignored — currently holds only placeholder values (`REPLACE_WITH_NEW_BOT_TOKEN_FROM_BOTFATHER`), meaning Telegram/Sheets content sync was never actually configured live for this app. Don't assume it's wired up the way DawahReportApp's is.

## Running / building

Same toolchain and known machine setup as `DawahReportApp` (see that project's `CLAUDE.md` if a build issue looks unfamiliar — many were already solved there):

```bash
export PATH="/c/src/flutter/bin:$PATH"
export ANDROID_HOME="C:\Users\ismail\AppData\Local\Android\Sdk"
export ANDROID_SDK_ROOT="C:\Users\ismail\AppData\Local\Android\Sdk"
cd /f/TalibAlIlmApp
flutter pub get
flutter analyze
flutter build apk --debug --split-per-abi --flavor full
```

This project already has the cross-drive Kotlin/Gradle fixes DawahReportApp needed (`compileSdk = 36` in `android/app/build.gradle.kts`, `kotlin.incremental=false` in `android/gradle.properties`, `file_picker: ^10.0.0`) — confirmed present as of 2026-08-15, don't reintroduce the old broken versions.

**Two real, separately-installable build flavors** (2026-09-19, `android/app/build.gradle.kts`): `full` (applicationId `com.sunnahinstitute.talib_alilm`, unchanged — everything bundled, today's default) and `lite` (applicationId suffix `.lite`, own label "طالب العلم (خفيف)" — Quran corpus text stripped from the asset bundle, downloaded on demand from the `corpus-v1` GitHub Release the first time it's needed). Any `flutter build`/`flutter run` now needs an explicit `--flavor full` or `--flavor lite` — a bare command without one will fail. Build release APKs with `python tool/build_apk.py --flavor lite|full [--abi arm64-v8a]` (or `tool/build_lite_apk.sh`) — never `flutter build ... --flavor lite` directly: only these tools physically strip the lite folders (`LITE_STRIP`) before Gradle and restore them afterwards (Gradle flavors don't control the Flutter asset bundle). If a build is interrupted, run `restore_lite_backup()` (see the `content-packs` skill). **Heavy/optional content is a content pack on GitHub (`packs-v1`)** — `docs/architecture/CONTENT_PACKS_ARCHITECTURE.md` + skill `content-packs`: 46 non-core tafsir/translation editions, 5 heavy corpus datasets and, since Ismail's decision of 2026-09-29 (S7, replacing the 2026-09-19 «ادمجه في البرنامج»), Karim's TTS voice model (`voice.kareem`, 63 MB) are bundled in `full` and downloaded once on demand in `lite`; the espeak data (1.2 MB) stays bundled in both. `tool/build_full_apk.sh` is the flavor-explicit equivalent for `full` (no stripping). `lib/repositories/quran_book_cache.dart` already falls back to `lib/services/quran_corpus_download_service.dart` whenever a bundled asset is absent — the same Dart code serves both flavors unmodified.

**Windows desktop (Phase D0, 2026-12-12, `docs/WINDOWS_DESKTOP_PLAN.md`):** same Dart code. Run with `python tool/build_windows.py --flavor full --mode debug --run`; build with `--flavor full|lite` (no `--run`). Desktop has no Gradle flavors: the tool strips `LITE_STRIP` like `build_apk.py`, and `--dart-define=FLAVOR` is only a build label, which Dart never reads. Platform differences go through `PlatformCapabilities` (`lib/services/platform/`), never `Platform.isWindows` in a screen. Don't run `flutter test` while a Windows build runs: both lock `build/native_assets/windows/sqlite3.dll`.

**Windows is the main build target; every feature or fix added for Windows must be ported to Android in the same change, keeping both apps in sync** (Ismail, 2026-12-17: «add whatever we add in the Windows application to the app application»). Shared Dart code serves both; anything platform-specific gets its Android side in the same PR, and the PR says it was checked for both.

## Architecture

Original DawahReportApp-clone structure (`lib/models`, `repositories`, `services`, `screens`, `db/database_helper.dart` sqflite) — being extended, not replaced, per the roadmap. See the roadmap's own architecture/schema sections rather than duplicating them here; this file stays a pointer + discipline doc, not a second copy of the plan.
