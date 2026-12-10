# Review fixtures for M5-T1d (rounds 1 and 2): the lifter's static reads

The property (docs/ir-spec.md L38.1 to L38.5, 2.7, 3.1 and section 7): for every `getstatic` of a run, the lifter gives the outcome L38
gives the read, decided in L38.5's order from the class files alone: `UNSUPPORTED_INSN:getstatic` (L38.1), `MUTABLE_STATIC`,
`FLOAT:<descriptor>` or `UNSUPPORTED_TYPE:<descriptor>` (L38.2), `CLINIT_SIDE_EFFECT` (the class clauses, the names, the grammar L38.3, the
major version 50, a failure to define, link, initialize or read D: L38.4), or the extraction with the walk's `NULL_ELEMENTS` and
`CLINIT_SIDE_EFFECT` (2.7). An extracted read of a lifted method has 2.7's record, which equals what the JVM reads, and the document has no
other record. The run gives a document: it stops only for L38.4's tool failures (a `VirtualMachineError`, an interrupted wait, a failed
measurement before first use).

`run.sh [--deep] [<repo root>]` (the gate runs it; about 21 CPU s alone, `--deep` about 210):

1. `tools/Review1d.java` judges the product's whole run (`Lifter.liftDocument` with `Structurer::structure`, as `achates extract`) three
   ways: the rows at each `getstatic` against review/M1-S1's `Statics5` (the reviewer's second reading of L38, written from the text at the
   reviewer step); each lifted reader's records against `Statics5`'s, byte for byte as JSON, and the document's records against what the
   lifted readers read; the JVM's value of each lifted reader against the record along the reader's path. Families:
   - `dbg`: a holder whose `<clinit>` is in the grammar, at 49, 52 and 65, with a LineNumberTable entry inside an instruction (JVMS
     4.7.12 asks only `start_pc < code_length`; HotSpot loads it), a LocalVariableTable entry starting inside one, a LineNumberTable entry
     at `code_length` (HotSpot's `ClassFormatError`), two Code attributes (HotSpot's `ClassFormatError`), and a control. L38.3: "Labels,
     lines and frames are not opcodes"; a failure to define D is `CLINIT_SIDE_EFFECT` (L38.4). **Finding F1** (below).
   - `narrow`: `Z B S C` past their ranges from `ConstantValue`, from `putstatic` and from the array stores, the `I` and `J` ends.
   - `edge`: D1's access (private, package, protected, a class that is not public, from the same and another package), a reference through
     a subclass, a JDK owner, a missing field or descriptor; D2's order (flags before the descriptor before the class clauses), the class
     clauses, the writer scan (dead code, another owner, another descriptor of the same name, a `<clinit>` of another descriptor in and out
     of the grammar); the names (a space, `<x>` in the batch, a Latin letter); versions 49, 50.0, 50.3, 51, 65; the bound N per initializer
     (an array nothing keeps, a dead allocation, another initializer, zero prefixes, products, 1024 and 1025 elements); sharing and nulls
     attributed to every field that reaches them; lifted reads in a loop, a switch, an outline (34 nested ifs), under `--closure`; reads
     whose method a callee, the closure or the structurer refuses have no record.
   - `rand`: 300 seeded holders (`--deep` 3000) from the closed grammar (fields of every 2.7 type, `ConstantValue`s, sharing through
     locals, partial `multianewarray`, rows left null, forward branches with ASM's frames from 50) with one mutation in three of them
     outside it (a call, `nop`, `aconst_null`, `ldc` of a float or a String, `wide`, a backward `goto`, a count that is not a push, a negative
     count, past N, `anewarray` of a class, a `putstatic` of a non-final static, a writer method, an interface, a superinterface, an
     unwritable name, a dead call, a native `<clinit>(J)V`).
   - `enc` and `meta` (round 2, `tools/Enc1d.java`; below).
   The fixed cases' outcomes are pinned in `expected/outcomes.txt`, the random cases' outcome classes in `expected/rand.txt` (and
   `expected/rand-deep.txt`).
2. L38.4's measurement on child JVMs: every form of the closed list extracts; `-Dfoo=1`, `-Dachates.spec` without `=`, `-XX:+UseParallelGC`,
   `-ea:p...`, an `@argfile` and `JAVA_TOOL_OPTIONS` (by their contents) stop a run whose read reaches extraction, and a run whose only read is
   unlinked measures nothing. Round 2 adds `_JAVA_OPTIONS` and `JDK_JAVA_OPTIONS`, and 2b (one hash of the documents under four
   configurations of the list) and 2c (interrupted runs stop, never refuse).
3. The CLI: `achates extract` over `dbg/lnt-inside/v52`'s two class files must write the document with `p.D.T = {7, 8}` and `p.D.K = 5`, as
   over `dbg/control/v52`.
4. `--deep`: `tools/plants1d.py`, twenty-five copies (six of round 2, below) of a class of frontend/lift with one rule of L38 or 2.7 changed (access, the class clause,
   the writer scan by owner or by name, the order, the names, the minor version, backward branches, `wide`, the pool tag, the bound, the
   `putstatic` targets, a call, sharing, nulls at the root only, booleans, chars, a failure read as nulls): the judge prints a new FAIL block
   on each.

| File | What |
|---|---|
| `run.sh` | the driver |
| `reads` | what the set reads (the CLI's build, review/M1-S1's `Statics5.java`) |
| `tools/Review1d.java` | the judge and the cases; `--env extract|unlinked` (check 2), `--env docs` (2b), `--env interrupt <n>` (2c), `--dump-dbg <dir> <mode> <major>` (check 3) |
| `tools/Cf1d.java` | a class-file writer from JVMS 4 for the `dbg` holders (exact code arrays, debug tables, two Code attributes) |
| `tools/Enc1d.java` | round 2: the `enc` and `meta` families, initializers written byte by byte with `Cf1d` |
| `tools/plants1d.py` | the plants of `--deep` |
| `expected/outcomes.txt` | `Statics5`'s outcome of each read of the fixed cases |
| `expected/rand.txt`, `expected/rand-deep.txt` | the random cases' outcome classes |

## Round 2: what was added, and F1 closed

F1 is closed: since `d57c5991` the grammar reads each initializer with `Code.readInitializer`, which compares the raw instruction stream
with ASM's and judges no debug table, frame or Code count, and a disagreement refuses the reads instead of stopping the run. Every `dbg`
case now gives Statics5's outcome, and `achates extract` writes the document (check 3). Round 2 aims at the repair and at the plan's
question (`plan/M5.md`, "Reviewer scope": which `<clinit>` passes the guard yet makes the extracted constant depend on JVM state?):

- `enc` (40 cases, `tools/Enc1d.java`): every encoding of L38.3's closed list written byte by byte, since a gap in the raw reading would now
  hide as `CLINIT_SIDE_EFFECT` where the text extracts. `ldc_w` (an allocation count by `ldc_w` too), `ldc2_w`, `goto_w` forward (with dead
  code at 49) and backward (refused), the long load/store forms and `iinc` without `wide`, the short forms, `swap`, `dup_x1`, `dup_x2` (both
  forms), `dup2`, `dup2_x1`, `dup2_x2`, `pop2`, and `tableswitch`/`lookupswitch` at each padding with zero and non-zero padding bytes, at 49
  and 65 (non-zero padding: HotSpot refuses at 49, loads at 65; an unsorted `lookupswitch`: refused). All three readings agree.
- `meta` (21 cases): what the repair no longer judges, so the JVM decides: a LocalVariableTypeTable entry inside an instruction (49, 52,
  65), an unknown attribute in Code, a LineNumberTable out of order with a repeated pc, LocalVariableTable entries of length 0, past
  max_locals, repeated, ending inside an instruction, a StackMapTable frame the code does not need and one inside an instruction, and a
  `<clinit>(I)V` beside the initializer with a line inside an instruction.
- 2b: `--env docs` lifts every `enc` and `meta` case and 60 random holders twice in one JVM and hashes the documents; run.sh requires one
  hash under four configurations L38.4's list admits (`-XX:TieredStopAtLevel=1`; `-Xint`; `-ea -Xmx96m -Xms8m`; `-da -Xss512k -Xmx512m
  -XX:ActiveProcessorCount=2`). 2c: 200 runs whose caller is interrupted before the lift stop at extraction's wait, naming the reader, or
  (when the worker ended before the wait) give the extracted document; never a refusal, and the caller's interrupt survives. Check 2 also
  pins `_JAVA_OPTIONS` and `JDK_JAVA_OPTIONS` by their contents.
- `--deep`: six new plants (`r2-*`): `ldc_w` or `goto_w` left out of the raw-to-ASM opcode map, the switch padding counted from the
  wrong offset, the repair reverted (`Code.read` with its catch kept), an interrupted wait taken as a failure of D, and a long value that
  depends on the heap's size. Each is seen (by `enc`, `dbg`, `edge`, 2c and 2b).

## Finding F1 (round 1, closed in round 2): a debug table of a holder's `<clinit>` stops the whole run

`ConstantGrammar.permits` reads each `<clinit>` through `Code.read`, which cross-checks the LineNumberTable and LocalVariableTable against
the instruction starts and wants exactly one Code attribute, and throws `LiftFailure` otherwise. So a read of any constant of such a holder
stops the run, naming the reading method and "the LineNumberTable has an entry at offset 2, which is not the start of an instruction" (the
holder's table, not the reader's): `achates extract` exits 2 and writes no document, for every entry of the run. The text gives each read a
verdict: lines are not opcodes for the grammar (L38.3), so `dbg/lnt-inside` (and `dbg/lvt-inside` at 49) is extracted, and HotSpot loads
the holder and returns 8 for `T[1]`; HotSpot refuses `lvt-inside` at 52 and 65, `lnt-at-end` and `two-code`, so their reads are
`CLINIT_SIDE_EFFECT` (L38.4: a `ClassFormatError` during definition). L38.5: "Tool failures stop the run instead of giving a refused
record", and L38.4 names the tool failures; a debug table of an initializer that is never lifted is none of them, and the index parses the
holder (CF1 to CF4 pass). A sketch that ignores the debug entries inside instructions and takes ASM's last Code attribute (a copy of
`Code.java` first on the class path, not filed) passes every case with the pinned outcomes.

## M5-T1-f1, step 1a4 (2026-10-11)

L38.4 now refuses a D of major version 50, at every minor, with `VERIFIER_CHOICE` (PLAN §7, M5-T1-f1), where M5-T1a named
`CLINIT_SIDE_EFFECT`. The shared reading `review/M1-S1/tools/Statics5.java` gives the new code at the same stage of L38.5's order
(after the names and the grammar), and `expected/outcomes.txt` moved by exactly `edge/version/50.0` and `50.3`. And L38.4's
measurement is now L12's, which D4 reads ("D4 reads this same measurement"): the text fixes what the stop says only as the reading
method's id (L12, L38.4), and decision "M5-T1-f1, the tool JVM's arguments" (item 1) adds that the message names the argument, so
section 2 checks those two and no longer D4's own words ("constant extraction refuses this JVM input argument").

**Since C1-S2-f3 (2026-10-12).** The plant `r2-interrupt-as-refusal` (only `--deep` runs the plants) had lost its text in
`ConstantExtraction.java` to `5bd6a34b` (M5-F3b-f3, approved at `b0f7d112` and merged): the interrupted wait is now thrown as
`LiftFailure.internal(...)`. It is planted again as the same change on that line: `return e;`, so the wait's interrupt is passed on
as the worker's failure. Still seen by `--env interrupt 50`, but no longer as a refusal. The same commit has `read` take a failure of D
that is no JVM answer (not a `LinkageError`, an `Error` or a reflective exception) as an internal error, so every planted run stops
with `internal error: java.lang.InterruptedException`, which does not name the interrupted wait (50 of 50). To make an interrupted wait a
refusal now takes two faults, so the plant's catch is the wrong kind of stop. The judge's check is unchanged. `--deep` alone:
312 s wall, 25 of 25 plants seen.

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** The plant `r2-interrupt-as-refusal` was seen by no run on `main`: since J1 of M5-T2-f1 (`383da45f0`) the lifter works on its own thread (`AnalysisThread`), the caller's interrupt ends the caller's wait for that thread, and L38.4's wait, the analysis thread's for the extraction worker, was not reached. `Review1d --env interrupt` keeps its runs with the caller interrupted and adds runs where a watcher interrupts the analysis thread once the extraction worker lives. Which wait a run's interrupt meets is the scheduler's, so the runs go on until n of them met extraction's wait (at most 40 n) and the judgement asks for those n and for no other kind (a document, an interrupted wait, an interrupted wait of a JVM link): it does not move with the host's load. Control: 30 of 30 runs ok (202 to 461 runs for 200). The plant: seen in 10 of 10 runs (every run that meets the wait stops with `internal error: java.lang.InterruptedException`).
