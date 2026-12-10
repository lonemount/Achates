status: quick check, round 2 (promise package v3, `licenses.md` rule 3: F1, F2, F3, F4 and F5 closed by the text of round 2; the reviewer neither approves nor rejects, the person decides)

# Promise package v3, round 2: the reviewer's quick check

**Reviewer**, 2026-10-06, on branch `M4-T8c` at `2ed0385e`, as the M4-T8c section of `plan/M4-tasks.md` ("The quick checks (round 2)") says. This check confirms only whether F1 to F5 of `docs/reviews/promise-v3.md` are closed by the text of round 2. It looks for no new finding, files no fixture and runs no gate.

Read: `git diff 87004b95...HEAD -- docs/promise/` (one file, `licenses.md`: the opening line, rule 3's lead sentence and its list, the paragraphs below the list, rule 4's first bullet, section 3); `licenses.md` where the diff touches it; `docs/reviews/promise-v3.md`; the M4-T8d section of `plan/M4-tasks.md`; the lead of section 8 and sections 8.1, 8.2 and 8.4 to 8.7 of `docs/notes/promise-v3-summary.md`. Not read: `docs/reviews/promise-v3-second*.md`, section 8.3 of the note.

The words quoted below are rule 3's, under "A README, `COPYRIGHT` or `NOTICE` file", unless another place is named. The verdict on each finding comes from those words; section 8.2 of the note was read after, and agrees with them on every scenario of the round-1 appendix that it names.

## F1. "A part that it does not name": **closed**

The phrase is gone, and what replaces it is defined on both sides:
- Case 1 (*a share of the tree, at its root*) says what an unnamed part is: "a share of the programs or files that a word of quantity alone bounds ("most", "many", "some", "several", "a few", "other", "portions of")", and the statement "names nothing else that bounds the share: no file, path, directory, set, origin, language, contributor, property or bundled project, and no word that points to a place, to the files, or to the tree or project".
- The fourth bullet of "What a statement gives a license to" says what every other way of naming a part is: "a part named in any other way (by an origin, a language, a contributor, a property, a project that it bundles, a package or module, or a path that upstream does not hold): its bounds cannot be told from upstream."
- The order the finding asked for is the structure itself: "A statement that names such a license **does not contradict in two cases only**", then "**Every other statement** that names such a license keeps the code out", with "Otherwise the code is unclear" as the last clause of that sentence. A statement is in case 1, in case 2, a contradiction, or unclear; nothing names such a license and falls through.

The scenarios of the finding, under these words:
- S2, "The Java programs are under the GPL" (root), and S3, "The programs taken from NASA are under the GPL": a language, an origin. No word of quantity, so not case 1; no path, so not case 2; "Every other statement" makes them unclear, and the text names both sentences there as its examples. Skipped, as under v1.
- The shaded jar's `META-INF/NOTICE`, "This product bundles foo 1.2, which is available under the GPL": case 1 does not apply ("The file is at the root of an upstream tree, not in a jar"), case 2 needs "a path of the jar" and the statement has none, and "foo 1.2" is a bundled project. The jar is skipped (unclear by the fourth bullet, or a contradiction by the third, "in a jar, the jar"; both are skips). N8 of `promise-v1-r3.md` holds.
- "Most of the programs are under an open-source license such as Apache 2.0 or GPL" at the root: case 1, which quotes it as its example. Taken, as the person's answer (b) asks.

Reading A of the finding (named by path only) is no longer available: a statement about a language or an origin is placed by the fourth bullet, and the pass list is closed.

## F2. A statement with no subject: **closed**

- "*A statement* is a sentence, a line that is not part of one (a line "License: GPL-2.0", an `SPDX-License-Identifier` line, a badge, a link), or a row of a table." So the four forms of the finding are statements.
- The second bullet of "What a statement gives a license to": "the directory of the file that holds it, where the statement has no subject, or none but a plain word for the files or the code ("the programs", "all programs", "everything", "the code", "this software"), or where it points to that place ("here", "this directory", "these programs", "this set", "below"). At the root that directory is the whole tree, and "this project" or "this repository" names the whole tree wherever it stands".
- The contradiction sentence names the form itself: "License: GPL-2.0" in a README of a directory that holds the files contradicts, beside "The programs are under the GPL".

The scenarios: S4 ("License: GPL-2.0" in the set's README), S5 (a badge, and "GPL-3.0" under "## License": the heading "names only a topic" and "adds nothing", so the line is a statement with no subject), S13 ("Everything here …") and S16 ("This software …") each give the GPL to the set's directory, which holds the files, and contradict. The same lines in the root README give it to the whole tree and contradict. All four skipped, as under v1.

The finding asked that the list of phrases be open. The text defines the class by description ("no subject", "a plain word for the files or the code", "points to that place") and gives the phrases in parentheses as instances; and a statement that matches no bullet is caught by the last clause, "or where it cannot be told what it gives a license to": unclear, a skip. No subjectless form can be taken by falling outside the phrases. M4-T8d's test 7 lists the four forms, in the set's README and at the root.

## F3. The pin exercises one sentence: **closed**

The finding was a limit of the check, not a gap in the words, and it set one condition for the approval: that the readings of F1 and F2 be made explicit, so that the tool is not left to choose. They are (F1 and F2 above). What was built around the limit:
- M4-T8d's test list has a stand-in tree for every case the words name: the subjectless forms (test 7), headings, labels and rows (8), paths that upstream does not hold (9), parts named otherwise (10, the three sentences of F1, each also with the covering license), the by-path files (12), withholding statements (13).
- M4-T8d has a reviewer step whose stand-in trees become `tests/fixtures/review/M4-T8d/`, run by the gate (F5).
- Section 3 of `licenses.md` says where the reading is tested, so a reader of the promise knows the pin is not where.

The limit itself stays a fact: at the pin one statement names such a license (section 8.5 of the note, the root README's line 51, case 1). That is what the words were written for, and no sentence of the text claims more of the pin.

## F4. In a jar, "these files" below `META-INF/`: **closed**

The third bullet of "What a statement gives a license to": "in a jar, the jar, wherever the file is in it, unless the statement names a part of the jar by a path of the jar." Case 1 excludes a jar by its first sentence, and case 2 in a jar needs "a path of the jar" that "holds none of the files". The contradiction sentence lists "to the jar".

The scenario: `META-INF/licenses/foo/NOTICE`, "These files are licensed under the GNU General Public License v2", in `lib.jar` with `org/foo/` shaded. The statement names no path of the jar, so it gives the GPL to the jar and contradicts; the jar is skipped, as under v1. Were the second bullet read in a jar as well (the directory `META-INF/licenses/foo/`), the statement would still pass through neither case, since case 2 requires a path and "these files" is none; so the jar is skipped under either reading of the two bullets, which is what the finding asked. "This software", a subjectless line and a bundled `README` in the same place go the same way.

## F5. No check of PLAN §9 reads a README: **closed**

The finding asked for one of two things, and for a sentence in section 3. All three are there:
- **A reviewer step on M4-T8d** (`plan/M4-tasks.md`, M4-T8d, "The reviewer step"; the table row; "Order"; "M4-F2 waits for M4-T8d, its reviewer step included"). On another model than the builder, it builds stand-in trees for every case of rule 3, every scenario of both reviews and anything else the words keep out, files them as `tests/fixtures/review/M4-T8d/` with a `run.sh` that runs `bin/achates adapt --no-pin-check --all-reasons` on each, and the gate runs the set from then on: "A tree that the words keep out and the adapter takes is red." It also reads the pin's texts against the 104 records.
- **The sentence in section 3** ("The check"): "No check of the gate reads upstream: the adapter reads the texts of rule 3 (rule 2's paragraph), and its tests and its reviewer's stand-in trees run in the gate (`plan/M4-tasks.md`, M4-T8d)."
- **And a record the gate checks:** `SOURCE.md` records "what rule 3 read" (section 3), each passing statement verbatim with its headings, its line and its case, and the gate's check, in `frontend/license` and not the adapter's classes, re-applies what the record shows (M4-T8d, "The gate's check of the record": case 1 at the root with a word of quantity and none of the bounding words; case 2's paths not holding the copied file). So a looser adapter that takes a program under a case it cannot justify fails the gate on the record even before the review set runs.

The scenario of the finding (an adapter that takes reading A of F1 or lets a subjectless line pass) now turns the gate red twice: in the review set, and in the record's check where the record shows the case's conditions unmet.

## Not re-checked

The round-1 observations (rule 4 and a README choice, a README's own SPDX tag, "by name or path", the grammar of the old sentence 1, the delegation sentence) are outside this check's brief. Rule 4's new sentence and the second bullet of F2 answer the first two by the words; the person may read section 8.2 of the note for the architect's account.
