status: approved

diff range: main...M6-T2c

## Round 2 requested after the activation (builder-trusted, 2026-10-22)

Review range: `main...M6-T2c`; delta since round 1's approval commit:
`416248e9f..M6-T2c`. Tested gate commit:
`a55a33ec3e8ffaac3e60be753d998078bfdce950`. Round 1's approval and
all earlier review/step records are retained below without alteration.

The delta is triage's dry run (`feee804fc`), activation (`ad2fe4d48`),
its progress-line placement (`7298a7910`), the separate rule-5 reading
(`a55a33ec3`), and this gate/request record. The activation adds group U's
Done line and removes its three review waiting lines (M6-T2a through
M6-T2c); U+K's waiting line remains. No group-U source fixture file exists.
No golden or stored result moved; the committed `evidence --all` passed
12,792/12,792 and read 2,023 equal stored results. Records and raw output:
`docs/runs/M6.md`, "M6-T2c — dry run" and "M6-T2c — activation".

Main's merge history is unchanged since round 1: `ddae3a8cc` was merged
at `c204f1454` before round 1. This session's merge-tree has no conflict;
`git merge main` reports Already up to date. Local main has no newer
commit. Rule 5's STATUS reading found only this task's records and
intended waiting-line removals, with no main line restored by the union
driver. The reading has its own commit, `a55a33ec3`. No product code,
reviewer set, promise file, `assumes` word or golden changes in this delta.

**Post-activation gate: PASS, exit 0**, one foreground `make gate` on
`a55a33ec3`, lane T (nproc 4, cpuset `0,2,4,6`, Q4/1, 7 GiB), nothing
else timed beside it. All **155 check rows / 132 review sets ok**
(77 fresh, 78 memoized), W316.4/1800 s, raw CPU912.0 s, f1.00,
judged912.0/2400 CPU s. No cap failure, cancellation, wall-limit end,
native-trace stop or rerun. M6-T2c's set passes fresh (W15.7 s, C12.6 s,
f1.16, judged10.8 s). All goldens compare equal; the quick differential
passes 14,517/14,517 with zero mismatches; evidence passes 12,792/12,792,
with all 2,023 stored results equal. The required foreground item-11 root
command before the rule-5 commit passed (W2.556 s); its hook T0 passed
(W8.3 s). The final root command also passed (W0.576 s); the normal hook
enforces T0 on this record/request commit.

Full table and probes: [gate-table.txt](../notes/m6-t2c-post-activation-gate/gate-table.txt).
Complete log, loads and preflight: [gate note](../notes/m6-t2c-post-activation-gate.md).
Implemented sections remain PLAN 3.1, 4 (D12), 6.1–6.3, 7 and 8;
`docs/ir-spec.md` 2.3 (KU4), 4, 7.2 (E1–E3, KU2–KU5), 10g;
`docs/ownership.md` 3, 5.2, 5.3 and 8; `docs/naming.md`,
"Unsigned boundaries and external rows (M6)"; `docs/jdk-model-closure.txt`.
Round 2 checks the activation and the change since approval. Round 1's
O1 remains recorded: no golden currently exercises a J caller, so the
M5 reviewer tables were not changed during this activation.

## Round 2: approved (reviewer, 2026-10-22, lane S2 (cores 16–19); nothing timed)

**Precondition met.** I started on `5aaa1ec4f` (clean). The request is committed: the first line was `status: requested`, range
`main...M6-T2c`, delta `416248e9f..M6-T2c`. The branch's last lane-T gate is recorded green after it: builder-trusted's
"Post-activation gate" above and the STATUS line "M6-T2c · gate green on lane T after the activation; round 2 next". On `a55a33ec3`
one `make gate` passed, exit 0: 155 check rows and 132 review sets ok, W316.4 of 1,800 s, judged 912.0 of 2,400 CPU s. `5aaa1ec4f` adds
records only (STATUS.md, `docs/notes/m6-t2c-post-activation-gate*`, this file). Main `ddae3a8cc` is the merge base and did not move.
The foreground item-11 command passed first (exit 0, up to date).

**The property.** Round 1's, unchanged (KU2's seven J rows link by E2, with their E3 closures' rows in `externals` through every
lifted caller; the emitted model calls the row's model and equals the JVM; every other spelling stays `UNKNOWN_EXTERNAL`; KU4's flags).
For the activation (`plan/M6-tasks.md`, M6-T1c's step 4, which M6-T2c's "Steps: as M6-T1c's" takes): group U's Done line is written
and its waiting lines are removed, and nothing else moves.

### The earlier rounds

Round 1 had no finding, so no repair is read. Its O1 stands as written: on this head no golden under `tests/fixtures` (IR, manifest
or Lean) has a J target. The only sources that name a row's method name are `PitByteCompare`'s own `compareUnsigned(BB)I` (a program
method) and comments in `AlgoLimbAdd`. The M5 reviewer tables needed no change at the activation.

### The delta since round 1 (`416248e9f..5aaa1ec4f`)

- **Records and STATUS.md only.** No file under `frontend/`, `lean/`, `tests/`, `docs/promise/`, `scripts/` or `conformance/` changes;
  no golden, promise file or `assumes` word moves.
- **The activation (`ad2fe4d48`)** writes `- M6-T2c · **group U activated; ...**` under "Done this milestone" and removes the three
  lines `tests/fixtures/review/M6-T2a/`, `M6-T2b/` and `M6-T2c/` (each `M6-T2b, M6-T2c`). It keeps `review/M6-T2f/` (U+K). After
  `5aaa1ec4f` the first line under "Done this milestone" is `- M6-T2c · gate green on lane T after the activation; round 2 next`. The
  activation's line is kept beneath it, so `Waiting`'s Done pattern (`- <id> · ...`) reads M6-T2c as done.
- **No golden moves, as the texts give.** No file of group U exists (CATALOG: `planned`), and none of the three directories holds a
  file with the fixture marker. The dry run (0 changed, every set ok alone), the activation (evidence 12,792 of 12,792, 2,023 results
  equal) and the gate on `a55a33ec3` agree.

### What I tried, filed in `tests/fixtures/review/M6-T2c/` (section 6 and the round-2 `--deep` checks of `run.sh`)

The set now has 75 checks and takes about 41 CPU s (W21.6 s, 41.2 CPU s at load 6 to 7); `--deep` has 91 checks and takes about
690 CPU s more (W355 s). Round 1's 52 checks pass
on this head with `table.txt` and `verdicts.txt` byte-equal.

1. **Rows in arms that no execution reaches** (`probes/Dead2c.java`, javac and ECJ, 7 methods each). Each null test follows a
   dereference of the same array, so its arm runs in no execution, and the checker judges such a statement by nothing (ownership
   section 4). All are accepted. `externals` lists:
   - the rows called only there, with their closures: `deadArm`, `deadNested`;
   - the row of a callee whose only call is there: `deadCallee`, through `helperL`'s `Long.remainderUnsigned`;
   - rows in both arms: `bothArms`' dead `remainderUnsigned` brings `toUnsignedLong`.

   That is 5.2's "called by it or by its transitive lifted callees, reachable or not". The independent 5.2 judge finds 0
   differences, and ECJ's lines equal javac's (pin `expected/round2.txt`). `--deep`: model = JVM on 6 methods and 1,249 inputs per
   compiler, 43 of them the row's `ArithmeticException`.
2. **A program class `Jdk.Integer`** (`probes/Clash2c.java`, `probes/clash/Integer.java`). Its `divideUnsigned(II)I` and
   `toUnsignedLong(I)J` have the Lean names of two J models.
   - Both are lifted callees by E2's exact owner, and the real rows beside them link (`both`, `wide`).
   - `achates lean` exits 0. It imports `AchatesExec.Jdk.Integer`, declares `Jdk.Integer.divideUnsigned` and `toUnsignedLong`, and
     writes five calls of those names.
   - `--deep`: `lake build` fails with both "has already been declared", and no executable is written. That is `docs/naming.md`'s
     backstop ("Names that cannot clash", "What the emitter cannot see": the build of generated code fails, nothing is silently
     replaced), so this is no finding. The emitter writes the same `_root_.` name for the callee and the row. A package that built
     would have run one function for both, so the failed build is what keeps the result sound.
3. **10g on a second edited copy of the javac document** (one edit per method, one validator run). Each edit is refused at its node
   by the rule the text names:
   - a `B` parameter and a `C` parameter passed straight to an `(II)I` row, without L7's copy: V-JDK-1, with V-BOOL-1 for the
     copy rule;
   - a `J` constant as an `(II)I` row's argument: V-JDK-1;
   - `toUnsignedLong`'s `J` result into an `I` local: V-ASG-1, with V-RET-1;
   - a `dispatch` on a row call after the method's return: V-JDK-1, with V-BODY-1 (10g: "Calls in unreachable statement arrays
     obey these same rules");
   - a row call as another row call's argument: V-KIND-1 (3.2: a call is no expression).
4. **The plan's gate row "build of generated code: M6-T2c (calls of the rows)".** No fixture calls a J row yet, so the gate's step
   builds no such call. `--deep` now reads each of the six packages that must build by that step's rules (`docs/testing.md`;
   `docs/naming.md`: "any output of it is a failure"): javac, ECJ, kotlinc, the assembler, and Dead2c under javac and ECJ. The first
   four hold 176 J calls. The rules:
   - Lake prints only its progress lines;
   - every import is `AchatesExec`, an existing `AchatesExec.Jdk` module, or a module of the package;
   - none of the four words;
   - `main --list` lists every modeled method;
   - the fixpoint check's count equals the text's `partial_fixpoint` lines.

   All hold. A planted deprecated definition, whose warning Lake prints while it exits 0, is seen. Once more outside the set, the
   four round-1 packages went through the gate's own `build_packages` (`scripts/build-generated.sh`'s functions in a scratch copy,
   with a scratch store): "4 package(s), 0 with a recorded pass, 4 built with no warning, each executable lists its registry".

**Observation O2, for the architect (not a finding).** 10g's sentence "Each non-void call remains the whole value of an `assign`",
read alone, would forbid something 3.3 defines: the `call` statement with a non-void target ("The result is dropped"; the example
`p.A#twice(I)I`). The lifter writes that statement for a dropped row result (`J2c`'s `dropI` and `dropL`: the call, then `pop` or
`pop2`). The validator accepts it, and round 1's `--deep` shows the model equal to the JVM there, the row's exception included. I read
"remains" as keeping 3.3's placements, so the code follows the texts. A sentence that names both placements would remove the doubt.

**No finding.** No program breaks the property; the activation moves exactly the lines the plan names; no golden, promise file or
`assumes` word moves. Next, because the task is trusted: its affected deep on lane T, then `ops/finish`.

## Round 1: approved (reviewer, 2026-10-22, lane S2 (cores 16–19); nothing timed)

**Precondition met.** I started on `f85c795f6` (clean). The request is committed: the first line was `status: requested`, range
`main...M6-T2c`. The branch's last lane-T gate is recorded green after it: builder-trusted's "Lane-T gate before round 1" below and
the STATUS line "M6-T2c · gate green on lane T; round 1 next". On `4a14db911` one `make gate` passed: 154 check rows and 131 review
sets ok, wall 746.1 s over the 600 s budget, judged CPU within its share (2,273.5 of 2,400 CPU s). That is green under CLAUDE.md.
`45be7687a` and `f85c795f6` add records only (STATUS.md, `docs/notes/m6-t2c-gate*`, this file). Main `ddae3a8cc` is the merge base
and did not move. The foreground item-11 command passed first (exit 0, up to date, W4.2 s).

**The property** (`docs/ir-spec.md` 7.2: E1 to E3, KU2 to KU5; section 4's rows; 10g; `docs/ownership.md` 3, 5.2, 5.3;
`docs/naming.md`, "Unsigned boundaries and external rows (M6)"). A call of one of KU2's seven J rows links by E2 unchanged: an
`invokestatic` of a `CONSTANT_Methodref` whose owner, name and descriptor are the row's, with no JDK record. The caller's manifest
lists the row in `externals`, with the members of its E3 closure that are rows ("the admitted E1 methods in each such root row's
fixed E3 body closure"), through every lifted caller. The emitted model calls the row's model and equals the JVM, the row's own
`ArithmeticException` included. Every other spelling stays `UNKNOWN_EXTERNAL` at its instruction (another opcode or constant
kind, another descriptor, the signed `compare` helpers of the comparison closures, the K rows before v4), or is a call of the
program's own method when the owner is a program class. The flags are KU4's.

### What the diff is (`main...M6-T2c`)

- **Trusted code:** `JdkModels.rows()` appends the seven rows (fifteen lines): Integer and Long `divideUnsigned`,
  `remainderUnsigned`, `compareUnsigned`, and `Integer.toUnsignedLong`. Integer's division and remainder carry
  `Integer.toUnsignedLong(I)J` in their closures; nothing else is added. Every other change under `frontend/` is a test
  (`JdkCallsTest` ×3, `UnsignedCallsTest`, `KotlinFlagsTest`, `MetadataFactsTest`). Every consumer reads the table:
  the lifter (`Translator`, `Lifter`, `Calls`), the validator, the checker (`OwnChecker`, `MethodAnalysis`, `JdkSummaries`) and the
  emitter (`Translator.jdkCall`, `Heap`, `LeanEmitter`). The closure tool's `ModelRoots.unsignedJdk()` names the same seven.
- **No golden moves.** The diff touches no `docs/promise/**`. No `assumes` word is new: the probes' manifests use the existing
  words. The only reviewer-set change is my step's `8e1dcccf8`.

### The earlier steps

The step before round 1 had no finding. Its O1 stands for the dry run and the activation, unchanged here. The M5 tables in
review/M1-S1's `Reemit.java`, review/M3-T3c's `Manifests3c.java`, review/M5-T2c's `Review2c.java`, `scan6.py` to `scan9.py` and
`Spec2.java` hold M5's 29 rows. They fail loudly on the first golden that calls a J row. No golden does yet: `fixtures golden` is
equal on the branch.

### What I tried, filed as `tests/fixtures/review/M6-T2c/` (`run.sh [--deep]`; 52 checks, about 26 CPU s; `--deep` 57, about 640 CPU s more)

1. **The table against the texts** (`tools/judge2c.py table`, pin `expected/table.txt`). The product's 36 rows are exactly the
   listing's 43 admitted roots less its seven K roots. Each closure is the root plus those of its in-G members
   (`docs/jdk-model-closure.txt`) that are rows of the table. So `Integer.divideUnsigned` and `remainderUnsigned` add
   `toUnsignedLong` (rows 02 and 05). `compareUnsigned` adds neither `Integer.compare(II)I` (row 01's edge) nor `Long.compare(JJ)I`
   (row 10's): they are in G but no row (ownership 5.3: "satisfying G as a closure edge grants no independent summary"). The seven J
   rows have `docs/naming.md`'s model names and Lean types, with no write. The seven K rows are absent (KU5).
2. **Java callers through javac and ECJ** (`probes/J2c.java`, `Look.java`, `look/Integer.java`; 59 methods each). All 59 are
   accepted. ECJ's verdict lines equal javac's. The shapes:
   - each row, and a dropped result (`pop` and `pop2`, still throwing);
   - rows nested across widths, and rows in conditions, loops and a `switch`;
   - argument evaluation (null, index, `idiv`) before the row's own zero check;
   - lifted wrappers, recursion, and M5's rows beside (`copyOf`, `Math.max`, `bitCount`);
   - constants, and an extracted `static final` table, the divisor taken from it;
   - instance fields read and written; `B`/`S`/`C` arguments, and `B`/`S`/`Z` results;
   - a program class `review2c.look.Integer` with the rows' names and descriptors. It stays a lifted callee, while the real row
     beside it links (E2 (1): the exact owner).
3. **Kotlin callers through the install's kotlinc** (`probes/K2c.kt`, `K2cDecl.kt`; 77 methods). Linked (KU5: J only):
   - `UInt`/`ULong` `/`, `%`, `floorDiv` and `mod`; comparisons and `compareTo`; constant divisors;
   - explicit Java calls of the rows from Kotlin; loops on unsigned comparisons; `when`;
   - unsigned properties, read through their getters.

   Each lifted method has its rows in `externals`. Stay `UNKNOWN_EXTERNAL` at their K call: `+`, a `UByte` comparison (`Intrinsics.compare`),
   a range test (`uintCompare`, two sites), `toUInt`/`toULong`, cross-width division, `UShort` division. Equality, conversions to
   signed types and `MAX_VALUE`/`MIN_VALUE` call nothing. The flags are KN3's on every shape:
   - an extension receiver and a member extension's receiver (after `this`) are flagged; `@JvmName`, the object's `@JvmStatic`
     and the companion's instance method too;
   - a value class over `UInt` is no unsigned classifier: `halfOf`'s receiver and `metersCmp`'s parameters are unflagged, while
     `Meters#constructor-impl`'s parameter and `getV`'s result are flagged;
   - the coverage limits of 6a hold: the companion's static bridge, the marker and primary constructors, `unbox-impl`.
4. **E2's spelling in bytecode** (`probes/E2c.asm`, `Shadow.asm`, the product's assembler). Each of these is refused, and
   stays `UNKNOWN_EXTERNAL` at the instruction:
   - an `InterfaceMethodref`, `invokevirtual` (a null receiver, so the class verifies) and `invokeinterface` of
     `divideUnsigned`, each `IncompatibleClassChangeError` on the pinned JVM;
   - `Long.compareUnsigned(JJ)J`;
   - the signed `Integer.compare` and `Long.compare`, and `toUnsignedString`/`parseUnsignedLong`.

   These link: `Z`, `C`, `B` and `S` values passed straight to an `(II)I` row (3.3), a class of version 49, and
   `toUnsignedLong` twice before an `ldiv`. A class file `java/lang/Integer` on the class path, whose `divideUnsigned` returns 42, is
   never analysed. The caller beside it links to the row, as the JVM's boot loader gives the image's class. As an `--entry` it is
   refused: "the image has the class java.lang.Integer; its bytes are not the class path's".
5. **Ownership 5.2, read independently** (`tools/judge2c.py externals`). On every accepted entry of the four documents (182
   entries), `externals` is the union of the table's closures of the rows called by the entry or by its transitive lifted
   callees, sorted by UTF-8 bytes, and `callees` is the entry's document targets. Zero differences. A planted manifest (a wrapper
   without its callee's `toUnsignedLong`) is seen.
6. **Emission** (`achates lean` on the javac document). The 64 J calls of accepted methods are 64 calls of their models
   (`_root_.Jdk.Integer.*`, `_root_.Jdk.Long.*`), and both modules are imported.
7. **The validator (10g)** on an edited copy of the javac document, one edit per method and one validator run. Each edit is
   refused by the rule the text names, at its method:
   - a `dispatch` on a row call: V-JDK-1;
   - `Integer.divideUnsigned(JJ)J`, `Long.toUnsignedLong(I)J`, `UnsignedKt.uintCompare(II)I` and `Integer.compare(II)I` as
     targets: V-CALL-2;
   - `J` arguments to `Integer.divideUnsigned(II)I`: V-JDK-1;
   - an extra argument to `toUnsignedLong`: V-CALL-1;
   - `Long.compareUnsigned`'s `I` result into a `J` local: V-ASG-1;
   - a true `unsigned` in the javac document: V-FLAG-1.
8. **`--deep`: the model against the JVM** under the heap-shape monitor (`achates run` against `achates jvm-run --heap-check`),
   on edge inputs (0, ±1, ±7, `MIN`, `MAX` and their neighbours, 2^32 for `long`, null and short arrays, receivers):
   - javac 56 accepted methods, 6,552 inputs; ECJ 56, 6,552; kotlinc 49, 5,307; assembler 7, 609;
   - every line equal, the monitor quiet; 1,365 outcomes are the rows' `ArithmeticException`, and the others include NPE and
     AIOOBE raised before the row's own check;
   - a plant is seen: `di`'s `divideUnsigned` emitted as `remainderUnsigned`.

`scripts/gate.sh --prove-reads M6-T2c` passes with only what the set declares (`cli`, `lean/`, the listing, `docs/naming.md`).
The set has no wall-clock limit, so it needs no `TIMED_REVIEW_SETS` entry.

**No finding.** No program breaks the property, and no golden, promise file or `assumes` word moves. Next on lane T: the affected
deep, then the triage dry run and the activation (the U waiting lines), and round 2. O1 above is the reviewer's step at the
activation. The plan's "build of generated code" row (calls of the rows) belongs to the activation too.

M6-T2c: code and the reviewer step before round 1 are complete; the
lane-T gate passed on `4a14db911`. Round 1 is next, before the triage
dry run, activation and affected deep. The earlier handoff and review-step
records below are retained.

The shared JdkModels table gains exactly KU2's seven J rows. Existing
consumers supply E2 linking, validation, empty scalar ownership summaries,
externals and emission to the already merged sealed runtime models. Integer
divide/remainder include the admitted toUnsignedLong closure member; signed
compare helpers remain unlisted. KU4 was already wired by the nullable
lifter; the added tests cover its unsigned boundary cases. K stays inactive.

Implements PLAN sections 3.1, 4 (D12), 6.1–6.3, 7 and 8;
docs/ir-spec.md 2.3 (KU4), 4 (unsigned calls), 7.2 (E2 and KU2–KU5), 10g;
docs/ownership.md 3, 5.2, 5.3 and 8;
docs/naming.md “Unsigned boundaries and external rows (M6)”. Closure facts:
docs/jdk-model-closure.txt. No promise change.

Review-step inputs found by git grep: review/M3-T1a (Intrinsics.kt's ub-*
and its stored UByteArray.getSize-impl refusal), and review/M6-T2a
(expected/probes.txt and run.sh). The former remains refused. The latter's
Integer.divideUnsigned call now links; its K calls retain UNKNOWN_EXTERNAL.
Read these against the text before changing a pin. Independently written
M5 tables in review/M1-S1/tools/Reemit.java,
review/M3-T3c/tools/Manifests3c.java and
review/M5-T2c/tools/Review2c.java retain all their members; assess their
coverage of new J callers during the reviewer step. No reviewer file was
edited by the builder.

Validation and spec/API notes: docs/notes/m6-t2c-unsigned-linking.md.
Five module suites pass (1,608 tests, zero failures/errors). Fixture build
passes; all 2,031 IR documents, 2,031 manifests and 10,451 Lean modules
compare equal. All 103 mutation patches apply before and after the change;
none needs a context refresh or a minus-line owner handoff.

R6 planting preflight PASS, all eight selected paths ok, W232.986 s. No
catalog verdict is claimed. The normal commit hook still enforces T0;
its final result and the required root command are recorded in the note.

## Step before round 1 (reviewer, 2026-10-22, lane S2 (cores 16–19); nothing timed): done; no finding for round 1

**Precondition met.** builder-trusted's line 'M6-T2c · code done; the reviewer step before round 1 next' is committed (`7161d6379`, the
branch's head when this step began; tree clean). The foreground item-11 command (`./gradlew -q -Pachates.t0=true test
:frontend:cli:installDist`) passed first (exit 0, up to date, W4.2 s), so the sets read this branch's install.

**The property** (`docs/ir-spec.md` 7.2, KU2 and KU5; `docs/ownership.md` 5.2 and 5.3; `docs/naming.md`, "Unsigned boundaries and external
rows (M6)"). A call of one of KU2's seven J rows links by E2 unchanged; a method whose only platform calls are J rows is lifted with those
calls, and its manifest lists each row with the admitted members of its E3 closure in `externals`. Every K row (inactive before v4 and
M6-T2f), unsigned-array accessor and other unlisted helper stays `UNKNOWN_EXTERNAL` at its call. No other verdict or pin moves.

**How the sets were found.** builder-trusted's `git grep` (the request) and three more searches on this head: every pin under
`tests/fixtures/review` that names a J row (only review/M6-T2a's `probes.txt` names one in an `UNKNOWN_EXTERNAL`; `p2k.txt` and
`forms.txt` name the rows as roots and classes, and review/M3-D2spike's `axioms.txt` names the models: none is a lifter verdict); every IR
anywhere in the checkout with a J target (none); every written Java, Kotlin or assembler input that calls a J row (review/M6-T2a's
`kt/Unsigned2a.kt` alone, besides reviewer tools that run the rows on the JVM). Then the sweep below: every set but review/M6-T2a's
gave its pins unchanged.

### The sets, by the text

1. **review/M6-T2a: one pin moves, by the text; brought (`8e1dcccf8`).** Alone on `7161d6379` the set failed on one line of
   `expected/probes.txt`: `achates plain review.Unsigned2aKt#divI-feOb9K0(II)I` was `UNKNOWN_EXTERNAL(java.lang.Integer#divideUnsigned(II)I)`
   and is `LIFTED`. `divI` is `a / b` on `UInt`: its one platform call is the J row `Integer.divideUnsigned(II)I`, which KU5 links before
   v4 ("UInt/ULong comparisons and same-width division/remainder ... need no K row"). The set's round-3 reading already gave "J only:
   taken". The IR is the text's: both parameters and the return carry `unsigned: true` (KU4), and the body is the call on `a`, `b` in
   descriptor order, then the return, with no divisor guard (`docs/naming.md`: "without an extra divisor guard"). To keep what the old
   line pinned (the callee's id), `tools/Rows2a.java` now writes the call targets of a lifted method on its line:
   `LIFTED calls [java.lang.Integer#divideUnsigned(II)I]`. The two lifted accessors (`getL`, `getS`) have no call and keep their bytes.
   The six other entries stay `UNKNOWN_EXTERNAL` at their K rows (three constructors, `Intrinsics.compare(II)I`, `uintCompare`), and
   `achates shadow` still stops at P2k. `--update` changed only that line; `p2k.txt`, `forms.txt`, `text.txt` and `meta.txt` hold.
   `expected/reading.md` has a new last table, and `README.md` a paragraph.
2. **review/M3-T1a: no move.** `Intrinsics.kt`'s `ub-*([B)I` keeps `UNKNOWN_EXTERNAL:kotlin.UByteArray#getSize-impl([B)I`, by KU1 ("The
   unsigned arrays ... are also outside"), `docs/ownership.md` 5.3 ("In particular a direct ... unsigned array accessor ... gets no
   unsigned model", and "`review/M3-T1a`'s `ub-*` remains unknown") and 7.2's rule-3 (c) paragraph. The stored kotlinc IR
   (`expected/kotlinc/Intrinsics.ir.json`, the refusal at 7, line 119) and the header need no change. The set is ok.
3. **The M5 tables in review/M1-S1's `tools/Reemit.java` (`JDK_ROWS`, read by Reemit2, Reemit3 and Reemit4 of review/M2-T6a, M3-T4a
   and M4-T4a), review/M3-T3c's `tools/Manifests3c.java` (`JDK_SCALAR`, `JDK_CLOSURE`) and review/M5-T2c's `tools/Review2c.java`
   (`CLOSURE`): no move; no member removed, no edit.** Each is M5's 29 admitted rows and their closures, which `docs/naming.md` keeps
   apart ("The M6 extension below is separate from the M5 table, which remains the 29 models and 34 operations that its reviewer
   reads"). Nothing they read calls a J row: no IR golden or review IR has a J target, and review/M6-T2a's `Unsigned2a.kt` reaches none
   of them. So no output of theirs moves, and the sweep shows every consumer ok. Their coverage of a new J caller, read in the code:
   each would fail loudly, not pass. `Reemit.jdkModel` throws "no admitted JDK row"; Reemit4's `emitCall` throws "call of a method with no
   function"; Manifests3c writes the target into `callees` and leaves it out of `externals`, so its manifest bytes differ from the
   product's; Review2c's `want` lacks it, and its externals check fails. The same holds for
   the E1 lists of review/M6-F1, M6-F2, M6-F4 and M6-F5 (`scan6.py` to `scan9.py`) and review/M2-T1a's `Spec2.java`. This is
   observation **O1 for the dry run and the activation**, not a finding (nothing on this branch reads wrong). A J caller would
   first appear with a fixture whose golden calls a J row: the planned `JdkUnsignedInt`, `JdkUnsignedLong`, and the J-only constructs
   of `KtUnsigned*` (comparisons, division and remainder of `UInt`/`ULong`). When it does, those tables need `docs/naming.md`'s seven
   J rows (models `Jdk.Integer.*`/`Jdk.Long.*` in `AchatesExec/Jdk/Integer.lean` and `Long.lean`), beside the M5 table and not inside
   it. Their closures come from `docs/jdk-model-closure.txt`: `Integer.divideUnsigned` and `remainderUnsigned` add
   `Integer.toUnsignedLong(I)J`, as the branch's `JdkModels` does. That is a reviewer step at the activation, by the text.

No move that the text does not give: **no finding for round 1.**

### Every gate set's run.sh, once and alone, as a gate gives them

On `8e1dcccf8` (the branch plus the re-pin above), lane S2 (cpuset 16–19, `nproc` 4, `cpu.max` 400000/100000). Driver
`build/rv2c/sweep.sh` (not committed). It sources `scripts/gate.sh` with `short_jvm`, `ACHATES_NO_REBUILD=1` and a scratch memo
directory. A set whose `reads` declares `cli loaded` runs as the gate's queue runs it, through `reads_loaded_gate` with `GATE_FRESH=1`:
two runs in scratch copies, the whole set and its traced cut. Every other set runs as `bash run.sh .` in the checkout. Order:
`review_runs | sort -r`, one set at a time. The four timed sets (`TIMED_REVIEW_SETS`: M1-T4b, M3-T2, M5-T10b, M5-cpubudget) were left
out: nothing timed runs here.

**126 sets, 126 ok** (100 plain, 26 loaded); no set failed and none was rerun. Wall 2,609 s; CPU 3,525 s (user + sys of each set's
processes, as `time` reads them, with no probe factor: these are not cap verdicts). 1-minute load at a set's start: 1.2 to 22.8.
It was above 10 only for M6-F7, M6-F5 and M6-F4 (other lanes' work). Readings above 45 CPU s, raw: M4-T2b, loaded, 81.6 and
80.5 per run (two gates recorded in `docs/runs/M6.md` judged it at 31.7 and 32.0 after the factor); plain sets M3-T16b 74.3, M6-S1-f2 69.6, M3-T3b 59.9,
M6-T4b 57.0, M3-T13a 51.4, M6-G3 46.6. W is wall seconds; C is CPU seconds (both runs together for a loaded set).

```
M6-T5              plain  ok  W    3.0  C    4.1
M6-T4b             plain  ok  W   37.4  C   57.0
M6-T4b-f1          plain  ok  W   18.7  C   27.7
M6-T4a             plain  ok  W   17.8  C   24.4
M6-T3b             plain  ok  W    9.1  C   12.8
M6-T3a             plain  ok  W   15.0  C   22.3
M6-T2h             plain  ok  W    3.0  C    4.3
M6-T2g             plain  ok  W   11.1  C   16.8
M6-T2d             plain  ok  W   21.3  C   28.1
M6-T2b             plain  ok  W   18.2  C   19.1
M6-T2a             plain  ok  W   31.3  C   41.0
M6-T1e             plain  ok  W    8.8  C   13.7
M6-T1d             plain  ok  W   30.8  C   37.8
M6-T1c             plain  ok  W   21.2  C   29.8
M6-T1b             plain  ok  W   16.8  C   24.2
M6-T1a             loaded ok  W   52.0  C   85.3
M6-S1-f3           plain  ok  W    4.5  C    8.7
M6-S1-f2           plain  ok  W   64.2  C   69.6
M6-r12-f1          plain  ok  W    0.3  C    0.4
M6-P1-f1           plain  ok  W   26.9  C   33.4
M6-P1-f1-p7        plain  ok  W   45.3  C   27.4
M6-P1-f1-mw        plain  ok  W    1.0  C    1.0
M6-G7              plain  ok  W   16.4  C   25.6
M6-G5              plain  ok  W    6.7  C    9.1
M6-G4              plain  ok  W   20.4  C   26.2
M6-G4-r            plain  ok  W   34.9  C   41.3
M6-G3              plain  ok  W   37.3  C   46.6
M6-flake-f1        plain  ok  W    1.5  C    2.3
M6-flake8          plain  ok  W   26.8  C   32.7
M6-flake7          plain  ok  W   23.5  C   31.8
M6-flake6          plain  ok  W   13.3  C    5.3
M6-flake5          plain  ok  W   16.5  C   30.2
M6-flake3-f1       plain  ok  W   32.5  C    4.8
M6-flake2-f1       plain  ok  W   14.7  C   25.5
M6-F7              plain  ok  W   12.6  C   17.0
M6-F5              plain  ok  W   23.4  C   34.3
M6-F4              plain  ok  W   19.6  C   29.4
M6-F2              plain  ok  W   19.8  C   28.5
M6-F1              plain  ok  W   14.6  C   21.1
M5-T8-f1           plain  ok  W    2.1  C    3.3
M5-T7b             plain  ok  W    0.1  C    0.1
M5-T2-f1           plain  ok  W   23.6  C   30.7
M5-T2d             loaded ok  W   12.2  C   14.5
M5-T2c             plain  ok  W   30.1  C   44.1
M5-T2b             plain  ok  W    9.8  C   10.3
M5-T2a             loaded ok  W   56.1  C   68.1
M5-T1-f2           loaded ok  W   23.0  C   28.3
M5-T1-f1           plain  ok  W   33.5  C   42.8
M5-T1d             plain  ok  W   13.5  C   19.0
M5-T1d-d3          plain  ok  W   10.8  C   15.6
M5-T1c             plain  ok  W   16.4  C   21.5
M5-T1b             plain  ok  W    3.5  C    5.3
M5-T1a             plain  ok  W   11.8  C   14.3
M5-T10b-port       plain  ok  W   17.0  C   23.1
M5-T10a            plain  ok  W   33.9  C   26.8
M5-t0warm          plain  ok  W    6.9  C    2.2
M5-F4              loaded ok  W   36.2  C   46.8
M5-F3b             plain  ok  W   32.9  C   42.8
M5-F3b-f3          plain  ok  W   20.0  C   39.6
M5-F3b-f2          plain  ok  W   11.7  C   30.7
M5-F3b-f1          plain  ok  W    4.8  C    6.2
M5-F3a             plain  ok  W   15.9  C   22.7
M5-diffmemo        plain  ok  W   13.0  C   19.0
M5-deeprow-f1      plain  ok  W   13.2  C   16.5
M4-T8e             loaded ok  W   45.6  C   49.1
M4-T6              loaded ok  W   25.8  C   35.0
M4-T4b             plain  ok  W   36.1  C   43.6
M4-T4a             plain  ok  W   18.4  C   28.8
M4-T3b             plain  ok  W    5.6  C    6.1
M4-T3a             plain  ok  W   17.8  C   21.3
M4-T2b             loaded ok  W  152.0  C  163.8
M4-T2a             loaded ok  W   31.0  C   35.3
M4-T1e             plain  ok  W    7.0  C    8.1
M4-T1d             loaded ok  W   24.8  C   39.0
M4-T1c             loaded ok  W    8.8  C   12.3
M4-T1a             loaded ok  W    5.7  C    8.5
M4-T16d            plain  ok  W   16.2  C   23.1
M4-T16c            plain  ok  W   10.6  C   12.2
M4-T16b            loaded ok  W    9.3  C   12.2
M4-T15b            loaded ok  W   10.0  C   14.2
M4-T15a            loaded ok  W    8.0  C   10.8
M4                 loaded ok  W   19.9  C   25.4
M4-F4              loaded ok  W   20.4  C   28.6
M4-F2              loaded ok  W   12.4  C   17.9
M3-T6              plain  ok  W   26.3  C   38.5
M3-T4a             plain  ok  W   33.0  C   40.9
M3-T3c             loaded ok  W   55.9  C   70.9
M3-T3b             plain  ok  W   43.3  C   59.9
M3-T3a             loaded ok  W   27.2  C   41.2
M3-T1c             plain  ok  W    9.8  C   23.2
M3-T1a             loaded ok  W   26.6  C   60.5
M3-T18             plain  ok  W    0.3  C    0.3
M3-T16b            plain  ok  W   37.9  C   74.3
M3-T13a            plain  ok  W   50.8  C   51.4
M3-T12             plain  ok  W   34.0  C   20.3
M3-T11             plain  ok  W   14.8  C   16.8
M3-S1              plain  ok  W   10.5  C   18.7
M3-R2              plain  ok  W   17.4  C   18.7
M3-D2spike         plain  ok  W   30.7  C   42.2
M2-T6a             plain  ok  W   22.8  C   30.9
M2-T3b             plain  ok  W   20.4  C   36.6
M2-T3a             plain  ok  W   11.2  C   14.0
M2-T2b             plain  ok  W   24.6  C   39.9
M2-T2a             plain  ok  W    9.6  C   20.3
M2-T1e             loaded ok  W   26.5  C   57.1
M2-T1d             loaded ok  W   30.6  C   64.6
M2-T1c             plain  ok  W    5.2  C   11.9
M2-T1a             loaded ok  W   40.3  C   68.0
M2-S1              loaded ok  W   21.8  C   45.6
M1-T6              plain  ok  W   19.4  C   31.1
M1-T3              plain  ok  W    7.9  C   10.7
M1-T2              plain  ok  W    6.6  C   17.5
M1-T1d             loaded ok  W   28.0  C   48.9
M1-T1a             plain  ok  W   11.0  C   20.3
M1-S2              plain  ok  W    5.1  C   13.4
M1-S1              plain  ok  W   23.7  C   27.4
M0-T6              plain  ok  W   15.3  C   18.2
M0-T5              plain  ok  W   11.3  C   12.5
M0-T4              plain  ok  W    5.5  C    7.3
M0-T3b             plain  ok  W    2.9  C    2.8
C1-S5-f1           plain  ok  W   18.8  C   31.0
C1-S4              plain  ok  W    8.4  C   11.6
C1-S4-f1           plain  ok  W    9.6  C   13.3
C1-S2-f2           plain  ok  W   22.2  C   24.2
C1-N1              plain  ok  W   26.3  C   40.9
C1-codecache-f1    plain  ok  W   26.4  C   37.3
```

## Lane-T gate before round 1 (builder-trusted, 2026-10-22)

Tested commit: `4a14db9117502178bd1fb12a0fd98fe8e5bc9ee7`, after clean
merge `c204f1454` of main `ddae3a8cc` and the separate rule-5 STATUS
reading. The reviewer handoff is committed at `c73ab4e02`. Lane T checked:
nproc 4, cpuset `0,2,4,6`, Q4/1, memory 7 GiB; clean preflight tree.
The required foreground root command passed before the rule-5 commit
(W165.893 s); its normal hook T0 passed (W8.8 s). No native-trace stop.

**One foreground `make gate`: PASS, exit 0**, all 154 check rows / 131
review sets ok (130 fresh rows, 24 memoized). W746.1/1800 s, raw CPU2273.5 s,
f1.00, judged2273.5/2400 CPU s. Wall over 600 s; judged CPU within its
unchanged share. No cap failure, cancellation, wall-limit end or rerun.
The Gradle stall diagnostic is retained in the log; the row completed ok
in W299.4 s. All goldens compare equal; the quick differential has zero
mismatches and evidence has zero failures.

Full table and probes: [gate-table.txt](../notes/m6-t2c-gate/gate-table.txt).
Complete log, preflight, load observations and scoped results:
[gate note](../notes/m6-t2c-gate.md). The implemented PLAN/docs sections
and diff range at the start of this request are unchanged; its first line
stays `status: requested`. No product or reviewer-set repair in this
session. The task stays in progress with **round 1 next**; the dry run,
activation and affected deep remain later steps.

The required foreground item-11 command before the final STATUS commit
passed once, exit 0, W0.618 s, with no native-trace stop. Handoff commit
`45be7687a` passed its normal hook T0: W6.6/180 s, judged8.2/240 CPU s,
f1.00, Q4/1, every step ok; no native-trace stop or hook bypass.
