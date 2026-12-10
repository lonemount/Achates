# M6-flake5: hsperfdata in the mutation self-test trace

Builder, 2026-10-20, lane L2 (cpuset `9,11`, `cpu.max` `200000 100000`).
Main/base: `da7f45ae48df07d1c07cb7292f35daae933a268f`; claim: `412176314`.
The unsigned-model tree was extracted with `git archive M6-T2b | tar -x`
under `build/m6-flake5/t2b-tree`, at
`2c26da3f5c82be8c37169812b3f121d55d38b145`. No worktree was created.

## Initial reproduction comparison

The required root command before the claim passed, exit 0, cold:

```
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

Then each tree ran this one test five times, sequentially, in the foreground:

```
./gradlew -q -Pachates.t0=true :frontend:cli:test --rerun \
  --tests achates.cli.MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate
```

`--rerun` forces the selected Test task; it does not rerun its compile/install
dependencies. Each retained XML has exactly one testcase, no skip, failure or
error. All ten invocations exited 0. These are reproduction experiments, not
retries of a failed tier, and no test was altered.

| Tree | Results | Wall seconds per invocation | One-minute load at boundaries |
|---|---|---|---|
| main | 5/5 pass | 32.879, 31.326, 27.883, 28.601, 26.253 | 4.67–8.21 |
| unsigned-model archive | 5/5 pass | 56.442 (cold), 26.292, 25.612, 25.344, 26.158 | 4.27–7.88 |

Evidence is in `m6-flake5-data/`: the two timestamp/load/exit summaries,
`isolated-times.txt`, ten unaltered compressed XML reports, the archive's
revision, and `repeat-test.sh`. Bash's `time` measures wall time; its user/sys
columns exclude the persistent Gradle daemon and are not tier accounting.
An initial timing-wrapper setup attempt found no `/usr/bin/time` and started
no Gradle command; it is excluded from these ten executed tests.

**Neither tree reproduced the reported stop in the isolated comparison.**
No causal distinction between the trees follows from these passes.
`git diff da7f45ae4 M6-T2b -- mutation frontend/cli frontend/jdkclosure
frontend/jvmrun generator build-logic` is empty. The unsigned Lean definitions
are not a changed source dependency of the self-test's trace helpers.

## Rules and source inspection

The applicable texts are PLAN §10.3 and §11.6, `plan/M5-tasks.md` C8, V4,
Y1–Y4, Ψ1–Ψ3, and the eighteenth note's Ξ1–Ξ3. An unnamed row must still
fail; no assertion, permission, identity comparison, limit or input count
has been changed.

`RunCatalog.structuralCommand` already passes `-XX:-UsePerfData` to
`NativeDomain`, `NativeTrace` and `TraceKinds`, including the enclosing
tracer and judge. Ordinary check JVMs, including StoreWalk, lack that flag.
`TraceKinds.kind` rejects `unnamed` before its JDK-place classification.

[OpenJDK 21u's POSIX perf-memory implementation](https://github.com/openjdk/jdk21u/blob/master/src/hotspot/os/posix/perfMemory_posix.cpp)
opens candidate perf files read-only during stale-file cleanup and tests a
file lock. JVM startup therefore need not open only its own perf file.
An unrelated JVM's exit removing such a file during the tracer's naming
reads is a possible explanation for the saved unnamed read, not an observed
cause in these experiments. The source inspection does not establish which
process owned the file in the earlier failure. The earlier task's XML names
the opening command and argument path but its printed red row omits the
opening pid and resolved-path column.

## Full-suite reproduction

The forced CLI suite passed in 193.308 s, load 5.15→7.32. Its unchanged
self-test passed. The original root command with selected Test tasks forced
(`test --rerun`) failed after 280.396 s, load 8.33→10.90. Its CLI self-test
passed (40.801 s); the sole failure was the unrelated conformance case
`BatchProcessTest.aProcessThatNeverStartsAnswersNothingAndEveryRowIsACrash`,
line 129: its stderr lacked `oops`. This failed run is retained, not counted
green. No conformance code or test is changed. Reports and logs are in
`m6-flake5-data/main-full-cli*` and `main-root-*`.

A single-test diagnostic beside ordinary JVM startups and exits also passed:
1,840 JVM lifecycles, W52.442 s, load 10.11→10.89. Each helper JVM owned its
own perf file; pid/exit records and `PerfExitReproduction.java` are retained.
Its pass establishes no ordering property.

## Forced-order reproduction on both unmodified trees

The lease probe implements Ξ1: `PerfLeaseReproduction.java` starts a JVM
that waits on stdin and owns a real perf file. Once the self-test starts its
first tracer, the probe kills only that helper JVM with SIGKILL, preserving
its file, and takes a write lease on its own retained descriptor. A cleanup
open by the traced check must block on that lease. The probe receives SIGIO,
holds all threads of its own tracer in T, and observes the opening thread
sleeping in syscall 257 with flags `0x80000`. While the tracer is held it
unlinks that one helper file and releases the lease; it observes the opener
in t at the same syscall before resuming the tracer. The test then finishes
with its ordinary assertions. No repository source is modified by the probe.

| Tree | Helper perf-file pid | Opening tid | Observed result | Wall; load boundaries |
|---|---:|---:|---|---|
| main | 169096 | 169302 | self-test FAIL; unnamed `openat`, flags 524288, fd 9 | 19.945 s; 6.96→8.49 |
| unsigned-model archive | 170017 | 170216 | same FAIL and row form | 19.970 s; 10.90→10.52 |

Both failures occur in ClassFiles, the first ordinary check, before StoreWalk
is reached. This is the same startup-cleanup class as the reported StoreWalk
row and reproduces on main; it is not specific to the unsigned models. The
observed file belongs to another JVM. The original saved failure does not
include enough columns to establish its file owner or exact interleaving.

The observed cause is a perf cleanup open whose named file loses its name
while the tracer is held before its descriptor naming read. The tracer and
judge correctly reject the unnamed object. A pass that requires this order
not to happen is the reverse race described beside Ξ in the eighteenth note.
The check has no semantic reason to run perf cleanup.

The two complete failing XML reports and held-order logs are retained as
`main-lease*` and `t2b-lease*`. The final probe uses `--no-daemon` solely to
keep Gradle, the tracer and tracees descendants of its driver, as proc syscall
reads require. Its 60 s observation guards are diagnostic bounds, not product
limits. Build and run from this worktree (the final argument can name either
unmodified archive):

```
javac --enable-preview --release 21 -d build/m6-flake5/lease-classes \
  mutation/NativeDomain.java docs/notes/m6-flake5-data/PerfLeaseReproduction.java
java --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData \
  --class-path build/m6-flake5/lease-classes PerfLeaseReproduction <tree>
```

Three incomplete probe setups are kept separately and never counted as test
results: a reused Gradle daemon prevented syscall reads (EPERM); a leader-only
reader missed the JVM opening thread; and a snapshot preceded the opening
thread sleeping. The final probe owns the process ancestry, reads every task,
and waits for the specified sleeping open under its unchanged guard. Those
were setup repairs only; no tracer, judge, assertion or identity rule changed.

## Repair and validation

All structural check JVMs now use `-XX:-UsePerfData`, the existing policy of
their tracer, judge and native helpers. One builder supplies the actual launch
and its strict table-C classification. The ordinary command-row matcher
requires the new flag; the native matcher keeps its previous exact words.
No trace row, permission or assertion is relaxed. `NativeTrace`, `TraceKinds`,
trusted components, fixtures, promise files, budgets and limits are unchanged.

`MutationCheckLaunchTest` executes a child JVM for every structural helper
name and reads HotSpot's actual `UsePerfData` option, requiring false, as well
as each helper's exact table row (both References modes). Its initial stub
inherited `main`, which Java 21's preview-enabled launches did not find; each
stub now declares an explicit forwarding main. The corrected test passes.
The first self-test on the repair also passed (33.695 s).

## Validation on the repair

Same single-test command as the baseline, eight times in sequence in the
foreground (`repeat-test.sh`, label `fixed`): 8/8 exit 0, each XML one
testcase with no skip, failure or error, test time 24.8–27.3 s, one-minute
load 4.3–7.0 at the boundaries (`fixed-series-*`).

All `achates.cli.Mutat*` tests, forced, once: exit 0, 28 suites, 205 tests, no
skip, failure or error, W216 s, load 4.6→10.2 (`fixed-mutation-xml.tgz`).
`MutationNativeTraceTest` alone, forced, three times: 60 tests each, no skip,
failure or error, W65–70 s, load 9.5–10.9 (`fixed-nativetrace-*`). M6-flake3's
known stop did not occur in them.

The lease probe on the repaired tree (`fixed-lease-probe.log`) does not
re-show the failure but is inconclusive and is not counted: the lease broke
when a JVM outside the trace opened the held file, after the first check's
tracer had ended, so the probe's own guard ("tracer gone") stopped it before
its hold point. What establishes the repair is the structure: every check JVM
runs `-XX:-UsePerfData` (`MutationCheckLaunchTest` reads the option from the
child), so a traced check JVM opens no perf file at all, its own or another's.
The reverse race (a pass that depends on cleanup not meeting a vanished file)
no longer has a traced participant.
