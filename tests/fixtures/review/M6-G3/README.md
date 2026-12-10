# Review set M6-G3: the stop fixture and UD1

The reviewer's set for the task's own review (`docs/reviews/M6-G3.md`, round 1 of `ops/finish M6-G3`), beside the step-0 probes in
`step0/` and the records of the reviewer's step on the sets in `step6/` (neither is a set). `run.sh` is the set; the gate runs it as
`bash run.sh .`; `run.sh --deep` adds the plants through `fixtures golden` and every three-byte entry.

## The property

1. **UD1** (`docs/ir-spec.md` 2.6 CF1; `docs/notes/m6-g3.md`, UD1). The reader stops with `CF1: CONSTANT_Utf8 #i is not standard
   modified UTF-8` exactly when the entry's bytes are not the standard modified UTF-8 of the string that the pinned ASM decodes from
   them. An entry in which a character's bytes, by ASM's widths (0xxxxxxx one, 110xxxxx two, any other lead three), run past the
   entry's end is such an entry: before UD1 the reader said `a structure is cut short or its lengths are inconsistent` for it. Every
   other entry reads as before, byte for byte of the message.
2. **The stop fixture** (`docs/fixture-format.md` 7.1, 12, 12.1, 14; the note's SF0 to SF6, MD1, RW1 to RW4). A stop unit passes only
   when the extraction throws the lifter's decided stop on the header's class by the header's rule (SF3); a document, an entry failure
   or a stop on another class, rule or message is `stop-mismatch` (SF4 (3)); an internal failure keeps `internal-failure` and an Error
   still ends the command (SF4 (1), (2)); L12's decided failure over the JVM's LinkageError is the lifter's answer and every other
   machine failure ends the command (SF0); no golden, evidence result, evidence run or coverage part exists for a stop unit, and a
   file at its golden or evidence path fails (SF5, SF6); the header's rules are lint errors (SF1); a unit holding a module-descriptor
   candidate is refused at the build (MD1).

## What runs

| Check | Tool | Oracle |
|---|---|---|
| 1 | `tools/Ud1.java` (package `achates.lift`): a class written by hand (DataOutputStream) around one entry E; E every byte string of length 0 to 2 under four standard tails, 256 × 20 × 20 of length 3, 300,000 random strings to length 9 over the bytes that matter to the width rule; 665,572 cases | the pinned ASM's `ClassReader.readUTF8` on a `CONSTANT_Class` naming E, re-encoded by JVMS 4.4.7 (CF1's definition); `tools/ClassFilesPre.java`, `main`'s `ClassFiles.java` at `4cf7bbbab` renamed (the reader before UD1): same outcome and message wherever no character is cut, `CUT` → `CF1` where one is; UD1's claim that a cut entry is never its re-encoding, on every case. `expected/ud1.txt` pins the counts |
| 1, plants | the reader with `>` → `>=` (an entry ending exactly at a character's end is cut) and with the break removed (the reader before UD1), each first on the class path | Ud1 fails on each (`--first`) |
| 2 | `tools/Sf0.java` (package `achates.cli`): `PipelineFailures.root` on 19 chains written from SF0's sentence | passes: a decided `LiftFailure` over a `VerifyError`, a `ClassFormatError`, a `NoClassDefFoundError` over an `ExceptionInInitializerError` over a `RuntimeException`, a `RuntimeException` over a `LinkageError`, no cause, the reader's own `IllegalArgumentException`; ends: a suppressed `OutOfMemoryError` (at the top, in the chain, at depth 2), an `InternalError` below the `LinkageError`, an `IOException`, a `StackOverflowError`, an `AssertionError`, an `InterruptedException`, an `UncheckedIOException`, a loop, an internal `LiftFailure`, a decided `StructureFailure`, an `IllegalStateException`; `isInternal` unchanged |
| 3 | a scratch root: nine stop fixtures and two controls copied from `tests/fixtures/java/spec` (`reads`) | `fixtures build`: 11 built, every stop unit `0 judged method(s)`; `golden --update` writes the controls' 14 files and nothing for a stop (`expected/goldens.txt`); `golden`: clean; `evidence` on the nine stops: `…, 0 fail, 9 stop(s), …`, no result written, also with `--update`; `list --json`: `stop`, `entry`, no judged method (`expected/list.txt`); `--mutation-rows`: nine `stop\|assembler/java/spec/<stem>` units `pass`, close `pass 0 9 9 0 0` (`expected/rows.txt`) |
| 4 | six planted readers (a `sed` on `ClassFiles.java`, one line each, compiled against the install, first on `achates.cli.Main`'s class path), through `evidence --mutation-rows` on that root | `expected/plants.txt`: CF1 off → `got a document` for the unused class, L12's decided `ClassFormatError` for the entry's and the called class (SF0), close `fail`; `CF-1` → mismatch by the message; CF1 as a `RuntimeException` → `internal-failure`, close `error`; CF1 as an `OutOfMemoryError` → `pipeline aborted`, exit 1; CF2 spelled CF1 → the CF2 fixtures mismatch; the subject renamed → all nine mismatch |
| 5 | the root copied, the controls' goldens at a stop fixture's IR, manifest, Lean and evidence paths (five files) | `golden`, `golden --update`, `evidence`: five `stale-stop-artifact` lines, exit 1; `--update` leaves the files |
| 6 | `probes/Sf0FinalSuper.asm`: an ordinary REJECT fixture whose entry calls a class with a final superclass | `golden`: the unit `ir-extract-failed` with L12's line (`IncompatibleClassChangeError: … cannot inherit from final class`), exit 1, no trace (before SF0: `pipeline aborted`); `achates extract`: exit 2, the line, no document |
| 7 | `probes/lint/`: 23 listings that sections 7.1 and 14 make errors (`L01` to `L22`, `M02`) | `expected/lint.txt`, by section: `entry` without `stop`, `stop` without `entry`, a stop class that is no block, an abstract entry, `verdict`/`evidence`/a method part under `stop`, `stop` in a `.java`, the class in internal form, `CF3`, an id with no descriptor, a raw entry whose `Code` or name is a `bytes` entry, `ACC_NATIVE`, `code_length` 0, two `Code`s, a selector or witness naming a raw block, a raw name with a dot, a block named twice, an empty component, `../`, no `.endclass`, an ordinary block named `x.module-info` (no internal class name, so the `.module-info.class` candidate cannot be written by a listing) |
| 7, MD1 | `probes/lint/M01RawModuleInfo.asm` (a raw block named `spec/module-info`), `M03ClassModuleInfo.asm` (an ordinary block named so, with verdicts) | both pass lint; `fixtures build` refuses both units with `module-descriptor … spec/module-info.class`, 0 built |
| 8 (`--deep`) | the six plants through `fixtures golden` | `expected/plants-golden.txt`: the same outcomes as through `evidence` (SF5) |
| 9 (`--deep`) | `Ud1 --full3`: every three-byte entry, 16,777,216 cases | 6,291,456 cut, all moved to CF1, nothing else moved |

About 30 CPU s alone; `--deep` about 90 more.

## Observations (not findings)

- **O1.** MD1 is one test at `fixtures build`, as the note says. A reader run against the class directory of a refused unit (after a
  failed build, by hand) judges the unit: `golden` on the MD1 root made a document for `M03ClassModuleInfo` (its `module-info.class`
  is a plain class at 52, an analysed class as `review/M4-T2a` pins) and passed `M01RawModuleInfo`. The gate and `make t0` run `build`
  first and stop on its error, so no step reaches that directory; a descriptor proper there would end the command as round 2's F1 said.
- **O2.** The lifter reads the entry's own class under the entry's id: a stop on it has `methodId()` `spec.Bad#f()I` and a message
  beginning with that id (`StopCf1EntryClass`, `StopCf2FieldTwice`), where a stop on an unused or called class has the class's name.
  SF3's clause 2 admits both; the plant that renames the subject shows the judge reads it.
- **O3.** `fixtures lint`'s summary counts the files it saw (`23 fixture file(s), 0 valid, 24 error(s)`) and `L05` gives two lines,
  one per forbidden field; the pin holds the lines as they are.

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). `expected/goldens.txt` gains each control's `Ir.lean` and `Tv.lean`; `golden --update` writes 18 files, was 14. Run alone on the branch: exit 0.
