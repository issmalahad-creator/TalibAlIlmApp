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

## Seeds already prepared (added 2026-12-11, when Ismail said "start D0")

Ismail asked that the work planned on 2026-12-11 be folded into this build plan («قم بادخال ما خططنا له اليوم ضمن تشكيلة البناء»). None of it is in the app yet. Each item below names the phase that will use it. **Nothing here is copied into the repo before its phase starts.**

### D2 seed: three full books, already indexed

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
  - Posture until D2 decides: **local study use only**. They are not bundled in `full`, not published as a content pack, and not put on the web companion.
  - At D2, either use the OpenITI version of the same book (CC BY-NC-SA, credited), or keep the Shamela edition as a user-side import (decision 4's local-only importer).
  - Each book gets a provenance line: «المصدر: المكتبة الشاملة، كتاب <id>؛ الطبعة: …؛ نزّل 2026-12-11».

### D3 seed: the trees of the three books

`G:\Automation\content\books\BOOK_MAPS.md` maps each book as a tree of chapters with page ranges, built from the full text:
- **Madarij:** the Fatiha section (ج1 ص27–142), then the 100+ منازل of «إياك نعبد», each with its pages.
- **Zad:** its 5 volumes, by subject.
- **al-Bidaya:** its 20 volumes, from creation to the fitan.

These become the first library-native التشجيرات in D3. Each node links to its printed page in the book, which is the "tree node → exact passage" link D3 is about. Use the same `knowledge_concepts`/`knowledge_relations` engine the app's existing trees (Zad, Taharah, Usul al-Tafsir, the mushajjarat) already use. Do not build a new tree engine.

### Scholar-accuracy layer (new; shown in D2, data from D3 on)

`G:\Automation\content\scholars\EXPERT_IBN_QAYYIM_IBN_KATHIR.md` is a sourced reference on both imams:
- the **31 printed works whose attribution to Ibn al-Qayyim is established** (Bakr Abu Zayd, «التقريب لعلوم ابن القيم» ص18–23);
- **sayings spread in his name with no source** (four examples, each with a la-tnshor source);
- **a book wrongly attributed to him:** «الفوائد المشوّق», which its editor gives to Ibn al-Naqib;
- **his death date settled** as 13 Rajab 751 by his student Ibn Kathir, al-Bidaya 18/523;
- the teacher–student link between the two imams.

**Proposal: how the library shows attribution** (to be built in D2, not before):
1. **Author record** (`authors` table): name, death date, and `death_date_source` (book + ج/ص). Where reports differ, show the settled date with its source, plus a small «فيه خلاف» chip that lists the other date.
2. **Work attribution status** on each book, one of: `established` (ثابت النسبة, with its source: Bakr Abu Zayd's list), `disputed` (مختلف في نسبته), `misattributed` (لا تصح نسبته). A `disputed` or `misattributed` book shows a calm amber banner above its title page, «نسبة هذا الكتاب إلى … لا تثبت: رجّح محققه أنه لابن النقيب»: one sentence plus the source, never a pop-up and never blocking the text.
3. **Citation guard:** «انسخ الاقتباس» on a `misattributed` book cites the real or probable author, not the famous one.
4. **"Unsourced saying" check:** reuse «ميزان الكلام»'s deterministic matcher. A pasted «قال ابن القيم: …» is searched in that author's books (FTS5). If it is found, show the passage with its ج/ص. If not, show «لم نجده في كتبه المتاحة» and, when it is on the known-unsourced list, «منتشر بلا أصل» with the source. No AI verdict, and no "fake" stamp on a saying merely not found.
5. Data lives in a small, sourced JSON per scholar (one content pack, a few KB), validated like the other sourced data (every claim has a URL or a book+page).

### Future content from the sibling project «الوحدة الكونية» (not copied yet)

`D:\toba\cosmic-unity` is a separate repo. **Do not edit it from here.**
- **The Ruqya chapter** (`docs/RUQYA.md`, commit `5c141e5`): 44 verbatim quotes from Zad, Madarij and Ibn Kathir, each tested against its page. Candidate for a D3 study tree («هدي النبي ﷺ في الرقية»): each node is a quote linked to its passage in the D2 library.
- **Ibn al-Qayyim and Ibn Kathir texts from OpenITI**, with page citations. Candidate library books for D2: same licence posture as other OpenITI texts (CC BY-NC-SA, credited).
- Both are brought in only when their phase starts, through the normal content-pack path, with provenance lines.

**Out of scope for this plan:** the social-video pipeline (`G:\Automation\lab\SYNC_LEARNING.md`). It is a separate system, and video making is paused by Ismail.

## Order relative to TODO.md

`TODO.md` stays the source of truth. D0 is small enough to slot in after the current phase; D2 onwards is the start of the roadmap's "مكتبة النصوص الإسلامية" pillar (`QURAN_COMPANION_ROADMAP.md` §4.9), which hasn't started yet, so it needs Ismail's explicit go-ahead and its own `TODO.md` phase.
