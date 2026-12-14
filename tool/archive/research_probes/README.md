# Research probes (archived 2026-12-14)

One-shot scripts that queried the Turath API while the akhlaq sources were researched.
Their results are already saved as raw JSON under `docs/akhlaq/adab_book/_raw` and
`docs/akhlaq/alrifq/_raw`, and nothing in the app or the builders runs them.

Kept here, unchanged, so the research can be repeated: run one from the repo root
(`python tool/archive/research_probes/akhlaq_turath_probe.py`); each writes to the
same `docs/akhlaq/.../_raw` folder as before.

New builders should use `tool/lib` (Turath client with cache and backoff, Arabic
matching) instead of copying these scripts.
