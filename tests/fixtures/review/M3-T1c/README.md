# Reviewer fixtures for M3-T1c (the lifter of M3)

Filed by the reviewer on 2026-10-04 against branch `M3-T1c` (`frontend/lift` for L22 to L29 and section 7's rows, the two sites of
`frontend/structure`, the emitter's interim of decision "M3-T1c" item 3). Verdict in `docs/reviews/M3-T1c.md`.

**Property.** For every method the lifter translates, the document is what `docs/ir-spec.md` sections 6 (L1 to L29) and 7 say for
the class file, byte for byte, and its outcome under section 4 (the value, the exception class, the arrays reachable from the
arguments) is the JVM's on every input; a method outside the subset gets the reasons of section 7 and no body, in the order of the
checks that L12 fixes (the analysis and the frames, then the type rows, then the JVM's verifier); and, until M3-T4b, the emitter
lists a lifted method that uses a type or a construct of M3, and every caller of one, as deferred and writes no function that
calls one it does not write.

**Run.** `tests/fixtures/review/M3-T1c/run.sh [--deep] [<repo root>]` (the gate runs it without `--deep`, `make deep` with it;
about 21 CPU s in the gate's mode, 110 with `--deep`). Needs `java`, `javac` (the pinned JDK 21), the pinned ASM jars (a Gradle
dependency cache or the CLI's install) and `bin/achates` (its install gives the `lift`, `ir`, `structure`, `emit` and `fixture`
jars, ECJ and the Kotlin stdlib). The judge is the text read three times beside the product, none of them by this reviewer's own
lifter, and the JVM:

| Tool | What it is |
|---|---|
| `docs/notes/ir-spec-check-m3/src` | The author's scratch kit of M3-T1a: `BlockLifter` + `Structurer` (the author's reading of sections 6, 7 and 13), `Lift2` (a second lifter, written by a session that read only the text), `Interp` + `Harness` (section 4 with a heap, against the JVM on edge, `null` and aliased inputs), `Lift2Fuzz` and `GenArr` (random verifiable bytecode; random Java over arrays). `run.sh` compiles it against the CLI's install. |
| `tools/Judge.java` | The driver, compiled into the kit's package: for each file it runs the product (`Lifter.liftDocument` without the closure, `Structurer.structure`, `IrWriter`, then `LeanEmitter.emit`), writes the document (or the `FAILURE <id>: <kind>` line of L12), compares it byte for byte with the two lifters of the kit, runs the kit's interpreter against the JVM on the product's lifted methods, and checks the emitter's deferred set against the judge's own reading of decision "M3-T1c" item 3 and that no emitted function calls one that is not written. `fuzz` and `arrays` do the same on random programs. |

What `run.sh` checks: (1) every `.java` here (javac and ECJ), every `.asm` here and under `programs/`, and, with `--deep` or
`KOTLIN_LIB`, the `.kt` (kotlinc), against `expected/<compiler>/<Name>.ir.json` and, for `Deferred`, `expected/lean/<compiler>/Deferred.Funs.lean`;
(2) 40 random classes and 12 random Java programs per compiler (`--deep`: 400 and 120); (3) planted errors in copies of the expected
documents (a dropped `check.nonnull`, the counts of a `multianewarray` swapped, a null test inverted) are not what the product writes.

A failure of the product for a class HotSpot rejects (the verifier) is pinned and noted: the kit links no class, so its documents are
not compared there. Where the kit's author lifter cannot lift a file and the second lifter agrees with the product byte for byte
(`Shapes.asm`: an `aaload` of an opaque array in a shape), the judge notes the kit's gap and goes on.

**The fixtures** (`// achates-fixture`; they wait for M3-T1c and the rest of the M3 pipeline, `STATUS.md` "Waiting fixtures", and
are then judged by the product like any fixture):

| File | Compilers | What it presses |
|---|---|---|
| `Depth.java` | javac, ecj | Item 1: L13 for the nodes of M3. An operand of depth 64 as the index of a heap read, as each count of `newarray` and `multianewarray` (first, second, both, the middle of three), as the operand of `i2b`, `i2s`, `i2c` and of the narrowing `ireturn` of a `B`, `S`, `C`, `Z` method; where nothing is stored (a store's index and value, a depth of 63); `alen` as the leaf of a deep tree and as a divisor; a deep call argument; a null entry's temporary after the store of a deep index. |
| `NullTable.asm` | assembler | Item 1: L22's table, a null in every position. Each of the ten typed loads and stores and `arraylength` on a null entry; a null copied by `dup` and consumed twice at two types; a null swapped under an array; `astore` of a null into a slot with one array type, with none (no statement, no local) and read at the type `null`; `areturn` of a null; `aastore` of a null row; `ifnull` and `ifnonnull` of a null; a null under `dup_x2`; a null flushed to no variable and to a `[C`; a null argument beside a deep operand. Refused: `aaload` and `aastore` on a null array, a null into a slot of two array types, a null at the end of a block whose successors hold `[I` and `[J`. |
| `Stack.asm` | assembler | Item 1: L2, L3 and L25 with arrays. `dup2` over an array and an index, `dup_x2`, `dup2_x2` forms 1 and 2, `dup2_x1` over a row, `pop2`, `dup` and `swap` on arrays; `alen` as a pending entry stored at a flush that assigns its stack variable (L15 with L3), kept across an `astore` to its local, across an `istore`, and bounded by L3's copy rule after 256 nodes; a row then `null` in one slot; a heap read never pending; `arraylength` twice on one local. |
| `Shapes.asm` | assembler | Item 3: L19's shape and 13.2's offset. A callee without a model whose result is an array held across a cycle entered twice (the offset of the modelable sibling), the same result stored in a block of its own inside the cycle (the offset is that block's), a class, a float, a double, a row of objects read by `aaload` (the stand-in), a null argument; the reducible siblings; and a class or a float that reaches the start of a block, which is the stack-entry row of step 3 (so no shape is asked). |
| `Refusals.asm` | assembler | Item 1: the rows of step 1 for the allocations (`newarray` of `float`/`double`, `anewarray`, `multianewarray` with fewer counts, with a float leaf and one count, with a class leaf), every shape of an `ldc` of a `String` that L29 does not take (alone, before `checkNotNull`, before a `nop`, at a jump target, before another descriptor or owner, two-argument `checkNotNull`), `FLOAT:F`, `FLOAT:[[F`, a class array return, `if_acmpeq`, dead code after a return (an `athrow` the assembler's frames write), the `aastore` type row of L24 (a `[I` into a `[[J`, a `[I` into a `[[[I`; the matching stores lifted); lifted: `multianewarray [I 1` (newarray's spelling), three counts, `B`, `S`, `C` parameters; the three Kotlin tests on an `int[]` call the listing's own `Intrinsics` (an analysed class, L29 "The library" since M4-T2a): ordinary calls, refused. |
| `NullIf.java` | javac, ecj | Item 6: 13.5 with a `nullcmp` (every rule's negation), `return` with no value ending a block in void methods with early returns, two returning arms and a loop. |
| `Deferred.java` | javac, ecj | Item 5: the emitter's interim. Deferred: an `int` signature with an array in the body and its callers up the calls, `i2b` in the body and its caller, a `char` parameter, a `short` return, a null local; emitted as before: `int`/`long` methods, a `Z` parameter and a `Z` return; `UNKNOWN_EXTERNAL` for calls of callees with an array, `V` or a narrow type in the descriptor (V-CALL-1), `UNSUPPORTED_INSN:invokestatic` for a call that passes a `boolean` (L19). `expected/lean/<compiler>/Deferred.Funs.lean` pins the listing. |
| `Kt.kt` | kotlinc | L29 with kotlinc 2.4.20: `checkNotNullParameter`, `!!`, `?.`, `?:`, `when (a) { null -> }`, a for over indices, `IntArray(n)`, a `ByteArray` read, a `BooleanArray` count, a row of an `Array<IntArray>` by index, an elvis chain, a function that returns `Unit`. |

**Programs** (`programs/`, no marker: their classes do not verify; item 2, the order of the checks of L12): `OrderFails.asm` (an
`iaload` on a `long[]`: no row fires, the analysis passes, the JVM's verifier rejects the class: a failure), `OrderRows.asm` (the same
beside a method a type row refuses: the document fails for the first, the second is refused before the verifier), `OrderRowsOnly.asm`
(the refused method alone, on a class HotSpot rejects for its own code: the document is the refusal), `OrderMergeLen.asm` (an
`arraylength` of the merge of a `[I` and a `[J`, which the analysis cannot execute: a failure, as L12 says), `OrderScan.asm` (step 1
refuses a method of an unverifiable class: no analysis runs), `OrderAnalysis.asm` (a stack underflow in a class without frames: the
analysis throws). Each `expected/assembler/<Name>.ir.json` pins the document or the `FAILURE` line.

**Power.** Six mutants of the lifter were planted in a scratch build (`docs/reviews/M3-T1c.md`): each is caught by this set.

**M4-T2a reviewer step (2026-10-07).** `tools/Judge.java` compares the product with the kit's two lifters (readings of M3) record by record
except the records of M4 (`m4Ids`: an instruction, an analysed class type or a widened call of M4 in the kit's refusal, M4's content or rows
in the product's record, the callers up the calls), and leaves those out of the kit's interpreter; an `UNKNOWN_EXTERNAL` of such a callee is
undecided in a record that both refuse. The random programs of `Lift2Fuzz` call narrow-parameter methods: from M4 a call whose `Z`, `B`,
`S` or `C` argument 3.2.3 does not show in range is `UNKNOWN_EXTERNAL` (no model for the call), where M3's text gave
`UNSUPPORTED_INSN:invokestatic` for a `Z` parameter: those records are M4's, and review/M4-T2a judges the linking (d) itself. Pins changed
from the M4 text: `Deferred` (`callsArr`, `callsBoolOk`, `callsRetShort`, `callsV` modeled; their Lean definitions in `Deferred.Funs.lean`),
`Refusals` (`acmp` `IDENTITY` with the witness `RefusalsDriver#identity`, `deadAfterReturn` the first `nop`, the listing's own `Intrinsics`
functions their parameter types alone, `RefusalsDriver#run` modeled: its `void` callees are lifted), `Shapes` (`arrayArgReducible`
modeled; `arrayResultCycle`, `nullArgCycle`, `arrayStoredCycle` `IRREDUCIBLE_CFG` alone at the same offsets).
M4-T2a round 1 (F7: L29 recognises the pinned library's `Intrinsics` by the origin of its class file, not by its name): the pin
of `Refusals` changed in exactly the six records of the listing's own `Intrinsics` calls, with the codes of the step-4 prerequisite's
headers (`ldcBeforeCheckNotNull`, `ldcBeforeNop`, `ldcAtTarget` gain the call's `UNKNOWN_EXTERNAL` beside the `ldc`; `textEntry` and
`expressionValue` are `UNSUPPORTED_INSN:ldc` and `UNKNOWN_EXTERNAL`; `checkNotNullBare` `UNKNOWN_EXTERNAL`); the kit's readings already
leave them out (`m4Ids`), and the JVM comparison is unchanged.

**Since C1-S2-f3 (2026-10-12).** `--deep` (the only form that judges `Kt.kt`) failed: the product's `Kt` document refused ten functions
with `UNSUPPORTED_INSN:ldc` and `UNKNOWN_EXTERNAL` (`Intrinsics#checkNotNullParameter`, `#checkNotNull`) where `expected/kotlinc/Kt.ir.json`
lifts them by L29. Since M4-T2a's step-4 repairs (`4e37fa10`), L29 recognizes `Intrinsics` by the origin of its class file (the pinned
stdlib, a platform element of the class path), and `tools/Judge.java` gave the lifter the class directory alone, which `achates extract`
never does (it adds the pinned stdlib for kotlinc, `ExtractCommand`, `Compilers.classPath`). The judge now gives the product that class
path: for kotlinc, the classes and `$KOTLIN_LIB/kotlin-stdlib-2.4.20.jar` (the jar the kit compiles against). `Kt` is
`expected/kotlinc/Kt.ir.json` byte for byte again, with all 15 functions lifted, both of the kit's lifters agreeing and 1,447 JVM runs
compared (before, the ten were outside the kit's reading); no expected file changed.

**M6-T1c owner update (2026-10-21).** The product's lifter reads each analysed kotlinc class's metadata through `frontend/kotlin` (docs/ir-spec.md 6a, KN1), so the judge's class path gains the install's `kotlin` jar and `kotlin-metadata-jvm` (without them the lift of `Kt` threw `NoClassDefFoundError: achates/kotlin/MetadataFacts`, no document). `expected/kotlinc/Kt.ir.json` takes the five parameters' `nullable` (lines 8, 121, 122, 213, 263, 440: `firstOrNeg`, `lenOrZero`, `bang`, `elvisChain`'s two, `whenNull`; KN2's placement), as `docs/reviews/M6-T1c.md`'s list predicted, and equals the product golden byte for byte. The kit reads M3's text, which has no flag: `Judge.withFacts` gives its two lifters' documents main's reader's facts (`achates.kotlin.MetadataFacts`, placed by the judge after a leading `this`; only true flags), so both still write the product's bytes; nothing else of the kit's reading changes. N7 moves nothing here: `Refusals#checkNotNullTwoArgs` calls the fixture's own analysed `Intrinsics` (L29, *The library*: an ordinary call), and its header stands.

**M6-T1e reviewer step (2026-10-20).** By KN4 (docs/ownership.md section 4) `NullIf.loopExitNull`, `whileNotNull` and `NullTable.flushNullVar` move to ACCEPT, one header line for one (`len(a) in 1..8`: an empty array never ends those loops). The documents this set compares do not change.

**M6-flake8 reviewer step (2026-10-21): no row depends on the host's speed.** The red: M6-T6's lane-T gate at `90136b5f9`,
`Depth#cubeMiddle (49899440, 5, 308648513): jvm does not end (10000 ms), model throws NegativeArraySizeException`. Triage
(`docs/runs/m6-flake8.md`) found that the inputs are fixed and that the model's answer is the text's: 63 negations make the second
count -5. The row was decided by the harness's 10 s limit on one JVM run. That run allocates the outer array, 49,899,440 references
(about 200 MB), before it tests the second count.

The texts say this happens. `docs/ir-spec.md` section 5, rule 8, "Why every count is checked first", and A9: the pinned JVM
allocates the outer array before it tests a later count. For such lengths the model and the JVM differ by assumption, and on a small
heap the JVM's end is `OutOfMemoryError`. A differential run keeps array sizes small, and an `OutOfMemoryError` is a case to skip.
The kit's interpreter already skips, as a divergence, a run that allocates more than its bound of 2^22 elements, so the JVM never
ran such an allocation. The exception was this case: the text's checks throw before anything is allocated.

The change (`tools/Judge.java`, `jvmFirst`): the document that the interpreter runs against the JVM now charges the model's run with
what the pinned JVM allocates before it throws.
- Right after the first count's check there is an `if` on the OR of the later counts. When one of them is negative, it allocates
  `int[]` arrays into a local of its own: one of the first count, then one of each later count that is not negative, while the
  counts before it are positive. That is row 0 of each dimension, the order of HotSpot's `multi_allocate`.
- The interpreter's bound then skips the run before the JVM runs it, counted as a model skip. Otherwise the run throws at the next
  check, as before. When no later count is negative, the copy runs one more statement.
- A site that is not rule 8's shape (its checks in the order of the counts, then the allocation) is a problem of the file.

No limit changed: not the 10 s per JVM call, nor the interpreter's 2^22 elements and 3,000,000 statements. No comparison changed,
the inputs are the same stream (seed 7), and no expected document changed.

What moved on the gate's draw (`-Dinputs=25`), the same under javac and ECJ:
- `Depth`: `skipped 5 (model 4, jvm 1) … threw 277` became `skipped 7 (model 7, jvm 0) … threw 275`. That is `cubeMiddle (49899440,
  5, 308648513)` (the red input, 200 MB first on the JVM) and `gridSecond (63, 25032825)` (100 MB first), both compared before, and
  `cubeMiddle (2147483647, -2147483648, 0)`, a JVM `OutOfMemoryError` skip before.
- `Refusals`: `skipped 8 (model 7, jvm 1) … threw 33` became `skipped 9 (model 9, jvm 0) … threw 32`. That is `multiThree
  (247159880, 2, -2147483648)` (about 990 MB first, compared before) and `(5, 2147483647, -2)` (a JVM skip before).
- Everything else is the old judge's, byte for byte: every other line, skip (`HARNESS_DEBUG=1`) and document of section 1, and
  every line of section 2.

With `--deep`:
- `Depth`: `80 (model 42, jvm 38)` became `80 (model 80, jvm 0)`.
- `Refusals`: `67 (model 56, jvm 11) … threw 131` became `68 (model 68, jvm 0) … threw 130`; the new skip is `multiThree (32767,
  196632643, -1683662482)`, 786 MB first.
- Every JVM `OutOfMemoryError` of the old judge was one of these cases.
- `Kt`, the other files and the 400 + 2 × 120 random programs are unchanged.

Plants: each is a wrong model of a dimension, in a lift jar built from `frontend/lift` with one change, in a scratch root whose
install is the real one with that jar (`tools/plant8.sh`, which also builds the control P0). The set's `run.sh` ran in the gate's
form.
- **P1**, the later counts' checks dropped: red. The product's V-NEW-1 fails `Depth` and `Refusals`; the kit's lifters lift them.
- **P2**, the second and third counts swapped in the checks and the allocation: red. Rule 8's shape is kept, so the charge applies.
  There are 4 mismatches in `Depth` (`cubeMiddle (1, -1, 65)`: the JVM returns `long[1][1][65]`, the model `long[1][65][1]`) and 4
  in `Refusals`.
- **P3**, the middle count's check dropped: red (V-NEW-1).
- The control root, unplanted: all ok.

The same wrong models were also run as documents, through `jvmFirst` and the harness directly (`tools/DocPlant8.java`): the middle check dropped, the later
checks dropped, and the later checks after the allocation. They give 22, 24 and 24 mismatches on `cubeMiddle` (`(1, 64, 33)`: the
JVM throws `NegativeArraySizeException`, the model's run is an error), plus the judge's rule-8 problem for both sites. The unplanted
document gives 0.

Cost, on lane L1 (cores 8,10, quota 2; host load 5.2 to 8.5):
- alone: 7.0 to 8.8 s wall, 13.1 to 14.9 CPU s (the old judge: 7.4 s, 13.6);
- beside `review/M3-T1a`: 14.7 and 14.8 s wall, 13.3 CPU s (old: 14.1 s, 13.8);
- `--deep`: 29.7 s wall, 58.4 CPU s.

Every run was all ok. The harness's 10 s per JVM call is now only a limit (Ξ2, Ξ3): every JVM run the set makes is an input that
the model ended within its bounds of steps and allocation, with the JVM's first allocations counted. So no row of a model that is
the text's waits on that limit, and a method that does not end still meets it.

**The JVM comparison stays inside each method's bound (C2-T1zs, 2026-11-30; the person, 2026-11-21: "make sure all the
generated test cases are closer to real life code and don't go too extreme which wastes resources"; decision "C2-T1zb").**
`tools/Judge.java` did not read a header's `// bound:` lines: the kit's harness drew every `int` and `long` from the whole
range of its type, also where an argument sizes an allocation (the release run C2-T1l went red at this in `review/M3-T1a`,
`Multi.cube(256, 1363239288, -2147483648)`; M6-flake8's charge above kept this set's JVM runs under 2^22 elements, not at
real sizes). Now `run.sh` compiles the kit as `review/M3-T1a` does (`tools/bounded-kit.sh`: a copy of the kit's
`Harness.java` with one line changed) with that set's `tools/Bounds.java`, and the judge reads each fixture's bounds through
it: every argument is drawn inside the range its method states, both ends among them; a lifted method of an `ACCEPT` part
whose parameter sizes an array allocation without a bound fails its file before any JVM run; such a parameter of a method
that can state none (a `REJECT` part, a helper program, each random program of check 2) is drawn in -3..40 (0..40 for a
`char`). The rule and what it leaves unchanged are in `review/M3-T1a`'s README. Here: no header changed (every `ACCEPT`
method whose parameter sizes an allocation had its bound; `Depth`'s file part gives `make` and `makeLong` theirs), no
expected document, count of inputs, seed or limit changed, and `jvmFirst` stays as it is (inside the bounds it adds its
one statement and skips nothing). The judge's line gains `bounded=<values replaced>`. `tools/DocPlant8.java` (not run by
`run.sh`) reads the bounds the same way.
