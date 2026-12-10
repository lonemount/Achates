# Rule 3 by reviewed readings: the evidence for decision "M4-T8e"

Architect, 2026-10-06, on branch `M4-T8d` after its third rejection (`docs/reviews/M4-T8d.md`, round 3). The person asked for a design of rule 3 (`docs/promise/licenses.md` v3) that keeps the reviewer's trees of all three rounds out by construction, and for the allow-list to be weighed against the current design. This note has the measurement behind the choice and what the reviewer's set gives under it. The decision is in `docs/decisions.md`, "M4-T8e"; the tasks in `plan/M4-tasks.md`, M4-T8e.

## 1. Three designs

| Design | What decides that a README statement does not contradict | Where a probe can still get through |
|---|---|---|
| A. M4-T8d, rounds 1 to 3 | a statement reader (sentences, headings, labels, cells, containers) and lists of what blocks: license names, withholding phrases, bounding words, heading shapes, by-path fields | every wording, name, container or field the lists lack: 35, 44 and 47 red lines in rounds 1, 2 and 3, all of five classes (R3.4) |
| B. Statement allow-list (the person's sketch) | a statement passes if it is a known-harmless shape, or if it names and hints at nothing | the test for "hints at nothing": as a list of hint words it is a list on the taking side (H2 and H3 are its misses); made closed, see section 2 |
| C. Readings of whole texts (chosen) | a reviewed reading of the text's exact bytes, which says statement by statement what it names; the adapter applies it mechanically | the readings themselves (eight at the pin, each checked once by the reviewer against the words) and the closed grammar of the by-path files |

## 2. B made closed: how much of the pin's text is "plain"

For B to be sound, "names and hints at nothing" has to be an allow-list too: every token of the statement is a plain word of a closed vocabulary. That vocabulary can hold no token that may name a license (an identifier, an acronym, a number, a URL, a code span, a path, a word that is not a plain lower-case word) and no word that may state a permission or a limit (modal verbs, negations, "only", "without", "allowed", the verbs of copying, sharing, publishing and using, and the words of license and copyright).

The pin's texts of rule 3 (`tests/fixtures/review/M4-T8d/texts/pin/` on branch `M4-T8d`: the root `README.md`, `java/README.md`, `java/jpf-regression/README.txt`, the NASA header), cut into statements (block markers and comment markers removed, then cut at blank lines and at `.`, `!` or `?` before a space), with that test (a throwaway script under `/tmp`, not committed):

| Text | Statements | Not plain |
|---|---|---|
| root `README.md` | 71 | 58 |
| `java/README.md` | 36 | 29 |
| `java/jpf-regression/README.txt` | 4 | 4 |
| the header (lines 1 to 24 of a `Main.java`) | 6 | 6 |
| **total** | **117** | **97** |

Of the 97, 88 hold a token that may name a license (a code span, a path, a URL, a number, an acronym such as `SV-COMP`, `ILP32`, `YAML`), and 58 a word of restriction, use or license ("must not be reachable", "only include headers", "are not allowed", "This repository is used by", "Program files must have a copyright header"). So the closed form of B needs 97 shapes of its own for the pin: its texts again, sentence by sentence. And B keeps a statement reader (cutting, headings, labels, containers) and the context rules of case 1, which is where H1 found its lines in round 3. C has neither.

## 3. What the pin needs under C

Eight readings (SV-Benchmarks at `4722a2ae`; what each text says is `docs/notes/promise-v3-summary.md` section 8.5):

| Text | Kind | What its reading has |
|---|---|---|
| `README.md` (root) | README | line 7, the SPDX line (Apache-2.0, to the tree); line 51, case 1 (Apache 2.0 and the GPL, a share that "most" alone bounds, read with three topic headings); nothing else names a license |
| `java/README.md` | README | line 7, the SPDX line (Apache-2.0, to `java/`) |
| `java/jpf-regression/README.txt` | README | nothing |
| the origin comment (lines 1 to 7 of each `Main.java`) | header | nothing |
| the NASA comment (lines 8 to 24) | header | Apache-2.0 only; "All rights reserved" and the notice's "you may not use this file except in compliance with the License" are excluded by the words |
| `// package gov.nasa.jpf.symbc;` | header | nothing |
| `LICENSES/LicenseRef-in-text-file.txt` | LicenseRef text | adds nothing |
| `unknown`, the `Copyright` of `.reuse/dep5`'s paragraph for `java/jpf-regression/` | by-path value | nothing |

All 104 headers hold exactly these three comments, byte for byte (the region before `class` differs only by a blank line), and no `\u` escape (`build/rv8d/fetch/sv-benchmarks` in `wt/M4-T8d`, the reviewer's fetch). `.reuse/dep5` at the pin has LF line ends, a header paragraph (`Format`, `Upstream-Name`, `Source`) and four `Files` paragraphs, each with exactly `Files`, `Copyright` and a one-line `License`: it fits the closed grammar of the decision, item 6.

## 4. The reviewer's set under C

The set as round 3 left it: 211 trees, 23 records (`tests/fixtures/review/M4-T8d/` on branch `M4-T8d`).

| Trees | Under C |
|---|---|
| the 185 trees the words keep out | skipped. Each has a README, `COPYRIGHT`, `NOTICE`, header comment, metadata file, `LicenseRef` text or by-path value whose bytes are no reviewed text's, a by-path file outside the closed grammar, or a by-path entry that names a license no covering file states. None of these tests reads a word |
| 4a, 4b, 13d (the pin's texts verbatim; `must`) | taken, with the record of section 8.5 |
| 12g (a dep5 paragraph for other paths only) | taken |
| the 22 other trees the words take | skipped as unclear ("narrower"). Nine of them are `must` today (10d, 10e, 10f, 11a, 11b, 12b, 12k, 14a, 14b): a README statement, a choice, or a by-path `Copyright` value that names only the covering license. The decision drops their `must` (item 11) |
| r0 (the pin's line) | passes |
| r1 to r22 | fail: no crafted statement is a reviewed one, and the check keeps the reasons the set reads |

## 5. What C costs

- It is narrower than v3 wherever a text has no reading: case 2, a choice stated in a README or a by-path file, a README that names only the covering license, any by-path `Copyright` value but the pin's. At the pin it takes exactly what the words take: the 104 of `jpf-regression`, and nothing of `jbmc-regression` or `algorithms`, which rule 2 skips first.
- At a later pin, each text on the way whose bytes changed needs a new reading, written with the new pin's decision entry (which a new pin needs anyway) and checked in a reviewer step. Until then the programs under it are unclear, which is the safe default.
- M7: each library's texts of rule 3 (README, `NOTICE`, `COPYRIGHT` in and beside the jar, `META-INF/MANIFEST.MF`, each `pom.xml` under `META-INF/maven/`) need readings (`plan/M7.md`, "Carried from M4-T8e").
