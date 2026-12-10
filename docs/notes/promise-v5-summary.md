# Promise package v5: layout only — what changes, sentence by sentence

For the person, before approving v5 (M7-P1; decision "M6-P1, the person's approval", item 8; decision "M7-P1, the v5 draft"). Written by the architect on branch `M7-P1`, 2026-10-24, from v4 as commit `90d0a0fc1` (`Merge M7-plan`) holds it, which is the text that `docs/promise/APPROVED.lock` hashes. **This is round 2's draft**: round 1's two reviews (`docs/reviews/promise-v5.md`, `docs/reviews/promise-v5-second.md`) rejected round 1's, and section 10 gives each finding and what the repair did (decision "M7-P1, round 2"). The two reviews read it next, each checking "the same meaning" against v4 alone. v4 stays the promise on `main` until you approve v5 with `make approve-promise`; `make check-promise` fails on this branch until then, as it did on v4's draft branch.

## 1. How to read

- v5 moves text; it changes no claim. Every sentence of v4 is in v5 once, in the same file or in the new one, except the sentences that section 5 lists, each with its reason, and one wording, M6-G4's R1 (section 6a). Section 6 lists every reference that the move rewrote, old and new. `docs/notes/promise-v5-sentences.py` computes both lists from the two texts (section 7 says how), and `docs/notes/promise-v5-build.py` rebuilds the five v5 files from v4, so a reviewer can check the move by machine and read only the new text: the page (section 3) and the new file's first twelve lines (section 4).
- The one new text with content is **the page** at the top of `soundness.md`. It restates; the sections govern. Section 3 gives each of its sentences' source.
- Nothing in `assumptions.md` sections 1 to 4 and 6, `same-behavior.md` sections 1 to 4, `licenses.md` or `proof-templates.md` changes but the version line and the references that section 6 lists. The last two files keep their v4 hashes.

## 2. The layout in one paragraph

`soundness.md` opens with the promise in a page (39 lines): the claim, what it is about, the conditions, "agree", no bound, the borrowed footprint, what it does not cover, calls, what it rests on, what tests it, a counterexample, and a map of the sections. Its sections 1 to 8 follow as in v4, with two of them moved out: section 7 (the evidence) and 6.3 (the tools of the evidence) are now `evidence-assumptions.md` sections 1 and 2, and each leaves a one-line forward under its old number. The paragraph of section 1 that described the tool's own check of its JVM image (the M6-P1-f1 text) is `evidence-assumptions.md` section 5; the condition it enforces (the document was written on the pinned JDK) stays in section 1. `assumptions.md` section 5 (how the tests meet the words) is `evidence-assumptions.md` section 3, and `same-behavior.md` section 5 (how the tests compare) is its section 4; both leave forwards. The new file is under the lock like every `docs/promise/*.md`: `scripts/check-promise.sh` reads the glob, so `make approve-promise` hashes it with the rest, and the lock gains a line.

**Why forwards, and why the readings stay in `soundness.md`.** Live documents outside the package cite promise sections by number and are outside the architect's paths: PLAN §13 cites `soundness.md` 6.4; `docs/ir-spec.md`, `docs/ownership.md`, `docs/fixture-format.md`, `docs/value-format.md`, `RUNBOOK.md`, `scripts/gate.sh`, `mutation/catalog.toml`, `tests/fixtures/CATALOG.md`, two fixtures and the review sets' `README.md`/`run.sh` files cite `soundness.md` 1, 2, 3.1, 5, 6, 6.1, 6.4 and 7 and `assumptions.md` sections 1 to 6 (measured on `90d0a0fc1`: `grep -rn` over `*.md *.sh *.kt *.java *.lean *.toml`, the package, notes, reviews, decisions, `STATUS.md` and `plan/` excluded). So every section number that v4 had still names the same text or a forward to it, and the readings (sections 3 and 5) stay where they are cited. A layout that made `soundness.md` the page alone would have moved sections 3, 5 and 6 and broken those citations; it is the alternative, if you prefer it, at the cost of a PLAN edit and spec edits by their owners.

## 3. The page: each sentence's source

| Page paragraph | Source in v4 (verbatim unless marked) |
|---|---|
| The claim | `soundness.md` 2, PLAN §13's quote, without the quote marks |
| What it is about | `soundness.md` 1: the first sentence of each of the four bullets; "the document is one that `achates extract` wrote running on the pinned JDK" from the tool bullet; "does not change as the subset grows" from the fourth |
| The conditions | `soundness.md` 3.1's displayed reading, verbatim; (round 2) "A is the words that the manifest lists … and, part of every A without being listed, the three standing conditions … and, from M6, the condition of section 5, item 2 …, for a method whose IR document a run of Achates with that library on its class path wrote": `assumptions.md` 3's "part of every A without being listed" and its run-conditions paragraph's sentence on `soundness.md` 5, item 2, verbatim in its qualifier; the nine words are `assumptions.md` 2's headings; the three standing conditions are `assumptions.md` 3's numbered names; "A holds more than PLAN's list says" (3.1) and "in two places less" counts 3.1's two *wider* bullets (condensed); "A `bound` narrows nothing" (3.1) |
| Agree | `soundness.md` 3.3's closing paragraph, verbatim; "After a throw, nothing is promised about the arguments" is 3.3 bullet 2's *post-state unspecified* |
| No bound | `soundness.md` 2, *No bound*, verbatim; "A model built in the fuel form is outside the claim" is 3.4 *Fuel is outside the claim* with section 4's wording |
| Borrowed whole | `soundness.md` 2, the paragraph's first two sentences and its first sub-bullet, joined |
| What it does not cover | `soundness.md` 4's bullets, each shortened to its head (condensed); (round 2) "time, and memory" restored from the effects bullet; the bullets the list leaves out (a class that fails to initialize, a manifest from another document, an edited package, the template, the fuel form) are governed by the page's rule, below |
| Calls | `soundness.md` 5: the *Callees* lead, the definition of an external ((round 2) "a model in `AchatesExec` of a method of the pinned Kotlin standard library", v4's words), item 1's last sentence and item 2's heading |
| What it rests on | `soundness.md` 6: "The claim is not a theorem…" (the intro), "the trusted base (section 6)" ((round 2) the section, not PLAN's list alone, is the base), PLAN §13's *Trusted* line with 6.1's `kotlin-metadata-jvm` under the Kotlin metadata reader ((round 2) "This file names the third") and 6.4's three on-the-path items, and the definition of *trusted* |
| What tests it | `evidence-assumptions.md` 1's table rows named, its *What no run exercises*, section 2's heading, sections 3 and 4's headings; "No test confirms a divergence" (v4 `soundness.md` 7) |
| A counterexample | `soundness.md` 8: the definition and *What it is*, joined; *What never follows*, with "a person's approval" for "that approval" |
| The sections | new, a map |

Three sentences of the page are its own: "This page restates the claim and its conditions in short, from sections 1 to 8 and the files they name, which hold the full reading. It adds nothing to them. Where it and they differ, in what it says or in what it leaves out, they govern." (round 2: the rule covers a page sentence that says otherwise and an exclusion the page leaves out, not only fewer words; round 1's "where it says less" did not.) They say what the page is; they claim nothing about a method.

## 4. The new file's own text

`evidence-assumptions.md` lines 1 to 12: the version line (round 2: it names the one wording, M6-G4's R1, section 6a), a list of its five sections (round 2: section 3's line reads "how the tests meet the words, and the controlled launch of the evidence's JVMs", v4's heading; round 1's "meets the words of A by construction" said more than section 3 says of the run conditions), and one paragraph: terms and "satisfies A" and "agree" are the other files'; the claim and what it rests on are `soundness.md`'s; where a word of A or a standing condition reads with this file, `assumptions.md` names the place in this file (*The controlled launch* and the evidence's options, and the two checks of the evidence's JVM image, all in section 3 of this file; round 2 says whose section 3); and the file is in the package, so a change to it needs your approval. Section 5's two-sentence lead says which condition of `soundness.md` 1 the moved check serves. Everything else in the file is v4's text.

## 5. Sentences removed (v4 only), each with its reason

v4 sentences 1293, v5 sentences 1370, unchanged 1233; reference-only rewrites (paired): 37 (round 2's counts; round 1: 1368, 1236, 36). Of the v4-only sentences the check lists, these are removed, not moved:
- the three **Version 4** lines, their "Until then v2 … is the promise" sentences and their lineage sentences ("v2: M4-T16a … v1: M3-T9a/M3-T9b, revised by …"): replaced by the **Version 5** lines. The lineage names no case and carries no claim; it is below, in section 8, and in `git log` of each file;
- `soundness.md`'s intro list "This file says what Achates promises about a model it writes (PLAN §13): …" (seven lines): a table of contents, replaced by the page's map;
- "Section 7 says what supports the bullet instead." (3.4): replaced by "`evidence-assumptions.md` section 1 says what supports the bullet instead." (a reference rewrite the check could not pair, as the sentence's first word changed).

The other v4-only sentences the check lists are reference rewrites that it could not pair by its rule, each in section 6: the *A document written on another JVM* sentence of `soundness.md` 1, *Behaviour* and *A reply or a line that the runner takes* of `assumptions.md`, *The monitor* of `same-behavior.md` 5, and (round 2) the "first two bullets" sentence of `soundness.md` 7's divergence paragraph; and the one wording, the row for checks 3 and 4 (section 6a).

**The sweep for sentences that name no case and carry no claim** (decision item 8) was made on `soundness.md` whole: beyond the lineage and the intro list it found none that it would remove without a judgement (every remaining sentence states a condition, a reading, a fact of the build or a place). It was **not** made on the bodies of `assumptions.md` (sections 1 to 4 and 6, 84 KB) and `same-behavior.md`, which this layout step does not read whole; if you want that sweep, it is a round of its own on the same branch, with each removal listed as here.

## 6. Every reference the move rewrote

| Where (v5) | Count | Old | New |
|---|---|---|---|
| `evidence-assumptions.md` 1 (was `soundness.md` 7) | 1 | `(`assumptions.md` section 5, but for the routes` | `(section 3, but for the routes` |
| `evidence-assumptions.md` 1 (was `soundness.md` 7) | 1 | `still deferred: `assumptions.md` section 5)` | `still deferred: section 3)` |
| `evidence-assumptions.md` 1 (was `soundness.md` 7) | 1 | `out of the inputs (`assumptions.md` section 5)` | `out of the inputs (section 3)` |
| `evidence-assumptions.md` 1 (was `soundness.md` 7) | 1 | `(`same-behavior.md` section 5)` | `(section 4)` |
| `evidence-assumptions.md` 1 (was `soundness.md` 7) | 1 | `(section 6.3)` | `(section 2)` |
| `evidence-assumptions.md` 1 (was `soundness.md` 7) | 1 | `during it (section 2)` | `during it (`soundness.md` section 2)` |
| `evidence-assumptions.md` 1 (was `soundness.md` 7) | 2 | `(section 3.4)` | `(`soundness.md` 3.4)` |
| `evidence-assumptions.md` 1 (was `soundness.md` 7), round 2 | 1 | `and the first two bullets say how.` | `and the first two bullets of the claim (`soundness.md` section 2) say how.` |
| `evidence-assumptions.md` 2 (was `soundness.md` 6.3) | 1 | `that they write (section 7).` | `that they write (section 1).` |
| `evidence-assumptions.md` 3 (was `assumptions.md` 5) | 1 | `(section 3, standing condition 2` | `(`assumptions.md` section 3, standing condition 2` |
| `evidence-assumptions.md` 3 (was `assumptions.md` 5) | 1 | `*Nothing outside the JVMS*, section 3;` | `*Nothing outside the JVMS*, `assumptions.md` section 3;` |
| `evidence-assumptions.md` 3 (was `assumptions.md` 5) | 1 | `(`soundness.md` sections 6.3 and 1)` | `(section 2; `soundness.md` section 1)` |
| `evidence-assumptions.md` 3 (was `assumptions.md` 5) | 2 | `(section 1` | `(`assumptions.md` section 1` |
| `evidence-assumptions.md` 3 (was `assumptions.md` 5) | 2 | ``soundness.md` section 7` | `section 1` |
| `evidence-assumptions.md` 3 (was `assumptions.md` 5) | 1 | ``soundness.md` section 6.3` | `section 2` |
| `evidence-assumptions.md` 4 (was `same-behavior.md` 5) | 1 | `entry conditions (`assumptions.md` section 5)` | `entry conditions (section 3)` |
| `evidence-assumptions.md` 4 (was `same-behavior.md` 5) | 1 | `are equal (3.1, items 1 and 2)` | `are equal (`same-behavior.md` 3.1, items 1 and 2)` |
| `evidence-assumptions.md` 4 (was `same-behavior.md` 5) | 1 | `checks items 3 and 4 of 3.1 on` | `checks items 3 and 4 of `same-behavior.md` 3.1 on` |
| `evidence-assumptions.md` 4 (was `same-behavior.md` 5) | 1 | `the divergence clause (3.3)` | `the divergence clause (`same-behavior.md` 3.3)` |
| `evidence-assumptions.md` 4 (was `same-behavior.md` 5) | 1 | `not on a run (`soundness.md` section 7)` | `not on a run (section 1)` |
| `evidence-assumptions.md` 5 (was in `soundness.md` 1) | 1 | `the two checks of the image that `assumptions.md` section 5 states for the evidence's JVMs` | `the two checks of the image that section 3 states for the evidence's JVMs` |
| `evidence-assumptions.md` 5 (was in `soundness.md` 1) | 1 | `by a route that `assumptions.md` section 5 leaves to the system` | `by a route that section 3 leaves to the system` |
| `soundness.md` 1 | 1 | `by a build of Achates from before that check,` | `by a build of Achates from before the tool's own check (section 5 above, `evidence-assumptions.md`),` |
| `soundness.md` | 1 | `It rests on the trusted base (section 6), and the evidence (section 7) tests it.` | `It rests on the trusted base (section 6), and the evidence (`evidence-assumptions.md` section 1) tests it.` |
| `soundness.md` | 2 | `(section 6.3)` | `(`evidence-assumptions.md` section 2)` |
| `soundness.md` | 1 | `which is never a pass (`same-behavior.md` section 5). Section 7 says what supports the bullet instead.` | `which is never a pass (`evidence-assumptions.md` section 4). `evidence-assumptions.md` section 1 says what supports the bullet instead.` |
| `soundness.md` | 1 | `never a pass (`assumptions.md` section 5).` | `never a pass (`evidence-assumptions.md` section 3).` |
| `soundness.md` | 1 | `no test confirms a divergence (section 7);` | `no test confirms a divergence (`evidence-assumptions.md` section 1);` |
| `assumptions.md` | 1 | `so no class is erroneous at its entry (section 5).` | `so no class is erroneous at its entry (`evidence-assumptions.md` section 3).` |
| `assumptions.md` | 1 | `section 5, *The controlled launch*` | ``evidence-assumptions.md` section 3, *The controlled launch*` |
| `assumptions.md` | 1 | `as the tests establish them (section 5)` | `as the tests establish them (`evidence-assumptions.md` section 3)` |
| `assumptions.md` | 2 | `(`same-behavior.md` section 5)` | `(`evidence-assumptions.md` section 4)` |
| `assumptions.md` | 1 | `the options that section 5 names, below)` | `the options that `evidence-assumptions.md` section 3 names)` |
| `assumptions.md` | 1 | `the options that section 5 lists as those of` | `the options that `evidence-assumptions.md` section 3 lists as those of` |
| `assumptions.md` | 1 | `another value than section 5's` | `another value than `evidence-assumptions.md` section 3's` |
| `assumptions.md` | 1 | `(section 5: the directory` | `(`evidence-assumptions.md` section 3: the directory` |
| `assumptions.md` | 1 | `the tests run the pinned JDK only (`soundness.md` section 7)` | `the tests run the pinned JDK only (`evidence-assumptions.md` section 1)` |
| `assumptions.md` 3, standing condition 1, round 2 (the reviewer's O1) | 1 | `and section 5, item 2 ask for the bytes themselves` | `and `soundness.md` section 5, item 2 ask for the bytes themselves` |
| `assumptions.md` 3, standing condition 1, round 2 (O1) | 1 | `and section 5, item 2's condition` | `and `soundness.md` section 5, item 2's condition` |
| `same-behavior.md` | 1 | `Those are outcomes of a test (section 5), not` | `Those are outcomes of a test (`evidence-assumptions.md` section 4), not` |

And the five forwards, one line each under the old heading: `soundness.md` 7 and 6.3, `assumptions.md` 5, `same-behavior.md` 5; the tool's check in `soundness.md` 1 is replaced by "The tool's own check of that image is `evidence-assumptions.md` section 5." The two O1 rows cite a section that v4 cited without its file name (v4's `assumptions.md` has no section 5, item 2 either); v5's forward under `assumptions.md` 5 would have sent the citation to `evidence-assumptions.md` 3, so the file name is written.

### 6a. The one wording change (M6-G4's R1), round 2

| Where (v5) | Old (v4 `soundness.md` 7, the row for checks 3 and 4, *When it runs*) | New |
|---|---|---|
| `evidence-assumptions.md` 1 | `On every differential run and every fixture (from M3)` | `On every differential run and every verdict fixture with class files, whose verdict is about code that the JVM runs (from M3)` |

Why: `plan/M6-tasks.md`, "Carried from M6-G4's R1", and `plan/M7-tasks.md`, "M7-P1" ("M6-G4's R1 wording kept"). Verdict evidence backs a verdict about code that the JVM runs (PLAN §9.4); a document fixture (M6-G4) and a stop fixture (M6-G3) carry no verdict evidence and are outside the claim, so v4's "every fixture" named the verdict fixtures with class files (the M6-G4 note, section 3, reading (a), answered (a) by the person's standing answers, `8f20f80f`, decision "M6-G4-r1"). The wording says what the sentence named; no fixture's evidence changes, and no row of the table moves. The version line of `evidence-assumptions.md` and the forward under `soundness.md` 7 name it as the one change beside references. Round 1's draft had left the cell as v4's (both reviews' finding).

## 7. How the reviews check it

1. `python3 -I docs/notes/promise-v5-build.py` from the repository root rewrites the five files from v4 (`90d0a0fc1`); `git status` then shows no change: the draft is exactly v4 plus the moves and substitutions the script names, each asserted by count.
2. `python3 -I docs/notes/promise-v5-sentences.py` writes `build/m7p1-sentences.md`: the sentences of v4 not in v5, the sentences of v5 not in v4, and the pairs that differ only in a reference. The two lists are sections 3 to 5 of this note and nothing else.
3. The readings: the page against the sections it cites (section 3's table); the new file's twelve lines (section 4); each forward resolves; each rewritten reference (section 6) names the text the old one named.
4. M6-G4's R1 wording is kept (round 2): `evidence-assumptions.md` 1's third row reads "On every differential run and every verdict fixture with class files, whose verdict is about code that the JVM runs (from M3)" (section 6a), and the version line and the forward under `soundness.md` 7 name it.

## 8. Lineage (moved here from the version lines)

v4: M6-P1 (architect, 2026-10-13), closed hierarchies and the models of the Kotlin standard library, decision "M6-P1"; approved by the person on 2026-10-15 (`2bc50bf2`); `docs/notes/promise-v4-summary.md`. v3: M4-T8c (`licenses.md` only). v2: M4-T16a (architect, 2026-10-05), leaf classes, decision "M4-leaf", approved 2026-10-05 (`docs/notes/promise-v2-summary.md`). v1: M3-T9a/M3-T9b, revised by M3-T9c after the two reviews, by M3-T9d after their second round, by M3-T9e after their third, and (`soundness.md`) by M3-T9f for PLAN §13 as the person's governance change (`946b110`) wrote it (architect, 2026-10-03); approved 2026-10-04.

## 9. The reviews and the approval

- Round 1: the draft of `c5d9c8544`. The reviewer wrote `docs/reviews/promise-v5.md` (rejected: F1 to F5, O1 to O5); the second opinion, a separate session that did not read it, wrote `docs/reviews/promise-v5-second.md` (rejected: F1, F2). A round's repairs are `-r<k>` files, as v4's.
- Round 2: this draft (section 10). The reviewer writes `docs/reviews/promise-v5-r2.md`, the second opinion `docs/reviews/promise-v5-second-r2.md`, each against v4 alone.
- When both approve: "Needs a human" in `STATUS.md` names the command, `make approve-promise` on the host, which writes the hashes of all six files into `docs/promise/APPROVED.lock`. The merge gate runs after it.

## 10. Round 1's findings, and what round 2 did

Both reviews read against v4 alone; they agree (the reviewer's F1 is the second opinion's F2, the reviewer's F2 the second opinion's F1); nothing goes to the person as a disagreement. Every repair is v4's words or v4's meaning; nothing is claimed that v4 does not claim. The build script (`docs/notes/promise-v5-build.py`) carries each as a counted substitution marked "round 2", and still rebuilds the six files from v4 byte for byte.

| Finding | What round 1 said | What round 2 does | Where |
|---|---|---|---|
| Reviewer F1 = second opinion F2 (M6-G4's R1 wording absent) | the moved row still read "every fixture" | the cell reads "every verdict fixture with class files, whose verdict is about code that the JVM runs"; the version line and the forward under `soundness.md` 7 name it as the one wording change | section 6a |
| Reviewer F2 = second opinion F1 (the page's A) | "A is what the manifest lists: its words and the three standing conditions" made the standing conditions listed and left out `soundness.md` 5, item 2's condition | "A is the words that the manifest lists (…), and, part of every A without being listed, the three standing conditions (…) and, from M6, the condition of section 5, item 2 on the classes of the pinned Kotlin standard library's packages, for a method whose IR document a run of Achates with that library on its class path wrote": `assumptions.md` 3's two sentences, the qualifier verbatim | the page, *The conditions* |
| Reviewer F3 (the page's rule covered "says less" only) | "where it says less, they govern" | "It adds nothing to them. Where it and they differ, in what it says or in what it leaves out, they govern."; "in `AchatesExec`" restored in *Calls*; "time, and memory" restored in *What it does not cover* (the other bullets the list leaves out are governed by the rule) | the page's first paragraph, *Calls*, *What it does not cover* |
| Reviewer F4 (`kotlin-metadata-jvm` absent from the page's base) | the apposition "the trusted base, PLAN §13's list:" made PLAN's list the whole base, without 6.1's third library | "the trusted base (section 6): PLAN §13's list, …, the Kotlin metadata reader, with the pinned `kotlin-metadata-jvm` under it (6.1), and the emitter; …" | the page, *What it rests on* |
| Reviewer F5 (the contents line said "meets the words of A by construction") | a new sentence that section 3 contradicts for the run conditions | "how the tests meet the words, and the controlled launch of the evidence's JVMs (section 3)": v4's heading | `evidence-assumptions.md`, the contents |
| Reviewer O1 | two citations of "section 5, item 2" in `assumptions.md` 3 without the file name, which v5's forward would misdirect | "`soundness.md` section 5, item 2" in both | section 6, the two O1 rows |
| Reviewer O5 | "section 3" twice without the file | "in this file … all in section 3 of this file" | `evidence-assumptions.md`, the paragraph after the contents |
| Second opinion's observation (the divergence argument's "first two bullets") | the bullets' owner unnamed after the move | "the first two bullets of the claim (`soundness.md` section 2)" | section 6, the round 2 row |
| Reviewer O2 (PLAN §11.7's "five files") | — | the person's: it is under "Needs a human" with the approval | `STATUS.md` |
| Reviewer O3 (`scripts/gate.sh`'s `GRADLE_LEFT_OUT` names five promise texts) | — | a builder's, after the approval; it errs safe (a change to the sixth file reruns T0's tests). Recorded in decision "M7-P1, round 2" | — |
| Reviewer O4 (the sweep over the bodies of `assumptions.md` and `same-behavior.md`) | — | unchanged: for the person, section 5 | — |
