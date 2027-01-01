---
name: hadith-isnad-research
description: >-
  Load before adding, checking or showing any hadith in TalibAlIlmApp with its
  chain (isnad): finding a hadith in the six books, drawing its narrator
  chain(s) as a graph, collecting all its routes (turuq), comparing the
  wordings of the routes, quoting what the scholars said about a difference,
  narrator cards (teachers, students, verdicts), grading, or checking a famous
  saying people attribute to the Prophet ﷺ. Also load for any isnad graph,
  "most-narrating companion" numbers, rijal screen or hadith-verification
  feature. Pairs with the `hadith-verifier` agent and
  `tool/hadith/validate_isnad.py`.
---

# Hadith with its isnad — «نجمع ولا نحكم»

## Where this method comes from

Ismail sent the video «عملت أضخم شبكة لأسانيد الكتب الستة بالذكاء الاصطناعي»
(AI With Abuabdullah, 2026-12-28, youtu.be/D7cZBCfJo7M) and asked for a skill
that brings its method into Talib al-Ilm. The video shows an experimental
site built with Claude that:

1. puts every chain of the six books into one graph, the Prophet ﷺ in the
   middle, the companions around him, then the narrators, about 7,000 names,
   and counts who narrates most and who has the most teachers and students;
2. gives every narrator a page: teachers, students, and what the scholars
   said about him, each with its source;
3. for one hadith (the night-prayer hadith of ʿĀʾisha in Ṣaḥīḥ Muslim) shows
   the chain, the grade, **all its routes in the six books** as a graph, and
   a **comparison of the wordings** (Mālik's route puts the lying down before
   the two rakʿas of Fajr, az-Zuhrī's other students put it after), with
   Qāḍī ʿIyāḍ (via an-Nawawī's sharḥ), Ibn Ḥajar and others quoted with
   book, volume and page;
4. checks famous sayings («اطلبوا العلم ولو بالصين» → found only in the books
   of fabricated and weak hadith, with Ibn Ḥibbān, Ibn al-Jawzī and
   ash-Shawkānī quoted), and finds «إنما الأعمال بالنيات» in the six books;
5. has a list of well-known weak and fabricated hadith, 32 terms of
   muṣṭalaḥ explained simply, and a quiz.

Its three lessons matter more than its screens:

- **The AI gathers and arranges; it never grades.** Judging a hadith is the
  scholars' work. Every grade and every comment is a quote with its source.
- **Online isnad programs have mistakes.** The author compared one with the
  printed book and found a narrator's name wrong. The edition's page is the
  truth, not a website or a dataset.
- **Not found in our data does not mean it does not exist.** Say «not in our
  sources yet», never «no such hadith».

The author himself warns that his site was not reviewed by a hadith
specialist and has errors. Talib al-Ilm keeps its own stricter rules (below),
so we take the method, not his data.

## The Talib rules this skill never bends

- Hadith text, chains and scholars' words are **verbatim from the edition on
  Turath** (book id + page), proven by a tool, never typed from memory or
  paraphrased (`docs/PROJECT_CONTEXT.md` §6).
- **Grade**: in al-Bukhārī or Muslim → accepted as printed there. Anywhere
  else → al-Albānī's verdict as printed (`tool/ruqya/turath_check.py`
  `albani_grade`, the «[حكم الألباني]» line in الجامع الصغير وزيادته, Turath
  21659) or another named scholar's verdict quoted with book and page. No
  grade found → the hadith stays out.
- **Weak, very weak and fabricated items never enter teaching content.** A
  "check a saying" feature that shows a warning label is a separate product
  decision for Ismail; do not build it without his word.
- Quran verses inside a hadith are shown as text; the app's reader does not
  recite them aloud.
- Windows is the main target and every change ships on Android in the same
  PR; UI text through `basicText()` in 13 languages; data over ~200 KB is a
  content pack (`content-packs` skill); answer the `lightweight-feature-rules`
  gate first.

## The workflow, one hadith at a time

1. **Find it in the six books.** Use the editions in
   `tool/ruqya/build_ruqya.py` `COLLECTIONS` (numbering as printed there) and
   `turath_check.find_hadith(book, number, anchor)`. An-Nasāʾī is not in that
   table yet: find its Turath edition id with `tool/ruqya/probe.py` and add it
   there before first use, with the edition named.
2. **Cut the chain from the page.** Take the isnad exactly as printed
   («حدثنا يحيى بن يحيى قال قرأت على مالك عن ابن شهاب عن عروة عن عائشة»),
   split it at the transmission words (حدثنا، أخبرنا، عن، قال، سمعت، قرأت
   على), and keep the transmission word on each link: it matters for the
   scholars (تحديث vs عنعنة).
3. **Give every narrator one id.** The same man is written many ways (ابن
   شهاب = الزهري = محمد بن مسلم). Never merge two names on a guess: merge only
   when a rijal book (a Turath page) says they are one, and record that page.
   Two different men with one name stay two ids.
4. **Collect all the routes.** Search each of the six books for the hadith's
   anchor words; every hit is a route with its own ref and chain. The routes
   together form the hadith's graph (compiler → … → companion → the
   Prophet ﷺ). Counts such as "most-narrating companion" come only from our
   own proven graph, never from the video or another site.
5. **Narrator card.** Teachers and students are computed from the graph
   edges. What the scholars said about him is a quote from a rijal book
   (e.g. تقريب التهذيب) with its Turath page. No quote → the card shows the
   name and the routes only, with no verdict.
6. **Compare the wordings.** For each route, list which parts of the text it
   has (the number of rakʿas, the witr, the lying down, waiting for the
   muʾadhdhin…) and in what order. Show the difference as facts from the
   texts. Explanations of the difference are **only** quotes: an-Nawawī's
   شرح صحيح مسلم (Turath 1711) and Ibn Ḥajar's فتح الباري (Turath 1673) via
   `turath_check.sharh_quote`, or another named book and page. Remember the
   principle the video quotes from the books of muṣṭalaḥ: a narrator leaving
   a part out does not deny it (the narrator may shorten, the compiler may
   cut the hadith across chapters) — but quote that too, don't assert it.
7. **Grade** as in the rules above. The grade line names the grader, his
   words, the book and the page.
8. **Write the record** in the format of `RECORD_FORMAT.md` (next to this
   file), then run:
   ```bash
   python tool/hadith/validate_isnad.py path/to/records.json     # shape, links, grades
   python tool/hadith/validate_isnad.py path/to/records.json --stats
   python -m pytest tool/tests -q
   ```
   When the records ship as an app asset, add a `hadith` family to
   `tool/check_citations.py` so every quote is re-proven on its Turath page,
   the way `ruqya` is. Cloud sessions can't reach turath.io: build in a
   GitHub Actions workflow like `ruqya-build.yml`, or on the Lenovo.

## Checking a famous saying

When someone asks "is this a hadith?":

1. Search the six books first (step 4). Found → give the refs and the grade
   as above.
2. Not found → search the books that collect weak and fabricated hadith
   (الموضوعات لابن الجوزي، الفوائد المجموعة للشوكاني، المقاصد الحسنة
   للسخاوي…, each by its Turath id) and quote exactly what each says, with
   page. «Read the author's full verdict»: some entries have a sound origin
   in other words.
3. Found nowhere → «not in our sources yet; ask a scholar». Never «it does
   not exist».

The answer goes to the person asking; it does not become app content.

## The `hadith-verifier` agent

`.claude/agents/hadith-verifier.md` runs this workflow on its own for one
hadith or one saying and returns an evidence report with a verdict: INCLUDE,
LEAVE OUT, or NEEDS A SCHOLAR. Use it before any hadith is added to an asset,
and on every hadith a PR adds.

## Red flags

- A grade with no grader, or a grade the AI "concluded".
- A chain, a narrator's name or a wording taken from a website, an online
  isnad program or a dataset instead of the edition's page.
- Two narrator names merged because they "look the same".
- "This hadith does not exist."
- A weak or fabricated text stored as content, even with a label.
- Numbers (narrations per companion, total narrators) copied from the video.
