# Reviewer fixtures for M2-T1e (static calls, the closure and `UNKNOWN_EXTERNAL`, `frontend/lift`)

Filed by the reviewer on 2026-10-02 against branch `M2-T1e` (range `main...M2-T1e`: `Calls`, `Linking`, `Closure`, `Translator.call`,
`Refusal`, `Lifter.liftBlocks(…, closure)`, `Lifter.liftDocument`; `docs/ir-spec.md` L19 "Linking", 7.1, two rows of section 7).
Verdict in `docs/reviews/M2-T1e.md`.

**Property.** A static call is lifted so that its arguments are evaluated, and its callee run, exactly where the JVM runs the
`invokestatic`: after every effect or throw of an earlier instruction and before every one of a later instruction (section 5
rule 5, L19, L13, L3), with the arguments in the order of the parameters; and a method is modeled only when every call it
reaches, transitively, has a callee that is modeled and that the JVM would link (7.1, L19 "Linking"), so that no modeled run can
end in a linkage error or in a callee with no model. A method that is not modeled lists every reason of steps 1 to 4 (section 7).

**Run.** `tests/fixtures/review/M2-T1e/run.sh [--deep] [<repo root>]` (the gate runs it without `--deep`, `make deep` with it;
"In the gate and in the deep tier" below; about 25 s and 50 s). Needs `java`, `javac` (the pinned
JDK 21), Gradle (it builds `frontend/lift`, `frontend/structure` and `frontend/ir`), the pinned ASM and Jackson jars in a Gradle
dependency cache, `bin/achates` (`validate-ir`), the M2-T1a review's tools (`../M2-T1a/tools`: Relift2, Shapes, Spec2, Judge) and
the M2-T1d review's `Blocks`, which are compiled with this set's.

| Tool | What it is |
|---|---|
| `tools/Linked.java` | The driver (`-Dinputs=N`: the inputs of a method in the comparison with the JVM, 300 by default; M2-T13). `doc`: lifts a fixture with the closure (the run is every static method with code of every class of the file) through `Lifter.liftDocument` with `Structurer::structure`, and requires the bytes to equal `expected/<Name>.ir.json`, to equal the bytes of this review's second reading (Relift2's steps 1 to 3, then 7.1 with L19's linking read from the text: `M*` as the largest set of methods with no reason whose every call has its callee in the set and linked, `UNKNOWN_EXTERNAL` at each call not so satisfied), to be the same for the entries reversed and one repeated, to hold one record per method of the run set in id order, to be valid and canonical under Spec2, and to agree with the JVM under Spec2's interpreter; then it runs every entry on the JVM and fails if a modeled method throws a `LinkageError`. `print` writes the second reading's document. `itf` builds with ASM the cases no listing can express (an `InterfaceMethodref`, a class that is not public, a `native` callee) and judges the trusted verdict against L19 and against this JVM, case by case. |
| `../M2-T1d/tools/Blocks.java` | Updated by this review to read L19's statements: the block form of every method (lifted or refused) is compared with Relift2's under 7.1 and L19's linking, a call's arguments are bounded at depth 63 (L13), and the interpreter runs calls (3.3: arguments left to right, the callee in a state of its own, a `Z` result as 0 or 1, one fuel for the whole run). This made `review fixtures: M2-T1d` green again. |
| `../M2-T1a/tools/Shapes.java` | Extended with `.super` and `.implements` (docs/fixture-format.md section 7), which `Linking.asm` needs for an inherited static method. |
| `../M2-T1a/tools/Relift2.java` (round 2) | Two corrections of the second reading, to the text: `invoke` writes the form L19 names for a caller that is not translated (a `void` callee leaves no entry and the call is the statement alone; a result's entry is typed by its size, a `double` like a `long`), where it pushed a one-word entry for every result; and the stack-entry row of L15 is listed once for each block entered with an entry that is neither `I` nor `J` (section 7, V-RSN-2), where it stopped at the first such block. The trusted lifter was right on both. `Blocks.java` catches the list form. |
| `../M2-T1a/tools/Shapes.java` (round 2) | A `;` begins a comment only where it starts a token (docs/fixture-format.md section 7), so a descriptor like `Ljava/lang/Object;` can be written in a listing. |

**In the gate and in the deep tier** (M2-T13, 2026-10-02, as M2-R1 did for four sets: a set has 60 CPU-seconds in the gate,
decision "M2-S2" item 6; a check moves, none is dropped). The gate runs every check above on fewer inputs: 60 inputs for each
method in the comparison of section 4 with the JVM (`-Dinputs=60` to `Linked` and to `Blocks`; 300 and 400 otherwise), 100,000
steps of Spec2's interpreter before an input counts as diverging and is skipped (`-Dsteps`; 500,000 otherwise), the tools on a
C1-only JVM with the serial collector (as the gate runs the CLI; a third to a half less CPU on these short runs) and the tools
compiled on one. Every fixture (with and without the closure), every block form, the 17 linking cases built with ASM, the nine
expected documents under `validate-ir` and Spec2, and both plants run in the gate; no fixture, verdict or expected document
changed. `run.sh --deep` runs every check at its full size with the JVM's defaults. Measured alone from the root in the agent
container (a quota of two cores), CPU as user + system seconds of the set's processes, host load 4 to 8: before, 59.3 CPU s
(58.7 s of wall; the gate read 61.2 under its own load); the gate part now, 27.7 CPU s (24.0 s of wall); `--deep`, 55.3 CPU s
(49.4 s). Where the CPU went before: CallOrder's document run 7.6 CPU s, repeated in full by each of the two plants (23 of the
59; most of it the interpreter on the inputs `spin` cannot finish, each costing the whole step budget); the tools' compile 5.5;
the other eleven document runs 10; the eleven block forms 8; nine `validate-ir` starts 6. In the gate CallOrder's run is 1.6.

**Header.** Each `.asm` and `.java` file starts with the `// achates-fixture` marker and a `docs/fixture-format.md` header:
`source: promoted:review-M2-T1e`, `feature` equal to the file's stem, `compilers: assembler` or `javac`, `milestone: M2`, a verdict
per method part (`ACCEPT` with `evidence: diff+monitor`, or `REJECT` with its `reason`), and `bound`s for the methods whose callee
may run long (since M2-T2c, when `achates diff` applies them: `spin` and `divThenSpin` keep `#0` at 0 or above, since `spin` counts
p0 down to 0 and a negative p0 wraps through 2^32 steps; `Shape.asm`'s `emptyBlockThreads` counts p0 down too and is bounded). The set waits for M2-T2c, M2-T3b and M2-T3c (`STATUS.md`, "Waiting fixtures"); the fixture pipeline extracts a fixture
with its closure (plan/M2-tasks.md, M2-T2c), which is why the callers of other classes carry `ACCEPT`. The files under `tools/` and
`expected/` carry no marker. `expected/<Name>.ir.json` is the second reading's document, checked by hand against L19, L13, L3,
section 5 and 7.1 (the compact print of each body was read statement by statement); `expected/CallOrder.blocks.txt` is the trusted
block form, checked the same way.

| File | What it pins |
|---|---|
| `CallOrder.asm` | The order of effects around a call in shapes no compiler writes (question 1 of the request): `dup2` of a long result (`dup2Long`), `wide` slots around a call (`wideSlots`), a value held under the selector with a call in each arm (`switchArms`), a pending division under the arguments of a callee that may not end (`divThenSpin`: the check before the call, the division's value read after it), a pending entry stored by L3 after the call when its local is assigned (`storeAcross`), `swap` and `dup_x1` over a result, a result as a divisor (`resultDivisor`: the check after the call), a `Z` result in arithmetic (`boolArith`) and under `toBool` (`zChain`), `pop2` after an int call as L2's pop2 (`pop2TwoResults`: both temporaries kept), an argument pushed before an `iinc` of its local (`iincBetween`), long and int arguments (`mixed`), a call as the argument of a call (`callInCall`), arguments of depth 64 stored first, left to right (`deepArg`, `twoDeepArgs`; `shallowArg` at 63 is not), a result held across a branch through `s0` (`flushResult`). |
| `Closure.asm` | 7.1 across three classes, with and without the closure: a callee in another class gets a record and its caller is modeled (`callsH`); recursion beside such a call (`callsSelfAndH`); a chain through three classes (`chain3`); a cycle of two methods in another class (`goodCycle`: `even`/`odd`, `Z`); a caller refused through a chain (`callsF` → `f` → `g`, `FLOAT`; the reason names the direct callee); a cycle with a member that calls a refused method (`callsCycle`: the whole cycle leaves `M*`); a class on no class path (`callsAbsent`); a `void` callee (`callsVoid`: the caller is not translated, `UNKNOWN_EXTERNAL` alone). `expected/Closure.primary.ir.json`: the primary's methods without the closure, every caller of another class refused. |
| `Linking.asm` | L19 "Linking" on two packages: modeled calls to a private and a package-private method of the caller's class, to protected, package-private and public methods of another class of the package, and to a public method of a public class in another package; `UNKNOWN_EXTERNAL` for a private method of another class (the JVM: `IllegalAccessError`), an instance method named by `invokestatic` (`IncompatibleClassChangeError`), a static method the named class inherits (`inherited`: the JVM links it, L19 looks in `Sub` only), package-private, protected and private methods of a class in another package (`IllegalAccessError`), and a class on no class path (`NoClassDefFoundError`). `Linked doc` runs every one on the JVM and reports which refusals the JVM shares. |
| `Nestmate.java` | L19 on what `javac` 21 writes: a private static method of a nested class called from the outer class and the reverse (plain `invokestatic`, linked by the nest on the JVM: `UNKNOWN_EXTERNAL`, the sound direction), `Sub.base(x)` written as `invokestatic review/Sub.base` (`UNKNOWN_EXTERNAL`), beside modeled calls to a private method of the same class, a package-private method of the nested class and a package-private class of the package. |
| `IrreducibleCaller.asm` | **The finding.** A caller that the lifter does not translate (its callee has no model: a `()V` method of the class, `System.gc`, or `Math.abs` for comparison) whose control-flow graph is irreducible. Section 7 step 3 and L19 ("steps 1 to 3 still look at it, so a reason of its own is reported beside the callee's") list `IRREDUCIBLE_CFG` at offset 4 beside `UNKNOWN_EXTERNAL`; Relift2 does; `Lifter.liftDocument` lists `UNKNOWN_EXTERNAL` alone for the two `void` callees (`voidCallee`, `jdkVoidCallee`), because the structurer is not asked about a method without a body, and both for `intCallee`, which is translated. `deadAndVoid` (step 2 and step 4 together) agrees. The expected document is the spec's reading; the fixture fails against the branch. |

| `Shape.asm` (round 2) | The form that step 3 asks the structurer about for a caller that is not translated (L19 "What is refused", round 2), and what is taken from the answer, on one graph (the first block falls through to A and jumps to B; A and B are a cycle with two entries; B would be trivial without its call): `emptyBlockThreads` (B empty: threaded, the method is modeled), `iincKeepsBlock` and `intKeepsBlock` (translated: `IRREDUCIBLE_CFG` at 4), and the same `IRREDUCIBLE_CFG` at 4 beside `UNKNOWN_EXTERNAL` per call when B's statement is a call of any signature: `void` (`voidKeepsBlock`, `twoVoidCalls`), a `double` dropped by `pop2` (`doubleDropped`), held under `dup2` (`doubleHeld`) or passed on (`doubleArg`), a reference dropped by `pop` (`refDropped`), a `float` passed on (`floatToFloat`), a `char` result in arithmetic (`narrowResult`), `dup2_x2` of a `double` over two references (`dup2x2OverRefs`); `callBeforeCycle` (the call in block 0: `UNKNOWN_EXTERNAL` at 0 before `IRREDUCIBLE_CFG` at 7, V-RSN-2); `boolParamCaller` (L7's entry block first); `refAcrossBlocks` (a reference on the stack into two blocks: the stack-entry row once per block, the structurer not asked, no `IRREDUCIBLE_CFG` although the graph is irreducible); `reducibleVoid` (a plain loop with a `void` call: `UNKNOWN_EXTERNAL` alone). Passes. |
| `RefArgument.java` (round 2) | **The finding of round 2.** `javac` 21's `use(make(x))`: a static call whose reference result (a class of the file, `RefArgument$Thing`) is the argument of a static call with a parameter of another type (`Object` in `toObject`; a superclass of the file in `subToBase`). Steps 1 to 3 find nothing (no block is entered with a reference), so the record is `UNKNOWN_EXTERNAL` at each call; `plain` is modeled. `Lifter.liftDocument` and `liftBlocks` fail the whole run instead (`LiftFailure`: "the method does not verify: … ClassNotFoundException: review.RefArgument$Base not present"): the analysis of step 3 (`TypeAnalysis`, ASM's `SimpleVerifier`) loads classes through the tool's own class loader to compare reference types, which L15 never asks (kinds only). `exactType` (the same type on both sides) and `jdkToObject` (`Integer`, which the tool's JVM can load) pass. Fixed in round 3 (`TypeAnalysis` is `Analyzer` with `BasicVerifier`): passes. Round 3 added the `package review;` line the document already assumed and wrote the document again from the file (`Linked print`: the ids and the lines were the only difference). |
| `RefJoin.java` (round 2) | **The same finding at a join.** `use(c ? make(x) : makeOther(x))`: `javac` writes a join block entered with the reference, with a frame of the least common type. Section 7: the stack-entry row at the join (`UNSUPPORTED_INSN:invokestatic` at its offset) and `UNKNOWN_EXTERNAL` at each call; `plain` modeled. The analysis merges the two arms' types by loading their classes and fails the run for two classes of the file (`joinTwo`) and for a class of the file beside a JDK class (`joinJdk`); `joinSame` and `joinJdkOnly` pass. Fixed in round 3: passes (the `package review;` line and the lines of the document as for `RefArgument.java`). |
| `AbsentRef.asm` (round 3) | L12 after round 3 ("the analysis does not load a class, so the verdict on a method does not depend on which classes the tool itself has") on references the tool cannot have at all: a class on no class path (`nowhere/Gone`, `nowhere/A`, `nowhere/B`, `nowhere/Thing`: no listing declares them) and array types (`[I`, `[J`, `[[I`, from `review/Helper`, which is in the run and refused for its types), moved by the stack instructions step 1 admits and passed between static callees: to `Object` (`absentThrough`, `absentBoth`, `arrayThrough`), to an interface (`absentToInterface`: `Runnable`; `arrayToCloneable`), as its own class after `swap` (`swapAbsent`), `dup_x1` (`dupX1Absent`) and `dup_x2` over an int (`dupX2Absent`), `[[I` as `[Ljava/lang/Object;` (`arrayOfArrays`); at a join of two references of the absent class (`absentJoin`) and of `[I` with `[J` (`arrayJoin`: the stack-entry row at the join); held under a branch (`absentUnderBranch`: the row at both successors); dropped by `pop` in the kept block of a two-entry cycle (`absentInCycle`: `IRREDUCIBLE_CFG` at 4 beside `UNKNOWN_EXTERNAL`); `plain` and `Helper.inc` modeled. The pinned JVM verifies the class without loading any of them (assignability to `Object` and to an interface, equal names, the frame `Object` at the array join). The round-2 analysis (`SimpleVerifier`, compiled from `50c5858` and put ahead on the class path) fails the run at `absentBoth` ("ClassNotFoundException: nowhere.Thing not present"); the branch gives the document the text determines, byte for byte with the second reading's. |

**Also run for the review, not in `run.sh`:** the M2-T1d set and the M2-T1a documents through the updated `Blocks` (every method with
a call now compared with Relift2's block form and run with its callees: `Calls2`, `Divs`, `Pop2AfterIntCall`, the eight `m2-`
examples; 1,500 + 500 random programs); `Linked itf` on 17 cases (all as L19 says, none modeled that the JVM refuses to link). Round 2: the M2-T1a, M2-T1d and M2-T2a sets after the
edits of `Relift2` and `Shapes` (all green: the corrections change no document of theirs); scratch probes of the type analysis (a reference
result passed to a parameter of its own type, of `Object`, of a superclass; joins of two classes of the file, of one with a JDK class, of two
JDK classes, of the same class twice), which the two `Ref*.java` fixtures pin.

**M4-T2a reviewer step (2026-10-07).** The trusted documents are M4's. Pins derived again from the text and then compared with the product:
`AbsentRef` (L19 from M4 takes array results: `Helper.ints`, `longs`, `grid` are in M*, so only the `Object`, `Cloneable` and `Object[]`
callees are `UNKNOWN_EXTERNAL`; `arrayJoin` keeps the stack-entry row at its join), `Closure` (`callsVoid` modeled: a `()V` callee),
`IrreducibleCaller` (`voidCallee` is `IRREDUCIBLE_CFG` alone, `deadAndVoid` the dead `iconst_0` alone), `Shape` (the `nothing`, `r` and `c`
callers keep `IRREDUCIBLE_CFG` at the same offsets and lose `UNKNOWN_EXTERNAL`; `reducibleVoid` is modeled, with the bound of
`emptyBlockThreads`), `Linking` (`Other#inst` is an instance method of an object class: lifted, with `Other`'s record), `RefArgument` and
`RefJoin` (the nested classes are object classes: `make`, `makeSub`, `useThing`, `useBase` and the callers of them are lifted, the class
set is rules 1, 2 and 4, a join of two `Thing`s is a `Thing`, L30, so `joinSame` is lifted and the checker's `AMBIGUOUS_PATH`).
Headers: `RefArgument#subToBase` lists `UNSUPPORTED_TYPE` for `Sub` (an open class: its `super` is `Base`) and for the flow of the `Sub`
into `useBase`'s `Base` parameter (docs/ownership.md 5.1 rule 2, "Class flow"; section 7 names the place's descriptor), which the checker
does not report: **finding F1 of the M4-T2a reviewer step**, red in `achates evidence` and in review/M3-T3c until it is fixed. `Linked`
reads the M4 scope (M2-T1a/tools/M4Scope): `m3Ids` takes the classes and also scopes the records of M4 by the trusted content and rows,
`compareScoped` lets an `UNKNOWN_EXTERNAL` of a scoped callee be undecided in a record both refuse and lets the trusted document hold the
instance callees that L33 and L34 add (each a record of M4), the run set leaves out the platform (`PLATFORM`, M2-T6a's stdlib classes),
`m4Callees` checks those extra records by name, and `linkage` passes `null` for a reference parameter and leaves an instance entry to the
M4 readers.

**M5-T1d dry run (reviewer, 2026-10-10).** `Linked.m3Ids` starts from review/M2-T1a's `M5Scope.ids`: the records of M5 (a `static`
place, a `CLINIT_SIDE_EFFECT` row, a read L38 links) are outside this reading as M3's and M4's are, and compared by `compareScoped`'s rule
for them (the second reading's other reasons must be the trusted record's).

**M4-T2a round 1 (2026-10-07).** F7 of that review moved L29 to the pinned library's `Intrinsics` alone ("The library"): `Linked.l29`
now takes the three functions as L29's only when `kotlin/jvm/internal/Intrinsics` is not an analysed class of the class map (absent from it,
or in `PLATFORM`); a class of the user's of that name declares ordinary callees, which the run set holds. M2-T6a's judge was red on the
F7 golden of `review/M3-T1c/Refusals.asm` without it (two failures: the run set without the listing's three `Intrinsics` records, and
the six records that call them), a set that neither step-4 gate reached; with it M2-T6a, M2-T1e, M2-T1d, M2-T2a and M2-T2b are all ok.

**M5-T2c reviewer step (2026-10-09).** tools/Linked.java: `runSet` takes a `java/` owner as the image's (2.6, P2: a class file of that name on the class path supplies nothing), and `second` applies E2 (`Blocks.satisfied`). IrreducibleCaller.asm: from M5 intCallee's `Math.abs` links, so the part `intCallee` is `milestone: M5`, `reason: IRREDUCIBLE_CFG`, and `expected/IrreducibleCaller.ir.json` loses that one UNKNOWN_EXTERNAL (it equals the product's golden).

**M5-T2c step 4d (2026-10-10, the activation's gate).** The M2-T6a judge, over the activated `review/M5-T2c/JdkRefusedCallers.java`, gave
`floatFill` (a FLOAT caller of `Arrays.fill([II)V`) an `UNKNOWN_EXTERNAL` the text does not: E2 items 1 and 2 link the fill, and L19
judges a refused caller's calls "by (a) to (c) alone". `Blocks.e2` read E2 for the scalar rows only and left the array rows' callers
to M3's readers, but the scoped comparison still asked for the `UNKNOWN_EXTERNAL` it wrote. Now `Blocks.e2` links the eight admitted
array rows that have no narrow parameter (`fill` of `[I` and `[J`, the six `copyOf`) in any caller, and the four narrow fills in a
caller that the scan refuses by a row this reading gives as the text does (`Blocks.SCAN_CODES`: FLOAT, MONITOR, EXCEPTION_HANDLER,
INVOKEDYNAMIC). An `arraycopy` never links here, so it is `UNKNOWN_EXTERNAL` in such a caller, which E2 item 3 requires. An `arraycopy` or a narrow fill in any other caller needs
M3's analysis types or 3.2.3 on M3's block form: `Blocks.undecided`, and `Linked.compareScoped` leaves that `UNKNOWN_EXTERNAL` out on
both sides, as it does one of a callee of M3 or M4. New: `compareScoped` refuses a trusted record of M3 that has an
`UNKNOWN_EXTERNAL` at a call the second reading links by E2 (`Linked.E2_LINKED`); before, a record of M3 was read one way only.
`E2Rows.asm` (no fixture marker; expected/ is the trusted document, checked by hand against 7.2, L19 and 7.1) holds the thirteen
admitted array rows in FLOAT and MONITOR callers, a fill in a caller refused by 7.1 alone, and three undecided links. Check 5 plants
five errors in copies of its document (`Linked scoped`), and the second reading refuses each one.
