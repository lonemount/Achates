# Promise package v3, second opinion (M4-T8c, round 1)

This is the second-opinion step of M4-T8c (`plan/M4-tasks.md`). Role `promise-second-opinion` runs the reviewer prompt on opus (`agents/models.toml`). Written 2026-10-06 on branch `M4-T8c` at `ad32135b`. This step neither approves nor rejects: the person decides.

**Round 2 (M4-T8c, 2026-10-06): `docs/reviews/promise-v3-second-r2.md`.** A quick check of the revision `2ed0385e`. It asks only whether S1 to S6, O1 and O2 are closed by the text, and all eight are. S1 is closed more narrowly than proposed: case 1 holds only at the root. S6 is closed as routed: the `SOURCE.md` record, its check in the gate, and M4-T8d's reviewer step. No new findings, fixtures or gate, as the task asks. This file is the round-1 record and is unchanged below this note.

**Read:**
- `git diff main...HEAD -- docs/promise/`, and `docs/promise/licenses.md` in full. The draft includes the revision of 2026-10-05, about 19:00, made with the person's "Block it" (`8c3712ab`, the summary's section 7, point 1).
- `docs/notes/promise-v3-summary.md`, and decisions "M4-T8b" and "M4-T8c".
- `plan/M4-tasks.md`: M4-T8b, M4-T8c and M4-T8d.
- `docs/licenses.md` section 4, and `docs/notes/adapter-svcomp.md`.
- PLAN §9, §11.6, §11.7 and §11.8.
- SV-Benchmarks at the pin (`4722a2ae`, `build/upstream/sv-benchmarks`): the five README files on the way to the three sets, `CONTRIBUTING.md`, the headers of `jpf-regression`, and `.reuse/dep5`. `.reuse/dep5` is not in the sparse checkout, so I read it from the commit's tree with `git cat-file`.

**Independence.** I did not open `docs/reviews/promise-v3.md`, nor the first review's probes under `build/review-probes/promise-v3/`. I did see two things from the first review:
- The subject line of its commit (`ad32135b`), which every session sees in `git log`. It sums up F1 to F5 in one line.
- The first 600 characters of its line in `STATUS.md`, in a `grep` for "T8c". They repeat F1 and the start of F2.

Some findings below cover ground near those:
- S1 and S2 are near F1 ("a part that it does not name" undefined; the by-path reading).
- S3 is near F2 (a statement with no subject).
- S6 is near F5 (no check reads a README).

Each of the four rests on its own scenario and says how it differs. The person should not count an overlap as two independent findings.

**The property** (from the draft): a program or library is taken only if no text of rule 3 states, for the files to be copied, a license that no covering license file states. Where it cannot be told whether a README, `COPYRIGHT` or `NOTICE` statement is about these files, the code is skipped (PLAN §11.8). Two more things must hold:
- v3 takes everything v1 takes.
- v3 takes more only through a statement about an unnamed part that names no directory holding the files, and not the jar, or through a statement about a named part that does not hold them.

## Summary

| # | Where | Finding | Weight |
|---|---|---|---|
| S1 | rule 3, ¶1 case 2 and ¶2 sentence 1 | a set's own README saying "The programs are under the GPL" meets sentence 1 under the reading that lets the pin pass; only "these programs" and "this directory" are said to name a directory | fix before approval |
| S2 | ¶2 sentence 2 ("a part that it names and that does not hold them") | "does not hold" is not said to need proof. A path, package or source path that names no directory of the tree Achates reads holds nothing, so it is taken. M4-T8d's test 6 (`c/`) cannot tell the right check from the wrong one | fix before approval |
| S3 | ¶2, "a statement" | a statement is not defined as a sentence or as a sentence with its heading, list item or table row. A heading that names the directory defeats "Block it" | fix before approval |
| S4 | ¶2 sentence 3 | it names "a directory … or the jar" but not "the whole tree or project". "Some of the programs in this repository" (or "Portions of this project", in a `NOTICE`) passes in a tree and is skipped in a jar | fix before approval |
| S5 | ¶2 sentence 3; summary §3 and decision item 3 | sentence 3 contradicts whatever license it names, including the covering one. The argument for "v3 takes everything v1 takes" does not cover sentence 3, and the claim is false by the words | fix before approval (a phrase) |
| S6 | `SOURCE.md` (section 3); PLAN §9 | v3 turns rule 3 from a presence test into a sorting of statements, and nothing records how a statement was sorted. No check can re-check a program that was taken | route (M4-T8d, the `SOURCE.md` format) |
| O1 | rule 3's list (outside the diff) | `.reuse/dep5`, `REUSE.toml`, `debian/copyright` and `<file>.license` give a license for files by path, and rule 3 does not read them. SV-Benchmarks has `.reuse/dep5` at the pin. Probe: a GPL entry there leaves the program taken as Apache-2.0 | for the person: v3 or later |
| O2 | rule 3 (outside the diff) | a text that withholds permission without naming a license ("proprietary, may not be redistributed") is never read. Probe: taken | for the person |

S1 to S5 are text changes to rule 3's two paragraphs, plus the tests that M4-T8d must add. All of them fit in one round.

## S1. "The programs are under the GPL" in a set's own README

**The words.** Paragraph 1 lists three cases in which a README contradicts, and says *only* those. In case 2 the statement must give the license to "a directory that holds them". The parenthesis says which words name such a directory: "'these programs' or 'this directory' in a file names the directory the file is in."

Sentence 1 of paragraph 2 is the exit. A statement passes it if it is "about a part of the tree … that it does not name, where it names no directory that holds the files and not the jar".

**How the pin passes.** The root README of the pin says "Most of the programs are under an open-source license such as Apache 2.0 or GPL". The draft reads this as naming no directory (summary §4, §7.1). So the implicit scope of a README ("the programs" of this repository) does not count as naming the README's own directory. If it did, the sentence would be "most of the programs in this directory", which is sentence 3, and all 104 programs would be skipped.

**Scenario.** Keep that reading, and add one line to `java/jpf-regression/README.txt`, which exists at the pin:

> The programs are under the GPL.

The same holds for "All programs in this set are GPL-3.0", "Every program here is under the GPL", and "The benchmarks below are under the GPL". None of them says "these programs" or "this directory". None names a path, and none is in the root README, so "the whole tree" does not apply. The set's programs are "a part of the tree" that the statement does not name, and by the pin's reading it names no directory. So sentence 1 applies: no contradiction, and the 104 programs are taken under `LICENSE.Apache-2.0.txt`, though their own set's README says GPL. v1 skips all 104.

**The other readings.** One reader could say that "the programs" is the whole scope, not a part, so sentence 1 does not apply. Then the statement still fits none of paragraph 1's three cases, and "contradicts only where … that is" lets it through. Only sentence 4 is left, and sentence 4 needs the scope to be one that "cannot be told". A reader who counts the implicit scope as naming the directory skips this program, and the pin's 104 with it.

**What the draft distinguishes, and what it should.** The words tell "most of the programs" in the root from "the programs" in the set by whether a directory is *named*. The two sentences do not differ in that: they differ in the quantifier. Nothing in v3 reads the quantifier.

**The plan's tests.** M4-T8d's brief also treats the two phrases as a closed list ("with 'these programs' or 'this directory' naming the file's own directory"). Its test 2 is "These programs are under the GPL" in the set's README. An adapter that knows only the two phrases passes every listed test and takes the scenario.

**Fix.** Say what an unqualified subject means:

> A statement with no other scope ("the programs", "all programs", "everything here", "this set") is about the files of the directory the file is in. About all of them, it gives the license to that directory (case 2). About a part of them that it does not name ("most of the programs"), it names no directory (sentence 1).

That keeps the pin's 104 and the person's "Block it". Alternatively, the person makes the parenthesis an open list and says so. M4-T8d then adds "The programs are under the GPL" and "All programs here are under the GPL" in the set's README, each expecting `LICENSE_CONTRADICTION`.

*How this differs from F1, as its subject line shows it:* F1's examples are in the root README and name a part by description or origin. S1 is a set's own README with no part and no description. The gap is the implicit scope, together with the closed-looking list in the parenthesis.

## S2. "A part that it names and that does not hold them": nothing requires proof that it does not

**The words.** Sentence 2 lets a statement through when it is "about a part that it names and that does not hold them". Sentence 4 makes code unclear where "it cannot be told whether it states it for these files". Nothing says how "does not hold them" is established.

**The natural implementation** is containment: resolve the named path in the checkout and see whether the file is under it. A name that resolves to nothing then "does not hold" anything. Many names resolve to nothing in the tree that Achates reads:
- The adapter's checkout is sparse (`java/`, `LICENSES/`, the root's files; `scripts/fetch-sv-benchmarks.sh`). `c/`, M4-T8d's test-6 directory, is not in it.
- A path of the repository the programs came from does not resolve.
- For an M7 jar, a source path or a package name does not resolve either.

**Scenario, public programs.** `java/jpf-regression/README.txt` at the pin already names the origin: "root directory: src/tests/gov/nasa/jpf/symbc". Add:

> The programs from `src/tests/gov/nasa/jpf/symbc` are under the GPL.

No directory of the checkout by that path holds the 104 programs. Containment calls it a named part that does not hold them, so sentence 2 applies and the programs are taken. But the same README says that these programs were taken from that directory, so the statement is about them. v1 skips them.

**Scenario, M7.** A jar (upstream is the jar) has a `META-INF/LICENSE` with Apache-2.0 and a `META-INF/NOTICE`:

> The classes in package `org.foo.internal.asm` are derived from ASM and are under the BSD-3-Clause license.

BSD-3-Clause is listed, but no covering file states it, so it is "such a license". The jar holds `org/foo/internal/asm/*.class`, but no directory is named `org.foo.internal.asm`, so containment says the part does not hold them and sentence 2 lets it through. The same happens with "the sources under `src/main/java/org/foo/internal/asm/`". The ASM-derived classes are then evaluated, and their models or promoted failures committed, under Apache-2.0 alone. v1 skips the jar.

**The plan's tests.** M4-T8d's test 6 ("The programs in `c/` are under the GPL") passes under the containment check as well as under the right one, because `c/` is also absent from the checkout. The test cannot tell the two apart.

**Fix.** Sentence 2 holds only where it can be told from upstream that the named part holds none of the files: a path of upstream that does not contain them. A part named by anything else is sentence 4, unclear. That covers a path that is not a path of upstream (another repository's path, a source path for a class file), a package or module, and an origin. M4-T8d adds the NASA-path case (expect a skip) and a test 6 whose `c/` exists in the stand-in tree.

*How this differs from F1, as its subject line shows it:* F1 is about a part named by description or origin ("the programs taken from NASA") being read as unnamed. S2 is about a part named *by a path* that resolves to nothing, and about the burden of proof in sentence 2. The NASA scenario touches the same programs as F1.

## S3. What "a statement" is: a heading can name the directory

**The words.** Paragraph 2 sorts *statements* by what "it names". It does not say whether a statement is a sentence, or a sentence read with the heading, list label or table row that scopes it. The scenarios below assume S1's fix, under which "the programs" with no other scope is about the README's own directory.

**Scenario.** The root README's "License" section, or `java/README.md` ("# Java benchmarks", at the pin), is laid out like this:

```
### License
#### jpf-regression
Most of the programs are under the GPL.
```

or as a table:

```
| Set | License |
|---|---|
| `jpf-regression` | Apache-2.0; a few programs GPL |
```

Read sentence by sentence, "Most of the programs are under the GPL" names no directory, so sentence 1 applies and the 104 are taken. Read with its heading, it is about an unnamed part of `jpf-regression`, a directory that holds them, so sentence 3 applies and the 104 are skipped. The second reading is the one the person chose with "Block it". The table row gives the same pair of answers.

So a change of layout upstream decides between the two. M4-T8d's tests 5a all put the directory inside the sentence.

**Fix.**

> A statement is read with the headings, list labels and table cells that scope it; a directory or the jar named there is named by the statement.

M4-T8d adds the heading case and the table case, each expecting a skip.

*How this differs from F2, as its subject line shows it:* F2 is about statements with no subject ("License: GPL-2.0", a badge, "everything here"). S3 is about statements whose subject is in a heading or a table cell.

## S4. Sentence 3 lists the jar but not the tree or project

**The words.** Sentence 3: "where it names a directory that holds the files or the jar … counts as giving that license as the license of that directory or jar". Paragraph 1 lists "a directory that holds them" and "the whole upstream tree or project" as separate cases. Sentence 3 adds the jar, which is the whole of upstream for a library evaluated from its jar, but not the tree or project.

**Scenario.** Both pairs below use the same words, and the rule gives them opposite verdicts:
- In the root README of a tree, "Some of the programs in this directory are under the GPL" skips every program (the summary, §7.1). "Some of the programs in this repository are under the GPL" names the tree, not "a directory" in the draft's own split, so sentence 1 applies and every program is taken.
- A `NOTICE` beside an Apache-2.0 license file (`java/jpf-regression/NOTICE`) says "Portions of this project are licensed under the GPL". In a tree, sentence 1 applies and the programs are taken. In a jar's `META-INF/NOTICE`, where "this project" is the jar, sentence 3 applies and the jar is skipped.

In the tree case section 3 then copies that `NOTICE`, "exactly as upstream has them", into `tests/fixtures/public/<set>/<OrigClass>/` beside `- SPDX: Apache-2.0`. A directory that holds one program now carries a text that says that portions of it are GPL. Under v1 no copied `NOTICE` ever named a license other than the covering one.

**Fix.** Sentence 3: "where it names a directory that holds the files, the whole tree or project, or the jar". The root README's actual sentence names none of these, so the pin still gives 104.

## S5. Sentence 3 contradicts whatever license it names, and the claim "v3 takes everything v1 takes" misses it

**The words.** Paragraph 1 makes a README contradict "only where it states *such a license*", that is, a license that no covering file states. Sentence 4 also says "names a license that no covering license file states". Sentence 3 does not. It says that such a statement "counts as giving *that license* as the license of that directory or jar, and contradicts".

M4-T8d's brief copies sentence 3 the same way: such a statement "gives that license to the directory and is `LICENSE_CONTRADICTION`".

**Scenario.** `java/jpf-regression/README.txt`:

> Some of the programs in this directory are under the Apache License 2.0; the others give their license in the program header.

The covering file is Apache-2.0, and the headers name Apache only.
- v1: the README names Apache-2.0, which the covering file states, so there is no contradiction and the 104 are taken.
- v3, by sentence 3's words: an unnamed part of a directory that holds them gives "that license" to the directory, "and contradicts", so the 104 are skipped.

The lead sentence's "None of these may name a license other than …" suggests the intended reading. But sentence 3's "and contradicts" is unconditional, and so is the builder's brief.

**The claim.** The summary's argument for "v3 takes everything v1 takes" (§3) and decision "M4-T8c" item 3 reason over paragraph 1 and sentence 4 only. The revision that added sentence 3 (`8c3712ab`) edited both paragraphs, but only their list of what newly passes; the argument still does not cover sentence 3. The adapter may be narrower than the words, so this is not a safety gap. It is a false claim in the note the person reads, and a skip that the words require.

**Fix.** "… counts as giving that license as the license of that directory or jar, and contradicts where it is such a license". Alternatively, start the sentence with "A statement that names such a license about a part that it does not name …". M4-T8d adds the Apache case, expecting a take.

## S6. Nothing records how a statement was read, and no check can re-check a program that was taken

**What changed.** v1's rule 3 for a README was a test of presence: does the text name an unstated license? v3 makes it a sorting. Each statement that names one falls into paragraph 1's three cases, or sentence 1, 2, 3 or 4, and only sentences 1 and 2 take code.

**What is kept.** The texts that decide are not kept with the copy. Section 3 keeps the license files, `SOURCE.md` and, for Apache-2.0, the `NOTICE`. `SOURCE.md` lists the URL, the commit, the paths, the SPDX identifier and the adaptation. It says nothing of rule 3. The gate's check (section 3, "The check") reads only the license file and `SOURCE.md`. None of PLAN §9's seven checks reads upstream.

**Scenario.** M4-F2 commits the 104 programs of `jpf-regression`. From the repository nobody can see that the root README named the GPL, nor that the adapter read it as sentence 1. If a later pin adds "The programs are under the GPL" to the set's README (S1) and the adapter takes the programs, the commit looks the same.

**Proposal** (a routing, not a promise change):
- `SOURCE.md` gets a line for each rule-3 statement that names a license no covering file states, with its file, its line and the sentence that let it through. For example: `- Rule 3: README.md:51 "Most of the programs …": sentence 1 (an unnamed part, no directory)`.
- The gate checks that each such line names sentence 1 or 2.
- M4-T8d gets a reviewer step, or M4-F2's reviewer step reads these lines.

*How this differs from F5, as its subject line shows it:* F5 says that no check reads a README and that M4-T8d has no review step. S6 adds that `SOURCE.md` should record the sorting, so that the person and the gate can see it.

## Outside the diff (v1 and v3 alike; for the person)

### O1. Statements of a license by path that rule 3 does not read

**At the pin.** SV-Benchmarks follows REUSE. `CONTRIBUTING.md` asks for an SPDX header in every file and gives the `reuse addheader` command. The pin has `.reuse/dep5`, a file in the Debian copyright format that gives a license for whole directories:

```
Files:
 …
 java/jbmc-regression/
 …
 java/jpf-regression/
 _
Copyright: unknown
License: LicenseRef-in-text-file
```

REUSE also uses `REUSE.toml`, and `<file>.license` files beside files that cannot carry a header. Each of these states a license for files by path, which is exactly v3's paragraph 1, case 1. None of them is in rule 3's list: they are not README, `COPYRIGHT` or `NOTICE` files by name, nor headers, nor package metadata. `scripts/fetch-sv-benchmarks.sh` does not fetch `.reuse/` either.

At the pin the entry agrees with the headers ("in text file", and every header is Apache-2.0), so section 4's table stands.

**Probes.** These are stand-in trees run through the current adapter (v1 rules), at `build/review-probes/promise-v3-second/probe.sh`. Each tree has one task, `ExDarko_false` from the pin, in a set `jpf` with a plain Apache-2.0 license file:

| Probe | Added text | Result |
|---|---|---|
| p0 | nothing | written, `SPDX: Apache-2.0` |
| p1 | `.reuse/dep5`: `Files: java/jpf/`, `License: GPL-3.0-or-later` | **written, `SPDX: Apache-2.0`** |
| p2 | `java/jpf/ExDarko_false/Main.java.license`: `SPDX-License-Identifier: GPL-3.0-or-later` | **written, `SPDX: Apache-2.0`; the `.license` file is not kept** |
| p3 | set README: "The programs in this directory are proprietary and may not be redistributed." | **written** (O2) |
| p4 | set README: "These programs are under the GPL." | skipped, `LICENSE_CONTRADICTION: names GPL` |
| p5 | root README header: `SPDX-License-Identifier: CC-BY-4.0` | skipped, `LICENSE_CONTRADICTION: names CC-BY-4.0` (smaller point 1) |

**Proposal.** Add these files to rule 3's list, as texts that state a license for files by path: `.reuse/dep5`, `REUSE.toml`, `debian/copyright`, and a `<file>.license` of a file to be copied. A simpler alternative is to skip as unclear any tree that has one of them. The fetch script would then fetch `.reuse/`. This is the same rule as v3, so v3's round 2 could take it. Otherwise it is a dated item for M4-T8d and M7.

### O2. A text that withholds permission without naming a license

"The programs in this directory are proprietary and may not be redistributed" names no license, so rule 3 never reads it, under v1 or v3. Probe p3 writes the program.

"All rights reserved" alone cannot be the trigger: every `jpf-regression` header has it beside the Apache notice. Wording that fits would be: "a statement that the files may not be copied or redistributed contradicts like a license that no covering file states". This is for the person; it is not a change of v3.

## Smaller points

1. **A README's own SPDX header.** The root README and `java/README.md` carry `SPDX-License-Identifier: Apache-2.0` in a header comment. Under REUSE that line is the README's own license. The summary sets the question aside: Apache-2.0 is the covering license, so the line "contradicts nothing whatever it is about".

   At a later pin, `java/README.md` could say `CC-BY-4.0`, which is common for documentation. Three readings then give three answers:
   - a named part (the README itself) that does not hold the files: sentence 2, taken;
   - the license of the directory or tree: contradiction;
   - unclear.

   The adapter now gives a contradiction (probe p5). M4-T8d's test 4 uses the pin's Apache line, so it cannot tell. One sentence settles it. For example: "an `SPDX-License-Identifier` line in a README, `COPYRIGHT` or `NOTICE` file states the license of that file, which is not a file to be copied". Or the person may prefer that it states the license of the tree.

2. **The copied `NOTICE`.** Under sentences 1 and 2, a `NOTICE` that names another license can now be copied, which v1 never allowed. Its scope words then mean something else in a directory that holds one program (S4). `SOURCE.md`'s "the path of each copied file" should include the `NOTICE` and its upstream path, so that its words can still be read in their place.

3. **The grammar of sentence 1.** "where it names no directory that holds the files and not the jar" parses two ways. "where it names neither a directory that holds the files nor the jar" says it once.

4. **The summary's §5, item 5,** says that SV-Benchmarks states a program's license "either via a file `LICENSE*.txt` … or via a comment in the program header", and that rules 1 to 3 read both. The pin has a third place, `.reuse/dep5`, which no rule reads (O1). It agrees with the headers at the pin.

## Promises that the checks of PLAN §9 cannot test

- **How rule 3 sorts README, `COPYRIGHT` and `NOTICE` statements.** M4-T8d's unit tests check the adapter against the plan's sentences, not the promise against upstream. The gate reads only the copy, and the copy leaves out the texts that decided (S6).
- **Sentence 4's "it cannot be told".** No check can show that a statement that was let through could in fact be told.
- **"v3 takes everything v1 takes".** This is a property of the words. S5 shows that it fails by the words, and only reading can check it.

## What I tried that held

- **Section 4's table, on the pin.**
  - The only README, `COPYRIGHT` or `NOTICE` files on the way to the three sets are five: the root `README.md`, `java/README.md`, and the sets' three `README.txt`.
  - The only statements in them that name a license are the two SPDX lines (Apache-2.0) and the root's "Most of the programs … Apache 2.0 or GPL".
  - `jpf-regression` has 104 task directories and 104 `.yml` files.
  - All 104 `.java` files name Apache, and none names GPL, GNU, BSD, MIT, MPL, EPL, CC or public domain (`grep`).
  - `.reuse/dep5` gives `java/jpf-regression/` as `LicenseRef-in-text-file`, which agrees.
  - `CONTRIBUTING.md` says "verification tasks based on GPL source code must be licensed under the GPL as well", but it is not a place of rule 3, and the sentence is about contributions.
- **v1 ⊆ v3, except for S5.**
  - The lead keeps v1's sentence, and the exception only allows.
  - Headers and metadata contradict "wherever", as in v1.
  - Sentence 4 applies only to a license that no covering file states, which v1 skipped.
  - Rule 4's "places of rule 3" are unchanged.
- **A named directory that does not hold the files, with an unnamed part.** "Some of the programs in `c/` are under the GPL" falls under neither sentence 3 (`c/` holds nothing of these) nor paragraph 1, so it is not a contradiction. "Some of the programs in `java/` and `c/` …" names `java/`, so sentence 3 applies and it contradicts. Both are consistent.
- **A named sub-part.** "These programs are Apache-2.0; those in `old/` are GPL" is sentence 2 for every file outside `old/`, and paragraph 1 for the files in it. Consistent.
- **A listed license that is not the covering one.** "Some of the programs in this directory are under MIT", with an Apache-2.0 covering file, contradicts. That is right: it is a question of attribution.
- **A README offering a choice** ("these programs: MIT OR GPL-2.0", with an MIT covering file). Rule 3 skips it (the GPL for the directory). Rule 4's "taken if one of the choices is listed" is one condition among all, so the skip stands, as in v1.
- **Past or negated statements** ("relicensed from the GPL in 2019", "not under the GPL"). The readings differ only between a skip and taking a file that a covering file licenses at the pin. I found no unsafe take.
- **Text not in English, or a statement only a human can scope.** Sentence 4: unclear, skipped.
- **A shaded jar with a GPL `LICENSE` under `META-INF/licenses/foo/`.** Rule 2 skips it before rule 3. Unchanged.
- **The opening line.** It is true before and after the approval, and v1 stays the promise until the lock changes. No word of `assumptions.md` is new, and no other promise file changes.
