# Reviewer fixtures for M2-T6a

M2-T6a (triage) committed the goldens of the M2 fixtures under every wired compiler: `tests/fixtures/expected/{ir,lean}/
{javac,ecj,kotlinc,assembler}/**`, 528 IR documents (javac 200, ecj 158, kotlinc 134, assembler 36) and 2640 Lean modules,
2454 new files (commit `d96a69e`; no golden of an M1 fixture changed). The review is `docs/reviews/M2-T6a.md`.

**Property.** Every golden is exactly what the documents give for that compiler's class files of its fixture. The IR is the
document `docs/ir-spec.md` sections 2 to 7 (the block form, the structurer, 7.1's closure and `M*`), 9 and 10 prescribe for
the judged methods of the fixture's header (`docs/fixture-format.md` sections 4 and 8) and their closure, canonical and valid,
with the header's verdict for each judged method (a body for `ACCEPT`; for `REJECT` the codes and details of `reason:` as
section 3.2 compares them), and its outcome under section 4 is the JVM's on those class files. The Lean is the text
`docs/naming.md` ("Generated code", "Names", "The shape of a method", "Control flow (M2)", "The entry and the registry")
prescribes for that document, byte for byte.

| File | Role |
|---|---|
| `run.sh` | The driver the gate runs (no header: drivers carry none). Five checks, about 13 CPU s alone on the gate's C1 JVMs: (1, 2) every golden that exists under the judge below, (3) nine planted errors in copies of goldens are each reported, (4) `EmitShapes.java` judged live under `javac` and `ecj`, (5) the gate's rule on a golden that does not exist, both ways (below). `run.sh --deep` (`make deep`) adds section 4 of the IR spec against the JVM on every golden (300 inputs a method, the headers' bounds, Spec2's interpreter): 506,956 runs, about 160 CPU s. |
| `tools/M2Goldens.java` | The judge. For a fixture and a compiler it reads the class files of `achates fixtures build` (`build/fixtures/<compiler>/<fixture>/`, the output `achates fixtures golden` lifts), takes the judged methods from the header itself (selectors, the implicit entry, the exclusions of section 4; the primary class of section 8; for `kotlinc` the pinned `kotlin-stdlib` is on the class path, section 5, so 7.1 reaches it), computes the run set of 7.1 and the second reading of the M2-T1e review (`Linked.second`: Relift2's steps 1 to 3, then 7.1 with L19's linking, from the text), and requires the golden to equal it byte for byte; then Spec2's validator and canonical writer, the records against the run set, the verdicts of the header, and (`-Djvm=all`) `Spec2.compare` against the JVM. For the Lean it requires the five modules to equal `Reemit2`'s text. `-Dexpected.ir`, `-Dexpected.lean` point it at another root (the live check). **A golden that does not exist** follows the gate's rule (scripts/gate.sh's golden step, `achates fixtures golden`, `docs/fixture-format.md` 3.1; since 2026-10-03, when the 29 goldens of the 13 waiting `review/M3-T1a` fixtures failed this set under M3): for a fixture whose milestone (its first part's `milestone` field) is the current one (the first `M<n>` after `**Milestone:**` in `STATUS.md`; `-Dmilestone` overrides) or later, it is printed as `missing ... (listed, not failed ...)` and counted in the summary's `missing`, since a milestone's own goldens come while it runs (M3's are M3-T15a's); for a fixture of an earlier milestone it is a `FAIL`. The IR document and the Lean package are each one unit: the IR is judged even when the package does not exist; a package that exists with a module missing is judged and fails. Check 5 pins the rule on `EmitShapes.java` (M2) against an empty golden tree under `-Dmilestone=M2`, `M1` (listed, exit 0) and `M3` (failed), and with the IR goldens present and no Lean package (the IR judged; the package listed under M2, failed under M3). |
| `tools/Reemit2.java` | The second emitter, written from `docs/naming.md` and the M1-S1 reviewer's `Reemit` (names, expressions, the Funs head, Main): liveness over the structured IR, the functions of loops, outlined blocks and join points (local `jpN`, or `joinN` functions of a cycle), exit tuples and tags, the strongly connected components of the call graph as `mutual` blocks with `partial_fixpoint`, Bridge with the `Unit` parameter. It never calls the product's emitter. The readings it had to fix where the text of `docs/naming.md` leaves the bytes open are listed in the review (`docs/reviews/M2-T6a.md`, "What the text does not say"). |
| `EmitShapes.java` | Fixture (`compilers: javac, ecj`, `milestone: M2`, `ACCEPT`, `diff+monitor`, method parts with bounds): shapes of "Control flow (M2)" that the 528 goldens do not reach. A recursive method whose parameter is spelled like the first component of its own Lean name (`review` → `review_`, "Names that Lean reads in its own way"); a `boolean` method with a `return` inside a loop; a division before a loop and one inside it (the numbering of the temporaries); a loop whose body ends in an `if` with both arms completing (the repeat written in both arms); a method without parameters that has a loop (`Unit`), called from a loop, once as a dropped call; a `boolean` parameter's copy as a loop parameter; a `switch` in a loop with `continue`, `return` and `break` arms; a join point of a recursive method that reads nothing (`(_ : _root_.Unit)`, `join1 ()`); a `long` dummy (`0#64`); a return from the inner of two loops. Its goldens came with M3-S1 (2026-10-03) and are judged by check 1 like every other; check 4 judges the tool's live output for it as well, and the gate's `diff` runs it. |

The tools of earlier reviews it compiles with: `../M2-T1a/tools` (Relift2, Spec2, Shapes, Judge, Deep), `../M2-T1d/tools` (Blocks,
Gen), `../M2-T1e/tools/Linked.java`, `../M1-S1/tools/Reemit.java`. `Spec2.compare` gained `Spec2.extraClassPath` (the
kotlin-stdlib jar for the JVM of a `kotlinc` fixture whose closure reaches it: `kotlin/tricky/KtStep.kt`); nothing else of the
earlier sets changed.

```
tests/fixtures/review/M2-T6a/run.sh [--deep] [<repo root>]
```

**Since M4-T4b's reviewer step (2026-10-06).** Reemit2 learns the object forms through review/M1-S1's `Reemit` (`types`, `withFormats`,
the names of M4, a record of M4 outside this reader as a body of M3 is; see that README): check 2 judges the goldens of M4 so from M4-T2a's
activation (block by block, `Types` whole). Check 6 (new) runs it now, before any golden holds an object, with review/M1-S1's
`tools/m4/ObjectsBlocks.java` against the product emitter on 141 documents of M4 (the spec's six M4 examples, review/M4-T4a's 17, the
M4-T2b probes): all the same, 12 records of M2 written, 104 formats. The set 21.8 CPU s alone at load 8 to 11.

**M4-T2a reviewer step (2026-10-07).** The judge reads the M4 scope through Linked (M2-T1e, M2-T1a/tools/M4Scope): the records of M4 are
the M4 readers' (`m3Ids` with the classes), the classes it reads from the pinned standard library are the platform (7.1: no callee of the
run, `Linked.PLATFORM`; `KtStep`'s `ProgressionUtilKt` and `Intrinsics`'s `UByteArray` callees left R from M4), and a golden may hold the
instance callees of L33 and L34 beyond this reading's static run set (`Linked.m4Callees`). On the branch: 992 goldens judged, 0 failures.

**M4-T2a round 1 (2026-10-07).** F7 of that review moved L29 to the pinned library's `Intrinsics` alone ("The library"): `Linked.l29`
now takes the three functions as L29's only when `kotlin/jvm/internal/Intrinsics` is not an analysed class of the class map (absent from it,
or in `PLATFORM`); a class of the user's of that name declares ordinary callees, which the run set holds. M2-T6a's judge was red on the
F7 golden of `review/M3-T1c/Refusals.asm` without it (two failures: the run set without the listing's three `Intrinsics` records, and
the six records that call them), a set that neither step-4 gate reached; with it M2-T6a, M2-T1e, M2-T1d, M2-T2a and M2-T2b are all ok.

**M4-T2a step-5 fourth attempt, A11 to A13 (2026-10-08).** The activation's goldens (1,409) showed three readings of mine that were not
the text, all in this set's readers; the goldens are what the text says. A11: L37 refuses an `invokestatic` of
`System.identityHashCode` with `IDENTITY` at the call and no `UNKNOWN_EXTERNAL` (section 7, the two exceptions); Relift2 (M2) gives the
call `UNKNOWN_EXTERNAL:<callee id>`. `M4Scope.m4Key` reads that reason as M4's `IDENTITY` at the same offset, which the trusted record
must hold, and a trusted record with the `UNKNOWN_EXTERNAL` beside it fails (`M4Scope.forbiddenKey`); the reason is translated, not left
out. A12: 7.1 records an instance callee of L33 and L34 whether or not its caller is refused (a record's `equals`, refused by L39 as a
method with the same code: `INVOKEDYNAMIC` and `UNSUPPORTED_TYPE:Ljava/lang/Object;`, no row of M4); `compareScoped` took every extra
record for one with M4's content, and now takes a refused extra record as M4's by its id (`M4Scope.instanceCallee`: an instance method
or a constructor with code of a class of the run); a lifted one must still be in the scope by its content, and the run-set check
(`Linked.m4Callees`) is unchanged. A13: docs/naming.md "Recursion and the order of definitions" walks the body of a local join point
"after everything that follows its definition in the same block, the last defined first", and meets a join function "where it is jumped
to"; Reemit2 walked a local join's body at its definition and met a join function at its definition point. `KtWhenManyRanges.bucket40`:
jp32's body names outline1, the code after it outline0, so outline0 is written first. `calleeOrder` now walks the text's way (the
definition-point markers are gone). With the old join-function reading and the new local-join one, the 1,409 goldens are equal too:
no golden tells the two join-function readings apart; this is the text's (and review/M3-T4a's Reemit3's). Check 3 has four plants more,
each on an activation golden and a note before it: `IDENTITY` written as `UNKNOWN_EXTERNAL` (OwnIdentityHashCode, javac), an
`UNKNOWN_EXTERNAL` beside `IDENTITY` (ecj), `Pair#equals` renamed to a method that does not exist (OwnRecordEquals, javac; its untouched
ecj golden must pass), outline0 moved after outline1 (KtWhenManyRanges, kotlinc: the old Reemit2's bytes). The report of check 1 prints
the `FAIL` lines first (the `missing` lines had buried them). On the scratch activation: 1,409 judged, 34 missing (waiting), 0 failures;
the old readers: the ten failures of the stop note.

**M5-T1d dry run (reviewer, 2026-10-10).** On the scratch activation check 1 failed 21 times: the second reading took records of M5 for
M2's (`unknown kind static` from Spec2's writer on a lifted record with an extracted read; `CLINIT_SIDE_EFFECT`, which is not one of M2's
eight codes). review/M2-T1a's `M5Scope` puts them outside the M2 readings; Spec2 still knows eight codes, since no M2 record has another.
Check 7 (tools/l38/Reads6a.java, compiled with review/M1-S1's Statics5) reads what the scope leaves out from the text: at every
`getstatic` of every golden of these fixtures, every compiler, the rows are L38's outcome; `CLINIT_SIDE_EFFECT` stands only at a
`getstatic`; `constants` is exactly 2.7's (the keys the lifted records' static places name, sorted by the UTF-8 bytes of the triple, each
the extraction's record). On the activation: 1,566 goldens, 370 reads (1 unlinked, 95 refused by a stage, 274 extracted), 45 documents
with 95 records, all equal. Seven plants (a generic row made `MUTABLE_STATIC`, a `CLINIT_SIDE_EFFECT` made the generic row, one moved off
its `getstatic`, a `NULL_ELEMENTS` made `CLINIT_SIDE_EFFECT`, an element of a record, two records swapped, `constants` dropped) are each
reported; four wait for the activation's goldens. `reads` lists the 55 activated constants files apart (the proof's copy needs their
class files). The public goldens' reads are review/M4-F2's.

**Since M4-T16e's reviewer step (2026-10-08).** On the scratch activation of M4-T16e check 1 failed on review/M4-T16c's `LeafRoutes`
(javac, ecj): `mutA` and `mutB` call each other and `mutB`'s body is of M4, and `Reemit2` had left a method it does not write out of the
call graph, so it wrote `mutA` as a block of its own. The text ("Recursion and the order of definitions": the components of the graph of
all the functions) puts both in one `mutual ... end` group, as the product does. `Reemit2` now takes such a method as one node of both
graphs (edges: every call node of its record), keeps a block with it out of `Funs` and has `judgeMixed` (review/M1-S1's
`Reemit.judgeGroups`: the whole group, the reader's texts, the other method's functions that are in the component, the list's order),
which M2Goldens calls beside `judgeBlocks`; review/M3-T4a's check 9 holds the repair for this reader too (three documents, 25 plants, the
old reading). On the scratch activation: 1,443 goldens judged, 0 failures.

**M5-T2c reviewer step (2026-10-09).** tools/JdkTemplate.java is this step's second reading of the external template (IR 7.2 "The external template", naming.md "The external template (M5)"): M2Goldens judges each golden's `JdkExternal_Template.lean` byte for byte, or its absence when no key is selected, and no longer counts it as a sixth module; run.sh requires some judged (72 of the 280: the public fixtures are outside this judge; review/M5-T2c judges all). tools/Reemit2.java writes a call of an admitted scalar row as `_root_.Jdk.<Class>.<model>` and keeps the rows out of its call graph; the Funs head is M1-S1's.

**M5-T2c step 4d (2026-10-10, the activation's gate).** The one gate after the activation (`41f05f21`) stopped here: two failures,
`review/M5-T2c/JdkRefusedCallers.java` under javac and ecj, where the second reading gave `floatFill` (FLOAT, a caller of
`Arrays.fill([II)V`) `UNKNOWN_EXTERNAL` at the fill and the golden did not. The text makes the golden right (7.2 E2 items 1 and 2;
L19 "Linking", a refused caller's calls judged "by (a) to (c) alone"; 7.1, no `UNKNOWN_EXTERNAL` at a call "so satisfied"): the
reader was stale. It is brought to E2's array rows in review/M2-T1d's `Blocks.e2` and review/M2-T1e's `Linked.compareScoped`
(README there). No comparison of check 1 is weaker on a golden it judged before the activation. On the 44 calls of an
admitted array row in a refused record of the activated goldens, the second reading decides 10: the two fills of `floatFill` and
eight arraycopies in callers refused by FLOAT or MONITOR. It leaves 34 to their own readers (the arraycopies of `JdkArraycopyMixed`
and `JdkArraycopyRows`, `JdkRefusedRaw#deadAfter`, step 2, and the twelve narrow fills of `JdkNarrowArgsRaw`). Check 3 plants
both directions on `JdkRefusedCallers`. Only this judge reads the activated M5-T2c, F1b and F1c fixtures through `Linked.second`:
M3-S1 and M3-D2spike run it on EmitShapes.java and D2Shapes.java alone.

**M5-T1-f1, step 1a4 (2026-10-11).** M5-T1-f1 gives L12 step 1's class row: a method whose class C has a class of major 50 in V(C)
(C and its transitive supertypes that the loader would define from the class path) is refused with `VERIFIER_CHOICE`, no `at`, beside
its other reasons, and 7.1 refuses its callers. `review/M2-T1e/tools/Linked.second` now adds that row to Relift2's reasons before its
7.1 (`Linked.verifierChoice`, from L12's words, with the image read as `World.jdkClass` reads it), so the six `VerifierChoice*` goldens
are compared byte for byte like any other; and `review/M2-T1a/tools/Spec2.java` takes `VERIFIER_CHOICE` as V-RSN-3 lists it (no
`detail`, an `at` that may be absent), the one code of M3 to M5 that can stand in a record otherwise M2's. Check 7's `Reads6a` reads
`Statics5`, which now gives L38.4's `VERIFIER_CHOICE` for a D of major 50 (`VerifierChoiceConstant`'s three reads), where M5-T1a named
`CLINIT_SIDE_EFFECT`. Since main's M5-t0cost-f2 came to this branch ("What the gate reads", below), checks 1 and 2 judge a golden in
the gate only when the gate's rule picks its pair, and with main at `64613cda` the rule picks none of the six (`assembler`; 500 of the
1,676 pairs listed): they are judged under `--deep`. Check 7 reads every golden in the gate, so `VerifierChoiceConstant`'s three reads
are still read there.

**Since M5-T1c's reviewer step (2026-10-09).** `Reemit2` writes `Consts` through review/M1-S1's `Reemit.consts` (docs/naming.md,
"Extracted constants"; the M1 text when the document has no `constants`), and a record that reads a static place is outside it
(`Reemit.m3Body` through `m5Record`). No golden holds a constant before M5-T1d's activation; the set passes alone, 26 CPU s.

**What the gate reads, and what `--deep` reads (M5-t0cost-f2, 2026-10-11; `docs/reviews/M5-t0cost-f2.md`).** Checks 1 and 2 judge every
(fixture, compiler) pair of `tests/fixtures/{java,kotlin,review}`, and the pairs grow with every fixture (1,661 at M5's end: 12.4 CPU s of the
judge, 30 of the set alone). Since M5-t0cost-f2 the gate judges a list whose size does not grow with the corpus:
- *Checks 1 and 2:* `GATE_PAIRS` (500, in `run.sh`) of the pairs the walk lists (headers read), picked by `M2Goldens.pick` (`-Dpick=500` on
  the gate's judge only): the 500 whose SHA-256 of `M2-T6a:`, the compiler, `:` and the path under `tests/fixtures` (UTF-8, `/` between names)
  is the smallest, in unsigned byte order; all of them when there are no more than 500. The judge prints `pairs listed N, picked K by the
  gate's rule`; `run.sh` requires N to be at least 528 (the guard the whole walk had) and K the smaller of N and 500, and the judged count to be
  K less the pairs listed missing. The templates of the judged goldens must still be some (check of M5-T2c's reviewer step).
- *Whole in the gate, as before:* check 7 (`Reads6a`, 1.6 CPU s) reads the static reads of every golden; it requires reads of each outcome,
  and one outcome (unlinked) has a single read in the tree, which a sample would lose. The plants, the live fixture and the rule's checks name
  their fixtures, so the rule does not touch them; review/M3-S1 and M3-D2spike run the judge on their own fixtures.

`--deep` (`make deep`, no cap) gives no `-Dpick`: the judge judges every pair, with section 4 against the JVM on each (559,509 runs at M5's
end), as before. Every check, comparison and verdict runs in both modes, and `reads` is unchanged.

**M6-T1c owner update (2026-10-21).** `Reemit2.resultType` writes the argument of `JResult` in parentheses when it is an application, as review/M3-T4a's Reemit3 does (that README): `OwnNullReturn#nothing`, accepted since M6-T1c's flags, is the first accepted method with an array result and no body of M3. With every pair judged (no `-Dpick`, no JVM runs) the judge then has 0 failures on 1,748 goldens; Spec2's V-FLAG-1 is not asked of a flagged document (every flagged record is M3's or later).

**M6-F1b's reviewer step on the new goldens (2026-10-23; STATUS.md, "M6-F1b reviewer").** On M6-F1b's goldens the gate part failed 15
times (the pairs of the gate's pick), and every pair of the 37 new fixtures 47 times: the readers had no M6 row, no true flag and no
fourth L29 signature, and Reemit2 wrote a marker helper with its marker. Each is brought to the text, never loosened:

- review/M2-T1a's `Spec2`: the twelve M6 rows of I and J (docs/ir-spec.md 7.2, "M6 unsigned rows": J's seven, K's five; UByte's and
  UShort's constructors are narrow, the M3 and M4 readers') are targets for V-CALL-2 (10g's row amendment; no class-path lookup);
  V-FLAG-1 as KN5 amends it (a true flag only in an all-kotlinc document, `nullable` only on an array or class type, `unsigned` on B, S,
  I, J); section 4 runs the rows by `jdkM6`, the table "Unsigned flags and external calls (M6)" (u_w quotient and remainder with
  ArithmeticException at zero, comparisons by u_w, `Intrinsics.compare` by s_32, `toUnsignedLong`, the identity constructors).
- `Spec2.e2Row` (Relift2's E2, review/M2-T1d's `Blocks.e2` and its interpreter): J's rows link by E2 unchanged, K's where the symbolic
  owner is a platform class of the run (KU2; `Spec2.platform`, which M2Goldens sets with `Linked.PLATFORM` for kotlinc).
- review/M2-T1e's `Linked.l29`: L29's fourth signature, `checkNotNull(Object, String)` ("M6 adds one exact row").
- `Reemit2`: a marker helper's function over its ordinary parameters and no Bridge entry (naming, "Default-argument markers (M6)", and
  the module table's `Bridge` row), as review/M3-T4a's Reemit3 since M6-T1c's step.
- `M2Goldens -Dflags=<tsv>`: a kotlinc document's flags are its metadata's (6a), which this reader does not read; the second reading's
  records take review/M6-T1c's pin of the reader (`expected/flags-fx.tsv`; that set holds every golden to it, and the pin to the text:
  its probes, and its `tools/decl1b.py` on M6-F1b's fixtures), so the comparison stays byte for byte with the flags.

On the 37 fixtures: 44 goldens, 0 failures, 50,905 JVM runs. Plants (check 3): a J row read as another (JdkUnsignedInt, javac), K's
`uintCompare` left `UNKNOWN_EXTERNAL` (KtUnsignedRangeOutside), an unsigned result flag dropped (KtUnsignedConv), a true flag in an ECJ
document (V-FLAG-1's compiler condition), a marker as a `Unit` parameter (KtDefaultArgs's Lean), an M6 row's Lean call written as
another (JdkUnsignedLong, ecj): each reported where its reading stands, the untouched javac JdkUnsignedLong passes. Other readings:
`-Dm6alt=signedCompare` (the unsigned comparisons by s_w) disagrees with the JVM on JdkUnsignedInt, where the models agree (2,622 runs);
`-Dalt=l29three` (three L29 signatures) gives ObjSealedField's `repeatRead` an `UNKNOWN_EXTERNAL` the golden lacks; `-Dalt=markerEntry`
(a Bridge entry for a marker helper) refuses KtDefaultArgs. Alone: gate part all ok, W24 s, about 34 CPU s; `--deep` all ok, W142 s,
1,872 goldens, 614,451 JVM runs. `reads`: the 37 fixtures, the pin, and 79 more that the recipe gives (fixtures of M6's earlier tasks never
declared; `scripts/gate.sh --prove-reads M2-T6a` failed on them before, passes now). The sets that compile the changed tools pass alone:
M2-T1a, M2-T1d, M2-T1e, M2-T2b, M3-D2spike, M3-S1, M3-T4a, M4-T4a, M4-T4b, M5-T1c, M6-T1c.

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). `tools/M2Goldens.java`: a golden holds the five modules this reader writes, byte for byte, and `Ir.lean` and `Tv.lean` (`SEM_MODULES`, present; not written here); any other file is still a failure. Run alone on the branch: exit 0.

## The mutual-block bound (C2-T1x reviewer step, 2026-11-27; STATUS.md, "C2-T1x reviewer")

On C2-T1x's goldens check 1 failed where the gate's pick held a `MutualBound…Past` fixture (4 lines of 500 pairs; 50 with every pair judged): `… is REJECT in the header (FIXPOINT_BLOCK), lifted in the golden`, and the same for a caller's `UNKNOWN_EXTERNAL`. `M2Goldens.verdicts` read a `REJECT` part as a refusal of the lifter, which it was for every record of M2 until `docs/ownership.md` section 7's "Mutual-block bound (`FIXPOINT_BLOCK`, C2-T1w)": "A method with a function in a block above the bound is rejected with `FIXPOINT_BLOCK` … S* is computed again without it, and callers leave by `UNKNOWN_EXTERNAL`." The code is the checker's (its row: "the mutual-block bound below, without `at` or `line`"), a judgement on lifted methods, so the golden IR rightly holds a body. The goldens follow the text.

`M2Goldens.boundRejection` (the judge of a `REJECT` part whose record is lifted): when the header's reason holds only `FIXPOINT_BLOCK` and `UNKNOWN_EXTERNAL`, the part stands exactly when the manifest golden's entry is `REJECTED`, its reasons fit the header's by 3.2's rules (`reasonsMatch`), and each reason is `FIXPOINT_BLOCK` in the row's form (no `at`, no `line`, a detail that names a function and gives n, R, N, Q, P and A) or the `UNKNOWN_EXTERNAL` of a lifted record of the document that the method calls and that is itself rejected so. With any other reason, or none, the failure reads as before (`lifted in the golden`): the bound is the one rejection of a lifted record of M2. That a block is above the bound is not read here: the count is review/M3-T3c's (`Manifests3c.blocksOf` on the writer's text), and the callers' entries in documents of M4 are review/M4-T2a's. Every other assertion of `verdicts` is unchanged.

Check 5b (power): three fixtures under javac and ecj pass with the goldens (six lines that name the bound); with copies of the manifests in which, under javac, the block's method is `ACCEPTED` (`MutualBoundLocalsRoPast`), the caller's `UNKNOWN_EXTERNAL` names a method it does not call (`MutualBoundRingMaxPast`) and the block's reason is another code (`MutualBoundWidePast`: its method and its caller), each is reported and ecj's untouched manifests pass. Before C2-T1x's goldens the check waits with a note.


## C2-S1-r (2026-12-09): tokens by the road

`M2Goldens` orders milestone tokens by the road (`M0` to `M8`, `M12`, `M10`, `M11`, `M14`, `M13`, `M9`; `docs/fixture-format.md` 3.1), not by number: `isActive` and the rule on a golden that does not exist call `achates.fixture.Milestone` of the install, the one place the road is written, and a token off the road is refused (a `FAIL` for the pair, or the judge's exit for `-Dmilestone` and `STATUS.md`). By number, the token `M10` made every part of `M12` inactive: 405 of 6,332 parts in 131 fixtures, 51 `FAIL the header selects no judged method with code` lines in the gate part. `run.sh` holds the tool's list against the format's sentence first (`../C2-S1-r/tools/road.sh`; `../C2-S1-r/README.md`). Under `M12` the judge reads the same 6,332 active parts as before, by name; under `M10` the same again.
