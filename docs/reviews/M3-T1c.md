status: approved

**Reviewer (round 1), 2026-10-04.** Diff `main...M3-T1c` at `82dee04` (the branch after the test-writer step `cc87cd9` and builder-trusted step 4 `4e9cc4c`); `frontend/lift`, the two sites of `frontend/structure`, the interim of `frontend/emit`, the 50 goldens, the headers. Fixtures: `tests/fixtures/review/M3-T1c/` (`run.sh`, `README.md`; 23 CPU s in the gate's mode, 110 with `--deep`). The ten reviewer sets that were red for the change are brought to M3 (below), and the nine reviewer-fixture headers the lifter contradicted are derived again.

## The property

For every method the lifter translates, the document is what `docs/ir-spec.md` sections 6 (L1 to L29) and 7 say for the class file, byte for byte, and its outcome under section 4 (the value, the exception class, the arrays reachable from the arguments) is the JVM's on every input; a method outside the subset gets the reasons of section 7 and no body, in the order of the checks that L12 fixes (the analysis and the frames, then the type rows, then the JVM's verifier, then the translation); the structurer negates a `nullcmp` and ends a block at a `return` without a value (13.5, L8); and, until M3-T4b, the emitter lists a lifted method that uses a type or a construct of M3, and every caller of one, as deferred and writes no function that calls one it does not write (decision "M3-T1c" item 3).

## The judge

`tools/Judge.java`, compiled into the M3-T1a author's scratch kit (`docs/notes/ir-spec-check-m3/src`): for each file the product (`Lifter.liftDocument` without the closure, `Structurer.structure`, `IrWriter`, `LeanEmitter.emit`) against the two readings of the text the kit holds (the author's `BlockLifter` + `Structurer`, and `Lift2`, written by a session that read only the text) byte for byte, the kit's interpreter of section 4 against the JVM on the product's lifted methods (edge, `null` and aliased inputs), the product's deferred set against the judge's own reading of the decision, and every call of an emitted function to an emitted function; `fuzz` (the kit's random verifiable bytecode: 40 classes in the gate, 400 under `--deep`) and `arrays` (random Java over arrays under javac and ECJ: 12 programs each, 120 under `--deep`) do the same on random programs. Expected documents pin every file (and the `FAILURE <id>: <kind>` line of L12 for a class the tool fails on); planted copies (a dropped `check.nonnull`, the counts of a `multianewarray` swapped, a null test inverted) are not what the product writes.

## The fixtures filed

| File | Item | What it presses, and what the branch does |
|---|---|---|
| `Depth.java` (javac, ecj) | 1 | L13 for the nodes of M3: a depth-64 operand as the index of a heap read, as each count of `newarray`/`multianewarray` (first, second, both, the middle of three), as the operand of `i2b`/`i2s`/`i2c` and of the narrowing `ireturn` of a `B`/`S`/`C`/`Z` method; nothing stored for a store's index and value or at depth 63; `alen` as a deep leaf and as a divisor; a deep call argument; a null entry's temporary after the store of a deep index. Byte for byte with both lifters; 600 runs per compiler agree with the JVM. |
| `NullTable.asm` | 1 | L22's table with a null in every position: the ten typed loads and stores and `arraylength` on a null entry (the mnemonic's type, a fresh temporary before the checks), one null `dup`ed and consumed at two types, a null swapped under an array, `astore` into a slot with one array type, with none (no statement, no local), read at the type `null`; `areturn`; `aastore` of a null row; `ifnull`/`ifnonnull`; a null under `dup_x2`; a null flushed to no variable and to a `[C`; a null argument beside a deep operand; refused: `aaload`/`aastore` on a null array, a null into a slot of two array types, a null that ends a block whose successors hold `[I` and `[J` (`UNSUPPORTED_INSN:ifeq`). |
| `Stack.asm` | 1 | `dup2` over array and index, `dup_x2`, `dup2_x2` forms 1 and 2, `dup2_x1` over a row, `pop2`, `dup`/`swap` on arrays; `alen` stored at a flush that assigns its stack variable (`t1 := alen(s0); s0 := p2; s1 := t1`), kept across an `astore` to its local (L3) and an `istore`, bounded by L3's copy rule; a row then `null` in one slot; `arraylength` twice. |
| `Shapes.asm` | 3 | L19's shape: an array result held across a cycle entered twice names the same offset as the modelable sibling (9); the same result stored in a block of its own inside the cycle names that block (11); a class, a float, a double, a row of objects (`aaload` over the stand-in), a null argument; the reducible siblings are `UNKNOWN_EXTERNAL` alone; a class or a float at the start of a block is the stack-entry row (no shape asked). |
| `Refusals.asm` | 1, 2 | The rows of step 1 for the allocations, every shape of an `ldc` of a `String` that L29 does not take (alone, before `checkNotNull`, before a `nop`, at a jump target, another descriptor or owner, two-argument `checkNotNull`: `UNSUPPORTED_INSN:ldc`, and an ordinary call beside it where the owner or descriptor differ), `FLOAT:F`, `FLOAT:[[F`, a class array return, `if_acmpeq`, dead code after a return, the `aastore` type row (a `[I` into a `[[J` or a `[[[I`; the matching stores lifted); lifted: `multianewarray [I 1`, three counts, `B`/`S`/`C` parameters, the three Kotlin tests on an `int[]`. |
| `NullIf.java` (javac, ecj) | 6 | 13.5 with a `nullcmp` under each rule, `return` without a value in void methods with early returns, two returning arms, a loop. |
| `Deferred.java` (javac, ecj) | 5 | The emitter's deferred set equals the decision's (an `int` signature with an array in the body and its callers up the calls, `i2b` in the body and its caller, a `char` parameter, a `short` return, a null local); `int`/`long`/`Z` methods emitted as before; V-CALL-1 callers `UNKNOWN_EXTERNAL`; a call passing a `boolean` `UNSUPPORTED_INSN:invokestatic`; `expected/lean/<compiler>/Deferred.Funs.lean` pins the listing. |
| `Kt.kt` (kotlinc; `--deep`) | L29 | kotlinc 2.4.20's `checkNotNullParameter`, `!!`, `?.`, `?:`, `when (a) { null -> }`, ranges, `IntArray(n)`, `ByteArray`/`BooleanArray` reads, a row by index, an elvis chain, `Unit`: 15 methods lifted, 1,447 runs agree with the JVM. |
| `programs/Order*.asm` | 2 | The order of L12 on classes HotSpot rejects: no row fires and the verifier rejects (a failure, pinned); a type row refuses a method before the verifier on a class rejected for that method's own code (`OrderRowsOnly`: `UNSUPPORTED_INSN:aload`, nothing fails) and beside a failing method (`OrderRows`); `arraylength` of the merge of `[I` and `[J` (the analysis cannot execute it: a failure, as L12 allows); step 1 on an unverifiable class (a refusal, no analysis); a stack underflow without frames (the analysis throws). |

Every file is byte for byte with the author's lifter and with `Lift2` (one kit gap noted: the author's lifter cannot lift `Shapes.asm`'s `aaload` of an opaque array; `Lift2` agrees with the product), 2,676 JVM runs in the gate's mode with no mismatch, and the emitter runs on every document.

## What I tried that did not break it

- **Power.** Six mutants planted in a scratch build of `frontend/lift` (`build/review/M3-T1c/plant`, not kept), each caught by the set: `check.index` before `check.nonnull` (4 files differ, and the product's own validator refuses the document); a null `astore` into a slot with one array type writing nothing (3 files); no L13 store for the counts of a `multianewarray` (V-SYN-4, pinned as a failure); a null entry never flushed (V-USE-2, 2 files); the Kotlin test writing no `check.nonnull` (`Refusals`); the `aastore` type row dropped (survived the first set: `aastoreMismatch` and `aastoreDepth` were added to `Refusals.asm`, and it is caught). The four plants of the request (`alen` not reading its local, `i2b` as `i2s`, `ifnull` as `ifnonnull`, the counts of a `multianewarray` in the other order) are forms of these.
- **Random programs:** 400 classes of random verifiable bytecode and 240 random Java programs over arrays (javac and ECJ) under `--deep`, no difference between the three readings and no JVM mismatch.
- **The goldens (item 4).** The 25 IR documents are read through the M2-T1e, M2-T2b and M1-T1a sets, whose expected documents I rewrote to the text's answer after reading each change: reasons of translated instructions gone (`astore`, `aload`, `aconst_null`, `areturn`, `return`, `i2b`, `i2c`, `UNSUPPORTED_TYPE:V`/`:[I`), `null` returned as the array of the return type, `return` with no value, `toChar(i2c(p0))`, and `IRREDUCIBLE_CFG@4` of `Shape#refAcrossBlocks` beside its `UNKNOWN_EXTERNAL` (the array result is held, the stack-entry row does not fire, the shape is asked). The M2-T6a judge compares every other record of every golden with its second reading byte for byte (the records of M3 scoped out), and the M1-S1 judge the M1 records: both green.
- **The emitter (item 5).** No lifted method of any probe or random program made the emitter throw; the deferred set equals the decision's reading on every document (the `OwnCalleeAccepted#callsLenOfNew` form is `Deferred#callsLenOfNew`, `#callsCaller`, `#callsViaTwo`).
- **The intrinsics (L29).** An `InterfaceMethodref` to `Intrinsics` is an ordinary call (`Calls.isIntrinsic` reads `itf`), which the text leaves unsaid; the sound side.
- **Not found:** a program where the product writes other bytes than the two readings of the text, or where the JVM disagrees with a lifted method.

## The ten sets brought to M3 (all green in the gate below)

`M2-T1d/tools/Blocks.java` compiles against `Ir.Cond`, prints the statements and nodes of M3, and leaves to this review a method Relift2 (M2) refuses for an instruction or a type of M3 or by M2's stack-entry row; `M2-T1e/tools/Linked.java` scopes the second reading, Spec2 and the JVM comparison to the records of M2 (`m3Ids`, `compareScoped`, `stripped`; a `validate` mode for `run.sh`'s step 4) and its six expected documents are the text's; `M2-T2a/tools/Structure.java` does the same (`M3`), which `M2-T2b` runs, and its two expected documents are the text's; `M2-T6a/tools/M2Goldens.java` scopes the records and the verdicts of M3; `M1-S1/tools/Goldens.java` reads the instructions and types of M3 as it read M2's and leaves the rows of M3 out; `M1-S1/tools/Reemit.java` writes the deferred block of decision "M3-T1c" item 3 and skips deferred methods, for `Reemit2` (M2-T6a) and `Reemit3` (M3-T4a); `M1-T1a/tools/Canon.java` reads `milestone: M3` parts (a refusal with fewer reasons, or a lift); `M3-T12`'s pins hold the new input and property of `frontend/structure`.

## The headers of the reviewers' nine methods

Derived again from sections 6 and 7: `Refusals#deadNotReported` (`UNSUPPORTED_INSN:athrow`), `Shape#refAcrossBlocks` (`IRREDUCIBLE_CFG, UNKNOWN_EXTERNAL`), `Refuse#mixedRefuse` (`FLOAT`), `#str` (`UNSUPPORTED_TYPE:Ljava/lang/String;, INVOKEDYNAMIC`), `#tryDiv` (`EXCEPTION_HANDLER`), each with `milestone: M3`. **Four methods the text lifts keep M2's `REJECT` until M3-T4b:** `Refuse#arrays`, `#v`, `NopCallee#voidCallee`, `NopDead#nopBesideRefused`. An `ACCEPT` part of a fixture with goldens runs in the gate's differential step, which has no model for a deferred method (`not-modeled`, red: tried in `make t0`), a waiting entry is forbidden for a fixture with goldens, and a later milestone would drop the method from the golden. The staleness is written in each file's comment and in `STATUS.md` (Findings); the M3-T4b review flips them to `ACCEPT`. The M2-T6a judge does not judge the verdict of a record of M3 meanwhile.

## Gate

Two runs of `make gate` on the branch with everything of this review in the tree (the set, the ten sets brought to M3, this verdict; the commits `c749f34`, `a689c18` and the one that carries this text), 2026-10-04, host load 17 to 22 on four cores (the 1-minute average; probe factors 1.00 to 1.10).

**Run 1 (`c749f34`): FAILED, 597.2 s of 600, one step `OVER CAP`, every other step ok or memoized, none cancelled.** `review fixtures: M3-T4a` used 94.2 CPU s against its cap of 60 (179.5 s wall, factor 1.00) with every check of the set ok. The cause was mine: the M3-T4a `Reemit3` and the M2-T6a `Reemit2`, as I had brought them to M3, called `Reemit.deferred(methods)` (which serializes every record of the document and walks the calls to a fixed point) once per method inside each of their three loops, so a 9-method random document paid for it 27 times. Both now compute the set once per document (`a689c18`); alone in the gate's mode `M3-T4a` is 31.7 CPU s (32.7 s wall, every check ok) and `M2-T6a` 14.4 CPU s. The judged CPU of the other fresh sets in run 1: `M1-S1` 32.1, `M1-S2` 13.7, `M1-T1a` 22.7, `M1-T1d` 19.8, `M2-S1` 15.5, `M2-T1a` 29.9, `M2-T1d` 30.4, `M2-T1e` 24.5, `M2-T2a` 18.9, `M2-T2b` 29.4, `M2-T3b` 40.4, `M2-T6a` 21.1, `M3-D2spike` 31.1, `M3-S1` 18.5, `M3-T12` 16.6, `M3-T1c` 23.5, `M3-T3b` 33.0; `golden IR and Lean of the fixtures` 23.6 s, `build of generated code` 51.2, `conformance --profile quick` 17.9, `determinism check` 94.2, `diff --profile quick` 78.2, `coverage rule` 3.5, `make check-roles` and `make check-promise` ok.

**Run 2 (`a689c18`): ok, 260.7 s of 600, every step ok or memoized, none failed, none `OVER CAP`, none over budget.**

| Step | Result | s | CPU s | judged |
|---|---|---|---|---|
| content hash, install, lint, build, list, forbidden keyword, mutation self-test, check-promise, lake build | ok | 10.2 | | |
| gradle build | ok (memoized) | 0.0 | | |
| golden IR and Lean of the fixtures | ok | 22.6 | 4.8 | |
| make check-roles | ok | 5.2 | 1.3 | |
| review fixtures: M1-S1 | ok | 95.2 | 31.5 | 31.5 |
| review fixtures: M2-T6a | ok | 71.5 | 14.6 | 14.6 |
| review fixtures: M3-D2spike | ok | 78.7 | 30.7 | 30.7 |
| review fixtures: M3-S1 | ok | 28.2 | 17.6 | 17.6 |
| review fixtures: M3-T12 | ok | 83.0 | 16.1 | 16.1 |
| review fixtures: M3-T1c | ok | 40.9 | 23.3 | 23.3 |
| review fixtures: M3-T3b | ok | 122.0 | 33.0 | 33.0 |
| review fixtures: M3-T4a | ok | 90.7 | 31.6 | 31.6 |
| the 24 other review sets (ran ok in run 1 or earlier) | ok (memoized) | 0.0 | | |
| build of generated code | ok | 27.9 | 8.8 | |
| conformance --profile quick | ok | 16.8 | 4.9 | |
| determinism check (extract, lean twice, cmp) | ok | 38.4 | 11.1 | |
| diff --profile quick, fixtures + generated | ok | 59.2 | 16.8 | |
| coverage rule (achates coverage) | ok | 3.1 | 1.1 | |
| evidence --all | skipped (M3) | | | |
| **total** | **ok** | **260.7** | | |

Logs: `build/review/M3-T1c/gate-run1.log`, `gate.log` (git-ignored). `make t0` ok before each commit (8.6 s, 8.8 s). The set's `--deep` mode and the ten sets alone were run in the session that wrote them (above); `scripts/gate.sh --prove-reads` of the ten sets is for M3-R1's rules, and no `reads` file changed (the tools that now compile `M1-S1/tools/Reemit.java` declared it before: `M3-T4a` names the file, `M2-T6a` declares `path tests/fixtures/review`).

**What is left for the Done line** (the builder-trusted step): `make gate` once more on the merged tree. No product change is asked for by this review.
