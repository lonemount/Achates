status: approved

Diff range: `main...M6-T2b`.

The fourteen scalar models implement the approved unsigned external rows:
Integer's four J rows, Long's three J rows and Kotlin's seven K rows. KU5 is
included in the person's approval of promise v4 at `2bc50bf2`; the note records
that reading and the exact texts and APIs inspected.

Spec sections implemented (read on branch `M6-T2a`, approved through
`18629b0a`, until its merge):

- `docs/ir-spec.md` section 4, "Unsigned flags and external calls (M6)";
  section 7.2, "M6 unsigned rows (KU1 to KU5)".
- `docs/naming.md`, "Unsigned boundaries and external rows (M6)" and
  "Sealed definitions".
- PLAN sections 4 (D1, D7), 5 (the Kotlin model module) and 8 (JDK models);
  decision "D2 sealed", item 2.
- Approved `docs/promise/soundness.md` sections 5 and 6.1 and
  `docs/promise/assumptions.md` sections 1 and 3 (KU5's prerequisite).

All models are sealed with the macro's proved substitution. The proof library
scans all 130 operations and ten kernel probes. Its new module compares every
one of the reviewer's 898 edge cells with the compiled public models, compares
exact exception classes and exact comparison values, and checks/proves all four
constructor identities. No pipeline activation, conformance runner, promise or
fixture change.

S2 acceptance passed: `lake build AchatesExec AchatesProof`; 126 emitter fast
module tests and the JDK generated-package execution test; the CLI's runtime
import test. The required root Gradle run and commit checks are recorded in
`docs/notes/m6-t2b-unsigned-models.md`.

**Scheduling prerequisite (updated 2026-10-21 after the reviewer step):
satisfied; round 1 next.** The reviewer step is committed at `24ee6ea29`
and found no finding. Main `aa674a3e1` merged cleanly at `47780be4a`;
rule 5 was read in its own commit,
`d0db29b47175c2a29532cdbbd553aca529382197`. The root Gradle command
passed (550 CLI tests, zero failures/errors, W164.075 s); that commit's
normal hook T0 passed (W19.2 s, judged12.3/240 CPU s).

The single foreground lane-T gate on that commit ran after the request
and the reviewer step: **all 137 check rows / 114 review sets ok**,
50 memoized rows. Make exit 2, supervisor `total FAILED, over budget`,
**budget only**: W1204.5/1800 s, C/f4041.3/2400 CPU s, f1.00, Q4/1.
No check failure, set over its cap, cancellation or wall-limit end.
Under CLAUDE.md and the person's brief, this counts as **gate green**
and is not rerun. The merge gate still decides the merge.

Acceptance's `AchatesExec AchatesProof conformance` build passed (69 jobs).
`review/M3-D2spike` passed (W35.0 s, judged22.2 CPU s). Generated code:
1,538 packages, 1,404 rebuilt without warning and 134 recorded passes.
Quick conformance: all 125 operations pass. Differential: 14,340 methods,
2,829,631 rows, no mismatch/error/timeout, zero memoized methods. Evidence:
12,428/12,428 pass, 87 expected stops. Table, exact exit and full logs:
`docs/notes/m6-t2b-lane-t-after-review.md` and its data directory.
The complete table is under this task's Done line in STATUS.

**Request renewed:** review `main...M6-T2b` in round 1 on lane T, then
affected deep, then operator finish. No affected deep or approval is
claimed by this gate continuation. The earlier records below are history.

### Earlier gate, before the reviewer step (history)

**Scheduling prerequisite (updated 2026-10-21): still pending.** Main
`068797b70` merged cleanly at `05b47cd45`; rule 5 was read in its own commit
`007a83e1c` (no resurrected STATUS deletion). The required root Gradle
command passed: 535 CLI tests, zero failures/errors, W166.863 s. Its hook
T0 passed, judged10.0/240 CPU s.

The once-only foreground lane-T gate ran on
`007a83e1c6920a5fdf15ac47caa2979fc999c1f3`: **exit 2, total FAILED**,
W329.6/1800 s, C/f1082.8/2400 CPU s, f1.00, Q4/1. Exact failing line:

```text
review fixtures: M3-D2spike                  FAILED (1)         33.3   1510.8     24.6
```

Owner: reviewer, `tests/fixtures/review/M3-D2spike/`. Its
`tools/Library.lean:237` reports 42 problems rejecting `Jdk.Kotlin` as
"not one of the five classes"; operation-list checks then cascade and the
set reports 21 failed checks. The Lean acceptance build
`AchatesExec AchatesProof conformance` and quick conformance passed;
Gradle/generated-code builds and one other review set were cancelled.
This is a check failure, not budget-only. The person's no-repair/no-rerun
rule stops the session here. No affected deep or Done move is claimed.
Exact diagnostics, table, full log, resources and load:
`docs/notes/m6-t2b-lane-t-gate.md` and its `-20261021/` data directory.

Earlier outside-task root-command stops remain in the notes. The waiting
review round below is preserved as history. First line remains
`status: requested`; review readiness is not renewed by this red gate.
After the reviewer-owned set handoff, the operator directs the continuation;
round 1, affected deep, then operator finish remain pending.

## Round 1 (reviewer, 2026-10-21): approved, no finding

**Verdict: approved.** No finding. Judged on `dd09d9a80`, diff `main...M6-T2b` (merge base `aa674a3e1`), trusted paths:
`lean/AchatesExec.lean`, `lean/AchatesExec/Jdk/{Integer,Long,Kotlin}.lean`, `lean/AchatesProof/{Sealed,Unsigned}.lean`.
The container was not lane T's: `nproc` 4, `cpuset.cpus.effective` `16-19`, `memory.max` 7 GiB, `cpu.max` `400000 100000`;
1-minute load 3.4 to 7.8.

**The first check.** The request is committed, with first line `status: requested` (renewed at `dd09d9a80`). Its scheduling paragraph
records the once-only foreground lane-T gate on `d0db29b47`. That gate ran after the request and after the reviewer step
(`24ee6ea29`, an ancestor). Every one of 137 check rows passed, including 114 review sets and `review/M3-D2spike`. Exit 2 was
**over budget only** (W1204.5/1800 s, judged 4041.3/2400 CPU s, f1.00). There was no check failure, set over its cap, cancellation
or wall-limit end (`docs/notes/m6-t2b-lane-t-after-review/gate-table.txt`). Under CLAUDE.md that counts as green. Commits after
the gate change records only: `git diff --stat d0db29b47 HEAD` shows STATUS, notes and this file. No earlier round gave a finding,
so there is no repair to read. The step before round 1 found none either.

**The property** (IR section 4, "Unsigned flags and external calls (M6)"; 7.2's KU1 list; naming.md, "Unsigned boundaries and
external rows (M6)" and "Sealed definitions"; PLAN D1, D2, D7, D11 and §8; soundness 5 and 6.1).
- On every input of its row, each of the fourteen models gives the pinned JVM's outcome for that exact row:
  - the stated number's bits at the row's result width;
  - a comparison of exactly −1, 0 or 1;
  - for a zero divisor, `java.lang.ArithmeticException` with its superclass chain.
- The K rows are the pinned kotlin-stdlib 2.4.20's.
- This holds both for the compiled code a package runs (the `csimp` substitution) and for the definition a proof reads (`.real`,
  the body of each `_def`).
- Each model is sealed, and has naming.md's exact name, op and type.

**Filed: set `tests/fixtures/review/M6-T2b/`** (`run.sh [--deep] [<root>]`, `reads`, `README.md`, `tools/`). No marked file, so
there is nothing for `achates evidence`. The set declares `reads` (`cli`, `path lean`, `path docs/naming.md`), and
`scripts/gate.sh --prove-reads M6-T2b` passes with only what it declares. It has no wall-clock check, so it is not a
`TIMED_REVIEW_SETS` candidate. Six checks, all green on the branch:
1. `tools/Rows2b.java` writes **112,351 cases** (seed 20261021). For the two-argument rows:
   - all pairs of 29 edge values per width;
   - every bit of the width with its neighbours, negation and complement, against itself and ±1, ±2 both ways (the high-bit
     divisor corners of Hacker's Delight);
   - 2,000 random pairs: uniform, edge-mixed, small, random magnitudes, and exact unsigned divisions `a = q·b + r`.

   The one-argument rows get the edges plus 2,000 random values. The narrow constructors get **every byte and every short**. The
   case ops must equal naming.md's conformance-op column.
2. The pinned JVM (Temurin 21.0.12.1) answers each case three ways: `-Xint` (the JDK's Java code), C1, and C2 alone after warming.
   - The three answer files must be byte for byte equal.
   - Under C2, `-XX:+PrintIntrinsics` at the review showed `Integer`/`Long` `divideUnsigned`, `remainderUnsigned` and
     `compareUnsigned` as `(intrinsic)`, and the seven Kotlin rows inlined.
   - The six Kotlin classes must load from the install's `kotlin-stdlib-2.4.20.jar` (sha256 `2226de46…`,
     `Implementation-Version: 2.4.20`).
   - The `constructor-impl` rows run through constant method handles; `Intrinsics.compare` and `UnsignedKt` through `invokestatic`.
3. `tools/Run2b.lean` evaluates the **compiled public models** on every case. Its output must equal the JVM's line for line:
   112,212 values and 139 `ArithmeticException`s, with the chain `< RuntimeException < Exception < Throwable < Object`.
   - Power: 31 planted wrong readings, each of one op, are each caught on that op's cases. Examples:
     - signed for unsigned;
     - no zero test (Lean's total `udiv`/`umod`);
     - a chain without `RuntimeException`, or `IllegalArgumentException`;
     - a ceiling quotient, or the quotient for a remainder;
     - a comparison returning 2 or the raw difference;
     - the low or high word only, an `Int.MIN` bias on longs;
     - sign-extending `toUnsignedLong`;
     - a sign-cleared or narrowed identity, or a constructor that throws on negatives.
4. `tools/Kernel2b.lean` asks Lean's **kernel** (`Kernel.isDefEq`) whether each `.real` applied to the first 900 cases of each op
   (11,956) is the JVM's answer, written as a term (the `JExn` from the printed class and chain).
   - Power: three changed answers (a quotient, a chain, a comparison) give exactly three failures.
5. `tools/types2b.py` writes `#review_type` lines from naming.md's M6 table. All fourteen declared types equal the table's,
   binder annotations included.
   - Power: five planted types are each named, while the other nine rows still pass: a narrow argument widened to `JInt` (byte,
     short), and a result at the other width (`Long.compareUnsigned`, `toUnsignedLong`, `ulongCompare`).
6. `tools/Meaning2b.lean`: fourteen theorems state that each `.real` **is its row of section 4 on every input**. `u_w` is read as
   `toNat` and `s_w` as `toInt`, results are `BitVec.ofNat` at the result width, and the zero divisor throws D11's exception. They
   elaborate with no message; the assumptions are `[propext]` at most.
   - Power: a copy that reads `Intrinsics.compare` as unsigned and `uintCompare` as signed fails at exactly those two theorems.

The set alone: **0 failed**, about 20 CPU s (17.8 user + 2.1 system, 18.5 s wall at load 7.8). `--deep` runs the cases at five
times the random count with a second seed (416,414 cases) and the kernel on every case: 0 failed, about 106 CPU s.

**Tried, and it did not break** (beyond the six checks):
- **Sealing.** The step before round 1 already judged the kernel stop at each of the 14 new holders, the `csimp` table, the `_def`
  equations and the 546 assumption lists. `AchatesProof.Sealed`'s scan finds `Jdk.Kotlin` by its generic `Jdk.<C>.<f>` match
  (130 = 87 + 29 + 14); its three new probes are well formed.
- **D7.** `Kotlin.lean` holds only sealed definitions and imports `Java.Conv`. There is no `sorry`, `axiom`, `implemented_by` or
  `unsafe` in the new files.
- **The pinned bytecode** (`javap -c -p`) agrees with the note's reading:
  - `Integer.divideUnsigned` is `toUnsignedLong`×2 then `ldiv; l2i`;
  - `Integer.compareUnsigned` is `+MIN` then `compare`;
  - `uintCompare`/`ulongCompare` xor the sign bit, then call the signed `Intrinsics.compare` (II)/(JJ).
- **`Unsigned.lean`'s 898 literal cells.** Their inputs (9 ints, 11 longs) are a subset of check 1's pair lists, so check 3 confirms
  them against the JVM independently.
- **A user class in the new namespace** (O1 below): the build fails loudly, as naming.md says.

**Observations (not findings; no repair asked of this branch):**
- **O1. User classes in `Jdk.Kotlin` now fail the build.** A user class `Jdk.Kotlin` (Java package `Jdk`) with a method
  `compare_i(II)I` or `uintCompare(II)I` extracts, is ACCEPTED and is emitted. Its package then fails `lake build` with
  `` `Jdk.Kotlin.compare_i` has already been declared ``: a loud failure, never a silent rebinding. On `main` it builds. This is
  naming.md's documented backstop ("Names that cannot clash", "What the emitter cannot see"), as for M5's `Jdk.<C>` names, so it
  is not a defect. Scratch: `build/rv-t2b-r1/clash/`.
- **O2. naming.md's M5 sealed-count bullet is not updated.** "Sealed definitions", bullet "M5's models", still says "The count is
  now 116" and names a seventh kernel probe. The code now has 130 and ten probes. The M6 section says the scan "covers these names
  too", so nothing contradicts. Whoever next edits naming.md could add "130 = 87 + 29 + 14, ten probes" to the M6 paragraph.
- **O3. No pin of `AchatesProof.Unsigned`.** The step before round 1 kept that pin for after an approval. It is not needed:
  check 6 states section 4 for every input independently of `Unsigned.lean`, so a later weakening of that file cannot weaken what
  the gate checks.

**Next.** The affected deep on lane T (trusted task), then the operator's finish. The first line is `status: approved`. Only
this set, the round's runs and the hook's `make t0` ran here; there was no gate.

## Step before round 1 (reviewer, 2026-10-21, lane S2): review/M3-D2spike brought to `Jdk.Kotlin`

**The brief.** Builder-trusted's lane-T gate on `007a83e1c` stopped red at
the reviewer's set `review/M3-D2spike`, whose scanner rejected the new module
`AchatesExec/Jdk/Kotlin.lean` (namespace `Jdk.Kotlin`, KU5's seven K rows).
The step reads the set's check against decision "D2 sealed" and PLAN §5. If the
set lists the namespaces and names and `Kotlin.lean` follows the same sealed rule,
the set is brought to it without loosening any check. If `Kotlin.lean` breaks the
rule, that is a finding for round 1, and the set stays as it is. Then the set
runs alone, and so does every set under `tests/fixtures/review/`. The first
line stays `status: requested`, and there is no verdict: round 1 has not run.
Lane S2: `nproc` 4, `cpuset.cpus.effective` `16-19`, `memory.max`
`7516192768`, `cpu.max` `400000 100000` (Q4/1). The host's 1-minute load
was 5 to 26 throughout. Branch head at the start: `121eea6f4`.

**The rule, read.**
- Decision "D2 sealed", item 2: every later operation is a `sealed def`
  ("M5's JDK models (`AchatesExec/Jdk`)").
- Item 5: an operation that is not sealed is a bug, which
  `AchatesProof.Sealed` or `review/M3-D2spike` catches.
- PLAN §5's tree lists `AchatesExec/Jdk/{Object,System,Math,Integer,Long,Arrays,Exceptions,Kotlin}.lean`
  as trusted, one module for each namespace.
- `docs/naming.md`, "Unsigned boundaries and external rows (M6)":
  - K's module is `AchatesExec/Jdk/Kotlin.lean`, in namespace `Jdk.Kotlin`.
  - Every model is a `sealed def`, with `.real`, `.holder`, the proved
    `@[csimp]` and its equation, "as above".
  - The `AchatesProof.Sealed` scan covers these names too.
  - The table there is separate from the M5 table, which "remains the 29
    models".

The set's rule (`tools/Library.lean`, item 5 of its header) is that a
`Jdk` holder is exactly `Jdk.<C>.f` for a namespace C of naming.md, and is
declared by `AchatesExec.Jdk.<C>`. Nothing else may sit under `Jdk` but a
model's parts. The set does list the namespaces (`jdkClasses`, five), and
`run.sh` check 2 lists the names from naming.md's M5 table only.

**Kotlin.lean keeps the rule: no finding.** I ran the brought set's library
check on the branch. All 130 operations pass every rule the 116 passed:
- holder form; `csimp` form and the compiler's table;
- the kernel: no reduction of the sealed ground application, reduction of
  `.real`'s, and whnf stuck on the holder;
- the `_def` equation.

That is 130 holders, 130 opaque constants and 610 theorems. Each of the 14
new holders is declared by its own namespace's module, and nothing else sits
under `Jdk.Kotlin`. The sealed `Jdk.<C>.<f>` are exactly naming.md's 29 + 14
rows.

**How the set was brought** (`tests/fixtures/review/M3-D2spike/`, README
section "The M6-T2b reviewer step"):
- `tools/Library.lean`: `Kotlin` joins the five classes. The messages now say
  "six namespaces"; no other change.
- `run.sh` check 2: the sealed `Jdk.<C>.<f>` must equal *both* naming.md
  tables, "JDK models (M5)" (29) and the M6 table (14), 43 in all. Each table
  is read up to the next `###`. The floor is at least 130 sealed (116 before).
  New plant in the gate part: a copy of naming.md without the
  `kotlin.UShort.constructor-impl(S)S` row is caught.
- `tools/Compiled.lean` and check 3: 14 wrappers. In the IR, 10 call
  `.real` (33 JDK in all, 23 before). The four Kotlin constructors, whose
  `.real` is `.ok a`, inline to that body.
  - `run.sh` admits those four only, and only when each wrapper's IR is
    exactly `ctor_0[JResult.ok] x_1; ret`. A planted `ctor_1[JResult.throw]`
    body, tried on a copy of the trace, is caught.
  - 31 new `#guard`s. Each value is the pinned JVM's or the pinned
    kotlin-stdlib 2.4.20's, from `tools/M6Rows.java`, which calls each row
    itself and is unmarked and not run by `run.sh`. They cover:
    - zero divisors at both widths;
    - `MIN` by `-1`, unsigned;
    - the exact −1, 0 and 1;
    - `Intrinsics.compare` (signed) against `uintCompare` (unsigned) on
      `MAX`/`MIN`;
    - high-bit carriers through the four identities.
  - `w_loopUnsigned`: a `partial_fixpoint` loop that binds all 14 in the
    emitter's form, with two JVM values.
- `tools/Dump.lean`, `expected/axioms.txt`: 546 assumption lists (518
  before). Each new model and its `_def` rest on `[]` or `[propext]`; the
  four division and remainder models use `propext`, from the zero test.
  That is within M5's "`propext` and `Quot.sound` at most". The 285 pinned
  statements are unchanged, and every old line is in the dump unchanged.
- `--deep`:
  - The plain copy's IR comparison counts at least 49 JDK wrappers (35 before).
  - Two plants are added under `Jdk`, eight in all: a plain `Jdk.Kotlin.plain`,
    and a sealed `Jdk.Kotlin.stray` declared by the Long module.
  - Both changed deep parts ran from the exact lines of `run.sh` in scratch
    copies. All eight plants were named; the IR comparison was ok, with 68
    `w_jdk_` blocks traced and the plain loops failing in the kernel. The
    full `--deep` did not run.

**Not judged here, for round 1.**
- `AchatesProof/Unsigned.lean` is not imported by the dump: its statements
  are round 1's to read, and a pin follows an approval.
- With the whole runtime plain, `w_loopUnsigned` still builds. s19 likewise
  builds when only the Jdk modules are plain. So the sealing of each M6
  model is judged by check 2's kernel probe on it, not by the loop.

**The set alone** (`bash run.sh .`; the set is `cli`, not `cli loaded`):
**0 failed**, 43.8 CPU s (37.6 user + 6.2 system), 31.7 s wall at load 14
to 15. In the sweep it read 47.1 CPU s, 34.4 s wall at load about 16.5. The
port itself adds about 0.15 CPU s: its two Lean tools, old against new, at
the same load. The set's output is in `M6-T2b/M3-D2spike-alone.txt`.

**Every set alone, as a gate gives them: 113 of 113 ok.**
- Plain sets ran `bash run.sh .`. `cli loaded` sets ran `reads_loaded_gate`
  with `GATE_FRESH=1`, whole then cut, in a scratch memo.
- The order was `review_runs | sort -r`, one at a time, nothing else timed
  beside them.
- 113 sets, 113 `rc=0`, about 44 minutes of wall in seven batches.
  Table: `M6-T2b/sets-step.txt`.
- No probe ran, so no row is judged against a cap. These are raw CPU
  seconds at load 5 to 26:
  - M4-T2b: 82.7 and 80.9 for its two invocations (whole, cut).
  - M3-T3b: 61.2.
  - M6-T4b: 59.5.
  - These match the S2 inflation seen at earlier steps; lane-T gate rows
    read them far lower (M6-T4b 36.2 raw, judged 31.7).

**Kept.** The first line stays `status: requested`. No verdict and no
fixture under `review/M6-T2b`. Next, a continuation records a green lane-T
gate after the request and after this step. Round 1 follows on lane T, then
the affected deep, then the operator's finish.

## Round 1 (reviewer, 2026-10-20): waits for the lane-T gate

**Not run; no verdict.** The brief's first check: the request is committed (first
line `status: requested`, at `ee8508c9`; `main` `da7f45ae4` is an ancestor of
the branch), but the branch's last lane-T gate is not recorded green after it.
The last commit on the branch is builder-trusted's record of the lane-T
continuation (`docs/notes/m6-t2b-lane-t-gate.md`, STATUS line "lane-T
continuation stopped before its gate"): the required root Gradle command
stopped outside the task in `MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate`
(occurrence 2, not the named `MutationNativeTraceTest` exception), so `make gate`
has not run on this branch since the request, and neither `docs/runs/M6.md`
nor the implementation note carries a gate table for it. The request's own
scheduling paragraph says the same: review does not start until a continuation
records a green gate and updates this request.

**Kept.** The first line stays `status: requested`; this round, then the
affected deep, follow once a continuation records the gate green after the
request. No fixture filed, no set run, no gate. Lane T (nproc 4, cpuset
`0,2,4,6`), on `ee8508c9`; the 1-minute load 6.3 at the start. The required
one-off foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
ran before this commit because STATUS changes (its result in the commit message).

**When resumed.** Read the gate record first (green after the request, every
step ok or over budget only), then attack the diff `main...M6-T2b` (the
fourteen sealed scalar models under `lean/AchatesExec/Jdk`, `Sealed.lean`,
`Unsigned.lean`) against `docs/ir-spec.md` sections 4 and 7.2, `docs/naming.md`
"Unsigned boundaries and external rows (M6)" and "Sealed definitions", PLAN
sections 4, 5 and 8, decision "D2 sealed" item 2, and promise `soundness.md`
sections 5 and 6.1 and `assumptions.md` sections 1 and 3, with programs under
`tests/fixtures/review/M6-T2b/`.

## Round 1 (reviewer, 2026-10-21): waits again; the lane-T gate is red in a reviewer set

**Not run; no verdict.** The brief's first check, read again on `0e92efdfe`.
The request is committed (first line `status: requested`; written at
`ee8508c9`, updated at `0e92efdfe`; `main` `068797b70` is an ancestor of
the branch). But the branch's last lane-T gate is **not green**: the
once-only foreground `make gate` on `007a83e1c` (after the request, which is
an ancestor of it) ended with exit 2, `total FAILED` (W329.6/1800 s,
judged 1082.8/2400 CPU s, f1.00, Q4/1), at one check failure. That failure
is neither budget-only nor a wall-limit end:

```text
review fixtures: M3-D2spike                  FAILED (1)         33.3   1510.8     24.6
```

Gradle build, the generated-code build and `review fixtures: M4-T4a` were
cancelled, and the later steps did not run
(`docs/notes/m6-t2b-lane-t-gate-20261021/gate-table.txt`). Commits after the
gate change records only (`git diff --stat 007a83e1c HEAD`: notes, this file
and STATUS). So the round waits again.

**Whose and why (read only; no set run, nothing changed in the set).** The
red set is the reviewer's own, and from its output
(`review-M3-D2spike-failure.txt`) it is stale against the approved text. It
is not a defect of the branch. `tools/Library.lean` admits holders only in
the five M5 namespaces (`jdkClasses`, line 120: Arrays, Integer, Long, Math,
System). `docs/naming.md`, "Unsigned boundaries and external rows (M6)",
names `AchatesExec/Jdk/Kotlin.lean` with the namespace `Jdk.Kotlin` and the
seven K models. So the library check rejects all 42 of their constants, and
`library.txt` stays empty. Every later check in part 2 then fails on that
empty list: 21 failed in all. Parts 3 to 7 passed, including the pinned
statements and assumptions as a subset of the dump. Bringing the set to the
text is a reviewer step:

- add `Kotlin` to `jdkClasses`;
- in `run.sh` part 2, compare the sealed `Jdk.<Class>.<f>` with *both*
  naming.md tables: "JDK models (M5)" (29) and the M6 table (14), 43 in all;
  today's awk reads only the first and would fail next;
- raise the count floor from 116 to 130 (87 Java plus 43 JDK);
- update the header comments and README;
- check the set's power with a plant, such as a sixth namespace `Jdk.Short`,
  which part 2's plants already use, and a missing K row.

Then the set must pass alone, and a lane-T gate must be recorded green after
the request.

**Kept.** The first line stays `status: requested`. No fixture filed, no set
run, no gate. This round, then the affected deep, follow once a
continuation records a green lane-T gate after the request. The container
for this session did not match the brief's lane: `nproc` 4,
`cpuset.cpus.effective` `16-19` (not `0,2,4,6`), `memory.max` 7 GiB,
`cpu.max` `400000 100000`; 1-minute load 2.76 at the start. Only the item-11
root command and the hook's T0 ran here. The required one-off foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` ran before
this commit because STATUS changes; its result is in the commit message.
