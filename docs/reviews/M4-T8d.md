status: rejected (round 3)

# M4-T8d, the reviewer step, round 1

**Reviewer**, 2026-10-06, on branch `M4-T8d` at `76af5181` (the builder's last commit; `main...HEAD` from `83248b37`), as `plan/M4-tasks.md` (M4-T8d, "The reviewer step") and `agents/reviewer.md` say. This session ran on Opus 5.5 (`claude-opus-5-5`); `agents/models.toml` names `fable` for the reviewer. Either way it is not the builders' model (`sonnet`), which is what the step asks.

**Read:** `docs/promise/licenses.md` (v3 as approved); `docs/notes/promise-v3-summary.md` sections 5 and 8; the two round-1 reviews of v3 (`promise-v3.md`, `promise-v3-second.md`) and the two round-2 quick checks (`promise-v3-r2.md`, `promise-v3-second-r2.md`); the M4-T8d section of `plan/M4-tasks.md`; and `git diff main...HEAD`: the adapter's code (`Licensing`, `Rule3`, `Statements`, `Gives`, `Mentions`, `ByPath`, `Upstream`, `Adapter`), `frontend/license` (`Rule3Record`, `PublicLicenses`), the fetch script and the gate's self-test, and the tests. **Not read:** the builder's notes (`docs/notes/adapter-svcomp.md`, and the diff's changes to `docs/licenses.md` and `docs/fixture-format.md`). The builder's line in `STATUS.md` was read at the start of the session, as every session reads `STATUS.md`. It has a sentence "For the reviewer" that lists where the adapter is narrower by design. No tree below relies on it: none of the trees the words take is skipped (0 narrower).

## 1. The property

A program is taken only if `licenses.md` takes it. No README, `COPYRIGHT` or `NOTICE` statement, header, package metadata or file that states licenses by path, on the way to the files to be copied, may name a license that no covering license file states. There are three exceptions: a README statement in rule 3's case 1 (a share of the tree, at its root, that a word of quantity alone bounds), a statement in case 2 (parts named by paths that upstream holds and that hold none of the files), and a `LicenseRef-<x>` whose text adds nothing. The two kinds of statement (withholding permission; saying the license is unknown or not given) count as naming such a license wherever rule 3 reads. The adapter may skip more than the words, never less. A program it takes carries the record of what rule 3 read, and `achates licenses check` must re-apply "what that case requires as far as the record shows it" (section 3, "The check").

## 2. What is filed

`tests/fixtures/review/M4-T8d/` (`README.md` there has the details):
- **`cases.py`: 123 stand-in trees.** Each is an SV-Benchmarks-like checkout: the set `java/jpf-regression`, the task `ExA` under an MIT license file, and the texts the case adds. Each carries the outcome the words give. There is a tree for every group of the task's list (1 to 17), for the scenarios of both round-1 reviews, and for what else I could construct (groups 20 to 22). A tree that needs the commit's tree is made a git checkout of its own, with `c/` in the commit and not in the working tree.
- **`RECORDS` in `tools/review8d.py`: 11 crafted `SOURCE.md` records** for `achates licenses check`. These are the five self-test cases the task names, four of mine, a record with no word of quantity, and a control.
- **`run.sh`** runs the CLI's own command line in one JVM (`tools/Adapt8d.java` calls `achates.cli.Main.commandLine()`, what `bin/achates` runs). Per tree it runs `adapt --no-pin-check --all-reasons --set jpf-regression` into a scratch root, then `licenses check` on that root; it also runs `licenses check` on each crafted record. Then it judges:
  - a tree the words keep out that the adapter takes: red;
  - a tree the words take that the adapter skips: "narrower", not red, except the `must` trees (the pin's texts verbatim, and statements that name only the covering license);
  - a taken tree: its record must hold the statement and read lines the case names, and `licenses check` must pass it;
  - a skip for a reason that is no license rule: red, so a tree cannot pass by failing to compile.
- **`--deep`** runs `bin/achates` once per job, a JVM each, as the plan words the step, and checks that the outputs equal the one-JVM run's. They are equal: 4 min wall, every file the same.
- **About 20 CPU s alone** (18.8 user + 1.4 sys; `nr_throttled` +1). `reads`: `cli`.
- **Power.** Six loosenings of the adapter, planted in scratch copies of its classes, each turn trees red that pass today:

  | Plant | Trees that turn red |
  |---|---|
  | case 1 below the root | 5b, 5c |
  | case 2 without "holds none of the files" | 10 trees |
  | headings and labels not read | 8a, 8j, 8k |
  | the by-path files not read | 11 trees, the pin's 4b among them |
  | withholding not read | 5e, 5h, 13a, 13b |
  | case 1 without a word of quantity | 7h, 7i, 7j |
  | any `LicenseRef` text adds nothing | 12q, a tree added for this plant |

**On the branch:** `bash tests/fixtures/review/M4-T8d/run.sh .` gives 146 ok, **35 FAIL**, 0 narrower. Every tree of the task's groups 1 to 17 that the words take is taken. Every must tree is taken, with its record. 92 of the 123 trees pass.

## 3. Findings (each is a red line of the set)

The adapter reads rule 3 with closed vocabularies: words that do not bound, the license names of a table, a list of withholding phrases, Markdown's `#` and `=`/`-` headings. Where a statement's words fall outside a vocabulary, the adapter mostly makes it unclear, which is safe. The findings are the places where an unknown word or form falls on the *taking* side: it is treated as a word that bounds nothing, or names nothing, or as no heading.

### F1. Case 1 lets through pronouns, numbers and property words (`Gives.FUNCTION`, `NUMBER`)

Case 1 needs a statement that "names nothing else that bounds the share: no … property …, and no word that points to a place, to the files, or to the tree or project". `Gives.read` skips every word of `FUNCTION` (`Gives.java:32`) and every number (`Gives.java:86`). Then `Rule3.statement` sees only a word of quantity and a plain word, and records case 1 (`Rule3.java:140`). `FUNCTION` holds the pronouns `it`, `its`, `they`, `them`, `their`, `which`, `that` and `who`, and property words such as `free`, `open-source`, `open`, `source`, `version`, `release`, `released`, `published`, `distributed`, `used`, `provided`, `covered` and `available`. Root README, MIT covering file, each taken:

| Tree | Statement | The words |
|---|---|---|
| 20a | "The directory `java/jpf-regression` holds programs from the JPF project. Most of them are under the GPL." | "them" points to the files of the set: not case 1, contradicts |
| 20b | "This repository collects verification tasks. Most of its programs are under the GPL." | "its" points to the tree: not case 1 |
| 20c | "Most of the 2019 programs are under the GPL." | a property: not case 1, unclear |
| 20d | "Most of the programs of version 2 are under the GPL." | a property |
| 20e | "Most of the free programs are under the GPL." | a property |
| 20j | "Most of the open-source programs are under the GPL." | a property |

*What closes it:* case 1 must take a statement only when every word of its subject is a word of quantity, a plain word, or a word that cannot bound. Anything else makes it unclear: a pronoun, a number, an adjective, a participle. The pin's sentence still passes; its residue is "Most of the programs are under …". `FUNCTION` may stay as it is for the other uses of `Gives`.

### F2. Case 2 lets through a statement that also gives the license to a part no path names (`Rule3.java:141`)

Case 2 needs "**Every** part that it gives such a license to is named by a path that upstream holds". `caseTwo` checks that the statement names paths, none of which holds a file, and nothing "other". It does not check that the license goes only to those parts. A negation (`not`, in `FUNCTION`) or a word of quantity next to the path leaves a part outside the paths. With `c/` in upstream, each of these is taken:

| Tree | Statement (root README) |
|---|---|
| 9i | "The programs not in `c/` are under the GPL." |
| 9j | "The programs in `c/` are under the Apache License 2.0, and the others are under the GPL." |
| 9k | "Most of the programs, and every program in `c/`, are under the GPL." |
| 9m | "The programs in `c/` and most of the others are under the GPL." |

Each gives the GPL to a share of the tree that holds the files: it contradicts. *What closes it:* a statement with a word of quantity or a negation (or, at the least, any word outside a small closed list) beside its paths is not case 2.

### F3. Headings the adapter does not see, and a heading it sees that is none (`Statements.java`)

A statement "is read with the headings, list labels and table cells above it or beside it". `Statements.split` knows a `#` line (`Statements.java:31`) and an `=`/`-` underline (`Statements.java:32`). Each of these is taken:

| Tree | What the README holds |
|---|---|
| 8e | `<h4>jpf-regression</h4>` over "Most of the programs are under the GPL." (root `README.md`). An HTML heading is a closed line (`CLOSED_LINE`), not a heading. |
| 8f | "#### jpf-regression", a paragraph, a fenced code block holding the shell comment `# Verification tasks`, then "Most of the programs …". The adapter reads the comment as a level-1 heading, which drops "#### jpf-regression" from the stack (no fence is tracked). |
| 8g | A root `README.txt` with "jpf-regression" underlined by `~~~~`, then "Most of the programs …". The plan's own gloss is "underlined ones". |
| 8h | A loose list item: "- jpf-regression", a blank line, then "  Most of the programs are under the GPL." indented under it. In Markdown the paragraph belongs to the item. The blank line ends the block, and the paragraph loses the label. |
| 8l | The set's `README.md` ends with "## License: GPL-3.0". A heading is never a statement, so a heading that names a license with no statement under it is never read. Rule 3 makes "a line that is not part of [a sentence]" a statement, here with no subject. |

*What closes it:* track fenced code blocks; read HTML headings and any line underlined by a run of one punctuation character as headings; carry a list item's label to the indented paragraphs of the same item; read each heading line also as a statement. Or, narrower and simpler: in a README that has any of these shapes, give no statement case 1.

### F4. A license that the table does not know, named without the words that make the adapter unsure (`Mentions`)

A text names a license "by its identifier, its name, its URL or its text". `Mentions` knows the names of its table (`Mentions.java:40` to `64`). In a README statement, a word of license is unclear only in the shapes of `PROSE_UNCLEAR` (`Mentions.java:71`): "licensed under", "under" followed by a capital, "license:", "<word> license". Each of these is taken:

| Tree | Where | Text |
|---|---|---|
| 21a | the set's README | "These programs are EUPL-1.2." |
| 21b | root README | "All programs are EUPL-1.2." |
| 21c | the set's README | "These programs are under https://eupl.eu/1.2/en/" (no "licen" in the URL) |
| 21e | the set's README | "These programs are gpl-3.0." (the names are matched case-sensitively; SPDX identifiers are not) |
| 21f | the set's README | "These programs are under the GNU General Public License.", with no-break spaces (U+00A0) between the words: `\s` does not match them (`Mentions.java:145`) |
| 21g | the set's README | "LICENSE: EUPL-1.2". `\S*LICEN[SC]E\S*` removes the upper-case label (`Mentions.java:184`), and what is left names nothing the table knows. |
| 16c | the header | "// Copyright 2019 Someone. Distributed under the EUPL-1.2." A header is read strictly, but only "licen" makes it unclear. This gap is older than this branch (M4-T8b); the words have kept it out since v1. |
| 12n | `Main.java.license` | "Licensed under the European Union Public Licence, version 1.2." A `.license` file is scanned with `strict = false` (`Rule3.java:195`), so nothing in it is ever unclear. The program is taken, and the file is kept beside the copy. |

*What closes it:* treat every token that is an identifier of the pinned SPDX License List (case-insensitive), and every name of that list, as naming that license. Normalize Unicode spaces before matching. Read a `.license` file strictly. The pinned list is the one `versions.toml` already pins for the matcher.

### F5. The two kinds of statement, worded outside the phrase list (`Mentions.WITHHOLDS`, `Mentions.java:86`)

"A statement that the files … may not be copied, modified or redistributed, or only with a permission that no covering license file gives" and "a statement that their license is unknown or not given". `WITHHOLDS` is a list of phrases. Each of these is taken:

| Tree | Where | Text |
|---|---|---|
| 13e | the set's README | "Redistribution of these programs requires written permission from the authors." |
| 13f | the set's README | "Copying these programs is not permitted without the consent of the authors." |
| 13g | the header | "This file may only be distributed with the written permission of the author." |
| 13h | the set's README | "The license of these programs has not been determined." |
| 13i | the set's README | "The licensing status of these programs is unclear." (`LICENSE_NOUN` also removes "licensing") |

*What closes it:* the adapter may be narrower. Any statement that holds a word of permission or consent ("permission", "consent", "permitted", "prohibited", "forbidden", "restricted", "requires", "only") with a verb of copying or distribution can be unclear. So can any statement that holds a word of license with "unknown", "unclear", "undetermined", "determined" or "not". The two phrases the words exclude ("All rights reserved"; the covering license's own notice) stay excluded, as the pin's header shows (13d, taken).

### F6. By-path files: a `LicenseRef` text that points to a file that is not a license file, and a `./` pattern

- **12m.** `.reuse/dep5` gives `java/jpf-regression/` `LicenseRef-in-readme`, whose text is "The license can be found in a file named README.md in the respective directory." The words: "A text that names no license and says only that the license is given in a **license file** of the directory concerned adds nothing … any other text … makes the code unclear." A README is not a license file (section 2's term). `IN_TEXT_FILE` (`Rule3.java:28`) accepts "a file named" anything. Taken.
- **12o.** `.reuse/dep5` with `Files: ./java/jpf-regression/*` and the GPL. `ByPath.matches` strips a leading `/` but not `./` (`ByPath.java:291`), so the entry matches nothing and the program is taken. The pattern names the set's directory. Or, if one holds to Debian's syntax, "it cannot be told whether an entry is for a file to be copied": unclear. Either reading is a skip.

*What closes it:* the name in "a file named X" must be a license file's name by rule 2's term. A pattern that does not match but names upstream's paths once `./` or `../` is resolved should match, or be unclear.

### F7. Where a sentence ends (`Statements.ABBREVIATIONS`, `Statements.java:39`)

- **22a.** Root README: "In `java/jpf-regression` (see Sect. 3), most programs are under the GPL." `Sect.` is not in the list, so the sentence is cut after it. The second piece, "3), most programs are under the GPL.", is case 1: a number and a word of quantity. The sentence names a directory that holds the files, so it contradicts. Taken.

*What closes it:* a cut that leaves a piece starting with a digit, a closing bracket or a lower-case word is not a sentence end. Or: a piece that does not start a sentence is never case 1.

### F8. The gate's check of the record passes four records that show a case broken (`Rule3Record.check`)

`licenses.md` section 3: the check passes a record only "each with what that case requires as far as the record shows it". Each of these passes (`licenses check` exit 0):

| Record | What it shows | Where the check misses it |
|---|---|---|
| r6 | case 1, "Most of the programs are under the GPL.", read with `["Programs in this directory"]` | the check reads the statement and not `readWith` (`Rule3Record.java:343`). Rule 3: the statement "names what they name". |
| r7 | case 1, "Most of them are under the GPL." | `BOUNDING` (`Rule3Record.java:297`) has no pronouns (F1) |
| r8 | case 2 with the path `java/jpf-regression/../jpf-regression` | `normalize` does not resolve `..` (`Rule3Record.java:385`) |
| r9 | a `LicenseRef` that adds nothing, whose text is "These files are under the EUPL-1.2." | `NAMES` (`Rule3Record.java:303`) is a short table (F4) |

The five cases the task names for the self-test (r1 to r5), and case 1 with no word of quantity (r10), are failed as they should be. The control r0, the pin's line, passes.

*What closes it:* read `readWith` with the statement for case 1. Use the same treatment as F1 and F4 in the check's own tables: a word outside a closed list of words that cannot bound is not case 1. Resolve `.` and `..` in case 2's paths.

## 4. The pin (part 3 of the step)

My own fetch (`scripts/fetch-sv-benchmarks.sh build/rv8d/fetch/sv-benchmarks`) is at `4722a2aeea224f89669edb1d4eba8a9bb8324f4c`, sparse checkout `.reuse LICENSES debian java`. On it I ran `bin/achates adapt --upstream <it> --out build/rv8d/adapted --all-reasons`: **104 adapted, 217 skipped**, 52 s. The output is byte-identical to the builder's `build/adapted` (`diff -r`). `achates licenses check` on the 104 copied into a scratch root: `104 program(s), 0 failing`. `scripts/fetch-sv-benchmarks.sh --self-test`: 11 ok, `.reuse/dep5` and `debian/copyright` checked out and `c/` not.

`tests/fixtures/review/M4-T8d/tools/pin8d.py <checkout> <adapted>` reads the commit's tree with my own code, not the adapter's: `git ls-tree -r`, 190,453 paths, and `git cat-file`. For each of the 104 it computes the texts of rule 3 on the way to the copied files (`Main.java` and `java/jpf-regression/LICENSE.Apache-2.0.txt`):
- README, `COPYRIGHT` and `NOTICE` files, and metadata, in the directories from the root down to the task;
- `.reuse/dep5`, `debian/copyright`, each `REUSE.toml` there, and each copied file's `.license`;
- the `LicenseRef` texts of the dep5 paragraphs that match, by my own Debian matcher.

It then compares each record:
- **Every text on the way is listed, and nothing else:** `README.md`, `java/README.md`, `java/jpf-regression/README.txt`, `.reuse/dep5` and `LICENSES/LicenseRef-in-text-file.txt`, in each of the 104. There is no `COPYRIGHT`, `NOTICE`, metadata, `REUSE.toml`, `debian/copyright` or `.license` on the way.
- **Every statement or entry that names such a license is recorded, with the case the words give, and nothing more.** In each of the 104, `README.md` line 51 is recorded as *a share of the tree, at its root*, read with "Collection of Verification Tasks", "Repository Description" and "License". The dep5 paragraph whose `License:` is on line 167 (`… java/jpf-regression/ …`, `LicenseRef-in-text-file`) is recorded as *a `LicenseRef` that adds nothing*, with the pin's text. That paragraph matches 105 copied files (the 104 programs and the set's license file); no other paragraph matches any of them (`java/*/*.yml`, CC0, matches only the task files).
- **What the wide net catches on the way is read right:**
  - `README.md` line 7 (`SPDX-License-Identifier: Apache-2.0`): the covering license.
  - Line 28 ("unknown architecture") and lines 49 and 50 ("different licenses, which are specified either via …"): they name no license, and none is a statement of the two kinds.
  - `java/README.md` line 7: the covering license. Line 23 ("a copyright header") names nothing.
  - `java/jpf-regression/README.txt`: nothing.
  - The 104 headers: only the NASA notice. It holds "All rights reserved" and "you may not use this file except in compliance with the License", the two phrases the words exclude, and names Apache-2.0 only.
- **Nothing that the words keep out is taken.** `jbmc-regression` (173 + 4 `MULTI_FILE`) and `algorithms` (36 + 4 `MULTI_FILE`) are skipped first by rule 2 (`java/jbmc-regression/LICENSE`; for `algorithms`, the root's `LICENSE.GPLv2.txt`, which covers it because the set has no license file of its own). In `--all-reasons` none of them has a first reason from a README or `.reuse/dep5`.

This agrees with `docs/notes/promise-v3-summary.md` section 8.5 in every row, so there is no finding for the architect.

## 5. What I tried that did not break it

- **The task's groups 1 to 17 and both reviews' scenarios:** 79 trees, every one as the words say. That includes all of these:
  - the tree, the project and a `NOTICE`'s "Portions of this project";
  - directories by path, by name and by "these";
  - files by path and by bare name;
  - case 1 below the root, in `java/README.md`, with a language, and with a withholding statement;
  - every subjectless form (label, badge, SPDX line, "everything here", "this software", "the programs") in the set and at the root;
  - a heading, a table row, a list label and "## This repository";
  - case 2 with `c/` in the commit only (a git checkout, taken), in neither, resolved against `java/` and against the root only, and another repository's path;
  - parts named by origin, language and contributor, each also with the covering license (taken);
  - the covering license's share (taken);
  - dep5, `debian/copyright`, `REUSE.toml` at the root and in the set, `.license` with the GPL and with the covering license (taken, kept as `ExA.java.license`), every paragraph and not only the last, a paragraph for other paths only (taken), `LicenseRef-unknown`, a `LicenseRef` with no text, and the `.license` of the kept `NOTICE`;
  - rule 4's two choices (taken);
  - the GPL program of section 5 in its four forms;
  - a `pom.xml`;
  - the pin's README, `java/README.md`, set README, dep5 and header verbatim (taken, with the record).
- **The record's check on the self-test's cases:** no record; a case not of the list; case 1 below the root and with "this"; case 2 with a path that holds the file. All five fail, and the control passes.
- **Things I tried that the adapter reads safely:**
  - a sub-heading of a topic under a set heading;
  - "## Java" over a share (unclear);
  - "except", "outside" and "the rest" with a path (unclear words);
  - "Other programs …" and a root `NOTICE`'s share (case 1, taken);
  - a task-directory README;
  - a set `COPYRIGHT` file;
  - "Sleepycat License" (unclear);
  - an HTML comment around a license line (read; narrower);
  - BOM and non-UTF-8 texts (unclear).
- **Not filed, because the words do not decide it clearly:**
  - a table row with an empty first cell under a row that names the set. Whether "table cells above it" reaches into earlier rows is a reading I would not make red.
  - the License field of a Debian header paragraph. The words call only `Files` paragraphs entries.
  - a lead-in sentence that ends with "." over a list of shares. It is no heading or label, so by the words the items are root statements.
- **The fetch:** the self-test, and my own fresh fetch at the pin.

## 6. For round 2

The fixes are the builder's, on this branch (PLAN §11.8; three rounds). `bash tests/fixtures/review/M4-T8d/run.sh .` must be green with no tree changed. A fix that skips more is fine: a non-must tree that becomes "narrower" is not red. The classes above matter more than the trees: round 2 will add trees of the same classes.

## 7. The gate, once (at `734ecdb1`, load 11 to 17)

`make gate`: **FAILED, 399.2 s of 600, on this set alone.** `review fixtures: M4-T8d` gave `FAILED (1)`, 75.7 s, 22.2 CPU s (under the cap of 60). Its output is the same 35 FAIL lines as `run.sh` alone. Every other step is ok:
- `gradle build`; the fixture lint, build and listing; `golden IR and Lean`; `make check-promise`; `make check-roles`;
- the build of generated code; `conformance --profile quick`; the determinism check (165.7 s, 84.2 CPU s); `diff --profile quick`; `evidence --all`; `coverage`; `licenses of the public fixtures`;
- the 14 review sets that ran (M1-S1 38.0 CPU s, the highest), and the rest memoized.

The probe's factor was 1.00 to 1.02 throughout. The set needs no place in `TIMED_REVIEW_SETS`: it has no wall-clock limit. In round 2 the gate runs again, before the approval.

## Round 2 request (builder, 2026-10-06)

Fixed F1–F8: closed subject grammars for both scope exceptions; preserved
headings, fences, loose list labels and abbreviation continuations; license
identifiers, names and URLs from the existing SPDX pin, with case-insensitive
and Unicode-space handling; broader withholding/unknown checks; strict
`.license` prose, license-file pointers and dotted by-path patterns; independent
record checks of subject words, `readWith`, resolved paths and `LicenseRef`
text. Fixtures and the promise package are unchanged.

The unchanged set passes **181 checks, 0 FAIL, 0 narrower**. The pin still
adapts **104 programs, 217 skipped**; all 104 records pass `licenses check`,
and the adapted directories are byte-identical to the original pin output.
`make gate` ran once in the foreground: **ok, 584.5 s of 600**, every step
passed, none cancelled or over cap; this set took 78.6 s wall, 18.5 CPU s.
The gate table and acceptance timings are in `docs/runs/M4.md`,
"M4-T8d round 2". Requesting the reviewer's round 2.

# M4-T8d, the reviewer step, round 2

**Reviewer**, 2026-10-06, on branch `M4-T8d` at `61442305` (`main...HEAD` from `83248b37`), as round 1. The session ran on Opus 5.5 (`claude-opus-5-5`) again; `agents/models.toml` names `fable` for the reviewer. Either way it is not the builders' model.

**Read:** the round-2 request above; `git diff 6c9d440b..61442305` on the code: `frontend/adapter` (`ByPath`, `Gives`, `Mentions`, `Rule3`, `Statements`) and `frontend/license` (`LicenseNames`, new; `Rule3Record`; `spdx/names.tsv` and its README). **Not read:** the builder's notes (`docs/notes/M4-T8d-round2-fixes.md`, `M4-T8d-round2-inspection.md`) and the diff's changes to `docs/licenses.md` and `docs/runs/M4.md`.

**The property** is round 1's (section 1).

## R2.1 Round 1's findings

`bash tests/fixtures/review/M4-T8d/run.sh .` with round 1's set as committed: **181 ok, 0 FAIL, 0 narrower.** Every tree and record of F1 to F8 now passes. The must trees are taken with their records, and nothing round 1 took is narrower now.

## R2.2 What is filed

Round 2 adds **47 trees** (groups 23 to 28 of `cases.py`) and **6 crafted records** (`r11` to `r16` in `tools/review8d.py`). They are new instances of round 1's classes, as section 6 said round 2 would add. `run.sh`'s floor rises from 147 to 198 ok lines. The set's `README.md` has a row for each group.

**On the branch:** **191 ok, 44 FAIL, 1 narrower.** That is 39 trees the words keep out and the adapter takes, plus 5 records that `licenses check` passes. The set takes **about 25 CPU s alone** (23.1 user + 1.7 sys, `nr_throttled` +0), under the cap of 60.

## R2.3 Why the fixes leak

Each round-1 fix closes its trees by adding their shape to a list:
- `FUNCTION` shrank, but case 1 now checks the subject only;
- `SETEXT`, `HTML_HEADING`, `FENCE` and loose labels add four shapes;
- `names.tsv` adds the exact strings of 740 entries;
- `COPYING` × `RESTRICTION` and `UNKNOWN` add word lists;
- `IN_TEXT_FILE` checks the name with `isLicenseFileName`.

On the taking side, a list leaks wherever a text says the same thing in another shape. Every finding below is such a shape. Section R2.5 says what would close the classes rather than the instances.

## R2.4 Findings (each is a red line of the set)

### G1. Case 1 reads its subject and not the rest of the statement (`Gives.SHARE_SUBJECT`, `Rule3.java:143`)

`SHARE_SUBJECT` is `<quantity> [of] [the] programs|code|software are|is` followed by `.*`. The rest goes through `Gives.read` over `Mentions`' residue. That residue has had license names and URLs erased, and its plain words (`the code`, `the software`) pass. Root README, MIT covering file; each of these is taken:

| Tree | Statement | The words |
|---|---|---|
| 23a | "Most of the programs are under the GPL, as is the code." | "the code" is a plain word: the README's directory, the whole tree. Not a share: contradicts. |
| 23d | "Most of the programs are under the GPL, as is the software." | the same |
| 23b | "Most of the programs are under the GPL, as is the Tcl code." | "Tcl" is an SPDX identifier (`TCL`). `LicenseNames.in` erases it from the residue as a license name, so "the code" is all that is left. The words: a part named by a language, so not case 1 (unclear). |
| 23h | "Most of the programs are under the GPL, as is https://github.com/sosy-lab/sv-benchmarks/tree/master/java/jpf-regression." | the URL is erased from the residue; it names the set's directory |

### G2. Headings and labels that the adapter does not see, or sees where there are none (`Statements`)

Root README, MIT covering file; each of these is taken. In 24a, 24k, 24l and 24m, `H2` is "# Verification Tasks" and "## jpf-regression" above the lines shown.

| Tree | The README | Where the adapter misses it |
|---|---|---|
| 24a | `H2`, then `<!--`, `## Overview`, `-->`, then "Most of the programs are under the GPL." | `<!--` and `-->` are stripped line by line (`Statements.java:61`). The comment's line becomes a level-2 heading and drops "jpf-regression". |
| 24l | the same with `<!-- ## Notes -->` on one line | the same |
| 24k | `H2`, then `<pre>`, `# Notes`, `</pre>`, then the statement | an HTML block is not tracked |
| 24m | `H2`, then "Notes" over `***`, then the statement | `SETEXT` takes a run of any punctuation (`Statements.java:34`). In Markdown, `***` after a line is a thematic break; only `=` and `-` underline. My round-1 text asked for "any line underlined by a run of one punctuation character". That was incomplete: a heading that is none drops one that is. |
| 24b | `<h2>`, `  jpf-regression`, `</h2>` over the statement | `HTML_HEADING` needs one line |
| 24c | `- jpf-regression`, a blank line, `  - Most of the programs are under the GPL.` | the nested list belongs to the item (CommonMark), but a list-item line gets no loose label (`Statements.java:113`) |
| 24d | `jpf-regression` over `=` | `SETEXT` needs two characters; CommonMark takes an underline of any length |
| 24e | `jpf-regression`, `programs`, `---------` | a setext heading spans its paragraph; the adapter takes "programs" alone |
| 24f | `**jpf-regression.** Most of the programs are under the GPL.` | a run-in heading. The cut after it leaves the second sentence alone. At the least it cannot be told what the GPL is given to. |
| 24g | `- jpf-regression. Most of the programs are under the GPL.` | an item's later sentence gets the label only when the first ends in ":" (`firstLabel`) |
| 24h | `Set \| License`, `--- \| ---`, `jpf-regression \| MIT. Some programs are under the GPL.` | `TABLE_ROW` needs a leading pipe; GFM makes the outer pipes optional |
| 24i | `README.adoc`: `= Verification Tasks`, `== jpf-regression`, then the statement | read as Markdown; `==` is an AsciiDoc section title |
| 24j | `README.org`: `* Verification Tasks`, `** jpf-regression`, then the statement | read as Markdown; `**` is an Org heading |

### G3. A license named in words that no table holds (`Mentions`, `LicenseNames`)

Each of these is taken (MIT covering file):

| Tree | Where | Text | Why it passes |
|---|---|---|---|
| 25a | the set's README | "These programs are EUPL-licensed." | a catalog name may not end at `-`; a bare "licensed" is none of `PROSE_UNCLEAR`'s shapes |
| 25b | the set's README | "These programs are distributed under the terms of the EUPL." | `under` + a capital only; "the terms" is lower case |
| 25g | the set's README | "These programs are EUPL." | no family name for the EUPL, as "the GPL" has one |
| 25d | the set's README | "These programs are CC BY 4.0." | the catalog has `CC-BY-4.0` and the long name only |
| 25e | the set's README | "These programs are [EUPL v1.2](https://joinup.ec.europa.eu/page/eupl-text-11-12/)." | the SPDX list's URL with a final slash is not the catalog's key (`LicenseNames.urlKey`) |
| 25h | the set's README | "Terms for these programs: https://eupl.eu/1.2/en/" | a URL is unclear only after "under" or with `licen` in it |
| 25c | the header | "// Copyright 2019 Someone. Distributed under the EUPL v1.2." | a strict text is unclear only on `licen` |
| 25f | `pom.xml` | `<name>EUPL v1.2</name>` in `<licenses>` | the tags are removed, then as 25c |
| 25i | `Main.java.license` | "These files are under the EUPL." | as 25c |
| 25j | `MANIFEST.MF` | `Bundle-License: https://joinup.ec.europa.eu/collection/eupl/eupl-text-eupl-12` | as 25h |

### G4. The two kinds of statement, in other words (`Mentions.withheld`)

The set's README unless said; each is taken:

| Tree | Text | The kind |
|---|---|---|
| 26a | "These programs are unlicensed." | the license is not given |
| 26b | "The license of these programs is unspecified." | not given |
| 26c | "These programs come without a license." | not given |
| 26d | "Nobody knows the license of these programs." | unknown |
| 26e | "The license of these programs is TBD." | not given (the `tbd` pattern needs it right after "license") |
| 26f | "Do not share these programs." | may not be redistributed ("share" is in no list) |
| 26i | "Sharing these programs is not allowed." | may not be redistributed |
| 26g | "Commercial use of these programs requires the consent of the authors." | only with a permission no covering file gives ("use" is not in `COPYING`) |
| 26h | the header: "This file may only be used for research." | only with a permission the MIT does not withhold |

### G5. By-path files (`Rule3.licenseRef`, `ByPath.debian`)

- **27a.** The `LicenseRef-in-text-file` text "The license can be found in a file named LICENSE.txt or README.md in the respective directory." adds nothing by the adapter's reading. `isLicenseFileName("license.txt or readme.md")` is true, because `LicenseFiles.NAME` takes any tail after a dot. The text points to a README too: it says more, so the code is unclear.
- **27b.** `.reuse/dep5`: `Files: java/jpf-regression/*`, `License: MIT`, `Comment: Some of these programs are under the GPL.` Only the first line of `License` is read (`ByPath.java:84`). The entry for the files gives the GPL to a share of them.
- **27c.** The same, with the GPL sentence as the License field's text (a continuation line).

### G6. The gate's check of the record (`Rule3Record.check`)

Each of these passes (`licenses check` exit 0):

| Record | What it shows | Where the check misses it |
|---|---|---|
| r11 | case 1, "Most of the programs are under the GPL, as is the code." | `UNBOUND` holds the plain words, and `SHARE_SUBJECT` reads the subject only (G1) |
| r12 | case 1, "…, as is the Tcl code." | `shareWords` erases "Tcl" as a license name |
| r13 | case 2 in `java/README.md`, path `jpf-regression`, "The programs in `jpf-regression/` are under the GPL." | the path is not resolved against the text's directory, as rule 3 resolves it; resolved, it holds the copied file |
| r14 | case 2 in `README.md`, path `c`, "The programs in `java/jpf-regression/` are under the GPL." | the check does not read the paths the recorded statement names |
| r15 | a `LicenseRef` whose text is 27a's | as 27a |

## R2.5 What would close the classes (for round 3, the last; PLAN §11.8)

These are suggestions; the design is the builder's. Probe each against the set, because a fix that adds shapes can loosen (24m).
- **G1 and G6, case 1.** Match the whole statement, before any erasure, against a closed grammar: a quantity subject, `are`/`is`, `[licensed] under`, a license phrase, and the end. The license phrase is the names `Mentions` found, joined by `,`, `or` and `and`, and may open with the pin's "an open-source license such as". Nothing else may stand in it. The record check needs its own copy of the same grammar.
- **G2.**
  - A line that the adapter is not sure is a heading may add a heading but never drop one.
  - Give case 1 only where everything above the statement is a shape the adapter reads with certainty, and make it unclear otherwise. That means a `README.md` (or `README`) with only ATX headings, prose, top-level list items, pipe-led table rows, and HTML comments that hold no `#` or punctuation-only line. The statement sits in a paragraph whose earlier pieces are sentences, not a label such as `**jpf-regression.**`.
  - The pin's README up to line 51 is of that kind: a comment of SPDX lines, ATX headings, prose, one list, a bold line.
- **G3.** No catalog of exact strings holds "its identifier, its name, its URL". Two directions:
  - Match each identifier's stem with any separator and any version or `-licensed` (`EUPL`, `EUPL 1.2`, `EUPL v1.2`, `CC BY 4.0`). Stems that are words or languages need a version or a license word beside them: the pin's root README names Python as a language, and `Ruby` and `TCL` are identifiers already (N2).
  - Make "under the terms of", and any URL the catalog does not resolve, unclear in a license field or a statement that holds the files.
- **G4.** Invert the test.
  - A statement with a word of license in any form (`unlicensed` included) that names no license names nothing only when it matches a closed list of shapes that say something else, such as the pin's "different licenses, which are specified …". Otherwise it is unclear.
  - A verb of use, copying, sharing, publishing, selling or modifying with a word of restriction is unclear. Words of restriction include "not", "no", "only", "without", "requires", "permission", "consent", "allowed" and "agreement".
  - The covering license's own notice stays excluded as a whole: the pin's header is the Apache notice, with "WITHOUT WARRANTIES" and "required by applicable law".
- **G5.**
  - The name after "a file named" is one file name.
  - Every field of a matching `Files` paragraph other than `Files` and `Copyright`, and every continuation line of `License`, is text that may name a license. The pin's dep5 has none, and its `Copyright: unknown` names no license.
- **G6, case 2.** Resolve each path the recorded statement names, and each recorded path, against the text's directory and the root. Fail when one holds the copied file.

A much narrower adapter is within the words: it must take the pin's 104 and this set's `must` trees, and may skip the rest as unclear.

## R2.6 Notes (narrower, not red)

- **N1.** The withholding check reads "COPYRIGHT" as a verb of copying (`COPYING` is `copy\w*`). So a BSD or MIT warranty disclaimer ("BUT NOT LIMITED TO") counts as withholding. On the pin this adds "also" reasons to the `algorithms` rows of `SKIPPED.md`; their first reasons are unchanged. A program with a BSD or MIT header in full under the same covering license would be skipped.
- **N2.** Catalog identifiers that are words or languages (`Ruby`, `TCL`, `Vim`, `curl`, `JSON`, `Jam`, `Fair`, `Intel`) are read as license names. 23g, "Most of the Ruby programs …", is skipped as "names Ruby, GPL". That is narrower; erased from a residue, the same words loosen (23b).
- **N3.** 28d is "narrower": `Gives.trim` strips the leading `..` of a backticked `../../c/`, so the path reads as one that upstream does not hold.

## R2.7 The pin

`bin/achates adapt --upstream build/rv8d/fetch/sv-benchmarks --out build/rv8d2/adapted --all-reasons` on round 1's fetch (`4722a2ae`) gives **104 adapted, 217 skipped**, 94 s. Every copied file is byte-identical to round 1's output. `SKIPPED.md` differs only in the "also" reasons of 23 `algorithms` rows (N1); every first reason is the same. `tools/pin8d.py` on the new output: **104 programs, 0 FAIL.** The texts read and the two recorded entries are those of round 1 (section 4).

## R2.8 What I tried that did not break it

- Round 1's 123 trees and 11 records, unchanged (R2.1).
- **Case 1:**
  - "…, as are the license files" (unclear; its record r16 fails too);
  - "…, as are those in `java/`";
  - "Most of the Ruby programs …";
  - two shares, the second under the covering license (taken, with its record).
- **Case 2:**
  - "…, as is the code";
  - a backticked path with a space;
  - a `..` path to the set (each skipped);
  - `../../c/` from the set's README (narrower, N3).

  Reading `PATH_SUBJECT` against `Gives.name` and `targetHolds` found no other opening. A word of quantity, a negation or "the others" beside the paths now fails `PATH_SUBJECT` (round 1's 9i to 9m).
- **Not filed, because the words do not decide them:** a heading inside a list item (`- Notes:` then `  # Overview`), and an ordered nested list (24c's twin). They are the same mechanisms as 24a and 24c.

## R2.9 The gate, once (at `375c4543`, this round's verdict commit; load 3 to 13)

`make gate` **FAILED on this set alone: 264.4 s of 600.** `review fixtures: M4-T8d` gave `FAILED (1)`, 83.4 s wall and 27.1 CPU s, under the cap of 60. Its output has the same 44 FAIL lines as `run.sh` alone.

The pool stops at the first red set, so three steps were cancelled: `review fixtures: M3-S1`, `review fixtures: M3-T3c` and the determinism check. Every step that finished is ok:
- content hash, install, fixtures lint, build and list;
- the keyword check, the mutation runner's self-test, `make check-promise`, the lake build and `gradle build`;
- the build of generated code (97.1 s);
- `conformance --profile quick`, `diff --profile quick`, `coverage`, and the licenses of the public fixtures;
- the review sets `M1-S1` (36.4 CPU s), `M3-D2spike` (53.1), `M3-T12` (25.3), `M3-T6` (21.3) and `M4-T3a` (45.0), each with factor 1.00.

The set still needs no place in `TIMED_REVIEW_SETS`: it has no wall-clock limit.

## R2.10 For round 3

The fixes are the builder's, on this branch. `run.sh` must be green with no tree changed; a non-must tree may turn "narrower". Round 3 is the last: without agreement the status becomes `rejected (three rounds)` and the current version stays (PLAN §11.8). Round 3 will again add trees of the same classes.

## Round 3 request (builder, 2026-10-06)

Fixed G1–G6 with complete statement grammars before name erasure, conservative
scope handling for uncertain formatting, identifier and family spellings,
strict unknown-license prose and broader permission checks, single-file
`LicenseRef` pointers, all relevant dep5 fields and continuation text, and an
independent record check of both path resolutions and paths in the statement.

The unchanged review set passes **232 checks, 0 FAIL, 2 permitted narrower
skips**. The pin still produces **104 adapted, 217 skipped**; all 104 records
pass `licenses check`, and copied directories are byte-identical to round 2.
All 382 adapter/license/CLI tests pass; final `make t0` passes in 5.2 s.

The single foreground `make gate` failed **only over budget, 603.3 s of 600**:
every completed step passed; determinism, M4-T3a, M3-T6 and M3-T3b were cut,
and this set's pool slot never started. Its standalone run above passed.
Not rerun, as the session rules require. Full table and timings:
`docs/runs/M4.md`, “M4-T8d round 3”. Fixtures and promise package unchanged.
Requesting the reviewer's final round 3; the operator's merge gate must be green.

# M4-T8d, the reviewer step, round 3

**Reviewer**, 2026-10-06, on branch `M4-T8d` at `58d7ca08` (`main...HEAD` from `83248b37`), as rounds 1 and 2. The session ran on Opus 5.5 (`claude-opus-5-5`) again; `agents/models.toml` names `fable` for the reviewer. Either way it is not the builders' model.

**Read:** the round-3 request above; `git diff 1dab4d70..58d7ca08` on the code: `frontend/adapter` (`ByPath`, `Gives`, `Licensing`, `Mentions`, `Rule3`, `Statements`) and `frontend/license` (`LicenseNames`, `Rule3Record`). **Not read:** the builder's notes (`docs/notes/M4-T8d-round3-fixes.md`) and the diff's changes to `docs/licenses.md` and `docs/runs/M4.md`. The builder did not touch the set.

**The property** is round 1's (section 1).

## R3.1 Round 2's findings

`bash tests/fixtures/review/M4-T8d/run.sh .` with the set as round 2 committed it: **232 ok, 0 FAIL, 2 narrower.** Every tree and record of G1 to G6 now passes. The must trees are taken with their records. The two narrower trees are permitted:
- 20g: case 1 in a root `NOTICE` (case 1 is now read only in a root `README` or `README.md`);
- 23f: "Some programs are under the GPL and some are under the MIT."

## R3.2 What is filed

Round 3 adds **41 trees** (groups 29 to 32 of `cases.py`) and **6 crafted records** (`r17` to `r22` in `tools/review8d.py`). They are new instances of the classes of rounds 1 and 2. `run.sh`'s floor rises from 198 to 245 ok lines. The set's `README.md` has a row for each group. The set now holds 211 trees and 23 records.

**On the branch:** **232 ok, 47 FAIL, 2 narrower.** That is 41 trees the words keep out and the adapter takes, plus 6 records that `licenses check` passes. The set takes **about 29 CPU s alone** (26.8 user + 1.9 sys, `nr_throttled` +1), under the cap of 60.

## R3.3 Findings (each is a red line of the set)

### H1. Headings and labels that the reader does not see (`Statements`)

Root README, MIT covering file. Each of these is taken as case 1. `certainBefore` (`Statements.java:50`) passes each one, because it judges line by line. A lazy continuation line and a container (a quote, a list item) are not line shapes.

| Tree | The README | Where the adapter misses it |
|---|---|---|
| 29a | `\| jpf-regression \|`, `\| --- \|`, then "Most of the programs are under the GPL." | GFM (spec 0.29, Tables, example 202): a line after the delimiter row is a row of the table until a blank line. Its cell is read with the header cell above it, which names the set. The adapter reads a line without a pipe as prose. |
| 29b | `> ## jpf-regression`, `> These are the regression tests of Java PathFinder.`, then the statement | CommonMark (block quotes, laziness): the last line continues the quoted paragraph, under the quote's heading. `> ##` is no ATX line to the adapter. The first sentence holds "are", so it becomes no label (`Statements.java:336`). |
| 29c | `- ## jpf-regression`, then, indented in the item, a first sentence of more than 60 characters with "is", then the statement | The item holds a heading and, under it, the statement's paragraph. `firstLabel` stops at 60 characters (`Statements.java:299`), and the first sentence holds "is". |
| 29d | ``**In `java/jpf-regression`:**``, a blank line, `- Most of the programs are under the GPL.` | The lead-in opens the sentence that the item ends. `closeProse` reads a lead-in only when its last line ends in ":" (`Statements.java:291`), not ":**". |
| 29e | ``*In `java/jpf-regression`:*`` over the same item | The same, with ":*". |
| 29f | `# Verification Tasks`, `## MIT tasks`, then the statement | The heading names a part: the tasks from MIT, or those under the MIT (a property). Either way it bounds the share, and it is no mere topic. `Rule3.statement` reads a heading through `Mentions.scan`, which erases the covering license's name (`Rule3.java:120`). What is left, "tasks", is a topic word. |

### H2. A license named in words that no table holds (`Mentions`, `LicenseNames`)

MIT covering file; each of these is taken.

| Trees | Where | Text | Why it passes |
|---|---|---|---|
| 30a to 30f | the set's README | "These programs are MPLv2." Also "EPLv2", "CDDLv1.1", "BSD3" (Cabal's identifier), "EUPLv1.2" and "WTFPLv2". | `NAMES` needs a word boundary after `MPL`, `EPL`, `CDDL`, `WTFPL` and `BSD` (`Mentions.java:41`). The stems of `LicenseNames` need a separator before the version, and forbid a letter after it (`LicenseNames.java:46`). `BSD` is no stem. |
| 30g | the set's README | "These programs are GPLed." | the same: "GPL" followed by "ed" |
| 30h | the set's README | "These programs are G­PL." (`G\u00adPL` in `cases.py`), with a soft hyphen (U+00AD) inside, which is not shown | `normalize` maps spaces only. Round 1's 21f was no-break spaces. |
| 30i, 30j | the set's README | "See https://eupl.eu/1.2/en/ for these programs." and the EU's page of the text (`joinup.ec.europa.eu/collection/eupl/eupl-text-eupl-12`) | A URL the catalog does not know is unclear only with `licen` in it, or with "under", "terms" or `licen` before it (`Mentions.java:224`). |
| 30k, 30l, 30m | the header | "// Copyright 2019 Someone. Distributed under the MPLv2." Also "… GPLed." and "… See https://eupl.eu/1.2/en/". | A strict text is unclear only on `licen` (`Mentions.java:271`). |
| 30n, 30o | `pom.xml` | `<licenses><license><name>MPLv2</name>…` and `…<url>https://eupl.eu/1.2/en/</url>…` | The tags go before the scan (`Licensing.java:157`), and `<licenses>` goes with them. The name or URL is then read with no word of license around it. |
| 30p | `Main.java.license` | "These files are MPLv2." | as 30k |

### H3. The two kinds of statement, in other words (`Mentions.withheld`)

The set's README unless said; each is taken.

| Trees | Text | Why it passes |
|---|---|---|
| 31a to 31g | "These programs cannot be redistributed." Also "can't be redistributed", "mustn't be copied", "Please don't redistribute these programs.", "Never redistribute these programs.", "Redistribution of these programs is disallowed." and "Redistributing these programs is illegal." | `RESTRICTION` (`Mentions.java:82`) has "not" as a word, and not "cannot", "can't", "mustn't", "don't", "never", "disallowed" or "illegal". The phrases of `WITHHOLDS` need "can not" or "may not". |
| 31h, 31i | "Redistribution of these programs needs the authors' approval." Also "Ask the authors before you redistribute these programs." | only with a permission that no covering file gives. "needs", "approval", "ask" and "before" are in no list. |
| 31j | "These programs are for internal use only." | `fileUse` (`Mentions.java:121`) needs "use of …" or "… used". `COPYING` has no "use". |
| 31k | "The terms of these programs are unknown." | the second kind. `UNKNOWN` is read only with `licen` (`Mentions.java:130`). |
| 31l, 31m, 31n | the header: "This file cannot be redistributed.", "ACME internal use only." and "For academic use only." | as above |
| 31o | `Main.java.license`, after `SPDX-License-Identifier: MIT`: "This file cannot be redistributed." | as 31a |

### H4. By-path files (`ByPath.debian`, `ByPath.reuse`)

- **32a.** `.reuse/dep5`: `Files: java/jpf-regression/*`, `License: MIT` with no text, then a stand-alone paragraph `License: MIT` whose text is "Some of these programs are under the GPL." Debian's form puts the text of a short name there when the field has none. So the entry's license text gives the GPL to some of the files. `debian` keeps only paragraphs with `Files` (`ByPath.java:100`). Round 2's 27c was the same text as a continuation line.
- **32b.** `REUSE.toml`: an annotation for `java/jpf-regression/**` with `SPDX-License-Identifier = "MIT"` and `SPDX-FileComment = "Some of these programs are under the GPL."`. `reuse` reads only `path` and `SPDX-License-Identifier` (`ByPath.java:174`). Other keys are dropped without being read. This is 27b's class in the other form: round 2's fix reads the other fields of a dep5 paragraph only.
- **32c, 32d.** A dep5 whose lines end in CR alone, and a paragraph whose field reads `Files : java/jpf-regression/*`. Each has an entry that gives the GPL. `debian` splits on LF only, and it drops a line that is neither a field nor a continuation. So it finds no entry, where the words make it unclear: "Where it cannot be told whether an entry is for a file to be copied, the code is unclear." `reuse` throws `Unreadable` on the like.

### H5. The gate's check of the record (`Rule3Record.check`)

Each of these passes (`licenses check` exit 0):

| Record | What it shows | Where the check misses it |
|---|---|---|
| r17, r18 | case 1, the pin's kind of statement, read with `["Ruby tasks"]` or `["OpenSSL tasks"]` | `shareWords` erases license identifiers from `readWith` before the topic test (`Rule3Record.java:391`). A language ("Ruby") or a bundled project ("OpenSSL") bounds the share. |
| r19 | case 1 from `pom.xml` | Case 1 is a README, `COPYRIGHT` or `NOTICE` statement. Metadata contradicts wherever it names such a license. The check never ties a case to the kind of text. |
| r20 | a `LicenseRef` that adds nothing, from `README.md` | Only an entry of a by-path file is read through `LICENSES/`. In a README, `LicenseRef-x` is a license that no covering file states. |
| r21 | case 2 from the copied file's header | The header contradicts wherever it names such a license. |
| r22 | case 2, ``"The programs in `c/` are under the GPL."``, read with `["jpf-regression"]` | Read with its heading, the statement names the set's directory by name (rule 3: "A file or directory name names every file or directory of that name"). That directory holds the copied file, whose path shows it. The check takes a name from `readWith` as a path only with a "/" or backticks (`Rule3Record.java:412`). |

## R3.4 Why it still leaks

Round 3's fixes close round 2's trees as round 2's closed round 1's: each adds the trees' shapes to a list on the taking side.
- `FAMILIES` adds separators.
- `RESTRICTION` and `UNKNOWN` add words.
- `SETEXT`, `HTML_HEADING`, comments and `<pre>` add shapes.
- `certainBefore` adds a list of line shapes.
- `ByPath` adds dep5 fields.

The one test that is inverted holds: `harmlessLicenseProse` takes a README statement with a word of license only if it is a shape on a closed list. No tree of this round with `licen` in a README statement got through. Every finding above is a text without such a word:
- a license's name or URL that no table holds;
- withholding or "unknown" in words that no list holds;
- a container or lazy line that the line-shape list cannot see;
- a field or form that the reader drops;
- a check that does not tie a case to its place.

## R3.5 The verdict: rejected, three rounds (PLAN §11.8)

This is round 3, and builder and reviewer still disagree: 47 red lines of the set. By PLAN §11.8, **the change is rejected and the current version stays:** `main`'s adapter, which reads rule 3 as M4-T8b left it. `STATUS.md` records the disagreement under "Needs a human". M4-F2 waits for M4-T8d.

The set stays on this branch, red. A later attempt can reuse it as it stands, with no tree changed, as M3-T13d reused M3-T13a's set.

**For whoever plans the next step.** These directions are not probed (no round 4 follows):
- *Names, URLs and the two kinds.* Invert the tests, as `harmlessLicenseProse` inverted the word of license. Take a text that applies to the files only when each of its sentences is a shape on a closed list of harmless shapes, and make anything else unclear. Such a text is a statement of the set's or `java/` README, a header, metadata, or a `.license` or by-path text. The pin needs few shapes: the Apache notice in the headers, the SPDX lines, the root README up to line 51, `java/README.md` and the set's `README.txt`.
- *Headings.* Read the README by CommonMark's and GFM's block structure (containers, lazy lines, tables), or give case 1 only when the statement's paragraph begins after a blank line, outside any container, and every block above it is one the reader parses with certainty.
- *By-path files.*
  - Read dep5 strictly: a line that is neither a field nor a continuation, or a file with CR line ends, is unclear. Read the stand-alone `License` paragraphs of the short names that a matching entry uses.
  - Read every key of a matching `REUSE.toml` annotation as text.
- *The record's check.*
  - Tie case 1 and case 2 to a README, `COPYRIGHT` or `NOTICE` path, and a `LicenseRef` to a by-path path.
  - Erase no identifier from `readWith`.
  - Read the names in `readWith` and in the statement against the components of the copied file's path.

## R3.6 The pin (part 3 of the step)

`bin/achates adapt --upstream build/rv8d/fetch/sv-benchmarks --out build/rv8d3/adapted --all-reasons` on round 1's fetch (`4722a2ae`) gives **104 adapted, 217 skipped**, 177 s at a loaded host.
- Every copied file is byte-identical to round 2's output.
- `SKIPPED.md` differs only in the "also" reasons of some `algorithms` rows (N1 of round 2). Every first reason is the same.
- `tools/pin8d.py` on the new output: **104 programs, 0 FAIL.**
- `licenses check` on the 104, copied into a scratch root: 104 programs, 0 failing.

The texts read and the two recorded entries are those of round 1 (section 4).

## R3.7 What I tried that did not break it

- **Round 2's set, unchanged** (R3.1).
- **Case 1's statement grammar** (`shareSubject` with `licensePhrase`, and the check's `completeShare`) held. The record "…, as is the MPLv2 code." is failed by the check.
- **Probes the adapter skips:**
  - a lead-in that ends in ": " with a space;
  - "CC-BY-SA";
  - "GPL" with a zero-width space after it;
  - "LGPLv2.1+";
  - "Permission is hereby granted to copy these programs for research only.", in the set's README and in the header (the matcher's `GRANT` block, unclear);
  - "It is not known under which terms these programs may be copied.";
  - `LicenseRef` texts that point to "a file named NOTICE" or "README.txt" (the record with NOTICE is failed too);
  - a `REUSE.toml` path that names the set's directory with no glob;
  - `**/Main.java` in `java/REUSE.toml`;
  - a dep5 `Disclaimer` field.
- **Not filed, because the words do not decide them:**
  - a GFM row without pipes after a body row that names the set, under the header "Set | Notes". The cell above it in its column is the body row's. Whether earlier rows count was left open in round 1.
  - a dep5 header paragraph's `Comment` that names the GPL for the set. The words call only `Files` paragraphs entries (round 1).
- **Not filed, because the mechanism is already filed:** case 2 under a quoted heading "jpf-regression" with a lazy line (taken; the mechanism of 29b).
- **Not run:** `--deep`. Round 1 showed the one-JVM and per-job outputs equal, and the driver did not change.

## R3.8 The gate, once (at `99696b0b`, this round's verdict commit)

`make gate` (detached, waited for in the foreground): **FAILED only over budget, 603.4 s of 600**, exit 2. The host was loaded: the probe's factor was 2.98 to 3.83 throughout (quiet CPU 1.9 s), against 1.00 in rounds 1 and 2. Not rerun, as the session rules say.

- **Every step that finished is ok:**
  - content hash, install, fixtures lint, build and list, the keyword check, the mutation runner's self-test, `make check-promise`, the lake build and `gradle build`;
  - the build of generated code (174.9 s);
  - the determinism check (359.0 s, 186.5 CPU s);
  - `diff --profile quick` (87.8 s);
  - `coverage`, and the licenses of the public fixtures;
  - the review sets `M3-T12` (18.8 CPU s judged), `M3-T3c` (31.0) and `M4-T3a` (27.9), each at factor 3.37.
- **Cut at their slices (`OVER BUDGET`):** the review sets `M1-S1` (177.0 s), `M4-T8d` (20.6 s, 5.6 CPU s), `M3-T6` (130.8 s) and `M3-T3b` (183.8 s). `M2-T1a` never started.

So this set's slot never reached its verdict. Run alone (R3.2), it is red: 47 FAIL lines, about 29 CPU s, under the cap of 60. It still needs no place in `TIMED_REVIEW_SETS`: it has no wall-clock limit.
