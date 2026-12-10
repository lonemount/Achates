status: approved
diff: main...M5-T2c

## Review, round 4 (reviewer, 2026-10-10): approved

The fourth round, the person's and the last (`plan/M5-tasks.md`, M5-T2c, "Round 4", step 4e). Judged on `96f8bc79` (`main...M5-T2c`; `main`
is `0eab4e85`, the merge base, merged at `79f8046a`) with this round's set in the verdict commit. In scope: the closed form
(`41c5e239`) and the work that carries it, the text as step 4b2 leaves it (`17e1c760`), the activation `41f05f21`, the M2 reader
fix `8564e76e`, both merges of `main` (`docs/notes/m5-t2c-merge-main.md`), my sets of steps 4b and 4d and the merged-tree check
(`18b6711d`, `8564e76e`, `423c870d`, `b7cb1274`), and the affected deep recorded at `1abab9f6` and in `docs/runs/M5.md` (`96f8bc79`).
The fixed-stack rule J1 to J6 is M5-T2-f1's and is not judged here. **No finding.**

**The property.** A method that step 1 or step 2 of section 7 refuses is not given L1's analysis. So its record is its own reasons
plus what 7.1 gives its calls, each arraycopy in it is `UNKNOWN_EXTERNAL` at its instruction, and the record depends on the bytes
alone. A method that steps 1 and 2 let through has step 3's analysis, completed and checked, or the tool fails, and E2 3 reads that
analysis also when a type row, the structurer or 7.1 then refuses the method. The branch runs no analysis that `main` does not.

### By class: can any method reach the analysis after a step 1 or step 2 refusal?

**By reading** (product code at `96f8bc79`). These are every call of an ASM `Analyzer`, every reader of frames, and every flow over
instructions in `frontend/`:
- *L1's analysis* (`TypeAnalysis.analyze` and `crossCheck`) has two callers. One is `Lifter.candidates`, inside `if
  (reasons.isEmpty())`, where `reasons` is steps 1 and 2 (`Refusal.reasons`, `Subset.BLOCKS`) plus the step-1 rows that L12's
  loader decides (`Refusal.instructionClasses`). The other is `Lifter.liftMethod` (M1's API), after `Refusal.reasons` is empty.
  `frames` is a local of one method, assigned only there.
- *The readers of `frames`* all run after that gate: `TypeRows`, `Exceptions.rows` (L35's per-block straight-line walk), the
  translator, `CallRanges` (only with a body or a shape), L34 (e) and the branch's E2 3 block. The E2 3 block reads `frames` only
  when it is not null, so a refused caller's arraycopy stays unlinked.
- *Steps 1 and 2 themselves* have no fixpoint over values: `Flow.leaders`, `Flow.reachable`, `Constructors.classify`,
  `textEntry`, `Dispatch.resolve` (the hierarchy), `ExtractedConstants` (D1 and D2 read the class file, `ConstantGrammar` is one
  scan of `<clinit>`, and D4 is the JVM running `<clinit>`). The one other flow is L38's (`Statics.writes`). Its interpreter
  carries a value's size and one "derives from a static" bit, so it reads no type.
- *Elsewhere* no module runs an analysis of class bytes: not `structure`, `own`, `emit`, `kotlin`, `cli` or `scan`.
  `frontend/evidence`'s `Weave` runs an `AnalyzerAdapter` to instrument witness runs, and no record reads it.
- *Against `main`*, `Lifter` adds only the E2 3 block and the `external` link. `Translator` adds the JDK call's checks over step 3's
  frames. `Calls.modelable` admits an `invokestatic` of a row, and `Closure` adds the external terminal. `TypeAnalysis` changes only
  its Javadoc. No new call of an analysis exists.

**By behaviour.** This is new section 12 of `review/M5-T2c` (`tools/rows.sh`, `tools/rows/`, `expected/rows.txt` written from the
text before the first run). It has one caller for each row of step 1 that sections 8 to 11 did not hold, and one for each later
step, each with an arraycopy of two `int[]`:
- *Step 1, not analysed* (own reasons and `UNKNOWN_EXTERNAL` at the arraycopy):
  - `INVOKEDYNAMIC`, from a lambda and from a record's `hashCode` (L39);
  - `NULL_ELEMENTS`;
  - `UNSUPPORTED_TYPE` of a parameter, and of `this` in a throwable class;
  - `UNSUPPORTED_INSN:ldc` and `:instanceof`;
  - `IDENTITY` of a call;
  - `MUTABLE_STATIC` at a `putstatic` and at a `getstatic`;
  - `CLINIT_SIDE_EFFECT`;
  - L38's `STATIC_ARRAY_WRITE`;
  - `MONITOR` beside an `a == b` (no `IDENTITY`: L37);
  - the two rows that L12's scratch loader decides, `new` and `getfield` of an object class whose superclass is `final`.
- *Analysed* (own reason alone; the arraycopy links): a type row (`IDENTITY` of `if_acmpne`), 7.1 (`Integer.sum`), L34
  (`UNRESOLVED_DISPATCH`) and the structurer (`IRREDUCIBLE_CFG`, an assembled two-entry loop).

All 40 records equal the derivation. `tools/sites2c.py --linked` puts each arraycopy's `UNKNOWN_EXTERNAL` at javap's offset, once,
exactly in the first group. With sections 8 to 11 (MONITOR, FLOAT, EXCEPTION_HANDLER, unreachable code, `jsr`/`ret`, a class that
does not verify, and the stack, heap and cost probes), every row of section 7's table that a source or a listing can reach has a
refused caller with an arraycopy. `invokestatic` of an id that does not fit 2.2 has none, since no compiler and no class that
verifies writes one.

**Power** (section 12 alone with planted classes first, as `run.sh --plant`; plants compiled from the branch's files):

| Plant | Section 12 fails |
|---|---|
| `Lifter`: the analysis also for a method whose only step-1 reasons are the loader rows | 4 (`RL#newUnlinked`, `RL#getUnlinked` linked) |
| `Lifter`: the analysis also for a method refused only by L38's `STATIC_ARRAY_WRITE` | 3 (`R1#staticWrite` linked) |
| `Lifter`: no arraycopy link in a method that a type row refuses | 3 (`R3#same` gets `UNKNOWN_EXTERNAL`) |
| `MethodAnalysis`: a JDK row's write into a table not reported | 9 (seven writes accepted, `copyRows` `ALIAS_ARGS` alone) |
| `MethodAnalysis`: the equal-path arraycopy exception also excuses a write into a table | 5 |

The plants of step 4b (round 2's and round 3's lifters, round 3's planted copy, and an analysis added at or before a refused
caller's arraycopy) are seen by sections 8 to 11 as recorded there. The set still fails 14, 15, 15, 2 and 3 on them; it did not
change those sections.

### Do the two paragraphs say what the lifter does?

Yes, sentence by sentence:
- *L12, the new paragraph:*
  - "runs only at step 3 ... for a method that steps 1 and 2 let through": the gate above.
  - "is not given the analysis ... decided without it": section 12's first group, and sections 8 to 11.
  - "no failure of the analysis, and no error of the tool's JVM in it, reaches that record": sections 9 and 10.
  - "one other flow over a method's instructions, L38's ... at step 1, on every method that has a `getstatic`, whether or not the
    method is refused": `Refusal.staticArrayWrites`, in M4's dialect only ("from M4").
  - "reads no type and gives no other reason, and no link of 7.1 or 7.2 reads it": `Statics.Flow`, and the links loop, which never
    reads it.
  - The other walks are scans, or step 3's own (L35's per-block walk is part of the type rows), so "one other flow" holds.
- *N13:* "The rule that a method this section refuses is refused whether or not its class verifies includes the type rows ..."
  names its rule. "The next paragraph" is "After the verifier, the analysis and the StackMapTable are checked against each other".
- *E2 3, the new paragraph:* both of its sentences hold by section 12's two groups. "7.1 refuses" includes step 4's
  `UNRESOLVED_DISPATCH` (`dispatch`), and "the structurer" includes `IRREDUCIBLE_CFG` (`R3Raw`).

### The activation, the merges and the deep

- *Activation `41f05f21`:* 792 additions and no other change. Against `main`, the branch adds 1,072 expected files and modifies 22,
  all of them the goldens of M5-T2a's rule 3(c) list (`Calls2`, `IrreducibleCaller`, `Nops`, `KtIntrinsicsCheckNotNull`): a stated
  reason, judged in round 1. No `docs/promise/**` change. No `assumes` word is new (the 99 added or changed manifests use `nonnull`,
  `unshared`, `disjoint`, `in_range`, `clinit_ok`, `no_stack_overflow` and `no_oom`, all of them `main`'s). No waiting line remains,
  and M5-T2c's Done line is in place.
- *Reader fix `8564e76e`:* M2-T6a passes in the final deep's gate portion. Its `reads` lists all 1,111 marked fixtures after M5-T1d's
  activation (the recipe in its comment, compared with `comm`), so the full deep's `--prove-reads` has every class file.
- *Where the merges meet:* extracted tables (L38, 2.7) given to E2's array rows had no fixture (N17). Section 12's `RK` holds 21
  records, derived from ownership.md 5.2 and section 6 and all equal:
  - reads by a model, fresh copies, and a table given to a read-only helper are accepted, with `extracted_constants` exactly where
    the closure reads a static;
  - `fill`, `arraycopy` into a table (also at zero length, at equal positions, through a local and through a lifted wrapper) is
    `STATIC_ARRAY_WRITE` at the call;
  - two rows of one table are `ALIAS_ARGS` too;
  - a table that is not final is `MUTABLE_STATIC`, with its arraycopy unlinked and its fill linked.
- *The emitter on that path:* once, on a temporary marked copy of the ten accepted methods (removed after the run, never committed),
  `achates diff` passed, 10 methods under javac and ECJ, 2,794 rows, 0 mismatches. `achates evidence` (diff and monitor) passed 20
  of 20. `copyOfT`'s length carries `bound: n in -3..40`, as the test writer's `JdkArraysCopyOf` does. Unbounded, the JVM's
  `OutOfMemoryError` rows are outside `no_oom`, and the model's process ran out of memory after them.
- *The deep:* the affected deep on `79f8046a` is recorded green (gate portion 97 rows, 76 review sets; differential 3,573 methods).
  Nothing in the product changed after it (`96f8bc79` is the run log), so I did not rerun it.

### Filed

`tests/fixtures/review/M5-T2c`:
- `run.sh` section 12;
- `tools/rows.sh`, `tools/rows/{R1,RL,R3,RK}.java`, `R3Raw.asm` and `RBase.asm`;
- `tools/rows2c.py`;
- `expected/rows.txt` (40 records);
- `tools/sites2c.py --linked`;
- `tools/Resources2c.java --asm`;
- the README's "Round 4".

The first run equalled the derivation but for one probe, `RL#getUnlinked`. With `RBase.class` deleted, it also had `UNSUPPORTED_TYPE`
of its `RSub` parameter (N21). The text does not settle that case, so the probe now keeps `RBase`, assembled `final`.

### Runs (alone, in the foreground, one at a time)

| Run | Result | CPU s (user + sys) | Wall s | Load (1 min) |
|---|---|---:|---:|---:|
| `bash tests/fixtures/review/M5-T2c/run.sh .` | all ok, 272 checks (231 + section 12's 41) | 40.6 | 39.2 | 7.8 → 10.2 |
| `bash scripts/gate.sh --prove-reads M5-T2c` | passes with only what it declares | 53.7 | 51.4 | 12.7 |
| section 12 alone, unplanted and under each of the 5 plants | 41 ok; plants as above | about 3.9 each | about 3.2 each | 7 to 10 |
| the one-time differential and evidence of `RK`'s accepted methods | 20 of 20, 0 mismatches | 4.1 + 1.0 (72 on the first, unbounded run) | 3.9 + 1.0 | 5 to 8 |

No `make gate`. The final affected deep's gate portion is this tree's gate, and the merge gate of `ops/finish` runs the set with
section 12. `make t0` runs in the commit hook.

### Notes (none is a finding of round 4)

- **N19** (N17's follow-up). The ten accepts of `RK` (constants with E2's rows through the emitter) have no marked fixture. The run
  above passed once. A fixture with goldens is the test writer's, if the evidence should stay.
- **N20** (`main`'s code, since `e0187d56`, M4). Section 7 runs step 2 "only if the scan found nothing", and its table's last row is
  "(step 2, only if no reason above)". The lifter decides the loader rows (`instructionClasses`) after step 2, so a method with an
  unloadable `new` and dead code lists both reasons (`build/rv2c-r4/dead/RD.asm`, scratch: `UNSUPPORTED_INSN:new` and
  `UNSUPPORTED_INSN:iconst_0`). It moves no verdict and runs no analysis. The text or the order is M5-T11's or the lifter owner's.
- **N21** (2.6). A class whose superclass's class file is not on the class path: the lifter refuses a parameter of it
  (`UNSUPPORTED_TYPE`), since nothing shows it is not throwable. The text does not say so. That is the cautious direction and
  M5-T11's text.
- **N22** (for M5-T2-f1). J6 moves L38's flow to step 3, so by the text then `R1#staticWrite`'s arraycopy links (the second plant).
  Its reviewer step brings `expected/rows.txt` to it. The fourth plant also shows that the frozen-argument loop of
  `MethodAnalysis.call` is the only check of a JDK row's write into a table (rule 4's effects do not report it again). Section 12
  now pins that loop end to end.

Scratch (ignored): `build/rv2c-r4/` (`sec12.sh`, `plants.py`, `plants/`, `diff/`, `dead/`).

## The builder's request, round 4 (the person's, the last)

Diff: `main...M5-T2c`, with main `0eab4e85` merged at `79f8046a`.
Requested under `plan/M5-tasks.md`, “Round 4”, steps 4d and 4e and
“Up to main before the request”. This is the fourth and last round;
this request records acceptance, not a review verdict.

### Rounds 1 to 3 and their final repairs

- Round 1 found F1 (the CLI overwrote an existing external template),
  F2 (the text and refused arraycopy callers disagreed) and F3 (the generated
  import checker rejected approved JDK modules), plus B1's stale evidence,
  B2's copyOf header and B3's stale ownership mutation patches. The CLI/import
  repair is `24a73a22`, the test writer's header repair `7a076369`, and the
  evidence repair `41b956fb`; the patches were later rebased at `431200ab`
  and independently read and re-pinned at `423c870d`.
- Round 2 found F4: the new analysis of a refused, unverifiable caller
  failed the whole run. `2875e31d` preserved refusals, but retained the new
  analysis and treated its resource failures as no type.
- Round 3 found F5: that lookup depended on the tool JVM's stack, heap and
  JIT state. N10 also exposed superlinear subroutine analysis on refused
  jsr callers. The final repair is the architect's closed form at
  `41c5e239`: delete `TypeAnalysis.analyzeRefused` and the lazy operand lookup;
  E2(3) reads completed, checked step-3 frames alone. Steps 1/2 refusals
  retain their byte-scan reasons and UNKNOWN_EXTERNAL at each arraycopy.
  Scalar rows, fill and copyOf retain their links without that analysis.
  A type-row/structurer/callee refusal still reads step-3 frames; an
  unrefused analysis failure remains tool failure.

Reviewer steps `18b6711d`, `8564e76e` and `423c870d` respectively brought
sections 8/10 to the closed form and added the 8,000-site jsr probe,
brought the independent M2 reader to E2's admitted array rows, and checked
the merged ownership patches/resolutions with JDK and static-table probes.
They are recorded below with no new round-4 finding. N12/N13's wording is
`17e1c760`; N11 and L38's independent step-1 flow remain M5-T2-f1's scope.

### Merge and activation scope

Both main merges, `e7e8bd61` and `79f8046a`, are recorded in
`docs/notes/m5-t2c-merge-main.md`. The first preserves frozen-root checks,
transitive static-read assumptions and JDK imports/summaries together.
The second imports M5-T1d's activation, the closed elem(p) sizeFromElem
row and M5-mutdeep-f1. Separate STATUS reconciliation commits are
`30bb6bda` and `401380c4`; neither activation retains a waiting entry.

JDK activation `41f05f21` added 792 expected files and removed its 60
waiting entries. This continuation writes no fixture, verdict, golden or
stored result. All 15,264 final expected files retain the exact merged
bytes, including both activations. Full acceptance and the single
foreground affected deep are in `docs/notes/m5-t2c-final-deep.md`.

### Implemented sections and the text as step 4b2 leaves it

PLAN.md §§3, 4, 6, 7 and 8; docs/ir-spec.md 2.7, 3.2.3, L12/L19,
7/7.1/7.2 E1–E3 and V-JDK-1/2; docs/ownership.md 5.1/5.2, section 6
(statics) and 8; docs/naming.md “JDK models”, “The external template” and
“The package”. Exact descriptor links, primitive-array specialization,
fixed summaries and equal usable-path arraycopy, fresh copyOf, frozen
static writes, fixed/transitive externals, sealed calls and template
preservation implement these sections without changing the assumption
vocabulary or same-behavior rules.

L12's paragraph, its N13 continuation and E2(3)'s paragraph are:

> The analysis (L1: the types of the slots and the stack entries, and their check against the StackMapTable) runs only at step 3 of section 7, for a method that steps 1 and 2 let through. A method that step 1 or step 2 refuses is not given the analysis: what its record says is decided without it (7.2, E2 3, says what that means for an `arraycopy` in it). So no failure of the analysis, and no error of the tool's JVM in it, reaches that record. The lifter runs one other flow over a method's instructions, L38's for `STATIC_ARRAY_WRITE`: from M4, at step 1, on every method that has a `getstatic`, whether or not the method is refused. That flow reads no type and gives no other reason, and no link of 7.1 or 7.2 reads it. Its cost on `jsr`, the tool JVM's stack under it, and what it gives on code that does not verify are M5-T2-f1's, not changed here.

> The rule that a method this section refuses is refused whether or not its class verifies includes the type rows of section 7 (step 3), which read the analysis: they are asked before the verifier is, so a method that a type row refuses is refused on a class that HotSpot rejects too (ECJ writes `java/io/Serializable` for the stack at the join in `Object[] o = c ? a : b` on an `int[][]` and a `long[][]` and then declares the variable `[Ljava/lang/Object;`: HotSpot rejects that class with a `VerifyError`, and `UNSUPPORTED_INSN:astore` and `:aload` are true of the method). If the analysis throws on such a class, or the two readings disagree, that is the failure of the tool of the next paragraph; a method that no row refuses is translated only after the verifier has accepted its class, as before. The tool also fails every such method when the JVM does not run its verifier on the classes of a scratch loader (for example under `-Xverify:none`), or when linking runs code of a class: it measures both before its first use. No reason code of PLAN §7 says any of these, and PLAN §7 is unchanged: a refusal with a reason that is not true would hide a bug. The tool stops with the method's id in the message (open item A6).

> The analysis types are step 3's (L12). A caller that step 1 or step 2 of section 7 refuses is not given the analysis (L12): no operand of an `arraycopy` in it has an analysis type, so the call does not link, whatever its operands, and 7.1 gives the caller `UNKNOWN_EXTERNAL` at it. A caller that a type row of step 3, the structurer or 7.1 refuses has step 3's analysis, and this item reads it.

### Final acceptance

Component/lint/golden/evidence acceptance passes: 1,060 component tests
with no failures/errors/skips; 1,869 IR/manifests and 9,657 Lean modules
equal; evidence 12,168/12,168 and all 1,869 stored results equal.

One foreground affected deep on `79f8046a`, pinned to main `0eab4e85`,
passes (exit 0): 3595.8 s wall, reported 9694.6 CPU s, Q 4, f 1.00,
no deep budget/limit. Its gate portion passes all 97 rows, all 76 review
sets (65 fresh, 11 memoized), none over cap. Module XML: 83/83 cases in
19 reports, no failed/error/skipped/missing/unexpected case. Affected
conformance selects 0/125 unchanged operations (full quick: 125 pass).
Affected deep differential: 3573/3573 methods, 15,713,587 rows, zero
mismatches/errors/failures. The unchanged sizeFromElem row uses normal
affected selection, with no historical exception. Fresh-seed near-miss
passes 150 exact-code rejections and 5310 accepted controls/support
methods. The scale generator is explicitly NOT RUN; mutation analysis
is skipped (AFFECTED), with no mutation result claimed.

All 15,264 merged expected files remain byte-identical. Full table,
XML audit, timings and the run-log append patch for triage:
`docs/notes/m5-t2c-final-deep.md`. M5-T2c is Done this milestone;
round 4 remains the reviewer's decision. No fifth round, push or merge
into main is performed by this session.

## The merged tree before its gate (reviewer, 2026-10-10)

Not a round, and no verdict: the status line above stays. Run on `431200ab`: builder-trusted's merge of `main` `7880c1b4` (`e7e8bd61`;
`docs/notes/m5-t2c-merge-main.md`), then the builder's re-base of three ownership mutation patches
(`docs/notes/m5-t2c-ownership-patch-rebase.md`). Asked: (1) each re-based patch against its catalog entry on the merged code, and the
re-pin; (2) the sets the merge can touch, alone, in the foreground, one at a time; (3) the merge's three conflict resolutions against
`docs/ownership.md` and `docs/ir-spec.md`. **No finding for round 4. No gate**, as asked.

### (1) The three re-based patches

The merged `MethodAnalysis.call` runs `main`'s loop over static-rooted (frozen) arguments, then the branch's
`independence(params, summary, refs, row != null && row.arraycopy(), line)`, then rule 4's effects. Each patch against its entry
(`mutation/catalog.toml`, M4-F4's block), on that code:
- **`own-off-alias-args`** ("does not apply rule 3 of section 5.1 ... the callee's effects (rule 4) are still added"): deletes the one
  `independence` call and adds a comment. The frozen loop is not rule 3: it is section 6, "statics (M5)", fourth bullet, so it stays,
  and so do rule 4's effects. Changed lines byte-identical to the reviewed ones (pin `f419b601...` unchanged).
- **`own-alias-args-receiver-skipped`** ("leaves the receiver (position 0) out of the set of arguments whose independence rule 3 judges
  ... two static arguments are still judged"): context only (pin `f203972f...` unchanged). Position 0 leaves a copy of the refs only
  when `callee != null && callee.hasReceiver()`. A JDK row has no record (5.2), and every admitted row is static, so its position 0
  (`arraycopy`'s source) is still judged. The frozen loop and the effects read the original refs.
- **`own-summary-drop-receiver-writes`** ("leaves out the shapes of position 0 of the callee (the receiver); the shapes at the other
  positions are added"): the condition is now `!(callee != null && callee.hasReceiver() && w.param() == 0)`. The unguarded line throws
  a `NullPointerException` at the first JDK row that writes its position 0 (`Arrays.fill`). That was a crash, not the entry's bug.
  The guard keeps a JDK row's position 0 the way a static lifted callee's is kept: exactly the entry's bug. Reads, binding
  invalidation and the frozen loop are untouched.

So each plants exactly its entry's bug, and the borrowed/moved and frozen-root boundaries are as before. The other 35 patches are
unchanged, and M3-T18's strict apply, shape and pin checks pass on all 38.

**Re-pinned and filed** (`tests/fixtures/review/M4-F4`; README, "Re-pin at M5-T2c's merge of `main`"):
- `tools/patches4.py`'s reading of `own-summary-drop-receiver-writes`: the guarded line exactly, and no added line may hold `callee == null`.
- `expected/changed-lines.sha256`: `358d9f283ad8...`. M3-T18 reads it through `PIN_SETS`.
- Probes, since no probe reached the merged lines:
  - three JDK calls in `tools/F4Own.java`: `fillRow` (`Arrays.fill(m[i], 7)`), `copyRowsVar` (`arraycopy(m[i], 0, m[j], 0, 1)`: 5.2,
    paths that may overlap without being equal) and `copySameArr` (`arraycopy(a, 0, a, 1, 2)`: the equal-path exception);
  - a new hand-written constants document, `tools/Statics4.java` (12 methods; the lifter extracts no constant before M5-T1d). It gives
    a frozen root to a lifted writer, to a lifted wrapper of `fill`, to a helper that reads a static, to `fill`, to `arraycopy` (as
    destination, at equal paths, and two rows of a table) and to `copyOf`. Its table across the product and the nine own patches is
    `expected/stat.tsv`.
  - I derived every new cell (30 own, 120 static-table) from 5.1, 5.2, section 6 and each entry's `bug` before running anything. The
    tool's table equals them.
- `tools/power4.py`:
  - its two receiver plants were stale since round 2: they named added text that the re-based patches no longer have, which only
    `--deep` reads. They are re-based on the current lines.
  - two new plants: a JDK row's position 0 dropped from the writes (`callee == null ||`), and from independence. Each is seen only by
    the new probes (`fillRow`, `wrapFill`, `callWrapFill`; `copyRowsVar`, `copyRows`).
  - All 12 plants are seen (scratch run of `power4.py` alone, 27.5 s).
- Planted in a scratch copy, the unguarded line makes `Plant4` fail ("the variant throws: NullPointerException"). The gate part now catches
  the builder's crash by behaviour as well as by text.
- **Deep, alone:** `RunCatalog --check-patches --with-waiting --keep --only <the 13>` (all apply and compile; changed 39/33/8/11/9/37/132/46/7
  and 96/96/51/336; 624.5 s wall, 379.1 CPU s), then `tools/dumps4.py` over every fixture's control and mutant dumps: **0 failures**.
  - Each change is in the bug's direction. `receiver-skipped` ⊂ `off-alias-args`, and `drop-receiver` ⊂ `drop-callee`.
  - The two `caught_by` notes are unchanged.
  - In the 74 JDK fixture parts (each part whose path holds `Jdk` or `M5-T2c`), `drop-receiver-writes` and `receiver-skipped` change
    nothing. `off-alias-args` changes only `JdkArraycopyRows#viaWrapperRowsOfParams`, from `ALIAS_ARGS` to accepted (javac, ECJ,
    kotlinc): rule 3 at a lifted wrapper's call, 5.2's last paragraph.

### (2) The sets, alone, in the foreground, one at a time

`bash tests/fixtures/review/<set>/run.sh .` on `431200ab` plus the M4-F4 changes above, from `build/rv2cm/sets.sh` (one set after
another; CPU is the shell's user + sys of the set's processes, without Gradle daemons). **Every one passes; none is stale against the
merged text but M3-T18 and M4-F4, re-pinned above.** The fourteen named:

| Set | Result | CPU s (user + sys) | Wall s | Load (1 min) |
|---|---|---:|---:|---:|
| review/M3-T18 | all ok | 0.2 | 0.2 | 5.49 → 5.49 |
| review/M4-F4 | all ok | 13.1 | 13.1 | 5.49 → 6.95 |
| review/M5-F3a | all ok | 22.4 | 25.3 | 6.95 → 8.37 |
| review/M5-T1b | all ok | 7.0 | 7.0 | 8.37 → 9.69 |
| review/M5-T1c | all ok | 26.8 | 32.2 | 9.69 → 12.75 |
| review/M5-T2a | all ok | 36.8 | 43.0 | 12.75 → 17.73 |
| review/M5-T2b | all ok | 11.6 | 13.2 | 17.73 → 17.58 |
| review/M5-T2c | all ok | 36.1 | 36.7 | 17.58 → 16.13 |
| review/M2-T6a | all ok | 27.5 | 25.1 | 16.13 → 15.59 |
| review/M2-T1d | all ok | 32.3 | 28.4 | 15.59 → 15.39 |
| review/M2-T1e | all ok | 28.8 | 23.9 | 15.39 → 17.48 |
| review/M1-S1 | all ok | 31.4 | 37.5 | 17.44 → 20.34 |
| review/M3-T3c | all ok | 34.7 | 53.8 | 20.34 → 20.39 |
| review/M4-T2a | all ok | 16.2 | 18.8 | 20.39 → 20.27 |

The fifty others that read the CLI, the checker's or the emitter's sources, or the fixtures, also all ok (CPU s): M3-T6 25.3; M3-T3a 22.5;
M3-T3b 37.7; M3-T4a 54.2; M3-S1 21.5; M3-D2spike 41.9; M4-T16c 15.5; M4-T16d 24.9; M4-T2b 34.4; M4-T1d 21.2; M4-T4a 40.7; M4-T4b 41.8;
M4-T15a 6.2; M4-T15b 7.2; M4-T6 14.0; M4 9.8; M4-F2 6.5; M5-F4 13.5; M5-T1a 17.2; M5-T1d-d3 15.2; M5-deeprow-f1 16.8; M5-diffmemo 15.1;
M2-S1 18.6; M2-T3b 47.9; M3-R2 56.4; M3-T1c 26.5; M4-T3a 25.2; M4-T3b 10.0; M3-T13a 25.8; M4-T8e 30.1; M4-T16b 6.5; M4-T1a 4.2; M4-T1c 6.2;
M4-T1e 10.2; M5-T1-f2 12.7; M5-T2d 6.5; M1-S2 14.8; M1-T1a 24.0; M1-T1d 30.3; M2-T1a 33.3; M2-T2a 22.8; M2-T2b 31.3; M3-T1a 34.0; M1-T6
38.2; M3-T11 19.5; M3-T12 30.1; M1-T2 19.9; M2-T1c 13.5; M5-T7b 0.1; M5-t0warm 4.4.

Not run (twelve): M0-T3b, M0-T4, M0-T5, M0-T6, M1-T3, M1-T4b, M2-T3a, M3-T16b and M3-T2 read only `lean/` and Lean modules, which the
merge leaves unchanged; M5-cpubudget and M5-T10a read only scripts the branch does not change against `main` (it changes only
`scripts/build-generated.sh`, which neither reads); M3-T4b has no `run.sh` (its fixtures are judged by `fixtures golden` and `evidence`).
`scripts/gate.sh --prove-reads M4-F4` and `M3-T18`: both pass with only what they declare (22.7 s and 10.2 s wall).
Highest CPU: M3-R2 56.4 and M3-T4a 54.2 CPU s at load 20 to 23. The cap is 60. Their reviews recorded about 30 and 22 CPU s, so on a busy
host the gate may find them near the cap (note N18).

### (3) The three conflict resolutions

1. **`LeanEmitter.emitChecked`.** `Consts.lean` is `ConstantEmitter.module` when the document has constants, and the empty module
   otherwise. `Funs.lean` imports the JDK modules, then `Types` and `Consts`. The external template is rendered beside them.
   - These are independent outputs: ir-spec 2.7 and naming's "Extracted constants" give the first; 7.2 and naming's JDK table give the
     other two. No module name of one can be one of the other (`AchatesExec.Jdk.*` against the package's own `Consts`).
   - Nothing in the text orders them or makes one depend on the other. The builder's `ConstantsRunTest` builds the combination (copyOf of
     a frozen row, fill of the fresh copy). No fixture or review set does yet: the constants fixtures wait for M5-T1d (N17).
2. **`MethodAnalysis.call`.** The frozen loop comes first, for every summary, a JDK row's included, then `independence` with 5.2's
   equal-path exception.
   - This is what 5.2 "Writes into statics" says: a write through a table is `STATIC_ARRAY_WRITE` "even for zero length, an empty fill or
     equal copy positions", also through a lifted wrapper's W.
   - The exception relaxes only 3a, and only for the exact row. A JDK summary has no static reads (`JdkSummaries.of` builds `Summary.EMPTY`
     or uses the two-argument constructor, whose static-read set is empty). E3's grammar G has no field instruction, so no admitted row's
     closure reads a static, and section 6's fourth bullet asks nothing more at a JDK row.
   - `Statics4`'s product column pins all of this, all as derived:
     - `fillTable`, `copySelf` (equal paths) and `callWrapFill`: `STATIC_ARRAY_WRITE`;
     - `copyRows`: `ALIAS_ARGS` and `STATIC_ARRAY_WRITE`;
     - `copyOut` (table as source) and `copyOfTable`: accepted;
     - `callReadA`: `ALIAS_ARGS`; `callReadAParam` (a parameter given to the same helper): accepted.
3. **`OwnChecker.run`.** An accepted entry lists `extracted_constants` when the transitive static-read set (`CallGraph.staticReads`) is
   nonempty, `externals` as the branch's closure, and `callees` without JDK terminals.
   - This matches section 6 ("exactly when the activation can read a static field ... in the method or its transitive callee closure,
     reachable or not", once) and 5.2 ("callees lists its lifted targets only"; "these rows add no trigger of their own").
   - `CallGraph.staticReads` takes every call of a scan, dead calls included, and a JDK target adds the empty set.
   - Read off `achates check` on `Statics4`'s document (not pinned):
     - `copyOfTable` has `extracted_constants` once, and externals `Math#min(II)I`, `System#arraycopy`, `Arrays#copyOf([II)[I`;
     - `wrapFill` has externals `Arrays#fill([II)V` and no `extracted_constants`;
     - `callReadAParam` has `extracted_constants` from its callee.

### Notes for round 4 (none is a finding)

- **N16.** No fixture, active or waiting, holds a direct `System.arraycopy` whose source and destination may overlap without being equal
  (5.2: "Paths that may overlap without being equal are `ALIAS_ARGS`"). The one `ALIAS_ARGS` reject among the arraycopy fixtures is
  `JdkArraycopyRows#viaWrapperRowsOfParams`, through a lifted wrapper. The product rejects the direct form (M4-F4's `copyRowsVar`
  control column), but no witness exercises it under the monitor. That is the test writer's to add, if round 4 wants the evidence.
- **N17.** The combinations of resolutions 1 and 2 (a table into `fill`, into `arraycopy` as destination at equal paths or through a
  wrapper, and `copyOf`/arraycopy source of a table) have no fixture until M5-T1d's constants fixtures merge. They are pinned now only by
  the builder's `StaticConstantsTest`/`ConstantsRunTest` and by `Statics4` (checker only, no emitter, no JVM). The task's affected deep
  after `ops/finish M5-T1d` (plan, step 4d item 2) is where they meet the lifter.
- **N18.** CPU of the gate's heaviest sets on this host: M3-R2 56.4 and M3-T4a 54.2 CPU s at load 20 to 23 (cap 60). The gate's judgment
  of a set over its cap is the gate's rule; this is only what was seen alone.

Scratch (ignored): `build/rv2cm/` (`sets.sh`, `runs/`, `power.sh`, `deep4.sh`, `deep4/`; dumps under `/tmp/tmp.2m8f4S9KZg`).

## Step 4d: the activation gate's stop at review/M2-T6a (reviewer, 2026-10-10)

This is not a round and gives no verdict: the status line above stays. It runs on `06b8cf19`: the activation is `41f05f21`, and the stop
is recorded in `docs/notes/m5-t2c-step4d.md`. The one gate after the activation failed at review/M2-T6a with two failures, both on
`review/M5-T2c/JdkRefusedCallers.java` (javac, ECJ) at `review.JdkRefusedCallers#floatFill([IF)I`:
- the second reading gave `UNKNOWN_EXTERNAL:java.util.Arrays#fill([II)V` at 6;
- the golden says `FLOAT:F`, `FLOAT:fload` at 1 and `FLOAT:f2i` at 2;
- my fixture header says `FLOAT` alone.

**Decided by the text: the golden is right and the reader was stale. No finding for round 4.** `floatFill` is refused at step 1
(FLOAT). Its call of `Arrays.fill([II)V` links:
- E2 item 1: an `invokestatic` string-equal to E1 row 27, which the committed verdicts admit (`docs/jdk-model-closure.txt`, "verdict
  27 admitted").
- E2 item 2: L19 (a) holds, since javac and ECJ write a `Methodref`. Public class and member access give (b) and (c). (d) has nothing to
  ask: `([II)V` has no narrow parameter. Besides, L19 "Linking" says (d) is decided "only for a caller that steps 1 to 3 of section 7
  did not refuse: ... its calls are judged by (a) to (c) alone".
- E2 item 3 is about `arraycopy` alone.

So the call is "so satisfied" (7.1), and the refused record has no `UNKNOWN_EXTERNAL` at it. `Math.abs(I)I` links the same way, and
the second reading already took it.

**Why the reader was stale.** `review/M2-T1d/tools/Blocks.e2` read E2 for the sixteen scalar rows. Its comment left the callers of the
thirteen array rows to M3's readers, because such a caller is a record of M3 (`Linked.m3Ids`). But `Linked.compareScoped` still required,
for a record of M3 that both readings refuse, that every reason of the second reading not of M3 is in the trusted record. That includes
the `UNKNOWN_EXTERNAL` it wrote for every array row. Before the activation no active fixture had a refused caller of an array row, so the
gap could not show.

### The reader brought to E2's array rows

The comparisons are as strict as before, and one direction is new. Changed in `review/M2-T1d/tools/Blocks.java` and
`review/M2-T1e/tools/Linked.java`:
- `Blocks.e2` links eight rows in any caller: `fill` of `[I` and `[J`, and the six `copyOf`. None has a narrow parameter, so items 1 and 2
  decide them.
- `Blocks.e2` links the four narrow fills in a caller that the scan refuses (L19: "(a) to (c) alone"). It counts the scan as refusing
  when this reading gives a reason that only the scan gives and that it reads as the text does today (`Blocks.SCAN_CODES`: FLOAT,
  MONITOR, EXCEPTION_HANDLER, INVOKEDYNAMIC).
- `arraycopy` never links here. So in such a caller it stays `UNKNOWN_EXTERNAL`, which E2 item 3 requires.
- Some links need what M3 adds: an `arraycopy` needs step 3's analysis types, and a narrow fill in another caller needs 3.2.3 on M3's
  block form. These are `Blocks.undecided`. `Linked.compareScoped` leaves their `UNKNOWN_EXTERNAL` out on both sides
  (`Linked.undecidedJdk`), as it already does for one of a callee of M3 or M4 (`Linked.undecided`, the M4-T2a reviewer step).
- New: `compareScoped` refuses a trusted record of M3 that has `UNKNOWN_EXTERNAL` at a call the second reading links by E2, scalar
  rows included (`Linked.E2_LINKED`). Before, a record of M3 was read one way only, so the golden's FLOAT alone was not checked at all.
- `Linked scoped` (new mode) runs the second reading against given documents.

**What changes on the goldens.** I scanned the 1,785 IR goldens against their class files (ASM, scratch). They hold 472 calls of an
admitted array row: 428 in lifted records and 44 in refused ones. All 44 are in fixtures activated at `41f05f21`. So no comparison on a
golden judged before the activation changed. Of the 44:
- The second reading **decides 10**:
  - the fill of `floatFill`, under javac and ECJ (now linked);
  - eight `arraycopy` calls in callers that the scan refuses: `syncCopy`, `floatCopy` and `handlerCopy` under javac and ECJ, and
    `JdkRefusedUnverified`'s `lenAfterCopy` and `underflowAfterCopy`.

  Removing the `UNKNOWN_EXTERNAL` from each of the eight copies of a golden fails the judge (scratch).
- It **leaves 34** to other checks. Removing the `UNKNOWN_EXTERNAL` in each kind passes the judge (scratch):
  - the eighteen `JdkArraycopyMixed` calls (javac, ECJ, kotlinc) and the three `JdkArraycopyRows#copyRefs` calls: refused by 7.1 alone,
    so the link needs analysis types;
  - `JdkRefusedRaw#deadAfter`: step 2, which Relift2 does not reach once its own step 1 has refused the method's arrays;
  - the twelve narrow fills of `JdkNarrowArgsRaw`: (d) on M3's block form.

  Their headers judge them (`achates evidence`, fixture-format 3.2), and review/M5-T2c section 8 also judges `deadAfter`.

### Filed

- **review/M2-T6a check 3**:
  - Two plants on `JdkRefusedCallers`: an `UNKNOWN_EXTERNAL` at `floatFill`'s fill (javac), and `syncCopy`'s `arraycopy` linked (ECJ).
  - Each must be reported by the IR's second reading itself, with its message pinned, and not only by the Lean.
  - The reader before this step misses the first: it accepts the planted `UNKNOWN_EXTERNAL` at the fill.
- **review/M2-T1e `E2Rows.asm`** (no fixture marker; `expected/E2Rows.ir.json` is the trusted document, checked by hand against 7.2,
  L19 and 7.1, offsets included). It holds:
  - the thirteen admitted array rows in FLOAT and MONITOR callers: every fill and `copyOf` gives the caller's own reason alone, and
    `arraycopy` gives it plus `UNKNOWN_EXTERNAL` at 5;
  - `fillThenUnknown`, refused by 7.1 alone (`Math.floorMod`): its fill still links;
  - `fillBInt`, `copyMixed` and `copyInts`: undecided links (`copyInts` is lifted).

  Check 1 compares the document with the second reading. Check 5 plants five errors in copies of it (`Linked scoped`, one JVM), and
  the second reading refuses each.
- **review/M2-T6a `reads`**: the fixture list again, by its own recipe (146 more `fixture` lines). This is not a finding. The deep tier's
  proof copies only the declared fixtures' class files. With the old list, `scripts/gate.sh --prove-reads M2-T6a` failed with 134
  "no build output" failures, on fixtures written or activated since 2026-10-08, this activation's among them. With the new one it
  passes (`passes with only what it declares`, 96.6 CPU s, load 15.5 at its start). An affected deep (`AFFECTED=1`) skips review sets, and so it
  would not have shown.

### Runs (alone, in the foreground, one at a time, on `06b8cf19` plus these changes)

| Set | Result | CPU s (user + sys) | Wall s | Load (1 min) |
|---|---|---:|---:|---:|
| review/M2-T6a | all ok, 28 checks: 1,577 goldens judged, 84 missing (listed), 0 failures; 15 plants reported | 27.9 | 29.8 | 22.9 → 20.2 |
| review/M2-T1d | all ok, 32 checks | 32.4 | 34.4 | 19.9 → 21.4 |
| review/M2-T1e | all ok, 29 checks (E2Rows and its five plants among them) | 29.5 | 24.6 | 20.9 → 20.5 |
| review/M4-T16d | all ok: 72 probe documents, 0 failures; plants16d 0 failures; power-heap ok | 25.8 | 30.8 | 19.8 → 21.9 |

`/sys/fs/cgroup/cpu.stat` `nr_throttled` read 0 before the first run. There was no gate, as asked. `make t0` runs in the commit hook.

**Other sets that read the newly active fixtures through this reader: none.** `Linked.second` and `Blocks.satisfied` are compiled by
review/M2-T1d, M2-T1e, M2-T2b, M2-T6a, M3-S1 and M3-D2spike:
- M2-T6a alone walks the golden tree (`tests/fixtures/{java,kotlin,review}`), and so reads the activated M5-T2c, F1b and F1c fixtures.
- M3-S1 and M3-D2spike run M2Goldens on `EmitShapes.java` and `D2Shapes.java` alone. Their goldens are judged by M2-T6a's run above
  unchanged.
- M2-T1d, M2-T1e and M2-T2b judge their own files. M2-T1d also judges M2-T1a's files and the `m2-` examples.
- M4-T4b compiles only `M2-T1d/tools/Gen.java`.
- M2-T2a's `Structure.java` has its own copy of the M3 scope, with no E2.
- review/M1-S1's `Goldens.java` is another reader (Relift, M1), and it passed in the stopped gate.
- The stopped gate did not reach 41 sets, review/M3-S1, M5-T2b and M5-T2c among them, and they are not run here. M3-S1 compiles the
  changed tools as M2-T6a does, and judges `EmitShapes.java`, which M2-T6a's run above judged with them (checks 1 and 4).

**N15** (wording; not a finding). E2 item 2's "A narrow fill argument ... is proved in range by 3.2.3 on L19's block form" could be read
as a requirement in every caller. A FLOAT or MONITOR caller has no block form, so on that reading its narrow fill would be
`UNKNOWN_EXTERNAL`. Read with L19's "(a) to (c) alone" and E2's last line ("A row with an unlinked narrow argument remains unknown for
that caller"), the text links it, and so does the product: a scratch probe gave a FLOAT and a MONITOR caller of `fill([BB)V` with a raw
`int` their own reason alone. `E2Rows` pins that reading. A clause such as "for a caller that steps 1 to 3 let through" in item 2 would
close the question.

## Reviewer step before round 4 (reviewer, 2026-10-10)

`plan/M5-tasks.md`, M5-T2c, "Round 4", step 4b: the reviewer's own set brought to the closed form. This is not a round and gives no
verdict: the status line above stays. Run on `41c5e239` (step 4a: `analyzeRefused` and the lazy lookup deleted, E2 3 reads step 3's
frames alone, the two paragraphs in `docs/ir-spec.md`).

**The property** (my reading of the two paragraphs). A method that step 1 or step 2 refuses is not analysed. Its record is its own
reasons of steps 1 and 2, plus what 7.1 gives its calls. An `arraycopy` in it never links, whatever its operands, so 7.1 adds
`UNKNOWN_EXTERNAL:java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V` at that instruction, once for each call. With
nothing analysed, that record and whether the run writes it depend on the bytes alone. They do not depend on the tool JVM's stack, heap
or compiler (PLAN 2.2), or on what an analysis would have cost.

### What changed in `review/M5-T2c`

Every comparison is as strict as before, or stricter:
- **Section 8** (F2's files):
  - `JdkRefusedCallers.java` (javac, ECJ) and `JdkRefusedRaw.asm`: each arraycopy caller's header is now its own reason plus
    `UNKNOWN_EXTERNAL`, with the call's id as the detail, so another `UNKNOWN_EXTERNAL` does not pass. Before, the header had the own
    reason alone. The comments now give round 4's reading.
  - The three controls (`fill` and `Math.abs`) are unchanged: their own reason alone.
  - New: `achates fixtures ir` on both files, and `tools/sites2c.py` against `javap -sysinfo -c -p -s` of the built classes. In all
    10 records, the arraycopy's `UNKNOWN_EXTERNAL` is at the call's `invokestatic`, once, and nowhere else.
- **Section 9** (F4's): unchanged. It passes as it is (3 of 3).
- **Section 10** (F5's):
  - `tools/Resources2c.java` adds `DeepDefaults3000`, the depth at which round 3's lookup flipped from run to run.
  - Each run is one `achates extract` of `DeepDefaults`, `DeepDefaults3000` and `WideLocals`: five runs under the set's JVM, `-Xint`,
    `-Xss16m`, `-Xmx64m` and `-Xmx512m`, and four runs of the same command with no JVM option.
  - Every record must be MONITOR and `UNKNOWN_EXTERNAL` of the arraycopy, at javap's offset. The nine documents must be
    byte-identical.
  - `-Xmx64m` must now write the document. Round 3 accepted that document or none, but with no analysis of a refused caller, nothing
    needs frames for 65,535 locals.
- **Section 11** (new, N10's check). `Resources2c` writes:
  - `JsrCopy`: 8,000 `jsr` sites to one subroutine, then the arraycopy;
  - `JsrPlain`: the same with no arraycopy;
  - `JsrOne`: one site and the arraycopy. HotSpot runs it, which checks the shape.

  The checks:
  - The records are MONITOR, 8,000 `UNSUPPORTED_INSN:jsr` and `UNSUPPORTED_INSN:ret`, and for `JsrCopy` also the arraycopy's
    `UNKNOWN_EXTERNAL` at javap's offset.
  - Each listing is extracted once, and its CPU seconds (user + system) are compared within the one invocation: `JsrCopy` may take at
    most twice `JsrPlain`, and `JsrPlain` at most three times `JsrOne`, so neither is analysed.
  - No time is pinned. Each run ends at 20 times `JsrOne`'s wall time, 10 s at least, so that an analysis cannot hold the set for
    minutes.
  - The set does not need `TIMED_REVIEW_SETS`: the judgement is a ratio of CPU seconds within one run, and the limit is relative to a
    run made moments before.
- `run.sh --plant <classes>` runs every `achates` command with planted classes first on the install's class path (power, below).
  `tools/sites2c.py` is the `at` oracle.

**On the branch** (`run.sh .`, alone): **all ok, 231 checks**, 32.4 user + 3.8 sys = 36.2 CPU s at load 18. Before this step, the
unchanged set gave 216 ok and 6 FAIL, all in sections 8 and 10, as step 4a's note says (26.9 CPU s).
- Section 8: evidence 10 of 10 pass. The 7 arraycopy callers have the `UNKNOWN_EXTERNAL` at javap's offset (5); the 3 controls have none.
- Section 10: all nine documents are byte-identical. The arraycopy is at 64805, 36005 and 610.
- Section 11: `JsrOne` 0.58, `JsrPlain` 0.70 and `JsrCopy` 0.75 CPU s. In the five runs of the set where `JsrPlain` is not analysed
  (the branch and four of the plants), at host loads between about 13 and 32, `JsrPlain`/`JsrOne` was 1.21 to 1.35. On the branch,
  `JsrCopy`/`JsrPlain` was 1.07.

**Power.** Plants are compiled from `git show <commit>:frontend/lift/src/main/java/achates/lift/{Lifter,TypeAnalysis}.java`, or from the
current two with a change, and run with `run.sh --plant`. Each fails:

| Plant | Fails |
|---|---|
| round 3's lifter (`85556a9a`: `analyzeRefused` takes `StackOverflowError`/`OutOfMemoryError` as no type) | 14: section 8 (the 7 arraycopy callers linked); section 10: MONITOR alone under `-Xint` and `-Xss16m`, and with no JVM option `DeepDefaults` is `UNKNOWN_EXTERNAL` in runs 1 and 2 and MONITOR alone in runs 3 and 4; section 11: `JsrCopy` ended at the limit (14.2 CPU s against 0.74) |
| round 2's lifter (`41b956fb`: the lazy analysis, its failure the tool's) | 15: sections 8 and 9; section 10: no document (`StackOverflowError`) under the set's JVM, `-Xmx64m` and all four runs with no option, MONITOR alone elsewhere; section 11 |
| round 3's planted copy (the lookup on a 256 MiB thread, a `VirtualMachineError` rethrown) | 15: section 8; section 10: MONITOR alone everywhere, no document under `-Xmx64m`; section 11 |
| step 4a's lifter plus an analysis at a refused caller's arraycopy, its result and failures dropped (no record changes) | 2, in section 11: `JsrCopy` ended at the limit (8.6 CPU s against 0.73) |
| step 4a's lifter plus an analysis of every method that steps 1 and 2 refuse, result and failures dropped | 3, in section 11: `JsrPlain` 22.4 CPU s against `JsrOne`'s 0.57; both 8,000-site runs ended at the limit |

**Other sets.** No other set pins a refused caller's `arraycopy`, so none is brought or named.
- I searched the review sets' pins and tools for `arraycopy`. The second readings (M2-T1a's `Relift2`/`Spec2`, M2-T1d's `Blocks`, M2-T1e's
  `Linked`) read E2 for the sixteen scalar rows only: a caller of an array row "is a record of M3 and not this reading's to decide".
- M5-T2a's probes pin the G reading, and `ZBool`, an unrefused method in a class that does not verify.
- M4-F4's are the own patches.
- The reviewer step before round 1 (`c74e79c3`) pinned the lifter before F2's repair, which already reads E2 3 as the closed form does.
- `review/M5-T2a` alone on `41c5e239`: ok, 80 checks.

### Notes

These are for round 4 and the architect. None is a check of the set.

**N12** (`main`'s code, outside this diff). It bears on round 4's question "do the two paragraphs say what the lifter does?", and on
M5-T2-f1.

L38's flow (`STATIC_ARRAY_WRITE`: "a forward flow on the bytecode of the method, over the reachable instructions") is ASM's `Analyzer`
over the method, with an interpreter of the project's (`Statics.writes`). Step 1 runs it for every method with a `getstatic`, refused or
not (`Refusal.staticArrayWrites`), and `Analyzer.analyze` runs `findSubroutines` for every method (`docs/notes/m5-t2c-closed-form.md`,
section 2). Two statements need a narrower reading of "analyses" than "runs an analysis of any kind" to be true of this flow:
- the new L12 sentence "nothing else in the lifter analyses a method";
- the decision's "no analysis meets `jsr`, `ret` or an exception table".

Probes: `java Resources2c --l38 <dir>`, then `achates extract` under the set's JVM options. Each method is `synchronized` and does
`getstatic review/<class> A [I`.
- **Cost** (N10's, at step 1): `StaticJsr1000` takes 2.9 CPU s and `StaticJsr2000` 18.4 CPU s; `JsrPlain` (8,000 sites, no `getstatic`)
  takes 0.7. All are refused: MONITOR, `UNSUPPORTED_INSN:jsr`, `:getstatic` and `:ret`.
- **Stack** (N11's family): `StaticDeep` is 5,400 chained defaults with the `getstatic`.
  - Under the set's JVM, `-Xint` and `-Xss16m` its record is MONITOR and `UNSUPPORTED_INSN:getstatic`.
  - With no JVM option, the tool stopped in 2 runs of 2: "internal error: java.lang.StackOverflowError", exit 2.
  - M5-T2-f1's design says "A refused method is not analysed ... So J1 to J5 bound step 3 and the reader". Its J1 does put step 1 on the
    thread, but its J2 audit and J3 measurements should also cover this flow.
- **Failure** (F4's pattern, at step 1):
  - `StaticBad#good` stores into the static array (`getstatic`, `iconst_0`, `iconst_1`, `iastore`). Its record: MONITOR,
    `UNSUPPORTED_INSN:getstatic` and `STATIC_ARRAY_WRITE` at 5.
  - `StaticBad#bad` is the same plus a `pop` of an empty stack, which makes a class that HotSpot rejects. Its record: MONITOR and
    `UNSUPPORTED_INSN:getstatic`, with no `STATIC_ARRAY_WRITE`, because `Statics.writes` returns no writes when the `Analyzer` throws.
  - L38 reports `STATIC_ARRAY_WRITE` at each store through a static among the reachable instructions, and L12 refuses "with its reasons,
    whether or not its class verifies". So a failure of an analysis reaches a refused record here.

The branch changes none of this: `Statics.java` and `Refusal.java` are `main`'s. There are two readings:
- If the paragraph means L1's analysis, its "analyses" needs that word.
- If it means every analysis of a method, `main`'s lifter does not do what it says.

**N13** (the place of the first paragraph). The new paragraph splits "The verifier comes first". The sentence after it, "That includes
the type rows of section 7 (step 3), which read the analysis: ...", referred to "A method that this section refuses is refused, with its
reasons, whether or not its class verifies". It now follows "So no failure of an analysis, and no error of the tool's JVM in one, reaches
that record". So "That" reads as extending that claim to the type rows, and two sentences later the text says the opposite for them: "If
the analysis throws on such a class, ... that is the failure of the tool". Step 4a placed the paragraph as the plan says. A word from the
text's owner would mend it.

**N14** (correcting round 3's N10). HotSpot does not verify the 8,000-site class "at once":
- In a fresh loader, loading and running `JsrCopy` takes 3.6 CPU s and `JsrPlain` 3.8 CPU s (version 49's verifier; 13 to 16 s wall at
  load 32).
- The test assembler takes about 2 s on each.

So section 11 runs only `JsrOne` in HotSpot. The lifter's cost is still the one N10 measured.

No gate, as the step says. `make t0` runs in the commit hook.

## Review, round 3 (reviewer, 2026-10-10): rejected (three rounds)

Judged on `85556a9a` with the round-3 set committed (`3e3cf61c`): builder-trusted's `2875e31d` and `edbe9845` (F4:
`TypeAnalysis.analyzeRefused`, the lookup attempted once per caller in `Lifter`, `RefusedCallAnalysisTest`), the builder's merge of
main (`12f20078`, `ef9eb4f4`, `2b1a872b`) and the test writer's `85556a9a` (N5, N6). No `docs/promise/**` change on the branch against
main, no new `assumes` word, and no golden or stored evidence result changed since round 2.

**The property** (round 2's, for the repaired lookup). A caller that steps 1 and 2 refuse keeps its own reasons, and 7.1 adds
`UNKNOWN_EXTERNAL` exactly for its calls that E2 does not link. E2 3 links an arraycopy when the analysis types of the two operands are
one primitive array type. When the analysis fails on the class's bytes, there is no type and no link, and the run goes on (L12: such a
method "is refused, with its reasons, whether or not its class verifies"). A method that steps 1 and 2 let through still fails the
tool when its analysis throws. As everywhere in the tool, the document is a function of the input (PLAN 2.2: "the same input always
produces byte-identical output").

### F4 against its fix

`analyzeRefused` runs the analysis and the StackMapTable check in one catch. The lifter calls it only when `frames` is null, which
means steps 1 and 2 (and the class-loading rows of L31/L32) gave a reason. It calls it once per caller and uses a frame only when the
stack holds five entries. Section 9 passes unedited (3 of 3), and the whole round-2 set passes unedited (216 checks, 20.5 + 2.6 CPU s).
L12's failure is not hidden: in F4's class without `synchronized` on `lenAfterCopy`, `achates extract` still stops (exit 2, "the
method does not verify", no document). The refused method beside it, extracted alone, is MONITOR with its arraycopy linked. The
`frames != null` guard keeps `analyzeRefused` away from every method that step 3 analyses.

### Round 3's finding

**F5** (`run.sh` section 10, `tools/Resources2c.java`). `analyzeRefused` also catches `StackOverflowError` and `OutOfMemoryError`. These
are the errors of the tool's JVM, not of the class. It answers them "no type", so the document depends on the JVM's stack, heap and JIT.
The tool writes two version-49 listings, each a `synchronized` `copyAfter([I[II)V` that copies its two `int[]` parameters, and HotSpot
verifies and runs both (`dst[0] = 7`):
- `DeepDefaults` has 5,400 `lookupswitch`es whose defaults chain (65,025 bytes of code). ASM's `findSubroutine` visits a default by
  recursion.
- `WideLocals` stores to local 65,534 and then runs 600 `nop`s. ASM keeps max_locals + max_stack values for each reached instruction.

E2 3 links both arraycopies (`[I` and `[I`), so each record is MONITOR alone. On the branch:
- `DeepDefaults` under the set's JVM is MONITOR + `UNKNOWN_EXTERNAL:java.lang.System#arraycopy(…)`. Under `-Xint` and `-Xss16m` it is
  MONITOR alone.
- `WideLocals` under `-Xmx64m` is the `UNKNOWN_EXTERNAL` document. Under `-Xmx512m` and the default heap it is MONITOR alone.

With no option at all, one command on a 3,000-level copy of `DeepDefaults` wrote the `UNKNOWN_EXTERNAL` document in 2 of 4 runs.
The JIT decides where the stack overflows, so this is the nondeterminism that PLAN 2.2 forbids (byte-identical `extract`), not only a
dependence on options.

The text already rules on the tool JVM's errors where its other analysis of input bytes can exhaust the JVM (L38.4): "A
`VirtualMachineError`, including an `OutOfMemoryError`, `StackOverflowError` or `InternalError`, ... is **tool failure**, ... never a
reason code". That paragraph pairs the rule with a thread whose stack bounds the work. Here a `VirtualMachineError` becomes a reason
code.

The repair is the builder's. One route: the lookup runs on a stack that covers the 65,535 bytes of code (the recursion's depth is
bounded by them), and the JVM's errors stop the tool. The other: a text that says otherwise. A planted `analyzeRefused` passes all five
checks: it runs the analysis on a thread with a fixed 256 MiB stack and rethrows a `VirtualMachineError`, giving MONITOR under the
set's JVM, `-Xint`, `-Xss16m` and `-Xmx512m`, byte-identical, and no document under `-Xmx64m`. Not unsound: either way the caller has
no model. But the document, the manifest and the template entry change from run to run.

**What did not break** (besides the above):
- 14 refused callers that javac and ECJ compile, each copying two `int[]`, all link their arraycopy, so the analysis and the check
  succeed: a multi-catch, try-with-resources, a `String` switch, an enum switch, a pattern switch, a lambda, a string concatenation, a
  `synchronized` block with two copies, `float` and `double` slots, an `instanceof` pattern, a null-or-`int[]` join, `finally`, a
  handler in a loop, and a join of `double[]` and `float[]`.
- An unrefused method whose analysis fails still fails the tool (the CLI check above). The builder's note says
  `RefusedCallAnalysisTest` covers two arraycopy sites before a failure; I did not read or rerun that test.
- A StackMapTable disagreement in a refused caller gives no type, the route round 2 suggested. N7's major-50 question stays M5-T1-f1's.

**Notes.**
- **N10** (architect). The lookup has no time bound, so it can take minutes. It is the first analysis to meet `jsr`/`ret` (step 1
  always refuses them), and ASM's subroutine handling is superlinear. Take one subroutine called from n `jsr` sites, in a `synchronized`
  caller with an arraycopy. HotSpot verifies it at once. `achates extract` takes 0.8 s at 250 sites, 1.1 s at 500, 3.4 s at 1,000 and
  more than 300 s at 8,000 (24 KB of code). The same listing with no arraycopy takes 0.87 s. Plain ASM `Analyzer` with `BasicVerifier`
  takes 0.19 s, 0.43 s and 110 s on these classes, so the cost is ASM's, and the project's interpreter adds to it. javac up to 1.4
  wrote one `jsr` per exit of a `try`/`finally`. The builder's audit proves termination and states no time bound, and no text gives the
  lifter one, so this is not a fixture. If E2 3's lookup in a caller with `jsr` is to stay, `achates scan` on old jars pays this.
- **N11** (architect, outside this diff). The step-3 analysis has the same stack dependence, and it fails loudly. An unrefused copy of
  the 3,000-level method failed the tool in 1 of 3 runs ("internal error: java.lang.StackOverflowError", exit 2) and lifted in the
  other two. At 5,400 levels it fails every time. This is M3/M4 code, and PLAN 2.2 applies to it too.
- N5 and N6 are fixed (`85556a9a`): the B2 sentence is on `KtIntrinsicsCheckNotNull`'s row, and `copyOfCall` has `milestone: M5`.
  review/M3-T3c passes alone with them (34.5 CPU s).

**The gate** (one foreground `make gate` on `3e3cf61c`, started 01:36:49Z): **FAILED at the wall-clock limit, 1805.5/1800 s, exit 2**.
The host's load rose from 13 to between 46 and 58 during the run (other sessions, a deep run); the probe's factor read 1.00 to 1.10.
The tier printed no table ("C=unavailable f=unavailable"). The rows below come from its retained background records (`.start`,
`.done`, `.cpu`; CPU per step's processes; start relative to the first background step).
- Every step that finished passed, and every finished review set used under 60 CPU s.
- The limit ended four steps:
  - The build of generated code: 37.3 CPU s in 1514 s; its output prints only at its end, so its progress is not shown.
  - review/M4-T4b: still printing checks at 02:06:33.
  - review/M1-S1: 2.1 CPU s, started 52 s before the limit.
  - review/M3-T12: running, its output 13 s old.
- Memoized: M0-T3b, M0-T4, M0-T5, M0-T6, M1-T1a, M1-T3, M2-T3a, M3-T16b, M5-T2b, M5-cpubudget.
- Not started (52), among them review/M5-T2c (its result alone is above: 3 FAIL, 219 ok, 27.5 CPU s), goldens, evidence, conformance,
  the differential, near-miss, the JDK closure and check-roles.

The foreground part (install, fixture lint, build and list, the forbidden-keyword check, the mutation self-test, check-promise) passed.
Not rerun.

```text
background step                                            result                      wall s   CPU s   start s
lake build AchatesExec AchatesProof conformance            ok                             0.2     0.1       0.0
gradle build                                               ok                            11.0     0.9       3.6
coverage rule (achates coverage)                           ok                             4.5     1.7      12.9
licenses of the public fixtures (achates licenses check)   ok                             7.6     4.4      12.9
build of generated code                                    ended at wall limit (124)   1514.4    37.3     282.0
determinism check (extract, lean twice, cmp)               ok                           250.1    57.6     282.2
review fixtures: M3-T4a                                    ok                           236.0    53.3     282.5
review fixtures: M3-D2spike                                ok                           124.1    41.3     283.0
review fixtures: M2-T2b                                    ok                           144.3    32.2     408.2
review fixtures: M2-T3b                                    ok                           276.6    49.6     520.0
review fixtures: M4-T8e                                    ok                           311.4    31.8     532.5
review fixtures: M3-R2                                     ok                           706.2    54.5     554.5
review fixtures: M1-T6                                     ok                           504.6    41.5     798.3
review fixtures: M4-T4a                                    ok                           507.5    37.5     845.2
review fixtures: M2-T1a                                    ok                           194.4    33.1    1264.3
review fixtures: M4-T2b                                    ok                           447.1    35.8    1303.6
review fixtures: M3-T12                                    running at the limit            -       -     1353.2
review fixtures: M4-T4b                                    ended at wall limit (124)    337.6    18.5    1459.2
review fixtures: M1-S1                                     ended at wall limit (124)     42.3     2.1    1753.4
total FAILED, wall-clock limit wall=1805.5 limit=1800 C=unavailable f=unavailable Q=unavailable S=unavailable tier=gate
```

**Verdict: rejected (three rounds).** F4 is fixed and its check passes. F5, a filed fixture, fails against the branch: the repaired
lookup turns the tool JVM's own `StackOverflowError` and `OutOfMemoryError` into a reason code, so `extract` of a class that HotSpot
verifies gives different documents from run to run. This is the third round without agreement (PLAN 11.8), so the current version
stays (`main`). M5-T2c's work goes back to the person and the architect with F5, and N10 and N11 for the text.

## Review, round 2 (reviewer, 2026-10-09): rejected

Judged on `41b956fb` with the round-2 set committed (`196af6de`): the builder's `24a73a22` (F1, F3, B3), the test writer's `7a076369`
(B2) and builder-trusted's `41b956fb` (F2, B1). No `docs/promise/**` change, no new `assumes` word, no golden changed in the three
commits (the four evidence results of B1 are stored results, each with the reason the request gives).

**The property** (as in round 1, and for this round's lifter change): a caller that steps 1 to 3 refuse keeps those reasons, and 7.1
adds `UNKNOWN_EXTERNAL` exactly for its calls that E2 does not link; for `System.arraycopy` E2 3 decides by the analysis types of the two
operands. L12: such a method "is refused, with its reasons, whether or not its class verifies"; the tool fails only for a method that
would otherwise be lifted (after the verifier) and for an analysis that the type rows of step 3 read.

### Each round-1 item against its fix

- **F1** (`LeanCommand` and `LeanPackage.write(Path, Emitted, Path)`): `achates lean` now writes through `Emitted.writeTo` (CREATE_NEW for
  the template) after it drops the files whose bytes are already there; the map overload stays for tool-owned output (`fixtures lean`,
  `GoldenIr.writeLean`, the differential's packages: N3). Section 7 passes: a user's file and an earlier generated template are kept byte
  for byte. Read in the code: an emission with no template leaves an old one (kept), equal bytes are not written again, a missing
  directory is created by `writeTo`; no other CLI command writes a user's output tree.
- **F2** (`Lifter`: E2 3's frames for a caller that steps 1 and 2 refused, computed lazily at the first admitted arraycopy site):
  section 8 passes (10 of 10 judged methods: MONITOR, FLOAT, EXCEPTION_HANDLER and the dead-code caller keep their own reasons alone;
  the controls pass). The fixed lifter on eight real jars of the install (`asm`, `asm-tree`, `-analysis`, `-commons`, `-util`, `picocli`,
  `jackson-core`, `jackson-databind`; 10,190 methods by `achates scan --all`), and the pre-fix one (`7a076369`'s `Lifter.java` first on
  the class path) on `asm` and `jackson-core`: the arraycopy of 9 refused callers there now links (one `UNKNOWN_EXTERNAL` fewer each,
  one near-miss more), nothing else moved, and no failure comes from the analysis (every failure is a class that cannot be linked
  without its jar's dependencies, or a name that starts with `_`, as before). **But** the
  analysis now runs on methods that never met it, and in a class that HotSpot rejects it can throw: **F4** below.
- **F3** (`scripts/build-generated.sh`: exact module names from `lean/AchatesExec.lean` and `lean/AchatesExec/**`, and the testing.md §7
  row): `run.sh --deep` builds Calls2's package (Funs imports `AchatesExec.Jdk.Math`); the self-test admits the five Jdk modules and
  refuses `AchatesExec.Jdk.Missing`, `AchatesExec.Jdk.Math.Extra`, `AchatesExecPretender`, `AchatesProof.FixpointCheck` and
  `Conformance.Main`. The library is `globs = ["AchatesExec.*"]` in `lean/lakefile.toml`, so every file the check admits is the library's.
  The gate's step run alone afterwards (`JOBS=3 bash scripts/build-generated.sh`, the gate's command, on the committed set):
  **ok**, "1280 package(s), 103 with a recorded pass, 1177 built with no warning, each executable lists its registry", the planted
  failures caught, the self-test all ok; so Calls2's, Nops's and KtIntrinsicsCheckNotNull's packages with `AchatesExec.Jdk.<Class>`
  imports build. It took 5097 s wall at load 7 to 41: the script is in every package's memo key, so the first run after F3 rebuilds
  all 1280 (note N9).
- **B1** (`41b956fb`, four stored evidence results): exactly the seven method entries round 1 named (Calls2's viaJdk, viaVia, cyc1, cyc2
  ACCEPT with passing `diff+monitor`; IrreducibleCaller's intCallee loses only `UNKNOWN_EXTERNAL:Math.abs`; Nops's usesMaxOf and
  KtIntrinsicsCheckNotNull's copyOfCall ACCEPT). review/M3-T6 passes alone (81 s).
- **B2** (`7a076369`): copyOfCall is ACCEPT `diff+monitor`, derived from 7.2 E1/E2, L19/L29 and 5.2 as its comment says; review/M3-T3c
  passes alone (139 s). Notes N5, N6.
- **B3** (`24a73a22`, four own patches) and **the re-pin** (review/M4-F4 holds these pins, `PIN_SETS` of review/M3-T18): read against
  their entries in `mutation/catalog.toml`. `own-off-alias-args` deletes the one call of both clauses, rule 4's effects stay;
  `own-off-alias-args-both-written` changed context only (pin unchanged); `own-alias-args-receiver-skipped` removes position 0 from a copy
  of the refs given to `independence` for a lifted callee with a receiver, which equals the M4-F4 patch's `k == 0`/`j == 0` skips because
  rule 3a's `alias()` runs inside the same two loops, and the effects keep the original refs (a JDK row is static and keeps every ref);
  `own-alias-args-read-only-rejected` reads the types from `params` and now also rejects `arraycopy(a, i, a, j, n)` (its loop runs before
  5.2's exception: stricter, the entry's direction). M4-F4's `plant4` (14 variants) and `probes4` (the own table) pass unchanged with the
  re-based patches; `patches4.py`'s readings, `expected/changed-lines.sha256` and `expected/patches.tsv` (receiver-skipped: 4 added,
  1 deleted) are re-pinned; two wrong re-bases (position 0 removed from the refs the effects read; position 1 removed) are each seen.
  review/M3-T18 and review/M4-F4 pass alone (`--prove-reads M4-F4` too).

### Round 2's finding

**F4** (`JdkRefusedUnverified.asm`, version 49, a class HotSpot rejects; `run.sh` section 9). `lenAfterCopy` (`synchronized`: MONITOR) and
`underflowAfterCopy` (a `float` parameter: FLOAT) copy two `int[]` with `System.arraycopy` and afterwards do what ASM's `Analyzer` refuses
(an `arraylength` of an `int`; a `pop` of an empty stack). Step 1 refuses both. `41b956fb` now runs `TypeAnalysis.analyze` for E2 3 in
them; it throws, and the `LiftFailure` stops the whole run: `achates extract` and `evidence` print `the method does not verify` and write
no document, so every other method of the run (here the control `lenAfterAbs`, MONITOR with `Math.abs`) loses its verdict too. Before
`41b956fb` (`7a076369`'s `Lifter.java` first on the class path) all three pass with the header's verdicts. L12 gives the tool's failure
for a method that would otherwise be lifted and for the analysis the type rows read; a method refused at step 1 or 2 "is refused, with
its reasons, whether or not its class verifies", and E2 3 says "if neither operand gives a unique one of these types, the call does not
link". The header is MONITOR + UNKNOWN_EXTERNAL, FLOAT + UNKNOWN_EXTERNAL and MONITOR. The builder's note ("Analysis failures retain
L12's tool-failure behavior") extends L12's list without text. The repair is the builder's choice: the lifter takes an analysis that
throws (or disagrees with the StackMapTable) for E2 3 in a caller that steps 1 to 3 refused as no type (the call does not link), or the
text adds E2 3's reading in such a caller to L12's failures of the tool (then this fixture and section 9 change with it). Not unsound
(the caller has no model either way), and narrow (a class that does not verify; a verified class gave no such failure in 10,190 methods
of eight real jars), but it is a whole-run failure that `main` does not have.

**What did not break** (besides the above): the round-1 set's 215 other checks, `--deep` (the differential and evidence of the three
ACCEPT fixtures, F3); a v52 copy of F4's class (the same failure; no frame is needed in straight-line code, so it adds nothing to the
fixture); a type error that ASM's verifier does not check (`ineg` of a reference after the call: `isSubTypeOf` is always true, so the
analysis succeeds and the call links, MONITOR alone, as the text gives); a `jsr`/`ret` subroutine in a refused caller (version 49:
MONITOR, `UNSUPPORTED_INSN:jsr`, `:ret`, the arraycopy linked); the StackMapTable forms that a refused method brings and a lifted
one never did: `uninitializedThis` at a join in a constructor of a throwable class (`super(c ? "x" : "y")`), `uninitialized(o)` of a platform class
(`new StringBuilder(c ? "a" : "b")`) and of an object class in a FLOAT caller (`new Box(c ? a : b)`), javac: each refused with its own
reasons, the arraycopy linked, no failure.

**Notes.** N5 (test writer): `tests/fixtures/CATALOG.md`'s B2 sentence went on the `KtIntrinsicsNoop` row, not on
`KtIntrinsicsCheckNotNull`'s. N6 (test writer): copyOfCall's part keeps the file's `milestone: M3` while its ACCEPT holds from M5 (the
reviewer step gave Calls2's, Nops's and IrreducibleCaller's moved parts `milestone: M5`); no check fails at M5. N7: at major version 50
the pinned JVM fails over to type inference, so a class with a StackMapTable that disagrees with the analysis verifies, and F4's failure
would hit a class HotSpot accepts; that is L12's major-50 question, M5-T1-f1's. N8: the M5-cpubudget rule is on `main`, not on this
branch; the gate below is judged by the branch's rule (`scripts/gate.sh` here). N9 (operator): `scripts/build-generated.sh` is in the
key of every package's memo, so the first gate after F3's change rebuilds all 1280 packages (5097 s alone at JOBS=3 here; this run
stored them in `$ACHATES_CACHE`, so a gate of the same script and `lean/` finds them); a merge gate on a store that lacks them would cut
this step at the budget.

**The gate** (one foreground `make gate` on `196af6de`): **FAILED over budget, 741.3/600 s, exit 2**: `gradle build` took 592.6 s (cpu
column 0.0: the Gradle daemon's) at host load 19 to 30 from other sessions; every step that finished passed. Not started, so cancelled
with it: the build of generated code, the golden IR, manifests and Lean, the determinism check, the differential, near-miss,
`evidence --all`, every review set and check-roles. By CLAUDE.md's rule it counts and is not rerun; the steps that judge round 1's
items were run alone afterwards (above: the build of generated code, M3-T3c, M3-T6, M3-T18, M4-F4, M5-T2c).

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.2        -        -
install the achates command                  ok                  0.6    595.3      0.4
achates fixtures lint                        ok                  1.7    592.5      0.9
achates fixtures build                       ok                  7.6    590.8      3.7
achates fixtures list                        ok                  2.8    583.0      1.2
no forbidden keyword in AchatesExec          ok                  0.1    580.0      0.0
mutation runner self-test                    ok                 12.0    579.7      3.9
make check-promise                           ok                  0.4    567.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2    596.7      0.0
gradle build                                 OVER BUDGET       592.6    592.5      0.0
coverage rule (achates coverage)             ok                  9.3    580.1      1.7
licenses of the public fixtures (achates licenses check) ok                 19.8    580.1      4.3
total                                        FAILED, over budget    741.3    600.0
```

**Verdict: rejected (round 2).** F1, F2, F3 and B1 to B3 are fixed and their checks pass; F4 (a whole-run failure of the analysis
that F2's fix runs in a refused caller of a class that does not verify) fails against the branch. Next: builder-trusted (F4, by the
lifter or by the text; with the text route the architect amends L12 and the reviewer changes this fixture), then round 3. The test
writer's N5 and N6 are notes.

## Reviewer step and review, round 1 (reviewer, 2026-10-09): rejected

Judged on `b134d430` (implementation `8617a7ff` and the import-collection simplification). The diff's trusted paths:
`frontend/ir` (`IrValidator`: V-CALL-2 with the rows, V-JDK-1/2; `JdkModels`), `frontend/lift` (`Calls`, `Closure`, `Lifter`,
`Translator`), `frontend/own` (`JdkSummaries`, `MethodAnalysis`, `OwnChecker`), `frontend/emit` (`Emitted`, `ExternalTemplate`, `Heap`,
`LeanEmitter`, `Translator`), and goldens: four IR/manifest pairs, ten Lean texts and 280 new templates, each with the reason the request
states (read: every changed record is a call that E2 links, its callers, or a refusal comment that loses that call's UNKNOWN_EXTERNAL).
No `docs/promise/**` change; no `assumes` word is new (review/M3-T3c writes all 1690 manifests again from the text: equal).

**The property.** A call that E2 of `docs/ir-spec.md` 7.2 links (the row, L19 (a) to (d), arraycopy's one primitive type) is a call of
the model `docs/naming.md` names, after the null check of each array argument and after the arguments are evaluated; the checker judges it
with the fixed summary of `docs/ownership.md` 5.2 (the equal-path exception of `System.arraycopy` alone), lists the row and its E3 body
closure in `externals` and not in `callees`, and the emitter writes the updated array back once at the destination's path; the JVM agrees
with the model. Every other platform call stays `UNKNOWN_EXTERNAL`, and 7.1 gives a refused caller its own reasons and an
`UNKNOWN_EXTERNAL` only for a call that is not so satisfied. A package with no JDK call is byte for byte today's. The external template is
the text's, and an existing one is never overwritten.

### The reviewer step (before round 1): the sets brought to E2

The builder's gate stopped at review/M2-T2b. Every set was run alone on the branch, and again after the step (67 sets, one at a time,
`run.sh .`). The step changes readers and pins only where the approved text moved them; no comparison is looser.
Per set (each README has a paragraph "M5-T2c reviewer step"):

- **Second readings of E2 (scalar rows).** review/M2-T1a: `Spec2` (V-CALL-2 takes an admitted row with no record; `jdkScalar` runs the
  sixteen scalar rows bit by bit from naming.md's "Behaviour on the pinned JDK", no JDK call), `Relift2.lift` (7.1 with E2: a Methodref,
  no record). review/M2-T1d: `Blocks.satisfied`/`e2` and its interpreter. review/M2-T1e: `Linked.second` with E2, `runSet` reads a `java/`
  owner as the image's (2.6). The array rows make a caller M3's, outside these M2 readers (their callers are judged by M3-T4a/M4-T4a
  and review/M5-T2c).
- **Pins and headers.** Calls2 (M2-T1a): viaJdk, viaVia, cyc1, cyc2 ACCEPT from M5 (`milestone: M5`; cyc1/cyc2 bounded like rec; line
  counts kept). `M2-T1a/expected/` stays the M2 reading: frontend/lift's and frontend/structure's `ExpectedDocumentsTest` read it as M3
  documents (`Dialect.M3`, no E2), so `Judge fixture` compares Relift2 without E2 with it and requires the reading with E2 to move exactly
  those four records (`Judge.MOVED_BY_E2`), valid, agreeing with the JVM; each equals the product's golden (M2-T6a). The section-11
  examples are read as M2's extraction (section 0); with E2 exactly `hyp` and `viaHyp` move. IrreducibleCaller (M2-T1e): intCallee
  `IRREDUCIBLE_CFG` alone from M5. Nops (M2-T2b): usesMaxOf ACCEPT from M5. IrreducibleCallee (M2-T2a, no marker): callsAbs ACCEPT from M5.
  The pins equal the branch's goldens.
- **Re-emitters.** Reemit (M1-S1) adds the `AchatesExec.Jdk.<Class>` imports to Funs's head (note N1) and naming's model names; Reemit2
  (M2-T6a) and Reemit3 (M3-T4a) write the scalar rows' calls, Reemit4 (M4-T4a) every row's (narrow conversions, an array read at its path,
  the one write-back of fill and arraycopy, copyOf's fresh result with a kept root). All 1690 goldens are again these readers' (M3-T4a:
  "goldens in full same 1690").
- **The template.** `M2-T6a/tools/JdkTemplate.java`, a second reading of IR 7.2 and naming.md, judges each golden's
  `JdkExternal_Template.lean` byte for byte or its absence (M2-T6a judges 72; review/M5-T2c all 280 and the 1410 packages without one).
  M5-F4's `headers5.py` takes the comment-only sixth file beside the five modules.
- **Manifests.** review/M3-T3c's `Manifests3c` reads 5.2: a scalar row is a terminal of the closure, `callees` the lifted targets only,
  `externals` with transitive callees and E3 closures; plants `external-dropped` and `jdk-as-callee` are seen.
- **Probes.** review/M5-T2a's extract lines: FakeMath's `Math.abs` is lifted (the class path's `java/lang/Math` is the image's); ItfAbs and
  NarrowFill's five stay `UNKNOWN_EXTERNAL`; ZBool's classes do not verify. review/M3-T6's probes call `Integer.sum` (unlisted) where they
  called `Math.abs`.

After the step every set passes alone except four whose cause is on the branch, outside the reviewer's paths (B1 to B3 below), and
review/M5-T2c (F1, F2). CPU alone at loads of 8 to 28: all under the cap (highest M3-R2 54.0, unchanged; M3-T4a 52.8).

**B1** (builder-trusted or triage, `tests/fixtures/expected/evidence/**`): the stored evidence results of four fixtures still hold the
pre-E2 verdicts, so review/M3-T6 and the gate's `evidence --all` fail: `javac/review/M2-T1a/Calls2`, `assembler/review/M2-T1e/IrreducibleCaller`,
`kotlinc/review/M2-T2b/Nops`, `kotlinc/kotlin/spec/KtIntrinsicsCheckNotNull`. `achates evidence --update` on them after B2.
**B2** (test writer): `kotlin/spec/KtIntrinsicsCheckNotNull.kt`'s copyOfCall header still says REJECT UNKNOWN_EXTERNAL; E2 admits
`Arrays.copyOf([II)[I` (review/M3-T3c's header check fails on it).
**B3** (builder, `mutation/patches/**`): the java-patch mutants `own-off-alias-args`, `own-off-alias-args-both-written`,
`own-alias-args-receiver-skipped` and `own-alias-args-read-only-rejected` no longer apply to `MethodAnalysis.java` (their `-` line is the
`independence(...)` call this diff changed), so review/M3-T18 and review/M4-F4 fail. Their re-base changes the patches' changed lines, so
the reviewer re-pins review/M3-T18's `expected/changed-lines.sha256` after reading them.

### Round 1

The set is `tests/fixtures/review/M5-T2c/` (waits with the JDK tasks; `run.sh` judges with `--with-waiting`). Alone: 212 ok, 3 FAIL,
21.4 CPU s; `--deep` adds the differential and evidence of its three ACCEPT fixtures (72 methods, both compilers, 12,598 rows, all pass)
and F3. `--prove-reads M5-T2c` gives the same result in a copy with only what `reads` declares.

**F1** (`run.sh` section 7). IR 7.2: "An existing file at the output template path is a user copy for preservation, including a previous
generated template: never overwrite it"; naming.md: "Preserve any existing file at the template output path byte for byte". `achates lean`
into a package that holds `JdkExternal_Template.lean` replaces a user's file (a `def` the user wrote) and a template an earlier run
generated (Escapes' entries, replaced by Recorded's). The trusted `Emitted.writeTo` keeps both (section 4 passes); `frontend/cli`'s
`LeanPackage.write` writes the template like a module. This is the builder step the request names (item 1); it fails until that lands.

**F2** (`JdkRefusedCallers.java` javac and ECJ, `JdkRefusedRaw.asm`; `run.sh` section 8). 7.1 refuses a caller with its reasons of steps 1
to 3 and `UNKNOWN_EXTERNAL` for each call "not so satisfied"; a call is satisfied when it "links to an admitted JDK row by E2". E2 3 reads
the analysis types of arraycopy's operands (L22, L30) and, unlike L19 (d) ("only for a caller that steps 1 to 3 of section 7 did not
refuse"), has no exception for a refused caller. The lifter reads those types only from step 3's frames, which it computes for a method
that steps 1 and 2 let through, so in a caller refused at step 1 or 2 an arraycopy of two `int[]` never links:
`syncCopy` (`synchronized`) is `MONITOR, UNKNOWN_EXTERNAL:java.lang.System#arraycopy(…)` where the text gives `MONITOR`, and so for
`floatCopy` (FLOAT), `handlerCopy` (EXCEPTION_HANDLER) and `deadAfter` (code after a return, step 2). `achates evidence --with-waiting`
fails these 7 parts; the controls (a `fill` and `Math.abs` in a FLOAT caller, `Math.abs` before dead code) pass. The template then asks the
user for a model of `System.arraycopy` at each such site (probe: one entry with three sites). Not unsound (the caller is refused either
way), but the document, the manifest and the template differ from the text. The repair is the builder's choice: the lifter reads the two
operand types for such a caller too, or the text says, as L19 (d) does, how E2 3 is decided for a caller that steps 1 to 3 refuse (then
these headers change with it).

**F3** (the reviewer's gate; `run.sh --deep`). The gate's "build of generated code" (`scripts/build-generated.sh`, line 201) takes only
`import AchatesExec|Types|Consts|Funs|Bridge`, so every package with a JDK call fails D7's check: Calls2, KtIntrinsicsCheckNotNull and Nops
("an import outside AchatesExec and the package (D7)"). D7 lets a generated module import the `AchatesExec` library's modules, and naming.md
("The package") gives Funs "from M5-T2c also the `AchatesExec.Jdk.<Class>` modules its calls need". `plan/M5-tasks.md` lists this gate step
under M5-T2c ("calls of models, the template") with its `docs/testing.md` §7 row. The builder's gate stopped before the step.

**What did not break** (each in the set, or noted):
- The three ACCEPT fixtures (javac, ECJ): 72 methods agree with the JVM and pass evidence: arraycopy with one array through one local, two
  locals of one binding, one row read twice, one fresh root, one deep row, a row whose index holds a division (overlap both ways); distinct
  constant rows and fields; fill through a row with an earlier alias; copyOf at equal and other lengths, moved into a row and a field,
  copies of copies; write-backs through a field step, a loop's function, a recursion, a switch, two- and three-level paths, an index with a
  parameter's length; narrow fill arguments by `i2b`, `i2c`, a `boolean` parameter, a constant, a `boolean` on the stack; a division or an
  array read in an argument throws before the null check; `null` before copyOf's size; a call after a certain null failure. The manifests
  (pinned, 72 entries) have 5.2's `reads`/`writes`, `externals` (with E3 closures, reachable or not) and lifted `callees` only.
- The test writer's F1b and F1c (57 waiting files, all compilers): 732 accepted methods agree with the JVM (129,159 rows) and
  `evidence --with-waiting` passes all 879 judged methods, the monitor witnesses included: every header of theirs agrees with the branch.
- The validator: 27 documents (7 valid; 20 each reported with V-JDK-1, V-JDK-2, V-CALL-1 or V-CALL-2 as the text names: checks missing,
  after the call or in an arm; constants 300 and -129; an `I` parameter; masks 255 and -1 for `B`; `i2c`/`i2s` for `B`; `ior` with 128; a
  T-local with an `iadd` or a dead 300; `dispatch`; `[I` with `[J`; four arguments; the blocked range fill; an unlisted method; a refused
  record with a row's id).
- The lifter's edges (pinned): null operands in every position and declared type, both null, `[Z`/`[B` merged on the stack (refused by
  the stack-entry row), `int[]`-or-`null` merged (NULL_ELEMENTS at its check), mixed, nested and nested-to-flat copies, one linked and one
  unlinked copy in one method, the range fill, `copyOfRange`, `Integer.sum`, `StrictMath.abs`, `Math.absExact`: no whole-run failure.
- The template: all 280 golden templates (617 entries) and the 1410 packages without one equal the second reading; `achates lean`'s
  templates of review/M5-T2a's Escapes, Recorded, Receiver and Template (with and without the user's class) equal it; six planted readings
  (no R, D without R, UTF-16 order, lower-case hex, no dedup, R on callers) are each seen; `Emitted.writeTo` keeps a user's and an earlier
  template.

**Notes.** N1: naming.md fixes neither the place of the `AchatesExec.Jdk.<Class>` imports among Funs's imports nor which class name
orders them (simple: `Arrays` first; binary: `java.util.Arrays` last); the emitter writes them after `import AchatesExec` by simple name, as
the readers now do. No golden has two. N2: "absent positions sort before present ones" is seen on no document the pipeline writes (every
UNKNOWN_EXTERNAL of a refused record has its `at`; a REJECTED entry's reason without one names a recorded callee). N3: F1's repair should
keep `fixtures golden --update` and `GoldenIr.writeLean`'s tree regenerating their templates (outputs, not user copies). N4: the product's
`ExpectedDocumentsTest`s read review/M2-T1a's `expected/` as M3-dialect documents; its pins stay M2's (as at M3, `changedByM3`).

**The gate** (one foreground `make gate` on `d87cf0ae`, the step and the set committed): **FAILED, 579.1/600 s, exit 2**, at the build of
generated code (F3). Host load 22 to 37 from other sessions; probe factor 1.00 to 1.08. Cancelled with it: review/M2-T2b, M3-R2, M3-T4a
(all three pass alone above) and the determinism check; no row for the other steps (conformance, goldens, the differential, evidence,
near-miss, the other review sets, check-roles). Not rerun.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.7        -        -
install the achates command                  ok                  0.5    594.7      0.4
achates fixtures lint                        ok                  1.8    591.4      0.9
achates fixtures build                       ok                 11.2    589.5      3.7
achates fixtures list                        ok                  5.0    578.2      1.3
no forbidden keyword in AchatesExec          ok                  0.2    572.4      0.0
mutation runner self-test                    ok                 14.1    572.1      3.7
make check-promise                           ok                  0.1    557.8      0.0
lake build AchatesExec AchatesProof conformance ok                  0.6    596.2      0.0
build of generated code                      FAILED (1)        121.4    152.1     35.5
gradle build                                 ok                245.7    591.4      0.9
review fixtures: M2-T2b                      cancelled             -        -        -
review fixtures: M3-R2                       cancelled             -        -        -
review fixtures: M3-T12                      ok                115.3    151.6     18.3     1.00     18.3   331/17451ms
review fixtures: M3-T4a                      cancelled             -        -        -
determinism check (extract, lean twice, cmp) cancelled             -        -        -
coverage rule (achates coverage)             ok                  7.9    572.9      1.7
licenses of the public fixtures (achates licenses check) ok                 23.7    572.4      4.3
total                                        FAILED            579.1    600.0
```

**Verdict: rejected (round 1).** F1, F2 and F3 fail against the branch, and B1 to B3 keep four sets and the gate's evidence step red.
Next on this branch: the builder (F1: `LeanPackage.write` keeps an existing template, with N3; F3: `scripts/build-generated.sh` takes
`import AchatesExec.Jdk.<Class>` in Funs, with its `docs/testing.md` §7 row; B3: re-base the four own patches), builder-trusted (F2, by
the lifter or the text; B1 after B2), the test writer (B2); then round 2, in which the reviewer re-pins review/M3-T18 after B3.

## The builder's request (builder-trusted, 2026-10-09)

Builder-trusted handoff for steps 1 and 2 of plan/M5-tasks.md. Base b9d9eabb;
main implementation 8617a7ff, followed by the emitted-import collection simplification.
This is not the activation or a request to merge. The CLI builder step and
step-2 reviewer update must precede round 1.

### Implemented sections

- PLAN.md sections 3, 4, 6, 7 and 8: exact IR calls, fail-closed lifting,
  ordinary ownership substitution, deterministic Lean emission.
- docs/ir-spec.md 3.2.3, 7.2 E1/E2/E3, L19 and V-JDK-1/2: exact admitted
  29-row table, narrow ranges, original-frame arraycopy type, checks after
  argument stabilization, method-record precedence and no external dispatch.
- docs/ownership.md 5.2 and 8: fixed reads/writes, direct equal usable-path
  arraycopy exception, fresh copyOf, fixed/transitive externals including dead
  calls, program callees only, no new assumptions.
- docs/naming.md "JDK models" and "The external template": root-qualified
  sealed calls, narrow conversions, one destination write-back, imports of
  translated calls only, exact replacement/deduplication/UTF-8 ordering/escaping
  and comment-only metadata. Existing templates are preserved by Emitted.writeTo.

### Verification and golden scope

The full component test command (IR, lift, own, emit) passed in 183.09 s. All
29 rows and six arraycopy specializations compile in Lean (35 wrappers); the
overlap model returns/writes [1,1,2,3]. Affected smoke: 2763 methods, 140233 rows,
all pass, zero mismatches/errors. Lint and all goldens pass without --update:
1690 documents, 1690 manifests, 8730 emitted files.

298 intentional golden changes: four IR/manifest pairs (KtIntrinsicsCheckNotNull,
Calls2, IrreducibleCaller, Nops), ten existing Lean texts, 280 new comment-only
templates. Other 8440 module texts unchanged. No fixture source, verdict header,
waiting line or stored evidence changed.

One foreground gate on 8617a7ff failed at the planned M2-T2b old reading in
549.1/600 s. Its pins and Spec2 still refuse usesMaxOf/Math.max. All completed
prerequisites passed; M3-R2, M3-T4a and generated-code build were cancelled.
Other checks have no completed row. Not rerun. The emitted-import simplification
was made afterwards and is checked separately; exact output and final checks
are in docs/notes/m5-t2c-runs.md.

After the import simplification, the repository fast tests and emitter gate
test passed (145.20 s; emitter 111 fast tests, no failures); all 35 wrappers and
the overlap execution pass again. All goldens remain equal without an update
(63.41 s). The focused imports/template checks and role-path check also pass. Final
handoff T0 passed 59.3/60 s after the recorded budget-only smoke cut.

### Required next work on this branch

1. **Builder:** frontend/cli/LeanPackage.write currently bypasses Emitted.writeTo
   and overwrites a differing existing JdkExternal_Template.lean. Apply the
   CREATE_NEW/preserve rule to that writer; test repeated CLI writes against
   both an earlier generated file and a user declaration file. Preserve its
   current lakefile roots and generated imports. This role cannot edit that path.
2. **Reviewer step before round 1:** update M2-T1a, M2-T1e, M2-T2b and M5-T2a's
   FakeMath/ItfAbs/NarrowFill/ZBool extract pins and their independent readers
   to E2. Calls2's viaVia and cyc1/cyc2 closure also moves. IrreducibleCaller
   retains IRREDUCIBLE_CFG. Inspect any additional old readings the later gate
   exposes; do not loosen comparisons.
3. **Test writer:** resolve KtIntrinsicsCheckNotNull.kt's copyOfCall header:
   approved E2 admits it, but the untouched header still expects UNKNOWN_EXTERNAL.
4. Round 1, triage dry run, activation/round 2 follow the plan. Constants have
   no static IR root in this base; the fixed summaries expose all writes now.
   When constants integrate, exercise STATIC_ARRAY_WRITE through direct rows,
   wrapper W and zero-length calls. No getstatic refusal was removed here.

API findings and implementation details: docs/notes/m5-t2c-pipeline.md.
Triage must copy the run output to docs/runs/M5.md; this role's allowlist excludes
that path. The task remains under Tasks in progress until those planned steps
and the step-5 acceptance finish.
