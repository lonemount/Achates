status: approved

## Builder request, round 5 (2026-10-07)

diff: main...M4-T8e

The person's 2026-10-06 ~18:25 answer authorizes this continuation after
round 4's F13/F14 (r69–r77). Main was merged first in `dac97547`.
Implements decision “M4-T8e”, items 3–9; `plan/M4-tasks.md`, M4-T8e,
“The builder (round 4)” and its reviewer step; `docs/promise/licenses.md`
rules 3/4 and section 3; `docs/fixture-format.md` 13.3; PLAN §10.3/§11.8.

`SourceDocument` parses the complete document into fields and re-renders with
the same writer called by `Adapter.sourceMd`. Original bytes must equal that
rendering. Copied paths come from parsed fields; paths, license names,
references and adaptation variables have closed alphabets. Dot segments,
Markdown-bearing paths and arbitrary adapted items cannot round-trip.
The license-line reader reads only the header. JSON strings encode Markdown
metacharacters with Unicode escapes; decoded statements still undergo the
independent reviewed-reading and by-path checks. LF is canonical, so CRLF and
alternate escaping fail. Unrepresentable adapter values skip with
`LICENSE_UNCLEAR`. Details: `docs/notes/m4-t8e-round5.md`.

Readings remain unchanged at
`frontend/license/src/main/java/achates/license/ReviewedReadings.java` and
`frontend/license/src/main/resources/readings/`. The set remains unedited:
`tests/fixtures/review/M4-T8e/`. No fixture, verdict, promise, trusted or
governance change. The only retained word list remains `Mentions`, called
only on code after the header, and able only to add a skip.

Acceptance: 348 module tests pass (60 adapter, 57 license, 231 CLI);
gate/fetch self-tests pass; the pin yields 104 adapted / 217 skipped;
all 104 license checks pass; unedited review set **400 ok, 0 FAIL,
23 narrower**, with every r1–r77 judged and all eight readings agreeing.
All 208 copied Java/license files are byte-identical to round 4. The 104
records differ only in Unicode escaping of underscores in the dep5 entry;
the decoded entries are identical.

One foreground gate **failed only over budget, 604.3/600 s**, every completed
step ok, no mismatch, assertion failure or OVER CAP. Cut M1-T1d, M3-T1a,
M3-T1c and M4-T1d. Twenty-seven sets (including M4-T8e), goldens, roles and
evidence did not start. Counts under the gate rule; not rerun. Full timing
and probe table: `docs/runs/M4.md`, “M4-T8e round 5”. The merge gate must be
green. Next: reviewer round 5 on this branch. No push.

---

# M4-T8e, the reviewer step, round 5 of this design's review (round 8 for the person)

**Reviewer**, 2026-10-07, on branch `M4-T8e` at `0762a1b5` (the builder's round-5 request, after its merge of `main` at `dac97547`), as `agents/reviewer.md` says. This session ran on Opus 5.5 (`claude-opus-5-5`); `agents/models.toml` gives the builder Codex `gpt-6.1-sol`.

**Scope.** The person chose this round after the fourth rejection (`STATUS.md`, "Answered: M4-T8e's fourth rejection"): the builder's canonical `SOURCE.md` check, judged against every record r1 to r77 and against any new probe I could build against the re-render. The check parses the file into fields, re-renders it with the adapter's writer, and asks for byte equality, with the values held to the writer's alphabets. Beyond what the change touches (the adapter's new skip, `recordable`), I did not probe the readings, the by-path grammar or the taking side.

**Read:**
- the round-5 request and `docs/notes/m4-t8e-round5.md`;
- `git show 0762a1b5`:
  - `SourceDocument` (new);
  - in `Rule3Record`: `string` and `check`;
  - `SourceMd`, which now reads only the header;
  - `Adapter.sourceMd` and `ReadLicenses.recordable`;
  - the self-test records in `scripts/gate.sh`;
  - 13.3 of `docs/fixture-format.md`, and section 3 of `docs/licenses.md`;
- `RecordedByPath` and `PublicLicenses` (unchanged), and section 3 of the promise ("The check");
- CommonMark 0.31.2, sections 2.4, 2.5, 4.6, 4.7, 5.2, 5.3 and 6.1 to 6.7.

**Not read:** the builder's run log in `docs/runs/M4.md`.

**`main` since round 4.**
- The branch merged M4-T15b (`dac97547`). It changes none of `frontend/adapter`, `frontend/license`, `LicensesCommand`, `scripts/gate.sh` or the set.
- `main` has since gained M4-T4b (`01a7e8ba`), which changes none of them either. `git merge-tree` of the branch and `main` finds no conflict.
- The builder's commit changes no fixture, nothing under `docs/promise`, and no reading.

## R5.1 The property

The same as in R4.1. A statement line passes only where a reviewed reading backs it, at a place of the right kind, and the case's requirements hold as far as the record shows them (promise, section 3: "as far as the record shows it"). Every other line fails. The record is a Markdown file, so what the check reads in `SOURCE.md` must be what Markdown shows there, no more and no less.

## R5.2 Round 4's findings on the round-5 code

With the set as round 4 left it, `bash tests/fixtures/review/M4-T8e/run.sh .` gives **400 ok, 0 FAIL, 23 narrower** (25.9 user + 2.1 sys s). Every record from r0 to r77 is ok.
- **F13, fixed (r69 to r72).**
  - The adapted list is now the writer's six sentences and its parameter lines, so no item can hold a heading or an HTML block.
  - `SourceMd` reads `- SPDX:` and `- Taken:` in the header only.
- **F14, fixed (r73 to r77).** The `Path` and `License files` values must be in the writer's alphabet, which Markdown shows as written:
  - ASCII letters, digits, `.`, `+` and `-`;
  - `_` only between two letters or digits;
  - no empty, `.` or `..` segment.
- **Round 4's other records (r1 to r68)** stay ok.

## R5.3 The readings and the pin

- **The readings:** all 9 readings lines are ok, and no reading changed since round 4.
- **The pin:** my fetch at `4722a2ae`, then `bin/achates adapt --out build/rv8e5/adapted --all-reasons`.
  - **104 adapted, 217 skipped.** `ADAPTED.md` and `SKIPPED.md` are identical to round 4's, and the 208 copied files are byte-identical.
  - Each of the 104 `SOURCE.md` files differs from round 4's in one line, the dep5 `LicenseRef` line, where the entry's five underscores are now `_`. With the JSON strings decoded, all 104 are identical to round 4's.
  - `tools/pin8d.py`: **0 FAIL.**
  - `licenses check` on a scratch root holding the 104: **104 ok.**
  - The same check on round 4's 104 records: **104 failing**, each with "bytes differ from the canonical writer".

## R5.4 What is filed

These go in `tests/fixtures/review/M4-T8e/`; its `README.md` has a row for them:
- **r78 and r79,** round 4's note N8 as records.
  - Each is a `LicenseRef` line from `.reuse/dep5` whose entry is written with raw inline HTML: an HTML comment in r78, a processing instruction in r79 (CommonMark 6.6). The raw HTML holds the entry's one pattern for the copied file, `java/jpf-regression/`.
  - So Markdown shows an entry for `c/x/` only, which holds none of the copied files, while the check reads the hidden pattern too.
  - On the branch both fail, as they must (ok).
  - With round 4's classes of `frontend/license` (from `fa81ab86`) first on the class path, both pass, so both lines are red. That run gives 391 ok, 11 FAIL (r69 to r79), 23 narrower.
  - With the entry written as the round-5 writer writes it (`<`, `>`, so that Markdown shows the whole entry), the same records pass. The entry as Markdown shows r78 (`Files: c/x/`) fails.
- **The floor is 381,** the judge's own count. `run.sh` takes **about 28 CPU s alone** (25.9 user + 2.2 sys).

**On the branch:** `bash tests/fixtures/review/M4-T8e/run.sh .` gives **402 ok, 0 FAIL, 23 narrower.**

## R5.5 What I tried that did not break it (probes against the re-render)

Scratch drivers are in `build/rv8e5/`: `explore.py`, `n8.py`, `trees.py` and `fuzz/Fuzz.java`.
- **Canonical bytes.** Each of these fails:
  - CRLF, and an extra final line break;
  - `M` for `M`, or `\/`, in a JSON string;
  - a raw `<!-- x -->` in the case-1 statement;
  - a zero-padded count (`00`) or line number (`051`).
- **One-character edits** (`Fuzz.java`, through `Rule3Record.check` in one JVM):
  - *What:* inserting, deleting or replacing one character, or inserting one of 49 strings: Markdown punctuation; `<!--`, `&#46;`, `_` and `\/`; CR, LF, CRLF and tab; U+2028, U+0085, U+00A0, U+FEFF, U+200B and U+202E; and the lines `## What rule 3 read`, `- Path: c/x` and `- Taken: MIT`.
  - *On what:* 20 000 to 30 000 mutants each of four canonical records:
    - a pin record;
    - the set's r0;
    - a record with the program's license file and a `LicenseRef` line from it;
    - a choice `MIT OR Apache-2.0` with `Taken: MIT`, and a dep5 entry `LicenseRef-in-text-file AND MIT`.
  - *What it passes:* only these changes:
    - a letter, digit, `.`, `+`, `-`, `/` or inner `_` in a header value or a read path;
    - a `:` or `_` in the `Upstream` URL;
    - inside a JSON string, characters Markdown shows as written, mostly in dep5 patterns that match no copied file.
  - *What it never passes:* a `<`, `&`, `*`, backtick, `[` or `]`; a `_` at a word's edge; a line break; or a heading. That is, no change that Markdown reads as markup.
- **The record's JSON strings.**
  - The ASCII punctuation the writer leaves unescaped has no inline meaning in CommonMark (6.1 to 6.7), except the backslash escape (2.4).
  - The writer writes `\` only in `\\`, `\"`, `\n`, `\r`, `\t` and `\uXXXX`. Markdown shows these as `\`, as `"`, or as written.
  - The writer's arrays never stand before a `(`, and no line of the document can be a link reference definition (4.7), so nothing is a link.
- **The adapter's new skip.** A task `Ex..A` (a segment, not `..`) and a program in a sub-directory of the task are adapted, and their records pass. Each of these is a `LICENSE_UNCLEAR` skip with nothing written:
  - the tasks `ExA_`, `_ExA`, `Ex A`, `Ex*A*` and ``Ex`A``;
  - a program `Main_.java`.
- **The header's licensing lines.** Each of these fails: a `Taken` line beside a single identifier, a `Taken` that is not one of the choices, and an `AND` with a license not on the allowlist.
- **What the adapter's change can do.** It only adds skips:
  - `sourceMd` now runs before the compile;
  - `recordable` is now the writer's path alphabet;
  - a header comment's path is exempt, but a header comment never adds a record line, and its path is the program's, which the writer checks.

## R5.6 Notes (not findings)

- **N8, closed.** Its records are r78 and r79.
- **N9, closed.** The builder's tests and the gate's self-test now write the adapter's items.
- **N10. The check takes the record's account of upstream as written.**
  - The writer fixes the alphabets and some relations: the verdict path, from the set and the task; the class in the `Task` line; the program's license-file name.
  - It does not fix three relations the adapter always keeps:
    - `Path` is below `java/<set>/<task>/` and ends in `.java`;
    - each kept license file's name is the last segment of its upstream path, and all of them are in one directory that holds `Path`;
    - the program's license file has the upstream path `Path` + `.license`.
  - With the header changed in these ways, `licenses check` passes a `LicenseRef` line from a by-path file that the adapter would never read for the program. Each record is a canonical document:
    - a kept license file `c/LICENSE`, with a line from `c/REUSE.toml` (`path = "**"`);
    - `Path` `c/x/Main.java` under the task `ExA` of `jpf-regression`, with the same line;
    - a kept license file `X` from `c/other/X`, or `LICENSE` from `c/other/big.c`, each with a line from that path's `.license`;
    - `Path` `java/jpf-regression/ExA/big.c`;
    - a kept license file and a `REUSE.toml` in another task's directory, or `Path` in another task, with its `.license`.
  - As the record shows them, each line's by-path file belongs to a copied file. So the case holds "as far as the record shows it", which is the promise's bar for the check (section 3). What is wrong is the record's account of upstream, and the check reads no upstream.
  - Fixing these relations in the writer would narrow forged records, but not close them. `Path` `java/jpf-regression/ExA/sub/Main.java` with a line from its `.license` is consistent, and wrong only against upstream. None of the pin's 104 records would change.
- **N11. Unicode format characters.**
  - The writer leaves C1 controls and format characters (U+200B, U+202E, U+FEFF, U+2028) as written. CommonMark shows them, but after U+202E a browser's bidirectional algorithm reorders the rest of the line.
  - They can be only where the check passes the entry anyway, such as a dep5 pattern that matches no copied file, and the check reads the logical text. So they can confuse a reader, but they let no line through that the text does not back.
  - Escaping every character above U+007E would make the record ASCII.
- **N12. The kept license file of the program is not read.**
  - The check reads `SOURCE.md`, and the license files by name. So `<OrigClass>.java.license`, kept beside the copy, may say `SPDX-License-Identifier: GPL-3.0-only`, while the record's `LicenseRef` line from the same upstream file records `LicenseRef-in-text-file`. `licenses check` passes that directory.
  - The promise's check asks for "a license file and a `SOURCE.md`", so this is outside it. The kept copy is in the directory, though, so a later check could compare it byte for byte with the recorded entry.
- **N5 and N7, still open** (R4.8).

## R5.7 For the person

- **Approved.** The round-5 check closes F13, F14 and N8 by construction.
  - A `SOURCE.md` passes only if it is byte for byte what the adapter's writer makes of its fields.
  - The writer's output holds no text that Markdown reads as markup: every value is in an alphabet Markdown shows as written, or is a JSON string with Markdown's metacharacters escaped.
  - I found no probe against the re-render that passes a line which the record, as Markdown shows it, does not back.
- **The taking side is unchanged:** the same 104 programs and the same copies. The records differ only in their escaping.
- **What stays outside, as notes:**
  - N10: the record's account of upstream (which file was copied, from where) is taken as written. The promise's check asks for no more, and no check that reads no upstream can verify it fully.
  - N11: Unicode format characters can confuse a reader of the record, but pass no line.
  - N12: the kept `.license` copy is not compared with its recorded entry.

  Each would be a later, narrowing change, and none changes what M4 copies.
- **The merge gate must be green.** My gate run is in R5.8.

## R5.8 Gate

I ran `make gate` once, at `940b7886` (this verdict's commit). It ran in the foreground: started detached, then waited on from the foreground. The 1-minute load was 6.1 at the start and 26.8 at the end.

The gate **passed: ok, 484.2 s of 600, exit 0.** Every step was ok, none was cancelled, and none was over its cap.
- The set M4-T8e: 130.0 s wall, 30.1 CPU s, factor 1.00 (402 ok, 0 FAIL, 23 narrower).
- 30 review sets were memoized (ok). The 20 that ran are in the table below.

| Step | Result | s | CPU s |
|---|---|---|---|
| content hash, install, lint, fixtures build, list, forbidden keyword, mutation self-test, check-promise, lake build, gradle build, golden IR and Lean, check-roles | ok | 1.9, 0.6, 1.3, 2.4, 1.1, 0.0, 3.8, 0.0, 0.5, 2.1, 9.1, 12.4 | |
| review fixtures: M4-T8e | ok | 130.0 | 30.1 |
| review fixtures: M1-S1, M1-T1d, M2-S1, M2-T6a, M3-D2spike, M3-S1, M3-T12, M3-T18, M3-T1a, M3-T1c, M3-T3b, M3-T3c, M3-T6, M4-T15b, M4-T16b, M4-T1a, M4-T1d, M4-T1e, M4-T3a | ok | 97.1, 66.3, 28.3, 41.0, 107.6, 53.9, 97.4, 0.5, 66.4, 51.2, 97.7, 122.3, 72.1, 31.0, 20.6, 6.3, 67.7, 31.2, 96.0 | 39.2, 21.2, 17.4, 16.6, 36.2, 19.3, 16.7, 0.0, 33.8, 25.1, 37.5, 28.3, 22.2, 7.0, 6.1, 3.6, 20.6, 8.7, 25.1 |
| the other 30 review sets | ok (memoized) | | |
| build of generated code, conformance quick, determinism, diff quick, evidence --all, coverage, licenses of the public fixtures | ok | 63.1, 16.1, 90.9, 25.0, 21.8, 3.4, 0.6 | 21.8, 6.3, 20.3, 10.6, 8.9, 1.5, 0.3 |

The merge gate (`ops/merge`) runs every step again, and it must be green.

---


## Builder request, round 4 (2026-10-07)

Diff: `main...M4-T8e`. The person authorized this continuation on 2026-10-06
at about 17:20 after the third rejection. `main` was merged first (`c355bd9a`).
Scope is F10–F12 (R3.5, records r59–r68), using the reviewer's two plants
checked in R3.6: the whole `SOURCE.md` must fit the adapter's closed envelope,
its record runs to EOF, and any lone CR fails. The writer's format and the
eight reviewed readings are unchanged. Unit and gate self-test setup now
supplies complete envelopes; no fixture or verdict was edited.

Implements decision “M4-T8e”, item 8; `plan/M4-tasks.md`, M4-T8e, “The builder
(round 4)” and “The reviewer step (round 4)”; `docs/promise/licenses.md` section
3; `docs/fixture-format.md` 13.3; PLAN §10.3 and §11.8, with the person's
explicit authorization to continue after round 3.

Readings: `frontend/license/src/main/java/achates/license/ReviewedReadings.java`
and `frontend/license/src/main/resources/readings/`, unchanged in this repair.
Set: `tests/fixtures/review/M4-T8e/`, unedited: **391 ok, 0 FAIL, 23 narrower**.
The retained word list is main's unchanged `frontend/adapter/.../Mentions.java`,
used only to add skips for code after the header; none authorizes prose.

Acceptance: **340 module tests pass** (60 adapter, 54 license, 226 CLI);
gate/fetch self-tests pass; pin `4722a2aeea224f89669edb1d4eba8a9bb8324f4c`
produces **104 adapted / 217 skipped**, and all **104 license records pass**.
One foreground `make gate`: **budget-only failure, 605.4 / 600 s**, every
completed step ok, no assertion failure or OVER CAP. Cut M4-T16c, M3-T3a,
M2-T1e and M3-T1a; M4-T8e and `evidence --all` did not start in the gate.
This counts under the project's gate rule; not rerun. Full table, unstarted
checks and timings: `docs/runs/M4.md`, “M4-T8e round 4”. Merge gate must be green.

Next: reviewer round 4 through `ops/finish -f builder M4-T8e`.

Pre-commit `make t0`: all steps pass, **51.3 s of 60**; normal hook required.

# M4-T8e, the reviewer step, round 4 of this design's review (round 7 for the person)

**Reviewer**, 2026-10-07, on branch `M4-T8e` at `e8609c3e` (the builder's round-4 request, after its merge of `main` at `c355bd9a`), as `agents/reviewer.md` says. This session ran on Opus 5.5 (`claude-opus-5-5`); `agents/models.toml` gives the builder Codex `gpt-6.1-sol`.

**Scope.** The person chose this round after the third rejection (`STATUS.md`, "Answered: M4-T8e's third rejection"): only the fix of F10 to F12 (R3.5, records r59 to r68), the closed grammar for the whole of `SOURCE.md`. I probed nothing else: not the adapter, not the readings, not the by-path grammar. The status line says `rejected (round 4)`. `ops/finish` stops at a round of 3 or more, so the person decides again.

**Read:**
- the round-4 request, and `git show e8609c3e` for `Rule3Record` (`parse`, `check`, `sourceFormError`), its tests, the gate's self-test records in `scripts/gate.sh`, and its change to `docs/fixture-format.md` 13.3;
- `SourceMd` and `PublicLicenses` (unchanged), and `Adapter.sourceMd`, which writes the file;
- CommonMark 0.31.2, sections 2.1, 2.5, 4.6, 5.2, 6.1, 6.2 and 6.6.

**Not read:** `docs/notes/m4-t8e-round4.md`, the builder's run log in `docs/runs/M4.md`, and its change to `docs/licenses.md`.

**`main` since round 3** gained M4-F7 and M4-F5b (merged at `c355bd9a`). Neither changes `frontend/adapter`, `frontend/license`, or anything the set reads. The builder's commit changes no fixture and nothing under `docs/promise`.

## R4.1 The property

The same as in R3.1. A statement line passes only where a reviewed reading backs it, at a place of the right kind, and the case's requirements hold as far as the record shows them; every other line fails. The record is a Markdown file, so what it shows is what Markdown shows. For this round: what the check reads in `SOURCE.md` is what Markdown shows there, no more and no less.

## R4.2 Round 3's findings on the round-4 code

`bash tests/fixtures/review/M4-T8e/run.sh .`, with the set as round 3 left it, gives **391 ok, 0 FAIL, 23 narrower** (26.1 user + 2.2 sys s). The 10 red lines of round 3 are ok:
- **F10, fixed for r59 to r64.** The record runs to the file's end, and every line after its heading must be one of its forms, so no second heading or HTML comment can follow it. F13 below is what is left: a heading before the record.
- **F11, fixed for r65 to r67.** The header must be one line per key, each key once, as `- Key: value`, and the `License files` line a list of `` `name` (upstream `path`) `` items. F13 and F14 below are what is left: the text in those lines.
- **F12, fixed.** A CR that is not part of a CRLF fails anywhere in the file (r68; `CR CR LF` fails too). CommonMark has no other line ending (2.1).

## R4.3 The readings and the pin

- **The readings:** all 9 readings lines are ok, and the table is unchanged.
- **The pin:** my fetch at `4722a2ae`, then `bin/achates adapt --out build/rv8e4/adapted --all-reasons`.
  - **104 adapted, 217 skipped,** byte-identical to rounds 1 to 3 (`diff -r`).
  - `tools/pin8d.py`: **0 FAIL.**
  - `licenses check` on a scratch root holding the 104: **104 ok, 0 failing.**

## R4.4 What is filed

These go in `tests/fixtures/review/M4-T8e/`; its `README.md` has a row for them:
- **9 crafted records, r69 to r77,** in `tools/review8d.py`. The check must fail each one. Each changes the crafted header or its adapted list (`SOURCE_EDITS`).
- **The crafted header's adapted list is now in the adapter's form:** its items and one parameter line, instead of "1. Nothing (…)". On the branch, the 391 older lines come out the same. A check that holds the list to the adapter's form still passes the controls.
- **The floor is 379,** the judge's own count. `run.sh` takes **about 29 CPU s alone** (26.5 user + 2.2 sys).

**On the branch:** `bash tests/fixtures/review/M4-T8e/run.sh .` gives **391 ok, 9 FAIL, 23 narrower.** Each FAIL line is one of the findings below: `licenses check` passes the record (exit 0).

## R4.5 Findings (each is a red line of the set)

Both are of one kind. The closed form fixes the shape of each line, but not the text in it:
- in `sourceFormError`, every header value is `\S.*`;
- every line of the adapted list is `\d+\. \S.*` or `   - \S.*`.

Markdown reads that text, so a line in the right shape can still hold a heading or a hidden block, or show a value other than the one the check reads. 13.3 now says that the check validates "the whole `SOURCE.md` under the adapter's closed form", with "the `## What was adapted` numbered list (with its parameter subitems)". These records are in no form the adapter writes, and the check passes them.

### F13. The adapted list holds any block (r69 to r72)

A list item holds any block (CommonMark 5.2), so the text after `6. ` or `   - ` can start a heading or an HTML block.
- **r69:** an item `6. ## What rule 3 read`, then the sub-item `- Rule 3 statement: …, paths that hold none of the files ["java/jpf-regression"]: …`. Markdown shows a level-2 heading "What rule 3 read", with a case-2 line under it whose path holds the copied file. The check never reads that line. This is F10 again, before the record instead of after it.
- **r70:** the same, as two sub-items of the parameter item.
- **r71:** SPDX `MIT OR GPL-3.0-only`, and no `Taken` line in the header.
  - An item `6. <!-- the license taken` opens an HTML block (4.6, type 2), which holds the item's sub-items up to `-->`. One of them is `- Taken: MIT`, and Markdown shows an empty item 6.
  - `SourceMd` reads `Taken:` in any bullet, at any indentation, so it reads the hidden one.
  - As Markdown shows it, the record names a choice and no license taken. `licenses check` fails that ("a line 'Taken: <identifier>' names the one taken"): a probe of the same record without the hidden item fails.
  - This is F11 again, for `Taken`.
- **r72:** the same with `6. <?the license taken` (4.6, type 3, a processing instruction), which an HTML renderer does not show either.

### F14. The header's values are read as written, not as Markdown shows them (r73 to r77)

`copiedPaths` takes the `Path` value and each `(upstream `…`)` path as raw text, and the check binds a `.license` file or a `REUSE.toml` to that text. In each record, Markdown shows the program's copied file. The `LicenseRef` line comes from a by-path file that is not that file's (r32 and r31 of round 1), and the check passes it.
- **r73:** `- Path: java/jpf-regression/ExA/Main.java<!-- c/other/big.c -->`. The inline comment is hidden (6.6), so Markdown shows `…/Main.java`. The `LicenseRef` line is from `` `java/jpf-regression/ExA/Main.java<!-- c/other/big.c -->.license` ``, and its code span shows all of that.
- **r74:** `Main&#46;java`, which Markdown shows as `Main.java` (2.5). The line is from `` `…/Main&#46;java.license` ``.
- **r75:** `java/jpf-regression/_ExA_/Main.java`, which Markdown shows as `…/ExA/…` in emphasis (6.2). The line is from `` `…/_ExA_/Main.java.license` ``.
- **r76:** a `License files` item `` `X` (upstream ` c/other/X `) ``. A code span drops one space at each end (6.1), so Markdown shows `c/other/X`. The line is from `` ` c/other/X .license` ``.
- **r77:** `- Path: c/../java/jpf-regression/ExA/Main.java`, with the line from `c/REUSE.toml` with `path = "**"`.
  - The copied file is not below `c/`, and the check binds `c/REUSE.toml` to it by its text (`startsWith`).
  - This is no Markdown effect. It is a value in a form the adapter never writes: the adapter writes `up.rel` of the program. The fix is the same.

13.3 says that "a hidden or alternate-bullet path line cannot supply a copied path". In r73 to r75, a hidden or rewritten part of the path line supplies it.

**My wording is at fault again.** The builder's `sourceFormError` is the plant I gave in R3.6, nearly line for line, with its `\S.*` values and its open adapted list. I tried that plant against round 3's 10 lines only, not against new probes. R3.6 said "a closed grammar", but what I planted closed the lines, not the text in them.

## R4.6 Power, and the fix I suggest

I planted the fixes in scratch copies of `Rule3Record` and `SourceMd`, on top of the builder's code, put first on the class path (`build/rv8e4/plants/plant.py`):

| Plant | Red lines that turn ok | Still red |
|---|---|---|
| every line before the record in the adapter's form (below) | all 9 | none |
| `SourceMd` reads only the header's `- SPDX:` and `- Taken:` lines | r71, r72 | r69, r70, r73 to r77 |
| both | all 9: **400 ok, 0 FAIL, 23 narrower** | none |

With both, `licenses check` passes the pin's 104 records. The plant's form:
- the title is `# ` and a Java identifier, and the header keys come in the adapter's order;
- `Path` and each `License files` path are segments of letters, digits, `.`, `+`, `-`, and `_` between two letters or digits, with no `.` or `..` segment;
- `SPDX` and `Taken` are identifiers, and `Commit` is 40 hex digits;
- the adapted list is the adapter's item sentences, numbered from 1 (the rename item optional), with parameter lines only after the parameter item; their free parts are inside code spans only;
- `Upstream`, `Task` and `Upstream verdicts` stay free: nothing reads them, and a list item's inline text cannot reach another line.

**Before suggesting it, I attacked the plant** with this round's probes and these:
- a visible `Taken` sub-item;
- a statement as a bare sub-item;
- a heading with a closing sequence in an item;
- a backslash, and a link, in `Path`;
- `CR CR LF`.

Only the controls pass. The point is that each value the check reads is in characters Markdown shows as written, and that no line before the record can start any block but a paragraph. A list of forbidden constructs (`<!--`, `<?`, `&`, `_`, …) would leak, as the fixes of F8, F9 and F11 did.

The form is the builder's to choose. Since the adapter writes these lines, a path outside the set would be a `LICENSE_UNCLEAR` skip ("cannot be represented in SOURCE.md"), as `recordable` already does for a backtick. None of the pin's 104 programs is affected.

## R4.7 What I tried that did not break it

- **The record after its heading.**
  - A heading of any form after the record, such as `## Notes`, fails.
  - So do the set's r52 to r64 and r68 (subsection, indented, setext, hidden and closing-sequence headings, HTML comments, a lone CR) and `CR CR LF`.
- **The header's shape.** Each of these fails:
  - a `*` or `+` bullet, and a tab after the colon;
  - a key twice, an unknown key, a missing key;
  - a BOM before the title, and two blank lines before `## What was adapted`.
- **U+2028.** `\S` in `- Upstream: \S.*` matches a U+2028, so `- Upstream: <U+2028>- Path: c/other/big.c` fits the form. Java's `(?m)^` then finds a second `- Path:` after it, and `copiedPaths` gives nothing, so the `LicenseRef` line fails. The same holds for a second `- License files:`. It is stricter, not looser, and CommonMark shows the character inside the line.
- **Values where the form holds.**
  - A backslash in `Path` fails (`byPath` refuses `\`).
  - A link `[…](c/other/big.c)` fails, being outside the entry grammar.
  - An inline comment inside a `License files` code span is shown as written (6.1). So the check reads what Markdown shows.
- **`SPDX` and `Taken`.** `SourceMd` reads only identifiers joined by `AND` or `OR`, so the header's `SPDX` value cannot hide text. A hidden second `SPDX` or `Taken` beside a visible one fails as "more than one".

## R4.8 Notes (not findings)

- **N5, still open.** Nothing reads the dep5 header's free text (R3.8).
- **N7, still open.** The check does not compare the `License files` names with the directory's files. With R4.6's form, the names are a closed list, so it could.
- **N8, stands.** A recorded dep5 pattern may hold `<!--`, and then Markdown hides part of the statement line. The check reads all of it.
- **N9, the builder's own records.**
  - `ReadLicensesTest`, `LicensesCommandTest` and the gate's self-test in `scripts/gate.sh` write an adapted list `1. Nothing (a unit-test record).` / `(a gate self-test record)`.
  - A check that holds the list to the adapter's form fails them. They would need the adapter's items, as this set's crafted header now has.

## R4.9 For the person

- **The taking side held:** the pin's 104 programs are byte for byte those of rounds 1 to 3, and this round changed nothing that adapts.
- **The record check is better than at round 3:**
  - the record runs to the file's end;
  - no lone CR is left;
  - each header line has one shape.
- **It still leaks, through my own suggestion again:**
  - the plant I gave in R3.6 closed the shape of each line, but left the text in it to Markdown;
  - each of rounds 2, 3 and 4 found a leak in what the previous round suggested;
  - R4.6's plant closes the text as well: all 9 lines turn ok, and the pin is not affected.
- **What happens now is the person's decision** (decision "M4-T8e", item 15; PLAN §11.8): another round on R4.6's form, or the default of item 15.

## R4.10 Gate

I ran `make gate` once, at `fa81ab86` (this verdict's commit). It ran in the foreground: started detached, then waited on from the foreground. The 1-minute load was 27.9 at the start and 9.8 at the end.

The gate **FAILED, 537.2 s of 600, exit 2, on the M4-T8e set alone.** The set is red with exactly the 9 lines of R4.5 (391 ok, 9 FAIL, 23 narrower; floor 379; 78.1 s wall, 29.7 CPU s, no OVER CAP). Every other step was ok, and none was cancelled. 25 review sets were memoized (ok); the 22 that ran are below.

| Step | Result | s | CPU s |
|---|---|---|---|
| content hash, install, lint, fixtures build, list, forbidden keyword, mutation self-test, check-promise, lake build, gradle build, golden IR and Lean, check-roles | ok | 2.3, 0.9, 1.7, 4.1, 1.7, 0.0, 5.6, 0.7, 0.2, 4.5, 5.6, 4.1 | |
| review fixtures: M4-T8e | **FAILED (1)** | 78.1 | 29.7 |
| review fixtures: M1-S1, M1-T1d, M2-S1, M2-T1e, M2-T6a, M3-D2spike, M3-S1, M3-T12, M3-T18, M3-T1a, M3-T1c, M3-T3a, M3-T3b, M3-T3c, M3-T6, M4-T16b, M4-T16c, M4-T16d, M4-T1a, M4-T1e, M4-T3a | ok | 88.1, 62.2, 23.3, 66.6, 35.0, 101.2, 46.5, 92.4, 0.3, 53.4, 62.6, 83.4, 70.6, 86.9, 47.1, 14.4, 73.2, 95.8, 6.8, 26.9, 67.0 | 48.2, 24.2, 17.5, 36.0, 16.4, 36.1, 22.9, 17.8, 0.0, 34.0, 42.7, 30.7, 37.6, 31.3, 22.9, 6.2, 21.6, 32.1, 3.8, 8.8, 27.4 |
| the other 25 review sets | ok (memoized) | | |
| build of generated code, conformance quick, determinism, diff quick, evidence --all, coverage, licenses of the public fixtures | ok | 76.7, 27.9, 97.3, 25.0, 15.6, 6.0, 1.6 | 22.1, 11.7, 20.5, 10.5, 8.7, 1.7, 0.3 |

The merge gate must be green. The set turns green when a fix closes F13 and F14, if the person sends the task on (R4.9).

## Builder request, round 3 (2026-10-06)

Diff: `main...M4-T8e`. F5–F9 repaired: TOML comments outside strings are
rejected; recorded entries must match copied paths and give every other value
an exact reviewed reading with no statements; LicenseRef context is empty;
duplicate source/license-file lines supply no copied paths; subsection or
indented headings cannot hide record lines. Fixtures and the eight readings
are unchanged. Details: `docs/notes/m4-t8e-round3.md`.

Acceptance: 331 module tests pass; unchanged review set 381 ok, 0 FAIL,
23 narrower; pin 104 adapted/217 skipped, with all 104 license and independent
reviewer pin checks passing; gate/fetch self-tests pass. One foreground gate
**failed at 602.7/600 s**, with M3-T3b **OVER CAP** (all assertions ok,
95.6 CPU s / 60.0) and four sets over their remaining slices. This is not a
budget-only pass; no gate rerun. The M4-T8e set and several other steps did
not start in the gate. Full table: `docs/runs/M4.md`, “M4-T8e round 3”.
The merge gate must be green. Next: reviewer round 3 through
`ops/finish -f builder M4-T8e`.

Pre-commit `make t0`: all steps pass, 6.5 s of 60; normal hook required.

# M4-T8e, the reviewer step, round 3 of this design's review (round 6 for the person)

**Reviewer**, 2026-10-06, on branch `M4-T8e` at `74511e55` (the builder's round-3 request; `main...HEAD` from `e58d9493`), as `plan/M4-tasks.md` (M4-T8e, "The reviewer step (round 4)") and `agents/reviewer.md` say. This session ran on Opus 5.5 (`claude-opus-5-5`); `agents/models.toml` gives the builder Codex `gpt-6.1-sol`.

**Round numbers.** This is the design's round 3, its last (decision "M4-T8e", items 2 and 15; PLAN §11.8). The status line says `rejected (round 3)`: three rounds without agreement. `ops/finish` stops there, and the person decides (R3.9).

**Read:**
- decision "M4-T8e", items 3 to 8 and 15, and the round-3 request;
- `git show 74511e55` for `frontend/license` (`RecordedByPath`, `Rule3Record`), `frontend/adapter` (`ByPath`), and its change to `docs/fixture-format.md` 13.3;
- `Adapter.sourceMd` (the `SOURCE.md` the adapter writes), `ReadLicenses` and `SourceMd` (unchanged since round 2);
- for Markdown, CommonMark 0.31.2, sections 2.1, 4.2, 4.3, 4.6, 5.3 and 6.6.

**Not read:** `docs/notes/m4-t8e-round3.md`, the builder's run log in `docs/runs/M4.md`, and its change to `docs/licenses.md`.

**`main` since the branch base** gained M4-F7 and M4-F5b after round 2's list. None of them changes `frontend/adapter`, `frontend/license`, or anything the set reads.

## R3.1 The property

The same as in section 1 and R2.1. For the check, a statement line passes only where a reviewed reading backs it, at a place of the right kind, and the case's requirements hold as far as the record shows them. Every other line fails. The record is a Markdown file, so what it shows is what Markdown shows.

## R3.2 Round 2's findings on the round-3 code

`bash tests/fixtures/review/M4-T8e/run.sh .`, with the set as round 2 left it, gives **381 ok, 0 FAIL, 23 narrower** (24.0 user + 2.1 sys s). The 25 red lines of round 2 are ok:
- **F5, fixed.** In `ByPath.reuse`, `#` is no line form and no part of a value outside a string, so a `REUSE.toml` with a comment is unclear. 39a to 39e are skipped, and the control 39z is taken. `version = 1` must now be exactly that.
- **F6, fixed.** `RecordedByPath` reads the entry's patterns in item 6's grammar. It matches them against the copied paths with the adapter's matching, relative to a `REUSE.toml`'s directory (r39 to r44).
- **F7, fixed.** Every other value, with its continuation lines, must be the text of a by-path value reading that lists no statement. A `REUSE.toml` value is taken as written, quotes included, so it has no reading (narrower, as in the adapter). The context of a `LicenseRef` line must be empty, and a comment fails (r45 to r48, r56 to r58).
- **F8, fixed for r49 to r51.** Exactly one `- Path:` line and one `- License files:` line, or no path is copied. F11 below is what is left.
- **F9, fixed for r52 to r55.** The section ends only at an unindented `#` or `##` heading. F10 below is what is left.
- **N4, closed.** The section's heading is found with up to three spaces before it. With four, the check fails "no record".

## R3.3 The readings and the pin

- **The readings:** all 9 readings lines are ok, and the table is unchanged.
- **The pin:** I used my fetch at `4722a2ae`, then `bin/achates adapt --out build/rv8e3/adapted --all-reasons`.
  - **104 adapted, 217 skipped,** byte-identical to rounds 1 and 2 (`diff -r`).
  - `tools/pin8d.py`: **0 FAIL.**
  - `licenses check` on a scratch root holding the 104: **104 ok, 0 failing.**

## R3.4 What is filed

These go in `tests/fixtures/review/M4-T8e/`; its `README.md` has a row for them:
- **10 crafted records, r59 to r68,** in `tools/review8d.py`. The check must fail each of them. Three of them change the header of the crafted `SOURCE.md` (`SOURCE_EDITS`).
- **The floor is 370,** the judge's own count. `run.sh` takes **about 27 CPU s alone** (25.1 user + 2.1 sys).

**On the branch:** `bash tests/fixtures/review/M4-T8e/run.sh .` gives **381 ok, 10 FAIL, 23 narrower.** Each FAIL line is one of the findings below. No tree is new: the adapter's side held (R3.7).

## R3.5 Findings (each is a red line of the set)

All three are in the check, and they are of one kind. The check reads `SOURCE.md` as lines of text split at LF, and finds its parts by exact strings, but Markdown reads the same bytes in another way. So a record can show one thing while the check reads another. None of them is in the adapter, and none changes what the pin's 104 records say.

### F10. The check reads only the section whose heading is exactly `## What rule 3 read` (r59 to r64)

CommonMark reads each heading below as the same level-2 heading, "What rule 3 read": in 4.2, a closing sequence and the spaces around the content are not part of it, and 4.3 gives the setext form. Each record holds the pin's case-1 section, which passes. A second section follows under such a heading, with a case-2 line whose path holds the copied file. The check ends its section at the second heading and never reads that line. Its own rule, "more than one section", fails a second exact heading, but none of these:
- **r59:** `## What rule 3 read ##`;
- **r60:** `## What rule 3 read ` (a trailing space);
- **r61:** `##  What rule 3 read`;
- **r62:** after a section `## Notes`, `What rule 3 read` underlined with `---`.

The reverse also passes: Markdown shows only the lookalike, and the check reads an exact heading that Markdown hides.
- **r63:** the exact section is in an HTML comment (4.6, type 2), and a `## x` inside the comment ends it for the check. Then comes the visible `## What rule 3 read ##` with the case-2 line.
- **r64:** the visible section comes first, then `<!--` and the exact section, to the file's end. An HTML block whose end condition is never met runs to the end of the document (4.6). So Markdown shows nothing of the exact section, and it is the only one the check reads.

`docs/fixture-format.md` 13.3 says that `SOURCE.md` *ends* with the section, and item 8 says that every other line fails, case 2 included.

**My wording is partly at fault again.** In round 2 (F9), I suggested that the section end "at a level-1 or level-2 heading with no space before it, or at the file's end". That allows another section after it. And N4 found the heading by its text, without asking how Markdown finds it.

### F11. The copied paths come from a line that Markdown hides, while the header's line is in a shape the check does not read (r65 to r67)

F8's fix counts the lines that start with exactly `- Path: ` and `- License files: `. But the header's line can take another shape that Markdown shows the same way, with the counted line hidden:
- **r65:** the header's line is `* Path: java/jpf-regression/ExA/Main.java` (a list item, 5.3), and `- Path: c/other/big.c` is in an HTML comment. The hidden line is the only one the check counts, so it passes r32's `LicenseRef` line from `c/other/big.c.license`.
- **r66:** the same, with a tab after the header's `- Path:`.
- **r67:** the header's one `- License files:` line, with an inline HTML comment (6.6) that hides ``(upstream `c/other/X`)``. Markdown shows one kept license file, `java/jpf-regression/LICENSE`, and the check binds `c/other/X.license` too.

`SourceMd` reads `SPDX:` and `Taken:` in any bullet, so the check does not hold the header to the adapter's shape anywhere.

**My wording again:** in round 2, the fix I asked for was "exactly one `- Path:` line and one `- License files:` line in `SOURCE.md`", and the builder implemented it as written.

### F12. A lone CR ends a line for Markdown, but not for the check (r68)

In CommonMark, a line ending is LF, CR LF, or a CR that no LF follows (2.1). The check turns CR LF into LF and splits at LF only. In r68, a read line holds a CR and then:

`- Rule 3 statement: README.md, line 1, paths that hold none of the files ["java/jpf-regression"]: "The programs in java/jpf-regression are under the GPL-3.0-only." (read with [])`

Markdown shows this as a list item of the section: a case 2 whose path holds the file. The check reads it as part of the read line's path, and nothing checks a read path. The adapter writes no CR into a path (`recordable`).

## R3.6 Power, and the fix I suggest

I planted the fixes in a scratch copy of `Rule3Record`, put first on the class path (`build/rv8e3/plants/plant.py`):

| Plant | Red lines that turn ok | Still red |
|---|---|---|
| the record is the last section: no heading ends it | r59 to r63 | r64 to r68 |
| `SOURCE.md` in the adapter's closed form up to the record, with no CR other than in CR LF (see below) | r63 to r68 | r59 to r62 |
| both | all 10: **391 ok, 0 FAIL, 23 narrower** | none |

The closed form is: the title, the sentence, one line for each header key in its own form, the adapted list, then the record. The `License files` line is a list of ``` `name` (upstream `path`) ``` items.

With both plants, `licenses check` also passes the pin's 104 records. So the fix is a closed grammar for `SOURCE.md`, as item 6 gives one for a by-path file: read the file as the adapter writes it, and fail anything else. It should not be another list of Markdown shapes. A list of heading forms or hiding places would leak as the fixes of F8 and F9 did: entity references, emphasis inside the heading, `<style>` blocks, and so on. The form is the builder's.

## R3.7 What I tried that did not break it

- **The adapter.** No tree is new this round, and the 96 trees of groups 33 to 39 hold. I read `ByPath.reuse` and its string reader: `#` outside a string is no line form and ends no value, and `version` must be exactly `1`.
- **The entry checks.** Each comes out as the adapter would decide.
  - *They pass:*
    - `Copyright:unknown`, with no space;
    - the pattern as the exact file, as `java/*/ExA/Main.java`, or as the kept license file;
    - the program's `.license` file with `SPDX-FileCopyrightText: unknown`;
    - `LicenseRef-in-text-file AND MIT` under the MIT;
    - the set's `REUSE.toml` with `path = "ExA/**"`.
  - *They fail:*
    - `AND Apache-2.0`, which is not covering;
    - a `.` component in a pattern;
    - a `REUSE.toml` value with an inline comment;
    - `SPDX-FileCopyrightText = "unknown"`: with its quotes, it has no reading, as in the adapter;
    - a `precedence`, `path = []`, and a second `[[annotations]]` in the entry;
    - `Copyright: unknown` with the continuation ` .`;
    - a second paragraph in a dep5 entry;
    - two `- License files:` lines.
- **The section.** Its heading passes with three spaces before it and fails with four ("no record"). A second exact heading after a `# x` fails ("more than one section").

## R3.8 Notes (not findings)

- **N5, still open.** Nothing reads the dep5 header's free text (`Format`, `Upstream-Name`, `Upstream-Contact`, `Source`) or the values of the entries for other files. Neither the words nor the decision reads them.
- **N7, the `- License files:` line against the directory.** The check does not compare the line's names with the files the directory holds. A record that adds ``, `GONE` (upstream `c/other/X`)`` passes with no `GONE` in the directory. The record shows the claim, so it is not filed. The closed form of R3.6 could check it.
- **N8, inline HTML in a recorded pattern.** A dep5 pattern may be any text, so a recorded entry can hold `<!--` and `-->` as patterns, and Markdown hides what is between them in the record line. The check reads all of it, and the adapter decided on all of it, so nothing passes that the record does not hold. It comes from the record's format (a statement written verbatim into a Markdown line), not from the check.

## R3.9 For the person

- **The taking side held for three rounds.** Over 96 new trees (groups 33 to 39) and the pin, the adapter never took a program that the words keep out:
  - F1 changed no outcome;
  - F5 was a case that the decision keeps out (`basis="decision"`);
  - the pin's 104 programs came out byte for byte the same in every round.
- **The record check is what failed,** each round in a new place: F2 to F4, then F6 to F9, now F10 to F12. Each round's fix followed my suggestion as written. My suggestion is what leaked twice: in F9 and again here, in F10 and F11. The fix planted in R3.6 closes this round's ten lines and costs the pin nothing.
- **Item 15:** if M4-T8e is rejected after its own three rounds, the default holds. `main`'s adapter stays, M4-F2 copies no program and closes with none, and the next decision records it. Whether to do that, or something else, is the person's decision, not mine.

## R3.10 Gate

I ran `make gate` once, at `f0abb515` (this verdict's commit). It ran in the foreground: started detached, then waited on from the foreground. The 1-minute load was 8.2 at the start and 16.9 at the end.

The gate **FAILED, 571.0 s of 600, exit 2, on the M4-T8e set alone.** The set is red with exactly the 10 lines of R3.5 (381 ok, 10 FAIL, 23 narrower; floor 370; 50.8 s wall, 28.0 CPU s, no OVER CAP). Every other step was ok, and none was cancelled. 24 review sets were memoized (ok); the 22 that ran are below.

| Step | Result | s | CPU s |
|---|---|---|---|
| content hash, install, lint, fixtures build, list, forbidden keyword, mutation self-test, check-promise, lake build, gradle build, golden IR and Lean, check-roles | ok | 1.4, 0.4, 1.1, 2.0, 0.9, 0.0, 4.6, 0.1, 0.2, 1.7, 10.1, 6.8 | |
| review fixtures: M4-T8e | **FAILED (1)** | 50.8 | 28.0 |
| review fixtures: M1-S1, M1-T1d, M2-S1, M2-T1e, M2-T3b, M2-T6a, M3-D2spike, M3-S1, M3-T12, M3-T13a, M3-T18, M3-T1c, M3-T3a, M3-T3b, M3-T3c, M3-T6, M4-T16b, M4-T1a, M4-T1d, M4-T1e, M4-T3a | ok | 99.9, 51.8, 25.1, 50.2, 67.6, 49.9, 115.6, 42.6, 145.5, 89.5, 0.2, 48.4, 58.5, 104.3, 107.4, 66.7, 18.1, 8.2, 76.6, 24.5, 93.7 | 38.9, 20.6, 17.4, 24.8, 43.0, 16.7, 36.7, 19.3, 17.1, 20.5, 0.0, 25.1, 22.8, 37.8, 28.1, 21.7, 6.1, 3.8, 20.3, 8.8, 25.4 |
| the other 24 review sets | ok (memoized) | | |
| build of generated code, conformance quick, determinism, diff quick, evidence --all, coverage, licenses of the public fixtures | ok | 111.9, 17.9, 145.0, 25.6, 20.6, 2.9, 0.6 | 22.5, 6.1, 21.1, 11.0, 8.8, 1.5, 0.3 |

The merge gate must be green. The set turns green when a fix closes F10 to F12, if the person sends the task on (R3.9).

## Builder request, round 2 (2026-10-06)

Diff: `main...M4-T8e`. F1–F4 are repaired: the NASA reading includes the
Apache sentences at local lines 12 and 15; LicenseRef records must come from
by-path files of the copied paths and name the reviewed identifier in their
recorded entry; every unread line in the rule-3 section fails, and `#2019`
cannot end the section. The adapter's prose decisions still use exact-byte
reviewed readings. No fixture, promise, trusted or governance path changed.

Acceptance: 328 module tests pass; unchanged review set 354 ok, 0 FAIL,
23 narrower; pinned adapter 104 adapted/217 skipped; all 104 license records
and the reviewer's existing pin checker pass; gate and fetch self-tests pass.
One foreground gate failed **only over budget, 603.7 s of 600**, with every
completed step ok and no OVER CAP. Cut: M3-T1a, evidence, M4-T8e and M4-T16c.
Not rerun under the repository's gate rule; the merge gate must be green.
Full table: `docs/runs/M4.md`, “M4-T8e round 2”.
Pre-commit `make t0`: all steps pass, 6.6 s of 60.

# M4-T8e, the reviewer step, round 2 of this design's review (round 5 for the person)

**Reviewer**, 2026-10-06, on branch `M4-T8e` at `a501d71b` (the builder's round-2 request; `main...HEAD` from `e58d9493`), as `plan/M4-tasks.md` (M4-T8e, "The reviewer step (round 4)") and `agents/reviewer.md` say. This session ran on Opus 5.5 (`claude-opus-5-5`); `agents/models.toml` gives the builder Codex `gpt-6.1-sol`.

**Round numbers.** This is the design's round 2 (decision "M4-T8e", items 2 and 15). A rejection now is round 2, and the design's next review is its third and last: if that one rejects, item 15 holds.

**Read:** `docs/promise/licenses.md` (v3), rule 3 and section 3; decision "M4-T8e"; the M4-T8e section of `plan/M4-tasks.md`; the round-2 request; `git show a501d71b` for `frontend/license` (`ReviewedReadings`, `Rule3Record`, the new `RecordedByPath`) and its changes to `docs/fixture-format.md` 13.3 and `docs/licenses.md`; and, for F5, `frontend/adapter/.../ByPath.java` (`reuse`, `matches`). **Not read:** the builder's notes (`docs/notes/m4-t8e-round2.md`) and its run log in `docs/runs/M4.md`. **`main` since the branch base** (`e58d9493..main`: M4-T16d, M4-T17, M4-T1f, M4-F9, M4-T7b) changes the scan, the closed-world CLI, CLI tests and `scripts/gate.sh`'s t0 Gradle filter. Nothing there is read by the adapter, the check or the set.

## R2.1 The property

The same as in round 1 (section 1 below). A program is taken only if `licenses.md` takes it; the adapter may be narrower than the words, never looser. Each text that rule 3 reads as prose passes only through a reviewed reading of its exact bytes, and a by-path file only in the closed grammar. `achates licenses check` passes a statement line only where a reviewed reading backs it at a place of the right kind, and as far as the record shows, the case's requirements hold. Every other line fails.

## R2.2 Round 1's findings on the round-2 code

`bash tests/fixtures/review/M4-T8e/run.sh .`, with the set as round 1 left it, gives **354 ok, 0 FAIL, 23 narrower** (23.6 user + 2.0 sys s). The 7 red lines of round 1 are ok:
- **F1, fixed.** The NASA reading now lists lines 6, 8, 12 and 15, each Apache-2.0 for its own place. The readings line `nasa` agrees with my reading (`tools/readings8e.py`). The other seven readings are unchanged, and the table still has exactly the eight texts.
- **F2, fixed for r31 and r32.** A `REUSE.toml` must be in a directory that holds a copied path, and a `.license` file must be named after one. F8 below is what is left.
- **F3, fixed for r33.** The check reads the license fields of the recorded entry. The entry must name the `LicenseRef`, and each other identifier must be covering. F6 and F7 below are the parts of the entry it still does not read.
- **F4, fixed for r34 to r36.** Every nonempty line of the section must be one of its forms, and `#2019` does not end it. F9 below is what is left.

## R2.3 Steps 2 and 4 again: the readings and the pin

- **The readings:** all 9 readings lines are ok. `ReviewedReadingsTest` was not my evidence: the pin is my own reading, dumped against the product's table in the same JVM.
- **The pin.** I used my fetch of SV-Benchmarks at `4722a2ae`, then `bin/achates adapt --out build/rv8e2/adapted --all-reasons`:
  - **104 adapted, 217 skipped.** The output is byte-identical to round 1's (`diff -r`). The four NASA statements name Apache-2.0, the covering license, so nothing more is recorded.
  - `tools/pin8d.py`: **0 FAIL.** `licenses check` on a scratch root holding the 104: **104 ok, 0 failing.**
  - `jbmc-regression` and `algorithms`: 209 `LICENSE_UNCLEAR` by rule 2 and 8 `MULTI_FILE`, as in round 1.
  - The pin holds no `REUSE.toml` and 42 `.license` files (none under `jpf-regression`), so F5's fix costs the pin nothing.

## R2.4 What is filed

These go in `tests/fixtures/review/M4-T8e/`; the `README.md` there has a row for each group:
- **Group 39** in `cases.py`, 6 trees. Five carry `basis="decision"`: 39a to 39e, each a root or set `REUSE.toml` with a comment. 39z, the same tree as 39a without the comment, is the control, and it is taken.
- **20 crafted records, r39 to r58,** in `tools/review8d.py`. The check must fail each of them, and the controls r37 and r38 still pass.
- **The judge** now prints "decision M4-T8e keeps it out" for a tree with `basis="decision"`, not "the words".
- **The floor is 360,** the judge's own count. `run.sh` takes **about 28 CPU s alone** (25.4 user + 2.3 sys), so the set stays within its cap.

**On the branch:** `bash tests/fixtures/review/M4-T8e/run.sh .` gives **356 ok, 25 FAIL, 23 narrower.** Each FAIL line is one of the findings below.

## R2.5 Findings (each is a red line of the set)

### F5. A comment in a `REUSE.toml` passes, and nothing reads it (39a to 39e)

`ByPath.reuse` skips every line that starts with `#`, and its string reader skips `#` to the line's end, inside arrays too. So a comment's words are read by no reviewed reading and by no grammar. The adapter takes each of these trees under the MIT, the covering license:
- **39a:** `# Some of these programs are under the GPL-3.0-only.` inside the annotation for `java/jpf-regression/**`;
- **39b:** a comment line before the annotation that gives the GPL to `java/jpf-regression/`;
- **39c:** `SPDX-License-Identifier = "MIT" # or, at your choice, the ISC`. This is a choice stated in a by-path file, and item 7 makes that unclear;
- **39d:** the set's `REUSE.toml` holding only `version = 1` and a comment that gives the GPL to its programs;
- **39e:** a comment inside the annotation's `path` array.

Decision "M4-T8e", item 6, gives `REUSE.toml` as `version = 1` and `[[annotations]]` tables with four keys whose values are strings or arrays of strings. "Anything outside it makes the program unclear: the whole file." A comment is none of those things. It is also free text, and the design's point is that free text passes only through a reviewed reading of its bytes (item 4 and "The weighing": "each free-text value in them takes a reading"). Debian's form has no comments in item 6's grammar, and `ByPath` refuses `#` there and in `.license` files. The words may take 39b and 39d, because a by-path file contradicts only through its entries, so these trees go by the decision. If the person reads TOML comments as inside item 6, these five lines go, and the rest of the review stands.
- **The fix:** a `#` outside a string makes a `REUSE.toml` unclear. A plant of exactly that (`text.contains("#")`, which is narrower still) turns 39a to 39e ok, and nothing else changes.

### F6. The check does not read the recorded entry's patterns (r39 to r44)

`RecordedByPath.fields` and `reuse` read `License` and `SPDX-License-Identifier`. They check that `Files` and `path` are present, but never what they say. Rule 3's case is "an identifier `LicenseRef-<x>` in such an entry", and such an entry is one "for a file to be copied, or for a directory that holds it". The record shows the entry's patterns, and item 6's matching is mechanical. Each of these passes, and must fail:
- **r39:** `Files: c/other/`;
- **r40:** `Files: java/jbmc-regression/`;
- **r41:** `Files:` with no pattern;
- **r42:** `Files: /java/jpf-regression/`, which is outside the grammar (item 6: no leading `/`);
- **r43:** a root `REUSE.toml` with `path = "c/**"`;
- **r44:** `java/REUSE.toml`, which is on the way, with `path = "jbmc-regression/**"`, relative to its directory.

The fix: each pattern is in item 6's pattern grammar, and one of them matches the record's `- Path:` (or a kept license file) under the adapter's matching. For a `REUSE.toml`, patterns are relative to the file's directory. `java/jpf-regression/` and the pin's continuation lines match, so r38 and the 104 pass.

### F7. The check reads nothing else of the recorded line: the entry's other values, a comment, the context (r45 to r48, r56 to r58)

Item 6: "each other value (`Copyright`, `SPDX-FileCopyrightText`) is a prose text of kind by-path value". The adapter reads each one through a reading, continuation lines included. The check skips them, skips `Copyright` continuation lines, accepts TOML comments in a recorded annotation, and never looks at `read with [...]` on a `LicenseRef` line. A by-path entry has no heading, label or cell, and the adapter always writes `[]`. In each record below, what the line shows names GPL-3.0-only, and the case lets through only the `LicenseRef`. These pass, and must fail:
- **r45:** `Copyright: This file is under the GPL-3.0-only.`;
- **r46:** `Copyright: unknown`, with the continuation ` but the programs are under the GPL-3.0-only`;
- **r47:** a `REUSE.toml` annotation with `SPDX-FileCopyrightText = "under the GPL-3.0-only"`;
- **r48:** the program's `.license` file with `SPDX-FileCopyrightText: under the GPL-3.0-only`;
- **r56 and r57:** r38 read with `["The programs in java/jpf-regression/ are under the GPL-3.0-only."]`, and with `["## GPL-3.0-only"]`;
- **r58:** a recorded annotation with a comment line that gives GPL-3.0-only to the set.

The fix: each such value, as written with its continuation lines, is the exact text of a by-path value reading that lists no statement (the pin's is `unknown`). A `LicenseRef` line's context is empty, and a recorded annotation holds no comment.

### F8. The check takes the copied paths from any `- Path:` or `- License files:` line of `SOURCE.md` (r49 to r51)

`copiedPaths` searches the whole file in multiline mode, and `SourceMd` does not read `- Path:`. So F2's binding holds only until a second line is added:
- **r49:** r32 with `- Path: c/other/big.c` inside an HTML comment, which Markdown does not show;
- **r50:** r31 with that line in another section, `## Also`;
- **r51:** r31 with a hidden `- License files:` line that names upstream `c/other/X`.

The copied file is the one in the header's list, `java/jpf-regression/ExA/Main.java`.
- **The fix:** exactly one `- Path:` line and one `- License files:` line in `SOURCE.md`, or none counts. The adapter writes one of each.

### F9. A heading inside the section ends the check's reading, but not Markdown's (r52 to r55)

`NEXT_HEADING` ends the section at any ATX heading of level 1 to 6, with up to three spaces before it. But the section's heading is of level 2:
- **r52 to r54:** a heading of level 3 to 6 is a subsection of "## What rule 3 read", not its end. r52 is `### More`, r53 is `###### x`, and r54 is `   ### More ###`;
- **r55:** a heading indented by two spaces after a list item is inside that item (CommonMark 5.2). The `- Rule 3 statement:` line after it is the next item of the same list.

In each, the case-2 line after the heading is a line of the record as Markdown shows it, and the check passes it unread. **This is my round-1 suggestion's fault:** I gave the closing rule as "one to six `#` then a space or the line's end", and the builder implemented it as written.
- **The fix:** the record is the last section the adapter writes. It ends only at a level-1 or level-2 heading with no space before it, or at the file's end. Any other heading line is a line of the section, and it fails.

## R2.6 Power

I planted the fixes this verdict suggests in scratch copies of the product's classes, put first on the class path (`build/rv8e2/plants/plant.py`):

| Plant | Red lines that turn ok | Still red |
|---|---|---|
| the section ends only at `^#{1,2}([ \t].*)?$` | r52 to r55 | the other 21 |
| exactly one `- Path:` and one `- License files:` line | r49 to r51 | the other 22 |
| the entry: patterns matched with the adapter's matching; each other value a reviewed by-path value; no context; no comment | r39 to r48, r56 to r58 | the other 12 |
| the adapter: a `REUSE.toml` with `#` is unclear | 39a to 39e | the 20 records |
| all four | all 25: **381 ok, 0 FAIL, 23 narrower** | none |

With all four, `licenses check` also passes the pin's 104 records. So the fixes I ask for are enough for the set, and they cost the pin nothing. They are suggestions; the form is the builder's.

## R2.7 What I tried that did not break it

- **The entry reader of F3's fix** (the identifiers):
  - it fails GPL in the `License` field, Apache-2.0 beside the `LicenseRef` (not covering), a second `SPDX-License-Identifier` line with GPL, and a `REUSE.toml` array holding GPL;
  - it fails a `Comment` field, an extra `REUSE.toml` key, two paragraphs in one entry, a missing `Copyright`, and a continuation of `License`;
  - it passes `LicenseRef-in-text-file AND MIT` when the MIT is covering.
- **The section** fails the round-1 shapes (`*`, an indented line, `#2019`), and also a whitespace-only line, a thematic break, a fence and an HTML comment opener.
- **The case-1 check:**
  - `line 051` passes as line 51, which is the same line;
  - `README.md ` with a trailing space passes as a README name at the root, as the decision's item 8 asks for (r37's `NOTICE` passes on the same terms).

## R2.8 Notes (not findings)

- **N4, a section heading in a code block.** The check finds the section's heading with `strip()`. So a `## What rule 3 read` indented by four spaces or a tab, which Markdown shows as code, counts as the section. No line that a reading does not back passes this way, so it is not filed. Finding the heading as Markdown does (0 to 3 spaces) closes it.
- **N5, the dep5 header's free text.** Item 6 lets `Upstream-Name`, `Upstream-Contact` and `Source` into the first paragraph without a reading, with continuation lines. At the pin, they are `SV-Benchmarks` and the GitLab URL. The words make a by-path file contradict only through its entries, so neither the words nor the decision read this text. This is for the person, as F5 is for comments, if the design should leave no free text unread.
- **N6, my suggestions.** F9 comes from my round-1 wording. This round's fixes were planted and run before I wrote them here (R2.6).

## R2.9 Gate

`make gate` once, at `ecb918e8` (this verdict's commit), foreground (started detached, waited on from the foreground). The 1-minute load was 9.4 at the start and 28.0 at the end. The gate **FAILED, 573.0 s of 600, exit 2, on the M4-T8e set alone**, which is red with exactly the 25 lines of R2.5 (356 ok, 25 FAIL, 23 narrower; floor 360; 128.6 s wall, 29.6 CPU s, no OVER CAP). Every other step was ok, and none was cancelled. 29 review sets were memoized (ok); the 17 that ran are below.

| Step | Result | s | CPU s |
|---|---|---|---|
| content hash, install, lint, fixtures build, list, forbidden keyword, mutation self-test, check-promise, lake build, gradle build, golden IR and Lean, check-roles | ok | 2.5, 0.7, 1.0, 4.1, 2.9, 0.2, 7.6, 0.1, 0.1, 3.8, 13.5, 9.1 | |
| review fixtures: M4-T8e | **FAILED (1)** | 128.6 | 29.6 |
| review fixtures: M1-S1, M2-T6a, M3-D2spike, M3-S1, M3-T12, M3-T18, M3-T1a, M3-T1c, M3-T3b, M3-T3c, M3-T6, M4-T16b, M4-T16c, M4-T1a, M4-T1e, M4-T3a | ok | 95.2, 82.8, 91.6, 59.9, 104.6, 0.9, 92.9, 64.1, 115.6, 117.6, 102.5, 31.0, 85.5, 10.2, 36.5, 113.4 | 39.0, 16.6, 36.4, 19.0, 16.5, 0.0, 34.4, 25.0, 37.2, 27.4, 21.4, 6.1, 15.7, 3.7, 8.8, 25.0 |
| the other 29 review sets | ok (memoized) | | |
| build of generated code, determinism, diff quick, evidence --all, coverage, licenses of the public fixtures | ok | 64.7, 97.2, 31.1, 34.1, 6.7, 1.3 | 22.0, 20.7, 10.6, 8.9, 1.5, 0.3 |

The merge gate must be green: the set turns green when the builder's fix closes F5 to F9.

---

# M4-T8e, the reviewer step: round 4 for the person, round 1 of this design's review

**Reviewer**, 2026-10-06, on branch `M4-T8e` at `0b06308e` (the builder's request; `main...HEAD` from `e58d9493`), as `plan/M4-tasks.md` (M4-T8e, "The reviewer step (round 4)") and `agents/reviewer.md` say. This session ran on Opus 5.5 (`claude-opus-5-5`); `agents/models.toml` gives the reviewer `opus` and the builder Codex `gpt-6.1-sol`, so the reviewer is not the builder's model.

**Round numbers.** Decision "M4-T8e", item 2, gives this design its own rounds under PLAN §11.8, as M3-T13d had, and the person calls the step round 4. `ops/finish` reads the number in the status line and stops at 3, so the status says round 1. The next rejection is round 2, and the design's third is the last (decision "M4-T8e", item 15).

**Read:** `docs/promise/licenses.md` (v3); decision "M4-T8e" and decision "M4-T8c", items 10 and 12 to 21; `docs/notes/rule3-readings.md`; `docs/notes/promise-v3-summary.md`, section 8.5; the M4-T8e section of `plan/M4-tasks.md`; `docs/reviews/M4-T8d.md` (my three rounds); the request; `git diff main...HEAD` for `frontend/adapter` (`ReadLicenses`, `Licensing`, `ByPath`, `Upstream`, `Adapter`), `frontend/license` (`ReviewedReadings` and the eight copies under `resources/readings/`, `Rule3Record`, `PublicLicenses`, `LicenseFiles`), `scripts/gate.sh` and `scripts/fetch-sv-benchmarks.sh`; and `docs/fixture-format.md` 13.3, the record's format, which the check implements. **Not read:** the builder's notes (`docs/notes/m4-t8e-implementation.md`, `docs/notes/adapter-svcomp.md`), the diff's changes to `docs/licenses.md`, and its run log in `docs/runs/M4.md`. The builder's lines in `STATUS.md` were read at the start of the session, as every session reads `STATUS.md`. **`main` since the branch base** (`e58d9493..bc4f35c0`: M4-T16d, M4-T17, M4-T1f) changes `scripts/gate.sh` and CLI tests, nothing that the adapter, the check or the set reads.

## 1. The property

A program is taken only if `licenses.md` takes it; under decision "M4-T8e" the adapter may be narrower than the words, never looser. Each text that rule 3 reads as prose passes only through a reviewed reading of its exact bytes, for its kind of text. The reading lists every statement that names a license or is one of the two kinds, and nothing more. The adapter applies it mechanically against the covering licenses and the text's place. A by-path file passes only in the closed grammar. `achates licenses check` passes a record's statement line only where a reviewed reading backs it at a place of the right kind, and as far as the record shows, the case's requirements hold (promise, section 3). Every other line fails.

## 2. What is filed

`tests/fixtures/review/M4-T8e/` (its `README.md` has the details):
- **90 trees, groups 33 to 38** in `cases.py`, for the step's list, each in its own section below.
- **16 crafted records, r23 to r38** in `tools/review8d.py`: 14 the check must fail, and 2 controls it must pass.
- **The readings pin.** `tools/Adapt8d.java` dumps the product's table by reflection (`achates.license.ReviewedReadings.all()`, with each copy's SHA-256) in the same JVM. `tools/readings8e.py` is my own reading of the eight texts, and the judge compares the two with one line per text. My reading's hashes come from `texts/pin/` (the pin's bytes, fetched in round 1), not from the product. A changed or added reading is red until a reviewer reads it, which makes decision "M4-T8e", item 10, hold for this set by construction.
- **`basis="decision"`** on 9 trees: the words alone take them, and the decision keeps them out (exact bytes, no normalization; LF only in a by-path file).
- **The floor is 335,** the judge's own count. **About 27 CPU s alone** (25.1 user + 2.2 sys; was 20).

**On the branch:** `bash tests/fixtures/review/M4-T8e/run.sh .` gives **347 ok, 7 FAIL, 23 narrower**. Each FAIL line is a finding below.

**Power.** I planted each of the following in a scratch copy of the product's class, put first on the class path. Each turns red the probes it aims at, and the set's 7 findings stay red:

| Plant | Lines that turn red |
|---|---|
| no `\u` check in the header | 36a, 36b |
| CRLF and a BOM normalized before the hash | 33j, 33l, 33n, 33o, 33p |
| a reading found whatever its kind | 34h |
| case 1 at any path | 34a, 34b |
| `*` and `?` kept within a path component | 37a, 37c, 37e, 37m, 37v |
| no commit tree (sparse checkout) | 38a to 38e |
| any `LicenseRef` text adds nothing | 33h, 33l, 33p, 37q, 37zg |
| the root README's line 7 dropped from the table | the readings line of `root` |
| the header cut at the first import | 36c, 36d, 36f |

With the two statements of F1 added to the NASA reading (planted), its readings line turns ok.

## 3. Step 1: the set as step 0 left it

Green: 225 ok, 0 FAIL, 23 narrower; 18.1 user + 1.4 sys s. The 23 narrower trees are the 22 the note predicts (section 4) and 12g. 12g is narrower because the builder's grammar takes only conjunctions of allowlisted identifiers and `LicenseRef`s. Item 6 allows any identifier of the pinned list, so the builder is narrower than the decision. That is allowed, and the request says so. The three `must` trees are taken, with their records.

## 4. Step 2: the readings

The table has eight readings, the eight that the note's section 3 names, each from SV-Benchmarks at `4722a2ae`. I checked each against its text, with my own code and my own reading:
- **The hashes.** Each reading's hash is the SHA-256 of its copy, and of the pin's bytes. The README copies are equal to `texts/pin/`. I computed the three header comments' spans from `java/jpf-regression/ExSymExe1_false/Main.java` in my own fetch. All 104 programs hold exactly these three comments in their headers (origin, NASA, package), with no `\u`.
- **The kinds and places.**
  - The three READMEs are PROSE.
  - The three comments are HEADER, at lines 1, 8 and 26.
  - The `LicenseRef` text is LICENSE_REF, at `LICENSES/LicenseRef-in-text-file.txt`.
  - The value `unknown` is BY_PATH_VALUE, at `.reuse/dep5` line 166 (the `Copyright` of the paragraph for `java/jpf-regression/`).
- **The statements.** I read every line of each text:
  - **The root README.** Line 7, the SPDX line inside the HTML comment, under no heading: Apache-2.0, given to the tree. Line 51, case 1: Apache 2.0 and the GPL, a share that "most" alone bounds, read with "# Collection of Verification Tasks", "## Repository Description" and "### License". Nothing else names a license:
    - lines 49 and 50 name "different licenses" and a file pattern;
    - line 28's "unknown" is an architecture's;
    - line 33's "open" is open for submissions.
  - **`java/README.md`.** Line 7 only. Line 23 asks for a copyright header, and line 95 forbids system calls; neither names a license or withholds a permission to copy.
  - **The set's README.txt, the origin comment and the package comment** name nothing.
  - **The `LicenseRef` text** is the words' own example of one that adds nothing.
  - **The value `unknown`** is the holder's, not the license's.

  Seven readings agree with mine. **The NASA reading says less than the words (F1).**
- **The pin** (part 4 of the step, below): `tools/pin8d.py` finds the same two statements let through, from its own reading of the commit's tree.

## 5. Step 3: what nothing on the taking side may read

Every tree of groups 33 to 38 comes out as the words say (or the decision, for the nine with `basis="decision"`). I checked each skip's reason: each is the rule the tree aims at, and not a side effect.
- **33, the pin's texts changed** (18 trees). One byte changed: the root and `java/` SPDX lines to Apache-1.0, and the NASA notice to version 1.0. A line added: to each README, the NASA comment, the header (a line comment), the `LicenseRef` text and dep5's `Copyright`. CRLF in the root README, the program, the `LicenseRef` text and dep5. A BOM in the root README, `java/README.md` and the `LicenseRef` text. The root README without its last line break, and a space added in the set's README. All skipped.
- **34, a reviewed text in another place** (9 trees):
  - the root README's bytes in the set's directory or as `java/README.md`: skipped (case 1 is at the root only);
  - the same bytes as a root `NOTICE` or `COPYRIGHT`: taken, with case 1 recorded for that file, and the check passes it (one kind of text);
  - as a root `pom.xml` or the set's `build.gradle`: skipped;
  - the NASA comment's bytes as the set's README, and `unknown` as the set's README: skipped (the reading is bound to its kind);
  - the set's README at the root: taken.
- **35, under another covering license** (6 trees). The pin's READMEs, header, and whole tree under the MIT, and `java/README.md` under the ISC: skipped. Apache-2.0 and MIT together, and dep5 alone under the MIT: taken, with their records.
- **36, the header** (6 trees), each skipped:
  - a `\u` escape that `javac` reads as a block or line comment naming the GPL;
  - a comment between the import and the class;
  - a doc comment before the class;
  - a CR that ends a line comment for `javac`, before a GPL comment;
  - a comment inside the import.
- **37, the by-path grammar and matching** (36 trees). Most earlier trees name the GPL, which the grammar refuses as a whole file. So these give Apache-2.0 under the MIT (allowlisted and not covering), with the reviewed `Copyright: unknown`, so that only the license and the matching decide. Each is skipped as a contradiction, or as unclear where the grammar refuses the file:
  - Debian patterns that `*` and `?` match across `/`;
  - a directory with and without a final `/`;
  - the set's license file;
  - two patterns on a line, a tab, a continuation line, a second paragraph;
  - `debian/copyright`;
  - REUSE.toml at the root, in `java/` and in the set: `**`, arrays, literal strings, `precedence`, `AND`, a second annotation;
  - the program's `.license` file;
  - Debian field names in lower case, a whitespace-only line, a header `License`;
  - a spaced TOML table header, quoted keys, an array of inline tables;
  - a `LicenseRef` that stands for a GPL text.
- **38, the search** (15 trees). Texts that only the commit holds: a README, dep5, the program's `.license`, a REUSE.toml, a `pom.xml`, a `LicenseRef` text. The names `ReadMe.markdown`, `README`, `readme_first.txt`, `NOTICE.txt`, `Copyright.md` and `notice-2019`. A README in the program's own directory, `settings.gradle.kts`, and `MANIFEST.MF`. All skipped.
- **The check.** r23 to r30 fail as they should, and the controls r37 and r38 pass:
  - the reviewed case-1 statement at another line (r23), from `java/README.md` (r24), `.reuse/dep5` (r25) or a root `pom.xml` (r27);
  - with another heading (r26), from a text not read (r28), with a space added (r29);
  - the reviewed `LicenseRef` text from the set's README (r30).

  **r31 to r36 pass, and they must fail (F2 to F4).**

## 6. Step 4: the pin

`scripts/fetch-sv-benchmarks.sh` (the checkout at `4722a2ae`), then `bin/achates adapt --out build/rv8e/adapted --all-reasons` (25 s wall):
- **104 adapted, 217 skipped.** Each record has `README.md` line 51 as case 1, read with the three headings, and `.reuse/dep5` line 167 as a `LicenseRef` that adds nothing, with its text.
- **`tools/pin8d.py`: 0 FAIL** on the 104. The read texts are exactly those on the way (the three READMEs, `.reuse/dep5`, the `LicenseRef` text), and the statements are exactly the two.
- **`licenses check`** on a scratch root holding the 104: 104 ok, 0 failing.
- **`jbmc-regression` (177) and `algorithms` (40)** are skipped by rule 2 (`LICENSE_UNCLEAR`: the text matches no listed license), 209 in all. The 8 `MULTI_FILE` programs are refused before the license rules, as `main`'s adapter does.

## 7. Findings (each is a red line of the set)

### F1. The NASA reading omits two statements that name the Apache License (readings line `nasa`)

The NASA comment (lines 8 to 24 of each program) gives the Apache License, Version 2.0, the name "the License" in its first sentence: `(the "License")`. The reading lists that sentence (line 6) and line 8, "You may obtain a copy of the License at …", which names it by its URL. It does not list the two sentences after them, which name it by that name:
- line 12: "Unless required by applicable law or agreed to in writing, software distributed under the License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.";
- line 15: "See the License for the specific language governing permissions and limitations under the License."

Decision "M4-T8e", item 4, says that a statement a reading does not list names nothing. Rule 3 says that a text names a license by its name, and the header contradicts wherever it names such a license. The step says that a reading that says less than the words is a finding.
- **What it changes today:** nothing. The line-6 statement names Apache-2.0 with the same target and flags, so the comment passes exactly when Apache-2.0 covers the file, with or without the two statements.
- **Why it is still red:** the reading is the record of what the text says. The next reading of a notice written this way would be one where an omitted sentence matters.
- **The fix:** two statements of the table, `apache(12, …)` and `apache(15, …)`. A plant of exactly that turns the line ok. If the builder reads "the License" as not naming a license, the person can decide it; the set holds my reading.

### F2. The check passes a `LicenseRef` line from a by-path file that is not the program's (r31, r32)

`Rule3Record.byPath` takes any path that is `.reuse/dep5`, `debian/copyright`, `REUSE.toml` or ends in `/REUSE.toml`, or ends in `.license`. Decision "M4-T8e", item 8, passes a `LicenseRef` line "when the path is a by-path file", and item 3 says which files those are for a program: dep5 and `debian/copyright` at the root, a `REUSE.toml` at the root or in a directory between it and the files, and the `<name>.license` of a file to be copied. The record's `SOURCE.md` shows the copied file (`- Path:`) and the kept license files; the check already reads `- Path:` for case 2's diagnostic. These pass, and must fail:
- **r31:** the reviewed text from `c/REUSE.toml`, a directory that does not hold `java/jpf-regression/ExA/Main.java`;
- **r32:** the reviewed text from `c/other/big.c.license`, the `.license` file of a file that is not copied.

### F3. The check passes a `LicenseRef` line whose entry, as recorded, names no `LicenseRef` and gives another license (r33)

The line's entry is `Files: java/jpf-regression/` / `Copyright: unknown` / `License: GPL-3.0-only`, with the reviewed text recorded as the `LicenseRef`'s. The check compares the path and the text and does not read the entry. Section 3 of the promise checks each case "with what that case requires as far as the record shows it". The case is "an identifier `LicenseRef-<x>` in such an entry", whose text adds nothing. The record shows an entry whose license is GPL-3.0-only, which names no `LicenseRef` and gives a license that no covering file states (the record's SPDX is MIT). Item 8's conditions are necessary ("only"), not all of them. The entry is in the closed grammar of item 6, so reading its license line needs no prose reader. The control r38, the same line with `License: LicenseRef-in-text-file`, passes and must keep passing.

### F4. The check does not read lines of the section that are not of its exact form (r34, r35, r36)

`Rule3Record.parse` reads a line as part of the record only when it starts with `- Rule 3`. It ends the section at any line that starts with `#`, and it skips every other line. Each of these records holds, in the section, a case-2 statement whose path holds the copied file. In Markdown each renders as an item of the record, and the check passes each:
- **r34:** the line with `*` as its bullet;
- **r35:** the line indented by one space (the same list item);
- **r36:** the line after `#2019`, which CommonMark reads as a paragraph line, not a heading (no space after `#`).

`docs/fixture-format.md` 13.3 says the section's lines "are of one form" and the check "fails a `SOURCE.md` … with a statement line that … does not read back". Item 8 says every other line fails. A check that skips such a line lets a record hold, unread, a case that rule 3 does not allow. The closing rule would be: every line of the section is empty, one of its two fixed sentences, a read line or a statement line, and the section ends only at a Markdown heading (one to six `#` then a space or the line's end) or the file's end.

## 8. What I tried that did not break it

- **The adapter side** held against every probe of groups 33 to 38 (90 trees). Nothing on the taking side reads a word:
  - `ReadLicenses` applies a reading only by kind and hash, case 1 only at a root prose path, and a header comment only through a reading;
  - `\u` anywhere before the first class is unclear;
  - comments are found as `javac` finds them for every probe I made (a CR-terminated line comment comes out as one longer comment, which has no reading);
  - the commit's tree is searched, so a text the checkout lacks is unclear;
  - `ByPath` refuses every form I tried outside item 6;
  - its matching is wider than Debian's and REUSE's for every pattern I tried;
  - the old `Mentions` scan runs only on the code after the header, and only adds skips (`Licensing.read`).
- **The check** fails case 1 at another line, path, kind of file or heading, from a text not read, or with a byte added. It fails the reviewed `LicenseRef` text from a README, and case 2 always (r5, r8, r13, r14, r21, r22 of the earlier rounds).
- **The record and the copy** of every taken tree carry what the case names. The `.license` file is kept beside the copy (12k is narrower now, by its `Copyright` value).

## 9. Notes (not findings)

- **N1: the license file among the files to be copied.** The adapter matches by-path entries against the program, its kept license files and `NOTICE` (37g), as summary 8.5 counts them ("105 files").
- **N2: an absent text has no hash.** A text that only the commit holds is skipped `LICENSE_UNCLEAR` with the exception's message, an absolute path of the checkout (38a to 38f). Item 4 asks for the path and the hash, "so that a reading can be added later". The checkout has no bytes, so the hash would come from `git` (the blob). The skip is right; its detail is the scratch path.
- **N3: the word list kept** is `main`'s `Mentions`, after the header only, as the request says. I checked that it can only add a skip.

## 10. Gate

`make gate` once, at `18fd577e` (this verdict's commit), foreground (started detached, waited on from the foreground). The 1-minute load was 2.7 at the start and 26.4 at the end. The gate **FAILED, 577.5 s of 600, exit 2, on the M4-T8e set alone**, which is red with exactly the 7 lines of section 7 (347 ok, 7 FAIL, 23 narrower; floor 335; 153.5 s wall, 28.9 CPU s, no OVER CAP). Every other step that ran was ok. Since the pool stops at the first red set, it cancelled M3-S1, M3-T1a and M4-T16c, and the sets it had not started are not in its table.

| Step | Result | s | CPU s |
|---|---|---|---|
| content hash, install, lint, fixtures build, list, forbidden keyword, mutation self-test, check-promise, lake build, gradle build | ok | 1.8, 0.4, 1.5, 2.7, 1.3, 0.0, 4.6, 0.1, 0.2, 2.3 | |
| review fixtures: M4-T8e | **FAILED (1)** | 153.5 | 28.9 |
| review fixtures: M1-S1, M1-T1d, M1-T6, M2-S1, M2-T1d, M2-T1e, M2-T6a, M3-D2spike, M3-T12, M3-T1c, M3-T3b, M3-T3c, M3-T6, M4-T1d, M4-T3a, M4-T4a | ok | 128.2, 68.7, 71.1, 33.1, 77.6, 67.2, 62.7, 133.5, 103.3, 68.4, 119.0, 135.5, 99.0, 74.0, 122.1, 119.6 | 39.1, 20.6, 35.7, 17.3, 30.1, 24.7, 16.7, 36.4, 16.6, 25.2, 37.7, 28.0, 22.0, 20.1, 25.2, 35.4 |
| review fixtures: M3-S1, M3-T1a, M4-T16c | cancelled | | |
| build of generated code, conformance quick, determinism, diff quick, evidence --all, coverage, licenses of the public fixtures | ok | 48.8, 19.7, 68.9, 25.6, 26.3, 5.1, 1.0 | 21.7, 6.3, 20.3, 10.7, 8.9, 1.6, 0.3 |

The merge gate must be green: the set turns green when the builder's fix closes F1 to F4.

---

# The builder's request (as committed in `10460e50`)

diff: main...M4-T8e

Builder request, 2026-10-06. Implements decision "M4-T8e" in
`docs/decisions.md`, items 3 to 9, and `plan/M4-tasks.md`, M4-T8e,
"The builder (round 4)". Review follows "The reviewer step (round 4)" of that
section, `docs/promise/licenses.md` rules 3 and 4 and section 3, and PLAN
§10.3 and §11.8.

The adapter applies eight exact-byte readings against each program's covering
licenses and the text's place. It rejects unknown prose, metadata, header
comments, LicenseRef texts and free-text by-path values with a reason; unknown
texts include their path and SHA-256. By-path files must parse completely under
a closed grammar before any entry applies. Case 2 and prose/by-path choices
are unclear. The independent public-license check validates case-1 and
LicenseRef records against the same reviewed table and rejects every case-2
record.

Readings: `frontend/license/src/main/java/achates/license/ReviewedReadings.java`.
Exact copies and their license/provenance information:
`frontend/license/src/main/resources/readings/`. The table records upstream
commit, path and line, kind, each statement's words/context/identifiers,
target, restricted-kind and choice flags, and whether a LicenseRef adds nothing.
Tests recompute every hash and check each statement's source line and words.

Set: `tests/fixtures/review/M4-T8e/`, unchanged after reviewer step 0
(`15313dc6`). The carried M4-T8d review is `docs/reviews/M4-T8d.md`.
No builder change touches fixtures, the promise package, or trusted code.

The only retained word list is main's unchanged
`frontend/adapter/src/main/java/achates/adapt/Mentions.java`, called by
`Licensing.take` on code after the first type declaration. It can only add a
skip; it cannot supply a reading, choose a license or admit prose. No
`Statements`, `Gives`, `Rule3`, `LicenseNames`, SPDX name table, heading
reader or M4-T8d prose-checking grammar was carried.

The by-path expression subset accepts conjunctions of the seven allowlisted
identifiers and LicenseRefs. Other expressions reject the whole file,
including unmatched entries. This deliberately yields 23 narrower cases in the
old set; all three remaining `must` trees pass. Unsupported TOML string forms
are unclear. Wildcard directory components deliberately overmatch zero
directories. Dangling text links and filenames with line breaks remain visible
to discovery; paths that cannot fit the unchanged record syntax are unclear.

Acceptance:

- Full Gradle acceptance: 59 adapter + 48 license + 218 CLI tests pass (325);
  81 seconds on the final implementation.
- Gate self-test: explicit `self-test: all ok`, no FAIL lines; 133.0 seconds.
  Fetch self-test and pinned fetch pass.
- Pin `4722a2aeea224f89669edb1d4eba8a9bb8324f4c`: 104 adapted,
  217 skipped; 59.5 seconds. Every adapted source compiles under javac and ECJ.
  Each record has root README line 51 case 1 and .reuse/dep5 line 167's
  LicenseRef that adds nothing. jbmc-regression and algorithms are skipped by
  rule 2 except their MULTI_FILE programs.
- License check on a scratch public-fixture copy: 104 programs, zero failures;
  8.4 seconds.
- Unedited reviewer set: 225 checks pass, zero failures, 23 narrower; 35.4 seconds.

Run tables and timings: `docs/runs/M4.md`, "M4-T8e".

Gate: one foreground `make gate` on `0675dca0`, **budget-only failure,
603.2 s of 600**, every completed step ok, no OVER CAP or test failure.
Cut M1-T6, M3-D2spike, M3-T12 and M4-T4a. Remaining unreported steps and the
complete timing/probe table are in the run log. The M4-T8e set passed standalone.
This counts under CLAUDE.md's gate rule; no rerun. The merge gate must be green.
Implementation T0: 9.6 s, hook 15.4 s. Filename/path-guard T0: 17.0 s,
hook 14.8 s. Final request commit runs normal T0 and the hook.

Next: the reviewer step (round 4), through `ops/finish -f builder M4-T8e`.
No push or merge by the builder.
