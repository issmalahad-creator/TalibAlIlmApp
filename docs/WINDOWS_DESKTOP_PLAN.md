# Talib al-Ilm for Windows (and later the web): a library stronger than al-Maktaba al-Shamela

Status: **D0 started 2026-12-11** (Ismail: "start D0"). D1 onwards still waits for its own go-ahead. Plan written 2026-11-28. Per `CLAUDE.md`: one phase at a time, each phase added to `TODO.md` before it starts, `lightweight-feature-rules` gate answered, every string translation-ready, `full` and `lite` stay at parity.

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
- **Built 2026-12-12:**
  - `sqflite_common_ffi` is a runtime dependency. `initDesktopDatabase()` (`lib/services/platform/desktop_database.dart`) runs first in `main()` on Windows/Linux and puts the databases in `%APPDATA%\com.sunnahinstitute\talib_alilm_app\databases`. SQLite itself comes from the `sqlite3` package's build hook (FTS5 included), so no DLL is shipped by hand.
  - `PlatformCapabilities` (`lib/services/platform/platform_capabilities.dart`):
    - qibla opens on the map tab and hides the compass and AR tabs;
    - the compass and rotation sensor are never subscribed;
    - the platform speech engine reports «no recogniser» without asking for the mic;
    - YouTube series open in the browser.
  - Notifications and location already degrade safely (try/catch). Windows toasts are a later step.
  - **Flavor:** `python tool/build_windows.py --flavor full|lite [--mode debug] [--run]` strips `LITE_STRIP` for lite exactly like `build_apk.py`, and passes `--dart-define=FLAVOR=<flavor>` as a **build label only**. No Dart code reads it, because `test/flavor_parity_test.dart` forbids flavor branches.
  - **Verified on this PC** with the debug build:
    - Home, the mushaf (page 1 and «اذهب إلى صفحة» → 604), the Turath library, a Turath book page, and the Zad fiqh tree all open;
    - no exception in the run log;
    - `flutter analyze` is clean, and 953/953 tests pass.
  - **First launch seeds the corpus:** «home ready» took about 30 s, the same one-time work as the phone's first run.
  - **Found for D1:**
    - mouse-wheel/drag page turning is not wired;
    - the mushaf's top surah-name strip is oversized in a wide window;
    - the window title is `talib_alilm_app`.
    - All three fixed in D1.

### D1: Desktop shell (1 week)
- Resizable multi-pane layout: **library tree | text | commentary/notebook**, with panes you can open and close.
- Tabs for open books (like a browser), keyboard shortcuts (Ctrl+F search, Ctrl+T new tab, Alt+←/→ history), mouse-wheel page turning, window size remembered.
- Proper RTL, Arabic fonts (Amiri/Scheherazade/KFGQPC), adjustable text size.
- **Done when:** you can read two books side by side and search inside one with the keyboard only.
- **Built 2026-12-12** (Ismail: «Start D1»):
  - **Library shell** `lib/screens/desktop/desktop_library_screen.dart`. On desktop, «مكتبة التراث» (drawer search + Home card) opens it through `turathLibraryEntry()`; a phone still gets `TurathLibraryScreen`.
    - Browser-style **tabs**. Each tab is its own `Navigator` starting at the Turath library, so search → book → page stay in the tab and the phone's screens are reused unchanged. A tab is named after the open book (`DesktopTabScope`, pushed by `TurathReaderScreen`).
    - **Two tabs side by side** with a draggable divider (Ctrl+\). The pane last clicked gets the keyboard and a thin green line.
    - **Study notebook pane** (`TurathStudyNotebookScreen`), closable and resizable (Ctrl+Shift+N).
    - Keys: Ctrl+T new tab (cursor lands in the library search), Ctrl+W close, Ctrl+Tab / Ctrl+Shift+Tab switch, Alt+← or Esc back in the tab. A ⌨ button lists every shortcut.
    - **Alt+→ (forward) is not built:** Flutter's `Navigator` keeps no forward history. Left for D2 if the history model needs it.
    - No separate "library tree" pane yet: the tab's own library screen is that tree until D2 brings the TOC tree.
  - **`ReadingKeys`** (`lib/widgets/reading_keys.dart`), shared by the Turath reader and the mushaf. ← / PgDn next page, → / PgUp previous (Arabic book order), Ctrl+F search in the book, Ctrl+G go to page, Ctrl+= / Ctrl+- text size (the shared `TextScalePreferenceService`).
    - **Wheel:** a long book page scrolls first and turns only at its end or top; the horizontal mushaf turns one page per notch (450 ms cooldown); the vertical mushaf keeps plain scrolling.
    - A click gives the pane the keyboard. Inert on a phone (no key or wheel events).
  - **Book search by keyboard:** Enter in «بحث داخل الكتاب» opens the first result. The reader's lines stop at 920 px in a wide window.
  - **Window** `lib/services/platform/desktop_window.dart` (`window_manager` + `screen_retriever`, desktop only): translated title (`desktop_window_title`), minimum 820×560, size/position/maximized saved in SharedPreferences and restored only if it still overlaps a connected screen. `windows/runner/main.cpp` titles the native window «طالب العلم» before Dart starts.
  - **Mushaf on desktop** keeps a printed page's proportions (width = 0.72 × height, centred) instead of stretching to the window: fixes the giant surah banner. Phone unchanged.
  - 16 new strings × 13 languages (`dl_*`, `desktop_window_title`).
  - **Lightweight gate:** (1) startup: only `DesktopWindow.init()` on desktop, a few platform calls, no files or network; nothing on a phone. (2) lazy: the shell is built when the library is opened. (3) data: none; `window_manager` + `screen_retriever` add no Android code. (4) RAM: hidden tabs stay alive offstage (their page, scroll, history) and are freed when the tab closes. (5) CPU: none new. (6) DB: no schema change. (7) loaded on opening the library. (8) released on closing the tab or the shell. (9) Home: untouched, the card only routes. (10) asks the user for nothing.

### D2: The library core (2–3 weeks), the heart of "stronger than Shamela"
- Book model: book → volumes → pages (with printed page numbers) → headings (TOC tree) → footnotes.
- Importer for OpenITI mARkdown (headings, page markers, metadata) → SQLite.
- **Search engine:** SQLite **FTS5** with an Arabic normalizer (strip tashkeel and tatweel; unify أ إ آ ا, ى/ي, ة/ه), whole-word / prefix / phrase / "near" search, filters (category, author, century, selected books), results with context and highlighting, under one second over thousands of books.
- Citation copy: «الكتاب، المؤلف، ج/ص» in one click.
- Optional importer for the user's local Shamela books (format studied with REA first).
- **Done when:** search over at least 1,000 books finishes in under 1 s, with correct page citations.

- **Built 2026-12-12** (Ismail: «ابدأ D2») — the first slice: three full books, not yet 1,000.
  - **Packs:** `tool/build_book_packs.py` turns `G:\Automation\content\books\{madarij,zad,bidaya}.jsonl` (Shamela export, text only, no editors' footnotes) into one SQLite per book: `meta`, `pages(pg, vol, page, headings, text)`, `toc(pg, level, title)`, contentless FTS5 `pages_fts` (unicode61, rowid = pg). Gzipped: madarij 2.5 MB, zad 3.5 MB, bidaya 13.6 MB, in `assets/books/packs/` (pack ids `book.madarij|zad|bidaya`, installer `book_pack`); published to `packs-v1` 2026-12-12 with Ismail's OK). `assets/books/books_catalog.json` (titles, edition, provenance, excerpt anchors, a few KB) ships in every build.
  - **Page ids = Shamela/turath.io `pg`.** Madarij and Zad: epub n = pg. Al-Bidaya: pg = n + offset(n), 65 exact segments found against api.turath.io page meta (`tool/data/bidaya_pg_segments.json`; 12 random pages re-checked, all exact; vol. 18 p. 523 = pg 12004). Twelve epub pages repeat a printed page number; their ids move up by one and the real printed page comes from `tool/data/bidaya_page_fixes.json`.
  - **One reader, no parallel system:** `OfflineBookStore` (`lib/services/books/`) opens a pack read-only through `sqflite_common_ffi` (FTS5 ships in the `sqlite3` package on Android and Windows). `TurathRepository.getBookInfo/getPage` read the pack first, turath.io otherwise, so annotations, the notebook and desktop tabs work unchanged. The reader shows the printed ج/ص, «افتح في الشاملة», «عن الطبعة والمصدر», and «انسخ الإحالة» (book, author, edition, ج/ص).
  - **Search:** the Dart normalizer equals the Python one (shared fixture test): tashkeel, tatweel and Quranic marks dropped; أإآٱ→ا, ى→ي, ة→ه, ؤ→و, ئ→ي. Words are ANDed; «…» or "…" is a phrase; a chip turns on word-beginning (prefix) search. Results are bm25-ranked with the match highlighted in a snippet cut from the raw text. `OfflineBooksScreen` searches all books at once; the per-book search screen uses the pack when the book is on the device.
  - **Excerpts upgraded, not duplicated:** under each Madarij (68/71) and Zad vol. 1 (61/65) excerpt section, «اقرأ هذا الموضع في الكتاب كاملًا» opens the full book at the section's page. Unmatched sections show nothing; no guessed anchors.
  - **Flavors:** `full` bundles the packs; `lite` strips `assets/books/packs` (`LITE_STRIP`/`STRIP_DIRS`) and shows the pack card. Same Dart code.
  - **Lightweight gate:** (1) nothing at startup; (2) a pack is unpacked on the first open/search of that book (Isolate, streaming gunzip; «جاري تجهيز الكتب لأول مرة…»); (3) 19.6 MB gz in `full` only, ~82 MB unpacked on disk after use; (4) RAM: one page + one result list, DB handles cached; (5) gunzip in an Isolate, search is SQLite; (6) no app DB change, pack DBs read-only, queries LIMITed; (7) loaded on screen open; (8) released with the screen, files stay on disk until the pack is deleted from «التنزيلات والمساحة»; (9) Home untouched; (10) lite downloads only from a screen the user opened, through the pack sheet.
  - **Not yet:** filters by category/author/century and "near" search wait for more books (D2 continues with the OpenITI importer).

### D3: التشجيرات inside the library (1–2 weeks)
- Every tree node (Zad, Taharah, Usul al-Tafsir, …) links to the exact passages, and a passage shows which tree nodes cite it.
- Build your own tree from highlights; export the tree as an image or PDF.
- **Done when:** clicking a Taharah ruling opens the passage in Zad and al-Rawd, side by side.

- **First slice built 2026-12-14** (Ismail: «Start»). The «done when» is met for all six Zad trees.
  - **Book trees:** `BookTree.fromToc` (`lib/services/books/book_tree.dart`) turns a pack's `toc` into a `TashjeerTree` (root = book, volume nodes only when level-0 headings outnumber volumes, headings nested by level, locator «ج X ص Y»). It opens in the existing `TashjeerScreen`; a leaf opens the reader at its page, a branch shows «اقرأ في الكتاب». Big trunks show one level (`TashjeerView.levelsFor`, cap 160). Entry points: «شجرة الكتاب» on each offline book card and in the reader's ⋮ menu (focus on the part holding the current page). No new tree engine.
  - **Page → tree links:** `tool/knowledge/build_page_links.py` builds `assets/knowledge_trees/page_links.json` (158 KB; 1,169 pages, 2,199 links) from the shipped trees, with `--check` and a pytest. The reader shows «مذكورة في التشجيرات» chips above the page; a chip opens the mushajjar at that node or the fiqh tree at that chapter/ruling.
  - **Zad rulings → pages:** `build_zad_tree.py --pages-only` (run on GitHub Actions, `zad-pages.yml`, since turath.io is out of reach here) finds each ruling's page in Zad al-Mustaqni' (`page`) and in al-Rawd (`rawd_page`) and each chapter's `zad_page`; text unchanged. 353/353 rulings have a Zad page; every ruling with a sharh has a Rawd page; pages rise in book order (test). The ruling sheet's «جنبًا إلى جنب» opens `ParallelReadersScreen`: Zad and al-Rawd at those pages, side by side on wide screens, stacked on phones, with a draggable divider.
  - **Lightweight gate:** nothing at startup; trees built from the pack when their screen opens and dropped when it closes; page_links.json parsed once on the first reader page and cached; no new DB tables; Home untouched; full and lite identical (lite downloads the packs as before).
  - **Not yet:** the curated `BOOK_MAPS.md` trees (Madarij's منازل, Zad's subjects, al-Bidaya's eras) need that file from the PC; build-your-own tree from highlights; export as image or PDF.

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

## Content Ismail added on 2026-12-11/12: all of it goes into the app

On 2026-12-11 Ismail said «قم بادخال ما خططنا له اليوم ضمن تشكيلة البناء». On 2026-12-12 he widened it: «اضف في التطبيق الذي سنبنيه كل ما حللناه اليوم من رقيه وكتب والخ الخ».

Everything below is now **app content**, each item in its own phase (see "Content phases" and `TODO.md` row و5). One phase at a time still applies. Nothing is copied into the repo before its phase starts, and nothing ships before Ismail approves it (`review_status: "approved"`).

**Three sessions work together** («تعاونو ثلاثتكم مع بعض»):
- **This app (desktop-d0 session):** consumes data. It does not author religious content.
- **«الوحدة الكونية»** (`D:\toba\cosmic-unity`, separate repo): produces generated, verbatim-tested JSON packs, each with a schema doc. A field change is requested from that session, which regenerates the pack. **Never hand-edit its JSON.**
- **The coordinator session:** owns the indexed books in `G:\Automation\content\books` and the EXPERT scholar file, and relays with Ismail.

### D2 content: three full books, already indexed

Downloaded with Ismail's OK on 2026-12-11, from al-Maktaba al-Shamela's epub export. Each page keeps its verbatim text **with tashkeel**, plus the printed volume and page.

| Key | Book | Shamela id | Edition | Pages | Words |
|---|---|---|---|---|---|
| `madarij` | مدارج السالكين (ابن القيم) | 8370 | دار الكتاب العربي، ت محمد المعتصم بالله البغدادي، ط3 1416هـ | 1,459 | 376,424 |
| `zad` | زاد المعاد في هدي خير العباد (ابن القيم) | 21713 | مؤسسة الرسالة، ت شعيب وعبد القادر الأرنؤوط | 2,628 | 563,676 |
| `bidaya` | البداية والنهاية (ابن كثير) | 4445 | دار هجر، ت عبد الله بن عبد المحسن التركي، 1417–1420هـ (20 ج) | 13,099 | 2,303,605 |

- **Data:** `G:\Automation\content\books\`: `epub/` (the three source files), `<key>.jsonl` (one page record per line: book, n, vol, page, headings, text, plain, has_ayah), `books.sqlite` (table `pages` + FTS5 `pages_fts` over the tashkeel-free text, about 108 MB).
- **Builder and search CLI:** `G:\Automation\lab\books\build_books.py` (`python -I build_books.py search madarij|zad|bidaya|all "كلمات"`). Its `plain()` normalizer and FTS5 table are the prototype for D2's search engine. D2 must still add the alef/yaa/taa-marbuta unification this plan asks for.
- **Gotcha: page ids.** For `madarij` and `zad`, the epub page number equals the Shamela page id, so `https://shamela.ws/book/<id>/<n>` is built directly. For `bidaya` the site's numbering is **offset** from the file's. Use `resolve_url(key, n, vol, page)`, which looks the page up online. Example: the obituary of Ibn al-Qayyim, ج18 ص523 = `https://shamela.ws/book/4445/12004`. D2's citation copy must store the printed ج/ص and never derive it from the Shamela id.
- **Provenance and licence (required before shipping):**
  - The authors' texts are classical and in the public domain.
  - The **editions** are modern critical editions (al-Arna'ut, al-Turki, al-Baghdadi). Their footnotes, tahqiq and page layout may carry the publishers' rights. Shamela redistributes them, but that does not make them free to bundle.
  - **In the app (D2):** each book is a content pack, built from `<key>.jsonl`. `full` bundles it and `lite` downloads it once (skill `content-packs`; the flavor parity test stays green). al-Bidaya alone is 2.3M words, so it is never in the core install.
  - **Text only.** The pack keeps the classical text, headings and printed ج/ص, and drops the editors' footnotes and takhrij (al-Arna'ut, al-Turki). Keeping any footnotes is Ismail's decision.
  - **No duplicates.** The app already has *excerpts* of both Ibn al-Qayyim books: `assets/fiqh_seerah/zad_almaad_vol1.json` (65 sections of vol. 1, read-tracking) and `assets/aqeedah/madarij_part1.json` → `madarij_sections` (`MadarijRepository`, advanced tier). The Turath reader also opens both online.
    - D2 **upgrades** these to the full books: the existing sections become anchors (section → printed page) in the full text.
    - Reading progress, notes and curriculum links (`curriculum_levels.dart`, `wird_templates.dart`) carry over.
    - Run the `معمارية` skill first. No second Zad table.
  - Each book gets a provenance line: «المصدر: المكتبة الشاملة، كتاب <id>؛ الطبعة: …؛ نزّل 2026-12-11».

### D3 content: the trees of the three books

`G:\Automation\content\books\BOOK_MAPS.md` maps each book as a tree of chapters with page ranges, built from the full text:
- **Madarij:** the Fatiha section (ج1 ص27–142), then the 100+ منازل of «إياك نعبد», each with its pages.
- **Zad:** its 5 volumes, by subject.
- **al-Bidaya:** its 20 volumes, from creation to the fitan.

These become the first library-native التشجيرات in D3. Each node links to its printed page in the book, which is the "tree node → exact passage" link D3 is about. Use the same `knowledge_concepts`/`knowledge_relations` engine the app's existing trees (Zad, Taharah, Usul al-Tafsir, the mushajjarat) already use. Do not build a new tree engine.

### Scholar-accuracy layer (phase C2; shown in D2's book pages)

**Source.** `G:\Automation\content\scholars\EXPERT_IBN_QAYYIM_IBN_KATHIR.md` is a sourced reference on both imams. It holds:
- the **31 printed works established as Ibn al-Qayyim's** (Bakr Abu Zayd, «التقريب لعلوم ابن القيم» ص18–23);
- **sayings spread in his name with no source** (four examples, each with its source);
- **a misattributed book:** «الفوائد المشوّق», which its editor gives to Ibn al-Naqib;
- **his death date, settled** as 13 Rajab 751 by his student Ibn Kathir (al-Bidaya 18/523);
- the teacher–student link between the two imams.

**In the app:**
- an **author card** for each imam;
- the **verified-works list**, each work linking to its library book where we have it;
- the **attribution warnings** below.

**How attribution shows:**
1. **Author record** (`authors`): name, death date, and `death_date_source` (book + ج/ص). Where reports differ, show the settled date with its source, plus a small «فيه خلاف» chip.
2. **Work attribution status** on each book: `established` / `disputed` / `misattributed`.
   - A non-established book shows a calm amber banner above its title page, one sentence plus the source: «نسبة هذا الكتاب إلى … لا تثبت: رجّح محققه أنه لابن النقيب».
   - The banner never pops up and never blocks the text.
3. **Citation guard:** «انسخ الاقتباس» on a `misattributed` book cites the probable author, not the famous one.
4. **Unsourced-saying check.** Reuse «ميزان الكلام»'s deterministic matcher: a pasted «قال ابن القيم: …» is searched in his books (FTS5).
   - Found: show the passage with its ج/ص.
   - Not found: «لم نجده في كتبه المتاحة».
   - On the known-unsourced list: «منتشر بلا أصل», with its source.
   - No AI verdict, and no "fake" stamp on a saying merely not found.
5. **Data:** a small sourced JSON per scholar, a few KB. Ask the coordinator or «الوحدة الكونية» to export it with a schema. The app does not re-research it.

## Content phases (after D3, one at a time, plan only)

Every pack below is generated by «الوحدة الكونية», read only through its schema doc, and shown only when `review_status == "approved"`. All are `pending_ismail` today.

**Fixed rules for all of them:**
- the TTS and the generated voice never recite Quran;
- an ayah is shown from the mushaf text by its `(surah, ayah)` id only;
- every quote keeps its book, ج/ص and link.

### C1: Study chapters (الرقية، الصلاة)

**Packs:** `docs/packs/ruqya.json` and `docs/packs/salah.json`, schema `docs/PACKS_SCHEMA.md`, commit `ceb96ab`.
- Ruqya: 44 verbatim quotes from Zad, Madarij and Ibn Kathir, each tested against its page (`docs/RUQYA.md`, `5c141e5`).
- **Ruqya from the Sahihayn** `docs/packs/ruqya_sahihayn.json` (`f1163b9`): 39 hadiths in 12 sections. Here `quote.hadith` is an object `{book, number}` (not a string) and `scholar` holds the book title.
- **Ruqya from the scholars** `docs/packs/ruqya_ulama.json` (`27f8da7`): Ibn Baz and Ibn Uthaymeen fatwa quotes, with al-Albani gradings as `grading: {by, grade, book, number}`. A top-level `differences` list `{topic, views: [quote ids], summary}` must be shown wherever the scholars differ: the views side by side, never one silently chosen.
- **Optional `takhrij`** on any quote in chapter packs and tafakkur cards (`97be0e9`): a list of `{book, number, cite, url}` locating a hadith in Bukhari or Muslim, with a sunnah.com link, plus an optional `takhrij_note` for wording differences. Show it under the quote. The parser must accept quotes with and without it.
- All of these are `pending_ismail`: the app shows only `approved` items.

**In the app:** one chapter screen, sections → quotes, each quote with source, ج/ص and link.
- When D2 has the book, the link opens the D2 library page; before that, it opens Shamela.
- Salah quotes carry `masala_id`, which links into the existing `zad_salah` knowledge tree (ش7). The chapter and the tree point at each other.

**Done when:**
- both chapters render from the packs with no hand-edits;
- an unapproved pack is hidden;
- every link opens its page.

### C2: Scholar cards and attribution layer

As described above.

**Done when:**
- both author cards and the 31-work list show;
- «الفوائد المشوّق» carries its banner;
- the unsourced-saying check works on the four known sayings.

### C3: More Ibn al-Qayyim and Ibn Kathir books (OpenITI)

**Source:** `D:\toba\cosmic-unity\sources\ibn_qayyim\`:
- مدارج السالكين
- مفتاح دار السعادة
- الفوائد
- بدائع الفوائد
- التبيان في أقسام القرآن
- التفسير القيم
- أسرار الصلاة / الصلاة

Ibn Kathir's tafsir is also available (the app already has it as a tafsir edition: reuse it, don't duplicate).

**Licence:** OpenITI, CC BY-NC-SA. Credit OpenITI on each book and in «عن المصادر», and the app stays free and ad-free (decision 2).

**Import:** through D2's OpenITI mARkdown importer, as content packs. Ask «الوحدة الكونية» for an export if page cites need cleaning; do not re-extract.

**Madarij overlap:** where Madarij exists both from Shamela (D2) and from OpenITI, keep **one** book. Prefer the printed-page edition and record both provenances.

### T1: «تفكّر» (science × Quran, after D3)

**Pack:** `docs/tafakkur_cards.json`, schema `docs/TAFAKKUR_CARDS_SCHEMA.md`, latest commit `7087af0`.

**The cards** (11 as of `94e2ea6`, which added `hikmat-tahrim-maharim`, ayah 4:23, 36 quotes in all; ids are read from the pack, never hard-coded):
- `hdd-kitab-amal`
- `dna`
- `rna`
- `chr-amshaj`
- `chr-shabah`
- `chr-dhakar-untha`
- `chr-ubur`
- `chr-nucleus-order`
- `binary-azwaj`
- `entanglement`
- `hikmat-tahrim-maharim`
- **No numeric-pattern (numerical i'jaz) content, ever** (Ismail, 2026-12-12). Counting stays a study tool only.

**Fields:** id, title, science (with evidence badge), ayat, link_type («تشبيه للتفكّر» or «إعجاز», the latter only where the scholars say so), ayah_link_valid, reflection, guard, practical_lesson, scholars (verbatim Ibn Kathir / Ibn al-Qayyim with ج/ص in `cite`; Ibn al-Qayyim URLs point to the book only), review_status.

**Hard rules (Ismail):**
- Show only `approved` cards. Never show the pack's `dropped` list.
- String theory and water memory are **out completely**, not even as refuted claims.
- `rna`, `chr-ubur`, `chr-nucleus-order` have `ayah_link_valid=false`. They show with **no ayah**, and no mushaf entry point.
- Quantum entanglement is framed as humility only.
- **No numerical patterns** in this phase. They wait for a random-text control that is not built yet, and must then show their control verdict.

**Chromosomes study chapter:** `docs/packs/chromosomes.json` (from `docs/CHROMOSOMES.md`, `cc48adb`). It has 15 sourced science facts and 20 verbatim scholar anchors (Ibn al-Qayyim's Tibyan, Ibn Kathir). It renders with C1's chapter screen.

**UI:**
1. Tap an ayah in the mushaf. If an approved card links it, a small «تفكّر» chip appears on the Ayah Knowledge Surface (a quick card plus «للمزيد», per the Quick-Card rule).
2. A theory page links to its ayat, the tafsir pages, the library books (D2/C3) and the tree nodes (D3).
3. All links key on the canonical `(surah, ayah, wordIndex)` spine.

**Done when:**
- approved cards appear on their ayat, and unapproved or dropped ones never do;
- invalid-link cards have no ayah;
- the parity test is green.

## Order relative to TODO.md

`TODO.md` stays the source of truth. Order: D0 ✅ → D1 → D2 → D3 → C1 → C2 → C3 → T1 → D4 → D5 → W1, each with Ismail's go-ahead. D0 is small enough to slot in after the current phase; D2 onwards is the start of the roadmap's "مكتبة النصوص الإسلامية" pillar (`QURAN_COMPANION_ROADMAP.md` §4.9), which hasn't started yet, so it needs Ismail's explicit go-ahead and its own `TODO.md` phase.
