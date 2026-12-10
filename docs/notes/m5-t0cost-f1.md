# M5-t0cost-f1: regenerate the same object inputs at less cost

Builder, 2026-10-11, branch `M5-t0cost-f1`, main/base `9720ae93`.
Decision `M5-t0cost`; PLAN §10.3; task contract K1–K4 in
`plan/M5-tasks.md`. M5 is closed; this is C1 window item (a).
Container: `cpu.max=400000 100000`, cpuset `0-3`, four cores; T0 share
240 CPU s. No budget, cap, limit, count, request or key field changes.

## Measurement method

Every long command runs singly in the foreground. For each measurement,
read cgroup v2 `cpu.stat`'s `usage_usec` and wall-clock timestamps before and
after the foreground command, and record `/proc/loadavg` (one-minute load).
The differential measurements use `nice -n 19`; the paired before/after
measurements restrict the command and inherited workers to CPUs 0 and 1
with `taskset -c 0,1`, as task step 5 requests. This affinity does not change
the container's quota or the tier's CPU share. CPU is the whole container,
including Gradle daemons; no probe discount is applied to these standalone
measurements. Tier measurements use the unchanged tier probe.

## Before changing production code: worker and CLI profile

The unchanged full smoke differential passed with 14,122/14,122 methods,
1,310 units, 676,380 rows, no mismatches/errors and all 14,122 results
memoized: 32.482 s wall, **105.268 CPU s**, host load 4.84 → 7.07.
This initial four-core reading is supplemental to the paired reading below.

A scratch Java 21 helper uses the installed main-code `DiffUnits` to prepare
all fixtures and the unchanged 50-program m5 seed set. It selects the eight
units with the most object methods (stable descending count), preserves
method order, and sends the actual shape and per-parameter generate requests
for all 60 smoke seeds. Each unit gets a new `WorkerMain` process with the
five fixed worker flags and the same worker classpath. Requests are sent
through stdin; stdout is saved and checked for exact reply count and absence
of `!error`. Stdin closes normally, so JFR flushes its recording on exit.
Profiling never changes the production worker or its protocol.

**JDK logging pitfall measured here.** The plan's
`-Xlog:disable -Xlog:all=warning:stderr` still lets this pinned JDK's JFR
startup messages reach stdout. Adding `-Xlog:jfr+startup=info:stderr` also
emits them; combining the wildcard warning selector with startup `off`
also emits them. Three attempts were rejected by the helper's protocol
check, exited 1 and are **void** (6.811/18.222, 6.714/18.623,
6.263/18.428 wall/CPU s; load 6.59→6.86, 6.23→6.22, 5.80→5.73).
These were standalone worker replays, never differential/memo runs.
The verified silent combination is `-Xlog:disable -Xlog:jfr+startup=off`
with `-XX:StartFlightRecording=settings=profile,filename=<absolute path>`;
a bare JVM check confirms zero stdout lines. Use this combination for this
JDK; do not trust a logging option without checking the protocol.

Valid profile: 13.567 s wall / 28.481 CPU s including JFR overhead and CLI
preparation; load 5.18 → 4.98. Every request got a clean reply:

| unit | object methods | replies |
|---|---:|---:|
| gen/javac/s1/c0001 | 34 | 2,041 |
| gen/javac/s1/c0003 | 34 | 2,041 |
| gen/ecj/s1/c0001 | 34 | 2,041 |
| gen/ecj/s1/c0003 | 34 | 2,041 |
| gen/kotlinc/s1/c0001 | 34 | 2,041 |
| gen/kotlinc/s1/c0003 | 34 | 2,041 |
| gen/javac/s1/c0000 | 31 | 1,861 |
| gen/javac/s1/c0002 | 31 | 1,861 |

JFR events were read with Java 21 `jdk.jfr.consumer.RecordingFile` (no
external parser): 47 worker `jdk.ExecutionSample` events; 39 have
`ObjectValues.generate`, 36 `ObjectInputs.build`, 31 `ObjectInputs.object`,
and **24 `ScalarType.edges`** in their stacks. Only three have
`HeapMonitor.inputViolations`; one has the footprint reflection walk.
These are short-process statistical samples, not an exact CPU attribution.
They identify repeated scalar-edge construction as the first change to try.
The CLI recording has 284 samples: 153 contain `IrReader.read`, 104
`IrValidator.validate`, 106 `GoldenIr.unpack`. CLI parsing and validation
remain as today; no document validation is skipped.

API/code inspected: `ScalarType.edges()` allocates a fresh insertion-ordered
set and array on every call. Its sequence depends only on the enum's fixed
min/max and bit width, never a hook, seed, heap, environment or machine.
`ObjectInputs.value` only indexes this private array. Reusing it within one
builder is therefore independent of every object construction and check.

## K3 baseline

`frontend/cli/src/test/java/achates/cli/ObjectInputCompatibilityTest.java`
uses the real private `Diff.inputs` path through reflection, with real
`Sides.Real`/workers and no memo lookup or model calls. It enumerates every
object parameter/receiver method of all fixture/compiler units plus the
unchanged generated seed set, in unit/method/parameter/seed order, at smoke
and quick. It records profile, unit, method, row count and `Hashes.lines`.
The resource is recorded before the production change, from main's jars.
The test compares the whole inventory and every hash, never updates it.
Test output trees are separate from the gate's fixture/generated output.
The full walk is gate-tagged, so it does not add corpus work to T0.

Baseline/test commit, paired measurements, implementation and acceptance
results follow below when completed.

Baseline recording: 143.596 s wall / 180.310 CPU s, load 4.44 → 2.67;
3,080 records: 1,540 methods per profile in 220 units, 88,802 smoke lines
and 224,691 quick lines. Production jars are still main's at this point.
The recorder's first launcher attempt lacked JUnit on its classpath and
failed before generating inputs (2.029/4.866 wall/CPU s, load 3.74→3.52);
it wrote no baseline. The successful command includes the four resolved
JUnit API/support jars on the classpath.

Before acceptance, `./gradlew :frontend:jvmrun:test :frontend:diff:test
:frontend:cli:test --console=plain` **PASS**, exit 0, 273.038 s wall /
329.670 CPU s, load 2.77 → 6.45. K3 passes against the recorded resource
with independent output trees: one test, zero failures/errors/skips,
150.417 s in its JUnit XML. This also confirms that classpath relocation
for the test does not change any input hash.

## Paired before measurement and production change

Step 2 committed at `3d352f51`; production is byte-identical to main.
Claim commit `7cfb9caf` and baseline commit both pass normal commit hooks.
Explicit baseline T0: W17.6 s, C/f13.1/240 CPU s, Q4, f1.00, exit 0.

Paired **before** command on `3d352f51`:
`taskset -c 0,1 nice -n 19 bin/achates diff --method all --profile smoke`.
PASS, exit 0; W52.301 s, **C93.858 s**, host load **8.88 → 7.24**.
All 14,122 methods/1,310 units/676,380 rows pass, no mismatch/error;
all 14,122 results memoized. The target remains **53.5 CPU s**, half of
the decision's original 107, regardless of this before reading's variation.

The production diff is confined to `ObjectInputs`: a private per-builder
`EnumMap<ValueType.Prim,long[]>`, filled lazily on the same first request
for each primitive type. It retains only the deterministic scalar edge
sequence; callers index it and never mutate it. Generated roots, fields
and input arrays remain fresh. No reflective lookup is cached, and no
static field value or heap walk is reused.

- K1: `Diff`, `diff-result/5`, key fields and actual input-line hashing
  untouched. As expected under the existing whole-code hashes, changing
  the worker jar changes each tool/code-hash *value* once; no key schema
  or field changes.
- K2: worker construction, lifetime, flags, environment, request protocol
  and ordering untouched. Every generate request still builds an object.
- K3: main baseline committed first; the after test must compare the
  same 3,080 records without rewriting the resource.
- K4: hook and constructor invocation, exact-class/nonnull validation,
  forest/static/earlier-input checks, determinism at materialization,
  and all timeout constants untouched. The `earlier` and `roots` identity
  maps and every call of `HeapMonitor.inputViolations` remain in place.

After module acceptance (same three module test tasks, plus `installDist`):
**PASS**, exit 0, W250.864/C317.072 s, host load **6.74 → 4.94**.
K3: one test, no failure/error/skip; JUnit time 131.887 s. The expected
resource remains SHA-256
`6520cb0ab80c1f8e650cbd99adfe44ae1a71ee8fabb12cb3bc065ac3a09016b2`.
The scalar table cache changes no smoke or quick input lines.

Final test dependency correction: CLI `gateTest` declares the complete
fixture tree, optional regression-pin file tree, STATUS and versions as
inputs. Without these declarations Gradle's own build cache could restore
K3's old pass after an input change even when the outer gate notices the
checkout changed. The pin directory does not exist on this base; a file
tree preserves that optional behavior and tracks any later files. These
are test-task inputs only; they do not change the differential's key fields
or the running worker. Final module acceptance is repeated for this build
metadata change before T0/the implementation commit.

## Fresh smoke, before the first source-change T0

`bin/achates diff --method all --affected --profile smoke`, singly in the
foreground, **PASS**, exit 0: all **14,122/14,122** methods in 1,310 units,
**676,380 rows**, zero mismatches/errors/not-modeled results, **0 memoized**.
W**1,251.848** s, C**3,544.901** CPU s, host load **4.91 → 11.23**.
The work included the generated native Lean packages, not needed by the
previous all-memoized run and not yet built in this fresh worktree.
Progress was observed through ownership, pitfall, spec, tricky, Kotlin
and generated units; container CPU and native compilation kept advancing.
No source-change T0 or commit was attempted before this finished.

Claim explicit T0: W11.2/C22.4 s; claim hook: W9.7/C10.7 s.
Baseline explicit T0: W17.6/C13.1 s. All PASS, Q4/S240/f1.00;
normal hooks were enabled throughout.

Final dependency-aware module acceptance: **PASS**, exit 0, W184.076 s /
C252.938 CPU s, host load **5.35 → 3.77**. Only CLI `gateTest` needed to
execute; the other required module tasks and install were up to date.
K3 again has one test, zero failure/error/skip, 107.158 s JUnit time.
`bin/achates --version` refreshed the normal launcher's build stamp before
timing the next command; the measured command did not rebuild Gradle.

## Paired after measurement

`taskset -c 0,1 nice -n 19 bin/achates diff --method all --profile smoke`:
**PASS**, exit 0; W**88.502** s, **C86.267 CPU s**, host load
**2.88 → 15.29** (13.43 at an intermediate reading).
All **14,122** results are memoized; all 1,310 units and 676,380 rows pass
with zero mismatch/error. The baseline resource remains unchanged.

| paired measurement | wall s | CPU s | one-minute load | result |
|---|---:|---:|---|---|
| before, 3d352f51, main production | 52.301 | 93.858 | 8.88 → 7.24 | every result kept |
| after, per-builder scalar tables | 88.502 | 86.267 | 2.88 → 15.29 | every result kept |
| target, half of the original 107 | — | ≤53.5 | — | **not met** |

The observed reduction is 7.591 CPU s (8.1% of this paired before reading);
it is 19.4% below the original 107. Host load changed substantially, so
these readings are not evidence of a fixed speedup ratio. No CPU discount
was applied. The requested target is explicitly **unmet**; step 5 says to
finish and record this when T0 passes above target, rather than change a
budget/share or bypass a hook. The remaining regeneration and CLI parsing/
validation stay in place under K1–K4.

First source-change T0: **FAILED at the wall-clock limit**, exit 2.
W182.2/180 s, C/f54.2/240 CPU s, Q4, f1.00; host load **22.73** at
termination (15.77 while Gradle was waiting). Gradle's row: OVER LIMIT,
W170.3 s, C0.8 s; content hash and the runtime build completed ok.
The command had very little CPU in that step. This is not a CPU-budget
failure and is not used as a pass. The task/user rule requires waiting for
a low one-minute load and retrying T0, with the hook still enabled.

The Gradle daemon log confirms that the build was executing (10:11:53)
and was cancelled when T0 reached its limit (10:14:44), then became idle.
There is no remaining test worker or checkout-lock holder. The 0.8 CPU s
step row is the launched process tree; the already-running daemon's work
is covered by T0's **54.2 CPU s whole-container total**. Thus that row
alone does not show an idle Gradle build. The host remained at load
19–23 after the limit; retry is deferred until low load, not bypassed.

Second source-change T0, started when one-minute load fell to **3.91**:
**FAILED, wall-clock limit**, exit 2, W180.5/180 s, C/f106.3 s, f1.00,
end load **18.57** (13.25 during Gradle). Gradle **finished ok** in
154.3 s, and its successful result is now memoized. Install, lint,
fixtures build (1,869 built, 1,804 compiles from store / 0 compiled) and
the runtime build also finished ok. Limit ended fixture listing (2.2 s
against 2.1 s remaining); the smoke step had not started.

**External resource change observed:** this tier reports **Q2/S120**.
`cpu.max` remains `400000 100000`, but `cpuset.cpus.effective` changed
from `0-3` to **`2-3`** during the session. This agent only read cgroup
files; it did not change the cpuset, quota, budget, share rule or limit.
The earlier measurements and claim/baseline T0 tables really had Q4;
subsequent tiers must use their actual Q, not the initial four-core brief.
No resource is raised to make a tier pass. Retry again only at low load,
with the completed Gradle step available to the normal memo path.

Third source-change T0, after waiting for low load: **PASS**, exit 0,
W95.1/180 s, C89.2/f1.00 = **89.2 judged CPU s / 120 share**, Q2.
The smoke differential passed all 14,122 methods; its row is W73.9 /
C74.0 s. The wall time exceeds the 60 s budget, but CPU is within its
unchanged share and nothing reaches the limit. The normal Gradle memo
was kept; no file was hidden or changed for the hook. Host load before
and after is recorded in the run table. The paired target remains unmet;
this successful T0 satisfies step 5's above-target completion condition.

Implementation committed at **93308a96**, normal hook **PASS**:
W91.6/180 s, C86.4/f1.00 = **86.4 judged CPU s / 120 share**, Q2.
All 14,122 smoke results kept; smoke row W72.3/C72.2 s. The explicit
T0 and hook both pass without raising a resource or changing a check.
Hook host load **8.15 → 12.35**; the successful explicit T0 above started
at load 3.22, after the low-load wait required for a wall-limit retry.

## Single gate and review handoff

`make gate`, once, singly in the foreground on 93308a96: raw exit 2,
**wall-clock limit**, W1813.0/1800 s, C/f1697.8/1200 CPU s, Q2/f1.00.
Host load **3.69 → 44.81**; tier termination load **47.20**, highest
observed reading **60.65**. Full table and unstarted rows are retained in
`docs/runs/M5.md`, M5-t0cost-f1; no rerun, budget/share/limit change or
probe recalibration.

The busy-host limit rule applies. Every completed step is ok and no cap
fails; M3-R2 uses 59.6/60 CPU s. Limit cuts the quick differential and
M3-T12's unchanged finite Gradle-key probes (12.1 CPU s). Quick advances
through Java pitfall and Kotlin pitfall units, with a fresh
PitMulOverflowLong worker, age 9 s, immediately before termination.
No stalled work is detected; even the probe takes 285.7 wall s for 2.0
CPU s during the spike. These incomplete steps are not test passes;
not-started rows, including evidence and conformance, remain unvalidated
by this run. The eventual operator merge gate must run every step and
be green.

Step 6's costs: quick differential cut at W1385.6 s (137 from the
timeout kill, not a mismatch verdict); its unfinished-process CPU row
is 0.0, so no CPU comparison is invented. Gradle, including JVM module
tests and K3, finishes ok in W805.6 s; K3's new XML reports one test,
zero failure/error/skip, 479.898 s. Evidence never starts. Whole-tier
CPU is 1697.8 s, including daemon work. The prescribed paired smoke
measurement remains **93.858 → 86.267 CPU s**, target **53.5 unmet**;
explicit T0 and its normal implementation hook nevertheless pass at
89.2 and 86.4 judged CPU s against their actual Q2/share 120.

Reviewer step 7 is requested in `docs/reviews/M5-t0cost-f1.md`: read
K1–K4, run K3, plant a candidate-line change that K3 catches, and plant
removal of an input check that a JVM module test catches. No fixture,
trusted path, worker protocol, key schema or check was changed. No push
or merge; operator merges after M5-t0cost-f2 and the reviewer step.

Final documentation/review-handoff T0: **PASS**, exit 0, W23.6 s,
C/f12.1/120 CPU s, Q2/f1.00, host load **9.47 → 9.77**. With production
already committed, affected smoke selects no methods; this verifies the
handoff. The source-changing explicit T0 and hook above each selected
and passed all 14,122 methods. Normal commit hooks remain enabled.

## Closed unmerged

Decision "M5-t0cost-f1, the reading" (`a9d19037`, architect, 2026-10-11)
closes the change unmerged and merges its measurement record. The paired
gain was 8.1%, below the 53.5 CPU s target and inside the observed spread.
K3 would also add a whole-corpus test to gates and reject future changes
to object-input fixtures. Reviewer step 7 is withdrawn.

The builder's closing step restores every `frontend/` path to `main` at
`64613cda`: the scalar-table change and CLI gate inputs are reverted,
and K3's test and recorded resource are removed. Its recorder and main-code
baseline remain readable at `3d352f51`. The withdrawn review request is
removed from the branch's tree; its text remains readable at `ceaeaa65`.
The preceding measurements and `docs/runs/M5.md` remain historical evidence
of the experiment, rather than claims about code to be merged.

Closing acceptance: `git diff --stat main -- frontend` prints nothing;
the closing commit's tree has no `docs/reviews/M5-t0cost-f1.md`.
`STATUS.md` moves the task to "Done this milestone": closed unmerged,
its record to merge. The normal commit hook runs `make t0` in the foreground
on the operator-assigned cores 2 and 3, without waiting for host load;
any busy-host wall-limit result is retried without bypassing the hook.
No new gate is run, as the amended closing step requires. The branch moves
no differential key against `main`; the operator's merge gate runs every
step. No push or merge is performed.

Closing commit `14860b1b`, normal T0 hook: **PASS**, exit 0, W75.3/180 s,
C/f103.1/120 CPU s, Q2/f1.00. All 14,122 methods in 1,310 units pass,
676,380 rows, zero failures/errors/mismatches, all 14,122 results memoized
under main's keys. Smoke row: W56.7/C80.7 s; all remaining steps ok.
No wall-limit retry was needed. Both closing acceptance commands print
nothing on this committed tree; no `frontend/` diff against `main`, and
no review request remains.
