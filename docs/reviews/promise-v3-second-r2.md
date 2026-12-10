status: quick check for the person (neither approved nor rejected; PLAN §11.7)

# Promise package v3: second opinion, round 2, quick check (M4-T8c)

**Role:** promise-second-opinion, with the reviewer prompt (`agents/models.toml`). 2026-10-06, branch `M4-T8c` at `6c4c4564`; the revision is `2ed0385e`. Round 1 is `docs/reviews/promise-v3-second.md` (S1 to S6, and O1 and O2 outside the diff). This quick check asks one thing, as `plan/M4-tasks.md` (M4-T8c, "The quick checks") says: is each of S1 to S6, O1 and O2 closed by the text? It looks for no new findings, files no fixture, and runs no gate.

**Read:**
- `git diff 87004b95...HEAD -- docs/promise/` (only `licenses.md` changes), and `licenses.md` where the diff touches it: the opening line, section 2's terms and rules 1 to 4, and section 3;
- my round-1 file;
- `plan/M4-tasks.md`: M4-T8c and M4-T8d;
- `docs/notes/promise-v3-summary.md`: the lead of section 8, and sections 8.1 and 8.3 to 8.7;
- for S5: the two lines of `docs/decisions.md` that state "v3 takes everything v1 takes" (decision "M4-T8c", items 3 and 18; a grep);
- for S2 and O1: the commit's tree at the pin (`build/upstream/sv-benchmarks`, `4722a2ae`): no path `src/tests/gov/nasa…` at the root or below `java/jpf-regression/`, and no file or directory named `symbc` anywhere. `LICENSES/LicenseRef-in-text-file.txt` reads as `licenses.md` quotes it.

**Not read:** `docs/reviews/promise-v3.md`, `promise-v3-r2.md`, and section 8.2 of the summary.

**What this check saw of the first review:**
- The subject line of `6c4c4564` (the reviewer's quick check), which every session sees in `git log`.
- A grep of `STATUS.md`, run to find where this step's line goes, printed the reviewer's round-2 line in full: F1 to F5 closed, with a phrase each.

I had written down every verdict below before that grep. It changed none of them.

## Summary

All eight are closed by the text.

| # | Round-1 finding | Round 2 |
|---|---|---|
| S1 | A set's own README, "The programs are under the GPL", met sentence 1 | **Closed**, narrower than proposed. No subject, a plain word or a pointing word gives the license to the README's directory, and case 1 holds only at the root |
| S2 | "Does not hold them" needed no proof | **Closed.** Case 2 needs paths that upstream holds. A path that upstream does not hold, a package or an origin is a part whose bounds cannot be told, so the code is unclear |
| S3 | "A statement" undefined; a heading or a table row could name the directory | **Closed.** A statement is defined, and it is read with its headings, labels and cells. A directory named there is named by the statement |
| S4 | The jar was listed, but the tree and the project were not | **Closed.** The contradiction sentence lists the tree, the project and the jar. "This project" and "this repository" name the tree, and case 1 excludes them |
| S5 | Sentence 3 blocked the covering license; "v3 takes everything v1 takes" was false by the words | **Closed.** Every case speaks of *such a license*. The claim is restated with an exception for O1 and O2, and it holds by the words |
| S6 | Nothing recorded how a statement was sorted | **Closed as routed.** `SOURCE.md` records what rule 3 read, the gate re-checks the record, and M4-T8d has a reviewer step |
| O1 | `.reuse/dep5`, `REUSE.toml`, `debian/copyright` and `.license` files not read | **Closed.** They are a fourth place of rule 3, every matching paragraph counts, and `LicenseRef-<x>` is read through its text |
| O2 | A text that withholds permission names no license | **Closed.** It counts as naming such a license wherever rule 3 reads, and so does "the license is unknown" |

## One by one

For each finding: what the text now says, and round 1's scenarios run against it.

1. **S1, closed.**
   - *The text.* The second bullet of "What a statement gives a license to" covers three kinds of statement: one that has no subject, one whose only subject is "a plain word for the files or the code ('the programs', 'all programs', 'everything', 'the code', 'this software')", and one that "points to that place ('here', 'this directory', 'these programs', 'this set', 'below')". Each gives its license to "the directory of the file that holds it". Case 1 requires "The file is at the root of an upstream tree".
   - *The scenario.* "The programs are under the GPL" in `java/jpf-regression/README.txt` gives the GPL to `java/jpf-regression/`, which holds the files.
     - Case 1 fails twice: the README is not at the root, and "the programs" is not a share.
     - Case 2 fails: the statement names no path.
     - So it contradicts, and the contradiction sentence names this sentence word for word.
     - The variants give the same result: "All programs in this set are GPL-3.0", "Every program here …" and "The benchmarks below …".
   - *Why no reading lets it through.* Round 1's gap was a closed-looking list of two phrases. The bullet now names a kind of word, with examples. A word that fits none of the kinds falls to the fourth bullet or to "cannot be told", which is unclear. The pass list is closed, and case 1 needs the root, so nothing in a set's README can pass case 1.
   - *Narrower than my fix.* My fix would have let "Most of the programs are under the GPL" pass in a set's README. Round 2 skips it (8.3, and 8.7 point 1 puts it to the person). That is a skip, not a take, so S1 is not left open.
   - *The tests.* M4-T8d's test 7 has "The programs are under the GPL" and "All programs in this set are GPL-3.0" in the set's README. Its test 5 has "Most of the programs …" there.

2. **S2, closed.**
   - *The text.* Case 2 holds where "Every part that it gives such a license to is named by a path that upstream holds (in a jar, a path of the jar), and none of those paths holds a file to be copied."
     - A part named "by an origin, …, a package or module, or a path that upstream does not hold" is one whose "bounds cannot be told from upstream". Such a statement falls to "Otherwise the code is unclear".
     - *Upstream* is still "the upstream tree at the pinned commit or release" (section 2, unchanged). So the proof that the part holds none of the files is now required: the path must be in upstream, and must not hold them.
   - *The NASA scenario.* "The programs from `src/tests/gov/nasa/jpf/symbc` are under the GPL", in the set's README. At the pin, that path resolves to nothing against the README's directory or against the root (checked above), so it is unclear and skipped.
   - *The jar scenarios.*
     - "Package `org.foo.internal.asm`" is "a package or module": unclear. The jar bullet also gives the statement's license to the jar, since it names no path of the jar, and then it contradicts. Both readings skip the jar.
     - "The sources under `src/main/java/…`" is not a path of the jar: unclear.
   - *The test that could not tell.* M4-T8d now takes upstream's paths from the commit's tree (`git ls-tree`), not the sparse checkout. Its test 9 has `c/` in the commit's tree but not in the checkout, and `c/` in neither. The words take the first (case 2) and skip the second (unclear). An adapter that reads paths from the checkout gets one of the two wrong:
     - if it treats a path missing from the checkout as holding nothing, it takes the second, and the test is red;
     - if it treats that path as one upstream does not hold, it skips the first, which is narrower.

     So the test now tells the right check from round 1's wrong one. Test 9 also has the NASA path.

3. **S3, closed.**
   - *The text.* "*A statement* is a sentence, a line that is not part of one (…), or a row of a table. It is read with the headings, list labels and table cells above it or beside it, and it names what they name, except that a heading that names only a topic, or the whole tree or project, adds nothing." Also: "A file or directory name names every file or directory of that name upstream."
   - *The heading scenario.* In the root README, "#### jpf-regression" stands over "Most of the programs are under the GPL".
     - The statement names `jpf-regression`, that is, `java/jpf-regression/`, which holds the files.
     - Case 1 fails, because the statement names a directory and a set. Case 2 fails, because the path holds the files.
     - It contradicts as "a share of … a directory that holds them".
   - *The table scenario.* The row `| jpf-regression | Apache-2.0; a few programs GPL |` is a statement read with its cells, and gives the same result.
   - *`java/README.md`.* The same layout there fails case 1 whatever the heading, because the file is not at the root.
   - *The tests.* M4-T8d's test 8 has the heading, the row, a list label and "## This repository".
   - *A line that stays, not a gap.* A heading that names the whole tree adds nothing. So layout still decides one pair at the root: "Some of the programs in this repository are under the GPL" contradicts (S4), but "## This repository" over "Some of the programs are under the GPL" passes, as the bare sentence does. This does not reopen S3:
     - At the root the bare sentence already speaks of the tree (the second bullet), so the heading adds nothing that the sentence lacks.
     - The words state this exception on purpose, to keep the pin's "Repository Description" heading from defeating case 1.
     - 8.7, point 2, puts it to the person, and test 8 pins it.

     S3's scenarios were headings that name a directory below the root, and those now count.

4. **S4, closed.**
   - *The text.* The sentence that keeps code out reads: "It contradicts where it gives that license to the files, to a directory that holds them, to the whole tree or project or to the jar, or to a share of one of these." Also: "'this project' or 'this repository' names the whole tree wherever it stands". Case 1 excludes "this repository" and "this project" by name.
   - *The root README.* "Some of the programs in this repository are under the GPL" names the tree, fails case 1, and contradicts. The contradiction sentence names it word for word.
   - *The `NOTICE`.* "Portions of this project are licensed under the GPL", in `java/jpf-regression/NOTICE`:
     - In the tree, the sentence names the tree and is not at the root, so case 1 fails twice, and it contradicts ("Portions of this project …" is named too).
     - In a jar's `META-INF/NOTICE`, it gives the GPL to the jar, case 1 never holds in a jar, and it contradicts.

     The tree and the jar now agree.
   - *The copied `NOTICE`.* The program is skipped, so the `NOTICE` is not copied beside `SPDX: Apache-2.0`.
   - *The tests.* M4-T8d's test 1.

5. **S5, closed.**
   - *The text.* The README paragraph has two sentences that decide:
     - "A statement that names such a license does not contradict in two cases only";
     - "Every other statement that names such a license keeps the code out."

     *Such a license* is still the lead's term: a license that no covering license file states. A statement that names only the covering license is read by neither sentence.
   - *The scenario.* "Some of the programs in this directory are under the Apache License 2.0; the others give their license in the program header", beside a covering Apache-2.0 file:
     - The first clause names Apache-2.0, which is not such a license.
     - The second clause names no license, withholds nothing, and does not say that the license is unknown or not given: it says where it is given.
     - Nothing applies, and the program is taken, as under v1.
   - *The tests.* M4-T8d's test 11. Its reviewer step also counts a skip of "a statement that names only the covering license" as red, not merely narrower.
   - *The claim.* Summary 8.6 and decision "M4-T8c", item 18, now read: "v3 takes everything v1 takes, except what round 2's new bars keep out", namely a by-path entry (O1), and a statement that withholds permission or says the license is unknown (O2). I checked this against the words:
     - The only texts of rule 3 that can keep code out without naming such a license by its identifier, name, URL or text are the by-path files and the two kinds of statement, and the exception names both.
     - Rule 4's new sentence can only turn a README's choice into `AND`. Rule 2 already makes every covering license file a listed license, so that `AND` is still taken.
     - Headers and metadata are as in v1, except for the two kinds.

     So the restated claim holds by the words. Item 3 still holds round 1's form of the claim, but it is the record of round 1, and item 18 restates it. The lead of section 8 marks the summary's sections 2 to 7 as describing the draft that round 1 read.

6. **S6, closed as routed.**
   - *The text.* Section 3's new item "**what rule 3 read**":
     - the upstream path of each text read;
     - each statement or entry that names such a license or a `LicenseRef-<x>`, verbatim, with its headings, labels or cells, and its line;
     - the case that let it through: *a share of the tree, at its root*; *parts named by paths that hold none of the files*, with the paths; or *a `LicenseRef-<x>` that adds nothing*, with its text.

     "The check" requires that record, "names only the cases of rule 3 that let a statement or entry through, each with what that case requires as far as the record shows it". It also says plainly that no check of the gate reads upstream.
   - *Against my proposal.* All three parts are in:
     - a line per statement, with its case;
     - a gate check that each line names a passing case. This is `achates licenses check`, in `frontend/license`, apart from the adapter. It also re-applies case 1's root and word lists, case 2's paths, and the `LicenseRef` text, which is more than I asked;
     - a reviewer step for M4-T8d, whose stand-in trees become `tests/fixtures/review/M4-T8d/` and run in the gate.
   - *My round-1 scenario.* A later pin adds "The programs are under the GPL" to the set's README.
     - If the adapter takes the programs and records the line as case 1, the gate's check fails it: the README is below the root.
     - If the adapter does not see the line at all, the record still lists the README as read. The review set's tree for that sentence (test 7, and the reviewer's own trees) turns the gate red for an adapter that reads it loosely.

     What no check can test, a statement the adapter misses that no stand-in tree has, is my round-1 note "Promises that the checks of PLAN §9 cannot test". It stays true, and the text now says so.

7. **O1, closed.**
   - *The text.* Rule 3's list has a fourth item, "a file that states licenses by path": `.reuse/dep5`, `debian/copyright` and `REUSE.toml` at the root, a `REUSE.toml` between the root and the files, and the `<name>.license` file of a file to be copied, with the same places in a jar. The paragraph "A file that states licenses by path" says:
     - an entry for a file to be copied, or for a directory that holds it, contradicts where it gives such a license;
     - "every `Files` paragraph whose patterns match the file or name such a directory, not only the last";
     - a `<name>.license` file is an entry for its file;
     - `LicenseRef-<x>` stands for its text in `LICENSES/`;
     - only a text that says the license is in the directory's license file adds nothing, and any other text, or none, is unclear;
     - an entry that cannot be told to be for the files is unclear.

     Section 3 keeps a copied file's `.license` file beside the copy.
   - *The probes.*
     - p1 (`.reuse/dep5`, `Files: java/jpf/`, GPL-3.0-or-later) is an entry for a directory that holds the file, with such a license: it contradicts.
     - p2 (`Main.java.license` with the GPL) is an entry for its file: it contradicts. With the covering license instead, the program is taken and the file is kept.
     - The order of dep5's paragraphs ("not only the last") is settled: a GPL paragraph before an Apache one still contradicts.
   - *The pin.* The `LicenseRef-in-text-file` text that the rule quotes is the pin's, word for word (checked above). 8.5 gives paragraph 4 as the only paragraph for the copied files.
   - *The fetch.* M4-T8d adds `.reuse` to the sparse checkout.
   - *The tests.* M4-T8d's test 12 covers each form.

8. **O2, closed.**
   - *The text.* "What names such a license", first kind: "a statement that the files, or some of them, may not be copied, modified or redistributed, or only with a permission that no covering license file gives ('proprietary', 'confidential', 'not for redistribution', 'used with permission')" counts as naming such a license, "wherever this rule reads". "All rights reserved" in a copyright notice is excluded by name, and so is the notice of a covering license.
   - *The probe.* p3 ("The programs in this directory are proprietary and may not be redistributed", in the set's README) gives its permission to the set's directory: it contradicts.
   - *Other places.*
     - In a header, "Confidential" contradicts too, because the two kinds count wherever rule 3 reads.
     - Case 1 excludes both kinds, so even a root sentence of quantity ("Some of the programs may not be redistributed") is a skip.
   - *The pin.* The 104 headers keep the two excluded phrases and nothing else of the kind (8.5).
   - *More than I asked.* The second kind ("the license is unknown or not given") goes further than my wording.
   - *The tests.* M4-T8d's tests 5 and 13.

**Round 1's smaller points,** which were not findings, are settled too:
1. A README's `SPDX-License-Identifier` line is "a line that is not part of one", with no subject. It gives its license to the README's directory, or to the tree at the root. So `CC-BY-4.0` in `java/README.md` contradicts (test 7).
2. Section 3 records the upstream path of each `NOTICE` file kept. A `NOTICE` that names another license for the files keeps the program out (S4).
3. The sentence whose grammar I questioned is gone.
4. `.reuse/dep5` is now read, so the third place at the pin is covered.

## Fixtures

None filed, and no gate run, as the brief says. This step changes only `docs/reviews/` and `STATUS.md`. The hook runs `make t0`.
