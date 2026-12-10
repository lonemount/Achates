# Review set M6-T5: the intrinsics catalog

Reviewer set for M6-T5 (`plan/M6-tasks.md`, "Task 5: the design", KI1 to KI3, and "Reviewer scope": the catalog, read with M6-T1a's
text). Verdict and rounds: `docs/reviews/M6-T5.md`.

## The property

Every method of the pinned `kotlin/jvm/internal/Intrinsics` class (`kotlin-stdlib-2.4.20.jar`) has one row in
`docs/notes/kotlin-intrinsics.md`, by exact descriptor, whose class column is what the rules give it: L29's three are `check.nonnull`;
the two-argument `checkNotNull` is what M6-T1a's text decided (KI3: the text decides, the catalog records the outcome; the text adopts
it, "M6 adds one exact row"); `compare(II)I` is task 2's (KI1); every other row is an ordinary call refused with `UNKNOWN_EXTERNAL`
(7.1). The product's lifter agrees with that column on a call of each. The effect, census, standing-condition and oldest-release
columns are what the bytecode, the evidence TSVs and the historical jars say.

## Files

| File | What it is |
|---|---|
| `run.sh` | the gate's entry: checks 1 to 6 (5 only when a reviewer's probe has downloaded the historical jars; 6 only where L29's M6 row is reachable, on branch `M6-T1a` or in `docs/ir-spec.md`); check 3 compares javap's output with the pinned disassembly byte for byte below the first line, and the first line from the jar's name on (M6-T5-f1: the path up to the install's `lib/` is where the checkout is, not what the pin is for) |
| `reads` | the catalog, its evidence files and `cli` |
| `expected/ku1-link.txt` | M7-T8: `compare(II)I`'s standing-condition cell as KI2 left it (KU1's K row linked by `Merge M6-T2f`, `c67119fbb`); `catalog5.py` check 3 holds the cell to it word for word, `run.sh` check 6b holds the commit to `Merge M6-T2f` on HEAD's history |
| `expected/m7-libs.tsv` | M7-T8: the seven libraries of `realworld/libs.toml` (label C, D or J5, name, version, jar, SHA-256, class files); `catalog5.py` check 5b derives every M7 cell, section 2's label sentence and section 10's numbers from the census files under `docs/notes/kotlin-intrinsics/m7/`; `run.sh` check 7 holds the pin to `libs.toml` |
| `tools/m7count5.py` | M7-T8: the reviewer's recount of each library's Intrinsics sites from the jars with `classfile5.py` (not the task's ASM census or javap check), against the census files; `run.sh` check 8, only when `realworld/jars/` holds the seven jars |
| `tools/classfile5.py` | a class-file reader written from JVMS chapter 4 (constant pool, method table, Code walk, Exceptions, annotations); independent of the task's `check.py` and of ASM |
| `tools/catalog5.py` | the note against the pinned class and its evidence: rows, access, class and standing-condition cells (against `expected/classes.tsv`), effect cells against the bytecode (one predicate per effect text), seen cells against `methods.tsv` and `sites.tsv`, count sentences, oldest cells against `history.tsv`, section 4's behaviour sentences against `expected/history5.txt`, hashes, `SinceKotlin`, census numbers |
| `expected/classes.tsv` | the kind the rules give each of the 46 methods: 3 modeled, 1 text-adopted, 1 task 2, 41 rejected |
| `probes/Calls5.asm` | a helper program (no fixture marker): one static method per declared method, with one call of it (`ldc` messages for the L29 checks and the adopted row, null entries elsewhere) |
| `tools/Asm5.java` | assembles the listing with the product's assembler and prints its entry ids |
| `tools/calls5.py`, `expected/calls5.tsv` | the lifted document against the pin (47 records: 3 `check.nonnull`, 44 refused with the exact callee id; `FLOAT`, `UNSUPPORTED_INSN:new` and `:ldc` beside where the shape has them) and against the catalog's class column; the adopted row's alternative is `check.nonnull` once M6-T1c lifts it |
| `expected/l29-m6.txt` | L29's M6 row as M6-T1a's text has it (branch `M6-T1a` at `aeb6b75a`); `catalog5.py` check 11 holds section 2's quotation to it word for word outside citation parentheticals, and section 5 to the text's outcome; `run.sh` check 6 holds the pin to the text where it is reachable |
| `tools/history5.py`, `expected/history5.txt` | the 15 artifacts of `history-sources.tsv` (SHA256), the method tables of the 9 jars against `history.tsv`, and section 4's sentences read on the bytecode: what each of the three pinned-name checks throws in each release. `--online` downloads into `build/m6-t5-review/history`; the gate never does |

## Round 1 (2026-10-18, on `9c05b4df`): rejected

- **F1.** The row `checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V` is "rejected (`UNKNOWN_EXTERNAL`, R)", section 5 calls it "a
  possible text proposal" that "stays rejected here", and sections 2 and 8 count 42 rejected rows; M6-T1a's text (branch `M6-T1a`,
  approved, `docs/reviews/M6-T1a.md`) adopts that exact row into L29 citing this catalog. KI3 makes the outcome the catalog's to record.
  Checks 2, 3 and 6 of `catalog5.py`.
- **F2.** Section 4 says that in 1.3.60/1.3.72 "`checkNotNull` already uses Java NPE while the expression and parameter checks still
  use the older exception classes". In the 1.3.60, 1.3.61, 1.3.70 and 1.3.72 jars all three pinned-name checks throw
  `java.lang.NullPointerException` (1.3.60's source: `throw sanitizeStackTrace(new NullPointerException(paramName))`); the legacy
  names `checkExpressionValueIsNotNull` and `checkParameterIsNotNull` keep `IllegalStateException` and `IllegalArgumentException`.
  Check 7b of `catalog5.py`; `history5.py` section 3; `expected/history5.txt`.

Everything else held: 765 checks of `catalog5.py` ok, 96 of `calls5.py`, javap byte for byte, 15 plants caught, the historical probe
427 ok. About 2 CPU s in the gate (javac, one JVM for the assembler, one `achates extract`, one javap, python).

## Round 2 (2026-10-18, on `4d306882`): approved

F1 and F2 repaired: the adopted row's two cells, sections 2, 5, 8 and 9 and the counts record M6-T1a's outcome (`check.py` prints
`text-adopted=1 rejected=41`); section 4 says what the 1.3.60 to 1.3.72 class files say. The set: 778 checks of `catalog5.py` ok
(check 11 new: the L29 quotation and section 5), 96 of `calls5.py`, javap byte for byte, 17 plants caught (two new: the quotation
altered, section 5's record undone), `history5.py` byte for byte, `expected/l29-m6.txt` equal to branch `M6-T1a`'s L29 row. Note
N3: section 2's quotation drops `, docs/notes/kotlin-intrinsics.md` from the citation parenthetical without an ellipsis; the words
are the text's, so it is not a finding. The set tolerates a shortened citation parenthetical and nothing else.

## M6-T5-f1 (2026-10-19, from `main` at `816ad462`): check 3 repaired, no change to the verdict

M6-T1a's reviewer found (2026-10-18, branch `M6-T1a`, `80be4df7`, "Needs a human") that check 3 compared javap's output with
`docs/notes/kotlin-intrinsics/Intrinsics.javap.txt` byte for byte, first line included, and that javap's first line is
`Classfile jar:file:///<the install's absolute path>/lib/kotlin-stdlib-2.4.20.jar!/kotlin/jvm/internal/Intrinsics.class`: the pin was
made in `wt/M6-T5`, so the check passed only there (or on a memo hit) and was red in every other tree once the set's memo key moved
(`docs/ir-spec.md` is in `reads`). Now `run.sh` replaces, on both sides, the first line's path up to `/lib/` by one placeholder and
compares the rest byte for byte: the jar's name and the class from the first line on, the SHA-256 checksum line that pins the class
bytes, and all 1,539 lines below. It refuses a first line of another form, and plants on copies of the pin (one byte of the checksum
line, one byte of a Code line, the jar's name, the class path) are caught; a copy whose first line names another checkout's install is
accepted. Also: `tools/__pycache__/classfile5.cpython-312.pyc` was tracked and rewritten by every run; it is removed, and `run.sh`
exports `PYTHONDONTWRITEBYTECODE=1`. The record: `docs/reviews/M6-T5.md`, "M6-T5-f1".

## M6-T1c, reviewer step before round 1 (2026-10-21): check 2's failure message, no change to the verdict

When `achates extract` fails on `probes/Calls5.asm`, check 2's FAIL line gave the exit of the `sed` pipe that prints the output
(always 0), not extract's. It now reads extract's own exit, before any other command. A plant (a scratch root whose `bin/achates`
exits 3 on `extract`) prints `(exit 3)`, where the old line printed `(exit 0)` on the same plant. The record: `docs/reviews/M6-T1c.md`,
"Step before round 1", section 10.

**M6-T2f's reviewer step before round 1 (2026-10-22, `docs/reviews/M6-T2f.md`).** M6-T2f links KU2's seven K rows after approved
promise v4 (KU5). `compareII` (task 2's row, KI1) is now lifted to one call of `kotlin.jvm.internal.Intrinsics#compare(II)I` and
nothing refused (`expected/calls5.tsv`: `lifted assign,return`); `tools/calls5.py` asks that of the row whose class column is
"KU1's K row (task 2)", and check 4's planted document adds `compareII` refused as before (caught by the pin and the catalog).
`compareJJ` stays this catalog's rejected row, refused with `UNKNOWN_EXTERNAL` (7.1: "`Intrinsics.compare(JJ)I` as a direct call").

## M7-T8 (2026-10-24): the pin brought to KI2's text, never looser

M7-T8's KI2 edit of the note (`890fcf9d4`) filled the M7 column from seven census files (`docs/notes/kotlin-intrinsics/m7/`) and
changed `compare(II)I`'s standing-condition cell to KU1's activation by `Merge M6-T2f`. The set expected the M6 text (column pending,
`none (task 2; not linked)`) and went red on lane T (`build/gate-M7-T8c.log`). The re-pin replaces each old check by a stricter one:
check 3's `"task 2" in cond` is now equality with `expected/ku1-link.txt`, whose commit check 6b holds to `Merge M6-T2f`; check 5's
"pending" is now each row's cell derived from the census files (`0 (all seven)` when all seven are zero, `C=<n>, D=<m>; J5=0` when
the five Java libraries are; no cell otherwise), with the census files' heads, class counts, class-file order and totals checked,
section 2's label sentence and section 10's numbers derived, and the census itself recounted from the jars (check 8). The three old
plants are re-cut on the new text, and 19 plants (KU1 cell, M7 cells, label sentence, section 10, census files, the pin, the recount)
and a control (an unchanged copy is not caught) are added; each is caught. `classfile5.py` now reads modified UTF-8's `c0 80` (JVMS
4.4.7), which joda-time's class files use; the Intrinsics reading is unchanged. Record: `docs/reviews/M7-T8.md`.
