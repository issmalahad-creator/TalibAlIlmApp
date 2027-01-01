# Research tools (report only, nothing bundled in the app)

| Tool | Uses | What it tells you |
|---|---|---|
| `camel_search_audit.py` | CAMeL Tools (MIT) | Whether book search treats any letter or mark in the packs differently from CAMeL's standard Arabic normalizing, and which invisible characters split words. |
| `hadith_api_crosscheck.py` | fawazahmed0/hadith-api (Unlicense), CAMeL Tools | Which of the app's 40 Nawawi hadiths differ in wording from hadith-api's Arabic edition, and whether it has gradings. |

Setup once (only CAMeL's pure-Python utils are used, so its heavy extras such as torch are skipped):

```
pip install camel-tools --no-deps
pip install emoji six
```

Run from the repo root:

```
python tool/research/camel_search_audit.py --out build/camel_audit.md
python tool/research/hadith_api_crosscheck.py --out build/hadith_check.md
```

Both only read. The app's text, gradings and sources stay as they are (`LICENSED_CONTENT_SOURCES.md`); a difference in the report is something for a person to check against the printed book, not an automatic fix.

First results (2027-01-02, cloud): book search and CAMeL agree on every letter and mark in the three packs; the zero width joiner (U+200D, 11 times) splits a word in two. 40 of 42 hadiths match at 90% of words or more; hadiths 12 and 14 differ in wording and need a check by hand. hadith-api has no gradings for an-Nawawi's 40.
