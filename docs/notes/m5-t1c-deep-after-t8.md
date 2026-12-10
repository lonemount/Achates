# M5-T1c: affected-deep continuation after M5-T8

Builder-trusted, 2026-10-09. Starting implementation and approved review are
unchanged. This continuation stops on a red review step; M5-T1c stays in
Tasks in progress. No tier or failed check was retried.

## Merges and retained acceptance

The stopped session held MERGE_HEAD `58d40244` on `122f24a5`.
Concluded that authorized clean M5-T1b merge at `68e9738e`, merged its newer
head `bdc66829` at `8f9d80c0`, then main `c6e77bce` at `b0ca4d18`.
M5-T8's deep-worker compiler change is now present. Reconciled the union
STATUS merge in its own commit `75f0c73e`, removing superseded M5-T1b lines
and updating this task's continuation. Ran the required foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` once after the
main merge; exit 0. Its wall time was not separately measured.

Retained task acceptance, not repeated: 114 emitter tests pass (267.300 s),
1,690 IR documents/manifests and 8,450 Lean modules unchanged (57.150 s),
and the standalone gate records in `m5-t1c-constants.md` and the approved
review's round-1 run (615.5 s, only over budget). The current deep invocation
runs its own fresh gate portion. It does not complete that portion.

The pending-merge T0 passed 47.0/60 s; its commit hook passed 53.2/60 s.
The post-main STATUS cleanup T0 passed: wall 11.9 s, judged CPU 12.6 s / 240 s
share. Its normal commit hook passed: wall 14.1 s, judged CPU 10.8 s / 240 s
share. Nothing was bypassed.

## Single foreground invocation and scope

```bash
set -o pipefail
AFFECTED=1 AFFECTED_SINCE=b9d9eabb \
  ACHATES_CLI="$PWD/build/m5-t1c-deep-continuation/task-cli" \
  make deep 2>&1 | tee build/m5-t1c-deep-after-t8/deep.log
```

This was one foreground command, with its same shell awaited through exit;
no detached tier, separate wait shell or retry. Launch head: `75f0c73e`.
Fixed affected base: `b9d9eabb`. The existing container provides four CPUs
(`cpu.max`: `400000 100000`), weight 100 and 10,737,418,240 bytes memory;
this session changed none of those resources. Launch load: 10.43 / 17.03 /
21.93. The observed one-minute load later reached 92.79; the table preserves
the actual probe readings. No budget, cap, input count or comparison changed.

The existing wrapper delegates every invocation to `bin/achates` except the
exact default `diff --method all --profile quick --no-fixtures --generated
9999 --gen-seed <seed> --gen-chunk 25` launch. That launch alone prints
NOT RUN and exits 125, following `m4-t2a-step5-fifth.md` and gen-step's
ACHATES_CLI override. The scale step was **not reached**, so no exclusion
exit 125 occurred in this run. The wrapper hash is
`b50b3399191eef00a0de170e705cf9a3620efdd32c508cb9c4b85c2d34c81046`.

## Red step and owner

**Owner: reviewer, `tests/fixtures/review/M3-T12/`, changed-root key probes.**
The set's normal step 4 reports a missing `:frontend:emit:test` key twice:
once after appending a newline to its scratch copy's `docs/ir-spec.md`, and
once after appending a newline to `lean/AchatesExec/Bridge/Json.lean`.
The baseline and same-content copy had equal keys for all five selected
tasks. These are actual failed comparisons, not planned planted-error catches.
The underlying probe/Gradle cause has not been classified; this record does
not establish a production cache-key defect or a soundness failure.

Inspected the set's `run.sh` and `tools/keys.py` without editing them. Its
`probe()` intentionally returns 0 after the Gradle command because the filter
matches no test; the expected no-tests Gradle failure is judged through its
printed keys. Step 4 increments the set's failure count if `keys.py compare`
finds a missing key. The reviewer must diagnose that absence while preserving
the declared-input and key-change comparisons (docs/testing.md section 8;
M3-T12's reviewed input contract). No fixture or comparison was changed here.

After both assertions were observed, saved the exact set output and stopped
that already-failing review step and its active children with SIGTERM, as the
brief requires stopping after red. The tier reported **FAILED (143)** for
M3-T12, **1,519.9 s**; 143 is the manual stop, not the assertion's natural
exit code. The two prior assertion failures are the acceptance blocker.
The same foreground invocation then completed its reporting and cleanup:
**make exit 2, tier wall 2,616.4 s**, measured command wall 2,621 whole seconds.
No later deep checks were launched and no failed check was repeated.

Saved failure output:

```text
== 1. the build files and the tests' literals
== 2. the probe in the checkout (/home/wenye/projects/codetrans/achates/wt/M5-T1c)
  KEY :frontend:emit:deepTest 9549c4cd4be1972f94466223462c5acc
  KEY :frontend:emit:test bb4d7bfaf971ca083a3a7243194ff478
  KEY :frontend:lift:test 29ecf22810ff331393f0b14a0b58a437
  KEY :frontend:structure:deepTest b1c0428fe4308b2f7e05914faf83b89b
  KEY :frontend:structure:test d31b3cca0a7a469887a94e0bdaa96563
== 3. the same probe in a copy at another path
  every key is the same at /tmp/tmp.qz3Puc7Fhj/copy
== 4. each declared root changed in turn (in the copy)
FAIL docs/ir-spec.md (docs/ir-spec.md changed):
FAIL :frontend:emit:test: key missing (bb4d7bfaf971ca083a3a7243194ff478, None)
FAIL lean/AchatesExec/ (lean/AchatesExec/Bridge/Json.lean changed):
FAIL :frontend:emit:test: key missing (bb4d7bfaf971ca083a3a7243194ff478, None)
```

## Completed checks and pending checks

Every other reported completed row passes; no completed review exceeds its
CPU cap. Full Gradle and the 66-job Lean build pass. Fresh gate-test XML has
13 CLI, two emitter and two conformance tests with zero failures/errors/skips.
Quick differential: **11,509/11,509 methods**, 1,189 units, **2,368,665 rows**,
zero mismatches, timeouts or errors; all comparisons memoized. Coverage,
licenses and the generated-code build pass. M2-T2b, M3-R2, M3-T4a and M4-T4b
pass. M3-T4a's independent reading equals all 1,690 Lean packages.

Cancelled: M2-T3b, M3-D2spike and determinism. Unreported gate checks remain
pending, including the whole golden comparison, role check, JDK closure,
quick conformance, evidence, near-miss quick and other review sets. A missing
row is not a pass. The old task-specific golden/acceptance results above
remain separate from this incomplete tier.

Not started: all 20 affected module deep suites, affected deep conformance,
affected deep differential, scale generator and the 50-program near-miss.
The affected scope marker in the log does not mean those steps ran.

## JUnit XML audit

Audited every selected module's `build/test-results/deepTest/TEST-*.xml`,
including suite failures/errors/skipped attributes and descendant failure,
error and skipped nodes. Launch inventory and existing XML hashes/timestamps
were captured before the command. At the end, **none of the 20 modules has
any deepTest XML file**; no deep-suite result can be counted green. The
module deep phase never started because the fresh gate prerequisite failed.
This is not the earlier skipped-VM-error pattern and is not evidence that the
M5-T8 fix has passed this task's deep acceptance. No DEEP-GREEN claim is made.

| Module | Deep phase | DeepTest XML files |
|---|---|---:|
| `:frontend:adapter` | not started | 0 |
| `:frontend:affected` | not started | 0 |
| `:frontend:cli` | not started | 0 |
| `:frontend:conformance` | not started | 0 |
| `:frontend:coverage` | not started | 0 |
| `:frontend:diff` | not started | 0 |
| `:frontend:emit` | not started | 0 |
| `:frontend:evidence` | not started | 0 |
| `:frontend:fixture` | not started | 0 |
| `:frontend:ir` | not started | 0 |
| `:frontend:jdkclosure` | not started | 0 |
| `:frontend:jvmrun` | not started | 0 |
| `:frontend:license` | not started | 0 |
| `:frontend:lift` | not started | 0 |
| `:frontend:own` | not started | 0 |
| `:frontend:scan` | not started | 0 |
| `:frontend:structure` | not started | 0 |
| `:frontend:value` | not started | 0 |
| `:frontend:verify` | not started | 0 |
| `:generator` | not started | 0 |

## Complete raw tier table

T1/T2 run tables are retained here because `docs/runs/**` is outside this
role's allowlist; triage should copy this result to `docs/runs/M5.md`.
The tier's skipped rows below are its planned scope/milestone omissions,
not skipped JUnit tests and not passing checks.

```text
tier deep: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.0        -        -
install the achates command                  ok                  1.3     none      0.6
achates fixtures lint                        ok                  4.8     none      2.3
achates fixtures build                       ok                 15.2     none      7.9
achates fixtures list                        ok                  8.9     none      3.7
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                 20.8     none      5.3
make check-promise                           ok                  0.2     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.4     none      0.0
review fixtures: M3-T12                      FAILED (143)     1519.9     none     11.1
gradle build                                 ok                368.1     none      1.7
review fixtures: M2-T2b                      ok                179.0     none     33.2     1.00     33.2         0/0ms
review fixtures: M2-T3b                      cancelled             -        -        -
review fixtures: M3-D2spike                  cancelled             -        -        -
review fixtures: M3-R2                       ok                505.6     none     50.0     1.00     49.8         0/0ms
review fixtures: M3-T4a                      ok                545.3     none     53.4     1.00     53.4         0/0ms
review fixtures: M4-T4b                      ok                971.8     none     43.3     1.02     42.3         0/0ms
build of generated code                      ok                358.7     none    108.0
determinism check (extract, lean twice, cmp) cancelled             -        -        -
diff --profile quick, fixtures + generated   ok                376.7     none    154.2
coverage rule (achates coverage)             ok                 21.9     none      5.5
licenses of the public fixtures (achates licenses check) ok                 27.0     none      5.6
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    606.6  took   7.1  cpu   1.8  factor 1.00
  at    633.7  took   8.3  cpu   1.7  factor 1.00
  at    662.1  took  14.9  cpu   1.9  factor 1.03
  at    697.1  took  17.4  cpu   1.8  factor 1.00
  at    734.7  took  13.4  cpu   2.0  factor 1.04
  at    768.1  took   7.7  cpu   1.8  factor 1.00
  at    796.0  took  14.5  cpu   2.0  factor 1.09
  at    830.6  took  13.4  cpu   1.9  factor 1.00
  at    864.2  took  21.5  cpu   2.2  factor 1.17
  at    905.8  took  17.6  cpu   1.9  factor 1.01
  at    943.6  took  13.5  cpu   1.9  factor 1.00
  at    977.3  took  26.5  cpu   2.1  factor 1.11
  at   1023.9  took  18.4  cpu   1.9  factor 1.04
  at   1063.0  took  17.8  cpu   1.9  factor 1.02
  at   1101.0  took  15.3  cpu   2.0  factor 1.06
  at   1136.4  took  25.7  cpu   2.0  factor 1.07
  at   1182.3  took  29.0  cpu   2.2  factor 1.16
  at   1231.8  took  12.5  cpu   1.9  factor 1.03
  at   1264.4  took  20.4  cpu   2.1  factor 1.15
  at   1305.2  took  12.0  cpu   1.9  factor 1.02
  at   1337.3  took   9.6  cpu   1.9  factor 1.03
  at   1366.9  took  22.7  cpu   2.0  factor 1.06
  at   1409.7  took  22.4  cpu   1.9  factor 1.02
  at   1452.2  took  24.7  cpu   2.0  factor 1.05
  at   1496.9  took  51.9  cpu   2.0  factor 1.05
  at   1570.0  took 157.2  cpu   2.0  factor 1.07
  at   1749.9  took  66.2  cpu   1.9  factor 1.04
  at   1836.4  took  62.1  cpu   2.0  factor 1.05
  at   1919.5  took  80.7  cpu   2.1  factor 1.10
  at   2022.8  took 123.8  cpu   1.9  factor 1.03
  at   2166.8  took  86.3  cpu   2.0  factor 1.07
total FAILED wall=2616.4 budget=0 limit=0.0 C=1286.0 f=1.00 judged=1286.0 Q=4/1 S=0.0
make: *** [Makefile:23: deep] Error 1
```

## Handoff

M5-T1c remains under Tasks in progress. The reviewer owns investigation of
M3-T12's missing-key probes. The remaining gate/deep acceptance requires an
authorized continuation after that finding is closed; no tier retry here.
Keep constants waiting lines for M5-T1d. No implementation, verdict fixture,
golden, promise, governance file or test-harness repair was made in this
continuation. The approved task review file remains byte for byte unchanged:
Git blob `aed066fdd6b24f8106e9a50db0ce6bee3a50e276`.

## Documentation T0

The required foreground `make t0` passes: wall **74.5 s**, judged CPU
**12.3 s / 240.0 s share**, factor 1.00, unchanged 180 s wall limit.
The table's wall-over-budget note is not a tier budget failure under the
merged CPU-budget rule (PLAN 10.3 item 8). All steps pass. No changed file
can affect a differential result; the 19-job executable build passes.
The handoff commit uses the normal role/path and T0 hooks; no bypass.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                 10.9        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  3.1    128.9      0.4
achates fixtures lint                        ok                  4.8    125.7      0.9
achates fixtures build (--affected)          ok                  4.9    120.7      1.2
achates fixtures list                        ok                  4.4    115.8      1.3
golden IR and Lean of the fixtures (--affected) ok                  2.7    111.2      1.1
lake build AchatesExec                       ok                  0.5    144.9      0.0
achates diff --affected --profile smoke      ok                  1.7    108.2      0.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.5  took  16.9  cpu   1.8  factor 1.00
total ok wall=74.5 budget=60 limit=180.0 C=12.3 f=1.00 judged=12.3 Q=4/1 S=240.0 (wall over the budget)
```
