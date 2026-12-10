status: reviewed, round 1 (promise package v3, `licenses.md` rule 3: the reviewer neither approves nor rejects; five findings for the person, F1 and F2 first: the words "a part that it does not name" and a statement with no subject each have two readings, and under one of them a README that says "License: GPL-2.0" or "The Java programs are under the GPL" no longer skips the program; F4 on the jar, F5 on what no check tests; the pin's table of the summary confirmed on the tree; round 2: all five closed, `docs/reviews/promise-v3-r2.md`)

# Promise package v3, round 1: the reviewer's reading

**Round 2** (2026-10-06, at `2ed0385e`): the reviewer's quick check, `docs/reviews/promise-v3-r2.md`, finds F1 to F5 closed by the text of round 2.

**Reviewer**, 2026-10-06, on branch `M4-T8c` at `5dba2593` (from `main` at `0fb159eb`), as the promise-package section of `agents/reviewer.md` and the M4-T8c section of `plan/M4-tasks.md` say. The reviewer neither approves nor rejects; the person decides. No fixture is filed and `make gate` was not run (the brief: no gate step reads this file but the promise check, which fails on exactly `licenses.md` as the acceptance says). Not read: `docs/reviews/promise-v3-second.md`, nor any other review of this package.

Read: `git diff main...HEAD -- docs/promise/` (one file, `licenses.md`: the opening line, rule 3's lead sentence, two paragraphs under its list) and the file in full; `docs/notes/promise-v3-summary.md`, including the revision of 2026-10-05 about 19:00 (the person's "Block it", section 7 point 1); decision "M4-T8c"; the M4-T8c and M4-T8d sections of `plan/M4-tasks.md`; `docs/licenses.md` section 4 and `docs/notes/adapter-svcomp.md` (M4-T8b's finding and data); the adapter's rule-3 code as it stands (`frontend/adapter`: `Licensing`, `Mentions`, `AdapterTest`); the v1 reviews where they settled rule 3's places (N5 in `promise-v1-r2.md`: `COPYRIGHT` and `NOTICE`; N8 in `promise-v1-r3.md`: files below a jar's `META-INF/`); PLAN §9.3, §11.6 and §11.8; SV-Benchmarks at the pin (`build/upstream/sv-benchmarks`, commit `4722a2ae`).

Probes: sixteen stand-in checkouts, one README statement each, run through the adapter on this branch, which applies v1 (`build/review-probes/promise-v3/run.sh`, git-ignored; the script is in the appendix). They give v1's verdict on each scenario; v3's is a reading of the words, since no tool applies v3 until M4-T8d.

## 1. The property

A program is copied, or a library evaluated, only if every license that a README, `COPYRIGHT` or `NOTICE` file on the way from the root down to it states *for those files* is one that a covering license file states; headers and package metadata still may not name any other license. And v3 takes everything v1 takes, plus exactly the programs whose only bar under v1 was such a file's statement about a part of the tree it does not name (naming no directory that holds the files, and not the jar) or about a named part that does not hold them.

## 2. The diff against the brief

- **One file changes,** `licenses.md`, in the three places the summary names. The allowlist, rules 1, 2, 4, 5, 6, sections 3 and 4 are untouched; no other promise file references rule 3; no `assumes` word is involved. The lock's hash for `licenses.md` is the hash of `main`'s file, so "which v2 left unchanged" is true, and `make check-promise` fails on exactly this file.
- **The opening line** is true before and after the approval, in v2's form; it replaces the sentence the v2 second opinion found stale.
- **The person's answer (b)** is in paragraph 1 in the three cases named ("by name or path", "a directory that holds them", "the whole upstream tree or project", with "this project is licensed under X" kept as a contradiction), and **"Block it"** is in paragraph 2: the phrase "where it names no directory that holds the files and not the jar" and the third sentence. The root README's sentence still passes, and "some of the programs in this directory" at the root, in `java/` or in the set's README contradicts (probes S6, S7, S17).
- **v3 takes everything v1 takes.** A README that passed v1 names only licenses the covering files state; paragraph 1 makes a README contradict only for *such a license* (one no covering file states), and paragraph 2's last sentence asks about such a license too. So no program v1 takes becomes a contradiction or unclear under v3. The claim holds.
- **The summary's section 4** holds on the pin, checked mechanically: `jpf-regression` has 104 `.yml` tasks and 104 `.java` files, every one names Apache and none names GPL, BSD, MIT, EPL, MPL or public domain; the README, `COPYRIGHT` and `NOTICE` files at the root, in `java/` and in the three sets are exactly the five of the summary's table (a sixth, `java/juliet-java/README.md`, is in a set the pin does not read); no `pom.xml`, Gradle or manifest file is on any path; the root README names a license on three lines only (its SPDX tag, "different licenses", "such as Apache 2.0 or GPL"). The adapter under v1 skips the root README's sentence alone (probe S1: unclear on "licenses", and two contradictions, Apache-2.0 and GPL, against an MIT stand-in file).

## 3. Findings

### F1. "A part that it does not name" is undefined, and the two readings give opposite verdicts on the sentence the rule is for

**Where.** Rule 3, paragraph 2, sentences 1 and 4: "A statement about a part of the tree (or of the jar) that it does not name, where it names no directory that holds the files and not the jar (…), states no license for these files and does not contradict." … "Where a README, `COPYRIGHT` or `NOTICE` file names a license that no covering license file states, and it cannot be told whether it states it for these files, the code is unclear."

**What is undefined.** Paragraph 1 says what naming the *files* is ("by name or path") and what naming a *directory* is (a path, or "these programs" / "this directory"). Nothing says what it is to name a *part*. Two readings:
- *Reading A (by path):* a part is named when a path or file name identifies it, as in paragraph 1's bullets. Then "The programs taken from JBMC are under the GPL", "The Java programs are under the GPL" and "The NASA programs are under the GPL" are all statements about a part the text does not name, naming no directory: sentence 1 applies, they state no license for these files, and they do not contradict. Sentence 4 is never reached for them.
- *Reading B (by any description):* a part is named when anything identifies it (an origin, a language, a contributor, a property), and only a share ("most", "some", "several") leaves it unnamed. Then those three statements name a part, whether it holds the files cannot be told, and sentence 4 makes the code unclear.

The summary reads B (section 3, "the fourth keeps the rule mechanical …: a statement such as 'the programs taken from JBMC are under the GPL' names a part by its origin"; section 5, item 6). The text supports A at least as well: it says "name or path" for files and "names a directory" for directories, and gives no third way. Two correct implementations of M4-T8d give different verdicts on the same README, and the one under A copies the program.

**Scenarios** (stand-in trees, MIT covering file in the set, the program `A/Main.java` in it; v1's verdict is the adapter's on this branch):
- S2, root README "The Java programs are under the GPL." The files are under `java/`; the sentence means them by every ordinary reading and names no path. v1: `LICENSE_CONTRADICTION`. v3 under A: taken under MIT. Under B: unclear, skipped.
- S3, root README "The programs taken from NASA are under the GPL." The jpf set *is* taken from NASA (its `README.txt` says so). v1: contradiction. v3 under A: taken. Under B: unclear.
- An M7 jar: `META-INF/LICENSE` is MIT, `org/foo/*.class` are shaded from another project, and `META-INF/NOTICE` says "This product bundles foo 1.2, which is available under the GPL" (the usual wording of a shaded jar's notice). Rule 1 covers every class file with the MIT text; rule 2 matches. v1's rule 3 skipped the jar on the `NOTICE` (that reading is what closed N8 in `promise-v1-r3.md`: "a shaded jar with a `NOTICE` that names the second license: rule 3 skips it"). Under v3 reading A the sentence names no path and not the jar, so it does not contradict and the jar is evaluated with GPL classes in it. Under B it is unclear and the jar is skipped, as before.

**What closes it.** One sentence that says what naming a part is, in the direction the summary already reads: a statement names a part when it identifies it by anything but its share of the whole (a path or file name, an origin, a language, a contributor, a property, a project it bundles); a statement that identifies the part only by its share ("most of the programs", "some programs", "several") is about a part it does not name. And an order among the sentences of paragraph 2, so that a statement that sentence 1 covers is never also sentence 4's (the root README's "most of the programs" is one whose membership "cannot be told" too, and only an "otherwise" keeps it in sentence 1). With that, S2 and S3 and the shaded `NOTICE` are unclear, "most of the programs" still passes, and the adapter has one reading to follow.

### F2. A statement with no subject, or whose subject is any word but "these programs" and "this directory", has no case in the text, and the commonest form of a README's license line is one

**Where.** Rule 3, paragraph 1, the parenthetical "('these programs' or 'this directory' in a file names the directory the file is in)"; paragraph 2, sentence 1.

**What is missing.** A README states its directory's license most often with no subject at all: a line "License: GPL-2.0", a "## License" heading over the name, a badge, or "Licensed under the GPL". Or with a subject that is the surroundings in other words: "Everything here", "This software", "The code", "This benchmark set". Paragraph 1's three cases read "the files by name or path", "a directory that holds them" (two phrases named for it) and "the whole tree or project" (one phrase). None of them, as worded, holds a subjectless line. Paragraph 2, sentence 1 then offers a case that does: a statement that names no files, no directory and not the jar, which "states no license for these files and does not contradict". Sentence 4 offers the other: it cannot be told, unclear. The text does not say which, and under the first the code is taken.

**Scenarios** (same stand-in layout, the statement in the set's own `README.txt` or `README.md` unless said):
- S4: "Adapted Symbolic JPF benchmarks. License: GPL-2.0". v1: `LICENSE_CONTRADICTION`. v3: no case of paragraph 1 names it; sentence 1 lets it pass or sentence 4 skips it.
- S5: a shields.io badge "License: GPL v3" linking to gnu.org, and "## License / GPL-3.0". v1: unclear on the badge's URL, and a contradiction on the name. v3: as S4.
- S13: "Everything here is under the GPL." S16: "This software is licensed under the GPL." v1: contradiction. v3: "here" and "this software" are neither of the two phrases of paragraph 1; under a literal reading they name no directory, and the statement passes.
- The same four lines in the root README: by ordinary reading the whole tree's license (paragraph 1's third case, which the text ties to the words "this project"), by the words a statement naming nothing.

The summary's section 6 says what "still fails" includes "a README … that states another license for the files, for a directory that holds them, or for the whole tree or project". A subjectless line is every maintainer's way of doing exactly that, and the text's cases are phrased for sentences with a subject.

**What closes it.** A sentence in paragraph 1: a statement that names no subject, or whose subject is the file's own surroundings in other words ("here", "this software", "the code", "this repository", a badge, a heading), gives the license as the license of the directory the file is in, which at the root is the whole tree. And "for example" before the two phrases, or a list that is said to be open. Then S4, S5, S13 and S16 contradict, as under v1, and M4-T8d's test list (`plan/M4-tasks.md`, cases 1 to 9) gains the case, which it lacks today.

### F3. The pin's own README is the one input the text was written on, and it passes under both readings of F1 and F2; nothing else on the pin exercises the new words

Not a gap in the text but a limit of its check: the summary's section 4 and decision item 4 rest on five files, of which one names a license other than a covering file's, in one sentence, of the exact form ("Most of the programs …") that sentence 1 quotes. So the pin confirms sentence 1 and nothing of sentences 2 to 4, nor paragraph 1's three cases, nor the subjectless form. The stand-in trees of M4-T8d's test list are the only place those words will be read by a tool, and that list has no subjectless statement (F2) and names "taken from JBMC" (case 7) without saying why it differs from "most of the programs" (F1). The person should know that the approval rests on the readings in F1 and F2 being made explicit, or on the builder choosing the narrow one unasked.

### F4. In a jar, "these files" in a notice below `META-INF/` names a directory of texts, so a shaded project's own notice stops contradicting

**Where.** Rule 3, paragraph 1: "('these programs' or 'this directory' in a file names the directory the file is in)" and "a directory that holds them, directly or in a directory below it"; paragraph 2, sentence 2: "Neither does a statement about a part that it names and that does not hold them."

**What is wrong.** v1 round 3 (N8) put "anywhere below `META-INF/`" into rule 3's places for one reason: a jar that shades another project keeps that project's `NOTICE` or `LICENSE` under `META-INF/licenses/<dep>/` or `META-INF/license/`. A bundled project's `NOTICE` speaks of itself: "This software is …", "These files are distributed under the GPL". Under v3 the parenthetical reads "these files" in `META-INF/licenses/foo/NOTICE` as naming `META-INF/licenses/foo/`, a directory that holds no class file; sentence 2 then says the statement does not contradict. The class files it is about are at `org/foo/`.

**Scenario.** `lib.jar`: `META-INF/LICENSE` (MIT), `com/lib/*.class`, `org/foo/*.class` (shaded), `META-INF/licenses/foo/NOTICE`: "foo. Copyright (C) X. These files are licensed under the GNU General Public License v2." No `LICENSE` beside the classes and none for foo under `META-INF/` (the shading kept the notice only). Rule 1: the MIT file covers every class file. Rule 2: MIT matches. Rule 3 under v1: the `NOTICE` names the GPL, the jar is skipped. Under v3: "these files" names `META-INF/licenses/foo/`, which holds no class file; the statement is about a named part that does not hold them; the jar is evaluated and `org/foo/` goes into the M7 runs under MIT. The same holds for "this directory", and for a bundled `README` in the same place.

**What closes it.** For the jar: a README, `COPYRIGHT` or `NOTICE` file below `META-INF/` (and at the jar's root) speaks of the jar, so "these files", "this software" or no subject there gives the license as the jar's, and contradicts unless a covering file states it. This is the direction the person took for an unnamed part ("… or the jar" in sentence 3); it needs saying for a named one too. M7 is the only user of the jar reading, so this does not block M4, but the words bind the jar from the approval on.

### F5. What no check of PLAN §9 can test: the whole of the new reading lives in an untrusted module with no review step, and a looser adapter stays green

**Where.** `licenses.md` rule 2's "The rule is applied mechanically: by the adapter of M4-T8"; section 3, "The check"; `plan/M4-tasks.md`, M4-T8d (untrusted, builder, no review in the table) and its "Narrower, never looser".

**What cannot be tested.** The gate's check of section 3 reads each copied directory's license file and `SOURCE.md`'s identifier; it never reads a README. PLAN §11.6's rule for copying a public program ("its license is on the allowlist; anything unclear is skipped") is checked the same way. So "a README contradicts only where …" is enforced by `frontend/adapter` alone, and "never looser than the words" is a property of that code that no fixture, no golden and no planted-bug catalog states. An adapter that takes reading A of F1, or lets a subjectless line pass (F2), copies a GPL program whose `SOURCE.md` says `MIT`, the gate's license check passes on it, M4-F2's test writer compiles it, and nothing turns red. The one mechanical acceptance of M4-T8d, the pin's table, exercises one sentence (F3). Under v1 the same was true, but v1's reading was "names anything else, skip", which the builder's tests pin in one line; v3's reading is a classification of sentences, which is where an untrusted module can drift.

**What closes it.** Not words in `licenses.md`. Either a reviewer step on M4-T8d, over stand-in trees for every case of the summary's section 5 and of F1, F2 and F4 (the reviewer's set `tests/fixtures/review/M4-T8d/` would run the adapter on them in the gate, as the M3-T6 set runs the CLI on scratch roots), or the sentence in M4-F2's reviewer step that it reads the adapter's skipped list and the READMEs of the pin against the words. The person decides whether the promise is worth that slot; the text should at least say in section 3 that no check of the gate reads a README, so that a reader of the promise knows where the reading is enforced.

### Observations, not findings

- **Rule 4 and a README choice.** Rule 4 reads a choice (`A OR B`) stated "in one of the places of rule 3". Under v3 a README's "Most of the programs may be used under MIT OR ISC" states no license for these files (rule 3) and still reads as a choice for them (rule 4), so `SOURCE.md` records `MIT` where `MIT AND ISC` is what the covering files say. Rule 2 requires every covering file to be listed, so a README choice never admits an unlisted license (probe S11: a GPL covering file is skipped by rule 2 before rule 3 or 4 is read). Worth one clause in rule 4: a choice in a README counts only where rule 3 would read a statement of a license there, for these files.
- **An SPDX tag in a README's own header** (S10: `SPDX-License-Identifier: CC-BY-4.0`, the REUSE convention that SV-Benchmarks follows; at the pin the tag is `Apache-2.0`). Under REUSE the tag states the license of the file that holds it, so under v3 it is a statement about a named file that is not copied (sentence 2: no contradiction), and under v1 a contradiction (the adapter: `names CC-BY-4.0`). Neither takes unlisted code, since a copied file's own tag is read in its header. The text could say which it means; the adapter may stay narrow.
- **"By name or path."** A bare file name in a README ("Every `Main.java` is under the GPL", S15) names every file so named below; that is the safe side and needs no change. A relative path in a README below the root ("`regression/` is under the GPL" in `java/README.md`, S14) is resolved against that README's directory or not at all; sentence 4 catches a tool that cannot tell.
- **"Where it names no directory that holds the files and not the jar"** reads as two conditions joined oddly; "names neither a directory that holds the files nor the jar" says it.
- **Case 3 of the summary's section 5** quietly covers a README that names a license *and* says where licenses are stated ("specified either via a file `LICENSE*.txt` … or via a comment in the program header"). The text does not use that sentence, and should not: a tool cannot read a delegation; it is reassurance for the person only.

## 4. What I tried that did not break it

- **The three forms of "Block it":** "some of the programs in this directory" in the root README (S6), in the set's README ("some of these programs", S17), and "some of the programs in `java/`" at the root (S7). Each names a directory that holds the files, sentence 3 makes it a statement about that directory, and the program is skipped. Paragraph 1 reads "this directory" at the root as the root, so S6 skips the whole tree, as the summary says.
- **A named part that does not hold the files** ("the programs in `c/`", S8): sentence 2, taken; right, since `c/` is another set. **"This project is licensed under the GPL"** (S9): paragraph 1's third case, skipped.
- **Headers and metadata:** the first sentence of paragraph 1 keeps them as under v1, and the adapter's tests for a GPL header beside a clean README still describe v3. A `pom.xml` on the path that names the GPL still skips.
- **Rule 2 before rule 3:** a GPL license file that covers the program skips it before any README is read (S11), under v1 and v3 alike; the summary's section 5, case 1, holds.
- **The cost the person accepted** (section 5, case 5: the only GPL mark is "most of the programs …"): I found no sentence of the text that narrows it further than the answer, and no reading under which the pin's 104 programs fail.
- **An `assumes` word, a standing condition, the lock:** none touched; the diff is `licenses.md` alone.

## Appendix: the probes

`build/review-probes/promise-v3/run.sh [<repo root>]` builds the trees under `build/review-probes/promise-v3/trees/<case>/` (a `java/jpf-regression/` with the MIT text as `LICENSE`, one task `A/Main.java` with its `.yml`, and the README under test) and runs `bin/achates adapt --upstream <tree> --no-pin-check --set jpf-regression --all-reasons` on each. Results on this branch (v1's reading), 22 s:

| Case | Statement (file) | v1 (run) | v3 (reading) |
|---|---|---|---|
| S1 | the pin's "License" section, verbatim (root) | unclear ("licenses"); contradiction Apache-2.0, GPL | taken (sentence 1) |
| S2 | "The Java programs are under the GPL." (root) | contradiction | A: taken; B: unclear (F1) |
| S3 | "The programs taken from NASA are under the GPL." (root) | contradiction | A: taken; B: unclear (F1) |
| S4 | "License: GPL-2.0" (set) | contradiction | taken or unclear (F2) |
| S5 | badge + "## License / GPL-3.0" (set) | unclear (URL); contradiction | taken or unclear (F2) |
| S6 | "Some of the programs in this directory are under the GPL." (root) | contradiction | contradiction (sentence 3) |
| S7 | "Some of the programs in `java/` are under the GPL." (root) | contradiction | contradiction (sentence 3) |
| S8 | "The programs in `c/` are under the GPL." (root) | contradiction | taken (sentence 2) |
| S9 | "This project is licensed under the GPL." (root) | contradiction | contradiction (paragraph 1) |
| S10 | REUSE tag `CC-BY-4.0` in the README's header (root) | contradiction | taken or unclear (observation) |
| S11 | MIT and GPL files cover; "MIT OR GPL-2.0-only" (root) | unclear (rule 2) | unclear (rule 2) |
| S13 | "Everything here is under the GPL." (set) | contradiction | taken or unclear (F2) |
| S14 | "The programs in `regression/` are under the GPL." (`java/`) | contradiction | taken or unclear (observation) |
| S15 | "Every `Main.java` is under the GPL." (root) | contradiction | contradiction (by name) |
| S16 | "This software is licensed under the GPL." (set) | contradiction | taken or unclear (F2) |
| S17 | Apache file; "most …" (root) and "Some of these programs …" (set) | unclear; contradiction twice | contradiction (sentence 3, the set's) |

The jar scenarios of F1 and F4 have no run: the adapter reads trees, and the jar reading is M7's.
