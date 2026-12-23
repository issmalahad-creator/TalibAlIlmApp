# Brief for writing how-to video scripts (days 8–244)

You write ready-to-record scripts for daily 50–70 s how-to videos of the Talib Al-Ilm app
(Flutter, Windows first, Android follows). Python on a Windows PC clicks through the app and
records a 540×960 portrait window in Arabic (right-to-left); a narrator voice reads the
narration. Captions in Arabic, English, Amharic.

## Inputs (read-only)
- /mnt/project-files/talib-howto/syllabus.json — one entry per day: screen, how_to_reach, steps (with exact UI labels), teaches, windows_vs_android, code_refs.
- /mnt/project-files/talib-howto/SYLLABUS.md — same, plus recording notes at the top.
- /mnt/project-files/talib-howto/FIX_PLAN.md — known bugs by code (e.g. RDR-P1, HFZ-P8) with severity.
- /mnt/project-files/talib-howto/scripts/src/days.py — the FORMAT EXAMPLE: days 1–7 already written. Copy its schema, tone, step style. Read days 4, 5 and 7 fully before writing.
- /mnt/project-files/talib-howto/scripts/src/pr_ui_changes.txt — open draft PRs #14–#26: what they change on screen (Arabic labels added/removed). Where a PR changes a screen your day shows, script what the app shows WITH the PR (these are about to merge) and add a line to changes_from_syllabus naming the PR. A bug a PR fixes: keep it in bugs as "… — fixed in draft PR #N".
- /home/claude/talibalilmapp — the app's code (master e3abad9). CHECK every label you click or name against the code (grep the Arabic string, or the key in lib/l10n / basic_translations.dart). If the syllabus label is wrong, use the code's and note it in changes_from_syllabus. Do NOT edit this repo or run git commands that change it.

## Output
Write ONE Python file: /mnt/project-files/talib-howto/scripts/src/days_pNN.py (NN given in your task). It must define:
    DAYS = []   # then DAYS.append({...}) per day, in day order
Save the file after every 2–3 days (append as you go) so nothing is lost. Run
    python3 /mnt/project-files/talib-howto/scripts/src/check_part.py /mnt/project-files/talib-howto/scripts/src/days_pNN.py
and fix every problem it reports before you finish.

## Schema per day (same as days.py, plus record_on and optional skip)
- day, code (from syllabus), title {ar, en, am}; ar/en from the syllabus (fix only if the code shows a different label).
- duration_s: 50–70. narration ends exactly at duration_s.
- record_on: "windows" (default), "android" (needs phone: compass/AR qibla, GPS, real notifications/alarms firing, pinch-zoom, swipe-only gestures), or "both". If android, still write the full script but steps describe phone taps (find by text/fraction), and prep says "Record on the Android phone, not the Lenovo".
- skip: only for days given as skipped in your task. A skipped day is {"day","code","title","skip": "reason", and the other keys empty: duration_s 0, record_on "", hook {}, sources [], prep [], narration [], captions [], steps [], bugs [], windows_vs_android "", changes_from_syllabus [], code_refs ""}.
- hook {ar, en, am}: one line, the first narration segment's idea. About the feature, not a sermon.
- sources: list of strings. REQUIRED for every Quran ayah, hadith, dhikr or ruling the narration or captions quote. Quran: surah name and number:ayah, exact Uthmani text copied from the app's own data in the repo (assets) where possible. Hadith: only ones the app itself shows with a source (cite the repo file) or that week 1 already uses (Muslim 2699). Never invent or paraphrase a hadith, never state a fiqh ruling. When unsure, don't quote — describe the feature instead. Content the app displays on screen (e.g. an adhkar card) can be shown and named without reading it out.
- prep: list — starting state, data to seed, settings, what to reset afterwards.
- narration: list of (start_s, end_s, arabic, english). 6–9 segments, contiguous from 0. Arabic is Modern Standard, friendly, second person, ≤ 2.6 words/second (checker enforces). Name buttons with «» exactly as on screen. Last segment: one line pointing to tomorrow's video (next day's title) — except the last day of a part may close the part.
- captions: one (ar, en, am) per narration segment — short (≤ ~10 words), Amharic is your best translation.
- steps: list of dict(t, screen, control, action, find, wait_s, note?, value?). Actions: launch, wait, wait_for, hover, click, type (value=text), scroll (value={"direction","clicks"}), key (value="Ctrl+G" etc.), long_press (value=seconds held), right_click, drag. find = {"by": kind, "value": ...}; kinds: text (visible label, contains), name (tooltip / accessible name, add "fallback_offset_from_top_right_px": [x,y]), focused, fraction [x,y], fraction_in_drawer, offset_from_top_right_px / top_left / top_center / bottom_left / bottom_right / bottom_center. Prefer text finds with exact on-screen labels. Steps start at the screen given in prep; t = seconds into narration, rising; keep step times inside their narration segment. 8–16 steps. App-bar back button: name «رجوع», fallback [-28, 28]. Side menu: grid button name «كل الأقسام», fallback [-28, 24]; the drawer search box (type a section name, click the result) is the standard way to open a section.
- bugs: list of "CODE (Severity): one line" from FIX_PLAN.md that touch this screen, or [].
- windows_vs_android: one line, or "Same on both."
- changes_from_syllabus: list of what you changed after checking code/PRs, or [].
- code_refs: files (and functions) you checked.

## Rules
- Masajidna «مساجدنا» is on hold: never show or mention it (other than skipped days).
- Keep text in your own words; no links, no phone numbers.
- Don't message anyone, don't push, don't touch git, don't call any mcp__hearthbot__ tool.
- Be efficient: read the code you need for labels, not the whole repo.
- When done, reply with: file path, days written, days marked android, checker result, and any day you could not verify against the code (and why).

## Resuming (Dec 23)
Your file already exists with some days. Do NOT rewrite them: read the file to see the last day written and its style, then APPEND the following days with DAYS.append({...}) in day order. App fixes are being worked on now: if a day's screen is likely to change (a screen named in an open PR or in FIX_PLAN's High/Medium items), add a line to changes_from_syllabus starting "Friday check:" with what to re-check.
The clone at /home/claude/talibalilmapp is now master f337aeb: PRs #15–#20, #23, #24 and #26 are merged into it, so check those screens against the code directly. Only #14 and #25 (memorization, book reader voice) are still open draft PRs; pr_ui_changes.txt still describes them.
