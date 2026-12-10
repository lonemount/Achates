# M5-mutdeep-f2: Щ1 passes; the single gate stops at M3-T13a

Builder, 2026-10-16, on `b633dea5`, continuing `46020a87`.
Not Done. No implementation review request. No gate or review-set retry.

## Implementation and what stands

Щ1 is committed at `b633dea5`: `mutation/KPass.java` alone beside records,
under the twenty-fifth note's conditions (i) to (iv). The preparation uses
Ш1's domain/environment by substitution, its own `prepared/fixtures` and
empty `prepared/store`, the frozen CLI and control root, the listing's
unique shared build row plus `--no-cache`. Its files and SHA-256 are
retained as `seed-build.files`. Seeds use those outputs; the pass's own
shared build still starts from empty. No test or case was added or changed.
Implementation details and component T0: `m5-mutdeep-f2-shch.md`.

Under that note, the earlier self-test, complete T/S series, traced K(a)
to K(c), full first K(d) (no N47 rerun) and runtime acceptance on
`02c717da` stand. Their records are named in
`m5-mutdeep-f2-pass-seed-stop.md`; nothing of those runs was resumed.
The stopped second-line attempt `ihTD9PWU` was not resumed either.
No main merge or Ψ4 work.

## Fresh measurements and acceptance on Щ's commit

Forced I6, exactly:

```text
./gradlew :frontend:cli:installDist --console=plain
./gradlew :frontend:cli:gateTest --rerun :frontend:cli:test --rerun --console=plain
```

Pass: 491 fast tests in 69 suites and 17 gate-tagged tests in eight suites,
zero failures/errors/skips; the built GradleReading accepts both XML sets.
The module run is a measurement, not a binding repair. No new standalone
self-test, T/S series or K run.

The remaining four step-4 lines each ran through `mutation/overlay-pass.sh`
in a new scratch beneath `/var/tmp`, on `b633dea5`, with all four JVM option
variables removed. Each had its own new empty verdict memo. Every line
passed on its first run; no `--rerun` was used.

```text
bin/achates mutate --targets structure,own --tier quick --only ir-break-outer,own-off-alias-store-params-borrowed --report /tmp/m2.md
bin/achates mutate --targets lift --tier quick --jobs 2 --only lift-icmp-operands-swapped,lift-iushr-as-ishr --report /tmp/mj2.md
bin/achates mutate --targets lift --tier quick --jobs 1 --only lift-icmp-operands-swapped,lift-iushr-as-ishr --report /tmp/mj1.md
bin/achates mutate --targets runtime,structure,lift --tier deep --only rt-ishl-mask6,ir-swap-arms,lift-icmp-operands-swapped --report /tmp/md.md
```

Each seeded quick pass prepares 1,884 parts / 3,591 files, zero build
errors, its private store walked empty. Its seed passes 14,157 methods in
1,323 units, 678,126 rows, zero mismatches/timeouts/crashes. Each pass
then shows all 14,157 quick and 14,157 smoke differential results read,
and all 10,392 evidence results read (12,239 units, 1,869 judged without a
result). Each upper is empty. Both selected mutants are caught in each
quick invocation.

The two lift reports were compared by the built `MutationAcceptance`,
using each run's retained `mutation.json`: **two verdicts and every
attempt line equal**, exit 0. No timing or memo mark is used by that
comparison.

The deep pass has no seed: no `seed-build` or `prepared` directory. All
125 conformance, 14,157 differential and 10,392 evidence results are shown
read; its upper is empty. All three mutants are caught: `rt-ishl-mask6`
by deep conformance, `ir-swap-arms` and `lift-icmp-operands-swapped` by the
deep differential. Each pass/mutation snapshot pair matches exactly.

The fresh records are:

| line | record under `m5-mutdeep-f2-domain-data/` | snapshot |
|---|---|---|
| structure/own | `pass-m5-f2-shch-pass-quick-structure-own.HJa9MZIs/` | `184a0b42b193fdcc3a39fcf40b66d534bbff6716e2e93a041cfc4f6bf2c534f2` |
| lift/jobs 2 | `pass-m5-f2-shch-pass-quick-lift-jobs2.vKbjk3nR/` | `e4adafae90c99682bb1f15cecd9e73494111ada4e421c08678340e0ba33d407b` |
| lift/jobs 1 | `pass-m5-f2-shch-pass-quick-lift-jobs1.bj91lIgy/` | `97cc7b4fe4ca74c30ae066bed806e50e6dc7071fb1f8a4a183dff41c3b553569` |
| deep | `pass-m5-f2-shch-pass-deep.BcFC2Tpj/` | `f872681a3ea7e93b5cdefdea06299d119cb86995e3f5d20d7381d6bf234d941a` |

## The actual gate failure

With no other task process running, G1's guard succeeds, directly followed
by the single foreground `make gate`:

```text
./gradlew -q :frontend:cli:installDist && touch frontend/cli/build/install/achates/.built
make gate
```

Container: four cores (`cpu.max` = `400000 100000`, cpuset `0,2,4,6`),
24 GiB memory limit, unchanged store `/cache/achates`. Start load
2.62/5.10/6.22 follows the ended acceptance; only the idle Gradle daemon
and session remain. No timed work beside the gate. Its start probe is
quiet (f1.00). The inner gate table reports W231.6 s, C738.8 s, f1.00,
share 2400 s, within budget and limit. The gate is red at the actual
assertion, not at a budget, cap, wall-clock limit or JVM code cache.
The outer `make` exits 2; the review set exits 1.

```text
review fixtures: M3-T13a  FAILED (1)
FAIL scripts/other.sh is named by a build file and does not exist
FAIL memo: a file the build reads is in no key of a memoized Gradle step
M3-T13a review: 1 failure(s)
```

The source of that literal is
`frontend/cli/src/test/java/achates/cli/MutationGateListingTest.java:69`,
introduced at `fd6d132d`. It deliberately asks the family classifier to
reject an unrecognized script, and requires `line in no family`. No build
runs that path. The unchanged reviewer fixture's
`tests/fixtures/review/M3-T13a/tools/memo-inputs.sh` greps every Java/Kotlin
source under frontend/generator/mutation/build-logic for script-shaped
strings, filtering only lines beginning with comments. It includes the
inline negative-case string and requires the named file to exist. The
same text pattern is `scripts/gate.sh:named_scripts`.

No file is added to satisfy the scanner. No assertion, plant, expected
row, guard, comparison or scanner is changed. A test/case change violates
Щ's condition (iv); the reviewer fixture is outside the builder's paths;
the gate is explicitly out of scope. The need for a permitted repair and
acceptance disposition is under Needs a human and Failures under triage.
This is not a missing argument or wiring defect in the external driver.

The gate cancels determinism and evidence after that failure. It finishes
all its remaining active processes and prints its complete table. No gate
or review-set retry. Step 6's acceptance T0/route comparison and step 7's
implementation review request remain unrun. Existing step-0 review text
is unchanged. No Done line, main merge or push.

## Retention

`m5-mutdeep-f2-domain-data/shch-acceptance-gate-stop/` retains the external
drivers, exact word lists, heads, times, container CPU counters, I6 XML
and reading, lift comparison, G1 output and full gate log/table, case
origin and source digests. `timings.tsv` is the external command envelope;
the gate's own table alone judges its tier (it excludes G1). Complete
timings and the printed gate table are in `docs/runs/M5.md`.

Large pass streams are encoded as `.gz`. For each record,
`retained-large.original.sha256` names their decoded bytes;
`retained-large.verified` records verification before the original copy
was removed. `retain-large.sh` is the custody operation, not a case or a
run of the tool. No trace, plant or fixture was changed or committed.
The stop-record T0 and ordinary commit hook follow; they do not claim
acceptance step 6.

The custody scan finds zero code-cache fill messages in the retained
streams (including decoded large streams), I6 log and gate log;
`fill-messages.tsv` is empty. The component diff after `b633dea5` is
empty. Every encoded payload manifest verifies. Stop-record foreground
T0 passes, exit 0: W5.3, C/f6.4, f1.00, Q4/1, share240.0; its complete
raw log/table are retained. This is the stop commit's check, not the
unrun route comparison. The ordinary commit hook follows.
