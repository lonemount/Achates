# Review fixtures: M3-D2spike (the sealed runtime)

The diff under review (`docs/reviews/M3-D2spike.md`): `sealed def` (`lean/AchatesExec/Java/Sealed.lean`) for the 36
operations of `Java`, the equations `Java.f_def` declared in `AchatesProof/SealedEquations.lean`, the check
`AchatesProof/Sealed.lean`, and 67 proof edits in `AchatesProof/{Compare,Fixpoint,Runtime}.lean`. **Since the M3-T2 review** the set
covers the 77 operations (the 41 array and narrow-type operations of `docs/naming.md` "Arrays (M3)" and "Conversions" too; decision
"D2 sealed" item 2 says every later operation is sealed), and pins the 119 statements of `AchatesProof/Array.lean`.

**The property.** Every `Java.f` means what it meant on `main`: `Java.f = Java.f.real` is a theorem with no assumption beyond
the definition's own, the compiled code of a model runs `Java.f.real` (the old text), no statement of `AchatesProof` changes,
and the kernel cannot unfold `Java.f`, so a `partial_fixpoint` definition whose bind argument is an operation of a variable
and a large or negative constant builds.

**Since the M4-T1e review** the set covers the 87 operations (the 10 field operations of `docs/naming.md` "Fields (M4)"; "The M4-T1e
extension" below) and pins the 281 statements of `AchatesProof` (`Field.lean` and `Exn.lean` included).

**Since M5-T2b's reviewer step** the set covers the 116 operations (the 29 JDK models of `docs/naming.md` "JDK models (M5)", in the
namespaces `Jdk.<Class>`; "The M5-T2b reviewer step" below) and pins the 285 statements of `AchatesProof` (`Jdk.lean` included).

**Since M6-T2b's reviewer step** the set covers the 130 operations (the 14 models of `docs/naming.md` "Unsigned boundaries and external
rows (M6)", seven of them in a sixth namespace `Jdk.Kotlin`; "The M6-T2b reviewer step" below) and pins 546 assumption lists.

`run.sh [--deep] [<repo root>]`: the gate runs it without `--deep` (the gate part, about 29 CPU s alone since M3-capfix; see
`docs/reviews/M3-T2.md` for the reading after the extension to the 77 operations); `make deep` runs it with `--deep` (every check
at its full size, plus the power check). The table "What runs where" at the end says which.

| file | what |
|---|---|
| `shapes/s01..s17-*.lean` | 14 recursive definitions in shapes the spike's generators did not make (a hash-sized constant inside a `switch` chain, long shifts of a negative constant by a variable, a mutual block of four, a callee chain that divides, conversions and booleans as the divisor, `lcmp` before a division, a multiplication by a constant, a callee that is itself a `partial_fixpoint` loop, a join function that divides). Each must elaborate against `lean/` under `-M 3500`. With the operations transparent (`sealed def` read as `def`) 8 of the 14 fail in the kernel: s04, s05, s06, s07, s08, s09, s13, s14 ("excessive memory consumption", 17 to 32 s each). `s15` to `s17` (the M3-T2 review) are loops over arrays in the form the emitter will write: the IR's checks as steps, a load and a store that rebinds at an index moved by a large constant (s15), `check.newsize` of a product with a hash-sized constant, the allocation, `arraylength`, `bastore`/`baload` (s16), `multianewarray` of `boolean` with counts moved by constants, `aaload`, `nullcmp`, `zaload`, `lastore` (s17); transparent, s16 and s17 fail in the kernel (26 s each) and s15 builds (its `checkIndex` matches on the array variable first, which stops the kernel) |
| `tools/Library.lean` | the shape of the trusted library on the elaborated environment of `AchatesExec`: every `opaque` constant is `Java.f.holder : Java.Sealed @Java.f.real` with the value `⟨@Java.f.real, _⟩` and `Java.f` is its `val`; every theorem is `Java.f.csimp : @Java.f = @Java.f.real` or one Lean makes (`_proof_<n>`, `inj`, `sizeOf_spec`, `brecOn.eq`, a `Prop`-valued instance); no axiom; for all 77: the compiler's table maps `Java.f` to `Java.f.real`, the kernel does not reduce a ground `Java.f args` (to its normal form, nor to `Java.f.real args`; its whnf stops on the holder) and does reduce `Java.f.real args`; `Java.f_def` exists. The ground arguments come from the binder types: `7#w`, `3#w`, `true`, `32`, and since M3-T2 `JInt` for a type binder (`{α : Type}`), `some` of an eight-element array for a reference (elements `k#w`, `true`/`false`, three-element rows and `null` rows for an array of arrays; the bound proved by `decide`), `some 7#w` for an `Option` of a scalar, `[3#32]` for the counts of a `multianewarray` (7 rows of 3). Prints the sealed set, which `run.sh` compares with every `_root_.Java.<name>` of the goldens' `Funs` modules and of the live package. A mutant `opaque Java.spare (a : JInt) : JInt` (no value) passes `AchatesProof/Sealed.lean` and fails here |
| `tools/Compiled.lean` | a wrapper of each operation with `trace.compiler.ir.result` (88 wrappers: the 77 operations, the polymorphic ones at two or three types, the two counts of a `multianewarray` node): `run.sh` requires the IR to call `Java.<f>.real` (64 operations) or to inline the body down to the core's primitives (`Nat.land` for `iand`, `Nat.decEq` for `icmpeq`: `iand`, `ior`, `ixor`, `land`, `lor`, `lxor`, `icmpeq`) or to the plumbing of `namespace JArray` (`JArray.loadElem`, `storeElem`: `iaload`, `laload`, `aaload`, `iastore`, `lastore`, `aastore`), and never to mention a holder or `Java.<f>` bare (the `csimp` substitution where a model is compiled; with `--deep`, the IR equals the plain runtime's IR with `.real` erased); `#guard`s through the compiled code on the JVMS's fixed points (`MIN / -1`, a zero divisor, masked shift counts, a long shift of a negative constant, the low bit of a boolean, the conversions; since M3-T2 the arrays': the reference before the index, `& 1` into a `boolean[]`, the narrow round trips, `new int[-1]`, `new int[0][-1]`, the shape of `new int[2][3]`, a `null` row, `i2b 128`, `toByte 200`), a loop in the emitter's form, an operation passed as a value, and `w_loopArr`: a `partial_fixpoint` loop over an array with the checks as steps, a store that rebinds and a 2-d allocation (the compiled code and the kernel on the array operations) |
| `tools/Dump.lean`, `expected/statements.txt`, `expected/axioms.txt` | the 224 statements of `AchatesProof` (105 at the spike; `AchatesProof/Array.lean`'s 119 since M3-T2; the names Lean makes left out) and the assumptions of every theorem and every `Java.*` constant, as reviewed: every pinned line must be in the dump (new theorems and new operations pass; a changed statement or a new assumption fails). On `main` the same dump differs only in `ofBool_true` and `ofBool_false` (now `[propext]`, were `[]`: `rfl` became `simp [ofBool_def]`), the new `Java.f_def` lines and `Java.Sealed` |
| `D2Shapes.java` | an M3 fixture (`milestone: M3`, judged by the harness when the milestone line moves; triage writes its goldens then): eight loops and recursions in the shapes above as `javac` compiles them. `run.sh` compiles it, extracts with `--closure` (14 methods), emits with `achates lean` (the default, `partial_fixpoint`) and builds the package's library against `lean/` under `-M 3500`. Against the transparent runtime the same package fails in the kernel on three methods after 189 s |
| the goldens of `D2Shapes.java` (round 2) | `tests/fixtures/expected/{ir,lean}/{javac,ecj}/review/M3-D2spike/D2Shapes*`, 12 files triage wrote with `achates fixtures golden --update`. `run.sh` check 5 judges them as the M3-S1 set judges `review/M2-T6a/EmitShapes`'s, with the M2-T6a review's judge (`../M2-T6a/tools/M2Goldens`: Relift2, `Linked.second`, Spec2, `Reemit2`; never the product): each IR document is the second reading of its class files byte for byte, canonical and valid, with the 14 records of 7.1's run set (8 judged methods, 6 callees) and the header's `ACCEPT`s, and section 4 agrees with the JVM (60 inputs a method in the gate part, 300 with `--deep`); each Lean module is the second emitter's text byte for byte; every review fixture of a milestone at most STATUS.md's has its goldens; six plants in copies (the hash constant `1000000007#32`, the negative long constant `-1` in the IR, a `checkDivisor` dropped, a `partial_fixpoint` dropped from the mutual block, `lshl` written `lshr`, ECJ's goldens replaced by javac's) are each reported; ECJ's goldens differ from javac's only in `nonZero` (two returns against a join), pinned in `expected/ecj-vs-javac.{ir,funs}.diff`; the committed modules build as Lake packages under `-M 3500`, the fixpoint check counts 14 functions and the registry lists the document's 14 methods |
| `../M2-T6a/tools/M2Goldens.java` (round 2) | the judge now reads the current milestone from `STATUS.md` (`-Dmilestone=M<n>` overrides it; M2 when neither says) and judges the parts of that milestone or earlier (docs/fixture-format.md 3.1), where it kept M1 and M2 only: an M3 fixture with goldens selected no method ("the header selects no judged method with code", triage's round-2 report). `run.sh` pins both readings: under `-Dmilestone=M2` the M3 header fails that way; at the current milestone its 8 methods are judged |

`--deep` (`make deep`) runs the power check: a copy of `lean/` with every `sealed def` read as `def` (the runtime of `main`
before the change, derived from the tree so the check survives a merge; `Array.lean` included since M3-T2) must fail on at least 8 of the 17 shapes, on the loop of `tools/Compiled.lean` and on
the package of `D2Shapes.java`, and the IR of the wrappers must equal the sealed IR with `.real` erased. The committed javac goldens
must fail against the plain copy as well (the same build when the live `Funs.lean` is the golden byte for byte, as the gate's golden
step requires; at the review: kernel failures at four places, `convLoop`, `hashSwitchLoop`, `mutualC` and `mutualD`, after about 6 min
at load).

## What runs where (M3-capfix, 2026-10-03)

The set read 71.1 CPU s in a loaded gate (M3-T9a's, judged 67.8 against the cap of 60; 51.3 in M3-T13c's gate) and 48.6 alone
at load 2 to 5. As M2-R1 did for its sets (`docs/reviews/M2-R1-report.md`): the gate part runs each kind of check on fewer
inputs, `--deep` runs every check at its former size; nothing is dropped, no fixture, verdict or golden changed. One tool change
with no change of meaning: `tools/Library.lean` lists the constants of the `AchatesExec` modules from each module's own list
instead of folding over every constant of the environment (the same set; 8.8 CPU s became 2.2).

| check | the gate part (`run.sh`) | `--deep` (`make deep`) |
|---|---|---|
| 1. the shapes | 12 of 17: s01 and the 8 that fail with the plain runtime (s04 to s09, s13, s14), and the three array shapes of the M3-T2 review (s15 to s17; about 1 CPU s); 3.1 CPU s before them | all 17 |
| 2. `tools/Library.lean` | whole (every holder, theorem, table entry and kernel probe on all 77 since M3-T2; the sealed set against the goldens) | the same |
| 3. `tools/Compiled.lean`, `tools/Dump.lean` | whole | the same |
| 4. `D2Shapes.java` live: javac, extract, check, lean, the package's library against `lean/` | whole | the same |
| 5 (a), (c), (e) | whole | the same |
| 5 (b) the goldens with the JVM | 30 inputs a method (816 JVM runs; at least 700 required) | 300 inputs (at least 1,400 required; 7,162 at the review) |
| 5 (d) the six plants | all six; the neg-long plant's JVM at 10 inputs (the header's edge input `[1000, -1]` catches it) | all six, the JVM at 300 |
| 5 (f) the committed goldens as Lake packages, the fixpoint check, the registry | ECJ's (javac's `Funs.lean` is check 4's live text byte for byte under the gate's golden step, and check 4 builds it) | both compilers |
| the power check (the plain runtime) | not run | runs |

Measured alone from the root, the gate's call (`bash run.sh .`), CPU = user + system of the set's processes (bash `time`):
before, 48.6 CPU s and 43 s of wall at load 2 to 5 (shapes 5.0, `Library.lean` 8.8, check 3 2.5, check 4 3.8, the tools'
javac and loop (a) 3.5, the judges and plants 15.6 of which the real judge 8.9 and the neg-long plant 4.5, the two packages
8.2); after, **28.9 CPU s and 28 s of wall at load 6 to 8** (shapes 3.1, `Library.lean` 2.2, check 3 2.5, check 4 3.7, javac and
loop (a) 3.5, the judges and plants about 8, ECJ's package about 4). The set's own JVM flags are the gate's (`-XX:TieredStopAtLevel=1
-XX:+UseSerialGC -XX:-UsePerfData`, `JAVA_OPTS` for the CLI) in the gate part, and the JVM's defaults with `--deep`.
A latent bug of the deep part, found by its first run here: the line that elaborates `tools/Compiled.lean` against the plain copy
ran `lake env lean` without `-M 3500`, unlike the shapes and the packages, so the loop's runaway grew until the host killed `lean`
(the log stopped at one 8 KiB buffer, no message), and the check read the absence of the kernel's message as "builds". It now runs
under the kernel's cap, and a `lean` that ends without the kernel's message is a failure of its own ("killed, or another error"), not
"builds" and not ok. Under the cap the loop fails at line 52 after about 30 CPU s and all 77 wrapper lines are traced.
`run.sh --deep .` alone after the fix: **all ok, 8 min 23 s of wall, 496 CPU s** (user 433 + system 63) at load 9 to 11: the 14
shapes, 7,162 JVM runs at 300 inputs, both packages, the six plants at 300, and the power check (8 of 14 shapes, the loop of
`Compiled.lean`, the wrappers' IR, the package of `D2Shapes.java` with 20 kernel errors, the live `Funs.lean` equal to javac's golden).

## The bounds of `D2Shapes.java` (M3-D2bounds, 2026-10-04)

M3-R2's `AFFECTED=1 make deep` (STATUS.md "Failures under triage", `docs/runs/M3.md`) ran `D2Shapes` at the deep profile for the
first time (5,060 rows a method): the header bounded `#1` (the count `y`) to `-5..60` and left `#0` (`p`) to the whole `int`, and
`p` is the operand of every divisor. `mulConstDivisorLoop` with `[0,40]` runs about 2^31 steps on both sides (`7 / (0 + 1)` is 7,
`r` grows by 6 until it wraps), `callsALoop` with `[-1048576,4]` runs 44,199 iterations of a loop whose body is a 10-step loop
(the JVM ends, the model does not within D13's 2 s), and a run of three model timeouts in one batch gives every later row the
timeout line (`BatchProcess.MAX_FAILURES`), which is why the table counts thousands. A timeout is never a pass (D13); the harness
has no bug here, and nothing about the sealed runtime is in question (the goldens are byte for byte what they were).

**What changed.** The four `#0` bounds below, on the same header lines (the IR goldens carry source line numbers, so no header
line moves; the goldens are unchanged byte for byte; the Lean text, the shapes, the checks and the judges are as before). The
other four methods end on every `int` (`hashSwitchLoop` and `negLongShiftLoop` run 3 iterations; `mutualA`'s `q` falls by 1 a
cycle and `mutualB` returns at `-5`; `boolDivisorLoop`'s `r` falls by 1 or 2) and keep `#1` alone. Each window is chosen so that
`r` falls on every iteration (the loop ends within `y <= 60` iterations, microseconds on the model) and so that the divisor of the
shape is **seen**, not only built: the window's edge (a curated input in every profile) is the one `p` at which the quotient is not
0, or the zero divisor. Random inputs fold into the window (`InputGenerator.fold`), so the deep profile draws every value of it.

| method | `#0` window | the step of `r` an iteration, and what the edge shows |
|---|---|---|
| `calleeDividesLoop` | `-999999..-999940` | `divideBy(p - 1)` divides by `p + 999999`: `lo` throws `ArithmeticException` on both sides; `lo + 1` gives the quotient 7 (`r` falls by 8); `-999997..-999992` give 3, 2, 1; the rest 0 (`r` falls by 1). Below the window, `-1000006..-1000003` make the step 0 (never ends) and `-1000002..-1000000` make it positive (2^31 steps) |
| `convLoop` | `727379909..727379968` | `(int) ((long) p + 10^12)` is `p - 727379968` wrapped: `hi` is the zero divisor (throws), `hi - 1` the quotient -7 (`r` falls by 8), `727379961..727379966` -1 to -3; the rest 0. Above `hi`, `727379969..727379971` grow `r` (2^31 steps) and `727379972..727379975` make the step 0 |
| `mulConstDivisorLoop` | `158267478..158267538` | `p * 1000000007 + 1` wraps; at `hi` it is -1 (quotient -7, `r` falls by 8: the differential sees the wrap, `0` without it), everywhere else in the window it is large (quotient 0). The seven `p` with a quotient 1 to 7 (`0`, `2068349879`, `-158267538`, `1910082341`, `-316535076`, `1751814803`, `-474802614`: the divisor 1 to 7) never end or run 2^31 steps; `-2068349879` is the zero divisor; a window cannot hold a quotient of each sign and end |
| `callsALoop` | `-999990..-999930` | `countTo(p + 1000000, p + 999990)` counts 10 steps and returns `p + 1000000`, so `r` falls by `p + 999991`: 1 at `lo` (60 iterations of the outer loop at `y = 60`, each with the 10-step callee), 61 at `hi`. `p = -999991` never ends, below it `r` grows (the deep run's `[-1048576,4]`) |

Large inputs: every window is a large or negative `int`, chosen from the constant of its shape; the README says so here instead of
loosening a bound, a timeout or a check. `achates diff --method <id> --profile deep --generated 0` on the four methods (2026-10-04,
load 11 to 15): `mulConstDivisorLoop` 2,994 rows a compiler, `callsALoop` 3,025, `calleeDividesLoop` 2,985, `convLoop` 2,971, all
pass, 0 mismatch, 0 timeout, model 114 to 406 ms a method. The set (`run.sh .`): 0 failed, 26.2 CPU s, 39 s of wall at load 12 to 14.

## The M4-T1e extension (2026-10-06)

The ten field operations of `lean/AchatesExec/Java/Field.lean` take a function: the projection `f : C → α` of the field read, or the
update `set : C → α → C` of the field written, over implicit type binders `{C α : Type}`. The set stopped at
`tools/Library.lean` ("no ground argument for the binder type `JInt → JInt`") and the four checks that read its sealed set followed.

| what changed | how |
|---|---|
| `tools/Library.lean` | a ground argument for a function type: a lambda over the binder's own arguments whose body is the last argument of the result's type when there is one (`fun c => c` for `JInt → JInt`, `fun c v => v` for `JInt → JInt → JInt`), else the ground argument of the result type (`fun c => true` for `JInt → Bool`, `fun c v => c` for `JInt → Bool → JInt`); the type binders are `JInt` as before. So the kernel is probed on `Java.getfield (some 7#32) (fun c => c)` and the nine others: it does not reduce the sealed application, it reduces `.real`'s to `ok 7`, and its whnf stops on the holder. 87 sealed operations, 87 holders, 459 theorems |
| `tools/Compiled.lean` | a structure `Cell` with a field of each type as the emitter declares one, 16 wrappers (the ten operations, `getfield` and `putfield` at three types each), `w_loopObj` (a `partial_fixpoint` loop over an object in the emitter's form: the check as a step, a read, two writes rebinding the object with the value moved by a large constant), `w_mapObj` (an operation with a projection passed as a value), and 31 `#guard`s through the compiled code: `null`, the zeros of a new object, the sign bits of each narrow type, the pinned JVM's `putfield` table (`docs/notes/ir-spec-m4.md` section 2), an `int`, a `long` and an array as they are, the frame, the loop and the map. In the IR trace the eight narrow variants call `Java.<f>.real` (72 operations do) and `getfield` and `putfield` inline to `JField.loadField` and `storeField`, as `iaload` does to `JArray.loadElem`; `run.sh` now lists the operations that may inline (the seven core ones, the six of `JArray`, the two of `JField`) and fails on any other |
| `tools/Dump.lean`, `expected/` | imports `AchatesProof.Field` and `AchatesProof.Exn`; 281 statements and 456 assumption lists pinned (224 and 379 before: every old line is in the new dump unchanged). The new theorems rest on `propext`, `Quot.sound`, `Classical.choice` as the array theorems do, and `putfieldZ_getfieldZ` on `AchatesProof.Runtime.ofBool_toBool`'s `bv_decide` axiom, which was pinned already |
| `shapes/s18-field-loop-by-large-constant.lean` | a loop over an object: `check.nonnull` as a step, an `int` field read feeding `checkDivisor (imul i 1000000007)`, a `byte` field written from a product with the constant, the `int` field moved by a large constant, the object rebound by each write; builds sealed in 0.5 s, fails with the plain runtime ("(kernel) excessive memory consumption": 11 of 18 shapes do, with s16 and s17), and is in the gate part (13 of 18 shapes run there) |
| `run.sh` | 77 → 87 (and each of the ten names must be in the sealed set), 17 → 18 shapes, 12 → 13 in the gate part, `.real` calls at least 72, the plain copy of the power check reads `Field.lean`'s `sealed def` as `def` too |

Measured alone from the root at load 10 to 12: **35.6 CPU s, 51 s of wall** (user 27.9 + system 7.7; 28.9 at M3-capfix at load 6 to 8); `--deep`: all ok, 8 min 5 s of wall, 429 CPU s.

**Since M4-T4b's reviewer step (2026-10-06; `plan/M4.md`, "Carried from M3-D2": the set compares the names the emitter writes with the
sealed set, extended to object arguments).** Check 2 reads every golden's `Funs.lean`, the objects' too from M4-T2a's activation. Check 6
(new) runs the product emitter (`tools/ObjNames.java`, in-process) on 141 documents of M4 (the spec's six M4 examples, review/M4-T4a's 17,
the M4-T2b probes) and reads every global name of `Funs.lean` and `Types.lean` that the package does not declare: the 51 `Java.<name>`s
are all sealed (the ten field operations and `checkNonnull` among them), and the 19 others are the Lean types of the IR's types,
`Option.some`/`none`, `Bool.false` and the exception values of `lean/AchatesExec/Java/Exn.lean` (`JExn.sub` and its constants, data that
M4-T1e left plain): no operation in another namespace, which `AchatesProof.Sealed` would not scan. Power: a sealed list without
`putfieldZ` is caught.

## The M5-T2b reviewer step (2026-10-09)

M5-T2b adds the 29 JDK models (`lean/AchatesExec/Jdk/{Arrays,Integer,Long,Math,System}.lean`, one `sealed def` each in `Jdk.<Class>`),
extends `AchatesProof.Sealed` and `SealedEquations` to them (116 operations, a seventh kernel probe) and adds `AchatesProof/Jdk.lean`.
The builder's gate on `82eeb563` stopped here: `tools/Library.lean` ended with "maximum recursion depth has been reached" before printing
its list (so check 2's list was empty and the checks that read it failed), and its holder test admitted `Java` only. Nothing is judged
more loosely; every check that held for the 87 operations holds as before, and the 29 models join each.

| what changed | how |
|---|---|
| `tools/Library.lean` | (1) runs under `maxRecDepth` 4096: the elaborator's `reduce` of `Jdk.Integer.numberOfTrailingZeros.real 7#32` (`BitVec.ctz`, the clz of a bit-by-bit reversal) recurses past the default 512 (1024 suffices); a limit of the elaborator's recursion, not of time and not a comparison. (2) A holder is in `Java` (any depth, as before) or exactly `Jdk.<Class>.f` for the five classes of naming.md, and a `Jdk.<Class>` holder is declared by the module `AchatesExec.Jdk.<Class>`. (3) New: every constant under `Jdk` is a sealed model `Jdk.<Class>.f` (with a holder), its `.real`, `.holder`, `.csimp`, or a name Lean makes below one of these (`_proof_<n>`, `match_<n>`, `_sparseCasesOn_<n>`): no plain definition sits in the namespace that generated code calls. With these, all 116 operations pass every check (holder form, `csimp` form and table, kernel: no reduction of the sealed ground application, reduction of `.real`'s, whnf stuck on the holder, the equation); 116 holders, 582 theorems |
| `tools/Compiled.lean` | 35 wrappers (`Jdk.System.arraycopy` at its six element types, the other 28 models), `w_loopJdk` (a `partial_fixpoint` loop in the form M5-T2c's emitter will write: `_root_.Jdk.<Class>.<model>`, the `check.nonnull` of each array argument as a step, an equal-path arraycopy rebinding the array, `Math.max` of a product with a hash constant, `copyOf` one longer, `Integer.bitCount`), and 21 `#guard`s through the compiled code, each value the pinned JVM's (abs of MIN at both widths, a negative rotation distance, the counts at zero, both one-array overlap directions, a 32-bit overflowing count, `null` before every range and before a negative length, length 0 at the end and one past it, `copyOf` of `boolean[]` padded with `false`, the loop's 17). In the IR 23 models call `Jdk.<Class>.<f>.real` and the six whole-array fills inline to `JArray.jdkFill`, as `iaload` does to `JArray.loadElem`; `run.sh` lists them and fails on any other inlining, on a holder and on a bare `Jdk.<Class>.<f>` |
| `tools/Dump.lean`, `expected/` | imports `AchatesProof.Jdk`, and pins the assumptions of every constant directly in a `Jdk.<Class>` namespace (the models and their `_def` equations); 285 statements (the four of `AchatesProof.Jdk`) and 518 assumption lists (281 and 456 before: every old line is in the new dump unchanged). The models rest on `propext` and `Quot.sound` at most (the six of `Math` on nothing), each `_def` on the same as its model; `bulkRange_iff` and `copyLength_iff` on `Classical.choice` too, as other `omega` proofs do |
| `shapes/s19-jdk-models-in-binds.lean` | two `partial_fixpoint` functions whose binds are calls of the scalar and array models in the emitter's form, with variables and hash-sized constants as arguments, feeding divisor checks; builds sealed in 0.6 s; in the gate part. With every operation plain it fails in the kernel (44 s, "(kernel) excessive memory consumption"); with only the Jdk modules plain it still builds: the sealed `Java` operations around each call stop the kernel first, so the sealing of each JDK model is judged by check 2's kernel probe, not by this shape |
| `run.sh` | check 2: the 29 sealed `Jdk.<Class>.<f>` must be exactly the Lean models of naming.md's table (read from `docs/naming.md`, now in `reads`), at least 116 sealed in all, and every `_root_.Jdk.<Class>.<name>` a golden's or check 4's `Funs.lean` writes must be a sealed model (none before M5-T2c); check 6: a `Jdk.<name>` the product writes for the documents of M4 must be a sealed model (none); 18 → 19 shapes, 13 → 14 in the gate part; `--deep`: the plain copy reads the Jdk modules' `sealed def` as `def` too and must fail on at least 12 of the 19 shapes (it fails on 12), the IR comparison counts at least 230 wrapper blocks and the 35 JDK wrappers, and six constants planted under `Jdk` in another copy of `lean/` (a plain `Jdk.Math.plain`, `Jdk.Math.abs_i.helper`, `Jdk.Math.Inner.x`, a sealed `Jdk.Math.stray` declared by the Integer module, a sealed model in `Jdk.Short`, one in `Jdk.System.Deep`) must each be named by `tools/Library.lean` |

Measured alone from the root at load 3 to 19: **39.8 CPU s, 50 s of wall** (user 31.9 + system 8.0; the builder's gate read 39.8 for the
failing set); 40 checks ok. `--deep`: 52 checks ok, 27 min of wall at load 10 to 20, 553 CPU s.

**A note on `AchatesProof.Sealed`** (not a finding: its text and naming.md's ask for the definitions directly in a model namespace). Of
the six planted constants above, the product's scan names `Jdk.Math.plain` only: with its pinned count updated, `Jdk.Math.abs_i.helper`
and `Jdk.Math.Inner.x` (plain definitions below a model's name), a sealed model in a sixth class `Jdk.Short`, and a model of `Jdk.Math`
declared by the Integer module pass it. Check 2 here names each of them.

**Since M5-T1c's reviewer step (2026-10-09; `docs/reviews/M5-T1c.md`, "Reviewer step").** The emitter writes `Consts.lean` from the
document's constants (docs/naming.md, "Extracted constants") and `Funs` reads them as `_root_.«#constants».f_…`, under `Java.ofBool`,
`ofByte`, `ofShort`, `ofChar` for a narrow scalar. `tools/ObjNames.java` reads `Consts` with `Types` and `Funs` as the model, its
declarations the package's own (`-Dobjnames.consts=off`: the reading before). Check 7 (new): on review/M5-T1c's generated documents
(`tools/gen5c.py`, seed 1 and `edges`: every leaf type, 1 to 3 dimensions, N = 1024, rows of length 0, a nested holder, BMP and
supplementary letters and a combining mark in names), every `Java.<name>` the product writes is sealed (32; `ofBool`, `ofByte`,
`ofShort`, `ofChar` and the loads of every element type must be among them), every other global is a name of the runtime that is no
operation (14: types, `Option`, `Bool`) or a declaration of the package; power: without `Consts` in the model the 57 constant names the
documents read are undeclared. Measured alone: 39 CPU s, 34 s of wall at load 8 to 12; 44 checks ok.

## The M6-T2b reviewer step (2026-10-21)

M6-T2b adds 14 sealed models (`docs/naming.md`, "Unsigned boundaries and external rows (M6)"): four in `Jdk.Integer`, three in
`Jdk.Long`, and seven in a new module `lean/AchatesExec/Jdk/Kotlin.lean`, namespace `Jdk.Kotlin` (PLAN §5 lists `AchatesExec/Jdk/Kotlin.lean`
beside the M5 modules; decision "D2 sealed", item 2: every later operation is sealed). It extends `AchatesProof.Sealed` to 130 and three
more kernel probes, and adds `AchatesProof/Unsigned.lean`. The builder-trusted lane-T gate on `007a83e1c` stopped here: `tools/Library.lean`
admitted the five M5 classes only, so it named 42 constants of `Jdk.Kotlin` "not one of the five classes", printed no list, and every
check that reads the list failed (21 in all). `Kotlin.lean` keeps the rule the set checks (one `sealed def` per model, in `Jdk.Kotlin`,
declared by `AchatesExec.Jdk.Kotlin`; nothing else in the namespace), so the set is brought to the sixth namespace; nothing is judged
more loosely, and the 14 models join every check the 29 of M5 are under.

| what changed | how |
|---|---|
| `tools/Library.lean` | the namespaces are six: `Kotlin` joins the five classes (one namespace `Jdk.<Class>` and one module `AchatesExec.Jdk.<Class>` each, as before); the messages say "six namespaces". With it all 130 operations pass every check (holder form, `csimp` form and table, kernel: no reduction of the sealed ground application, reduction of `.real`'s, whnf stuck on the holder, the equation `_def`): 130 holders, 610 theorems |
| `run.sh` check 2 | the sealed `Jdk.<Class>.<f>` must be exactly the Lean models of naming.md's two tables, "JDK models (M5)" (29) and "Unsigned boundaries and external rows (M6)" (14), each read up to the next `###` (the old reading stopped at the first table's end); 43 in all. New plant, in the gate part: a copy of naming.md without the row of `kotlin.UShort.constructor-impl(S)S` is caught (13 M6 models). At least 130 sealed in all (116 before) |
| `tools/Compiled.lean`, `run.sh` check 3 | 14 wrappers `w_jdk_*`; in the IR 10 call `Jdk.<Class>.<f>.real` (33 JDK models in all, 23 before) and the four Kotlin constructors, whose `.real` is `.ok a`, inline to that body: `run.sh` admits those four only, and only when each wrapper's IR is exactly `ctor_0[JResult.ok] x_1; ret` (a planted `ctor_1[JResult.throw]` body is caught). 31 new `#guard`s through the compiled code, each value the pinned JVM's or the pinned kotlin-stdlib 2.4.20's (`tools/M6Rows.java`, not run by `run.sh`): zero divisors at both widths, `MIN` by `-1` unsigned, the exact `-1`/`0`/`1`, `Intrinsics.compare` signed against `uintCompare` unsigned on `MAX`/`MIN`, the high-bit carriers through the four identities. `w_loopUnsigned`: a `partial_fixpoint` loop binding all 14 in the emitter's form (each fallible call bound once with `←`, no divisor guard of its own, products by hash-sized constants, a variable divisor, `toByte`/`toShort` into the narrow constructors); its two guards are the JVM's `loop(0, 0L)` and `loop(3, -1L)`. With the whole runtime plain it still builds, as s19 does with the Jdk modules plain: the sealing of each M6 model is judged by check 2's kernel probe on it, not by this loop |
| `tools/Dump.lean`, `expected/axioms.txt` | 546 assumption lists (518 before): each of the 14 models and its `_def` rests on `[]` or `[propext]` (the four division and remainder models on `propext`, from the zero test), within M5's "`propext` and `Quot.sound` at most"; every old line is in the new dump unchanged, and the 285 statements are unchanged. `AchatesProof.Unsigned` is not imported: its statements are round 1's to read, and a pin follows an approval |
| `run.sh --deep` | the plain copy's IR comparison counts at least 49 JDK wrappers (35 before); two more constants planted under `Jdk`, eight in all: a plain `Jdk.Kotlin.plain`, and a sealed `Jdk.Kotlin.stray` declared by the Long module; each is named by `tools/Library.lean` (run from these lines in a scratch copy: all eight named; the plain copy's IR comparison: ok, 68 `w_jdk_` blocks) |

Measured alone from the root (`bash run.sh .`, as the gate gives it; the set is `cli`, not `cli loaded`) at load 14 to 15: **0 failed,
43.8 CPU s** (user 37.6 + system 6.2), 31.7 s of wall. The full `--deep` was not run at this step: its two changed parts were, as above.


**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). The golden loops ask for seven modules; check (a)'s plant now misses 8 goldens (the IR and seven modules), was 6; the plant's ecj copy takes Ir and Tv too (the judge wants all seven); `lakepkg` has naming.md's roots and its fixpoint check the six modules `main` builds. `build_pkg` (the library of four, also the deep's plain copy) and the ecj-against-javac loop (Ir and Tv follow the IR, which differs) are as before. Run alone on the branch: exit 0.

## C2-S1-r (2026-12-09): tokens by the road

Check 5 (a) orders milestone tokens by the road (`docs/fixture-format.md` 3.1), not by number, through `../C2-S1-r/tools/road.sh` (the tool's one list, held against the format's sentence; `../C2-S1-r/README.md`): a fixture is walked when its milestone is at or before the current one on the road, and a waiting entry's task is done when its milestone is before it on the road. A token off the road (of `STATUS.md`, a header or a waiting entry's task) is a failure. Under `M12` the walk checks the same 258 (fixture, compiler) pairs as before, by name; under `M10` the same 258, where the order by number skipped the fixture of `M12`. The judge of 5 (b) is `../M2-T6a/tools/M2Goldens.java`, which calls `achates.fixture.Milestone`.
