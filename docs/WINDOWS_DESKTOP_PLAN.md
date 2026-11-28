# Talib al-Ilm for Windows (and later the web): a library stronger than al-Maktaba al-Shamela

Status: **plan only, not approved for build** (2026-11-28). Per `CLAUDE.md`: one phase at a time, each phase added to `TODO.md` before it starts, `lightweight-feature-rules` gate answered, every string translation-ready, `full` and `lite` stay at parity.

## Recommendation in one line

Build the **Windows desktop app from the same Flutter code** (not a new app), turn the existing Turath reader into a Shamela-class library with fast Arabic full-text search, and keep the knowledge trees (التشجيرات) as the feature Shamela doesn't have. The web version comes later, as a light read-and-search companion, not a copy of the desktop app.

Why not a new app: the Quran engine (604 pages), tafsir/corpus, Turath reader, notebook, knowledge trees (Zad, Taharah, Usul al-Tafsir) and 13-language UI already exist and are tested. Rewriting them would cost months and add nothing.

## What Shamela does well (the bar to beat)

- Thousands of books, offline, organized by category, author and death year.
- Fast search across all books, with filters and results in context.
- Printed-edition page numbers, so citations match paper copies.
- A table of contents per book, footnotes, and side-by-side reading.

Where it is weak, and where we win:
- **No knowledge structure.** Books are flat text; there's no map of a science. → our التشجيرات trees, with every node linked to the exact passage.
- **Search is literal.** → root/morphology search (we already have QAC morphology for the Quran) + optional meaning search with local embeddings.
- **No study layer.** → the notebook, highlights, review scheduling, study plans, recitation, TTS reading.
- **Old Windows-only UI.** → modern, RTL-first, multi-pane, and the same library on the phone.

What we found today with REA: `G:\shamela\shamela.exe` is a small Visual Basic 6 launcher (113 functions); the real program is in `G:\shamela\app\win`, with a Lucene search index (`app\lucene`) and SQLite catalogs (`database\master.db`, `cover.db`). Use REA only to **learn how features work** (search behaviour, TOC model, page mapping), then build our own. Don't copy Shamela's code or redistribute its packaged databases.

## Where the books come from

1. **OpenITI corpus**, the main source for downloadable books. Verified 2026-11-28 on Zenodo: release **2025.1.9** (2025-12-30), **11,195 titles**, ~6 GB, licence **CC BY-NC-SA 4.0**. That means: credit OpenITI on every book, **no commercial use** (the app must stay free and ad-free for these texts), and our cleaned/indexed versions of those files must be shared under the same licence. Decision needed before D2 (see "Decisions").
2. Texts already in the app (Zad al-Ma'ad, Bulugh al-Maram, al-Rawd, Wasitiyyah, Madarij, hadith).
3. **Import from the user's own Shamela installation** on their own PC (local use only, nothing redistributed), as an optional importer.
Every book needs a licence/provenance line in `QURAN_SOURCES_AND_LICENSES.md`-style records before it ships.

## What blocks a Windows build today (audited 2026-11-28)

Verified on pub.dev today (platform tags) with Flutter 3.44.6: of the app's dependencies, **only four have no Windows support**: `flutter_compass`, `flutter_rotation_sensor`, `camera`, `youtube_player_iframe`. `sqflite` itself is mobile/macOS only, but `sqflite_common_ffi` supports Windows. Everything else (`sherpa_onnx`, `pdfrx`, `audioplayers`, `flutter_local_notifications`, `geolocator`, `speech_to_text`, `file_picker`, `share_plus`, `flutter_map`, …) lists Windows. `flutter build windows -h` has **no `--flavor` option**, which confirms the `--dart-define` approach below. The phone-only imports sit in a handful of files (`qibla_screen.dart`, `qibla_ar_view.dart`, `location_service.dart`, `notification_service.dart`, `platform_speech_recognition_engine.dart`, `audio_player_screen.dart`); the `sqflite` import is in ~50 repositories but needs no per-file change once the factory is set at startup.

| Area | Today | Windows fix |
|---|---|---|
| Database (`sqflite`, ~50 repositories) | Android/iOS only | `sqflite_common_ffi`: set `databaseFactory = databaseFactoryFfi` once at startup on desktop; repository code unchanged. |
| Qibla (`flutter_compass`, `flutter_rotation_sensor`, camera AR) | phone sensors | Hide on desktop; show a static qibla bearing from the city instead. |
| `youtube_player_iframe` | needs a mobile webview | Open in the browser (`url_launcher`) on desktop. |
| `speech_to_text` | platform engine | Use the local sherpa-onnx engine (already in the app) on desktop. |
| `flutter_local_notifications` | Android channels | Windows toast support exists in recent versions; verify the version. |
| `geolocator` | GPS | Windows location API or manual city choice. |
| Build flavors (`--flavor full/lite`) | Android Gradle flavors | Flutter desktop has no flavors: use `--dart-define=FLAVOR=full` + the same pack logic. |
| Assets 518 MB | bundled in the APK | Bundle `full` normally; content packs download to a user-chosen drive. |

All platform checks go through one small `PlatformCapabilities` service, so screens ask "is a compass available?" instead of checking for Windows.

## Phases

### D0: Proof it runs (2–3 days)
- `flutter config --enable-windows-desktop`, then `flutter run -d windows`.
- Add `sqflite_common_ffi` + desktop init; stub the phone-only plugins behind `PlatformCapabilities`.
- **Done when:** Home, the mushaf (all 604 pages), Turath reader and the knowledge trees open on Windows, `flutter analyze` is clean, and all tests pass.

### D1: Desktop shell (1 week)
- Resizable multi-pane layout: **library tree | text | commentary/notebook**, with panes you can open and close.
- Tabs for open books (like a browser), keyboard shortcuts (Ctrl+F search, Ctrl+T new tab, Alt+←/→ history), mouse-wheel page turning, window size remembered.
- Proper RTL, Arabic fonts (Amiri/Scheherazade/KFGQPC), adjustable text size.
- **Done when:** you can read two books side by side and search inside one with the keyboard only.

### D2: The library core (2–3 weeks), the heart of "stronger than Shamela"
- Book model: book → volumes → pages (with printed page numbers) → headings (TOC tree) → footnotes.
- Importer for OpenITI mARkdown (headings, page markers, metadata) → SQLite.
- **Search engine:** SQLite **FTS5** with an Arabic normalizer (strip tashkeel and tatweel; unify أ إ آ ا, ى/ي, ة/ه), whole-word / prefix / phrase / "near" search, filters (category, author, century, selected books), results with context and highlighting, under one second over thousands of books.
- Citation copy: «الكتاب، المؤلف، ج/ص» in one click.
- Optional importer for the user's local Shamela books (format studied with REA first).
- **Done when:** search over at least 1,000 books finishes in under 1 s, with correct page citations.

### D3: التشجيرات inside the library (1–2 weeks)
- Every tree node (Zad, Taharah, Usul al-Tafsir, …) links to the exact passages, and a passage shows which tree nodes cite it.
- Build your own tree from highlights; export the tree as an image or PDF.
- **Done when:** clicking a Taharah ruling opens the passage in Zad and al-Rawd, side by side.

### D4: Beyond Shamela (2–3 weeks)
- Root/morphology search (reuse QAC morphology; extend with an Arabic stemmer for prose).
- Meaning search: local embeddings via Ollama (a multilingual embedding model) built offline into a vector table; always shown next to exact-text results, never instead of them.
- Notebook + highlights across all books (the Turath annotation model already exists); spaced review of what you studied.
- Read-aloud with the bundled Karim TTS voice.
- **Done when:** a search like «حكم المسح على الخفين» finds the relevant chapters in fiqh books even where the wording differs.

### D5: Packaging (3–4 days)
- Windows installer (MSIX or Inno Setup), signed if possible; choose the install and library drive on first run (default to the drive with the most space).
- Auto-update; content packs and books download into the chosen library folder.
- **Done when:** a fresh Windows PC installs it, downloads 100 books, and works offline.

### W1: Web companion (later, after D5)
- Not the full app: a light site to **search and read** the library online and open a passage by link, the same way people share Shamela page links today.
- Backend: the Supabase design already in `docs/SUPABASE_ARCHITECTURE.md` (Postgres full-text search with the same Arabic normalizer), Flutter web or a small Next.js front end.
- Blocked by the same open items as the Supabase plan (go-ahead, rotate the leaked DB password).

## GitHub projects each phase may add (read before installing)

| Phase | Project | Use |
|---|---|---|
| D0 | `tekartik/sqflite` (`sqflite_common_ffi`) | SQLite on Windows. |
| D1 | `leanflutter/window_manager` | Window size, position, title bar. |
| D1 | `bitsdojo/bitsdojo_window` or `multi_split_view` | Resizable panes. |
| D2 | `OpenITI/RELEASE` | The open classical Arabic corpus. |
| D2 | SQLite FTS5 (built into SQLite) | Full-text search. |
| D4 | `CAMeL-Lab/camel_tools` (tooling side) | Arabic morphology/stemming to build search indexes offline. |
| D4 | an Ollama embedding model (for example `bge-m3`) | Offline meaning search. |
| D5 | `jrsoftware/issrc` (Inno Setup) or `YehudaKremer/msix` | Windows installer. |

## Weight check (lightweight-feature-rules, short form)

- Startup: nothing new at launch; the search index opens lazily on first search.
- Data: books are content packs, never inside the core install; the user picks the drive.
- Phone app: unaffected; desktop-only code sits behind `PlatformCapabilities`.

## Decisions (DECIDED 2026-11-28: Ismail accepted all five recommendations)

Final: D0 approved as its own small `TODO.md` phase after the current one · app stays free and ad-free, OpenITI credited · library defaults to the drive with most free space · Shamela importer only after D2, local use only · web companion after D5 + Supabase go-ahead. **Building still waits for an explicit "start D0".**

The options as they were presented:

1. **Go-ahead for D0** (make it run on Windows) as its own small `TODO.md` phase, after the current phase. *Recommended: yes, it's low-risk and unlocks everything else.*
2. **Book licence posture:** keep Talib al-Ilm free and ad-free so OpenITI's CC BY-NC-SA texts can be used, with attribution in each book and in «عن المصادر». *Recommended.* The alternative is limiting the library to public-domain texts we digitize or license ourselves, which is far smaller.
3. **Library location on first run:** default to the drive with the most free space, user can change it. *Recommended.*
4. **Shamela importer:** build it only after D2 works with OpenITI, and only for local use of the user's own installed books. *Recommended.*
5. **Web companion timing:** after D5 and the Supabase go-ahead. *Recommended.*

## Order relative to TODO.md

`TODO.md` stays the source of truth. D0 is small enough to slot in after the current phase; D2 onwards is the start of the roadmap's "مكتبة النصوص الإسلامية" pillar (`QURAN_COMPANION_ROADMAP.md` §4.9), which hasn't started yet, so it needs Ismail's explicit go-ahead and its own `TODO.md` phase.
