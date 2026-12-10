# M4-T2a step-5 activation, sixth attempt

2026-10-08 UTC, builder-trusted, baseline `ba83ce6c` on M4-T2a.
Round-4 approval `c327de5b`, nine-file refresh `b15dce5c`, and the fifth
attempt's A14/A15 closures (`fd1c9400`, `83857963`, `ba83ce6c`) precede
this attempt. The person reserved the whole machine, 4 CPUs / 10 GB;
`cpu.max` is `400000 100000`, `memory.max` is `10737418240`.
No subagent, background shell command, comparison change or limit change.
Each long command runs in the foreground; the gate's own scheduling is
unchanged.

## Main and activation inventory

`git merge-tree --write-tree HEAD main` is conflict-free, and
`git merge main` reports already up to date. Main `d9594d82` was merged
at `28e634ee`; no new merge commit is needed.

Saved baseline STATUS and SHA-256 hashes of all 7,936 expected files
in ignored `build/m4-t2a-s5-sixth/`. Claimed the continuation. Inserted
provisional Done lines for M4-T1c/M4-T2a and removed exactly 258 waiting
lines whose task-list column names exactly the ten pipeline tasks, plus
the obsolete M4-plan comment. Kept the heading, first comment, M4-R2
line and all 22 lines also naming M4-T16e.

Before/after fixture inventories select 1,274 newly active parts,
417 new compiler/fixture pairs and 2,201 method entries: 144 javac,
144 ECJ, 122 kotlinc, seven assembler. This equals the fifth attempt's
inventory; no previously active pair changes its selection.

Generated exactly 3,336 additions: 417 IR, 417 manifests, 2,085 Lean
modules and 417 evidence results. All 7,936 old hashes hold. The
porcelain inventory contains only new files. Every new pair has all
eight outputs, its manifest's IR digest is correct, and its selected
methods match the evidence ids and the manifest/header verdicts.

Read every new output through the audit: parse IR, manifests and
results, read every Lean byte, compare all 3,336 files byte for byte to
the reviewer's independently checked `build/rv2a5/root/`. All equal.
Also inspected FieldOps' constructor/field writeback, OwnArgsDisjoint's
borrowed footprints/callee writeback, the array descriptor overload names,
and OwnIdentityHashCode's shared/copied witness. These follow IR
L19/L30-L39/7.1, ownership sections 3/5.1/6 and naming's M4 calls and
names. Selected manifest rows: 1,659 ACCEPTED, 542 REJECTED. New evidence
checks: 2,201 pass (1,659 diff+monitor, 353 none, 132 monitor,
29 shared-vs-copied, 28 static-write). No new product/fixture mismatch.

## Foreground acceptance and timings

T1/T2 readings are recorded here for triage to transfer to
`docs/runs/M4.md`, outside builder-trusted's path allowlist.

| Command | Result | Wall seconds |
|---|---|---:|
| ./gradlew :frontend:lift:test :frontend:structure:test --console=plain | lift/structure acceptance pass (Gradle FROM-CACHE) | 4.025 |
| bin/achates fixtures build --out build/fixtures | 1,409 pairs, zero errors | 1.841 |
| bin/achates fixtures golden --update | 2,919 new goldens; existing unchanged | 2.631 |
| bin/achates evidence --all --update | 9,866 pass; 417 new results | 23.985 |
| bin/achates fixtures golden | 1,409 IR/manifests; 7,045 Lean modules equal | 2.436 |
| bin/achates evidence --all | 1,409 results equal; 9,866 pass, zero pending/fail | 26.472 |
| bin/achates fixtures lint | 965 valid; 151 permitted waiting parts, zero errors | 0.64 |

Lint's 151 waiting parts are covered only by the retained M4-R2 and
M4-T16e paths. Full golden/evidence/lint acceptance passes before gate.

## One foreground gate: disallowed red and A16

`make gate` once exits 2, **316.6/600 s** (316.630 command wall).
The sole red row is **review/M1-S1 OVER CAP**: 62.5 raw CPU seconds /
factor 1.02 = 61.0 judged; the cap is 60.0. Wall 57.8 s; throttle
23 periods / 4 ms. This is neither budget-only nor a waiting-state
check. Step 5.5 requires stopping; no gate or set retry is made.

**A16, owner reviewer (M1-S1 set cost):** all 5,541 checks pass, 2,901
methods/fixtures skipped by the set's declared scope, zero failures;
all 142 object documents equal, two product refusals expected,
17 M1 records and 136 formats. The exact printed finding:

```text
OVER CAP: review fixtures: M1-S1 used 62.5 CPU seconds (user + sys of its own processes), the factor read while it ran was 1.02, so 61.0, the container was throttled 23/4ms (periods/ms) while it ran; the cap is 60.0
```

The prior A15 standalone 49.1-second reading remains evidence for that
run. A14/A15 remain closed. The reserved machine's new reading does not
establish a host explanation; it is recorded without changing any cap,
probe, input count, comparison, JVM setting, source or review set.
The reviewer owns the set's cost diagnosis/reducer under the fixed
rules; slower checks moved behind `--deep` must remain with their
comparisons and plants. No independent cost rerun is authorized by this
step's stop rule, so none is attempted here.

Every other completed row is ok. M2-T3b, M3-T3b and M4-T2b are under
cap at 41.7, 36.1 and 33.3 judged CPU seconds. M3-T13a passes its gate
mode (19.6 judged); freshness in affected deep remains untested by this
attempt. Runtime/proofs/conformance and full Gradle build pass, full
goldens and roles pass, coverage is 725/725 and licenses pass.
Generated code: 903 packages with recorded passes, zero fresh builds,
each executable lists its registry. Quick conformance passes. Quick
differential: 9,862 methods / 1,124 units / 2,083,650 rows, zero failures,
not-modeled methods, errors or mismatches, all memoized.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.2    598.0      0.3
achates fixtures lint                        ok                  0.5    597.1      0.7
achates fixtures build                       ok                  1.6    596.6      2.9
achates fixtures list                        ok                  0.7    595.0      1.0
no forbidden keyword in AchatesExec          ok                  0.0    594.2      0.0
mutation runner self-test                    ok                  1.7    594.2      4.4
make check-promise                           ok                  0.0    592.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.5      0.0
gradle build                                 ok                  1.5    597.1      0.7
golden IR and Lean of the fixtures           ok                  2.5    295.9      3.4
make check-roles                             ok                  8.8    300.4      5.3
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 26.9    372.3     22.1     1.05     21.0         6/1ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       OVER CAP           57.8    434.3     62.5     1.02     61.0        23/4ms
review fixtures: M1-S2                       ok                  9.9    307.6     15.8     none     15.8         0/0ms
review fixtures: M1-T2                       ok                 13.6    370.7     18.0     none     18.0         3/0ms
review fixtures: M2-S1                       ok                 14.3    343.0     17.2     1.00     17.1         3/0ms
review fixtures: M2-T1c                      ok                  8.7    323.6     11.6     none     11.6         1/0ms
review fixtures: M2-T3b                      ok                 46.7    411.9     42.7     1.02     41.7        20/3ms
review fixtures: M2-T6a                      ok                 36.9    471.6     25.8     1.07     24.0         0/0ms
review fixtures: M3-D2spike                  ok                 45.2    516.9     37.6     1.05     35.7         0/0ms
review fixtures: M3-S1                       ok                 14.8    356.8     18.8     1.05     17.8         3/1ms
review fixtures: M3-T11                      ok                 23.5    326.1     17.9     1.00     17.7         1/0ms
review fixtures: M3-T12                      ok                 55.9    517.0     17.5     1.05     16.6         0/0ms
review fixtures: M3-T13a                     ok                 30.7    374.0     20.7     1.05     19.6         8/1ms
review fixtures: M3-T18                      ok                  0.1    293.2      0.0     none      0.0         0/0ms
review fixtures: M3-T1c                      ok                 20.4    345.3     25.7     1.00     25.4         4/0ms
review fixtures: M3-T3b                      ok                 36.4    410.7     37.0     1.02     36.1        18/3ms
review fixtures: M3-T3c                      ok                 46.5    516.8     32.0     1.05     30.3         0/0ms
review fixtures: M3-T6                       ok                 37.2    470.0     24.8     1.07     23.1         0/0ms
review fixtures: M4-T15a                     ok                  6.3    302.4      5.5     none      5.5         0/0ms
review fixtures: M4-T15b                     ok                  7.0    314.8      6.9     1.00      6.8         0/0ms
review fixtures: M4-T16b                     ok                  7.0    307.6      5.9     none      5.9         0/0ms
review fixtures: M4-T16c                     ok                 18.5    364.9     14.8     1.05     14.0         5/1ms
review fixtures: M4-T1a                      ok                  3.6    297.5      3.7     none      3.7         0/0ms
review fixtures: M4-T1c                      ok                  6.5    314.3      5.8     1.00      5.8         0/0ms
review fixtures: M4-T1e                      ok                 10.1    324.6      8.6     none      8.6         1/0ms
review fixtures: M4-T2a                      ok                 18.0    342.0     10.6     1.00     10.5         4/0ms
review fixtures: M4-T2b                      ok                 60.1    432.6     34.1     1.02     33.3        25/4ms
review fixtures: M4-T3a                      ok                 50.0    460.9     25.5     1.05     24.1         5/0ms
review fixtures: M4-T6                       ok                 19.9    346.1     13.5     1.00     13.4         5/0ms
build of generated code                      ok                 50.4    517.0     59.9
conformance --profile quick                  ok                  5.3    376.3      6.5
determinism check (extract, lean twice, cmp) cancelled             -        -        -
diff --profile quick, fixtures + generated   ok                 54.2    466.3     86.7
evidence --all                               cancelled             -        -        -
coverage rule (achates coverage)             ok                  1.4    594.2      1.4
licenses of the public fixtures (achates licenses check) ok                  0.3    594.2      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     83.0  took   2.5  cpu   2.1  factor 1.05
  at    105.5  took   2.3  cpu   2.2  factor 1.10
  at    127.8  took   3.1  cpu   2.2  factor 1.13
  at    150.9  took   3.6  cpu   2.1  factor 1.07
  at    174.5  took   3.7  cpu   2.1  factor 1.05
  at    198.2  took   3.1  cpu   2.0  factor 1.03
  at    221.3  took   2.7  cpu   2.0  factor 1.02
  at    244.0  took   2.1  cpu   2.1  factor 1.05
  at    266.1  took   3.0  cpu   2.0  factor 1.00
  at    289.1  took   1.9  cpu   2.0  factor 1.00
total                                        FAILED            316.6    600.0
```

Cancelled: determinism and gate evidence. Evidence acceptance passed
separately; the cancelled gate outcome is not claimed green. Review
sets without a reported outcome (22):

M1-T1a, M1-T1d, M1-T3, M1-T4b, M1-T6, M2-T1a, M2-T1d, M2-T1e, M2-T2a, M2-T2b, M2-T3a, M3-R2, M3-T16b, M3-T1a, M3-T2, M3-T3a, M3-T4a, M4-T16d, M4-T1d, M4-T4a, M4-T4b, M4-T8e.

No cancelled or unreported step is run alone: that follow-up applies
only to a gate that fails solely over budget. **Affected deep is not
started**, including module deep tests, deep conformance and deep
differential. The 9,999-program scale generator is the person's
M4-genrun1/M4-genrun2 task, not run here; the saved ignored scale
exclusion wrapper is never invoked.

## Restoration and continuation

Saved activation STATUS and audited outputs, deleted only the exact
3,336 additions, and restored every provisional Done/waiting edit.
All 7,936 existing expected files retain their hashes, expected diff
and status are empty. M4-T2a stays under Tasks in progress; A16 is
filed under Findings with its reviewer owner. No activation change
is committed and no round-2 activation request is claimed ready.

After the reviewer closes A16 under the fixed rules, continue step 5
from its main check. Done lines, activation commit, affected deep and
the round-2 review remain. This session commits only STATUS, this
note, the exact finding JSON and the review prerequisite handoff.
Never push.

Restored acceptance and final commit checks are recorded below.

## Restored acceptance and final checks

| Command | Result | Wall seconds |
|---|---|---:|
| bin/achates fixtures golden | 992 IR/manifests, 4,960 Lean modules equal | 3.31 |
| bin/achates evidence --all | 992 results equal; 7,665 methods pass, zero pending/fail | 5.347 |
| bin/achates fixtures lint | 965 valid, zero errors; original 1,425 waiting parts restored | 0.809 |

Final foreground `make t0` passes **5.7/60 s** (5.783 command wall),
all steps ok. The findings commit uses the normal hooks; no bypass.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2     57.8      0.3
achates fixtures lint                        ok                  0.6     57.6      0.9
achates fixtures build (--affected)          ok                  0.6     56.9      0.9
achates fixtures list                        ok                  0.7     56.2      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.6     55.4      0.9
lake build AchatesExec                       ok                  0.1     58.8      0.0
achates diff --affected --profile smoke      ok                  0.3     54.7      0.5
total                                        ok                  5.7     60.0

```

`make check-roles` passes (4.626 s); staged diff has no whitespace errors.
