# M5-T1d affected deep: step 5, second part

2026-10-10 UTC, builder-trusted. Starting head `c3453d2b`; main `7880c1b4` (M5-deeprow-f1) merged at `45330580`. The separate STATUS cleanup/claim is `83c8ccbc`, the launch head. The activation (`ad079ce1`) and acceptance/counted gate record (`c3453d2b`, [activation note](m5-t1d-activation.md)) remain valid and were not rerun as standalone tiers. No product, fixture, golden, promise, input count, resource setting, budget or limit changed in this session.

## Outcome and owner

**FAILED, make exit 2, 5,680.5 s tier wall / 5,681.770 s command wall.** Every preceding required step passed. The only red row is `mutation analysis`: 1,810.7 s wall / 1,876.8 s process CPU. Its unmutated conformance control ended at RunCatalog's existing **1,800-second process limit**:

```text
timeout after 1800 s: bin/achates conformance --root /tmp/achates-mutants-2215021666563560035/control --cases <this worktree>/conformance/cases --cache /tmp/achates-mutants-2215021666563560035/cache --ops all --profile deep --jobs 1 --mutation-rows
the unmutated copy fails the conformance suite: it proves nothing, stopping
RunCatalog: unmutated control failed: conformance
```

This is a failed control, not a tier CPU-budget overrun. Deep has no tier budget or wall limit. The full tier total is C = judged CPU = **11,023.7 s**, factor **1.00**, Q **4/1**. At the original recording commit `ead80a23`, acceptance was incomplete, M5-T1d stayed in progress and round 1 remained rejected. The record-only acceptance below supersedes that task disposition under decision M5-mutdeep, item 2; the raw failed result stays unchanged. No tier, control, catalog or method was retried; no repair is attempted after this red step.

**Owner: triage**, classification of the control's timeout and resource/performance evidence; **builder, M5-T5 (`mutation/RunCatalog.java`, the mutation runner's unmutated deep conformance control)** after classification. Its `conformance` helper sets 1,800 seconds and `control` requests `--ops all --profile deep --jobs 1 --mutation-rows`. `execute` runs controls before creating mutant futures. All **151 entries were uncached**, and **none was judged**: the first control failed before `control:` or any mutant verdict. No mutation Markdown/JSON report was produced. This run establishes no mutation catch/survival result and no trusted-code mismatch.

The control was observed making progress: its Java process had 1,663 s elapsed / 21m27s CPU at 11:37:48 UTC, shortly before the process limit. A read-only snapshot then preserved **46 stored PASS operation results**, including all six `jdk_arraycopy` variants (B, C, I, J, S, Z); every stored result's mismatch/error/timeout counts are zero. This is partial control evidence only: its full 125-operation selection did not finish and has no completed table. The snapshot is in `build/m5-t1d-affected-deep-20261010/mutation-control-conformance-snapshot.json`. RunCatalog removes its scratch on exit, so the snapshot is retained separately.

## Merge and mandatory preparation

`git merge --no-commit main` merged cleanly. Before the merge commit, the foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed. The STATUS comparison showed three historical gate/acceptance lines that `5275f990` had previously removed, returned by the union merge; those were removed in the separate cleanup commit, alongside this session's claim. Other tasks' live records and waiting lines were retained.

| Check | Result | Wall s | Judged CPU s / share |
|---|---|---:|---|
| Merge standalone T0 | PASS | 62.9 | 126.0 / 240 |
| Merge hook T0 | PASS | 52.8 | 108.1 / 240 |
| Cleanup standalone T0 | PASS | 12.2 | 11.3 / 240 |
| Cleanup hook T0 | PASS | 11.2 | 11.1 / 240 |

## One foreground command

```bash
set -o pipefail
TIMEFORMAT='command_wall_seconds=%3R'
{ time AFFECTED=1 \
  ACHATES_CLI="$PWD/build/m5-t1d-affected-deep-20261010/task-cli" \
  make deep; } 2>&1 | tee build/m5-t1d-affected-deep-20261010/deep.log
```

One command was launched in a single tool call and its same executor session was awaited through natural exit. No detached command, separate wait shell, manual termination, second deep invocation or other long run was started. Read-only monitoring and the XML audit did not invoke a test, control or catalog again.

Affected base: `main`, fixed at `7880c1b4` throughout. Inventory: **six modules, 62 differential units (15 generated), 2,726 selected differential methods**, and **zero of 125 conformance operations**. `review/M3-T4b`'s `sizeFromElem` is outside this affected differential inventory; this run does not claim a fresh deep result for that method or use decision M5-deeprow's known-row exception. Its `elem(p)` bound is present from the main merge.

The sole task-specific exclusion is the exact 9,999-program scale invocation documented in [m4-t2a-step5-fifth.md](m4-t2a-step5-fifth.md) and used in M5-T1c's runs. The ignored ACHATES_CLI wrapper matches only `diff --method all --profile quick --no-fixtures --generated 9999 --gen-seed <nonnegative seed> --gen-chunk 25`; every other invocation delegates to this worktree's `bin/achates`. It prints **NOT RUN** and returns 0 to allow subsequent required steps. The raw scale row consequently says `ok`; its correct recorded verdict is **NOT RUN, authorized exclusion**, never a generator pass. The exclusion fired exactly once, seed 20261010. Wrapper SHA-256: `d0cad67abc0db46626885b15fce7d209f57ec614381a92c3d376c2f0b7846201`.

Resources stayed at **four CPUs** (`cpu.max = 400000 100000`), CPU weight **532**, and **10 GiB** (`memory.max = 10737418240`). Launch load: 8.15 11.70 16.33 8/1566 86885. Sampled 1-minute load range: 6.08 to 29.36. Final sample: 2026-10-10T11:40:40.617009+00:00 7.47 10.28 12.19 2/1397 588267. The operator reserved the host against another long run or merge gate. Timestamped observations and launch metadata are saved with the run; no resource was increased.

## Completed checks

- The whole gate portion passed: all **75 review rows** (16 memoized), no over-cap set, no cancellation, full Gradle and Lean builds, JDK closure, roles, promise, goldens, generated-code build, determinism, coverage, licenses and quick near-miss.
- Quick differential: **11,662/11,662 methods, 2,397,496 rows**, zero failures/mismatches/errors. Evidence: **11,204/11,204**, all 1,774 stored results equal; every IR/manifest and all 8,870 Lean golden modules equal.
- Module deep: **83/83 results**, 19 fresh XML files, zero failures/errors/skips/missing results (audit below).
- Affected deep conformance: correctly empty, 0/125 selected operations; full quick conformance passed in the gate portion. This is separate from the later mutation control's failed full deep selection.
- Affected deep differential: **2,726/2,726 methods in 62 units, 11,956,216 rows**, zero failures, mismatches, timeouts, unmodeled methods or errors; zero memoized results.
- Fresh near-miss: seed **1791630525**, 50 programs under javac, ECJ and kotlinc, **150 exact-code rejections, 5,280 accepted controls/support methods**, zero failures, zero memoized compiler variants.

| Deep step | Correct verdict | Wall s | Process CPU s |
|---|---|---:|---:|
| Affected module deepTest | PASS, judged by XML | 2072.4 | 3.9 in the raw row; workers also included in tier accounting |
| Affected deep conformance | PASS, empty selection | 1.4 | 1.1 |
| Affected deep differential | PASS | 953.8 | 2369.5 |
| 9,999-program scale generator | NOT RUN, authorized exclusion | 0.0 | 0.0 |
| Fresh 50-program near-miss | PASS | 68.6 | 159.7 |
| Mutation analysis | **red: the mutation step's control limit (decision M5-mutdeep)**; raw FAILED (2), no mutation result | 1810.7 | 1876.8 |

## Every module's JUnit XML

The deep source/tag inventory was captured before launch; there were **zero existing selected deep XML reports**. The unchanged sources define the expected 83 results, including both compiler invocations of three parameterized methods and a dynamic factory's 35 fixture cases plus its budget assertion. Every test class, ordinary method, parameterized display name/value and dynamic case name matches its XML; the IR module has no deep-tagged selection. Every root count matches the testcase count. The audit also rejects failure/error/skipped elements and hidden `TestExecutionResult [status = FAILED` output, and checks report timestamps and source hashes. It passed after the module phase and again after the tier exited.

Parameterized XML names are `[1] javac` and `[2] ecj`; the emitter's injected Path parameter is included in its ordinary method name. Initial scratch-audit name assumptions were corrected to these exact source/runner identities. No selected test or comparison was dropped, and no product test failed or was retried.

| Module | XML files | Tests | Failures | Errors | Skips | Suite s | Verdict |
|---|---:|---:|---:|---:|---:|---:|---|
| `:frontend:cli` | 3 | 7 | 0 | 0 | 0 | 1082.985 | PASS |
| `:frontend:emit` | 5 | 8 | 0 | 0 | 0 | 1046.199 | PASS |
| `:frontend:ir` | 0 | 0 | 0 | 0 | 0 | 0.0 | EMPTY DEEP SELECTION |
| `:frontend:lift` | 2 | 4 | 0 | 0 | 0 | 249.611 | PASS |
| `:frontend:own` | 1 | 3 | 0 | 0 | 0 | 13.155 | PASS |
| `:frontend:structure` | 8 | 61 | 0 | 0 | 0 | 2048.789 | PASS |

These times are summed XML suite times, not the Gradle step wall time. The copies, hashes, source inventory, exact selection and audit JSON are retained in `build/m5-t1d-affected-deep-20261010/`.

## Exact raw table and probe readings

The scale row is corrected above. All other verdicts are retained as emitted.

```text
tier deep: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
install the achates command                  ok                  0.3     none      0.6
achates fixtures lint                        ok                  0.9     none      1.8
achates fixtures build                       ok                  5.7     none      7.8
achates fixtures list                        ok                  2.4     none      3.0
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                  6.8     none      6.2
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
gradle build                                 ok                118.9     none      1.4
golden IR and Lean of the fixtures           ok                  5.4     none      9.4
JDK model closure (35 roots)                 ok                  2.0     none      1.3
make check-roles                             ok                 13.1     none      7.0
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 53.9     none     32.4     1.00     32.4         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 31.8     none     29.1     1.00     29.1         0/0ms
review fixtures: M1-T2                       ok                 20.8     none     18.8     1.00     18.8         0/0ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 74.4     none     39.5     1.00     39.5         0/0ms
review fixtures: M2-S1                       ok                 13.0     none     18.4     none     18.4         0/0ms
review fixtures: M2-T1a                      ok                 38.4     none     31.3     1.00     31.3         0/0ms
review fixtures: M2-T1c                      ok                 11.5     none     13.1     1.00     13.1         0/0ms
review fixtures: M2-T1d                      ok                 32.7     none     31.8     1.00     31.8         0/0ms
review fixtures: M2-T1e                      ok                 24.0     none     26.4     1.00     26.4         0/0ms
review fixtures: M2-T2a                      ok                 30.0     none     22.5     1.00     22.5         0/0ms
review fixtures: M2-T2b                      ok                 56.8     none     32.5     1.00     32.5         0/0ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 66.9     none     46.4     1.00     46.4         0/0ms
review fixtures: M2-T6a                      ok                 41.0     none     28.8     1.00     28.8         0/0ms
review fixtures: M3-D2spike                  ok                 49.3     none     40.3     1.00     40.3         0/0ms
review fixtures: M3-R2                       ok                158.2     none     50.3     1.00     50.3         0/0ms
review fixtures: M3-S1                       ok                 25.9     none     20.0     1.00     20.0         0/0ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 95.6     none     31.0     1.00     31.0         0/0ms
review fixtures: M3-T13a                     ok                 51.5     none     24.9     1.00     24.9         0/0ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.3     none      0.1     1.00      0.1         0/0ms
review fixtures: M3-T1a                      ok                 31.1     none     34.2     1.00     34.2         0/0ms
review fixtures: M3-T1c                      ok                 21.3     none     26.0     1.00     26.0         0/0ms
review fixtures: M3-T3a                      ok                 29.6     none     22.3     1.00     22.3         0/0ms
review fixtures: M3-T3b                      ok                 35.1     none     37.9     1.00     37.9         0/0ms
review fixtures: M3-T3c                      ok                 50.5     none     34.2     1.00     34.2         0/0ms
review fixtures: M3-T4a                      ok                162.4     none     53.5     1.00     53.5         0/0ms
review fixtures: M3-T6                       ok                 28.1     none     24.7     1.00     24.7         0/0ms
review fixtures: M4-F2                       ok                  8.9     none      6.6     none      6.6         0/0ms
review fixtures: M4-F4                       ok                 18.2     none     12.0     1.00     12.0         0/0ms
review fixtures: M4                          ok                  9.6     none      7.8     1.00      7.8         0/0ms
review fixtures: M4-T15a                     ok (memoized)       0.0        -        -
review fixtures: M4-T15b                     ok                  8.5     none      7.0     none      7.0         0/0ms
review fixtures: M4-T16b                     ok                  9.7     none      6.0     none      6.0         0/0ms
review fixtures: M4-T16c                     ok                 20.8     none     15.6     1.00     15.6         0/0ms
review fixtures: M4-T16d                     ok                 34.2     none     25.1     1.00     25.1         0/0ms
review fixtures: M4-T1a                      ok                  5.9     none      4.0     1.00      4.0         0/0ms
review fixtures: M4-T1c                      ok                  7.8     none      6.0     none      6.0         0/0ms
review fixtures: M4-T1d                      ok                 26.9     none     20.6     1.00     20.6         0/0ms
review fixtures: M4-T1e                      ok                 13.3     none      9.6     1.00      9.6         0/0ms
review fixtures: M4-T2a                      ok                 24.8     none     16.9     1.00     16.9         0/0ms
review fixtures: M4-T2b                      ok                 74.0     none     35.9     1.00     35.9         0/0ms
review fixtures: M4-T3a                      ok                 34.6     none     24.8     1.00     24.8         0/0ms
review fixtures: M4-T3b                      ok                 11.7     none      9.4     1.00      9.4         0/0ms
review fixtures: M4-T4a                      ok                 45.8     none     35.7     1.00     35.7         0/0ms
review fixtures: M4-T4b                      ok                 76.5     none     40.6     1.00     40.6         0/0ms
review fixtures: M4-T6                       ok                 17.5     none     13.5     1.00     13.5         0/0ms
review fixtures: M4-T8e                      ok                 53.4     none     30.3     1.00     30.3         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-deeprow-f1               ok                 25.0     none     16.8     1.00     16.8         0/0ms
review fixtures: M5-diffmemo                 ok                 18.0     none     14.7     1.00     14.7         0/0ms
review fixtures: M5-F3a                      ok                 32.3     none     22.3     1.00     22.3         0/0ms
review fixtures: M5-F4                       ok                 19.3     none     13.2     1.00     13.2         0/0ms
review fixtures: M5-t0warm                   ok                 11.5     none      4.3     1.00      4.3         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 24.1     none     17.2     1.00     17.2         0/0ms
review fixtures: M5-T1b                      ok                 10.0     none      7.0     1.00      7.0         0/0ms
review fixtures: M5-T1c                      ok                 37.7     none     25.3     1.00     25.3         0/0ms
review fixtures: M5-T1d-d3                   ok                 18.1     none     14.9     1.00     14.9         0/0ms
review fixtures: M5-T1d                      ok                 15.9     none     11.0     1.00     11.0         0/0ms
review fixtures: M5-T1-f2                    ok                 20.0     none     12.5     1.00     12.5         0/0ms
review fixtures: M5-T2a                      ok                 53.8     none     34.1     1.00     34.1         0/0ms
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  8.8     none      6.3     none      6.3         0/0ms
review fixtures: M5-T7b                      ok                  0.2     none      0.0     1.00      0.0         0/0ms
build of generated code                      ok                136.4     none    139.9
conformance --profile quick                  ok                  5.8     none      9.5
determinism check (extract, lean twice, cmp) ok                197.4     none    246.0
near-miss quick (11 programs, all compilers) ok                  2.4     none      2.8
diff --profile quick, fixtures + generated   ok                124.4     none    170.3
evidence --all                               ok                 71.8     none    119.6
coverage rule (achates coverage)             ok                  5.9     none      5.0
licenses of the public fixtures (achates licenses check) ok                  8.0     none      5.6
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
gradle deepTest (affected since main)        ok               2072.4     none      3.9
conformance --profile deep --affected        ok                  1.4     none      1.1
diff --profile deep --affected               ok                953.8     none   2369.5
generator at scale (9999 programs, fresh seed) ok                  0.0     none      0.0
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
near-miss suite (50 programs, fresh seed)    ok                 68.6     none    159.7
mutation analysis                            FAILED (2)       1810.7     none   1876.8
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
gradle daemons                               accounting            -        -      5.5
the gate's own shell                         accounting            -        -   4568.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    101.5  took   5.4  cpu   1.9  factor 1.02
  at    127.0  took   4.1  cpu   1.9  factor 1.00
  at    151.3  took   4.3  cpu   1.8  factor 1.00
  at    175.6  took   3.7  cpu   1.8  factor 1.00
  at    199.4  took   9.4  cpu   1.9  factor 1.04
  at    228.9  took  11.0  cpu   1.9  factor 1.01
  at    260.1  took   8.7  cpu   1.8  factor 1.00
  at    288.8  took   3.3  cpu   1.9  factor 1.02
  at    312.2  took   4.1  cpu   1.8  factor 1.00
  at    336.4  took   3.3  cpu   1.8  factor 1.00
  at    359.8  took   2.5  cpu   1.8  factor 1.00
  at    382.4  took   4.9  cpu   1.8  factor 1.00
  at    407.3  took   3.3  cpu   1.8  factor 1.00
  at    430.7  took   3.0  cpu   1.8  factor 1.00
  at    453.8  took   2.8  cpu   1.8  factor 1.00
  at    476.6  took   2.8  cpu   1.8  factor 1.00
  at    499.5  took   3.9  cpu   1.7  factor 1.00
  at    523.4  took   2.6  cpu   1.7  factor 1.00
  at    546.1  took   5.9  cpu   1.8  factor 1.00
  at    572.0  took   2.8  cpu   1.8  factor 1.00
  at    594.8  took   3.1  cpu   1.8  factor 1.00
  at    618.0  took   2.8  cpu   1.8  factor 1.00
  at    640.9  took   4.0  cpu   1.8  factor 1.00
  at    664.9  took   2.6  cpu   1.8  factor 1.00
  at    687.6  took   2.6  cpu   1.8  factor 1.00
  at    710.3  took   3.4  cpu   1.8  factor 1.00
  at    733.8  took   2.8  cpu   1.8  factor 1.00
  at    756.6  took   2.1  cpu   1.7  factor 1.00
total FAILED wall=5680.5 budget=0 limit=0.0 C=11023.7 f=1.00 judged=11023.7 Q=4/1 S=0.0
```

The full log SHA-256 is `17087974941b76edf50af50778c92a2ca93f97a42b48c88a60d5d60c0a634e58`. Output is in the allowed notes path because `docs/runs/**` is outside builder-trusted's allowlist; triage should transfer this table and timings to `docs/runs/M5.md`.

## Recording check

Before committing the original result at `ead80a23`, `make t0` passed: 13.8 s wall, C/f 12.2/240 CPU s, Q=4, f=1.00, limit 180 s. Its log is `build/m5-t1d-affected-deep-20261010/record-t0.log`. That commit changed only STATUS and this note after the deep launch; it left the mutation failure unresolved and wrote no round-2 request.

## Record-only acceptance under decision M5-mutdeep, item 2

2026-10-10 UTC, builder-trusted. Read `git show M5-mutdeep:docs/decisions.md`, item 2, at branch head `f54e0ed4`, and its evidence in `docs/notes/m5-mutdeep.md`, sections 4 and 5. The operator explicitly directs this record-only completion: the affected deep recorded at `ead80a23` is M5-T1d's acceptance. No acceptance, deep, control, catalog, review set or gate is rerun. Activation `ad079ce1` and its counted gate record `c3453d2b` stand.

All four conditions of item 2 are checked and met:

- **(a) The step ended in a control before any mutant ran.** The original log's lines 7834–7837 show `timeout after 1800 s` for the unmutated `conformance --ops all --profile deep --jobs 1 --mutation-rows` command and `RunCatalog: unmutated control failed: conformance`. The control exited 124; the mutation step exited 2 after 1,810.7 s. All 151 entries were uncached, no mutant verdict appeared and no Markdown/JSON mutation report was produced. The 46 stored PASS operations are partial control evidence only.
- **(b) The control's suite is green on the branch's tree.** This tier's `conformance --profile deep --affected` passed at the same deep profile with 0 of 125 operations selected. The read-only `git diff --name-only main...M5-T1d -- lean/ conformance/ frontend/conformance frontend/verify versions.toml gradle/` is empty against main `7880c1b4`, so the unselected operations' key inputs are unchanged. Decision M5-mutdeep, item 2(b), records the full deep conformance on this runtime passing 125/125 with zero timeouts in the shared rerun on `087f380e`; its evidence reads all 125 results under their keys at `7880c1b4`, all PASS, 12,896,947 rows. `lean/`, `conformance/` and `frontend/conformance` have not changed since that run. The decision's note, section 5, confirms the empty dependency diff on head `ead80a23`.
- **(c) Every other required deep step is green, including XML-audited tests and near-miss.** Every gate step and all 75 review rows pass. All 83 selected module tests pass in 19 fresh XML files, with zero failures, errors, skips or missing results, as the per-module audit above records. Affected deep differential passes 2,726/2,726 methods and 11,956,216 rows with zero failures, mismatches, timeouts or errors. The fresh 50-program near-miss passes under all three compilers at seed 1791630525: 150 exact-code rejections, 5,280 accepted controls/support methods, zero failures or memoized compiler variants. The 9,999-program scale generator stays NOT RUN, outside a task's steps under decision M4-decide, item 3.
- **(d) The row stays red and establishes no mutation result.** Its recorded name is **red: the mutation step's control limit (decision M5-mutdeep)**, never PASS. The raw deep total remains **FAILED, make exit 2, 5,680.5 s** and the raw table above is retained. No mutant was judged; no catch, survival, kill rate or other mutation result is claimed.

M5-T1d is Done under that item and round 2 is requested in [the review record](../reviews/M5-T1d.md). Round 1's F1 remains in its historical record for the reviewer to confirm against repair `d57c5991`. The separate activation gate counts under the existing budget-only rule: every step and all 74 review rows ok, no set over cap, no cancellation or wall-limit stop, W 1,569.3/1,800 s, C/f 2,435.5/2,400 CPU s, Q=4, f=1.00. It is not rerun. The operator's round 2 and merge gate follow; the merge gate must be green. The mutation runner's repair belongs to the follow-ups in decision M5-mutdeep and does not hold this trusted task open.
