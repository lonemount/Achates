# M5-mutdeep-f2: Я1 passes; the single gate stops at M5-F3b-f2

Builder, 2026-10-16, continuing `f28b26c6`. Acceptance step 5 is red.
Not Done; steps 6 and 7 remain unrun. No gate or review-set retry.

## Preconditions and records that stand

Verified that `4f95bbfd` is an ancestor of this head and changes exactly
`tests/fixtures/review/M3-T6/run.sh` and `README.md`. Its follow-up
`f28b26c6` changes STATUS only and records the changed set passing on
`4f95bbfd`: exit 0, 14 ok lines, all 100 attribution lines present.

The twenty-seventh note leaves standing the self-test; Э1's forced I6 on
`aa22a1cd` (491 fast and 17 gate-tagged, no failures/errors/skips/fills);
the complete T/S series, traced K(a) to K(c), and full first K(d) with
no N47 rerun on `02c717da`; and all five step-4 lines (runtime on
`02c717da`, the other four on `b633dea5`, including the exact lift jobs
comparison). Nothing of these was rerun or resumed. Their retained
locations are in `m5-mutdeep-f2-pass-seed-stop.md`,
`m5-mutdeep-f2-shch-gate-stop.md`, and `m5-mutdeep-f2-e1-gate-stop.md`.

## The single guarded gate

On `f28b26c6`, with no other task build or test running, in the foreground:

```text
./gradlew -q :frontend:cli:installDist && touch frontend/cli/build/install/achates/.built
make gate
```

G1 succeeds. The container has four cores (`cpu.max=400000 100000`,
cpuset `0,2,4,6`), 24 GiB memory, and the unchanged session store
`/cache/achates`. Start load: 0.99/1.65/1.72; end load:
10.18/5.18/3.02. The gate's initial factor is 1.00. Its own table says
**FAILED**, W206.7/C549.9/f1.00/Q4/share2400, within budget and limit.
No step is over a cap or limit; no code-cache fill message is in the log.
The outer make exits 2; the failed review set exits 1. The enclosing G1
and make command takes W209.484915 seconds.

M3-T6 now passes: root A's summary has 98 judged/34 pass/64 fail and
zero differential results, root I's has two judged/two fail and two
differential results; all 100 attribution lines match. Its final lines
are `M3-T6 review: 0 failed (the gate part)` and
`M3-T6 review fixtures: all ok`.

The only failed gate row is `review fixtures: M5-F3b-f2` (W7.7/C6.9).
Its first two checks pass, including Cause7, Plant7, and the catalog's
eight one-per-path pairs. Its third check reports:

```text
-- run 1: RunCatalog --check-planting (exit 2)
ok   exit 2 (want 2)
FAIL the entries run are every entry, in catalog order: got []
FAIL each entry's planting path is named before it runs: got []
-- run 2: RunCatalog --check-planting --one-per-path --tier deep (exit 2)
FAIL exit 2 (want 0)
FAIL the entries run are the --one-per-path selection: got []
FAIL each entry's planting path is named before it runs: got []
-- run 3: RunCatalog --check-planting --only rd-ok,rd-no-definition (exit 2)
ok   exit 2 (want 2)
FAIL the entries run are the --one-per-path selection: got []
FAIL each entry's planting path is named before it runs: got []
```

All three runs pass the checks for no scratch, store, report or checkout
change. The seven FAIL lines are real assertions, not expected negative
case output. The gate cancels check-roles, M2-T6a and M3-S1. Its own
determinism, quick conformance/differential, generated build, coverage,
licenses and whole-tree evidence steps pass.

## Source inspection and the evidence limit

No probe or failed command was run again. The set's `run.sh`:86–88
source-launches the branch's RunCatalog from its stand-in root, with
`cpdir` a sibling `launch-XXXXXX` directory, its short JVM flags,
inherited environment plus a fakebin-prefixed PATH and ACHATES_CACHE,
and no source-digest, result-store or toolchains arguments.

RunCatalog.execute calls `checkLaunch()` at :377, before making its
scratch or reaching `checkPlanting`. `validateLaunch` at :853–862
requires the class path to be the working directory's `cp`, exactly the
source launcher's VM arguments, E_L, and the source digest;
`checkLaunch` additionally requires the resolved result store and
toolchains. The set's launch does not meet those requirements. In
particular, its class-path directory is not `<working directory>/cp`.
This source reading predicts an early launch refusal and explains why
no planting rows appear. It is not a recovered diagnostic from this run.

`tools/judge7.py` reads only `planting ` lines from those raw streams,
then reports the empty lists. It does not print other stderr. The set's
EXIT trap removes its temporary directory, including `out-*.txt` and
`err-*.txt`; the actual refusal line is therefore unavailable in the
retained gate output. No specific raw diagnostic is claimed. Main's
corresponding execute path has the older class-path-only launch check,
not this branch's `checkLaunch` call.

The set is reviewer-owned. Reconciling its stand-in launch with MC5's
approved launch, snapshot, environment and domain needs the architect's
form and the reviewer's work; the twenty-seven notes name no repair for
this case. The operator's clarification on defects of our external
setup does not authorize changing this fixture or the launch guard.
Nothing is changed in the runner, review set, comparison or expectation.

## Retention and stopping point

`m5-mutdeep-f2-domain-data/n27-acceptance-gate-stop/` retains the exact
driver, head, Я1 commit check, G1 output, complete gate log and printed
table, both review sections, clocks, cgroup counters, host load and
shape, source digests and an empty component diff. `fill-messages.tsv`
is empty. The complete printed gate table is also in `docs/runs/M5.md`.

The task stops under Needs a human, as the twenty-seventh note requires
when another step stops. No step-6 T0/route comparison, implementation
review request, Done claim, main merge, Ψ4 work or push. A foreground
stop-record T0 and the ordinary commit hook follow; they are commit
checks, not acceptance step 6.

The foreground stop-record T0 passes, exit 0: W5.3/C6.3/f1.00/Q4/share240.
Its Gradle test row is memoized; this is no new module-test measurement.
The whole native log and printed table are retained and the table is in
`docs/runs/M5.md`. The normal hook follows, with no bypass.
