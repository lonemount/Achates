# Reviewer fixtures for M3-T1a (`docs/ir-spec.md`: arrays, narrow types, null tests and `void`)

Filed by the reviewer on 2026-10-03 (rounds 1 and 2) against branch `M3-T1a` (the spec of M3-T1a with `frontend/ir` of M3-T1b). Verdict in
`docs/reviews/M3-T1a.md`.

**Property.** For every method that a lifter and a structurer following sections 6, 7 and 13 give a body, the outcome of the IR
under section 4 (the value, the exception class, the reachable heap with which arrays are one object) is the JVMS outcome of
the bytecode for every argument tuple (narrow arguments of their types; any array parameter `null`, any two one object);
the document is valid under sections 10, 10a and 10b and canonical under section 9; the same class file gives the same bytes
whoever implements the text; every valid document of M1 and M2 stays valid with its meaning; a method outside the subset
gets the reasons of section 7 and no body, and a class that HotSpot verifies is never a failure of the tool for its types.

**Run.** `tests/fixtures/review/M3-T1a/run.sh [--deep] [<repo root>]` (the gate runs it without `--deep`, `make deep` with
it). Needs `java`, `javac` (the pinned JDK 21), the pinned ASM jars (a Gradle dependency cache or the CLI's install) and
`bin/achates` (its install gives the `lift`, `ir` and `fixture` jars, ECJ and the Kotlin stdlib). The lifter of M3 (M3-T1c)
does not exist yet, so the judge is the text read four times, none of them by this reviewer's own lifter:

| Tool | What it is |
|---|---|
| `docs/notes/ir-spec-check-m3/src` | The author's scratch kit: `BlockLifter` + `Structurer` (the author's reading of sections 6, 7 and 13), `Lift2` (a second lifter, written by a session that read only the text), `Validator` (10, 10a, 10b, from the text alone), `Interp` + `Harness` (section 4 with a heap, against the JVM on edge, `null` and aliased inputs). `run.sh` compiles it against the CLI's install. |
| `tools/Probe.java` | The driver, compiled into the kit's package: for each file it runs both lifters (the bytes must agree), the kit's validator, and the harness; it writes the documents that `expected/` pins. |
| `tools/Bounds.java`, `tools/bounded-kit.sh` | C2-T1zs: the bounds of the headers in the JVM comparison (below). `review/M3-T1c` and `review/M6-flake8` compile both. |
| `achates validate-ir` | The product's validator (M3-T1b) on every expected document, and on the planted errors. |

What `run.sh` checks: (1) every `.java` here (javac and ECJ), every `.asm` (the product's assembler) and, with `--deep` or
`KOTLIN_LIB`, the `.kt` (kotlinc) lifts under the author's lifter to `expected/<compiler>/<Name>.ir.json` byte for byte,
lifts to the same bytes under `Lift2`, is valid under the kit's rules, and agrees with the JVM under the interpreter of
section 4; (2) every expected document is accepted by `achates validate-ir`; (3) planted errors (a dropped `check.nonnull`,
`check.index`, `check.newsize`, a store of the wrong type, a `null` of type `I`) are refused by `achates validate-ir`, and an
inverted null test is not what the lifters write; (4, C2-T1zs) a copy of `Multi` without the bound of `cube` fails before any
method of it runs on the JVM, and the kit compiled without the changed line fails a file that has lifted methods.

**The JVM comparison stays inside each method's bound (C2-T1zs, 2026-11-30; the person, 2026-11-21: "make sure all the
generated test cases are closer to real life code and don't go too extreme which wastes resources"; decision "C2-T1zb").**
Until then the driver did not read a header's `// bound:` lines, and the kit's harness drew every `int` and `long` from the
whole range of its type. In the release run's deep tier (C2-T1l) `Multi.cube(256, 1363239288, -2147483648)` did not end on
the JVM within the harness's 10 s: HotSpot allocates the outer dimensions, about 5 GB there, before it meets the negative
count, where the model throws at once and the header says `a in -2..4, b in -2..4, c in -2..4`. Now:

- `tools/Bounds.java` reads each fixture's header with the product's parser (`achates.fixture.HeaderParser`, the build
  check of section 9.2 of `docs/fixture-format.md`) and keeps each method's ranges by parameter. The kit is not the
  reviewer's to edit, so `tools/bounded-kit.sh` compiles a copy of the kit's `Harness.java` with one line changed: the
  inputs that `compare` has drawn for a method pass through `Bounds.within`.
- A drawn value outside its parameter's range is replaced by one inside it: first the range's two ends and the values next
  to them, then the drawn value folded into the range. Both ends occur at least once whatever was drawn (the range's
  cheapest boundary shapes). An array outside a `len(...)` range is replaced by another array drawn for that parameter
  (`null` stays). `Bounds.within` checks its own result: every argument inside its range, both ends drawn.
- Nothing else changes: the number of inputs and their order, every value of a parameter without a range, the arrays and
  their aliasing, the generator's stream (a method without a bound gets the inputs it got before), the comparison, the
  10 s limit, every expected document and every other check. The driver's line gains `bounded=<values replaced>`.
- A lifted method whose `int`, `long`, `short` or `char` parameter sizes an array allocation (a count reads it, directly,
  through a local, or through a call's argument; a quotient only through its dividend) must state a bound: a method of an
  `ACCEPT` part without one fails its file, and none of the file's methods runs on the JVM. Where the format has no place
  for a bound (a `REJECT` part that the kit lifts all the same, as `Nulls.retNull`; a program without a header; a random
  program of `review/M3-T1c`) the parameter is drawn in -3..40, the counts' range of this set's headers (0..40 for a `char`).
- No header of this set changed: every `ACCEPT` method whose parameter sizes an allocation already stated its bound.
  An `elem(...)` bound, or a bound on a file's implicit entry, is a failure of the file: the driver applies neither, and no
  file here has one. (A file part's bound that the method parts inherit is read: the parser hands it to each part.)

**The fixtures** (`// achates-fixture`; they wait for M3-T1c and the rest of the M3 pipeline, `STATUS.md` "Waiting
fixtures", and are then judged by the product like any fixture):

| File | Compilers | What it presses |
|---|---|---|
| `MergeFrame.java` | javac, ecj | **The finding of round 1 (L12), closed in round 2.** `Object[] o = c ? a : b` on `int[][]` and `long[][]` (also as a local assigned in two arms, with `int[][][]`, and as `Cloneable[]`): javac and ECJ write the join's type as `[Ljava/lang/Object;` or `[Ljava/lang/Cloneable;`; L12 as first written merged the two array types to the class `java/lang/Object` and called the frame a disagreement, a failure of the tool on a class HotSpot verifies, where section 7 says "none is a failure". Since round 2 the merge is `[Ljava/lang/Object;` (JVMS 4.10.1.2) and the frame agrees: the expected documents are the refusal the text's own `merge` example gets (the stack-entry row at the join and the `aload` row). ECJ's class is rejected by HotSpot (`java/io/Serializable` on the stack, an array in the variable); the type rows are asked before the verifier, so the ECJ documents are the same refusals. |
| `MergeLift.java` | javac, ecj | **Round 2: what the merge must not refuse.** A join of two different arrays of arrays that is never read (`unread`: javac keeps the two stores, `o:[[I` and `o_1:[[J`; ECJ drops them), a `null` arm beside one array type held as `Object[]`, and joins of one array type held as `Object[]`, `Object`, `Cloneable[]`, `Serializable[]`, through a conditional, a row of a three-dimensional array and a loop: the analysis keeps `[[I` under those frames and the methods are lifted. |
| `MergeLocals.java` | javac, ecj | **Round 2: the type rows on classes HotSpot verifies under both compilers.** Two different arrays of arrays meet in a slot through a loop header, a three-arm `switch`, or on the stack and then in an `Object` variable: the `aload` of the merged slot is refused (`[Ljava/lang/Object;` is another reference) and nothing fails. |
| `MergeRefuse.java` | javac, ecj | **Round 2: the stack joins into array-typed variables.** Three dimensions as `Object[][]` (`[[Ljava/lang/Object;` in the analysis and in javac's frame), `int[][][]` against `int[][]`, a `Serializable[]` variable, three arms, a `null` arm beside the merge (flushed to no variable), `o[0]` read and written, a row of a `long[][][]`, the merge copied to a second slot, a `String[]` beside an `int[][]` (step 1 refuses the parameter and the type rows are not asked). javac: verified by HotSpot, refused at the `astore` and the `aload`. ECJ 3.46.100: the same refusals on a class HotSpot rejects (L12: a type row is asked before the verifier). |
| `MergeStack.asm` | assembler | **Round 2: the merge consumed by the join block's first instruction**, which the stack-entry row names: `arraylength`, `pop` (dropping the merge is still a block entered with it), `iconst_0` (a row of the merge), `aastore` (the merge as the value stored into a `[[[I`), and `iload`, `pop`, `arraylength` for a loop header entered with `[[I` whose back edge brings `[[J` (one reason per block); `[[I`, `[[J` and `null` in one slot (the `astore` of the null and the `aload` refused). Not refused: two `null`s joining on the stack (`arraylength` of the null entry throws), and one array type through the same joins (`s0:[[I`). |
| `Nulls.java` | javac, ecj | L22 with L15: a `null` at a join with one array type and with none, through a loop, a `switch`, a parameter, a reused slot, a slot declared `Object` that holds only `null` or an `int[]`; arrays that reach `arraylength`, `iaload` and `iastore` through the stack of a join. |
| `Narrow.java` | javac, ecj | L7, L28, section 1: narrow parameters assigned (the copy, named `b_1`), narrow returns with and without a cast, the typed reads and writes of `[B`, `[C`, `[S`, `[Z`, `(char) (byte) x`. |
| `Guards.java` | javac, ecj | V-NN-1 and V-IDX-1 through the structurer: a store whose value or index comes through a join, a `switch` on an element, `long` and `char` indices, an element access 36 `if`s deep (outlined), a loop that assigns `null` to the array it tests. |
| `Order.java` | javac, ecj | Section 5, rules 1 and 8: the order of the four exception classes (a division in an index or a stored value, every count of `multianewarray` before any allocation, nested reads, `alen` as a divisor). |
| `Fresh.java` | javac, ecj | L3 against L23 to L25: `a.length + (a = b).length`, `(a = b)[i]`, `a[i] = (a = b)[j]`, a read after a store, aliased parameters, `a[i] = i = 3`, `a[i++] = i`, chained stores, dropped allocations. |
| `Calls.java` | javac, ecj | L19 and 7.1: callees with an array, a narrow type or `void` are lifted and have no model for a call; a `Z` parameter is `UNSUPPORTED_INSN:invokestatic`. |
| `Refusals.java` | javac, ecj | Section 7: the spelling of `FLOAT`, `NULL_ELEMENTS`, `UNSUPPORTED_TYPE` for arrays, `if_acmpne`, `checkcast`, an `aastore` of the wrong type; and what L12 lets through (`Object`/`Object[]` variables that hold one array type). |
| `Multi.java` | javac, ecj | L23, L26: three dimensions allocated, read and written through rows in locals; `new long[n][]` refused. |
| `NullShapes.asm` | assembler | L22 with L15 in the shapes javac never writes: a null through `swap`, `dup`, a null consumed twice, `ifnull` and `arraylength` of a null entry, a null flushed at a branch (with and without a variable; under an entry that reads the stack variable), through a loop header and a `tableswitch`. |
| `Stores.asm` | assembler | Section 1 and L7 with unnarrowed ints: stores into `[Z`, `[B`, `[C`, `[S`; `ireturn` in methods of type `B`, `S`, `C`, `Z`; `istore` and `iinc` into a narrow parameter's slot; `alen` kept fresh; dropped lengths, reads and allocations; `multianewarray` with one count and three; the refusals of fewer counts, float and class leaves. |
| `Stacks.asm` | assembler | L2, L13, L24: `dup2_x1`, `dup2_x2` forms 3 and 4, `dup_x1` and `swap` on references; a 64-deep value returned by a `byte` method (stored before `toByte`); an `aastore` of a `[I` into a `[[J` and an `aaload` of a null refused. |
| `Intrinsics.kt` | kotlinc | L29 and kotlinc's array code: `checkNotNullParameter`, `a!!`, `?.`, `?:`, `when (a) { null -> }`, `let`, `for (x in a)`, `indices`, `IntArray(n) { }`, `intArrayOf`; refusals of boxed arrays, extension calls, a private callee with an array, `Array(n) { IntArray(n) }`, an unsigned array. |

**Helper programs** (`programs/`, no marker: their ownership verdict is M3-T3a's, the hand-assembled Kotlin calls
have no stdlib under the product's differential run, and `DeadJoin`'s verdict differs between the compilers): `Alias.java`
(rows stored into rows, aliased through locals, returned, `Object[]` views of an `int[][]`), `Intrinsics.asm` (L29's three
shapes exactly, a null entry as the argument, the two-argument `checkNotNull`, an `ldc` in another block, an `ldc` before a
`nop`), `Aastore.asm` (a null row stored), `DeadJoin.java` (round 2: `Object[] o = c ? a : b` never read; javac writes the
join and the method is refused at the `astore`, ECJ writes `ifeq` to the next instruction and no join, and the method is
lifted). They are judged by `run.sh` the same way as the fixtures.

**What was tried that did not break the text** (details in `docs/reviews/M3-T1a.md`): everything above gives the same
bytes under the two lifters, is valid under the kit's validator and the product's, and agrees with the JVM with `null` and
aliased arguments (round 1: everything but `MergeFrame`, the finding; round 2: `MergeFrame` too, and the four `Merge*`
files and `DeadJoin`); 150 random ECJ programs over arrays (`Lift2Run gen`, 900 methods) give the same bytes under the two
lifters. Round 2 also tried the same joins in Kotlin (`if (c) a else b` into an `Array<out Any>`, a `when`, a loop, three
dimensions): kotlinc 2.4.20 inserts a `checkcast` at every such join, so step 1 refuses them and the merge is never reached;
no Kotlin fixture is filed for it.

**In the gate and in the deep tier.** The gate runs `run.sh` with 40 inputs per method in the JVM comparison, on a C1-only
JVM, and without the Kotlin fixture; `--deep` runs 200 inputs on the JVM's defaults and the Kotlin fixture (kotlinc from
the CLI's install). The set is not timed: nothing in it judges wall-clock time.

**M4-T2a reviewer step (2026-10-07).** Headers derived again from the M4 text: `Calls#caller1` to `caller4` and `caller6` are ACCEPT (M4's L19
links the array, narrow and void callees, the `(byte) x` and `x > 0` arguments in range by 3.2.3; `caller2` takes `mk`'s bound);
`Intrinsics#callPriv` is ACCEPT (a private callee of the caller's own class, linked, L19 (c)); `Refusals#ident` is `IDENTITY` (L37, a type row:
two arrays, no `null`), with the witness `RefusalsDriver#run` (one array passed twice, or a copy: `shared-vs-copied`, pending until
M4-T6), and `Refusals#cast` is `UNSUPPORTED_TYPE:Ljava/lang/Object;` alone (L36's `checkcast` is a type row, not asked after step 1). Each
`.java` and `.kt` file keeps its line count (the goldens pin source lines).

**M6-T1e reviewer step (2026-10-20).** By docs/ownership.md section 4 as M6-T1a's text gives it (a maybe-null local is refined at a null test and at a check.nonnull), nine parts move to ACCEPT: `Guards.whileNull`, `MergeLift.nullOne`, `Nulls.joinOne`, `loopNull`, `mixedSlot`, `nullIndex`, `Refusals.objFromNull`, `NullShapes.loopMerge`, `switchTyped`; one header line for one (bounds where a loop or an allocation needs one), so no code line and no pin moves. The documents this set compares do not change.

**M6-T1c owner update (2026-10-21).** No pin moves. This set's documents are the M3 kit's reading (its two lifters, its validator and interpreter, the product's validator); `expected/kotlinc/Intrinsics.ir.json` already differs from the product golden (13 lines, `callPriv`), and the kit has neither 6a's flags nor L29's M6 row. The M6 reading of this set's files is the product golden's (`size`, `maybe`, `firstOrNull`, `whenNull`, `letSize`: `nullable`) and `frontend/structure`'s `ReviewedM3DocumentsTest`, which amends these pins explicitly (those five parameters, and `programs/Intrinsics.asm`'s `ktTwoArg` lifted as `check.nonnull` by N7). With `KOTLIN_LIB` the set is green as before (`kotlinc: Intrinsics.ir.json is expected/kotlinc/Intrinsics.ir.json byte for byte`).
