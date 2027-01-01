# Hadith isnad record — data format

One JSON file holds a list of narrators and a list of hadith records. It maps
onto the knowledge-graph model of `docs/ISLAMIC_KNOWLEDGE_GRAPH_PLAN.md`:
narrators and hadith are nodes, each chain link is an edge, and every fact
carries a Turath source. `tool/hadith/validate_isnad.py` checks this shape.

```jsonc
{
  "version": 1,
  "narrators": [
    {
      "id": "prophet",                 // fixed id, the end of every chain
      "name": "رسول الله ﷺ"
    },
    {
      "id": "aisha",
      "name": "عائشة أم المؤمنين",
      "aliases": [],                   // other spellings, each proven below
      "alias_source": null,            // {book, page} of the rijal entry that says they are one man
      "verdicts": [                    // what scholars said, verbatim; may be empty
        {"by": "ابن حجر", "quote": "...", "book": 0, "page": 0, "work": "تقريب التهذيب"}
      ]
    }
  ],
  "hadith": [
    {
      "id": "h-0001",
      "status": "draft",               // draft | proven | reviewed
      "anchor": "...",                 // words that must occur in the text
      "routes": [
        {
          "collection": "muslim",      // key of COLLECTIONS in tool/ruqya/build_ruqya.py (+ nasai once added)
          "number": 0,                 // as printed in that edition
          "book": 0,                   // Turath book id of the edition
          "page": 0,                   // Turath page id where the number starts
          "isnad_text": "...",         // the chain exactly as printed
          "chain": [                   // compiler's teacher first, the Prophet ﷺ last
            {"narrator": "...", "via": "حدثنا"},
            {"narrator": "aisha", "via": "عن"},
            {"narrator": "prophet", "via": null}
          ],
          "matn": "...",               // the text exactly as printed
          "has": ["11 rakʿas", "witr", "lying down", "two light rakʿas"]  // parts this route mentions, in order
        }
      ],
      "comments": [                    // explanations of a difference: quotes only
        {"by": "النووي", "work": "شرح صحيح مسلم", "book": 1711, "page": 0, "quote": "..."}
      ],
      "grade": {
        "words": "صحيح",               // the grader's own word(s)
        "by": "مسلم",                  // "البخاري" / "مسلم" when the route is in the Sahihayn
        "work": "صحيح مسلم",
        "book": 1727,
        "page": 0
      }
    }
  ]
}
```

Rules the validator enforces:

- Every chain ends with `prophet`, and every narrator id in a chain exists.
- Every route has a known collection, a number, a Turath book and page, the
  printed isnad and matn.
- Every grade has `words`, `by`, `work`, `book`, `page`. Outside al-Bukhārī
  and Muslim the grader is a named scholar, never "AI", "model" or "Claude".
- A grade that is weak, very weak, fabricated, baseless or «لا يصح» fails:
  such a hadith stays out of content.
- Every comment and narrator verdict has a quote, a book and a page.
- A narrator with aliases has an `alias_source`.
- `status: "proven"` or `"reviewed"` needs every page to be a real page id
  (not 0). `draft` records may hold 0 while the work is in progress.

`--stats` prints, from the proven and reviewed records only: narrations per
companion (the last narrator before `prophet`), teachers and students per
narrator, and routes per collection.
