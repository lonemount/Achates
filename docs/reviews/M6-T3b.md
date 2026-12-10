status: approved

diff: main...M6-T3b
phase: round 2 approved; main's merge after M6-T2g done (steps (1) to (3)); the affected deep on lane T next

Implements PLAN.md sections 3, 4 (D5/D12), 6.1, 6.3 and 7; docs/ir-spec.md
2.3, 2.6, L38.3–L38.5, L40, 7.1, 10e and the m6-default example;
docs/ownership.md 3, 5.1, 6 (`object-methods`) and 8. The closure's reason
scope implements decision "M6-T3b-F2", item 2. The complete-document API
leftovers are plan/M6.md, "Carried from M5-S3".

**Current handoff:** merge step (2) is committed at `cf94e4982`. The first line requests the merge follow-up and reviewer step (3): restore the reviewer-owned additions preserved in step (1), run its named sets, and read the census resolution. Round 1 and round 2 remain approved on their recorded trees. The remaining gate and affected deep run on lane T after the reviewer-owned step; this L2 session runs neither.

**Earlier handoff (before merge step (2), retained):** round 2 is approved, with no finding ("Round 2", the last section). The first line is round 2's
verdict. Round 1's approval and every earlier step are kept below. Next: the affected deep on lane T after the approval, then
`ops/finish`. Earlier handoff, kept: the post-activation lane-T gate on `d795a8556` passed, all 142 check rows / 119 review sets
ok. Its full table is under "Step after the dry run" below.

## Earlier lane-T gate before round 1 (retained)

**Step (5) completed:** one foreground `make gate` on **`8c6ae79b2`**,
2026-10-21, lane T (nproc 4, cpuset `0,2,4,6`, Q4/1, 7 GiB), nothing
else timed beside it in this session. Main `0b85f44a9` merged conflict-free
at `4b7d5c9a6`; the separate rule 5 STATUS reading is `8c6ae79b2`.
**PASS, exit 0: all 141 check rows / 118 review sets ok, 20 memoized.**

```text
total ok wall=695.9 budget=600 limit=1800.0 C=2177.9 f=1.00 judged=2162.8 Q=4/1 S=2400.0 (wall over the budget)
```

The gate's judged CPU is within its share. No set over its cap, cancelled
step, wall-limit end or rerun. `evidence --all` passed: 12,428 methods
judged and passed, zero pending/fail. The full table is under this task's
"gate green on lane T; round 1 next" STATUS line and in the
[step (5) record](../notes/m6-t3b-f2-step5-lane-t.md), with
[table](../notes/m6-t3b-f2-step5-lane-t/gate-table.txt),
[command result](../notes/m6-t3b-f2-step5-lane-t/gate.json) and
[output](../notes/m6-t3b-f2-step5-lane-t/gate.log.gz).

**Prerequisites checked before the merge/gate:** step (2) `e8e06ba43`,
step (3) `d6f0373a1`, step (4) `e3629bb04`/`4ff0282e0` (no finding), and
the reviewer's merge after C1-N1 `df6f826b6`/`a39c57dd6`, all committed
ancestors. Round 1 reads F1's repair, F2's decided text and returned pins,
and the rest of `main...M6-T3b`; this gate adds no review verdict.

The prior implementation acceptance remains recorded below: 1,704 module
tests, whole golden equality after eleven intentional updates, and all
eight R6 planting representatives passed. Authored changes in this session
record the STATUS reading, validation results and review handoff; main's
automatic merge is preserved.

**Next: round 1**, then the triage dry run, Group D activation, round 2,
affected deep and `ops/finish`. The task remains in progress for those
ordered steps and every waiting line is retained. Earlier waits, findings,
requests and reviewer steps are retained below. No affected deep or
activation runs in step (5).

## Earlier request (retained; before the F1/F2 repairs)

Implements PLAN.md sections 3, 4 (D5/D12), 6.1, 6.3 and 7, from the merged
M6-T3a text: docs/ir-spec.md 2.3, 2.6, L38.3–L38.5, L40, 7.1, 10e and the
m6-default example; docs/ownership.md 3, 5.1, 6 (`object-methods`) and 8.
Also takes the M5-S3 document/constant API leftovers in plan/M6.md,
"Carried from M5-S3": the complete list API, the historical lifter's constant
set and culprit's constant-aware diagnostics. No promise/governance changes.

The reviewer compatibility step is committed at `82206239e`, after the
test writer's header update `be8e63ac8`; its findings F1/F2 and every prior
step are preserved below. Triage updated the companion evidence at `8ecbf2f14`.
The first lane-T gate on `4b1f24bc6`, after main merged at `6bea08217`,
stopped at stored evidence. Triage closed that stop at `0f0b11001`, committing
the line "evidence --all brought to the branch; the gate on lane T again"
and recording all 12,428 methods passing, all 1,956 stored results equal.

**Latest gate:** one foreground `make gate` on **`85b99352a`**, after main
`32b473402` merged cleanly at `3b3703ac2` and rule 5's separate STATUS reading
at `85b99352a`. Lane T: nproc 4, cpuset `0,2,4,6`, nothing else timed beside
it in this session. **FAILED, make exit 2**, exact row:

```text
review fixtures: M5-F3b                      FAILED (1)         24.6   1537.1     23.3
total FAILED wall=292.1 budget=600 limit=1800.0 C=898.2 f=1.00 judged=898.2 Q=4/1 S=2400.0
```

**Owner: reviewer**, per the continuation brief. The set reports two missing
`d4std` rows for `lift-const-d4-loader-defines-classpath` (the existing F1):
`BStd#at(I)I` should move `LIFT CLINIT_SIDE_EFFECT -> ACCEPT` under the plant,
and `BStd.T:[I` should move `absent -> [I root=0 0:[I[1,2,3]`. Its planting
driver reports 66 variants, zero failures; `probes6` reports 421 lines and
two differences. No patch or set repair, re-pin, gate rerun or review verdict
in this continuation. F1/F2 remain recorded below for round 1.

The table has 32 ok rows, one failed, three cancelled (Gradle build,
review/C1-codecache-f1, review/M6-G3) and two accounting rows; no cap or
wall-limit stop. This is a result failure within budget, not budget-only.
`evidence --all` now passes: 12,428 judged and passed, all 1,956 stored results
equal. [Full record](../notes/m6-t3b-gate-again-lane-t.md),
[table](../notes/m6-t3b-gate-again-lane-t/gate-table.txt),
[exact diagnostic](../notes/m6-t3b-gate-again-lane-t/gate-reviewer-stop.txt),
[output](../notes/m6-t3b-gate-again-lane-t/gate.log.gz).

Round 1 follows the gate step's completion; this request does not claim a
green gate. No source fixture has been edited by this builder continuation.

Required foreground root command PASS (W225.626 s), no known native-trace stop;
the strengthened branch-target module test also PASS (W19.741 s).

Acceptance: required lift/own/emit tests plus IR/structure pass (1,704 tests,
including a real marker-helper Lean build); fixtures build passes; all 1,956
IR/manifest goldens and all 10,108 Lean modules compare equal after eleven
intentional updates in two packages; R6 planting passes, all eight representatives.
Every golden diff and five mutation patch refreshes are itemized in
[the implementation/acceptance note](../notes/m6-t3b.md).

The task stays in progress, stopped at the reviewer-owned lane-T gate red. Round 1, the triage
dry run, Group D activation, round 2, affected deep and `ops/finish` remain
later steps. The waiting lines remain. Neither activation nor merge
validation is complete.

## Step before round 1 (reviewer, 2026-10-21): not started, stopped at the precondition

**Not run; no verdict, no set moved.** The brief's first check: the test writer's header updates must be committed before
this step. They are not. On the branch's head `77438af02`, the test writer's only commit is that STATUS line ("test writer stopped,
patch refresh incomplete"): the step stopped at its own precondition, the builder's line 'M6-T3b builder, the five patches refreshed',
which is not committed because `lift-const-d4-loader-defines-classpath` and `lift-const-d4-loader-reused` are still stale
(builder's continuation, `a9f467bf8`; `docs/notes/m6-t3b.md`, "Builder patch-refresh continuation"). `tests/fixtures/kotlin/spec/KtStaticCompanion.kt`
still carries M5-F2a's header (`verdict: REJECT`, `reason: CLINIT_SIDE_EFFECT`; last commit `707a31cc0` on every ref), and
`git diff main...M6-T3b` touches no file under `tests/fixtures/java`, `tests/fixtures/kotlin` or `tests/fixtures/review`. No test-writer
commit on any ref (`git log --all --author=test-writer`) derives the D group's headers again.

**Why it stops.** The step re-pins `review/M5-T1a` to `M5-T1d`, `review/M4`'s kotlinc parts and `review/M6-T3a`'s `expected/verdicts.txt`
to M6-T3a's text; the closed form's sets pin `CLINIT_SIDE_EFFECT` of a companion through `KtStaticCompanion`'s at/size, whose new
`ACCEPT` headers the test writer derives independently. Moving the sets before those headers exist would pin the reviewer's
reading of L38.3/L38.4 alone where the plan wants two derivations, so nothing is moved, no `run.sh` is run and no set's result is
recorded here.

**Next:** the mutation-entry owner adapts the two loader patches; the builder writes the five-patch line; the test writer derives
`kotlin/spec/KtStaticCompanion`'s headers; then this step, on lane L1. Lane L1 (cores 8,10), 1-minute load 10.9 at the start.

## Step before round 1 (reviewer, 2026-10-21, second session): done; findings F1 and F2 for round 1

**Precondition met.** The test writer's line 'M6-T3b test writer, header updates done' is committed (`be8e63ac8`: `kotlin/spec/KtStaticCompanion`'s
`at(I)I` and `size()I` moved from `REJECT`/`CLINIT_SIDE_EFFECT` to `ACCEPT`/`diff+monitor`), after the builder's line 'M6-T3b builder, the
five patches refreshed' (`b4f3a1e4e`). The stop recorded above is superseded; nothing of it is undone. Branch head before this step:
`be8e63ac8`. Lane L1 (cores 8,10).

**The property.** Every review set that pins what M6-T3b's change touches (L38.3's companion production and L38.4's loader of N(D), L40's
marker methods and calls, the checker's callable closure with marker entries, KD4's `OBJECT_METHOD`, and the culprit's constants) pins
what M6-T3a's text gives, derived from the text before the product's line was read; and each `java-patch` the change made the builder
rewrite plants its catalog entry's bug, in its component, and nothing else (decision "M3-mutkinds", item 5).

### 1. The two rewritten patches against their entries (decision "M3-mutkinds")

- **`lift-const-d4-loader-reused`: plants its entry's bug.** The entry: one loader and thread reused across the classes D of a run. The
  rewrite (changed lines `b5c373ab…`, were `caef220a…`) keeps the shared `SharedLoader` and the caller's thread; it now adds each batch's
  whole definitions map (D, and the companion C of L38.4's N(D)) and defines D through it. A second D sees every class an earlier batch
  was given or defined, C included: the entry's bug on the new loader. `review/M5-F3b`'s rows for it (`reused`: `BRz#at()I`
  `LIFT CLINIT_SIDE_EFFECT -> ACCEPT`) hold unchanged. Re-pinned in `review/M5-F3b/expected/changed-lines.sha256` (counts 28/2 unchanged).
- **`lift-const-d4-loader-defines-classpath`: does not plant its entry's bug: finding F1.** The entry: "The loader of the extraction
  defines any class of the class path when the verifier asks for it, not D alone". The rewrite (`ExtractedConstants.java`, 3 added
  lines) puts `world.analysedClasses()` into the map of N(D). `World.analysedClasses()` holds the classes of origin `ANALYSED` only, so
  the mutant leaves out (a) every class of the pinned Kotlin standard library, which is on the class path of every kotlinc fixture
  (`docs/ir-spec.md` 7.1, "The platform"; World's origin `LIBRARY`), and (b) a class-path file under a name the JDK has (the index skips
  it). The patch approved before (M5-F3b-f3, round 2: "the World-backed definition of any class of the class path that the verifier
  asks for") defined both.
  - *Program* (`review/M5-F3b/tools/Std6.java`, group `d4std` of `tools/runs.txt`, class path = the probe's directory, then the install's
    kotlin-stdlib jar): `BStd` with `static final int[] T = {1, 2, 3}`, `at(I)I` reading it, and `static void boom() { throw new
    kotlin.NotImplementedError(); }`; `BStdOk` the same with `IllegalStateException`. The type checker loads `athrow`'s operand class to
    check it against `Throwable`.
  - *Control:* `BStd#at(I)I` `LIFT CLINIT_SIDE_EFFECT` (L38.4: the loader of N(D) has no class of the library; `NoClassDefFoundError`),
    `BStdOk#at(I)I` `ACCEPT` with `[1,2,3]`. *Under the entry's bug:* `BStd#at(I)I` `ACCEPT`, `BStd.T` extracted `[1,2,3]`.
    *Under the rewrite:* the control's lines (no change). *A World-backed reading of the entry*
    (`review/M5-F3b/tools/lift-const-d4-plant-any-classpath.patch`, Plant6 with the patch file): exactly the entry's two rows, and the
    entry's pinned `d4` and `reused` rows, so the rows are reachable by a patch that plants the bug.
  - *Pinned:* the two rows as the entry reads them in `review/M5-F3b/expected/plant.tsv`; the patch's changed lines are left unpinned.
    `review/M5-F3b` fails on the two rows and `review/M3-T18` on the pin until a patch plants the bug (for the builder: answer every name
    `World.classFile` finds, library included, when the verifier asks, as the approved form did).
  - The rewrite still changes results (the builder's 4) and its `caught_by` is unchanged; F1 is the fidelity rule, not catchability.
- The three context refreshes of `a9f467bf8` (`lift-const-d3-second-clinit-unchecked`, `lift-const-d4-all-fields-not-fixed`,
  `lift-const-d4-version50-allowed`) keep their changed lines (hashes equal to `review/M5-F3b`'s pins): no re-read is due.

### 2. The sets the change moves, brought to M6-T3a's text

A pre-sweep of every gate set alone on `be8e63ac8` (section 3's driver) found ten red: `M6-T3a`, `M5-F4`, `M5-F3b`, `M5-F3b-f3`, `M4-T2a`,
`M4`, `M3-T6`, `M3-T3c`, `M3-T18`, `M2-T6a`. The brief's own sets:
- **`review/M5-T1a` to `M5-T1d`: no pin moves.** All four pass on the branch as they stand. None of their files names a companion
  production (`DefaultConstructorMarker`, `Companion` or the five-instruction form appear in none); M5-T1a's Probe5 reads the step-0
  design on probes of D alone, M5-T1b judges hand-written documents and M5-T1c generated ones (`gen5c.py`), none with a marker. M5-T1d's judge reads `review/M1-S1`'s
  `Statics5`, which is brought to the text (below) and with which M5-T1d still passes.
- **`review/M4`, the kotlinc parts.** `KRejectsKt#copyDefault` (the request's pin to derive): `p.copy(y = 5)` calls
  `KRPair#copy$default`, a marker method by L40 (synthetic, static, `$default`, last `Object`, slot 4 never loaded) whose only reason is
  the entry-only `UNSUPPORTED_TYPE:Ljava/lang/Object;` (`docs/ownership.md` 5.1, 8), so in S\*; the call has `aconst_null` right before
  the invocation; hence `ACCEPT reads=["p"] writes=[] ret=value - callees=2`. Its header part becomes `milestone: M6`, `ACCEPT`,
  `diff+monitor` with the same selector (the fixture's entries, and so its goldens, do not move: `fixtures golden` equal); `KRPair` gains
  a `gen` hook on its own line for the differential's inputs (`docs/fixture-format.md` 9.1), two prose lines go for the header's two, and
  no source line moves; `achates diff` on the part: 144 rows, 0 mismatches. The hook's four methods are pinned from the text (the
  companion's constructors, one a marker method in S\*; its `gen` `ACCEPT`; the `@JvmStatic` forwarder `UNSUPPORTED_TYPE` by L38.2). A
  first form that dropped the part from the header was refused by the commit hook's `make t0` (the fixture's entries, so its goldens,
  moved) and was not committed.
  `KRSeal#<init>(Marker)V`: a marker method now lifted, with its own `UNSUPPORTED_TYPE:Lreview/KRSeal;` (an open receiver), the closure's
  `UNKNOWN_EXTERNAL:review.KRSeal#<init>()V` and the marker's reason. `KRSeal$A#<init>()V`: lifted now; own reasons, and by section 8
  `UNKNOWN_EXTERNAL` of the marker constructor at line 42 (F2: pinned as the text gives it). `KAcceptsKt#defaultArg$default`: a marker
  method; `b` joins the parameter and a fresh `KABox` (`AMBIGUOUS_PATH@65`, as `elvis`), outside S\*.
- **`review/M6-T3a`'s `expected/verdicts.txt`** (45 lines move; `probes.txt` and `kd4-census.txt` do not). Every changed line was derived
  from `expected/reading.md`'s "take"/"refuse" rows and the text first. L38.3 takes `K1`, `K1b`, `K2` (a named companion: "the conditions
  never test the spelling"), `K4`, `K8`, `K10`, `K12`, `K13`, `K14`, `K17`, `K18`, `K20` to `K22`, `K24` and `Reader#arr`; it leaves `K3`
  (a superinterface), `K16` (a backward branch), `K7` (a call), `K19`/`K23` (L38.4: a unit exception the verifier needs) refused. L40 and
  section 8 accept the callers of marker methods in S\* (`p.A#use`, `callCtor`, `callCtor2`, `callD2`, `callDflt`, `callExt`, `callF`,
  `callG`, `callH`, `callMany`, `copyB`, `copyNone`, `callOv`, `callPv`, `callVf`, `callPf`; each callee's only reason is its marker's) and
  drop the old lifter `UNKNOWN_EXTERNAL` of `K9#call`, `callO`, `Reader#x` (still refused by L38.2's static of object type); a
  lifter-refused marker method (`ld$default`, `FLOAT`) has the ordinary refused record, without the marker's type row (L40: "before
  section 7's parameter type rows"); `R#copy$default` carries `AMBIGUOUS_PATH`, `UNKNOWN_EXTERNAL:review.R#copy([I)…` and the marker
  reason (5.1's own example); KD4 adds `OBJECT_METHOD` to the lifted overrides `H`, `HAC`, `HB`, `HS` (beside their own reasons), not to
  `HO` (refused by the lifter: "the checker adds none"), and `hh` becomes `UNKNOWN_EXTERNAL:review.H#hashCode()I` (ownership.md 6, its
  named example). `copyR` is pinned as the text gives it (F2). My second reading of L38.3/L38.4 (`Statics5`, below) gives the same
  outcome as the product on every companion probe of the set.

The other sets the change moves:
- **`review/M1-S1`'s `tools/Statics5.java`** (shared by M1-S1, M2-T6a, M4-F2, M5-T1d, M2-T1a): brought to L38.3's companion production
  and L38.4's N(D) from the text alone (the production's five raw instructions once among all initializers, none but `new C` a branch
  target; C analysed, other than D, final, no interface, directly under Object, no superinterface, no field, no `<clinit>`, exactly the
  two constructors of the text's code with no handler and local 0 in any encoding; C's major 50 refused; D and C defined from their bytes
  before any delegation, D first). `review/M2-T6a` was red on `KtStaticCompanion` (the old reading's `CLINIT_SIDE_EFFECT` against the
  golden's extraction); all five consumers pass.
- **`review/M5-F4`**: check 4's reading of Funs' comment block listed every `REJECTED` entry; by `docs/naming.md` ("Which methods",
  "Default-argument markers (M6)") a marker helper in S\* has a function and no comment (`KRPair#copy$default`). `callable_marker`
  leaves out exactly the marker method whose one reason is the entry-only one; a plant listing the helper is reported (eight plants,
  three controls).
- **`review/M5-F3b`**: besides F1's group, `lift-const-d3-multianew-sum-of-counts`'s failure now names `BMulti#at(II)I` (the culprit is
  checked with the constants it reads: `plan/M6.md`, "Carried from M5-S3"), and `lift-cf3-checks-used-classes-only`'s two `cf-dupused`
  rows go: `CfDupUsed` is a class the entry calls, which the entry's cut scope still checks (and the set's round-1 reading said "the
  entry's class and a callee's class stop"); L40's lookup of each call's owner through `World.classFile`, where the patch checks a cached
  class, closed the patch's over-reach.
- **`review/M5-F3b-f3`**: plants `L8b` (the culprit's constant-aware document), `L13j` (`new OnlyD(binary, definitions)`) and `L13i`
  (inside the loader's own `loadClass`) re-anchored with the same broken behaviour; `L11d` (the measurement forgets `define()`) is now
  caught by `L11.define-linkage` and `L11.define-crash` alone, since L38.4's loader defines a name of N(D) when the JVM first asks.
- **`review/M4-T2a`**: `tools/goldens4.py`'s prototype and leaf readings take marker methods as the text gives them (the marked parameter
  left out; the marker entry `REJECT` with exactly one entry-only reason); three plants on KRejects reported.
- **`review/M3-T3c`**: red only on `copyDefault`'s old header part; passes with M4's header. Its `Manifests3c` agrees with the product
  on every golden, including F2's (below).
- **`review/M3-T18`**: red on the two rewritten patches' pins; after `loader-reused`'s re-pin, red on F1's alone.
- **`review/M3-T6`**: red on two stored evidence results, `kotlinc/kotlin/spec/KtStaticCompanion` (still `REJECT`/`CLINIT_SIDE_EFFECT`) and
  `kotlinc/review/M4/KRejects` (still `REJECT` for `copyDefault`, whose part is `ACCEPT` now). They are the golden owner's (triage: `achates evidence
  --update` on the two fixtures, before the lane-T gate); the reviewer may not write `tests/fixtures/expected`.

### Findings for round 1

- **F1** (section 1): `mutation/patches/lift-const-d4-loader-defines-classpath.patch` defines only analysed classes, not "any class of the
  class path"; the entry's rows on `review/M5-F3b`'s `d4std` are not given. Fixture: `review/M5-F3b` (`tools/Std6.java`, `d4std`, two rows
  of `expected/plant.tsv`), with `review/M3-T18`'s unpinned changed lines.
- **F2**: `docs/ownership.md` 8, "Callees", as M6-T3a wrote it: "A lifted method outside S\* is rejected, with its own reasons and
  `UNKNOWN_EXTERNAL:<callee id>` at the `line` of each call whose lifted callee is outside S\*". The product (`OwnChecker`) adds the
  closure's reasons to a method of S and to a marker method outside S\*, never to an ordinary method with own reasons. Before M6-T3a the
  sentence read "A method of S that is not in S\* is REJECTED, with `UNKNOWN_EXTERNAL`…", which the product, the 1,956 goldens and
  `review/M3-T3c`'s second reading follow. Two lines the change moved are pinned as the text gives them: `review/M6-T3a`'s `copyR` (own
  `NULL_ELEMENTS`; `R#copy$default` outside S\*) and `review/M4`'s `KRSeal$A#<init>()V` (own type reasons; the marker constructor outside
  S\*, line 42). The same sentence moves, unpinned, 47 entries of 18 golden manifests (OwnDispatchCha, CallSuper and RecursionArray under
  three compilers, review/M4-T16c LeafOpenShapes, M4-T1c Casts, M4 Rejects under javac and ECJ, M2-T1e RefArgument and RefJoin, M4
  KRejects), the three unmoved lines of `review/M6-T3a` (`HS#hashCode`, `hha`, `hhs`) and five of `review/M4` (`KROpenSub#<init>`, `anon`,
  `useOpen`, `useSealed`, `KRejectsKt$anon$o$1#<init>`); one of the 47 is `RecursionArray#spreadRec`, whose own call would name itself.
  Either the product lists the closure's reasons for every lifted method outside S\* (and those goldens and pins move), or the text
  returns to the earlier scope for ordinary methods while keeping the marker method's own case of 5.1 (`R#copy$default`); then the two
  pins return to the product's lines. Which is the architect's.

### Notes

- N1. `review/M4-T2a`'s `--deep` heap check counts `copyDefault` and `KtStaticCompanion`'s two readers among the methods its interpreters
  cannot run (a marker call; a static read); no failure.
- N2. `review/M4`'s `copyDefault` part is of milestone M6, so the set's own evidence step (a scratch root of milestone M4) defers it; the
  gate's differential and `evidence --all` judge it, and the set's judge pins its verdict and words on every run.
- N3. `review/M5-T1a` to `M5-T1d` have no companion probe; the companion production is judged by `review/M6-T3a` (product verdicts and
  the JVM's loader rows) and by `Statics5` wherever a golden holds one.

### 3. Every gate set's `run.sh` once alone, as a gate gives them

On the tree of this commit (after section 2's edits, the last of them `review/M4`'s `KRPair` hook), every `tests/fixtures/review/*/run.sh` (112 sets) ran once, one at a time, in the gate's order (names
reversed, the timed sets `M1-T4b`, `M3-T2`, `M5-T10b`, `M5-cpubudget` last): a plain set as `bash run.sh .`; a set whose `reads` say
`cli loaded` through `reads_loaded_gate` (fresh, with its two capped runs, "whole" and "trace", when the first passes), sourced from
`scripts/gate.sh` with `short_jvm` and `ACHATES_NO_REBUILD=1` and a scratch memo store. The reviewer's driver is not committed
(`build/rv3b-s0/sweep.sh`). Load is the 1-minute load when the set started; CPU is user + sys of the set's own processes, raw.
The pre-sweep on `be8e63ac8`, before section 2's edits, gave 102 ok and the ten red sets named there.

| set | kind | result | W s | CPU s | load |
|---|---|---|---|---|---|
| M6-T5 | plain | ok | 2.6 | 3.3 | 7.62 |
| M6-T4b | plain | ok | 26.8 | 38.3 | 7.62 |
| M6-T4a | plain | ok | 13.4 | 17.5 | 7.75 |
| M6-T3a | plain | FAIL: F2 (`copyR`) | 6.0 | 8.2 | 7.33 |
| M6-T2d | plain | ok | 16.4 | 20.5 | 7.23 |
| M6-T2a | plain | ok | 25.6 | 31.6 | 6.83 |
| M6-T1e | plain | ok | 7.5 | 10.6 | 6.32 |
| M6-T1d | plain | ok | 27.1 | 31.8 | 6.12 |
| M6-T1b | plain | ok | 12.4 | 17.2 | 5.79 |
| M6-T1a | loaded | ok | 40.1 | 53.0 | 5.71 |
| M6-S1-f3 | plain | ok | 2.9 | 4.6 | 5.54 |
| M6-r12-f1 | plain | ok | 0.2 | 0.2 | 5.50 |
| M6-P1-f1 | plain | ok | 21.5 | 25.0 | 5.50 |
| M6-P1-f1-p7 | plain | ok | 21.1 | 22.4 | 5.33 |
| M6-P1-f1-mw | plain | ok | 0.6 | 0.7 | 5.31 |
| M6-G5 | plain | ok | 5.7 | 7.0 | 5.28 |
| M6-G3 | plain | ok | 32.9 | 39.4 | 5.26 |
| M6-flake-f1 | plain | ok | 1.3 | 1.9 | 5.97 |
| M6-flake3-f1 | plain | ok | 32.1 | 3.3 | 5.97 |
| M6-flake2-f1 | plain | ok | 18.5 | 22.4 | 4.87 |
| M6-F4 | plain | ok | 17.9 | 25.4 | 47.17 |
| M6-F2 | plain | ok | 16.5 | 23.2 | 35.74 |
| M6-F1 | plain | ok | 10.5 | 16.1 | 28.95 |
| M5-T8-f1 | plain | ok | 1.9 | 2.9 | 25.36 |
| M5-T7b | plain | ok | 0.1 | 0.1 | 23.73 |
| M5-T2-f1 | plain | ok | 21.0 | 26.2 | 23.73 |
| M5-T2d | loaded | ok | 10.6 | 12.1 | 19.14 |
| M5-T2c | plain | ok | 27.0 | 37.1 | 16.89 |
| M5-T2b | plain | ok | 7.8 | 8.1 | 12.94 |
| M5-T2a | loaded | ok | 45.8 | 54.7 | 12.38 |
| M5-T1-f2 | loaded | ok | 21.0 | 23.6 | 11.84 |
| M5-T1-f1 | plain | ok | 27.0 | 32.2 | 11.15 |
| M5-T1d | plain | ok | 9.1 | 12.4 | 10.39 |
| M5-T1d-d3 | plain | ok | 8.2 | 11.4 | 9.72 |
| M5-T1c | plain | ok | 14.8 | 18.3 | 9.31 |
| M5-T1b | plain | ok | 2.9 | 4.3 | 9.03 |
| M5-T1a | plain | ok | 9.9 | 11.7 | 8.71 |
| M5-T10b-port | plain | ok | 13.9 | 17.3 | 8.20 |
| M5-T10a | plain | ok | 24.4 | 13.7 | 7.73 |
| M5-t0warm | plain | ok | 3.9 | 1.9 | 7.29 |
| M5-F4 | loaded | ok | 30.0 | 38.0 | 7.74 |
| M5-F3b | plain | FAIL: F1 (`d4std`, two rows) | 25.9 | 31.8 | 7.88 |
| M5-F3b-f3 | plain | ok | 20.2 | 32.1 | 7.48 |
| M5-F3b-f2 | plain | ok | 13.6 | 20.1 | 7.00 |
| M5-F3b-f1 | plain | ok | 3.1 | 3.8 | 8.63 |
| M5-F3a | plain | ok | 13.9 | 18.1 | 8.63 |
| M5-diffmemo | plain | ok | 13.4 | 17.8 | 10.57 |
| M5-deeprow-f1 | plain | ok | 11.6 | 13.9 | 11.33 |
| M4-T8e | loaded | ok | 40.9 | 43.7 | 11.34 |
| M4-T6 | loaded | ok | 20.2 | 26.1 | 9.26 |
| M4-T4b | plain | ok | 26.6 | 32.2 | 8.26 |
| M4-T4a | plain | ok | 19.5 | 26.1 | 7.93 |
| M4-T3b | plain | ok | 4.7 | 5.1 | 10.03 |
| M4-T3a | plain | ok | 17.3 | 20.0 | 10.67 |
| M4-T2b | loaded | ok | 80.9 | 89.3 | 14.98 |
| M4-T2a | loaded | ok | 28.5 | 31.8 | 12.19 |
| M4-T1e | plain | ok | 6.0 | 6.7 | 10.94 |
| M4-T1d | loaded | ok | 23.4 | 33.6 | 11.27 |
| M4-T1c | loaded | ok | 8.8 | 11.3 | 11.88 |
| M4-T1a | loaded | ok | 5.8 | 7.8 | 13.13 |
| M4-T16d | plain | ok | 14.4 | 19.5 | 13.12 |
| M4-T16c | plain | ok | 10.3 | 11.6 | 14.78 |
| M4-T16b | loaded | ok | 8.7 | 10.9 | 14.42 |
| M4-T15b | loaded | ok | 9.9 | 13.0 | 14.27 |
| M4-T15a | loaded | ok | 7.9 | 10.0 | 14.37 |
| M4 | loaded | FAIL: F2 (`KRSeal$A#<init>`) | 4.2 | 5.8 | 14.38 |
| M4-F4 | loaded | ok | 17.8 | 23.6 | 14.59 |
| M4-F2 | loaded | ok | 11.0 | 14.0 | 14.01 |
| M3-T6 | plain | FAIL: two stored evidence results (triage) | 25.1 | 30.2 | 14.22 |
| M3-T4a | plain | ok | 29.9 | 35.7 | 12.93 |
| M3-T3c | loaded | ok | 41.9 | 56.5 | 12.56 |
| M3-T3b | plain | ok | 34.8 | 46.2 | 12.40 |
| M3-T3a | loaded | ok | 24.9 | 35.4 | 12.59 |
| M3-T1c | plain | ok | 11.1 | 20.1 | 11.17 |
| M3-T1a | loaded | ok | 35.5 | 47.4 | 11.94 |
| M3-T18 | plain | FAIL: F1 (the patch's changed lines unpinned) | 0.2 | 0.2 | 11.85 |
| M3-T16b | plain | ok | 13.4 | 14.7 | 11.85 |
| M3-T13a | plain | ok | 37.2 | 35.2 | 11.02 |
| M3-T12 | plain | ok | 29.7 | 16.5 | 11.24 |
| M3-T11 | plain | ok | 13.6 | 14.4 | 9.23 |
| M3-S1 | plain | ok | 10.0 | 14.4 | 8.74 |
| M3-R2 | plain | ok | 15.9 | 16.8 | 8.46 |
| M3-D2spike | plain | ok | 24.5 | 31.7 | 7.47 |
| M2-T6a | plain | ok | 15.3 | 20.6 | 8.04 |
| M2-T3b | plain | ok | 19.7 | 28.7 | 8.10 |
| M2-T3a | plain | ok | 8.9 | 10.4 | 7.29 |
| M2-T2b | plain | ok | 21.0 | 30.3 | 6.64 |
| M2-T2a | plain | ok | 9.4 | 15.1 | 8.23 |
| M2-T1e | loaded | ok | 27.9 | 44.6 | 8.02 |
| M2-T1d | loaded | ok | 30.7 | 48.9 | 8.89 |
| M2-T1c | plain | ok | 5.2 | 8.6 | 9.05 |
| M2-T1a | loaded | ok | 37.7 | 54.5 | 8.97 |
| M2-S1 | loaded | ok | 23.3 | 37.3 | 8.62 |
| M1-T6 | plain | ok | 18.4 | 24.7 | 8.68 |
| M1-T3 | plain | ok | 7.0 | 8.4 | 8.30 |
| M1-T2 | plain | ok | 6.8 | 11.9 | 8.10 |
| M1-T1d | loaded | ok | 26.5 | 38.9 | 8.17 |
| M1-T1a | plain | ok | 11.0 | 16.2 | 7.62 |
| M1-S2 | plain | ok | 5.8 | 9.6 | 7.57 |
| M1-S1 | plain | ok | 16.5 | 19.5 | 7.60 |
| M0-T6 | plain | ok | 16.0 | 18.5 | 9.06 |
| M0-T5 | plain | ok | 10.3 | 11.2 | 11.63 |
| M0-T4 | plain | ok | 5.9 | 7.3 | 12.34 |
| M0-T3b | plain | ok | 2.7 | 2.6 | 13.27 |
| C1-S5-f1 | plain | ok | 18.6 | 27.2 | 13.41 |
| C1-S4 | plain | ok | 8.2 | 10.7 | 14.59 |
| C1-S2-f2 | plain | ok | 6.0 | 6.3 | 14.64 |
| C1-codecache-f1 | plain | ok | 25.5 | 33.2 | 14.35 |
| M5-T10b | plain | ok | 58.2 | 28.2 | 12.01 |
| M5-cpubudget | plain | ok | 46.6 | 27.4 | 10.01 |
| M3-T2 | plain | ok | 6.4 | 6.4 | 10.04 |
| M1-T4b | plain | ok | 18.7 | 20.5 | 9.71 |

112 sets, 107 ok, 5 red; 1969 s wall, 2372 CPU s in sum (user + sys of each set's own run), alone, one after another.
The 1-minute load ranged from 4.9 to 47.2 (other lanes' work; highest at `M6-F4`, `M6-F2`, `M6-F1`); every set but the five
passed at it.

Every red set fails only on its finding's pins or on the stored results named: `M6-T3a` on `copyR` (F2), `M4` on `KRSeal$A#<init>()V`
(F2; its own `achates evidence` step passes, 119 of 119: `copyDefault`'s part of milestone M6 is deferred in its scratch root of milestone M4), `M5-F3b` on the two `d4std` rows (F1), `M3-T18` on
`lift-const-d4-loader-defines-classpath`'s changed lines (F1), `M3-T6` on the two stored evidence results (triage; `achates evidence
tests/fixtures/review/M4/KRejects.kt` with the part's differential result gives 10 judged, 10 pass, `kotlin/spec/KtStaticCompanion` 2 of 2,
and only the stored results differ). No set is over its cap: the
largest are `M4-T2b` (89.3 raw CPU s in its two capped runs, 43.6 and 43.5, at load 15.0; 26.2 and 26.4 at load 3.4 in a
sweep before the last edit), `M3-T3c` (56.5, two runs) and `M5-T2a` (54.7, two runs); every run is under the 60 s cap, read here at a
factor of 1 (no probe), so the gate's judged figures can only be lower. No gate was run:
the gate on lane T is next, after F1 and F2 are answered and triage has updated the two results.

## Lane-T gate before round 1 (builder-trusted, 2026-10-21): stopped

Diff remains `main...M6-T3b`. Prerequisite: reviewer step `82206239e` committed.
Main `068797b70` merged without conflicts at `6bea08217`; separate rule 5
STATUS reading at `4b1f24bc6` found no main-deleted line restored.

One foreground `make gate` on **`4b1f24bc6`**, nproc 4, cpuset `0,2,4,6`,
nothing timed beside it in this session: **FAILED, make exit 2**, with this
single failed step (owner **triage**, stored evidence):

```text
evidence --all                               FAILED (1)         25.6   1568.3     70.7
total FAILED wall=262.0 budget=600 limit=1800.0 C=785.4 f=1.03 judged=756.6 Q=4/1 S=2400.0
```

`kotlinc/review/M4/KRejects.evidence.json`, line 13, still stores
`review.KRejectsKt#copyDefault(Lreview/KRPair;)I` as REJECT/REJECTED;
the current result and the reviewer's committed header are ACCEPT/ACCEPTED.
The command reports 12,428 methods judged and passed, zero pending/fail,
1,955 stored results equal and one different. This is the stored result
already routed to triage in the reviewer step and triage's latest STATUS line.

The table has 21 ok rows, one failed, three cancelled (Gradle build,
review/M3-T13a and review/M5-F3b), two accounting rows. No cap or wall limit
ended a step. The failure is within the CPU share and is not budget-only.
No repair, rerun or new review round; F1/F2 remain for round 1. The task stays
in progress. Triage owns the stored-result update; the operator resumes the
gate step afterwards.

Full [record](../notes/m6-t3b-lane-t.md),
[table with probe readings](../notes/m6-t3b-lane-t/gate-table.txt),
[output](../notes/m6-t3b-lane-t/gate.log.gz),
[exact evidence diagnostic](../notes/m6-t3b-lane-t/gate-evidence-stop.txt).

## Round 1 (reviewer, 2026-10-21): waits for the lane-T gate

**Not run; no verdict.** The brief's first check: the request is committed (first line `status: requested`, since
`c2963f941`; the reviewer step before round 1 at `82206239e`; `main` `068797b70` is an ancestor of the branch), but the
branch's last lane-T gate is not recorded green after it. That gate is builder-trusted's one foreground `make gate` on
`4b1f24bc6` (section above, `docs/notes/m6-t3b-lane-t/gate-table.txt`): `evidence --all FAILED (1)`, make exit 2, with
Gradle build, review/M3-T13a and review/M5-F3b cancelled. It is a result failure, not a budget-only one nor a wall-clock
stop, so it does not count as green. Its one difference is still on every ref: `tests/fixtures/expected/evidence/kotlinc/review/M4/KRejects.evidence.json`,
line 13, stores `review.KRejectsKt#copyDefault(Lreview/KRPair;)I` as `REJECT`/`REJECTED` (last changed `3939a9b27`, M4),
against the committed header `milestone: M6`, `verdict: ACCEPT`, `evidence: diff+monitor` (`tests/fixtures/review/M4/KRejects.kt`
line 22). The branch's head `bd17c3908` is that stop's record; no triage commit and no later gate follow it.

**Kept.** The first line stays `status: requested`; F1 and F2 of the step before round 1 stay open for round 1, unread
against any repair (none is committed). No fixture filed, no set run, no gate. The container was cpuset `16-19`
(nproc 4, `cpu.max` 400000/100000, `memory.max` 7 GiB), not lane T's cores 0,2,4,6 as the brief said; the 1-minute
load 18.1 at the start. The required one-off foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
ran before this commit because STATUS changes (its result in the commit message).

**When resumed.** First triage's update of the one stored result, then a lane-T gate green after it (every step ok, or
over budget only). Then read F1's repair (`lift-const-d4-loader-defines-classpath` re-planted so that N(D)'s loader
defines any class of the class path, the standard library included: review/M5-F3b `d4std` and M3-T18 green) and F2's
settlement (ownership.md 8's closure scope against the product's, the architect's) against their statements, and attack
`main...M6-T3b` against the texts the request names (ir-spec 2.3, 2.6, L38.3–L38.5, L40, 7.1, 10e and the m6-default
example; ownership.md 3, 5.1, 6 `object-methods` and 8; PLAN 3, 4 (D5/D12), 6.1, 6.3 and 7), with programs under
`tests/fixtures/review/M6-T3b/`. The affected deep follows an approval on lane T.

## Round 1 (reviewer, 2026-10-21, second session): waits again; the gate and the round wait for each other

**Not run; no verdict.** The brief's first check: the request is committed (first line `status: requested`), but the
branch's last lane-T gate is not recorded green after it. That gate is builder-trusted's one foreground `make gate` on
`85b99352a` (the request's "Latest gate"; `docs/notes/m6-t3b-gate-again-lane-t.md`): `review fixtures: M5-F3b FAILED (1)`,
make exit 2, with Gradle build, review/C1-codecache-f1 and review/M6-G3 cancelled. It is a result failure within budget, not a
budget-only one nor a wall-clock stop, so it does not count as green. Triage's update closed the earlier stop: `evidence --all`
is ok in that gate (12,428 pass, 1,956 stored results equal).

**The red is F1, as filed, not a stale pin.** The set's two missing rows are the `d4std` rows of `expected/plant.tsv` that the
step before round 1 pinned for `lift-const-d4-loader-defines-classpath`. The patch is the one that step read (`b4f3a1e4e`); no
commit since `82206239e`, the merges of `main` included, touches it or `review/M5-F3b`, and what `main` brought to
`review/M3-T18` (M6-T4b-f1's check 5 and its ports, `95d88c5eb`) is not F1's pin. The reviewer may
neither move those rows to what the patch gives (that pins a patch that does not plant its entry's bug: a loosened check) nor
write the patch (`mutation/patches` is outside the reviewer's paths).

**Measured: no gate on this branch can be green before F1 is repaired and F2 settled.** On the head `d266c4e34`, after the root
Gradle command, the step's driver ran four sets alone, as a gate gives them:

| set | kind | result | the only difference | W s | CPU s | load |
|---|---|---|---|---|---|---|
| M6-T3a | plain | rc 1 | `copyR` without `UNKNOWN_EXTERNAL:review.R#copy$default…` (F2) | 12.0 | 15.4 | 5.71 |
| M5-F3b | plain | rc 1 | the two `d4std` rows (F1) | 31.5 | 41.2 | 6.59 |
| M4 | loaded | rc 1 | `KRSeal$A#<init>()V` without `UNKNOWN_EXTERNAL:review.KRSeal#<init>(…Marker)V@42` (F2) | 5.0 | 7.7 | 6.21 |
| M3-T18 | plain | rc 1 | `lift-const-d4-loader-defines-classpath`'s changed lines and files not the pinned ones (F1) | 0.3 | 0.3 | 5.88 |

The gate cancelled its queue at M5-F3b and never reached the other three; each would fail it too. So by the brief's first check
round 1 waits for a gate that cannot pass before the findings the round is to read are answered: the same deadlock as M6-F6's
round 2 (`c2a3a6967` on its branch).

**Kept.** The first line stays `status: requested`; F1 and F2 of the step before round 1 stay open, with their statements and
repairs as written there; no fixture filed, no set changed, no gate run. Container cpuset `16-19` (lane S2), nproc 4; the
1-minute load 4.9 at the start. The required one-off foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
ran before this commit because STATUS changes: exit 0, no output, W4.6 s, no M6-flake3 stop.

**Routed to the operator** (STATUS, "Needs a human"). Either (a) F1 and F2 go to their owners now, from the step's statements, and
round 1 follows a green lane-T gate (recommended): F1 to the patch's builder (re-plant it so that N(D)'s loader answers every name
`World.classFile` finds, the standard library included, when the verifier asks; `review/M5-F3b` `d4std` green, then the reviewer
reads the patch and re-pins `review/M3-T18`), F2 to the architect (the product lists the closure's reasons for every lifted method
outside S\*, and the 47 golden entries and the eight unpinned lines of `review/M6-T3a` (three) and `review/M4` (five) move with it; or the text returns to the earlier scope for ordinary methods and the
reviewer returns the two pins to the product's lines); or (b) round 1 runs on this gate's record as it is, whose only red is the
reviewer's own open findings, and rejects with them and anything new. (a) keeps the brief's order and lets round 1 read the
repairs; (b) reads the rest of the diff sooner but on a gate whose Gradle build and most review sets did not run.

## Step before round 1, decision "M6-T3b-F2" step (4) (reviewer, 2026-10-21, third session): done; no finding

**Precondition met.** Builder-trusted's step (2) is committed: `e8e06ba43` changes one line of `docs/ownership.md`, section 8,
"Callees", and that line holds decision "M6-T3b-F2", item 2's sentence word for word (a byte comparison of the decision's quoted
text with the file: found, once); its STATUS line, 'M6-T3b builder-trusted, M6-T3b-F2 step (2): the sentence committed', is
`4b3f22074`. F1's repair (step (3)) is committed too: `d6f0373a1`, `docs/notes/m6-t3b-f1-repair.md`. Branch head before this step:
`4b3f22074`. Lane L1 (cores 8,10; nproc 2, `cpu.max` 200000/100000).

**The property.** Every review pin and derivation that reads the closure's reasons gives what section 8's sentence, as the decision
words it, gives: an ordinary method outside S has exactly its own reasons; an ordinary method of S outside S\* has exactly
`UNKNOWN_EXTERNAL:<callee id>` at the `line` of each call whose lifted callee is outside S\*; a marker method outside S\* has its own
reasons, that `UNKNOWN_EXTERNAL` and the entry-only marker reason. And `lift-const-d4-loader-defines-classpath` plants its entry's
bug, in its component, and nothing else (decision "M3-mutkinds", item 5), so its changed lines may be pinned.

### 1. The two pins F2 moved, returned to the text's lines

- **`review/M6-T3a`, `copyR`** (`fun copyR(r: R): R = r.copy()`, `Probe3aKt`, a public top-level function: not synthetic, no
  `$default`, no marker parameter, so ordinary). Its own reason `NULL_ELEMENTS` puts it outside S, so it has exactly that reason; the
  call of `R#copy$default` (outside S\*) adds nothing. Pinned `REJECTED … NULL_ELEMENTS`: the product's line.
- **`review/M4`, `KRSeal$A#<init>()V`** (an ordinary constructor: no `DefaultConstructorMarker` parameter). Its own reasons
  `UNSUPPORTED_TYPE:Lreview/KRSeal$A;` and the class flow `UNSUPPORTED_TYPE:Lreview/KRSeal;@42` put it outside S, so it has exactly
  those; the call of the marker constructor `KRSeal#<init>(Marker)V` (outside S\*) at line 42 adds nothing. Pinned: the product's line.
- Read against the text and left as pinned: `R#copy$default` (a marker method outside S\*: own `AMBIGUOUS_PATH`, the closure's
  `UNKNOWN_EXTERNAL:review.R#copy([I)…`, the marker's: 5.1's own example) and `KRSeal#<init>(Marker)V` (own `UNSUPPORTED_TYPE:Lreview/KRSeal;`,
  the closure's `UNKNOWN_EXTERNAL:review.KRSeal#<init>()V`, the marker's), and the eight unpinned lines F2 named (`HS#hashCode`, `hha`,
  `hhs`; `KROpenSub#<init>`, `anon`, `useOpen`, `useSealed`, `KRejectsKt$anon$o$1#<init>`).
- A census by the three cases (the reviewer's scratch `build/rv3b-f2/item2.py`, not committed: S\* read from the manifest as the
  accepted methods and the marker methods whose one reason is the entry-only one; for each lifted method outside S\* the set C of
  `UNKNOWN_EXTERNAL` at each call, with its statement's line, whose lifted callee is outside S\*): every one of the 1,956 golden
  documents follows the text (800 ordinary methods outside S with no `UNKNOWN_EXTERNAL`, 48 of S outside S\* with exactly C, no marker
  method outside S\*); so do the set's own document of `review/M6-T3a` (9, 2 and one marker method, `R#copy$default`) and a document of
  every method of `review/M4`'s `KRejects` (`extract --closure` of its 48 methods: 22, 1 and one marker method, `KRSeal#<init>(Marker)V`).

### 2. The derivations of item 7, brought to the text

- **`review/M6-F4/tools/scan7.py` and `review/M6-F2/tools/scan8.py`** (the checker's part of `document`): a method with checker pins
  now has exactly its pins (it had the pins and `UNKNOWN_EXTERNAL` for every analysed call outside S), a method of S outside S\* exactly
  the closure's `UNKNOWN_EXTERNAL`; a lifted method of L40's descriptor form (a static `$default` with last parameter `Object`, or an
  `<init>` with last parameter `DefaultConstructorMarker`; `javap -p` prints no `ACC_SYNTHETIC`) is reported `not derived`, since
  neither tool reads the marker's case. Both sets pass unchanged in their counts (M6-F4: 54 records of 11 builds, 3 checker pins, 91
  plants; M6-F2: 13 records of 10 builds, 12 checker pins, 40 plants), as the decision foresaw: no input of theirs has a pinned method
  that calls a method outside S\*, nor a lifted method of the marker form.
- **`review/M4-T2a/tools/goldens4.py`'s `proto_lines`**: a marker method outside S\* now gets, beside the prototype's own reasons and
  the marker's, `UNKNOWN_EXTERNAL` at the statement's line of each call whose lifted callee is outside S\*, S\* being the methods whose
  prototype line is `ACCEPT` before the marker's reason is added (the M4 prototype gives the closure's reasons to members of S only,
  `own.py`'s closure). No golden holds a marker method outside S\* (the goldens' one lifted marker method, `KRPair#copy$default`, is in
  S\*), so the set's results did not move (1,956 documents, 10,501 prototype lines the same). Its power where the shape exists: on the
  48-method `KRejects` document above, the old reading differs from the product at `KRSeal#<init>(Marker)V` alone (it drops
  `UNKNOWN_EXTERNAL:review.KRSeal#<init>()V`), and the new reading equals the product on all 48 lines (scratch `build/rv3b-f2/proto.py`).

### 3. F1's repair, read; `review/M3-T18`'s changed-lines pin re-pinned

The entry (`mutation/catalog.toml`): "The loader of the extraction defines any class of the class path when the verifier asks for it,
not D alone"; spec L38.4 (define only D, delegate to the platform loader or fail). The repaired patch (`d6f0373a1`, 1 added and 1
deleted line in `ExtractedConstants.java`, 26 and 3 in `ConstantExtraction.java`) passes the run's `World` through a new overload of
`ConstantExtraction.read` from N(D)'s one caller (the two older overloads pass `null`, so no other caller changes), and `OnlyD.loadClass`
answers every name outside D and its companion with what `World.classFile` finds on the class path, analysed or library, defined by
`defineClass`, before the platform delegation; a name the class path lacks still goes to the platform loader. That is the entry's bug,
and the same transformation as the form approved at M5-F3b-f3's round 2 and as this step's evidence plant
(`review/M5-F3b/tools/lift-const-d4-plant-any-classpath.patch`), with the `World` an instance field set by the caller instead of a
static; it touches only `lift`. The changed lines hash to `31d873cba5aa…` (computed as `review/M3-T18`'s `patches.py` does) and are
re-pinned in `review/M5-F3b/expected/changed-lines.sha256`, the pin `review/M3-T18` reads (`PIN_SETS`); the counts in `patches.tsv`
were already 1/1 and 26/3, unchanged. No row of `review/M5-F3b/expected/plant.tsv` moved: the set passes with both `d4std` rows and
the entry's `d4` and `reused` rows (66 variants, 423 lines, 0 differences). `git apply --check` of the patch on the head: ok. F1's
repair is round 1's to read with the rest of the diff; this step only pins what it read.

### 4. The touched sets alone, then every set alone

Before the sweep, the required one-off foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` (STATUS changes in
this step's second commit): exit 0, no output, W3.4 s, no M6-flake3 stop. The set edits are commit `e3629bb04` (hook `make t0`:
`total ok wall=7.0 budget=60 limit=180.0 C=8.2 f=1.00 judged=8.2 Q=2/1 S=120.0`). Each touched set alone, with the step's driver
(`build/rv3b-f2/sweep.sh`, the earlier session's `build/rv3b-s0/sweep.sh` with its scratch moved): all rc 0.

| set | kind | W s | CPU s | load |
|---|---|---|---|---|
| M6-T3a | plain | 5.5 | 7.5 | 7.27 |
| M6-F4 | plain | 15.2 | 21.8 | 7.73 |
| M6-F2 | plain | 14.0 | 18.9 | 7.76 |
| M5-F3b | plain | 19.7 | 24.2 | 9.22 |
| M4-T2a | loaded | 20.0 | 22.4 | 10.31 |
| M4 | loaded | 12.8 | 15.8 | 9.22 |
| M3-T18 | plain | 0.2 | 0.2 | 8.42 |

Then every `tests/fixtures/review/*/run.sh` (115 sets; `M6-G7`, `M6-T2h` and `M6-T4b-f1` are new since the earlier sweep's 112) once
alone on `e3629bb04`, one after another, as a gate gives them, in the gate's order (names reversed, the timed sets `M1-T4b`, `M3-T2`,
`M5-T10b`, `M5-cpubudget` last): a plain or Gradle-kind set as `bash run.sh .`, a set whose `reads` say `cli loaded` through
`reads_loaded_gate` (fresh: its "whole" and "trace" runs, each capped), sourced from `scripts/gate.sh` with `short_jvm`,
`ACHATES_NO_REBUILD=1` and a scratch memo store. Unlike a gate, a red would not cancel the rest; none came. Load is the 1-minute load
when the set started; CPU is user + sys of the set's own processes, raw.

| set | kind | result | W s | CPU s | load |
|---|---|---|---|---|---|
| M6-T5 | plain | ok | 1.8 | 2.3 | 5.45 |
| M6-T4b | plain | ok | 22.8 | 32.5 | 5.10 |
| M6-T4b-f1 | plain | ok | 15.4 | 21.4 | 4.28 |
| M6-T4a | plain | ok | 14.4 | 18.8 | 4.98 |
| M6-T3a | plain | ok | 7.7 | 10.4 | 5.73 |
| M6-T2h | plain | ok | 2.4 | 3.4 | 5.91 |
| M6-T2d | plain | ok | 16.8 | 20.8 | 6.32 |
| M6-T2a | plain | ok | 22.3 | 28.0 | 6.92 |
| M6-T1e | plain | ok | 6.3 | 9.1 | 7.38 |
| M6-T1d | plain | ok | 25.3 | 29.7 | 7.67 |
| M6-T1b | plain | ok | 10.2 | 14.0 | 8.47 |
| M6-T1a | loaded | ok | 31.1 | 44.5 | 7.92 |
| M6-S1-f3 | plain | ok | 3.0 | 4.7 | 7.06 |
| M6-r12-f1 | plain | ok | 0.3 | 0.3 | 7.13 |
| M6-P1-f1 | plain | ok | 21.6 | 25.4 | 7.13 |
| M6-P1-f1-p7 | plain | ok | 19.2 | 20.9 | 6.56 |
| M6-P1-f1-mw | plain | ok | 0.5 | 0.7 | 6.44 |
| M6-G7 | plain | ok | 13.6 | 19.3 | 6.33 |
| M6-G5 | plain | ok | 4.5 | 6.1 | 6.34 |
| M6-G3 | plain | ok | 27.4 | 33.4 | 6.32 |
| M6-flake-f1 | plain | ok | 1.3 | 1.9 | 8.02 |
| M6-flake3-f1 | plain | ok | 31.9 | 3.0 | 8.02 |
| M6-flake2-f1 | plain | ok | 15.1 | 15.8 | 7.46 |
| M6-F4 | plain | ok | 16.0 | 22.6 | 34.06 |
| M6-F2 | plain | ok | 16.2 | 22.9 | 29.03 |
| M6-F1 | plain | ok | 9.8 | 15.1 | 25.39 |
| M5-T8-f1 | plain | ok | 1.9 | 2.8 | 23.56 |
| M5-T7b | plain | ok | 0.1 | 0.1 | 23.60 |
| M5-T2-f1 | plain | ok | 21.2 | 26.2 | 23.60 |
| M5-T2d | loaded | ok | 12.0 | 13.4 | 24.27 |
| M5-T2c | plain | ok | 23.5 | 32.9 | 22.59 |
| M5-T2b | plain | ok | 6.8 | 7.0 | 18.23 |
| M5-T2a | loaded | ok | 37.8 | 45.8 | 17.41 |
| M5-T1-f2 | loaded | ok | 22.2 | 24.0 | 12.56 |
| M5-T1-f1 | plain | ok | 26.2 | 30.9 | 12.65 |
| M5-T1d | plain | ok | 10.4 | 13.2 | 16.40 |
| M5-T1d-d3 | plain | ok | 20.2 | 11.4 | 17.65 |
| M5-T1c | plain | ok | 16.3 | 20.7 | 18.61 |
| M5-T1b | plain | ok | 2.9 | 4.3 | 19.67 |
| M5-T1a | plain | ok | 9.0 | 10.6 | 19.37 |
| M5-T10b-port | plain | ok | 10.5 | 13.8 | 19.48 |
| M5-T10a | plain | ok | 23.2 | 12.3 | 19.66 |
| M5-t0warm | plain | ok | 5.4 | 1.7 | 17.08 |
| M5-F4 | loaded | ok | 28.7 | 36.4 | 16.94 |
| M5-F3b | plain | ok | 24.1 | 29.4 | 16.70 |
| M5-F3b-f3 | plain | ok | 18.3 | 29.0 | 15.06 |
| M5-F3b-f2 | plain | ok | 10.9 | 18.8 | 12.87 |
| M5-F3b-f1 | plain | ok | 3.3 | 4.3 | 12.50 |
| M5-F3a | plain | ok | 12.1 | 16.6 | 12.54 |
| M5-diffmemo | plain | ok | 10.7 | 14.5 | 11.85 |
| M5-deeprow-f1 | plain | ok | 10.2 | 11.9 | 11.36 |
| M4-T8e | loaded | ok | 36.2 | 38.9 | 10.94 |
| M4-T6 | loaded | ok | 16.4 | 21.7 | 10.68 |
| M4-T4b | plain | ok | 26.6 | 32.3 | 10.00 |
| M4-T4a | plain | ok | 15.4 | 21.4 | 9.08 |
| M4-T3b | plain | ok | 4.4 | 4.0 | 8.75 |
| M4-T3a | plain | ok | 12.7 | 15.1 | 9.41 |
| M4-T2b | loaded | ok | 78.5 | 86.4 | 9.64 |
| M4-T2a | loaded | ok | 21.1 | 23.9 | 7.94 |
| M4-T1e | plain | ok | 4.3 | 4.9 | 6.60 |
| M4-T1d | loaded | ok | 15.2 | 22.7 | 6.23 |
| M4-T1c | loaded | ok | 5.9 | 7.8 | 5.56 |
| M4-T1a | loaded | ok | 4.3 | 6.0 | 5.28 |
| M4-T16d | plain | ok | 11.1 | 15.4 | 5.01 |
| M4-T16c | plain | ok | 8.7 | 9.9 | 4.71 |
| M4-T16b | loaded | ok | 7.4 | 9.3 | 4.68 |
| M4-T15b | loaded | ok | 8.3 | 11.1 | 6.26 |
| M4-T15a | loaded | ok | 7.4 | 9.4 | 6.14 |
| M4 | loaded | ok | 14.3 | 17.5 | 6.21 |
| M4-F4 | loaded | ok | 15.6 | 21.3 | 5.79 |
| M4-F2 | loaded | ok | 8.2 | 11.7 | 5.30 |
| M3-T6 | plain | ok | 19.2 | 25.5 | 4.94 |
| M3-T4a | plain | ok | 20.7 | 25.4 | 5.03 |
| M3-T3c | loaded | ok | 32.2 | 43.7 | 4.51 |
| M3-T3b | plain | ok | 25.2 | 33.1 | 4.45 |
| M3-T3a | loaded | ok | 22.4 | 30.5 | 4.87 |
| M3-T1c | plain | ok | 10.0 | 18.4 | 5.60 |
| M3-T1a | loaded | ok | 28.7 | 50.0 | 6.89 |
| M3-T18 | plain | ok | 0.2 | 0.2 | 9.04 |
| M3-T16b | plain | ok | 13.5 | 16.4 | 9.19 |
| M3-T13a | plain | ok | 35.5 | 34.2 | 10.12 |
| M3-T12 | plain | ok | 37.0 | 15.6 | 12.04 |
| M3-T11 | plain | ok | 31.7 | 12.4 | 14.54 |
| M3-S1 | plain | ok | 11.9 | 17.2 | 16.66 |
| M3-R2 | plain | ok | 15.2 | 16.0 | 18.26 |
| M3-D2spike | plain | ok | 27.4 | 34.8 | 19.54 |
| M2-T6a | plain | ok | 12.5 | 17.1 | 18.32 |
| M2-T3b | plain | ok | 13.6 | 20.2 | 16.17 |
| M2-T3a | plain | ok | 6.8 | 7.8 | 13.48 |
| M2-T2b | plain | ok | 16.6 | 24.1 | 28.90 |
| M2-T2a | plain | ok | 8.5 | 14.0 | 24.81 |
| M2-T1e | loaded | ok | 23.5 | 38.1 | 21.92 |
| M2-T1d | loaded | ok | 26.4 | 42.7 | 17.37 |
| M2-T1c | plain | ok | 4.0 | 6.6 | 16.11 |
| M2-T1a | loaded | ok | 36.2 | 52.7 | 15.38 |
| M2-S1 | loaded | ok | 21.9 | 35.5 | 13.75 |
| M1-T6 | plain | ok | 16.9 | 24.2 | 13.54 |
| M1-T3 | plain | ok | 6.0 | 7.3 | 11.98 |
| M1-T2 | plain | ok | 5.6 | 9.6 | 11.43 |
| M1-T1d | loaded | ok | 21.7 | 32.5 | 10.75 |
| M1-T1a | plain | ok | 9.8 | 14.2 | 9.40 |
| M1-S2 | plain | ok | 4.4 | 7.9 | 8.80 |
| M1-S1 | plain | ok | 14.6 | 17.1 | 8.80 |
| M0-T6 | plain | ok | 12.2 | 14.1 | 8.30 |
| M0-T5 | plain | ok | 9.6 | 10.5 | 7.66 |
| M0-T4 | plain | ok | 4.7 | 5.7 | 7.41 |
| M0-T3b | plain | ok | 2.3 | 2.2 | 7.13 |
| C1-S5-f1 | plain | ok | 15.3 | 22.4 | 7.13 |
| C1-S4 | plain | ok | 5.2 | 6.8 | 6.27 |
| C1-S2-f2 | plain | ok | 3.7 | 3.9 | 5.85 |
| C1-codecache-f1 | plain | ok | 16.9 | 21.9 | 5.85 |
| M5-T10b | plain | ok | 53.6 | 21.1 | 5.33 |
| M5-cpubudget | plain | ok | 44.4 | 24.0 | 3.93 |
| M3-T2 | plain | ok | 4.0 | 4.1 | 3.49 |
| M1-T4b | plain | ok | 13.5 | 14.7 | 3.49 |

115 sets, 115 ok; 1,812 s wall and 2,146 CPU s in sum, alone, one after another; the 1-minute load ranged from 3.49 to 34.06 (other
lanes' work). No set is over its cap: the largest plain set is `M3-D2spike` (34.8 CPU s); the largest loaded sets are `M4-T2b` (86.4 in
its two capped runs, 41.7 and 43.0, at load 9.64), `M2-T1a` (24.7 and 25.4) and `M3-T1a` (24.3 and 23.5), every run under the 60 s cap,
read here at a factor of 1 (no probe), so a gate's judged figures can only be lower.

**Tried, and nothing broke:** the decided sentence against `e8e06ba43` byte for byte; the three cases over every golden and both
sets' whole documents (above); the old and new `goldens4.py` readings on a document that holds a marker method outside S\* with an own
reason and a callee outside S\*; the repaired patch against its entry, the approved round-2 form and the evidence plant, and its
changed-line counts against `patches.tsv`. No fixture filed: the step moves pins to the text and finds nothing new.

**Kept.** The first line stays `status: requested`; F1 and F2 are for round 1 to read with the rest of `main...M6-T3b` (decision
"M6-T3b-F2", item 8, step (6)). No gate. **Next:** builder-trusted's one lane-T gate (step (5)), then round 1.

## Main merged after C1-N1 (reviewer, 2026-10-21, fourth session): two files resolved; step (5)'s gate next

**The merge.** Before step (5)'s gate, `main` at `17ba31bc2` (C1-N1's merge) is merged into the branch at `df6f826b6` (parents
`4ff0282e0`, `17ba31bc2`; merge base `32b473402`). Lane L1 (cores 8,10). `git merge-tree --write-tree --name-only HEAD main` named two
files, both the reviewer's: `tests/fixtures/review/M5-F3b-f3/README.md` and `tests/fixtures/review/M5-F3b/expected/changed-lines.sha256`.
Every other file is as git merges it (among them `Lifter.java`, `Refusal.java`, `catch-census.txt`, `STATUS.md`, M5-F3b-f3's
`tools/plants.txt` and `mutation/patches/lift-const-d4-all-fields-not-fixed.patch`, each changed by both sides in separate hunks).

**The property.** Every review pin that reads a mutation patch holds the sha256 of that patch's changed lines as the merged branch has
them, each read against its entry; no pin is moved to a patch that does not plant its entry's bug, and both sides' lines are kept.

- **`changed-lines.sha256`.** Each pin re-derived from the merged patches with review/M3-T18's `changed_lines`. Four differ between
  the sides: `lift-const-d4-all-fields-not-fixed` hashes as C1-N1's pin (`e79fa29d`): git takes C1-N1's two Lifter hunks (step 1 is
  `Refusal.scan`; step 2, `Refusal.unreachable`, the context after the class and link rows) and this branch's `ExtractedConstants`
  hunk, whose move here was context alone (the companion's two lines and the definitions map); read on the merged `Lifter`: the same
  empty scan at step 1, the same deferred scan and requested-field filter, the entry's bug. The two loader patches hash as this
  branch's pins (`31d873cb`, `b5c373ab`; main left them as at the base); `lift-jdk-narrow-arg-range-unchecked` as C1-N1's (`4c660aa5`;
  this branch left it). The other 61 hash as both sides pin them. Both sides' comments are kept and one paragraph says this. Every
  `+` line of both sides' diffs from the base is in the file. All 103 patches pass `git apply --check` on the merged tree.
- **M5-F3b-f3 `README.md`.** C1-N1's paragraph (`L5a`, `V2b` re-anchored), then this branch's section (`L8b`, `L13i`, `L13j`, `L11d`),
  then a paragraph for the merge: git merges `tools/plants.txt` from both sides (separate hunks); the Judge applies all 92 plants in 17
  files on the merged sources, and no pin moves.

**Alone on the merged tree** (the reviewer's sweep driver: the gate's `run.sh` form, plain sets; 1-minute load 13 to 14 from other
lanes), after the root Gradle command built the install:

| set | rc | wall s | user+sys CPU s | result |
|---|---|---|---|---|
| review/M5-F3b | 0 | 28.1 | 34.0 | plant6 66 variants, 0 failures; probes6 423 lines, 0 differences |
| review/M5-F3b-f3 | 0 | 21.1 | 33.8 | 108 check lines, 92 plants compiled, 89 caught lines; G0 3/3; census ok |
| review/M3-T18 | 0 | 0.3 | 0.3 | 103 entries, 0 failures; checkpatches self-test 23/23 plants caught |

No red, so no builder's patch is named. No fixture filed: the merge moves no pin to a new value that either side had not read.

**Kept.** The first line stays `status: requested`; F1 and F2 for round 1. **Next:** builder-trusted's one lane-T gate (step (5)),
then round 1.

## Round 1 (reviewer, 2026-10-21, sixth session): approved; no finding

**Precondition met.** The request is committed (first line `status: requested`, phase "M6-T3b-F2 step (5) gate green on lane T;
round 1 next"), and the branch's last lane-T gate is green after it: builder-trusted's one foreground `make gate` on `8c6ae79b2`,
**PASS, exit 0, all 141 check rows / 118 review sets ok** (20 memoized), no cap failure, cancelled step or wall-limit end; judged
2,162.8/2,400 CPU s, wall over the budget only (`docs/notes/m6-t3b-f2-step5-lane-t/gate-table.txt`). The record is `1d071414d`, the
head; it changes only notes, STATUS and this file. `main` `0b85f44a9` is the merge base. Lane S2 (cpuset 16-19, nproc 4); 1-minute
load 1.3 at the start. Nothing timed ran in this session. The required one-off foreground `./gradlew -q -Pachates.t0=true test
:frontend:cli:installDist` ran before the first commit (STATUS changes): exit 0, no output, W4.8 s, no M6-flake3 stop.

**The property.** L40: a method the lifter takes as a marker method is one whose last argument no instruction reads or writes. A call
of it is modeled only when its omitted argument is the effect-free `aconst_null` right before the invocation, on every path into it.
L38.3/L38.4: a companion production is read only when every clause on the five instructions, on f and on C holds. N(D) is defined
from the unit's bytes alone, and C at major 50 is `VERIFIER_CHOICE`. Section 6, KD4: a lifted instance `equals`/`hashCode`/`toString`
of Object's descriptor is refused with `OBJECT_METHOD`, private ones included, and static lookalikes are not. Section 8, as decision
"M6-T3b-F2" words it: an ordinary method outside S has its own reasons only, and an ordinary method of S outside S\* has exactly the
closure's. A marker method outside S\* has both and the marker's. A marker method in S\* is callable with one entry-only reason, and
the emitter gives it a function and no registry entry.

### The earlier findings, against their statements

- **F1** (`lift-const-d4-loader-defines-classpath` defined only analysed classes). The repair `d6f0373a1` was read at step (4) against
  the entry, the approved M5-F3b-f3 form and the evidence plant. The patch's bytes are the same on the head as at `4ff0282e0`, and so is
  its pin `31d873cba5aa…` in `review/M5-F3b/expected/changed-lines.sha256` (the other two pin moves there are C1-N1's, from the
  reviewer's merge). The green gate ran `review/M5-F3b` (`d4std` rows) and `review/M3-T18`, both ok. **Repaired.**
- **F2** (section 8's scope). Decision "M6-T3b-F2", item 2's replacement text occurs in `docs/ownership.md` once, byte for byte. The
  old sentence occurs nowhere, and `git diff main...HEAD -- docs/ownership.md` is that one line. The two returned pins (`review/M6-T3a`
  `copyR`, `review/M4` `KRSeal$A#<init>()V`) are unchanged since step (4), and both sets are ok in the gate. The new set's section-8
  probes read the three cases from the decided text (below), and a plant of the old scope is caught. **Settled as decided.**

### The new set: `tests/fixtures/review/M6-T3b/` (filed)

`tools/Gen3b.java` builds the classes of package `r3b` with ASM. `run.sh` runs `bin/achates extract --closure`, `check` and `lean` on
them. It compares every method of the document (the IR's form, then the manifest's status and sorted reasons) with
`expected/reading.txt`. That reading was written from the texts before the product ran, and no tool rewrites it. It checks the
emitted package against `docs/naming.md`, and pins the pinned JVM's lines in `expected/probes.txt`. A `reads` file declares `cli` and
`lean/lean-toolchain`; `scripts/gate.sh --prove-reads M6-T3b` passes with only what it declares. No file carries the fixture marker.
It has no wall-clock check, so it is not a timed set. Alone: W3.5 s, 7.4 CPU s.

- **L40's form** (one clause changed at a time): the canonical `ok$default`, `l2$default` (a `long` before the mask) and
  `Box.<init>(IILDCM;)V` are lifted with the marker at its position. Their entries are `UNSUPPORTED_TYPE:<marker>` alone, and their
  callers are accepted. These are refused by the ordinary type row, and their callers are `UNKNOWN_EXTERNAL`: a guarded `aload s`
  (`rd$default`), a guarded `astore s` (`st$default`), `lstore s` (`ls$default`), `lstore s-1` (`lw$default`), no `ACC_SYNTHETIC`
  (`ns$default`), a last `String` (`str$default`), and a guarded `aload s` in a constructor (`Box.<init>(JLDCM;)V`). The JVM's results
  are the same for a null and a non-null marker on every one: the closed form, not an observable difference, decides.
- **L40's call rule**: a `newarray` in the marker's place (`callArr`), `aconst_null; nop` (`callNop`; L21: a `nop` is never looked
  through) and an invocation that is a branch target behind an `aconst_null` (`callTgt`). Each gives `UNKNOWN_EXTERNAL` of the callee
  at the invocation (offsets 5, 4 and 9).
- **L38.3/L38.4's production** (D `r3b/G<n>`, C `r3b/G<n>$C`). Accepted: the text's form, `new C` as a branch target, C with another
  static method, C's `()V` private. `CLINIT_SIDE_EFFECT`: C not final, an instance field, a static `ConstantValue` field, a `<clinit>`,
  a `nop` in C's `()V`, the marker constructor calling `Object.<init>`, a third constructor, f not final, two productions, the
  initializer reading f, a `nop` in the five instructions, a superinterface (`Serializable`), f of type `Object`, C's marker
  constructor private (the JVM's `IllegalAccessError`). `VERIFIER_CHOICE`: C at major 50. In L38.4's loader the JVM extracts
  `[1, 2, 3]` for every refused probe but the last, so each refusal is the clause's.
- **KD4**: `H#hashCode()I` and the private `H2#hashCode()I` are `OBJECT_METHOD`. The static `M#hashCode()I` and `H2#hashCode(I)I` are
  accepted, and `hh` is `UNKNOWN_EXTERNAL:r3b.H#hashCode()I`.
- **Section 8's three cases**: `mh$default` (a marker method of S outside S\*) has `UNKNOWN_EXTERNAL:r3b.H#hashCode()I` and the marker
  reason. `mr$default` (a marker method outside S) has `ALIAS_RETURN`, that `UNKNOWN_EXTERNAL` and the marker reason. `callMh` and
  `callMr` (ordinary, of S) have the closure's reason alone. `orr` (ordinary, outside S) has `ALIAS_RETURN` alone.
- **The emitter**: functions for the three marker methods in S\* (`r3b.M.«ok$default»`, `r3b.M.«l2$default»`,
  `r3b.Box.«new_IILkotlin/jvm/internal/DefaultConstructorMarker;_V»`) and no registry entry for them; none for `mh$default` or
  `mr$default`; 11 registry entries, the accepted ones.

**Result on the branch: every line equals the text's reading** (54 IR lines, 54 manifest lines, the emitter check, 45 JVM lines).
**Power**: ten product plants were caught, each a one-line edit compiled against the install and swapped into a copy of its jar in a
scratch root (`build/rv3b-r1/plant.sh`, not committed). They were: loads of s ignored; the s-1 two-slot rule; the synthetic flag; the
branch-target test of the call rule; C's final clause; C's field clause; C's major-50 check; KD4 on private methods; a registry entry
for marker helpers; and the closure's reasons on an ordinary method outside S (the F2 shape).

**Tried, and nothing broke.**
- Marker recognition reads full code: World's nodes come from `ClassFiles.parse`, `EXPAND_FRAMES`, no `SKIP_CODE`.
- `OBJECT_METHOD` joins the own reasons before S is formed. `staticReads`, `closedWorld` and `externalClosure` run over every lifted
  method's scan, marker callees included, so a caller's `extracted_constants`, `closed_world` and `externals` reach through a marker
  helper.
- V-MARK-2 fires at `localPlace`, which `arrayOperand` also uses, and at an `assign` target. The class set reads only call arguments,
  so the marker type never enters it.
- The checker's `FunctionNames` and the emitter count overloads over the same set, every method of the document.
- The grammar's branch targets are gathered before its instruction pass, over `Code` without pseudo-instructions.
- `ExtractedConstants` keeps L38.5's stage order: L38.1, L38.2 (flags, descriptor, class, writer scan), names, grammar, D's then C's
  major 50, extraction. `OnlyD.loadClass` answers a name of N(D) before delegation and delegates every other name.
- One emitted package of the set (with the constructor helper) was built once with `lake build` (W1.6 s). Its model gives the JVM's
  results on four inputs (`callOk(5)`, `callOk(-3)`, `callL2(5L)`, `mk(5)`). This was one-off and is not in the set.

**Verdict: approved.** No finding; F1 repaired, F2 settled as decided. **Next** (decision "M6-T3b-F2" and the request): the triage
dry run, Group D activation, round 2, the affected deep on lane T after the approval, and `ops/finish`.

## Step after the dry run (reviewer, 2026-10-21, lane L2): mismatches 2 to 4 done; the activation next

**Precondition met.** Triage's dry run (`dcd3f6281`; `docs/runs/M6.md`, "M6-T3b — dry run"; `docs/runs/M6-T3b-dry/`) gave
mismatches 2 to 4 to the reviewer. The test writer's step on mismatch 1 is committed (`e1e4c11dc`, STATUS line "M6-T3b test writer,
the dry run's mismatch 1 settled"). It records no question for the architect: its reading finds the question closed by the texts
(`NULL_ELEMENTS` for the `null` in `w`'s slot). Lane L2 (cpuset `9,11`, nproc 2); 1-minute load 2.0 to 10.7 over the session (other
lanes). The first line of this file stays `status: approved` (round 1). This step changes no product code, fixture, golden or
stored result: only the three sets' files, this record and STATUS.

**The property.** Each of the three sets pins what the texts give for the tree after group D's activation, as the dry run's clone
shows it, and nothing it checked before is loosened. A wrong marker member, a missing census line and the state before the
activation each still turn their set red. Each of those was planted, run and is recorded below.

### Mismatch 2: `review/M3-R2`, the param order table

`docs/ir-spec.md` 2.3: a param has the optional `"kind":"marker"`, absent on an ordinary parameter. Section 9, rule 4's param row:
`name`, `type`, `nullable`, `unsigned`, `kind`, with `kind` absent for an ordinary parameter and otherwise exactly `"marker"`.
`tools/Canon2.java` had the first four only. The activation's 13 new IR goldens move the gate's 400 (`gatePick`) onto
`kotlinc/kotlin/ownership/OwnKtDataCopyArray.ir.json` (`copy$default`'s `p3`). On the branch the 400 hold no marker document; the
stored `review/M4/KRejects` has one but was never sampled. Only the sample moved: no golden is wrong.
- `Canon2` writes `kind` after `unsigned` and throws on a `kind` that is not the string `"marker"`.
- `Probes.m6`, 15 new probes (476 in all), check the member whatever the sample holds:
  - 10e's example `m6-default`, valid (the writer's bytes are section 9's);
  - the example with `kind` written first, valid and written back last;
  - 10e's nine violation patches, each applied by hand, with its row's rule among the errors (V-MARK-1 ×3, V-MARK-2 ×2, V-CALL-1 ×2,
    V-TYP-1 ×2);
  - four texts the member forbids, any error: `"Marker"`, `true`, the member twice, `kind` on a `ret`.
- `reads` is unchanged.

The four sets that compile these tools (`M4-T1a`, `M4-T16b`, `M5-T1b`, `M6-T4b`) pass with them on the activated copy (below).

### Mismatch 3: `review/M6-T3a`, `expected/kd4-census.txt`

Re-pinned from the text first, then compared with the clone's census. The activation adds group D's manifests, which hold 12
entries of the three names: `Tag`'s three in `OwnKtDataClassEquals` under javac, ecj and kotlinc, and `Pnt#equals`, `#hashCode`,
`#toString` in the kotlinc `OwnRecordEquals`, `OwnRecordHashCode` and `OwnRecordToString` (7.1's closure: each file's caller calls
that one). Read with `javap -c -p` on the clone's class files against section 7's four steps:
- javac and ecj, record `Tag` (super `java.lang.Record`): scan rows only. `ObjectMethods`' `invokedynamic` (`INVOKEDYNAMIC`, at 1 or
  2), and `UNSUPPORTED_TYPE` (no `at`) for `equals`' `Object` parameter and `toString`'s `String` return. No call, so no step 4.
- kotlinc `Tag`/`Pnt#equals`: `UNSUPPORTED_TYPE:Ljava/lang/Object;` and `UNSUPPORTED_INSN:instanceof` at 8 (a final class in no
  closed tree: the scan's last row). The `if_acmpne` at 2 and the `checkcast` at 17 are step 3's type rows, which step 1's reasons
  pre-empt.
- kotlinc `#toString`: `UNSUPPORTED_TYPE:Ljava/lang/String;` and `makeConcatWithConstants`' `INVOKEDYNAMIC` at 8.
- kotlinc `#hashCode`: no scan or type row. Step 4 gives `UNKNOWN_EXTERNAL:java.lang.Integer#hashCode(I)I` at 4 and at 16 (7.2 leaves
  `Integer.hashCode` unlisted): two reasons, which the census prints alike.

Every one is refused by the lifter, so KD4's `OBJECT_METHOD`, the checker's own judgement of a lifted method (`docs/ownership.md`
6), moves none. The pin now has 22 entries, 0 accepted, and the 10 earlier lines are unchanged. **The clone's census equals the
derived pin byte for byte.** The clone's IR has every one as a `refused` record with exactly those codes and offsets.

### Mismatch 4: `review/M6-F2`, section 5

Section 5 pinned group D before its activation: ten waiting lines for M6-T3b, no golden. The activation removes the lines and
writes the goldens by design (`plan/M6-tasks.md`, "Waiting fixtures": "Each group's last activation commit writes its Done line
and removes its lines"). The candidate STATUS removes exactly the twelve group D lines (the ten files, `review/M6-T3a/`,
`review/M6-T3b/`) and adds the Done line.
- `tools/catalog8.py` holds group D to group none's rule: no waiting line, and under every compiler of its header an IR, manifest,
  evidence and Lean golden (13 builds). Group N keeps its rule: twelve lines waiting for `M6-T1b, M6-T1e, M6-T1c, M6-T1d`, no golden.
- Three plants were moved off group D's lines and files, which the activation made stale; their anchors are now group N's.
- Five plants are new: one group D line back, all ten back, a group D IR golden gone, a group D evidence result gone, and every
  group D golden gone. That makes 17, up from 12, and `run.sh` greps the new summary and count.
- `reads` declares the 13 builds' IR, manifest, Lean and evidence result, since check 5 reads which exist.
- Checks 1 to 4, 6 and 7 still judge the seven group-none files only.

### Runs, each set alone

Each set ran from the root it judges, as the dry run ran its 119, with the worktree's `run.sh`. My first runs from the worktree's
directory were redone this way: there the CLI reads the worktree's STATUS.md, and review/M3-T6 then lists group D as not active.
Timed with python's `getrusage` (no `/usr/bin/time` in the container); raw CPU seconds, no probe factor.

| set | the dry run's clone `build/m6t3b-dry` | the clone with mismatch 1 replayed | the branch (before the activation) |
|---|---|---|---|
| M3-R2 | ok, W10.9 s, C11.6 s | ok, W10.8, C11.6 | ok, W10.3, C11.0 |
| M6-T3a | ok, W4.9, C7.4 | ok, W4.7, C7.1 | red, as pinned: census 10 of 22 entries |
| M6-F2 | **red, one line**: `kotlinc` `OwnKtDataCopyArray` lacks its evidence result; W11.9, C16.6 | ok, W11.4, C15.9 | red, as pinned: 10 waiting lines, 13 builds without goldens |

- **The clone's one red is mismatch 1's, not the set's.** The clone is `git archive` of `ad9dfc7e0`, before `e1e4c11dc`. Its
  `evidence --all --update` had one failure (`dup`'s old header) and did not write that pair's result; the dry run lists 11 of 12 as
  writable.
- **The replayed copy** is `build/rv3b-dry/act`: a real copy of the clone, not hardlinked, so nothing writes into triage's scratch.
  In it, `e1e4c11dc`'s header, then `fixtures build`, `fixtures golden --update` and `evidence --update` of that one file. Only line
  numbers moved in its kotlinc IR, manifest and Lean (the header grew six lines; `dup` stays `NULL_ELEMENTS`). The result was
  written, 4 of 4 pass.
- On that copy: `scripts/gate.sh --prove-reads M6-F2 M3-R2` passes with only what each declares (W47.5 s). These sets were also ok
  alone from its root: `M1-S1`, `M2-S1`, `M2-T6a`, `M3-S1`, `M3-T3c`, `M3-T6`, `M3-T12`, `M3-T18`, `M3-D2spike`, `M4-F4`, `M5-F3a`,
  `M5-T1d-d3` (each set whose reads cover the whole fixture tree or review paths), and `M4-T1a`, `M4-T16b`, `M5-T1b`, `M6-T4b`. None
  of the three sets' files carries the fixture marker, so no fixture listing moves.
- M3-T3c and M3-T6 were the dry run's other two reds, both from mismatch 1. Both are ok on the replayed copy. That is an observation
  for the activation's own run, not this step's verdict.
- Largest CPU of the three: M6-F2, 16.6 CPU s, under the 60 s cap. None has a wall-clock check, so none is a timed set.

### Plants, each caught (run whole, rc 1)

| set | plant | caught by |
|---|---|---|
| M3-R2 | the sampled golden's marker with `kind` first | corpus: not canonical |
| M3-R2 | `kind` between `type` and `nullable` | corpus: not canonical |
| M3-R2 | `"kind":"Marker"` | corpus: invalid (V-SYN-2) |
| M3-R2 | the marker's `kind` deleted | corpus: invalid (V-CLS-2) |
| M3-R2 | `kind` on the ordinary `p2` as well | corpus: invalid (V-MARK-1) |
| M3-R2 | the marker `nullable: true` | corpus: invalid (V-MARK-1) |
| M3-R2 | `Canon2` without `kind` (the old table), on the clone and on the branch | `a member the order table does not have: kind` |
| M3-R2 | `Canon2` with `kind` first, on the clone | two probes and the corpus |
| M3-R2 | the same, on the branch (no marker in the sample) | the two probes alone |
| M6-T3a | the activated copy without kotlinc `OwnRecordHashCode`'s manifest | census: 21 of 22, the line missing |
| M6-T3a | `OBJECT_METHOD` added to kotlinc `Tag#hashCode()I`'s manifest entry | census: the line differs |
| M6-T3a | the state before the activation (the branch) | census: 10 entries |
| M6-F2 | 17 plants in `catalog8.py` (the 12 kept or moved, and the 5 new ones above) | 17 of 17 |
| M6-F2 | the state before the activation (the branch) | check 5, 29 lines |

Each plant ran on a scratch copy (`build/rv3b-dry/r2plant/<name>`, `c2/<name>`, `act`), and every copy was restored or left aside;
the clone was only read.

### Tried, and nothing broke

- Every IR golden on the clone that has a marker parameter: two (`kotlinc/review/M4/KRejects` and the new `OwnKtDataCopyArray`), each
  canonical under `IrWriter` and Canon2. Only the second is in the gate's 400. `run.sh --deep` on the replayed copy reads every
  golden: 476 probes, 2,057 valid documents canonical under both writers, the fuzz at 40 rewrites per seed, all ok (W108.8 s,
  C130.8 s; `make deep`'s portion, no cap).
- The census's derivation against the clone's IR: the 12 records are `refused` with the derived codes at the derived offsets, so the
  manifests copy the lifter's reasons and the checker adds none.
- Checks 1 to 4, 6 and 7 of M6-F2 stay on the group-none files and are unchanged on the activated tree. Group D's headers are judged
  by M3-T3c (headers against manifests) and `evidence`; both were ok on the replayed copy.

**Done.** Mismatches 2 to 4 are brought to the texts and to the activated state; no finding against builder-trusted. **Next:** the
activation, run once (triage), whose clone is the candidate STATUS plus `e1e4c11dc`. There, M6-F2's one red on the dry run's clone
closes, and M3-T3c and M3-T6 should be green as on the replayed copy.

### Post-activation gate on lane T (builder-trusted, 2026-10-21): green; round 2 next

The activation prerequisite is committed at `8d0a45bdf`: triage's required
line records `evidence --all` green, 12,477/12,477 pass and 1,969 stored
results equal. All four dry-run mismatch repairs precede the activation.
Main `56ca80397` merged conflict-free at `92d1f27c0` after a conflict-free
`git merge-tree`; only its automatic `agents/models.toml` change was merged.
The rule 5 STATUS comparison is committed separately at `d795a8556`: no
main-deleted line was restored by the union driver. Required foreground
item 11 commands and both mandatory hooks passed; no M6-flake3 occurrence.

**One foreground `make gate` on `d795a8556`: PASS, exit 0. All 142 check
rows / 119 review sets ok (62 memoized).** Lane T remained nproc 4,
cpuset `0,2,4,6`, Q4/1, 7 GiB; nothing else timed beside it in this session.
W321.4/1800 s, budget 600 s; C964.4/f1.00, judged 964.4/2400 CPU s.
No failed row, cap failure, cancellation, wall-limit end or rerun.

`evidence --all`: 12,477 judged and passed, zero pending/fail, 87 expected
stops; all 1,969 stored results equal, none stale/different/missing. All
1,969 IR/manifest and 10,175 Lean goldens equal. In particular, the three
sets updated after the dry run (M3-R2, M6-T3a and M6-F2) and this task's
review set all passed. This gate adds no reviewer verdict.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.1   1797.3      0.2
achates fixtures lint                        ok                  0.3   1795.9      0.5
achates fixtures build                       ok                  1.1   1795.5      2.0
achates fixtures list                        ok                  0.5   1794.4      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1793.8      0.0
mutation runner self-test                    ok                 18.8   1793.8     46.8
deep verdict judge self-test                 ok                  0.3   1775.0      1.0
make check-promise                           ok                  0.0   1774.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
gradle build                                 ok                  6.4   1795.9      3.5
golden IR and Lean of the fixtures           ok                  2.7   1497.3      2.3
JDK/Kotlin model closure (49 roots)          ok                  1.3   1488.9      1.2
make check-roles                             ok                  1.4   1516.1      1.0
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 18.9   1564.5     19.0     1.05     18.0       20/15ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 23.4   1666.9     13.7     1.09     12.5       22/13ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1   1667.1      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 14.3   1545.5     18.0
review fixtures: M2-T1a                      ok                  0.1   1690.1      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.1   1667.4      0.1
review fixtures: M2-T1e                      ok                  0.1   1671.5      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 18.3   1690.1     21.2     1.10     19.2        12/6ms
review fixtures: M2-T6a                      ok                 13.4   1530.6     14.7     1.02     14.4       20/12ms
review fixtures: M3-D2spike                  ok                 35.5   1610.1     23.8     1.06     22.3      137/89ms
review fixtures: M3-R2                       ok                 13.4   1544.1     10.9     1.04     10.4        13/6ms
review fixtures: M3-S1                       ok                 10.3   1504.1     10.6     1.04     10.1        11/7ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 37.9   1690.0     12.5     1.10     11.3        20/9ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1486.0      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.1   1507.6      0.1
review fixtures: M3-T1c                      ok                 10.4   1503.5     14.2     1.04     13.6        11/7ms
review fixtures: M3-T3a                      ok                  0.1   1514.2      0.1
review fixtures: M3-T3b                      ok                 52.0   1637.9     35.3     1.10     32.0     185/131ms
review fixtures: M3-T3c                      ok                 27.2   1554.3     25.1
review fixtures: M3-T4a                      ok                 28.4   1574.3     23.7     1.05     22.5       48/41ms
review fixtures: M3-T6                       ok                 21.1   1565.4     21.7     1.05     20.6       24/18ms
review fixtures: M4-F2                       ok                  0.1   1486.2      0.1
review fixtures: M4-F4                       ok                  9.8   1513.3      9.8
review fixtures: M4                          ok                  0.1   1514.4      0.1
review fixtures: M4-T15a                     ok                  0.1   1486.3      0.1
review fixtures: M4-T15b                     ok                  0.1   1493.5      0.1
review fixtures: M4-T16b                     ok                  3.0   1486.3      3.9
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  3.0   1489.7      3.2
review fixtures: M4-T1c                      ok                  0.1   1493.3      0.1
review fixtures: M4-T1d                      ok                  0.1   1486.5      0.1
review fixtures: M4-T1e                      ok                  4.8   1494.4      4.4     none      4.4         0/0ms
review fixtures: M4-T2a                      ok                 10.7   1514.9     10.3
review fixtures: M4-T2b                      ok                  0.1   1486.5      0.1
review fixtures: M4-T3a                      ok                 14.8   1531.1     13.1     1.02     12.8       22/13ms
review fixtures: M4-T3b                      ok                  3.5   1492.6      3.2     none      3.2         0/0ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok                  0.2   1513.8      0.2
review fixtures: M4-T8e                      ok                  0.1   1486.5      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 12.8   1517.1     12.9     none     12.9        12/8ms
review fixtures: M5-F3b-f1                   ok                  3.1   1492.8      3.0     none      3.0         0/0ms
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                 30.4   1584.9     19.8
review fixtures: M5-t0warm                   ok                  3.5   1489.5      1.3     none      1.3         1/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok                  3.1   1493.1      3.2     none      3.2         0/0ms
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                 11.4   1504.1      8.7     1.04      8.3        11/7ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.1   1514.0      0.1
review fixtures: M5-T2a                      ok                  0.1   1545.8      0.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 41.5   1651.9     27.0     1.09     24.7      117/87ms
review fixtures: M5-T2d                      ok                  0.1   1486.7      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1486.8      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.9   1489.3      2.0     none      2.0         1/0ms
review fixtures: M6-F1                       ok                 11.4   1526.5     12.1     1.02     11.8       16/10ms
review fixtures: M6-F2                       ok                 18.9   1545.5     17.1     1.04     16.3       23/11ms
review fixtures: M6-F4                       ok                 19.1   1527.0     18.2     1.02     17.8       21/13ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok                  0.3   1487.2      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                  0.4   1585.6      0.1
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok (memoized)       0.0        -        -
review fixtures: M6-T1e                      ok (memoized)       0.0        -        -
review fixtures: M6-T2a                      ok                 43.3   1608.1     25.2     1.06     23.6     159/112ms
review fixtures: M6-T2b                      ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                  9.8   1507.4      8.0     none      8.0        12/8ms
review fixtures: M6-T3b                      ok                  5.1   1643.3      3.9     none      3.9         2/1ms
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T4b                      ok                 48.7   1657.0     34.9     1.09     31.9      125/91ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
build of generated code                      ok                 51.8   1690.1     72.1
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  3.7   1671.3      3.8
determinism check (extract, lean twice, cmp) ok                 32.7   1689.8     33.2
near-miss quick (11 programs, all compilers) ok                  0.6   1487.4      0.6
diff --profile quick, fixtures + generated   ok                 41.1   1638.2     81.1
evidence --all                               ok                 31.2   1596.8     65.7
coverage rule (achates coverage)             ok                  1.1   1793.9      0.9
licenses of the public fixtures (achates licenses check) ok                  2.7   1793.9      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    130.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    109.8  took   1.1  cpu   0.9  factor 1.10
  at    131.1  took   1.5  cpu   0.9  factor 1.14
  at    152.6  took   1.6  cpu   0.9  factor 1.09
  at    174.2  took   1.8  cpu   0.9  factor 1.10
  at    196.1  took   1.5  cpu   0.9  factor 1.10
  at    217.7  took   1.5  cpu   0.9  factor 1.06
  at    239.2  took   1.0  cpu   0.8  factor 1.05
  at    260.3  took   1.1  cpu   0.8  factor 1.04
  at    281.5  took   1.0  cpu   0.8  factor 1.02
  at    302.6  took   1.0  cpu   0.8  factor 1.04
total ok wall=321.4 budget=600 limit=1800.0 C=964.4 f=1.00 judged=964.4 Q=4/1 S=2400.0
```

The task's current result is under "Done this milestone" in STATUS.
Group D stays activated; all twelve waiting lines stay removed. **Next:
reviewer round 2**, then the affected deep on lane T and operator finish.
The first line stays `status: approved` for round 1, as the continuation
requires; diff `main...M6-T3b` and the implemented spec sections above are
retained. No affected deep runs in this gate-only continuation.

[Run record](../notes/m6-t3b-post-activation-lane-t.md),
[table](../notes/m6-t3b-post-activation-lane-t/gate-table.txt),
[output](../notes/m6-t3b-post-activation-lane-t/gate.log.gz),
[command result](../notes/m6-t3b-post-activation-lane-t/gate.json).

## Round 2 (reviewer, 2026-10-21, lane S2): approved; no finding

**Precondition met.** Round 1's approval stands: the first line was `status: approved` (`ad9dfc7e0`), and nothing it read has
changed since. Triage's activation is committed at `8d0a45bdf`. The lane-T gate after it is recorded green: STATUS line "M6-T3b ·
gate green on lane T after the activation; round 2 next". It was builder-trusted's one foreground `make gate` on `d795a8556`: **PASS,
exit 0, all 142 check rows / 119 review sets ok** (62 memoized). There was no cap failure, cancelled step or wall-limit end; judged
964.4/2,400 CPU s, wall 321.4 s (`docs/notes/m6-t3b-post-activation-lane-t/gate.json`, `tested_commit` `d795a8556`). The head
`392b86d4a` records that gate and changes only STATUS, notes and this file. Lane S2 (cpuset 16-19, nproc 4); 1-minute load 1.7 to
8.5 (other lanes). Nothing timed ran in this session. The required one-off foreground `./gradlew -q -Pachates.t0=true test
:frontend:cli:installDist` ran before the first commit (STATUS changes): exit 0, no output, W4.1 s, no M6-flake3 stop.

**The property** (round 1's, unchanged). L40: a marker method's last argument is read or written by no instruction, and a call of one
is modeled only after an `aconst_null` right before the invocation. L38.3/L38.4: a companion production is read only when every
clause holds. KD4: a lifted instance `equals`/`hashCode`/`toString` of Object's descriptor is `OBJECT_METHOD`. Section 8 (decision
"M6-T3b-F2"): an ordinary method outside S has its own reasons only, and one of S outside S\* has exactly the closure's. A marker
method outside S\* has both and the marker's. One in S\* is callable, with one entry-only reason, and has a function and no registry
entry. Round 2 adds the activation: group D's goldens are the texts' reading of the ten files, and no other golden moves.

### What moved since round 1 (`ad9dfc7e0..392b86d4a`)

- **No trusted code or text.** `git diff ad9dfc7e0 HEAD` is empty on `frontend/`, `lean/`, `scripts/`, `mutation/`, `docs/promise/`,
  `docs/ir-spec.md`, `docs/ownership.md`, `docs/naming.md` and `docs/fixture-format.md`. Main's merge `92d1f27c0` brought only
  `agents/models.toml`. No `assumes` word is new, and no promise file changed.
- **The dry run's fixes** landed before the activation, as rule 2 orders. The test writer's mismatch 1 is `e1e4c11dc`, and the
  reviewer's mismatches 2 to 4 are `85053ee80`.
- **The activation** (`8d0a45bdf`). In STATUS: a Done line for group D, and exactly the twelve waiting lines that name only M6-T3b
  removed (the ten files, `review/M6-T3a/`, `review/M6-T3b/`). Under `tests/fixtures/expected`: 106 files, all added
  (`git diff --name-status` gives only `A`). They are the 13 builds' IR, manifest, evidence result and five Lean modules each (3
  Java stems under javac and ecj, 3 Kotlin stems and 4 `@JvmRecord` files under kotlinc), plus the two `JdkExternal_Template.lean`
  of the `Integer.hashCode` callers. **No existing golden or stored result moved.** Every golden change has its stated reason:
  the activation of group D (`plan/M6-tasks.md`, "Waiting fixtures").

### The earlier findings and the dry run's fixes, against their statements

- **F1** (the `lift-const-d4-loader-defines-classpath` patch). The patch's last change is still `d6f0373a1`, and its pin
  `31d873cba5aa…` in `review/M5-F3b/expected/changed-lines.sha256` is unchanged. The post-activation gate ran `review/M5-F3b` and
  `review/M3-T18`, both ok. **Repaired; stands.**
- **F2** (section 8's scope). `docs/ownership.md` is unchanged since round 1, so decision "M6-T3b-F2", item 2's sentence still
  occurs there once. The activated goldens follow its three cases (next part). **Settled; stands.**
- **Mismatch 1** (`OwnKtDataCopyArray#dup`, `REJECT` `NULL_ELEMENTS`). Read against the texts, the header is right. kotlinc writes
  `copy$default(b, null, 1, null)`. L40 drops only the marker, so the `null` in `w`'s slot is an ordinary `const null` argument.
  Ownership.md 5.1, rule 1 reports `NULL_ELEMENTS` exactly when the callee's parameter is not `nullable`, and `p1` of the `$default`
  carries no flag. `dup` is then ordinary and outside S, so section 8 gives it its own reason alone. The stored evidence result
  says `NULL_ELEMENTS`, `none`, pass. The triage question it raised (is that the intended reason?) is closed by the texts, as the
  test writer's step says. It is a coverage cost of the texts, not a defect. Round 2's `qk` probe (below) gives the same reading
  for an object slot.
- **Mismatches 2 to 4** were this reviewer's step. The three sets (`review/M3-R2`, `review/M6-T3a`, `review/M6-F2`) pin the
  activated state. The post-activation gate ran them on the activated branch: ok, 10.9, 8.0 and 17.1 CPU s.

### The activated goldens, read against the texts

Each of the 13 manifests was read entry by entry against the texts. They agree.
- *kotlinc `OwnKtDataCopyArray`*:
  - `copy$default` is a marker method outside S\*. Its reasons are its own `AMBIGUOUS_PATH` (section 4: `p1` joins `P(1)` and
    `P(0).w`), the closure's `UNKNOWN_EXTERNAL:…#copy([I)…` and the marker's `UNSUPPORTED_TYPE:Ljava/lang/Object;`.
  - `copy([I)` and `withArray` are of S, outside S\*: the closure's reason alone.
  - `dup` is outside S, with its own `NULL_ELEMENTS` alone. `<init>` is `ALIAS_STORE`.
- *kotlinc `OwnKtDataClassCopy`*: all seven are accepted. `Seg`'s `<clinit>` is the companion production, and no constant is read.
  `swapped`'s `new Seg` is `clinit_ok`'s (ownership.md 8). `copy$default` is not in the document, since no listed method calls it.
- *kotlinc `OwnKtDataClassEquals` and `OwnRecord*`*:
  - The lifter refuses `equals` (`Object`, `instanceof`), `hashCode` (7.1: `Integer.hashCode` is unlisted, at two offsets) and
    `toString` (`String`, `INVOKEDYNAMIC`). So KD4 moves none.
  - Each caller is `UNKNOWN_EXTERNAL` of its callee, except `text`. `text` is `INVOKEDYNAMIC` at its call of `Pnt#toString`,
    because that is a record's method with an `invokedynamic` in its code (L39). `sameOp` is `UNKNOWN_EXTERNAL` of
    `Intrinsics.areEqual`.
- *javac/ecj twins*:
  - The records' `ObjectMethods` methods are `INVOKEDYNAMIC`, and so are their calls (L39).
  - `OwnKtDataCopyArray`'s callers are `UNKNOWN_EXTERNAL` through the rejected constructor.
  - `Seg`, `Pair` and their callers are accepted.

### The attack: kotlinc's own bytes for group D's constructs (filed in `tests/fixtures/review/M6-T3b/`)

Round 1's probes were ASM shapes. Round 2 adds `tools/Kt3b.kt` (package `r3k`), compiled by the install's pinned kotlinc, with 24
entries (`tools/entries-kt.txt`). `run.sh` now lifts them with `--closure`, checks them, and emits them. It compares 63 IR lines
and 63 manifest lines with `expected/reading-kt.txt`. It compares the activation's words of all 42 accepted entries with
`expected/words-kt.txt`: `extracted_constants`, `closed_world`, and `externals`. Then it runs the emitter check: a function and no
registry entry for each of the 13 marker methods in S\*, none for one outside S\*, and 42 registry entries. Both readings were
written from the texts after reading the bytes with `javap`, before the product ran. No file carries the fixture marker.
- **L40's form, as kotlinc writes it.** All of these are lifted with the marker at its position. Their entries carry
  `UNSUPPORTED_TYPE:<marker>` alone, and their callers are accepted:
  - `copy$default` of a data class (`Int`, `Long`);
  - top-level, member and extension defaults;
  - a package-private `pv$default`;
  - `ov$default` and the `@JvmOverloads` overload `ov(I)I`;
  - the constructors `Box.<init>(IIILDCM;)V` and `DD.<init>(IJILDCM;)V` (a `long` before the mask: s = 5);
  - `Box()`, which calls the marker constructor on `this`;
  - `outer$default`, whose default calls `inner$default`, a marker call inside a marker method.
- **No marker method.** An open member's `O.m$default` tests its last slot (`aload_3; ifnull`). It is refused, with
  `UNSUPPORTED_TYPE:Ljava/lang/Object;` among its reasons, and `om` is `UNKNOWN_EXTERNAL` of it.
- **A defaulted reference slot.**
  - `Q.copy$default` (a value-class property) has `AMBIGUOUS_PATH` beside the marker's reason. Section 4's join covers every
    reference local, a value class's too, so it is outside S.
  - `qk` passes `null` in `s`'s slot: `NULL_ELEMENTS` alone (5.1 rule 1; section 8).
- **The companion production, as kotlinc writes it.** Each of these is read, and its callers are accepted with
  `extracted_constants`:
  - `K1`: a `@JvmField` array and a `const` (`k1` reads `[4, 5, 6]`);
  - `K3`'s `companion object Named`: the spelling is never tested;
  - `S2`: a data class whose companion has `@JvmStatic gen`.
- **What stays refused.**
  - `K2`'s `val U`, read through `Companion.getU()`, gives `k2` `UNSUPPORTED_TYPE:Lr3k/K2$Companion;` (L38.3, last paragraph).
    `getU` and `access$getU$cp` are accepted with `extracted_constants`.
  - A Kotlin `object`'s production names D itself: `ob` is `CLINIT_SIDE_EFFECT`.
- **KD4 and section 8.** A data class's `hashCode` override is `OBJECT_METHOD`, and `hh` has the closure's
  `UNKNOWN_EXTERNAL:r3k.H#hashCode()I` alone.
- **The activation through a marker callee** (section 8, "Marker entries"). `cdk`, `cdm` and `cln` each list the word that only
  their `$default` triggers:
  - `cdk`: `extracted_constants`, from `K1.T[0]`;
  - `cdm`: `externals` `java.lang.Math#abs(I)I`;
  - `cln`: `closed_world`, from a `new` of the leaf class `O`.

**Result on the branch: every line equals the texts' reading.** Two lines of my reading were wrong at first and were corrected to
the texts, not to the product (the header of `reading-kt.txt` names them). One is `Q.copy$default`'s `AMBIGUOUS_PATH`, from
section 4's join, which I had wrongly skipped for value classes. The other is `externals`, which lists method ids (5.2), where I had
written a class name. **Alone:** the whole set took W8.2 s and 17.7 raw CPU s (python `getrusage`; round 1's part was 7.4). It has
no wall-clock check, so it is not a timed set. `scripts/gate.sh --prove-reads M6-T3b` passes with only what the set declares
(`cli`, `path lean/lean-toolchain`; W15.5 s). The install's kotlinc is part of `cli`.

**Power.** Nine product plants were caught (rc 1), each a one-line edit compiled against the install and swapped into a copy of its
jar in a scratch root (`build/rv3b-r2/plant.sh`, round 1's recipe, not committed). An unchanged control passed (rc 0). Four were
caught only by round 2's part:
- marker callees left out of the `extracted_constants` traversal (`cdk`);
- left out of the `closed_world` traversal (`cln`);
- left out of the `externals` traversal (`cdm`);
- the production tied to a field named `Companion` (`k3`).

The other five, also caught:
- the constructor's slot counted from 0 (`Box`, `DD`, and round 1's `Box`);
- a marker method's own reasons dropped outside S (`Q.copy$default`, and round 1's `mr$default`);
- `NULL_ELEMENTS` waived for a `$default` callee (`qk`);
- KD4 dropped for `hashCode` (`H`).

**Model against the JVM** (one-off, not in the set, as in round 1). The emitted package of the final probes was built with `lake
build`. `achates run` and `achates jvm-run` gave equal lines on 29 accepted methods and 46 inputs, among them:
- the callers through each marker helper (`cx`/`cy`/`c0` at `Int.MIN_VALUE` and `Long` extremes, `a1`, `a2`, `mk`, `Box()`, `fm`,
  `fe`, `ov`, `cpv`, `dd`, `co`);
- the extracted constants (`k1`, `k3`, `s2`, `getU`, `cdk`);
- `cdm` and `cln`.

### Tried, and nothing broke

- **An inherited `$default`.** An `invokestatic Sub.f$default` of a method that only a superclass declares is closed by L19: the
  lifter looks for the callee in `owner` and nowhere else. `Markers.target` reads the same class, so such a call has no model.
- **L38.3's code, read against its clauses.** One production among all `<clinit>`s. A `Methodref`, not an `InterfaceMethodref`.
  None of the last four instructions a branch target. f static final `LC;`. C's two constructors in their exact forms, with no
  handler. C's other instance methods (kotlinc's `getU`, `gen`) are left to the JVM's link under L38.4's loader. Extraction
  succeeded for `K2` and `S2`, whose C has such methods.
- **Every kotlinc `$default` with a reference parameter** has `AMBIGUOUS_PATH` by section 4's join (`Q`, and the activated
  `OwnKtDataCopyArray`). Such a helper is never in S\*. That is a coverage limit of the texts, not a defect.
- **Adding `.kt` and `.txt` files without the marker to the set** moves no fixture listing: `achates fixtures lint` reports 1,397
  valid files. The sets that enumerate review files read only marked files or their own directories.

**Verdict: approved.** No finding. F1 and F2 stand repaired and settled. Mismatch 1's header is the texts' reading. The activation
moved only group D's added goldens, and each is the texts' reading. **Next:** the affected deep on lane T after this approval
(builder-trusted, `AFFECTED=1 make deep`, 12 GB), then `ops/finish`.

## Main's merge after M6-T2g, step (1) (reviewer, 2026-10-21, lane L2): the two reviewer files to main's bytes

The merge of `main` after M6-T2g's merge, in steps by role, before the affected deep: (1) the reviewer sets its files that
`git merge-tree --write-tree --name-only HEAD main` names to main's bytes, in one commit of its own; (2) builder-trusted merges main,
resolving only its own files; (3) the reviewer brings its files back to the merged branch. Round 2's verdict (first line) stands.

**Check.** `git log --first-parent main` has `84b6139d4 Merge M6-T2g` (main's head). The branch's head before this step was
`830490e15` (round 2), merge base `56ca80397`.

**The names.** `git merge-tree --write-tree --name-only 830490e15 84b6139d4` (exit 1) names three files, each with its owner by
`agents/paths.toml`; none belongs to another role:

| file | owner |
|---|---|
| `frontend/lift/src/test/resources/catch-census.txt` | builder-trusted (`frontend/lift/**`): step (2) |
| `tests/fixtures/review/M4-T2a/README.md` | reviewer (`tests/fixtures/review/**`) |
| `tests/fixtures/review/M5-F3b-f3/README.md` | reviewer |

**The commit.** `af3051353` holds those two files alone, each `git show main:<path> > <path>`. Each one's blob is now main's:
M4-T2a `b22d8a071`, M5-F3b-f3 `4dee98e7f`. The hook's `make t0` passed (W8.4 s). Afterwards, merge-tree names
`catch-census.txt` alone.

**The branch's versions, for step (3).** Each is kept at `830490e15`. Both sides only add text after the base's last paragraph,
except main's table rows in M5-F3b-f3:

- `tests/fixtures/review/M4-T2a/README.md`: the branch's blob is `ef2fd4032`
  (`git show 830490e15:tests/fixtures/review/M4-T2a/README.md`; its additions: `git diff 56ca80397 830490e15 -- <path>`). After the
  M5-T1-f1 fuzz-seed paragraph it adds two sections: "M6-T3b's reviewer step before round 1" (`tools/goldens4.py`'s `demarked`
  reading, the marker method's entry-only `UNSUPPORTED_TYPE`, three plants on KRejects) and "M6-T3b-F2, step (4)" (`proto_lines`
  adds `UNKNOWN_EXTERNAL` to a marker method outside S\*; 48 KRejects methods equal to the product). Main adds "M6-T2g's reviewer
  step before round 1" at the same place (S22/S27/S28 and I4/I6 as stop checks, `Index2a.stop`, `want` 86 ok lines). In step (3),
  main's section stays and the branch's two follow it, in date order.
- `tests/fixtures/review/M5-F3b-f3/README.md`: the branch's blob is `ddee52b88`
  (`git show 830490e15:tests/fixtures/review/M5-F3b-f3/README.md`). After the base's last paragraph it adds the section "M6-T3b's
  reviewer step before round 1" (`L8b`, `L13j`, `L13i` re-anchored; `L11d` caught by `L11.define-linkage` and `L11.define-crash`
  alone). It also adds the paragraph "M6-T3b's merge of `main` after C1-N1": 92 plants in 17 files; `checks.txt` 108,
  `caught.txt` 89, `g0.txt`/`g0-caught.txt` 3 each. Main changes the table's rows (`tools/lift/ReviewF3.java` 91 checks, 2 of them
  M6-T2g's; `plants.txt` 93; `checks.txt` 110; `caught.txt` 90). It also appends the paragraph "M6-T2g's reviewer step before round
  1" (L18's site in `PathIndex.inspect`/`World.index`, `L18.cp4`, `L18.p2k`, `L18d`). In step (3), main's table and paragraph stay
  and the branch's section follows them. The C1-N1 paragraph's counts are the branch's before M6-T2g, so step (3) re-derives them
  on the merged set.

**Not named, merged by git, left as they are.** Merge-tree auto-merges three more reviewer files, and step (3) runs their sets on
the merged branch:

- `tests/fixtures/review/M5-F3b-f3/tools/plants.txt`: the branch's `L8b`/`L13i`/`L13j`/`L11d` hunks, main's `L18a` to `L18c`
  re-planted in `PathIndex` and its new `L18d`.
- `tests/fixtures/review/M5-F3b-f3/expected/caught.txt`: the branch's `L11d` line, main's L18 lines.
- `tests/fixtures/review/M5-F3b/expected/changed-lines.sha256`: the branch's comment paragraphs and two loader pins; main's
  re-pinned `lift-cf3-checks-used-classes-only`. Step (3) re-derives each pin from the merged patches, as at the C1-N1 merge.

The record's commit changes STATUS, so the one foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
(decision "M4-S3", item 11) ran before it: exit 0, no output, no M6-flake3 stop (1-minute load 0.8 to 0.9).

**Next:** builder-trusted's step (2), which merges `main` and resolves `catch-census.txt`. Step (3) comes after it.


## Main's merge after M6-T2g, step (2) (builder-trusted, 2026-10-21, lane L2): committed

Diff: `main...M6-T3b`. Merge commit: `cf94e498289d2a5146525b8f777172e9555f9bb7`
(parents `846dfa6c3`, `84b6139d4`). Step (1)'s two commits are ancestors;
merge-tree named only `frontend/lift/src/test/resources/catch-census.txt`,
a builder-trusted path. The sole conflicted region keeps these three rows
verbatim, with main's two rows followed by this branch's row:

```text
achates/lift/World.java platformElement IndexFailure	preserved: L18 unwraps the internal index carrier of a chain's stopped member.
achates/lift/World.java platformElement IndexStop	preserved: L18 unwraps the decided index carrier of a chain's stopped member (CF3).
achates/lift/ConstantGrammar.java companion LiftFailure	preserved: L40 closed constructor stream refuses only a decided unreadable encoding; internal rethrows.
```

These implement docs/ir-spec.md 2.6 (CF3, CP1 to CP4, P2k, stops and their
order), L18, L38.3–L38.4 and L40, under PLAN.md 3, 4 and 6.1. The index
carrier rows and the companion row describe different catch sites. Neither
changes the other's failure classification. The index tree was compared
with Git's automatic merge: only the census differs. Every reviewer-owned
file, including step (1)'s two READMEs and the three auto-merged files it
names, is left exactly as Git merged it for step (3).

Foreground acceptance:

- `./gradlew -q :frontend:lift:test :frontend:own:test :frontend:emit:test`:
  PASS, exit 0, W109.572 s; 790/473/130 tests respectively, all 1,393 passed,
  no failure, error or skip.
- `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
  PASS, exit 0, W223.610 s, quiet; every selected module test passed. The
  20 module reports have 3,481 tests and no failure, error or skip.
- The merge commit's normal hook `make t0`: PASS, total ok, W34.5/180 s,
  C49.1/f1.01, judged48.4/120 CPU s, Q2/1. No limit end or bypass and no
  M6-flake3 occurrence.

The separate rule 5 reading found no main-deleted STATUS line restored by
the union driver. This record is in a commit after the merge. The final
item-11 command and normal hook guard that record commit.

[Full record and command results](../notes/m6-t3b-merge-step2.md).
**Next:** the reviewer's step (3) as specified in step (1) above, then the
remaining gate and affected deep on lane T. The task remains in progress;
this session makes no final Done claim or new review verdict.


## Main's merge after M6-T2g, step (3) (reviewer, 2026-10-21, lane L2): the two reviewer files back; the affected deep next

**Check.** Step (1) is committed (`af3051353`, record `846dfa6c3`), and so is step (2): the merge `cf94e4982` (parents `846dfa6c3`,
`84b6139d4`) and its record `89c4264b2`. Main's head is still `84b6139d4 Merge M6-T2g`, and `git merge-tree --write-tree HEAD main`
writes a tree with no conflict. The merge's tree equals `git merge-tree --write-tree 846dfa6c3 84b6139d4` except for
`frontend/lift/src/test/resources/catch-census.txt`. There, the conflict holds main's two `World.platformElement` rows
(`IndexFailure`, `IndexStop`), then the branch's `ConstantGrammar.companion` row, each one verbatim. These are three different
catch sites, and `review/M5-F3b-f3`'s census check passes on the merged lift module (below).

**The two files, back.** Each is main's bytes, followed by what the branch added after the base's last paragraph, in date order.
Nothing of main's text is changed or dropped:

- `tests/fixtures/review/M4-T2a/README.md`: main's `b22d8a071` (its "M6-T2g's reviewer step before round 1", 2026-10-20), then the
  branch's two sections from `ef2fd4032` (lines 168 to the end): "M6-T3b's reviewer step before round 1" and "M6-T3b-F2, step (4)".
- `tests/fixtures/review/M5-F3b-f3/README.md`: main's `4dee98e7f` (its table: 91 lifter checks, 93 plants, 110 checks, 90 caught;
  its M6-T2g paragraph), then the branch's section from `ddee52b88` (lines 104 to the end). That section is "M6-T3b's reviewer step
  before round 1" and its paragraph "M6-T3b's merge of `main` after C1-N1", which is true of that merge and is left as it was. A new
  paragraph, "M6-T3b's merge of `main` after M6-T2g", follows them. It gives the merged figures: 93 plants in 17 files,
  `checks.txt` 110, `caught.txt` 90, `g0.txt`/`g0-caught.txt` 3 each.

**The three files git merged, read.**

- `review/M5-F3b-f3/tools/plants.txt`: every block is one side's exactly. `L8b`, `L13i` and `L13j` are the branch's. `L18a` to
  `L18c` (re-planted in `PathIndex.inspect`) and the new `L18d` (`World.index`) are main's. Every other block is the base's.
- `review/M5-F3b-f3/expected/caught.txt`: main's, with the branch's `L11d` line (caught by `L11.define-linkage` and
  `L11.define-crash`). `checks.txt`, `g0.txt` and `g0-caught.txt` are main's blobs.
- `review/M5-F3b/expected/changed-lines.sha256`: each of the 65 pins re-derived from the merged patch (M3-T18's `changed_lines`):
  0 differ. Each merged patch is one side's blob: `lift-cf3-checks-used-classes-only` is M6-T2g's (`7fb1f15f3`, pin `aa899d48`);
  `lift-const-d4-all-fields-not-fixed`, the two loader patches and `lift-const-d4-version50-allowed` are the branch's; the rest are
  the base's. All 103 patches `git apply --check` on the merged tree. The file is left as git merged it.

**Each touched set alone, then `review/M6-T3b`** (`build/rv3b-m2/sweep.sh`, as the gate gives them; lane L2, cores 9,11, 1-minute
load 7.5 to 8.7; nothing timed):

| set | kind | rc | wall s | user s | sys s | what it says |
|---|---|---|---|---|---|---|
| `M4-T2a` | cli loaded | 0 | 21.0 | 21.2 | 2.1 | goldens 0 failures; all ok (89 checks), `want`'s S22/S27/S28/I4/I6 stops agree with `Index2a` |
| `M5-F3b-f3` | plain | 0 | 13.6 | 21.8 | 1.1 | the planted copy compiles (93 plants in 17 files); census all ok; all ok |
| `M5-F3b` | plain | 0 | 19.6 | 23.1 | 1.4 | plant6 66 variants, 0 failures; probes6 423 lines, 0 differences |
| `M3-T18` | plain | 0 | 0.2 | 0.1 | 0.1 | 103 java-patch entries, 103 patches, 0 failures; `--self-test` 23 of 23 plants caught |
| `M6-T3b` | plain | 0 | 5.8 | 7.2 | 0.4 | all ok, round 2's kotlinc part included (63 + 63 lines, 42 entries' words) |

The item-11 command (decision "M4-S3") ran in the foreground before this step's commit: `./gradlew -q -Pachates.t0=true test
:frontend:cli:installDist`, exit 0, no output, W3 s (up to date after step (2)'s run), no M6-flake3 stop.

Round 2's verdict stands. Neither the merge nor this step moved a check or a pin, so the first line returns to `status: approved`.
**Next:** the affected deep on lane T, then `ops/finish`.
