# M6-G3, reviewer step 0, round 1: probes of the design

The probes behind `docs/reviews/M6-G3.md` (step 0, round 1) on the design `docs/notes/m6-g3.md` (SF1 to SF6, RW1 to RW4) at
`a734cab0`. **Not a review set:** there is no `run.sh`, so the gate does not run it, and no file here carries the fixture marker.
Run it by hand, in seconds, against the installed CLI:

```
tests/fixtures/review/M6-G3/step0/probe.sh . build/<fresh scratch name>    # about 35 s wall, 60 CPU s
```

| File | What it is |
|---|---|
| `probe.sh` | Steps 0 to 7 below, in order; prints what `records/probe.log` holds |
| `tools/G3Gen.java` | 98 cases as class files, written byte by byte with `review/M5-T1-f2`'s `tools/Raw.java` (JVMS 4; not ASM): the note's Q1 (a) to (d) and Q4; CF1's forms of the plan's list (overlong, a NUL in one byte, a supplementary character as four bytes, sequences cut by the entry's end); CF2's (a field, a method, `<clinit>` twice, static and instance, the entry method twice, names with U+000A and U+2028); CF4's 30 rows of Table 4.7-B each just below its first version, at its natural location, in an unrelated class and in the entry's class, and the one record-component case (`PermittedSubclasses` in a `Record` component at 60); fixtures with verdicts (NestHost/NestMembers at 55, `Code` at 45.3, two fields of one name and two descriptors); one class whose `StackMapTable` ASM cannot expand (an internal failure) |
| `tools/G3Callee.java` | 5 cases of the plan's CF3 placement "as a class an entry calls" (`p.Entry#f()I` calls `p.Bad.g()I`) |
| `tools/G3Run.java` | SF2's judge as the note writes it: `achates extract --classpath <D> --compiler assembler --closure --entry … --out <P>` in process through `Main.commandLine()`, out and err captured, the execution-exception handler wrapped to record the throwable; then SF3 and SF4 in the note's order (`STOP` = SF4 (1), `INT` = SF4 (2) with `PartFailures.status` of the line it gives, `M` = SF4 (3)); beside it, how `GoldenIr.unit` reads the same class path today (`Lifting.document` with the closure) |
| `tools/matrix.py` | One row per case, one column per run (control, then each planted patch) |
| `tools/Q3.java` | Q3: `achates.fixture.Assembler.assemble` on a listing with `.field` twice and `ldc` of the field's name |
| `tools/ErrEscape.java` | picocli 4.7.7: an `Error` thrown by a command escapes `execute` and never reaches the execution-exception handler |
| `records/` | `probe.log` (the whole run), `control.txt` and one file per planted patch (G3Run's lines), `matrix.txt` (the seven), `matrix-others.txt` (the nine other patches on the reader's path), `dump-lift-cf2-off.txt` (step 6's abort) |

Steps of `probe.sh`: 0 the tools compile; 1 the cases; 2 Q1 and Q4 as processes (`bin/achates extract`); 3 the sixteen patches of
`mutation/patches` that touch `ClassFiles`, `World`, `ClassPath` or `Lifter`, applied with `git apply` to copies and compiled first on
the class path (as `review/M5-T1-f2`'s `tools/plants.py`); 4 G3Run on the control and under each patch; 5 Q3; 6 a scratch root with one
listing whose class declares a field twice: `fixtures build`, then `fixtures dump` with the control CLI (exit 0, the unit's
`ir-extract-failed` written) and with `lift-cf2-off` planted (exit 1, `pipeline aborted`: `RunCatalog.onePatch` reads that as a harness
error); 7 picocli and an `Error`.

Reading the matrix: `.` SF3 passes; `M:doc`, `M:x1`, `M:x2` a `stop-mismatch` (a document, exit 1, exit 2), which the runner would read as
a catch; `STOP` the judging command stops (SF4 (1)): the patched run reaches L12's link, HotSpot refuses the class with a
`ClassFormatError`, the lifter's decided `LiftFailure` carries it, and `PipelineFailures.root` rethrows any chain with an `Error` as
`pipeline aborted`; `INT` SF4 (2); for a fixture with verdicts, `doc` or the exit.

## Round 2 (`r2/`): probes of the redesign

The probes behind `docs/reviews/M6-G3.md` (step 0, round 2) on the note's round 2 (`ca813786`: SF0 to SF6, UD1, RW1 to RW4). Not a
review set either: no `run.sh`, no marker.

```
tests/fixtures/review/M6-G3/step0/r2/probe2.sh . build/<fresh>                  # about 55 s wall, 2 CPU min
tests/fixtures/review/M6-G3/step0/r2/extra.sh . build/<fresh> build/<probe2's>  # about 20 s
```

| File | What it is |
|---|---|
| `r2/probe2.sh` | Q9 to Q13: the plants, the cases, the judge on the control, SF0, UD1 and both, the sixteen patches over the original (`P`) and over UD1 (`PU`) with SF0, the chains, the processes of Q11 (b), Q13 |
| `r2/extra.sh` | F1 (a broken `module-info`, a module descriptor under `MonitorRun`, HotSpot and `CONSTANT_Module`), F2 (`review/M5-T1-f2`'s `Probe1f2` with UD1), O1 (what HotSpot wraps in a `LinkageError`) |
| `r2/tools/sf0/PipelineFailures.java` | SF0, written from the note alone: a copy of the product's file, compiled first on the class path |
| `r2/tools/ud1/ClassFiles.java` | UD1, written from the note alone: a copy of the product's file, compiled first on the class path |
| `r2/tools/G3Judge.java` | SF2 to SF4 (package `achates.cli`): SF2's call inside `unit2`, a copy of `GoldenIr.unit`'s body with the decided reading passed in, beside the real `GoldenIr.unit` (P4's comparison); `--chains`: P1, P3, P4 and P9 on synthetic throwables |
| `r2/tools/G3Gen2.java`, `r2/tools/Raw2.java` | 52 more class paths (u-, i-, s-, w-, l-, p-, x- groups); Raw2 is `review/M5-T1-f2`'s `Raw` with raw class names and strings |
| `r2/tools/matrix2.py` | One row per case, one column per run; `.` a pass, `M:<what>` a `stop-mismatch` over a document, L12, another rule, the cursor's cut, or other; `INT`, `IERR`, `END` |
| `r2/tools/entries.py` | Q13: SF1's entry rule over the stop cases' class files, by its own reader |
| `r2/tools/extra/` | `Mod.java` (`MonitorRun` and a module descriptor), `Tag.java` (HotSpot and tag 19), `Wrap.java` (loader failures at define and at link) |
| `r2/records/` | `probe2.log`, `extra.log`, the judge's lines (`control`, `sf0`, `ud1`, `both`), `matrix-plants.txt`, `matrix-patches.txt`, `chains-*.txt` |

## Round 3 (`r3/`): probes of the second redesign

The probes behind `docs/reviews/M6-G3.md` (step 0, round 3) on the note's round 3 (`510de802`: SF0 to SF6, MD1, UD1, RW1 to RW4, section
8's rule and table). Not a review set either: no `run.sh`, no marker. Round 2's `probe2.sh` first (it fills the cases, the SF0 and UD1
plants and the plants of the patches that round 3 reuses):

```
tests/fixtures/review/M6-G3/step0/r2/probe2.sh . build/<p2>                        # about 55 s wall
tests/fixtures/review/M6-G3/step0/r3/probe3.sh . build/<fresh> build/<p2>          # about 5 s: Q17, Q18, Q19, Q22
tests/fixtures/review/M6-G3/step0/r3/m5t1f2.sh . build/<fresh> build/<p2>/ud1 [--deep]   # Q21: 15 s, or 85 s with --deep
```

| File | What it is |
|---|---|
| `r3/probe3.sh` | Q17 (MD1 against the class path's own reading; the tree), Q18 (the 53.0 row's two attributes in an ordinary class: the judge on the control, SF0, `lift-cf4-off` and `lift-cf3-checks-used-classes-only`; HotSpot's define), Q19 (SF1's round-3 entry rule; the e-* cases on the control and under `lift-cf2-off`), Q22 (SF0 below the `LinkageError`) |
| `r3/m5t1f2.sh` | Q21 for `review/M5-T1-f2`: a scratch copy of its tools in which every mutant "stopped under another rule than the second reading's first" is printed and written out (`G3_OTHER`), run on the control and with UD1 first on the class path, against both pins; then `tools/cut.py` |
| `r3/tools/Md1Oracle.java` | Q17's oracle: the product's `ClassPath.of(List.of(dir)).classes()` on a directory that holds only a file at the given path whose bytes are no class file; it throws exactly when `classes()` reads a file of that name before the index. MD1's name test beside it; `DIFF` where they disagree |
| `r3/tools/Md1Names.java` | 22 unit directories at the edge of the two tests (`module-info.class` at the top, under `p/`, under `META-INF/versions/9/`, through a link; `x.module-info.class`, `a.b.module-info.class`, `.module-info.class`; `Module-info`, `module-info$1`, `module_info`, `module-info.class.class`, `xmodule-info`, a directory named `module-info` or `module-info.class`, U+2010, a space, `.CLASS`; a legal class and a legal descriptor named `module-info`) |
| `r3/tools/G3Gen3.java` | 29 class paths with round 2's `Raw2`: m-* (Q18: `ModulePackages` with `package_count` 0, `ModuleMainClass` naming `p/Entry` or the class itself; at 52.0 and 53.0; unrelated, the entry's class, a called class) and e-* (Q19: abstract or native with a `Code`, no `Code`, two, `code_length` 0, 1, 65,535 and 65,536, the entry method declared twice with one copy abstract, the entry's `Code` named by an overlong `C`) |
| `r3/tools/entries3.py` | Q19: SF1's round-3 entry rule over the class files, by round 2's reader (`entries.py`); a method declared twice is read both ways (some copy, every copy) |
| `r3/tools/G3Chains3.java` | Q22 (package `achates.cli`): P9's two new chains, each beside the chain without the `Error`, and each with an `OutOfMemoryError` suppressed at the bottom, through round 2's `G3Judge` readings |
| `r3/tools/cut.py` | Q21: reads each counted mutant's entry by ASM 9.10.1's rule (cut inside a character or not), and matches the control's mutants with UD1's |
| `r3/records/` | `probe3.log`, `oracle-cases.txt`, `m5t1f2-gate.log`, `m5t1f2-deep.log`, `m5t1f2-plants-ud1.txt` (`review/M5-T1-f2`'s twelve plants with UD1's `ClassFiles` as their base), `jvms-se21-4.txt` (the JVMS sentences Q18 reads) |
