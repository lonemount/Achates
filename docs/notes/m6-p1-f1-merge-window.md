# M6-P1-f1: first merge window

Builder, 2026-10-19, lane S. Continued from approved `70a00cc0`, merging
main `edf3e1ac`. The merge-tree preview names exactly four conflicts,
all builder-owned CLI files. DiffCommand and EvidenceCommand retain the
evidence-image check before main's CommandStore.create; EvidenceJudge
retains evidenceJdkIdentity together with main's mutation/progress state;
Main retains both the image-failure and compiler-failure handlers.
No trusted resolution is needed. The merge imports other roles' committed
work without editing their paths.

Rule 5 requires a separate STATUS cleanup commit: compare with main and
remove historical lines deleted on main that the union driver restored.
Keep this branch's own validation and review records. The foreground cold
Gradle command, before the first merge commit, is:

```
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

The merge commit also carries O1, the carriage-return census/plant and
the two task-related test/reporting repairs described below.
The gate and limited review belong to the lane-T continuation.

API finding for the plant: HeapMonitor.after replaces LF and tab in its
finding text, but leaves CR intact. difference prints a primitive char cell
directly. Therefore a write of U+000D to an unwritten char[] parameter can
split the pre-framing BufferedReader.readLine transport. Part 7b's length
frames carry the whole finding with the request serial. This corrects the
historical census's claim about monitor findings, without changing the
monitor or the runtime.

The required cold command ran once, in the foreground, and ended after
6m17s: CLI 514 tests, one failure in MutationKeepShapeTest (expected M size
3, actual 4). This is a merge interaction with this branch's approved
witnessKey extraction, which constructs CacheKey and is therefore in M by
KeepCode.seed. The test now names all four exact method signatures, and
plants a NOP in both run and witnessKey to prove each remains checked.
No keep policy, comparison, key, budget, fixture or verdict is relaxed.

## O1: compiler launch

KotlinServer now delegates executable naming and its process environment to
EvidenceJvm. Its fixed compiler arguments, heap and code-cache sizes stay
unchanged; LANG=C.UTF-8 and TZ=UTC come from the shared construction.
The private child classpath includes verify for the existing parent-death
probe that also constructs a launcher in the child. Launcher setup failures
remain CompileFailure with a cannot-start diagnostic. The unchanged
six server failure/lifetime tests and a new checked-executable/child-env
check pass (7/7). No source census exception was introduced.

## CR finding and downstream records

CarriageReturnFindingTest compiles a synthetic method under build/ that
returns the entry char and writes 13 into its char[] parameter, with the
planted summary writes=[]. Inputs are [65] and [66], each length one.
A direct worker check shows the transport payloads; the public runner
then checks both outcomes/findings, same-runner replay, and a later runner
replay starting zero workers. The differential uses the real JVM side and
an explicit model stand-in that returns the entry char. Two bounded rows
fail only on their HEAP_VIOLATIONs. The stored result replays both whole
findings; EvidenceJudge renders the first into failing evidence JSON, and
the mutation records keep the complete finding escaped and reference the
exact result-byte digest. No real fixture or trusted summary was edited.

The plant exposed a reporting defect: MutationRows parsed Diff's annotated
`outcome [heap-shape: finding]` as JSON and called the HEAP_VIOLATION an
error. Its existing test promised oracle/fail but supplied a bare outcome.
The fix preserves HEAP_VIOLATION directly: Diff assigns it only after the
value outcomes compare equal. The test now supplies the real annotation
shape, including CR. Timeouts, crashes and unreadable verdicts keep their
existing handling. Diff's oracle comparison and result-storage rules are unchanged.
This is the mutation-record boundary required by the census plant, not
the broader planned report breakdown.

Reproduction (foreground, isolated stores):

```
./gradlew -q -Pachates.t0=true :frontend:cli:compileTestJava
java -Xmx512m -XX:TieredStopAtLevel=1 -XX:+UseSerialGC \
  docs/notes/m6-p1-f1-tools/CarriageReturnPlants.java "$PWD" edf3e1ac
```

The helper copies compiled jvmrun support classes under build/, then
compiles unchanged Worker.java, WorkerMain.java and JvmRunner.java from
main edf3e1ac over them. The monitor/value code and downstream pipeline
are shared with the framed run; only the old transport/reader is replaced.
No worktree, repository source, tier classpath or hook is overlaid.

Final baseline **RED, 2/2 tests fail**, exit 1, wall 3.645 s. Request A's
payload ends at `arg0[0] is `; request B gets ` and was A, and the summary
says arg0 is not written`. The public runner rejects that tail as an
outcome; Diff reports ERROR, and no differential result replays.
Final part 7b **GREEN, 2/2**, exit 0, wall 3.689 s. Both calls get their own
outcomes 65/66 and complete CR findings; stored differential FAIL has two
HEAP_VIOLATION rows, evidence fails with the escaped whole first finding,
and mutation-result says `2 1 oracle fail`. These are untimed acceptance
measurements on S, not tier or review-set cap records.

Logs and exact result/evidence/mutation bytes are in
`m6-p1-f1-data/merge-window/`. The first driver attempt correctly obtained
the baseline red but its output check expected unlogged raw text; adding
the direct worker payload check resolved that harness check. The second
attempt demonstrated green transport/replay/evidence and the mutation
label defect above. Final logs are after that production reporting fix;
the earlier attempts remain under build/m6-p1-f1/merge-window/.

## Module acceptance and handoff

Full module acceptance, in the foreground with a scratch store:

```
ACHATES_CACHE="$PWD/build/m6-p1-f1/merge-window/acceptance-store" \
  ./gradlew :frontend:verify:test :frontend:jvmrun:test \
  :frontend:conformance:test :frontend:diff:test :frontend:cli:test \
  :frontend:fixture:test :frontend:value:test --rerun-tasks --console=plain
```

This includes the non-deep gate-tagged module tests. It is module acceptance
on lane S; it runs no make gate, affected deep, full mutation catalog or
at-scale generated set. Ordinary T0 and the commit hook retain the
container's ACHATES_CACHE. The lane-T continuation must run the gate and
request the limited merge-window review (CLI resolutions, O1 and the CR
census/plant with its mutation-record boundary); earlier approvals remain
in docs/reviews/M6-P1-f1.md. No review-trigger path differs from main.
The separate STATUS cleanup removes union-restored lines that main deleted
and archives this branch's earlier Done entries as historical records, so
its current task state remains in progress for the lane-T gate.

Full module acceptance **PASS: 1,277/1,277**, including all **53 gate-tagged
cases**, zero failures/errors/skips; Gradle 9m24s, all 125 tasks executed.
Normal/gate counts: verify 105/1, jvmrun 180/8, conformance 209/4,
diff 58/0, CLI 516/40, fixture 108/0, value 48/0. Saved full output and
XML-derived counts: acceptance.log and acceptance-summary.txt in the data
directory. All new plant, launcher and exact-M checks pass. The final
root T0 Gradle step is also checked after the fixture/CLI source changes;
the first required cold invocation and its related repair remain recorded
above.

After the final source changes, the root command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed
(exit 0, quiet output), completing the cold root check's earlier failed
CLI step and checking the other affected module tests before the hook.

Ordinary foreground **make t0 PASS first run**, exit 0: W59.7/180.0 s,
C165.0, f1.68, C/f98.0/240 CPU s, Q4/1; every row ok. Complete output and
table: `m6-p1-f1-data/merge-window/t0.log`. It retains the container's
normal ACHATES_CACHE=/cache/achates; no budget/share/limit change or hook
bypass. The merge commit and the STATUS-only cleanup use the normal hook.

## Lane-T continuation: gate stopped at the compiler-server review fixture

Builder, 2026-10-19, on **e728323d** (merge implementation **723085be**).
The first command checked **nproc 4** and
**cpuset.cpus.effective 0,2,4,6**, both as required. The later pre-run
reading was cpu.max **400000 100000**, memory.max **7516192768** (7 GiB),
load **2.59 4.58 3.49**. Nothing else timed beside the gate. Normal
ACHATES_CACHE=/cache/achates was unchanged. One plain foreground
`make gate`, with output copied by tee, ran once; no wrapper, warm-up,
observer, budget/share/limit change or rerun.

**FAILED, make exit 2**, W445.8 s (budget 600, limit 1,800),
C1264.2 CPU s / f1.00 = **1264.2 judged CPU s of S2400**, Q4/1.
The only failed row is **review fixtures: C1-codecache-f1**, exit 1,
W29.1 s / C19.7 CPU s. It has two failed assertions in check 4:

- The environment must be exactly LANG, LC_ALL and TZ; the new shared
  EvidenceJvm construction gives LANG=C.UTF-8 and TZ=UTC.
- The private classpath must contain the fixture jar and Kotlin jars only;
  the O1 integration also includes verify, for the existing parent-death
  probe that constructs a launcher in the child.

The fixture's other checks passed, including compiler replies and output
bytes, compiler flags, executable, parent death and server failure/recovery.
The builder did not change this reviewer-owned fixture or weaken any
comparison. This is a merge interaction with O1's required integration,
not a budget-only failure. Reconciliation belongs to the reviewer before
another authorized gate continuation; this session stops at the record.

The gate cancelled **Gradle build**, **review/M5-F3b-f3** and
**determinism** after the failed row. Nothing ended at the wall limit;
no row was over its cap. Both task review sets passed:
M6-P1-f1-p7 W22.5 / C16.5 / judged16.3 s, and M6-P1-f1 W35.2 /
C20.4 / judged20.2 s. Differential **14,170/14,170 pass**, 2,801,913 rows,
zero mismatches/errors/timeouts/crashes (14,157 methods memoized);
evidence **12,282/12,282 pass**, 1,903 files equal the goldens;
quick conformance passed. The earlier full acceptance **1,277/1,277**
(including 53 gate-tagged cases) remains the saved lane-S acceptance,
not a substitute for the cancelled gate Gradle step.

The limited review request in docs/reviews/M6-P1-f1.md names all three
merge-window items, the heap-violation mutation-report repair and exact-M
regression repair in **723085be**, the STATUS-only cleanup **e728323d**,
and this continuation's records-only scope. All previous rounds are kept.
No Done declaration, merge or push. The task remains in Tasks in progress.

Complete output and make exit: `m6-p1-f1-data/merge-window/lane-t-gate.log`
and `lane-t-gate.exit`. The exact final table is `lane-t-gate-table.txt`
and follows (also recorded in docs/runs/M6.md):

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  1.5   1797.0      1.7
achates fixtures lint                        ok                  0.3   1794.3      0.4
achates fixtures build                       ok                  0.9   1794.0      1.7
achates fixtures list                        ok                  0.4   1793.0      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1792.6      0.0
mutation runner self-test                    ok                 38.2   1792.5     49.3
deep verdict judge self-test                 ok                  0.6   1754.3      1.1
make check-promise                           ok                  0.0   1753.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.5      0.0
review fixtures: C1-codecache-f1             FAILED (1)         29.1   1410.9     19.7
gradle build                                 cancelled             -        -        -
review fixtures: M1-S1                       ok                 11.6   1561.6      9.8     1.04      9.4         3/1ms
review fixtures: M1-T1a                      ok                  9.4   1592.8     11.9     none     11.9         9/4ms
review fixtures: M1-T1d                      ok                 25.0   1615.0     20.5
review fixtures: M2-S1                       ok                 36.7   1589.7     26.3
review fixtures: M2-T1d                      ok                 28.3   1621.3     34.3
review fixtures: M2-T1e                      ok                 27.9   1643.0     30.2
review fixtures: M2-T3b                      ok                 22.1   1665.4     20.6     1.09     18.8       37/17ms
review fixtures: M3-T13a                     ok                 40.3   1602.1     26.1     1.01     25.7        21/8ms
review fixtures: M3-T3c                      ok                 45.5   1671.5     30.9
review fixtures: M3-T4a                      ok                 50.1   1488.6     23.2     1.00     23.0        27/6ms
review fixtures: M4-F4                       ok                 32.8   1426.3      9.4
review fixtures: M4-T3a                      ok                 30.4   1451.9     12.0     1.00     12.0         1/0ms
review fixtures: M4-T4a                      ok                 18.5   1620.9     17.4     1.04     16.7        21/8ms
review fixtures: M4-T4b                      ok                 34.3   1546.3     19.7     1.00     19.5      106/53ms
review fixtures: M5-F3a                      ok                 11.9   1438.3     11.2     1.00     11.1         0/0ms
review fixtures: M5-F3b-f3                   cancelled             -        -        -
review fixtures: M5-F3b                      ok                 24.2   1513.1     21.3     1.06     20.1        12/2ms
review fixtures: M5-T1a                      ok                 10.3   1421.4      7.9     1.00      7.9         0/0ms
review fixtures: M5-T1-f1                    ok                 39.7   1491.9     26.1     1.13     22.9        26/6ms
review fixtures: M5-T2a                      ok                 19.1   1690.8     18.7
review fixtures: M5-T2c                      ok                 36.7   1583.2     25.3     1.01     24.9        15/4ms
review fixtures: M6-P1-f1-p7                 ok                 22.5   1514.5     16.5     1.00     16.3        13/2ms
review fixtures: M6-P1-f1                    ok                 35.2   1549.8     20.4     1.00     20.2      113/55ms
review fixtures: M6-T1a                      ok                 25.3   1690.8     33.2
build of generated code                      ok                 27.2   1690.8     38.6
conformance --profile quick                  ok                  4.4   1625.8      3.8
determinism check (extract, lean twice, cmp) cancelled             -        -        -
diff --profile quick, fixtures + generated   ok                 42.6   1663.5     83.8
evidence --all                               ok                 39.7   1552.9     64.7
coverage rule (achates coverage)             ok                  0.9   1792.6      0.8
licenses of the public fixtures (achates licenses check) ok                  2.5   1792.6      2.3
gradle daemons                               accounting            -        -    333.3
the gate's own shell                         accounting            -        -    187.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    109.1  took   0.9  cpu   0.8  factor 1.05
  at    130.1  took   1.3  cpu   0.9  factor 1.09
  at    151.4  took   1.5  cpu   0.9  factor 1.09
  at    172.9  took   2.4  cpu   0.9  factor 1.12
  at    195.4  took   1.7  cpu   0.8  factor 1.04
  at    217.1  took   1.0  cpu   0.8  factor 1.01
  at    238.2  took   4.0  cpu   0.8  factor 1.04
  at    262.2  took   1.9  cpu   0.9  factor 1.12
  at    284.2  took   1.5  cpu   0.8  factor 1.00
  at    305.8  took   1.8  cpu   0.8  factor 1.06
  at    327.6  took   2.0  cpu   0.9  factor 1.13
  at    358.3  took   4.8  cpu   0.8  factor 1.00
  at    383.2  took   3.5  cpu   0.8  factor 1.00
  at    406.7  took   4.6  cpu   0.8  factor 1.00
  at    431.4  took   1.5  cpu   0.8  factor 1.01
total FAILED wall=445.8 budget=600 limit=1800.0 C=1264.2 f=1.00 judged=1264.2 Q=4/1 S=2400.0
```

### Checks before the stop-record commit

After the STATUS update, decision **M4-S3, item 11**'s command ran once
in the foreground before the first commit:

```
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

**PASS, exit 0**, quiet output; saved in `merge-window/lane-t-root-gradle.log`
and `.exit`. Ordinary foreground **make t0 PASS first run**, exit 0,
W5.9/180 s, C/f7.3/240 CPU s, f1.00, Q4/1; all rows ok. Complete output:
`merge-window/lane-t-t0.log` and `.exit`. The container's normal cache is
unchanged. The normal commit hook remains required; no bypass. Neither
check replaces the failed gate or closes the reviewer-owned blocker.
