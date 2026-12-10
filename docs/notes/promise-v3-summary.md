# Promise package v3: `licenses.md` rule 3 — what changes, sentence by sentence

For the person, before approving v3 (M4-T8c; decision "M4-T8c"). Written by the architect on branch `M4-T8c`, 2026-10-06, from your answer (b) of 2026-10-05 (about 18:40) to M4-T8b's "Needs a human" entry (decision "M4-T8b", item 6). One file changes: `docs/promise/licenses.md`. v1 of that file, which you approved on 2026-10-04 and which v2 left unchanged, stays the promise on `main` until you approve v3.

**Round 2** (2026-10-06, after both reviews; your "yes" of 2026-10-05, about 20:00): **section 8.** Sections 2 to 7 describe the draft that the two reviews read, and their quotations of rule 3's paragraphs are of that draft; section 8 gives what round 2 changed, finding by finding, and the pin rechecked.

## 1. How to read

1. This note, about 10 minutes. Section 2 is the change in one paragraph, section 3 each changed sentence, section 4 the check against M4-T8b's data, section 5 a GPL program in a mixed tree, section 6 what newly passes and what still fails, section 7 two points for you.
2. The diff: `git diff main...M4-T8c -- docs/promise/`. Only `licenses.md` changes: its opening line, rule 3's lead sentence, and two paragraphs added under rule 3's list.
3. The two reviews, each written without reading the other: `docs/reviews/promise-v3.md` (the reviewer) and `docs/reviews/promise-v3-second.md` (the second opinion). Do not approve before both exist.
4. Round 2: section 8 of this note, and the two quick checks, one after the other (`docs/reviews/promise-v3-r2.md`, `promise-v3-second-r2.md`): each confirms only whether its own findings are closed by the text.
5. Then approve on the branch (the line is in `plan/M4-tasks.md`, "Commands"), and `ops/finish M4-T8c`. Or ask for round 3.

**What waits for it.** M4-T8d (builder, then a reviewer step since round 2) brings the adapter's rule-3 check to the new words, and M4-F2 waits for M4-T8d. Nothing else of M4 waits for v3.

## 2. The change in one paragraph

Rule 3 lists three kinds of text that may not name a license other than one a covering license file states: the header of a copied file, a README, `COPYRIGHT` or `NOTICE` file on the way from the root down to the files, and the package metadata. v1 applied that to every word of a README. So the root README of SV-Benchmarks, which says "Most of the programs are under an open-source license such as Apache 2.0 or GPL", skipped every program of the repository. v3 keeps the three places and the rule for headers and metadata as they are. A README, `COPYRIGHT` or `NOTICE` file now contradicts only where it states another license *for the files being copied*: by naming them, a directory that holds them, or the whole tree or project. "This project is licensed under X" still contradicts. A statement about a part that it does not name, where it names no directory that holds the files and not the jar, states no license for these files and does not contradict, and neither does a statement about a named part that does not hold them. Where it names such a directory or the jar ("some of the programs in this directory are under the GPL", in a README of a directory that holds them), it contradicts: your answer "Block it" to section 7, point 1. Where it cannot be told which of these a statement is, the code is unclear and is skipped, as every unclear case is.

## 3. Each change

**The opening line.**
- *Old:* "Draft v1: M3-T9a, revised by M3-T9c after the two reviews, by M3-T9d after their second round, and by M3-T9e after their third (architect, 2026-10-03). The person approves it with the rest of v1 at M3-S3. Until then the gate only warns, and nothing here is promised yet."
- *New:* "**Version 3** (M4-T8c, architect, 2026-10-06): rule 3 reads a README, `COPYRIGHT` or `NOTICE` file only where it states a license for the files, decision "M4-T8c". It is a `DRAFT` until `docs/promise/APPROVED.lock` holds this file's hash, and the promise from then on. Until then v1, which the person approved on 2026-10-04 and which v2 left unchanged, is the promise. `docs/notes/promise-v3-summary.md` gives each change, old and new. v1: M3-T9a, revised by M3-T9c …, by M3-T9d … and by M3-T9e … (architect, 2026-10-03)."
- *Why:* the old line had been false since your approval of v1 (the v2 second opinion noted it, `docs/reviews/promise-v2-second-r2.md`). The new one is true before and after the approval, as v2's lines are.

**Rule 3's lead sentence.**
- *Old:* "None of these may name a license other than one that a covering license file states:"
- *New:* "None of these may name a license other than one that a covering license file states (*such a license*), except where the two paragraphs below the list allow it in a README, `COPYRIGHT` or `NOTICE` file:"
- *Why:* without the exception, the lead would still forbid a README to name the GPL anywhere, and the new paragraphs would contradict it. The term *such a license* lets the paragraphs refer to it.

**Rule 3's list.** Unchanged: the header of a file to be copied; the README, `COPYRIGHT` and `NOTICE` files at the root, on the way down, and in a jar; the package metadata.

**New paragraph 1** (who contradicts, and for which files):
> The header and the package metadata contradict wherever they name such a license. A README, `COPYRIGHT` or `NOTICE` file contradicts only where it states such a license for the files to be copied (for a library, the class files to be evaluated), that is, where it gives it as the license of:
> - the files themselves, by name or path;
> - a directory that holds them, directly or in a directory below it ("these programs" or "this directory" in a file names the directory the file is in);
> - or the whole upstream tree or project: "this project is licensed under X" states X for every file of it, so it contradicts unless a covering license file states X.

- *Why:* your answer, in the three cases you named. The first sentence says in so many words that headers and metadata stay as they were. "Directly or in a directory below it" makes `java/` a directory that holds `java/jpf-regression/X/Main.java`, so "the programs in `java/` are under the GPL" contradicts. "These programs" in a set's README is the set, so it contradicts too. "For a library, the class files to be evaluated" is rule 1's own pairing, so the same reading holds for an M7 jar.

**New paragraph 2** (what does not contradict, and what is unclear):
> A statement about a part of the tree (or of the jar) that it does not name, where it names no directory that holds the files and not the jar ("Most of the programs are under an open-source license such as Apache 2.0 or GPL"), states no license for these files and does not contradict. Neither does a statement about a part that it names and that does not hold them. A statement about a part that it does not name, where it names a directory that holds the files or the jar ("Some of the programs in this directory are under the GPL", in a README of a directory that holds them), counts as giving that license as the license of that directory or jar, and contradicts. Where a README, `COPYRIGHT` or `NOTICE` file names a license that no covering license file states, and it cannot be told whether it states it for these files, the code is unclear.

- *Why:* the first sentence is your answer (b), with SV-Benchmarks' own sentence as the example, narrowed by your answer "Block it" to section 7, point 1: it holds only where the statement names no directory that holds the files, and not the jar. The second follows from paragraph 1: "the programs in `c/` are under the GPL" is about other files. The third is that answer: such a statement contradicts. It says so in words because paragraph 1 makes a README contradict *only* in its three cases, and "some of the programs in this directory" gives the GPL to a part of the directory, not to the directory; with the phrase alone, the statement would have left the first sentence and still not contradicted. It counts as giving the license of the directory (paragraph 1's second case) or of the jar (the third: for a library evaluated from its jar, upstream is the jar). The fourth keeps the rule mechanical (section 2 asks for that) and safe: a statement such as "the programs taken from JBMC are under the GPL" names a part by its origin, and no tool can tell from the words whether a given file is in it, so the code is skipped. The sentence asks this only of a license that no covering file states. A README that names only the covering file's license never needs it, so nothing that v1 takes becomes unclear.

**Not changed:** section 1 (the allowlist), rule 1, rule 2, rules 4 to 6, sections 3 and 4. Rule 4's "one of the places of rule 3", where upstream may state a choice, still means the same three places.

**v3 takes everything v1 takes.** A README that passed v1 named no license other than a covering file's, so it passes paragraph 1 and never meets paragraph 2's last sentence. The only programs whose verdict changes are those that v1 skipped for a README, `COPYRIGHT` or `NOTICE` statement, and only when the statement is about a part it does not name and names no directory that holds them (and not the jar), or about a named part that does not hold them.

## 4. The check against M4-T8b's data

SV-Benchmarks at the pin (`versions.toml` `[sv_benchmarks]`, commit `4722a2ae`; `docs/notes/adapter-svcomp.md`, `docs/licenses.md` section 4). The texts of rule 3 on the way down to a program of the three sets, read under v3:

| File | What it says about licenses | Under v3 |
|---|---|---|
| `README.md` (root) | "SPDX-License-Identifier: Apache-2.0" (in its own header comment); "The programs are under different licenses, which are specified either via a file `LICENSE*.txt` in the same directory, or via a comment in the program header. Most of the programs are under an open-source license such as Apache 2.0 or GPL." | Apache-2.0 is stated by `jpf-regression`'s covering file, so the SPDX line contradicts nothing whatever it is about. The first sentence names no license. The second names the GPL for "most of the programs", a part it does not name, and names no directory: no contradiction. |
| `java/README.md` | "SPDX-License-Identifier: Apache-2.0" | As above. |
| `java/jpf-regression/README.txt` | where the programs come from; no license | Nothing. |
| `java/jbmc-regression/README.txt` | where the programs come from; no license | Nothing. |
| `java/algorithms/README.txt` | "(license inside each file)"; no license named | Nothing. |

No task directory of the three sets holds a README, `COPYRIGHT`, `NOTICE` or metadata file. Rechecked on the pin after the revision of paragraph 2 (your answer "Block it", section 7, point 1): these five are the only README, `COPYRIGHT` or `NOTICE` files at the root, in `java/` and anywhere in the three sets; the only statements in them that name a license are the two SPDX lines (Apache-2.0) and the root's sentence about "most of the programs", which names no directory. So the table below does not change: `jpf-regression` has 104 tasks (`.yml` files), its `LICENSE.Apache-2.0.txt` covers them, and every `.java` file of it names Apache and none names another license.

| Set | Programs | v1 (M4-T8b's run) | v3, by the words |
|---|---|---|---|
| `jpf-regression` | 104 | 0 taken: the root README alone, on every one | **104 taken.** Rule 1: `java/jpf-regression/LICENSE.Apache-2.0.txt` covers each (a link into `LICENSES/`, inside the tree). Rule 2: Apache-2.0, listed. Rule 3: every header is the NASA Apache-2.0 notice and names nothing else, and the READMEs contradict nothing (above). Rule 4: `SPDX: Apache-2.0`. M4-T8b's stand-in run without the root README wrote these 104, each compiling under `javac` and `ecj`, with `achates licenses check` ok. |
| `jbmc-regression` | 177 | 0: 173 rule 2 (`LICENSE`, 4-clause BSD, matches no listed license), 4 `MULTI_FILE` | **0, the same reasons.** Rule 2 skips them before rule 3 is read; their headers ("license: 4-clause BSD") would also contradict under rule 3, which v3 does not change for headers. |
| `algorithms` | 40 | 0: 36 rule 2 (no license file in the set, so the root's `LICENSE.Apache-2.0.txt`, `LICENSE.GPLv2.txt` and `LICENSE.GPLv3.txt` all cover them, and the GPL texts are not listed), 4 `MULTI_FILE` | **0, the same reasons.** Their headers would also contradict: 31 hold a BSD text and 4 the AGPL (`Trie-*`), licenses that no covering file states. |

These are readings of the words, not runs. The adapter still applies v1, and M4-T8d's acceptance runs it on the pinned tree under v3 (section 4's table is what it must give).

## 5. A GPL program in a mixed tree, under rules 1 to 3

A tree that holds programs under listed and unlisted licenses, like SV-Benchmarks. A GPL program meets:

1. **Its own GPL license file, or one in the nearest ancestor that has one.** Rule 1 passes; rule 2 skips it, because the GPL text matches no listed license. A tree's root GPL files reach every program whose set has no license file of its own, so in SV-Benchmarks only a set with a listed license file of its own can pass. This is `algorithms`; its four `Trie-*` programs carry the AGPL in their headers and are skipped by rule 2 first.
2. **A listed license file covers it, and its header names the GPL.** Rules 1 and 2 pass; rule 3 skips it on its header. Unchanged by v3.
3. **A listed license file covers it, and a README names the GPL for it:** for the file, for a directory that holds it ("the programs in `jpf-regression` are under the GPL", or "these programs …" in that set's README), or for the whole tree ("this project is licensed under the GPL"). Rule 3 skips it, under v1 and v3. So it does, under v3, where a README of a directory that holds it states the GPL for a part of that directory that it does not name ("some of the programs in this directory are under the GPL"; your answer to section 7, point 1).
4. **The package metadata names the GPL.** Rule 3 skips it. Unchanged.
5. **A listed license file covers it, its header names no other license, and the only text that names the GPL is a statement about a part it does not name, which names no directory that holds it, and not the jar** ("most of the programs are under … GPL"). v1 skipped it; **v3 takes it under the covering license file.** This is the case v3 newly lets through, and its cost: if upstream marked a GPL program only in such a sentence, it would be copied under the listed license. In SV-Benchmarks the same README says that a program's license is given "either via a file `LICENSE*.txt` in the same directory, or via a comment in the program header", and rules 1 to 3 read both. So the sentence summarizes marks that the rules already read.
6. **A README names the GPL for a part named by something other than a path** ("the programs taken from JBMC"). Unclear, skipped.

## 6. What newly passes, and what still fails

**Newly passes:** a program or a library that v1 skipped only because a README, `COPYRIGHT` or `NOTICE` file named another license in a statement about a part of the tree it does not name, which names no directory that holds the files and not the jar, or about a named part that does not hold the files. On the pin, the 104 programs of `jpf-regression`.

**Still fails, as under v1:**
- no covering license file (rule 1), or a covering file that is not a listed license (rule 2), as in `jbmc-regression` and `algorithms`;
- a header that names another license, and package metadata that names one (rule 3, unchanged);
- a README, `COPYRIGHT` or `NOTICE` file that states another license for the files, for a directory that holds them, or for the whole tree or project, or for a part that it does not name of a directory that holds them or of the jar;
- an expression that is not taken under rule 4, a public-domain statement that is not `CC0-1.0` or `Unlicense` (rule 5), an M7 dependency that is not clear (rule 6);
- anything the tools cannot decide, now including a README statement that names another license for a part whose bounds cannot be told.

## 7. Two points for you

1. **"Some of the programs in this directory are under the GPL." Answered: "Block it"** (you, 2026-10-05, about 19:00). The question was: a statement about an unnamed part of a directory that holds the files (or of the jar) is, by your words of answer (b), a statement about an unnamed part of the tree, and the first draft let it pass, though its smaller scope makes it likelier that the file being copied is in that part. What it changed, in paragraph 2 only:
   - its first sentence gains the phrase proposed here, "where it names no directory that holds the files and not the jar": the root README's "Most of the programs are under … GPL", which names no directory, still does not contradict;
   - a new third sentence says that such a statement, where it names a directory that holds the files or the jar, counts as giving the license of that directory or jar, and contradicts. The phrase alone would not have done it: paragraph 1 makes a README contradict *only* where it gives a license to the files, to a directory that holds them or to the whole tree, and a part of a directory is none of them, so the statement would have left the first sentence and still passed;
   - so "some of the programs in `jpf-regression` are under the GPL", "some of these programs …" or "some of the programs in this directory …" in that set's README skips every program of the set, and "some of the programs in `java/` …" in any README on the way down skips every program of the three sets. Paragraph 1 already reads "these programs" and "this directory" as the file's own directory, so in the root README they name the root, and "some of the programs in this directory are under the GPL" there would skip every program of the tree; the root's actual sentence says "the programs", names no directory and does not;
   - section 4's check, redone on the pin: no README, `COPYRIGHT` or `NOTICE` file on the way down to the three sets says such a thing, so the table does not change and `jpf-regression`'s 104 still pass. Sections 2, 3, 5 and 6 above give the new words.
2. **The adapter may stay narrower than the words.** Rule 3 is applied mechanically (rule 2's paragraph). M4-T8d may skip a README it cannot read with certainty (`LICENSE_UNCLEAR`), as M4-T8b does today; it may not take a program the words skip. Its acceptance is that the pinned tree gives section 4's table.

## 8. Round 2: the answers to both reviews

Your "yes" of 2026-10-05, about 20:00, after both round-1 reviews: `docs/reviews/promise-v3.md` (the reviewer, F1 to F5) and `docs/reviews/promise-v3-second.md` (the second opinion, S1 to S6, and O1 and O2 outside the diff). Written by the architect on branch `M4-T8c`, 2026-10-06. Every finding is answered in `docs/promise/licenses.md`, and no answer lets through anything the round-1 draft kept out. Where a case stays unclear, the code is skipped as unclear, never copied. Sections 2 to 7 above describe the draft the two reviews read; this section says what round 2 changed and why, finding by finding.

**What changed in `licenses.md`:**
- the opening line, which now names round 2;
- rule 3: a fourth place in its list, and new paragraphs below the list in place of round 1's two;
- rule 4: one sentence on a choice stated in a README;
- section 3: the `<name>.license` file is kept with a copy, `SOURCE.md` gets the upstream path of each kept license and `NOTICE` file and a record of what rule 3 read, and "The check" says what the gate checks of that record and that no gate check reads upstream.

Section 1, rules 1, 2, 5 and 6, and section 4 are unchanged.

**How to read it.** Sections 8.1 and 8.4 to 8.7 are for everyone. Section 8.2 answers the reviewer and section 8.3 the second opinion. Each quick check of round 2 reads its own section and not the other's.

### 8.1 Rule 3 after round 2

The lead keeps v1's sentence and its term *such a license* (a license that no covering license file states). The exception now covers a README, `COPYRIGHT` or `NOTICE` file and a file that states licenses by path. The places are:
- the header of a file to be copied, unchanged;
- the README, `COPYRIGHT` and `NOTICE` files, unchanged;
- **new:** the files that state licenses by path, in REUSE's and Debian's forms. These are `.reuse/dep5`, `debian/copyright` and `REUSE.toml` at the root, a `REUSE.toml` between the root and the files, and the `<name>.license` file of a file to be copied (and the same in a jar);
- the package metadata, unchanged.

The paragraphs below the list:
- **What names such a license.** A license's identifier, name, URL or text names it. Two kinds of statement also count as naming such a license, wherever rule 3 reads:
  - a statement that the files may not be copied, modified or redistributed, or only with a permission no covering file gives. "All rights reserved" in a copyright notice is not one, and neither is the notice of a covering license;
  - a statement that their license is unknown or not given.
- **The header and the package metadata** contradict wherever they name such a license, as before.
- **A file that states licenses by path** contradicts where an entry for a file to be copied, or for a directory that holds it, gives such a license. In `.reuse/dep5` and `debian/copyright` every matching paragraph counts, not only the last.
  - A `LicenseRef-<x>` is read through its text in `LICENSES/`. A text that names no license and says only that the license is in the license file of the directory concerned adds nothing (SV-Benchmarks' `LicenseRef-in-text-file`).
  - Any other `LicenseRef-<x>`, or one with no text, is unclear.
  - An entry that cannot be told to be for the files or not is unclear.
- **A README, `COPYRIGHT` or `NOTICE` file** is read statement by statement.
  - *A statement* is a sentence, a line that is not part of one (a "License:" line, an `SPDX-License-Identifier` line, a badge, a link), or a table row. It is read with the headings, list labels and table cells over it or beside it. A heading that names only a topic, or the whole tree or project, adds nothing.
  - *What it gives a license to:*
    - files or directories it names by name or path. A path is resolved against the file's directory and against the root, and a file or directory name names every one of that name;
    - the directory of the file that holds it, where it has no subject, a plain word for the files ("the programs", "this software"), or a word that points to the place ("here", "these programs"). At the root, that is the whole tree, and so is "this project" or "this repository" anywhere;
    - in a jar, the jar, unless it names a path of the jar;
    - a part named in any other way (an origin, a language, a contributor, a property, a bundled project, a package, a path upstream does not hold), whose bounds cannot be told.
  - **Two cases, and only two, let a statement that names such a license through:**
    1. *A share of the tree, at its root.* The statement is in a file at the root of a tree, not in a jar. It names a license, and is not one of the two kinds of statement above. It gives the license to a share that only a word of quantity bounds ("most", "some", "portions of"), and names nothing else that bounds the share, including no "here", "this" or "these". The pin's "Most of the programs are under an open-source license such as Apache 2.0 or GPL" is the example.
    2. *Parts named by paths that hold none of the files.* Every part that it gives the license to is named by a path that upstream holds, and none of those paths holds a file to be copied.
  - **Every other such statement keeps the code out.** It contradicts where it gives the license to the files, a directory that holds them, the tree or project, or the jar, or to a share of one of these. Otherwise it is unclear.

Old against new: round 1's paragraph 1 listed three cases that contradict and said "only". Its paragraph 2 listed two cases that pass, one that contradicts, and one that is unclear. Round 2 inverts that order: the cases that pass form a closed list of two, and everything else is a skip. Round 1's second sentence ("a named part that does not hold them") is now case 2, with a path upstream must hold. Its first sentence ("a part that it does not name, where it names neither a directory that holds the files nor the jar") is now case 1, at the root only, with "does not name" defined as "bounded by a word of quantity alone". Round 1's third sentence ("Block it") is now a part of the contradiction sentence, which also covers the tree and project.

### 8.2 The reviewer's findings (`docs/reviews/promise-v3.md`)

**F1. "A part that it does not name" is undefined.**
- *The answer:* case 1 defines it. A part is unnamed only when a word of quantity alone bounds it ("most", "many", "some", "several", "a few", "other", "portions of"). Case 1 also requires that the statement name nothing else that bounds the share: no file, path, directory, set, origin, language, contributor, property or bundled project, and no word that points to a place.
- Any statement that names a part in another way is, by the fourth bullet of "What a statement gives a license to", "a part named in any other way …: its bounds cannot be told". Under "Every other statement" such a statement is unclear unless it names the files, a directory that holds them, the tree or the jar.
- No ordering is needed: case 1 and case 2 are the only ones that let a statement through, and everything else is a skip.
- *Your scenarios* (the numbers of your appendix):
  - S2, "The Java programs are under the GPL" (root): a part named by a language, unclear, skipped.
  - S3, "The programs taken from NASA …": a part named by an origin, unclear, skipped.
  - A jar's `NOTICE`, "This product bundles foo 1.2, which is available under the GPL": in a jar case 1 never applies, and "foo 1.2" is a bundled project, so it is unclear and the jar is skipped. N8 holds.
  - "Most of the programs …" at the root: still case 1, taken.

**F2. A statement with no subject.**
- *The answer:* the second bullet of "What a statement gives a license to". A statement with no subject, or none but a plain word for the files or the code ("the programs", "all programs", "everything", "the code", "this software"), or one that points to the place ("here", "this directory", "these programs", "this set", "below"), gives its license to the directory of the file that holds it. At the root, that directory is the whole tree.
- A line that is not part of a sentence is a statement: a "License: GPL-2.0" line, an `SPDX-License-Identifier` line, a badge, a link.
- The examples' lists are examples. The rule is the closed list of the two cases: a statement that names such a license and is in neither case is a skip.
- *Your scenarios* (the numbers of your appendix):
  - S4 ("License: GPL-2.0" in the set's README), S5 (a badge and "## License / GPL-3.0"), S13 ("Everything here …") and S16 ("This software is licensed under the GPL"): each gives the GPL to the set's directory. None has a word of quantity, so case 1 does not apply, and each contradicts.
  - The same lines in the root README give the GPL to the whole tree and contradict too. The contradiction sentence names "License: GPL-2.0" in a README of a directory that holds the files.
- *The observation on a README's own `SPDX-License-Identifier` line* (S10): such a line is a statement with no subject, so it gives its license to the directory. `CC-BY-4.0` there contradicts, as under v1 and as the adapter does today. At the pin, the two such lines say `Apache-2.0`, which the covering file states, so they contradict nothing.

**F3. The pin exercises case 1 alone.** This is a limit of the check, not of the words, and it stays true: the pin has one statement that names another license (section 8.5). What changes is how the other cases are checked:
- M4-T8d's test list now has a stand-in tree for every case of rule 3 as round 2 words it, including the subjectless forms, headings and table rows, paths that upstream does not hold, the by-path files, and the statements that withhold permission (`plan/M4-tasks.md`, M4-T8d, "Tests").
- M4-T8d now has a reviewer step. The reviewer builds its own stand-in trees from the words and files them as a review set that the gate runs (F5).
- So the words are read by a tool on every case, by two readers, before M4-F2 copies anything.

**F4. In a jar, "these files" below `META-INF/`.**
- *The answer:* the third bullet. In a jar, a README, `COPYRIGHT` or `NOTICE` file gives its license to the jar, wherever the file is in it, unless the statement names a part of the jar by a path of the jar. So "These files are licensed under the GNU General Public License v2" in `META-INF/licenses/foo/NOTICE` gives the GPL to the jar and contradicts.
- Case 1 never applies in a jar ("The file is at the root of an upstream tree, not in a jar").
- Case 2 applies only to a path of the jar that holds none of the class files to be evaluated.
- *Your scenario:* `lib.jar` with `org/foo/` shaded is skipped, as under v1.

**F5. No check reads a README beyond the untrusted adapter.**
- *The answer*, in three parts:
  1. **A reviewer step on M4-T8d** (the reviewer runs on another model than the builder, `agents/models.toml`). It reads `licenses.md` as approved and this note, not the builder's notes. It builds stand-in trees for every case of rule 3, for sections 5 and 8 of this note and for the findings of both reviews, with the outcome the words give (taken or skipped).
     - It files them as `tests/fixtures/review/M4-T8d/` with a `run.sh` that runs `achates adapt` on each. The gate runs every review set, so from then on an adapter looser than the words turns the gate red.
     - It also reads the pinned tree's texts of rule 3 against the 104 records of `SOURCE.md` (part 2) and writes `docs/reviews/M4-T8d.md`.
     - A disagreement goes by PLAN §11.8: three rounds, then the change is rejected.
  2. **`SOURCE.md` records what rule 3 read** (section 3 of `licenses.md`): the upstream path of every text read, and each statement or entry that names such a license or a `LicenseRef-<x>`, verbatim with its headings, its line and the case that let it through.
  3. **The gate's check** (`achates licenses check`, `frontend/license`, a module apart from the adapter) checks that record. It must be there, and it may name only the two cases, or a `LicenseRef-<x>` that adds nothing. The check re-applies, with its own code, each case's conditions that the record can show:
     - for case 1, the file is at the root, the statement has a word of quantity and none of the bounding words;
     - for case 2, no recorded path holds the copied file's upstream path.
- `licenses.md` section 3 now says that no check of the gate reads upstream, and where the reading is tested.
- *Why both, and not one:* the reviewer step is the sounder of the two for the reading itself, since it is the only check by a second reader on another model. A gate check written in the same task would repeat the builder's reading. The record and its check are what stay: every gate re-checks every committed program's classification, and the person can read it in the repository.
- *What still rests on the adapter:* that it found every statement. The record lists the texts read, and the reviewer step checks them against the pin, but no gate check can see a statement the adapter missed in a text the gate does not have. `licenses.md` section 3 says so.

**The reviewer's observations:**
- *Rule 4 and a README choice:* answered in rule 4. A README, `COPYRIGHT` or `NOTICE` file, or a file that states licenses by path, states a choice only where it gives it to the files, a directory that holds them, the tree or project or the jar. "Most of the programs may be used under MIT OR ISC" no longer makes `MIT AND ISC` a choice. Both are listed, so the program is still taken, as `MIT AND ISC`.
- *A README's SPDX tag:* see F2.
- *"By name or path":* a file or directory name names every one of that name upstream ("Every `Main.java` …" contradicts). A relative path is resolved against the file's directory and against the root, and names what either holds (S14's `regression/` in `java/README.md` resolves to nothing, so it is unclear).
- *The grammar of round 1's sentence 1:* gone with the sentence.
- *The delegation sentence of the root README* ("specified either via a file `LICENSE*.txt` … or via a comment in the program header"): it names no license, so rule 3 does not read it. Section 8.5 uses it for nothing.

### 8.3 The second opinion's findings (`docs/reviews/promise-v3-second.md`)

**S1. "The programs are under the GPL" in a set's own README.**
- *The answer:* "the programs", with nothing else, is a plain word for the files. By the second bullet of "What a statement gives a license to", the statement gives the GPL to the directory of the README, which holds the files. It is not a share, so case 1 does not apply, and it contradicts. "All programs in this set are GPL-3.0", "Every program here …" and "The benchmarks below …" do the same.
- *Narrower than your proposal:* case 1 holds only in a file at the root of the tree. So "Most of the programs are under the GPL" in the set's README also contradicts: it gives the GPL to a share of the set's directory, the case you answered with "Block it" in substance. Your proposal would have let it pass. The pin's sentence is in the root README and still passes. Point 1 of section 8.7 is for you.

**S2. "Does not hold them" needs proof.**
- *The answer:* case 2 holds only where every part that the statement gives the license to is named by a path that upstream holds (in a jar, a path of the jar), and none of those paths holds a file to be copied. A path that upstream does not hold names "a part named in any other way …: its bounds cannot be told", so it is unclear.
- *Your scenarios:*
  - "The programs from `src/tests/gov/nasa/jpf/symbc` …" (no such path at the pin): unclear, skipped.
  - The jar's "classes in package `org.foo.internal.asm`" (a package) and "the sources under `src/main/java/…`" (not a path of the jar): unclear, skipped.
- Upstream is the commit, not the sparse checkout. M4-T8d reads the commit's tree (`git ls-tree`, which the blobless fetch has). Its test 6 makes `c/` exist in the stand-in tree, and a new test names a path that does not exist.

**S3. What "a statement" is.**
- *The answer:* "A statement is a sentence, a line that is not part of one …, or a row of a table. It is read with the headings, list labels and table cells above it or beside it, and it names what they name, except that a heading that names only a topic, or the whole tree or project, adds nothing."
- *Your scenarios:*
  - "#### jpf-regression" over "Most of the programs are under the GPL" names `jpf-regression`. A directory name names every directory of that name, here `java/jpf-regression`, which holds the files. Case 1 fails (it names a directory), and the statement contradicts.
  - The table row `| jpf-regression | Apache-2.0; a few programs GPL |`: the same.
- The pin's sentence sits under "Collection of Verification Tasks" (the title), "Repository Description" and "License". These are a title and topics, which add nothing, so it stays case 1 (section 8.5).

**S4. The tree or project beside the directory and the jar.**
- *The answer:* the contradiction sentence lists "the files, a directory that holds them, the whole tree or project or the jar, or a share of one of these". "This project" or "this repository" names the whole tree wherever it stands.
- Case 1 excludes any word that points to a place, to the files or to the tree or project ("here", "below", "this", "these").
- *Your scenarios:*
  - "Some of the programs in this repository are under the GPL" (root): it names the tree, so case 1 fails, and it contradicts.
  - "Portions of this project are licensed under the GPL" in `java/jpf-regression/NOTICE` contradicts, as it does in a jar. That `NOTICE` is no longer copied beside `SPDX: Apache-2.0`, because the program is skipped.

**S5. Round 1's sentence 3 blocked the covering license.**
- *The answer:* every case of the README paragraph, the two that pass and the sentence that keeps the code out, speaks of "a statement that names such a license". So "Some of the programs in this directory are under the Apache License 2.0; the others give their license in the program header", beside a covering Apache-2.0 file, names no such license. No case applies, and the program is taken, as under v1.
- The claim "v3 takes everything v1 takes" is restated in section 8.6. S5's own scenario is taken. But two answers of this round add bars that v1 does not have (O1 and O2, below), so the claim now carries an exception for them, stated there.

**S6. Record each statement's classification in `SOURCE.md`.**
- *The answer:* `licenses.md` section 3, "what rule 3 read". It records:
  - the upstream path of each README, `COPYRIGHT`, `NOTICE`, metadata and by-path file that rule 3 read for the copied files;
  - each statement or entry in them that names such a license or a `LicenseRef-<x>`, as upstream has it (with its headings, labels or cells), its line, and the case that let it through: *a share of the tree, at its root*; *parts named by paths that hold none of the files*, with the paths; or *a `LicenseRef-<x>` that adds nothing*, with its text.
- "The check" now requires the record and that it name only those cases, each with what the case requires as far as the record shows it.
- The check is `achates licenses check`, in `frontend/license`, apart from the adapter's code. M4-T8d's reviewer step reads the 104 records against the pin (section 8.4).
- *Your example line:* the pin's records will hold the root README's line 51 as *a share of the tree, at its root*, and `.reuse/dep5`'s paragraph for `java/jpf-regression/` as *a `LicenseRef-<x>` that adds nothing*.

**O1. Files that state licenses by path.**
- *The answer:* a fourth place in rule 3's list, and the paragraph "A file that states licenses by path":
  - `.reuse/dep5`, `debian/copyright` and `REUSE.toml` at the root, a `REUSE.toml` between the root and the files, and the `<name>.license` file of a file to be copied;
  - every matching paragraph counts, not only the last;
  - a `LicenseRef-<x>` is read through its text;
  - an entry that cannot be told to be for the files or not is unclear.
- Section 3 keeps a copied file's `<name>.license` beside the copy.
- *Your probes:*
  - p1, a GPL paragraph for `java/jpf/`: contradicts, skipped.
  - p2, `Main.java.license` with the GPL: contradicts, skipped. With a listed covering license it would be kept beside the copy.
- *The fetch:* `scripts/fetch-sv-benchmarks.sh` adds `.reuse` to its sparse checkout (M4-T8d). `LICENSES/`, where the `LicenseRef-*` texts are, is already fetched.
- *At the pin* (section 8.5): one paragraph of `.reuse/dep5` is for the copied files: `java/jpf-regression/`, `LicenseRef-in-text-file`, whose text is "The license can be found in a file named License.txt (or similar) in the respective directory." That adds nothing, so the 104 stay.
- The pin's `LicenseRef-unknown` ("The license of these files are currently unknown") is for directories of `c/` only. It would make a copied file unclear twice over: as "any other text", and as a statement that the license is unknown.

**O2. A README that forbids redistribution names no license.**
- *The answer:* "What names such a license", first kind. A statement that the files, or some of them, may not be copied, modified or redistributed, or only with a permission that no covering license file gives ("proprietary", "confidential", "not for redistribution", "used with permission"), counts as naming such a license wherever rule 3 reads it.
- "All rights reserved" in a copyright notice is not one, nor is the notice of a covering license ("you may not use this file except in compliance with the License"). The 104 headers of `jpf-regression` have both, and nothing else of the kind.
- The second kind is a statement that the license is unknown or not given.
- Neither kind can pass case 1, which asks that the statement "names a license, and is not one of the two kinds of statement above". So "Some of the programs may not be redistributed", even in the root README, is a skip.
- *Your probe:* p3 ("… proprietary and may not be redistributed" in the set's README) gives that to the set's directory and contradicts.

**Smaller points:**
1. *A README's SPDX header:* a line with no subject, so it gives its license to the directory, and the tree at the root. `CC-BY-4.0` in `java/README.md` contradicts, as the adapter does today (probe p5). This is the narrow one of your three readings.
2. *The copied `NOTICE`:* `SOURCE.md` now records the upstream path of each license file and `NOTICE` file kept. And a `NOTICE` whose words name another license for the files is no longer copied (S4).
3. *Round 1's grammar:* gone with the sentence.
4. *The summary's section 5, item 5:* the pin's third place, `.reuse/dep5`, is now read (O1).

### 8.4 What is routed: M4-T8d

`plan/M4-tasks.md`, M4-T8d, rewritten for round 2 (decision "M4-T8c", item 17):
- **The adapter** reads rule 3 as round 2 words it:
  - the statements, their headings, what each gives a license to, the two cases;
  - the by-path files and `LicenseRef-<x>` texts;
  - the two kinds of statement.
  It may stay narrower, never looser.
- **Upstream's paths** come from the commit's tree (`git ls-tree`), not the sparse checkout.
- **The fetch** takes `.reuse/`.
- **`SOURCE.md`** gets the copied files' `.license` files, the upstream paths of the kept license and `NOTICE` files, and the record of what rule 3 read.
- **The gate's check** (`achates licenses check`) checks that record.
- **Tests:** one stand-in tree for each case, the findings of both reviews among them.
- **A reviewer step** (F5, S6): its stand-in trees become `tests/fixtures/review/M4-T8d/`, which the gate runs. It reads the pin's records, and `docs/reviews/M4-T8d.md` is its review.
- **Acceptance:** the module tests, the fetch, the adapter on the pin (section 8.5's table), `achates licenses check` on the 104, and `make gate`. M4-F2 waits for M4-T8d's reviewer step as well.

### 8.5 The pin, rechecked under round 2

SV-Benchmarks at `4722a2ae`, read in `build/upstream/sv-benchmarks` and in the commit's tree (`git ls-tree -r`, 190,453 paths; `.reuse/dep5` with `git cat-file`, since the sparse checkout does not hold it).

| Text of rule 3 on the way to `jpf-regression`'s files | What it says that names a license | Under round 2 |
|---|---|---|
| `README.md` (root), line 7 | `SPDX-License-Identifier: Apache-2.0` | A line with no subject: Apache-2.0 for the tree. The covering file states it, so it is not such a license, and nothing applies. |
| `README.md`, lines 49 and 50 | "The programs are under different licenses, which are specified either via a file `LICENSE*.txt` in the same directory, or via a comment in the program header." | It names no license and withholds nothing, so rule 3 does not read it. |
| `README.md`, line 51, under "Collection of Verification Tasks" / "Repository Description" / "License" | "Most of the programs are under an open-source license such as Apache 2.0 or GPL." | It names the GPL. **Case 1:** the root, a share bounded by "most", headings that are a title and topics, and nothing else that bounds the share. It is recorded in `SOURCE.md`. |
| `java/README.md`, line 7 | `SPDX-License-Identifier: Apache-2.0` | As line 7 of the root README. |
| `java/jpf-regression/README.txt` | where the programs come from; no license | Nothing. |
| `.reuse/dep5` (new place) | 4 `Files` paragraphs. One is for the copied files: paragraph 4, `java/jpf-regression/`, `License: LicenseRef-in-text-file`. `java/*/*.yml` (CC0-1.0) matches the task files, which are not copied | **Adds nothing:** `LICENSES/LicenseRef-in-text-file.txt` is "The license can be found in a file named License.txt (or similar) in the respective directory." It is recorded in `SOURCE.md`. |
| `REUSE.toml`, `debian/copyright`, `<name>.license` (new places) | none on the way: no `REUSE.toml` or `debian/copyright` anywhere at the pin, and no `.license` file beside a copied file | Nothing. |
| the 104 headers | the NASA Apache-2.0 notice, with "All rights reserved" and "you may not use this file except in compliance with the License" | Apache-2.0 is the covering license. The two phrases are excluded by name. No header names another license, withholds permission or says the license is unknown (`grep`). |
| package metadata | none on the way | Nothing. |

The paragraph matching was done by a script that reads each `Files` paragraph with Debian's patterns (`*` and `?`, and a directory named with a final `/` taken as the files below it). Over the 105 files that would be copied (104 `Main.java` and the set's license file), it found paragraph 4 alone.

So **`jpf-regression`: 104 taken**, `SPDX: Apache-2.0`, as in section 4. **`jbmc-regression` and `algorithms`: 0**, skipped by rule 2 before rule 3 is read, as in section 4. Their `.reuse/dep5` paragraphs are `LicenseRef-in-text-file` too. As in section 4, these are readings of the words. M4-T8d's acceptance is the run.

### 8.6 What v3 takes, against v1

v3 takes everything v1 takes, except a program that one of round 2's new bars keeps out:
- an entry of a file that states licenses by path (O1);
- a statement that withholds permission or says the license is unknown (O2).

v1 does not read either of these. Both are gaps of v1 that the second opinion found, and at the pin they keep nothing out (section 8.5).

Apart from them, v3 takes more than v1 only through case 1 (a share of the tree, at its root) and case 2 (parts named by paths that upstream holds and that hold none of the files).

The reason: every case of the README paragraph speaks of a statement that names such a license, so a README that v1 lets through is read by none of them (S5). Rules 1 and 2, the headers and the metadata are as in v1. Rule 4's new sentence only turns a README's choice into `AND`, and every license in that `AND` is listed, so the code is still taken.

### 8.7 Points for you

1. **Case 1 holds only at the root.** Your answer (b) was given on the root README's sentence, and "Block it" kept out a share of a named directory. Round 2 reads a README below the root as speaking of its own directory (S1). So "Most of the programs are under the GPL" in a set's README is a share of a directory that holds the files, and it contradicts. Both reviews proposed less: the second opinion would let it pass, and the reviewer did not raise it. The pin loses nothing. If you want case 1 below the root too, that is round 3.
2. **One line stays a matter of words:**
   - At the root, "Most of the programs …" passes, while "Most of the programs in this repository …" and "Some of the programs in this directory …" contradict. That is the line you drew with "Block it", now with the tree beside the directory (S4).
   - A heading that names the whole tree adds nothing, so the pin's "Repository Description" does not defeat case 1. The effect is that "## This repository" over "Most of the programs …" passes like the bare sentence.
3. **The cost of answer (b) is unchanged:** a GPL program whose only mark is a root sentence about a share is copied under its covering license. Round 2 narrows where that can happen: the root only, a word of quantity only, a statement that names a license (never one that withholds permission), and never in a jar.
4. **M4-T8d gains a reviewer step** before M4-F2 (F5). That is one more session, and a review set in the gate that runs `achates adapt` on stand-in trees, memoized like the others.
