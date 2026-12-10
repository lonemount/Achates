# M6-T4b — round-1 repair continuation

2026-10-19, builder-trusted, continuing reviewer commit `3442c591`.
The first resource checks passed: nproc 4, affinity and effective cpuset
`0,2,4,6`, cpu.max `400000 100000`, memory.max `7516192768`.
Commands in this session run sequentially, with no other timed command on this lane.

## Contract and repair

Read the approved, unchanged `docs/ownership.md` 3.1 and section 4
(Paths, Join, Uses), `docs/ir-spec.md` 3.2.4/3.3/4.1/6.1, and
`docs/naming.md`, Closed class trees (The test, Projection).
Re-read [JVMS 6.5 areturn](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.areturn)
and [putfield](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.putfield):
the reference returned is compatible with the method's return descriptor;
a reference stored in a field is compatible with that field's descriptor.
A wider receiving local does not change the object's class. The first
boundary rule therefore lets the model retain the concrete callee result
and expose a separate injected local view. Also re-read the
[Lean reference on inductive types](https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/):
constructors return their declared inductive type; the node case and its
payload are distinct types. A variant field needs the payload, not its
node wrapper. No assumption or boundary type changes here.

- F1: removed `Exprs.forEachTag` and its call to `use`. A tag test reads
  the reference local's snapshot; it needs neither a usable ownership path
  nor a footprint read. Module tests cover maybe-null and multiple-path
  subjects, including a test nested in an arithmetic expression.
- F2: `PathStep.Field` is its name alone again. Both field accesses and
  stores construct that step. The existing variant-field regression now
  checks the specified accepted result and exact `Ref((P(0), .w))` at the
  join, with reads `[a]` and no writes. No reviewer comparison is changed.
- F3/F4: assign-call allocation roots use the callee's return type (or the
  fixed JDK row's return), as discarded call results already did. The
  emitted root retains the unconverted return value, including when the
  callee has written arguments. Injection belongs to the target local.
  Thus no root or traversed reference field has a node type in this first
  boundary form, and field-step declaring-class metadata is unnecessary.
  Path descent obtains each field's type from the concrete containing type.
  The existing final-local view conversion and unreachable-case fallback
  remain. A generated-package regression builds and runs fresh moves,
  writes through an ordinary class field, a lifted array writer, the JDK
  fill row, and a returning callee that also writes an argument; inputs
  include both int endpoints and positive/negative values.

The consumer note's old declaring-class path design is superseded by F2's
repair above. Earlier review rounds and all review fixtures remain unchanged.

## Independent nullable-refinement dependency

An exploratory module test equivalent to reviewer `b03` showed that dropping
`forEachTag` alone cannot make that entire method accepted on this branch.
The narrowing copies `M(p)` (as specified), but `MethodAnalysis`'s existing
`CheckNonNull` calls the ordinary `use`, reports `NULL_ELEMENTS`, and does
not refine `M(p)`. Its following field read reports it again. The initial
selected module command stopped at this exploratory test, exit 1, in 39 s;
the emitter task had not run. The pending KN4 implementation belongs to
M6-T1e (`plan/M6-tasks.md`, M6-T1e), not the tag-use removal requested here.
The exploratory test was not retained as an additional module acceptance
requirement for this repair; reviewer `b03` remains the unchanged independent
reproducer and its unresolved result must be recorded, not hidden or repinned.
No nullness transfer, fixture expectation or comparison was relaxed.

## Validation

The final module command passed, exit 0:
`./gradlew -q :frontend:ir:test :frontend:own:test :frontend:emit:test :frontend:lift:test :frontend:structure:test :frontend:cli:installDist`.
Regular tests: ir 177, own 428, emit 124, lift 579, structure 312;
1,620 total, zero failures/errors/skips. Log: `build/m6-t4b-r2-modules.log`.

Unchanged `review/M6-T4b` alone: **exit 1**, W15.338 s, user20.161 +
sys3.535 = 23.696 CPU s. Its judge holds 214 expectations, one recorded
remaining disagreement (`b03`), three stale lines, zero unrecorded failures.
F1's b01/b02, F2's b20, F3's c03 and all three F4 documents print `STALE`.
Part E builds and runs all its model documents, including all F3/F4 repairs;
Canon2 and IrWriter agree on all 59 valid documents. Check 3 skips its build
and runs because the earlier pin comparison already failed.

The sole `FAIL` is run.sh's unconditional raw comparison with
`expected/judge.txt`: four old rejected-method lines now hold accepted
answers, including b02's helper. The STALE handling applies to judge4b.py,
but not to this comparison. These are the intended F1/F2 repairs; rewriting
the pin or changing the comparison is explicitly outside this session's
scope. Reviewer step required. Log: `build/m6-t4b-r2-review.log` (preserved
below with the final logs).

Selected planting completed **exit 0**, W440.080 s, user1249.410 +
sys125.633 = 1375.043 CPU s, snapshot
`5cf27a69a94bf425884e70827ee00b70d5a3ad2e7aa4b50564c729367dff55d5`.
The selection is every java-patch whose patch names a changed product source:
37 entries (the exact ids are in `m6-t4b-repair-round2/plant-ids.txt`). All
patches apply and compile; 34 change their dump. The three not-applicable
entries are unchanged from the earlier compatibility sweep's committed log:
`own-statics-array-write-allowed`, `own-statics-array-write-local-alias-missed`,
and `own-jdk-arraycopy-unequal-paths-accepted`, all changed 0 then and now.
No newly broken plant, patch port, fixture edit or comparison change.

The one foreground **make gate failed, exit 2**, on `3442c591` plus exactly
the source diff fingerprint in `m6-t4b-repair-round2/gate-resources.jsonl`:
W270.2/600 s, C854.6, f1.02, judged834.6/2400 CPU s, Q4/1, limit1800 s.
This is a check failure, not a budget-only result. The sole failed row is
`review/M6-P1-f1-p7` (17.2 CPU s, wall28.3): `batch sigquit` has the correct
five rows `[2,4,6,8,10]`, zero crashes/timeouts, but its 2056-character
diagnostics do not contain the required `java.lang.Thread.State`.
The precise assertion is `tools/Batch7.java`'s diagnostics substring check.
This session changes neither that set nor any conformance/JVM-runner source.
Cause remains unclassified; no rerun or relaxation. Sampled 1-minute host
loads range from 5.68 to 64.23; the resources log preserves the times.

The gate cancelled Gradle build, `review/M5-F3b` and `review/M5-T1-f1`;
its later queued review sets (including this task's) did not run. Generated
code builds, quick conformance/differential, determinism, evidence, coverage
and license checks completed ok. The complete table follows. No affected
deep ran: it remains a stack's run as already recorded for this task.

The task remains in progress. It needs the reviewer's raw pin brought to
the specified repaired answers, the pending KN4 null-test transfer for b03,
and diagnosis of the unrelated SIGQUIT review failure before a successful
acceptance and round-2 request. Earlier rounds and their status are retained.
The old round-1 Done entry has moved to Earlier branch validation.

Compressed full logs and the resource/selection records are in
`docs/notes/m6-t4b-repair-round2/`. The T1 run-record addition is supplied as
`m6-t4b-repair-round2-runs.patch` for triage, whose allowlist owns docs/runs.
The required foreground root Gradle command and make t0 run before committing
this STATUS record, followed by the normal hook; their results are recorded
in the next record commit.

## Complete gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.8   1797.3      0.6
achates fixtures lint                        ok                  0.3   1795.4      0.4
achates fixtures build                       ok                  1.2   1795.0      1.8
achates fixtures list                        ok                  0.5   1793.8      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1793.3      0.0
mutation runner self-test                    ok                 24.6   1793.2     51.1
deep verdict judge self-test                 ok                  0.6   1768.6      1.1
make check-promise                           ok                  0.0   1768.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
review fixtures: M6-P1-f1-p7                 FAILED (1)         28.3   1564.1     17.2
gradle build                                 cancelled             -        -        -
review fixtures: C1-codecache-f1             ok                 38.7   1630.5     25.5     1.11     22.9      120/63ms
review fixtures: C1-S5-f1                    ok                 31.3   1626.6     20.2     1.11     18.1      119/63ms
review fixtures: M1-S1                       ok                  9.6   1640.2     10.7     none     10.7         0/0ms
review fixtures: M1-T1d                      ok                  0.1   1688.2      0.0
review fixtures: M2-T1d                      ok                  0.1   1701.6      0.0
review fixtures: M2-T1e                      ok                  0.1   1705.1      0.1
review fixtures: M2-T3b                      ok                 16.7   1705.2     21.7     1.12     19.3         1/0ms
review fixtures: M3-T13a                     ok                 42.8   1669.5     27.4     1.12     24.3       60/23ms
review fixtures: M3-T3c                      ok                 31.8   1701.4     29.5
review fixtures: M3-T4a                      ok                 37.0   1688.0     25.2     1.14     22.0       48/18ms
review fixtures: M3-T6                       ok                 22.3   1595.0     21.5     1.10     19.4         7/2ms
review fixtures: M4-T4b                      ok                 22.4   1650.8     20.5     1.12     18.2        18/6ms
review fixtures: M5-F3b                      cancelled             -        -        -
review fixtures: M5-T1-f1                    cancelled             -        -        -
review fixtures: M5-T2c                      ok                 31.7   1596.0     26.7     1.10     24.1        13/3ms
build of generated code                      ok                 27.3   1705.2     40.0
conformance --profile quick                  ok                  3.1   1704.9      4.0
determinism check (extract, lean twice, cmp) ok                 52.1   1591.7     75.3
diff --profile quick, fixtures + generated   ok                 37.4   1677.8     87.7
evidence --all                               ok                 32.1   1628.2     66.9
coverage rule (achates coverage)             ok                  1.0   1793.3      0.8
licenses of the public fixtures (achates licenses check) ok                  3.0   1793.3      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    274.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.02
  at     94.8  took   0.9  cpu   0.9  factor 1.12
  at    115.7  took   1.1  cpu   0.9  factor 1.16
  at    136.8  took   1.3  cpu   0.9  factor 1.14
  at    158.2  took   1.0  cpu   0.9  factor 1.12
  at    179.3  took   1.7  cpu   0.9  factor 1.12
  at    201.1  took   1.7  cpu   0.9  factor 1.11
  at    222.8  took   1.2  cpu   0.9  factor 1.10
  at    244.1  took   1.7  cpu   0.9  factor 1.15
total FAILED wall=270.2 budget=600 limit=1800.0 C=854.6 f=1.02 judged=834.6 Q=4/1 S=2400.0
make: *** [Makefile:22: gate] Error 1
wall=270.749 user=608.145 sys=92.795
```


## Commit preparation

The required foreground root Gradle command passed, exit 0, W154.290 s.
After a final STATUS-only wording correction (the task-state line avoids
naming another task), it passed again incrementally, exit 0, W0.453 s.
No build file changed. Foreground make t0 passed: total ok, W14.6/60 s,
C25.3/f1.02, judged24.8/240 CPU s, limit180 s, Q4/1. The normal pre-commit
hook runs unchanged; its result is recorded in the follow-up documentation.
Root and T0 logs are preserved in the artifact directory.

## Repair commit

Committed the source, module regressions, STATUS stop record and validation
evidence as `d515b955` (`Role: builder-trusted`). The unchanged normal hook
passed:

```text
total ok wall=12.5 budget=60 limit=180.0 C=22.6 f=1.01 judged=22.2 Q=4/1 S=240.0
```

Hook output is `m6-t4b-repair-round2/repair-commit.log.gz`. The review record
names this repair commit for each finding and keeps its rejected round-1
status: acceptance is still blocked, so this is no round-2 request.

The documentation follow-up has no STATUS or build-file edit. Foreground
make t0 passed before its commit (the normal hook also remains enabled):

```text
total ok wall=5.9 budget=60 limit=180.0 C=7.3 f=1.00 judged=7.3 Q=4/1 S=240.0
```
