# M5-T1b: affected deep after M5-T8, 2026-10-09

Builder-trusted. Merged `main` `c6e77bce` (M5-T8 merged)
into `bdc66829` at `ae29f771`. Automatic merge clean;
`git diff main -- STATUS.md` contained this branch's M5-T1b history,
with no obsolete line resurrected from main. The review remains approved
at `bc3b0894` and is unchanged.

## Result and mandatory stop

**Acceptance incomplete. One affected deep invocation failed in its gate
portion: 2886.6 s, top-level exit 2. No retry.** The failed row is
`review fixtures: M5-F3a`, exit 1, 45.8 wall seconds, 17.1 CPU seconds.
This is a real stale-patch failure, not a budget or code-cache result.

**Owner: builder, M5-F3a mutation-patch rebases; reviewer for patch/entry,
boundary and pin validation after the rebases.** The ownership patches
added on main meet code changed by M5-T1b. The text judge reads all 21
patches with zero failures, but Plant5 cannot apply these five to
`frontend/own/src/main/java/achates/own/MethodAnalysis.java`:

| Patch id (under mutation/patches/, suffix .patch) | Failed hunk line reported by git apply |
|---|---:|
| own-off-alias-return-params-borrowed | 705 |
| own-off-alias-return-fresh-moved | 705 |
| own-off-null-elements-return | 699 |
| own-summary-writes-store-readonly | 870 |
| own-summary-writes-move-readonly | 982 |

The five mutants were not built/run and cannot count as caught. The
control and the other 16 mutants are built and run. Refresh the contexts
while preserving the catalog bugs, the borrowed/moved boundaries and
all frozen S(F) checks outside each bug. `plan/M5-tasks.md`,
"M5-F3a and M5-F3b", assigns stale-patch refresh to a builder and
patch/entry checking to the reviewer. The review set's README explains
its changed-line pins and independent probe table. No builder-trusted
patch, catalog, fixture, verdict or review edit is made here.

The person instructed this continuation to stop on a red step. No whole
tier, set, mutant check or heavy acceptance command was repeated after
this failure. M5-T1b remains in Tasks in progress. Constants waiting
lines remain for M5-T1d.

## Foreground invocation and scope

The single `functions.exec` invocation launched one foreground shell
command and stayed attached, polling that same executor session until it
finished. There was no background launch or separate wait shell. Core
command (a tee records all output; an awk filter displays progress):

```sh
AFFECTED=1 ACHATES_CLI="$PWD/build/m5-t1b-deep-cli" make deep
```

Launch metadata UTC: `2026-10-09 22:29:59 UTC`. Source head
`ae29f77185acc886c6ed59218bf8fdd0fbb90066`; affected base `main` remained
`c6e77bcefa453486833df1b68276172fa9ffdba1` at the stop. Initial host load:
`17.39 17.88 21.94 27/1821 85671`. Assigned limits unchanged: cpu.max
`400000 100000`, memory.max `10737418240`.
Executor wall 2889.243 s; the tier's table reports 2886.6 s.

The ignored wrapper uses gen-step's documented ACHATES_CLI override
(`docs/notes/m4-t2a-step5-fifth.md`). It delegates every command except
the exact scale prefix
`diff --method all --profile quick --no-fixtures --generated 9999`.
For that authorized exclusion it prints NOT RUN and returns 0 so the
remaining near-miss check can run; an excluded row would be documented
as NOT RUN, never as a passing generator check. The old exit-125 wrapper
would stop the tier before near-miss. **The wrapper was not reached in
this run:** the gate failure prevents every affected-deep step.
No executed check was excluded or weakened. No budget, cap, profile,
input count, JVM setting or product source changed.

## Completed and uncompleted checks

32 other review rows passed; none exceeded its CPU cap. Four review
rows cancelled: M3-S1, M3-T11, M4-T6 and M5-diffmemo. Full Gradle build,
Lean runtime/proofs/conformance build, generated-code build, determinism,
evidence, coverage and licenses passed. Quick conformance: 125 operations
including value vectors, zero failures. Quick differential: all 11509
methods in 1189 units, 2368665 rows, zero mismatches, errors, failures or
not-modeled methods; all comparisons memoized. Evidence: 1690 results
equal, none stale, differing or missing. The passed review comparisons
also report 1690 Lean packages equal.

No final row for the gate's whole golden comparison, JDK closure,
check-roles, or near-miss quick. No outcome row for these review sets:

M0-T3b, M0-T4, M0-T5, M0-T6, M1-S2, M1-T1a, M1-T2, M1-T3, M1-T4b, M2-S1, M2-T1c, M2-T3a, M3-T16b, M3-T18, M3-T2, M4, M4-F2, M4-F4, M4-T15a, M4-T15b, M4-T16b, M4-T1a, M4-T1c, M4-T1e, M4-T3b, M5-F4, M5-T1-f2, M5-T1b, M5-T2b, M5-T2d, M5-T7b, M5-cpubudget, M5-t0warm.

**Never started:** module deepTest, deep conformance, affected deep
differential, the excluded 9999-program scale generator, and the
50-program fresh-seed near-miss suite. The affected module inventory
selected cli, emit, ir, lift, own and structure before launch. No current
passing module deep result is claimed.

## JUnit XML audit at the stop

Read every existing frontend module deepTest XML, not Gradle's exit code.
These are retained reports, **not executions of this run**. Every remaining
XML has exactly its launch-time SHA-256 and mtime (changed XML = 0).
Thirteen prior XML files are absent after the Gradle build. IR has no
deep-tagged tests. The existing conformance report is also old and its
module was not selected by this affected inventory.

| Module | XML files | Reported tests | Failures | Errors | Skipped | Changed XML |
|---|---:|---:|---:|---:|---:|---:|
| cli | 3 | 7 | 0 | 0 | 1 | 0 |
| conformance | 1 | 5 | 0 | 0 | 0 | 0 |
| emit | 0 | 0 | 0 | 0 | 0 | 0 |
| ir | 0 | 0 | 0 | 0 | 0 | 0 |
| lift | 2 | 4 | 0 | 0 | 0 | 0 |
| own | 1 | 3 | 0 | 0 | 0 | 0 |
| structure | 0 | 0 | 0 | 0 | 0 | 0 |

The retained CLI report still has the skipped Kotlin VM failure recorded
in `docs/notes/m5-t1b-affected-deep.md`. Empty/missing reports and old
passing counters do not establish a fresh pass. M5-T8's flags are merged,
but no deep worker ran here to validate them for M5-T1b. The table is red
and no completion marker is warranted.

## M5-F3a evidence from the sole run

```text
== review fixtures: M5-F3a (ran in the background)
== 1. the 21 patches against their entries, by text
ok   ir-reader-long-const-wraps-32: the reader's `const`: a J value read through (int) of the long, its signed decimal spelled; I as before
ok   ir-reader-switch-key-sign-dropped: the reader's case keys: a leading '-' dropped before the 32-bit conversion (unsigned: -2147483648 keeps its bits, note N2)
ok   ir-reader-field-final-from-nullable: the reader's field record: `final` taken from `nullable`; name, type, nullable, unsigned and the class kind as before
ok   ir-writer-switch-keys-text-order: the writer: the keys of a case as sorted strings, the cases by that first string; bodies with their case
ok   ir-validator-nn1-adjacent-only: the guard: for V-NN-1 only the statement just before; V-DIV-1, V-IDX-1, V-NEW-1 search as before
ok   ir-validator-div1-kill-by-read: the guard: for V-DIV-1 a statement's local reads join its writes; the other rules as before
ok   lift-no-freshness-store: L3 off for istore/lstore (store) and iinc (increment): the materialization of pending readers deleted; astore's kept (storeReference)
ok   lift-iinc-immediate-unsigned: L6: the immediate of a three-byte iinc masked to 0..255; a six-byte wide iinc as before
ok   lift-icmp-operands-swapped: L16: the operands exchanged for if_icmplt..if_icmple (opcodes 161-164); if_icmpeq/ne and the one-operand forms as before
ok   lift-iushr-as-ishr: the operation table: IUSHR and LUSHR mapped to ishr and lshr; the other shifts as before
ok   own-off-alias-return-params-borrowed: ALIAS_RETURN only for a binding that may have been moved (a flag of the binding, or at joins, set where a move rewrites a path)
ok   own-off-alias-return-fresh-moved: ALIAS_RETURN not for a binding definitely moved (a flag, and at joins, set where a move rewrites every path of it)
ok   own-off-null-elements-return: NULL_ELEMENTS off at a return: `const null`, a Null local, and (code "" at the use) a maybe-null local; other uses as before
ok   own-off-null-elements-store: NULL_ELEMENTS off for a row store of `const null` or a Null local; the field store's NULLABLE_FIELD as before
ok   own-off-null-elements-maybe-null-use: a use whose code is NULL_ELEMENTS takes a nullable, non-stale binding of one path as that Ref; NULLABLE_FIELD uses as before
ok   own-off-ambiguous-path-merge: a use of a non-stale binding with two or more paths takes the first path (nullable kept); stale bindings as before
ok   own-off-ambiguous-path-slot-write-stale: event 2 off: a call's write, the copy (killCovered) and the move end no covered path; W and the move's rebinding as before
ok   own-off-ambiguous-path-index-assign-stale: event 1 off: an assignment ends no path whose index mentions the local
ok   own-summary-writes-store-readonly: a scalar store into an element or a field: read(slot) for write(slot); the move and the copy as before
ok   own-summary-writes-last-param-readonly: the manifest's writes (and returns.updated, the same list) lose their last name when they have two; the summary as before
ok   own-summary-writes-move-readonly: the copy and the move: no write(q) and no covered path ended; the move's rebinding and the scalar stores as before
patches5: 21 patches read, 0 failure(s)
== 2. the probes through the product and through each planted reader, writer, validator, lifter and checker
ok   control                                      planted and run (1.9 s)
ok   ir-reader-long-const-wraps-32                planted and run (2.1 s)
ok   ir-reader-switch-key-sign-dropped            planted and run (3.4 s)
ok   ir-reader-field-final-from-nullable          planted and run (2.4 s)
ok   ir-writer-switch-keys-text-order             planted and run (4.1 s)
ok   ir-validator-nn1-adjacent-only               planted and run (2.5 s)
ok   ir-validator-div1-kill-by-read               planted and run (2.1 s)
ok   lift-no-freshness-store                      planted and run (2.7 s)
ok   lift-iinc-immediate-unsigned                 planted and run (2.6 s)
ok   lift-icmp-operands-swapped                   planted and run (2.2 s)
ok   lift-iushr-as-ishr                           planted and run (2.5 s)
FAIL own-off-alias-return-params-borrowed: the patch does not apply: error: patch failed: frontend/own/src/main/java/achates/own/MethodAnalysis.java:705
FAIL own-off-alias-return-fresh-moved: the patch does not apply: error: patch failed: frontend/own/src/main/java/achates/own/MethodAnalysis.java:705
FAIL own-off-null-elements-return: the patch does not apply: error: patch failed: frontend/own/src/main/java/achates/own/MethodAnalysis.java:699
ok   own-off-null-elements-store                  planted and run (2.5 s)
ok   own-off-null-elements-maybe-null-use         planted and run (2.1 s)
ok   own-off-ambiguous-path-merge                 planted and run (1.8 s)
ok   own-off-ambiguous-path-slot-write-stale      planted and run (1.3 s)
ok   own-off-ambiguous-path-index-assign-stale    planted and run (1.4 s)
FAIL own-summary-writes-store-readonly: the patch does not apply: error: patch failed: frontend/own/src/main/java/achates/own/MethodAnalysis.java:870
ok   own-summary-writes-last-param-readonly       planted and run (1.8 s)
FAIL own-summary-writes-move-readonly: the patch does not apply: error: patch failed: frontend/own/src/main/java/achates/own/MethodAnalysis.java:982
plant5: 22 variants, 5 failure(s)
FAIL tools/Plant5.java
M5-F3a review set: 1 FAIL
```

## Complete raw tier table

Triage should copy this table and the failure/owner record to
`docs/runs/M5.md`, outside builder-trusted's allowlist. Raw result retained
without changing any row:

```text
tier deep: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.6        -        -
install the achates command                  ok                  3.9     none      0.6
achates fixtures lint                        ok                  7.4     none      1.9
achates fixtures build                       ok                 26.1     none      8.7
achates fixtures list                        ok                 20.6     none      3.6
no forbidden keyword in AchatesExec          ok                  0.1     none      0.0
mutation runner self-test                    ok                 27.6     none      4.4
make check-promise                           ok                  0.2     none      0.0
lake build AchatesExec AchatesProof conformance ok                109.5     none     49.0
review fixtures: M5-F3a                      FAILED (1)         45.8     none     17.1
gradle build                                 ok                321.3     none      1.7
review fixtures: M1-S1                       ok                132.2     none     30.6     1.00     30.6         0/0ms
review fixtures: M1-T1d                      ok                132.5     none     29.7     1.00     29.7         0/0ms
review fixtures: M1-T6                       ok                635.9     none     44.1     1.02     43.2         0/0ms
review fixtures: M2-T1a                      ok                126.1     none     32.0     1.00     32.0         0/0ms
review fixtures: M2-T1d                      ok                 53.2     none     31.8     1.00     31.8         0/0ms
review fixtures: M2-T1e                      ok                 68.6     none     26.7     1.00     26.7         0/0ms
review fixtures: M2-T2a                      ok                 46.2     none     23.0     1.00     23.0         0/0ms
review fixtures: M2-T2b                      ok                178.8     none     32.7     1.00     32.4         0/0ms
review fixtures: M2-T3b                      ok                462.6     none     49.6     1.00     49.2         0/0ms
review fixtures: M2-T6a                      ok                141.9     none     26.6     1.00     26.6         0/0ms
review fixtures: M3-D2spike                  ok                503.8     none     43.7     1.00     43.4         0/0ms
review fixtures: M3-R2                       ok                421.7     none     49.8     1.01     49.0         0/0ms
review fixtures: M3-S1                       cancelled             -        -        -
review fixtures: M3-T11                      cancelled             -        -        -
review fixtures: M3-T12                      ok                385.0     none     30.7     1.00     30.5         0/0ms
review fixtures: M3-T13a                     ok                494.5     none     28.6     1.00     28.6         0/0ms
review fixtures: M3-T1a                      ok                 44.5     none     34.7     1.00     34.7         0/0ms
review fixtures: M3-T1c                      ok                 38.3     none     27.0     1.00     27.0         0/0ms
review fixtures: M3-T3a                      ok                 74.4     none     23.3     1.00     23.3         0/0ms
review fixtures: M3-T3b                      ok                373.0     none     40.4     1.00     40.1         0/0ms
review fixtures: M3-T3c                      ok                634.0     none     35.3     1.00     35.3         0/0ms
review fixtures: M3-T4a                      ok                447.9     none     51.3     1.00     50.9         0/0ms
review fixtures: M3-T6                       ok                 67.6     none     25.3     1.00     25.3         0/0ms
review fixtures: M4-T16c                     ok                113.1     none     16.4     1.00     16.4         0/0ms
review fixtures: M4-T16d                     ok                107.7     none     26.0     1.00     26.0         0/0ms
review fixtures: M4-T1d                      ok                 55.8     none     20.9     1.00     20.9         0/0ms
review fixtures: M4-T2a                      ok                 49.3     none     16.2     1.00     16.2         1/0ms
review fixtures: M4-T2b                      ok                650.7     none     36.3     1.00     36.3         0/0ms
review fixtures: M4-T3a                      ok                110.0     none     26.0     1.00     26.0         0/0ms
review fixtures: M4-T4a                      ok                269.8     none     40.1     1.00     40.1         0/0ms
review fixtures: M4-T4b                      ok                319.9     none     43.2     1.00     42.9         0/0ms
review fixtures: M4-T6                       cancelled             -        -        -
review fixtures: M4-T8e                      ok                133.6     none     30.8     1.00     30.8         0/0ms
review fixtures: M5-diffmemo                 cancelled             -        -        -
review fixtures: M5-T1a                      ok                 44.9     none     17.7     1.00     17.7         1/0ms
review fixtures: M5-T2a                      ok                 86.0     none     34.5     1.00     34.5         1/0ms
build of generated code                      ok                309.7     none    106.3
conformance --profile quick                  ok                 22.8     none     10.2
determinism check (extract, lean twice, cmp) ok                798.7     none    263.5
diff --profile quick, fixtures + generated   ok                309.3     none    152.4
evidence --all                               ok                177.4     none    120.8
coverage rule (achates coverage)             ok                 34.4     none      6.2
licenses of the public fixtures (achates licenses check) ok                 39.8     none      5.9
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    569.0  took   8.4  cpu   1.9  factor 1.03
  at    598.1  took  11.1  cpu   1.9  factor 1.04
  at    629.3  took  15.7  cpu   1.9  factor 1.01
  at    665.1  took  14.5  cpu   1.9  factor 1.02
  at    699.6  took  11.4  cpu   2.0  factor 1.10
  at    731.1  took  13.3  cpu   1.9  factor 1.00
  at    764.5  took  15.1  cpu   2.0  factor 1.05
  at    799.6  took  20.1  cpu   2.0  factor 1.06
  at    839.9  took  22.9  cpu   1.9  factor 1.01
  at    882.9  took  27.7  cpu   1.9  factor 1.01
  at    930.7  took  20.6  cpu   2.1  factor 1.10
  at    971.5  took   9.5  cpu   2.0  factor 1.06
  at   1001.5  took  15.8  cpu   1.9  factor 1.01
  at   1037.5  took   9.7  cpu   1.9  factor 1.04
  at   1067.3  took  21.3  cpu   2.0  factor 1.05
  at   1109.0  took  18.6  cpu   2.1  factor 1.10
  at   1148.0  took  13.3  cpu   2.0  factor 1.06
  at   1181.5  took  16.4  cpu   2.0  factor 1.08
  at   1218.0  took  26.0  cpu   2.0  factor 1.06
  at   1264.1  took  27.1  cpu   1.9  factor 1.01
  at   1311.3  took  13.2  cpu   1.9  factor 1.00
  at   1344.6  took  18.8  cpu   2.0  factor 1.05
  at   1383.5  took  28.1  cpu   2.0  factor 1.06
  at   1431.6  took  79.0  cpu   2.0  factor 1.09
  at   1531.0  took  33.7  cpu   2.0  factor 1.05
  at   1585.6  took  30.6  cpu   2.0  factor 1.08
  at   1636.5  took  17.1  cpu   1.9  factor 1.00
  at   1673.7  took  16.9  cpu   2.0  factor 1.07
  at   1710.7  took   9.1  cpu   2.1  factor 1.11
  at   1739.9  took   5.7  cpu   1.8  factor 1.00
  at   1765.8  took   7.2  cpu   1.8  factor 1.00
  at   1793.1  took   5.5  cpu   1.8  factor 1.00
  at   1818.8  took   5.5  cpu   1.8  factor 1.00
  at   1844.5  took  20.4  cpu   1.9  factor 1.03
  at   1885.1  took  43.7  cpu   1.9  factor 1.04
  at   1948.9  took  51.3  cpu   1.9  factor 1.02
  at   2021.0  took  46.2  cpu   2.0  factor 1.09
  at   2088.5  took  40.2  cpu   1.9  factor 1.02
  at   2148.8  took  25.9  cpu   1.9  factor 1.03
  at   2195.5  took  46.8  cpu   2.0  factor 1.06
  at   2263.3  took  46.7  cpu   2.0  factor 1.07
  at   2330.6  took  57.7  cpu   2.3  factor 1.22
  at   2408.5  took  39.3  cpu   2.0  factor 1.08
  at   2468.0  took  12.9  cpu   1.8  factor 1.00
  at   2501.0  took   6.9  cpu   1.9  factor 1.01
  at   2528.2  took  14.9  cpu   1.9  factor 1.01
  at   2563.3  took   5.3  cpu   1.8  factor 1.00
  at   2588.7  took   5.4  cpu   1.9  factor 1.00
  at   2614.1  took   8.0  cpu   1.8  factor 1.00
  at   2642.3  took   4.7  cpu   1.8  factor 1.00
  at   2667.1  took   5.9  cpu   1.8  factor 1.00
  at   2693.1  took  17.7  cpu   1.9  factor 1.00
  at   2731.0  took  17.5  cpu   1.9  factor 1.00
  at   2769.1  took  14.2  cpu   1.9  factor 1.03
  at   2803.3  took   4.1  cpu   1.8  factor 1.00
  at   2827.6  took   4.5  cpu   1.8  factor 1.00
  at   2852.1  took   4.9  cpu   2.0  factor 1.09
total FAILED wall=2886.6 budget=0 limit=0.0 C=2336.4 f=1.00 judged=2336.4 Q=4/1 S=0.0
make: *** [Makefile:23: deep] Error 1
```

## Pre-merge-commit checks and retained task acceptance

After the clean merge, the plan's required foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed.
Foreground `make t0` passed: wall 72.8 s, judged CPU 112.9 s, factor 1.00,
four CPUs, share 240 s, fixed wall limit 180 s. All 11509 smoke methods
pass, 574893 rows, zero mismatches/errors; 1690 IR documents and manifests
and 8450 Lean modules equal. The merge commit's normal hook also passed:
wall 75.1 s, CPU 107.2 s / 240 s. These are passing results under the
merged CPU-budget rules, despite wall exceeding the 60 s budget.

The original task-specific acceptance and standalone gate records remain
in `docs/notes/m5-t1b-constants.md` and `docs/notes/m5-t1b-round2.md`.
The prior standalone gate is not repeated. This failed affected deep
adds no new passing heavy acceptance result. No golden moves:
`git diff main -- tests/fixtures/expected` is empty.

Review SHA-256, unchanged:
`a8018d3d0348fbc3366740738819c3d1bec45ecc13277bc71445014a7b8078da`.
Ignored full output: `build/m5-t1b-deep-after-t8/deep.log`, SHA-256
`d6b0ad83c0165c7865951c1feef559c101eb1fb231bb0d861d3f949177b2e016`. The ignored directory also holds launch metadata,
the pre-run XML hashes, the stop audit, and the merge-hook log. Relevant
failure evidence and the entire table are committed above.

## Final documentation checks

One foreground `make t0` passed, exit 0: wall 12.4 s, judged CPU 11.1 s,
factor 1.00, share 240 s, fixed wall limit 180 s. No fixture or method was
affected by the two documentation files; Gradle's ordinary-test result
was memoized. This T0 pass does not clear the deep failure.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.9        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    171.4      0.3
achates fixtures lint                        ok                  0.5    171.1      0.8
achates fixtures build (--affected)          ok                  0.7    170.5      1.0
achates fixtures list                        ok                  0.8    169.8      1.1
golden IR and Lean of the fixtures (--affected) ok                  0.7    168.9      1.0
lake build AchatesExec                       ok                  0.4    174.0      0.0
achates diff --affected --profile smoke      ok                  0.3    168.2      0.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.9  cpu   1.8  factor 1.00
total ok wall=12.4 budget=60 limit=180.0 C=11.1 f=1.00 judged=11.1 Q=4/1 S=240.0
```

Staged whitespace and builder-trusted role-path checks pass. Only
STATUS.md and this note are changed after the merge commit. The final
commit uses the normal T0 hook. No push.
