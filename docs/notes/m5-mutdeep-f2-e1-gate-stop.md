# M5-mutdeep-f2: Э1 passes; the single gate stops at M3-T6

Builder, 2026-10-16, continuing `7d8d23dd`. Not Done. Acceptance step 5
is red; steps 6 and 7 remain unrun. No gate or review-set retry.

Э1 is committed alone at `aa22a1cd`. Its only change replaces
`scripts/other.sh` with `scripts/fetch-sv-benchmarks.sh` on
MutationGateListingTest.java:69, exactly the twenty-sixth note's word.
The assertion and every other source line remain unchanged. Component
foreground T0 passes (W142.9, C229.9, judged229.2, Q4, share240); the
ordinary hook's T0 passes (W5.3, C6.3). No hashed byte, fixture, scanner,
catalog, guard or product command changes.

The twenty-sixth note leaves standing the self-test, step 1b's complete
T/S series, traced K(a) to K(c), full first K(d) with no N47 rerun, and
runtime acceptance on `02c717da`; the other four step-4 lines and exact
lift jobs comparison on `b633dea5` stand too. Their records are named in
`m5-mutdeep-f2-pass-seed-stop.md` and `m5-mutdeep-f2-shch-gate-stop.md`.
The earlier stopped attempts and red gate remain records, never resumed.

## Forced I6 on Э1's commit

```text
./gradlew :frontend:cli:installDist --console=plain
./gradlew :frontend:cli:gateTest --rerun :frontend:cli:test --rerun --console=plain
```

Exit 0: 491 fast tests in 69 suites and 17 gate-tagged tests in eight
suites, zero failures, errors or skips. The built GradleReading accepts
both XML sets. No code-cache fill message is in the Gradle log. This is
the forced measurement, not a claim about a binding or a new T/S series.
The outer install-and-measurement envelope is W268.283313/C263.668809.

## Gate result and the stopping point

With no other task process running, the successful G1 guard directly
precedes the single foreground gate:

```text
./gradlew -q :frontend:cli:installDist && touch frontend/cli/build/install/achates/.built
make gate
```

The container has four cores (`cpu.max=400000 100000`, cpuset `0,2,4,6`)
and 24 GiB memory; the store remains `/cache/achates`. Start load is
1.53/1.48/1.96; the start probe's factor is 1.00. The gate's own table
reports **FAILED**, W297.1/C663.5/f1.00/Q4/share2400. It is within its
CPU share and wall limit. No step exceeds a cap and no fill message is
in the retained gate log. The outer make exits 2; the review exits 1.

M3-T13a now passes. The sole failed step is `review fixtures: M3-T6`:

```text
FAIL achates evidence on the probes: exit 2 (wanted 1: the probes contradict the manifest on purpose)
ok   every expected attribution and verdict line, 100 lines under javac and ECJ (evidence: 100 method(s) judged, 34 pass, 0 pending, 66 fail, milestone M3, 2 differential result(s) read)
M3-T6 review: 1 failed (the gate part)
```

All that review's other checks pass, including its second witness-memo
run and result rules. The gate cancels `make check-roles` and M3-T3c;
its determinism, quick differential and whole-tree evidence steps pass.
No source was changed after Э1. No Ψ4 work or main merge was done.

## Source inspection, without another run

The reviewer owns `tests/fixtures/review/M3-T6/run.sh`. Its `evidence`
helper keeps the real CLI exit and its probe check requires exactly 1.
Its scratch root contains versions.toml, lean/lean-toolchain, an M3
STATUS.md and copied probes; it does not copy the runtime or Lake files.
Instance.java selects `diff+monitor`, and its two compiler results are
the differential results counted in the printed summary.

EvidenceCommand.java:262, introduced by `49ede9dc`, chooses exit 2 when
`made.preparationFailures.hasL2(diff.values())`; main's corresponding
post-summary return only chooses 0 or 1. DiffUnits records each
LeanBuild.Failure by the identity of its message and `hasL2` tests those
recorded results. This explains how matching attribution lines can
coexist with a changed exit. It does not identify the individual Lean
diagnostic in this run: the review removes its private probe streams in
its EXIT trap and prints no such diagnostic in the gate log. No probe,
CLI, review set or gate was rerun to recover removed evidence.

The needed disposition is under Needs a human: reconcile this listed
review's intentional failing probes and required exit with the branch's
L2 exit rule, and specify what acceptance must run next. No rule,
comparison, expectation, fixture or command is changed to clear it.
The twenty-sixth note does not name a repair for this case. The route
comparison, review request and Done line are therefore pending.

## Retained evidence

`m5-mutdeep-f2-domain-data/e1-acceptance-gate-stop/` holds Э1's exact
commit, component/hook T0, forced I6 driver/log/XML/reading, G1 and the
whole gate log/table, M3-T6's complete printed section, heads, clocks,
cgroup counters, load and shape, source digests and an empty component
diff. `fill-messages.tsv` is empty. `SHA256SUMS` covers retained bytes.
The complete printed gate table and timings are in `docs/runs/M5.md`.

The foreground stop-record T0 passes: W5.5/C6.4/f1.00/Q4/share240. Its
raw table is retained. It is the stop commit's check, not acceptance
step 6 or a route comparison. The ordinary commit hook follows. No push.
