# M5-mutdeep-f2: the twenty-fifth note's sweep (C3's seed and the pass's rows)

Architect, 2026-10-16, on `294db1d2` (merge base `a8f36156`). The form is in
`plan/M5-tasks.md`, the twenty-fifth note to the fourth amendment (Щ1);
the decision is "M5-mutdeep-f2, step 4, a seed that reads a pass row's
output before the pass runs". This note says what the probe reads and
what it printed.

## The probe

`m5-mutdeep-f2-n25/probe.sh`, from the checkout's root:

```text
env -i PATH=/usr/bin:/bin bash docs/notes/m5-mutdeep-f2-n25/probe.sh > docs/notes/m5-mutdeep-f2-n25/probe.out
```

It compiles `ListRows.java` with the thirteen units the self-test's
structural checks compile (`RunCatalog.java`:1559 to 1560), in a new
scratch beneath `/var/tmp` that it removes at its end. For each of step 4's
lines (the two lift lines are one: `--jobs` reaches no control row) it
makes the calls `KPass.listing` makes (`KPass.java`:42 to 55): the
catalog's selection and `RunCatalog.listedRunCommands`, then the
`control` and `shared` rows. It then applies `KPass.seed`'s rule
(`KPass.java`:61 to 67) over `mutation/gate-suite-lines.tsv`. For each
selected line it prints every place in its words that a pass row writes
with `--out`, with that row. The rule is computed, not typed. It reads the
checkout only, starts no CLI, and names no store. It took seconds, exit 0,
once in its committed form.

## What it printed (`m5-mutdeep-f2-n25/probe.out`)

- The runtime line: one row (quick conformance), no seed.
- The structure and ownership line, and the lift lines: five rows each.
  Row 0 is `<cli> fixtures build --root <root> --out <built>`. Rows 1 to 3
  are `diff:quick` (not seeded: the gate's whole-tree quick differential),
  `diff:smoke` (seeded: no whole-tree gate line runs smoke) and quick
  evidence. Row 4 is the shared dump. The seed reads `<built>`, which
  row 0 writes, and the pass runs row 0 after the seed.
- The deep line: five rows. `diff:deep` is not seeded (the deep route's
  whole-tree differential). No seed.

So three of step 4's five lines have a seed, and each of those seeds reads
the pass's row 0 output before the pass runs. That is the builder's stop
at `294db1d2` (`m5-mutdeep-f2-pass-seed-stop.md`): seed exit 1, 1,884
not-built errors.

## Read, not run

- `KPass.java`:132 (`complete`: `precheck`, `seed`, `pass`), :39 (`built`
  is `<scratch>/shared/fixtures`), :14 to 18 (`words`' places).
- `KSteps.java`:204 to 214 (Ш1's preparation: confined with S2 denied for
  reading and writing, `--no-cache`, its own store walked empty, its files
  listed with SHA-256), the form Щ1 takes by substitution.
- What compiles KPass: `frontend/cli/src/test/java/achates/cli/MutationKDriverTest.java`:18
  and `mutation/overlay-pass.sh`:24. What does not: `mutation/key-check.sh`:20
  to 21 (K (d)) and `RunCatalog.java`:1559 to 1560 (the self-test).
  `mutation/` is the CLI tests' declared input (`frontend/cli/build.gradle.kts`:69).
  A T row holds no content (`CompareTestReads.java`:12).
- `FixturesCommand.java`:42, :150 and :159 (`--root`, `--out`, and
  `--no-cache`: "read and write no memo"). `FixtureBuild.java`:172 to 177
  (each job's own directory replaced).

No K (d), acceptance line or gate ran. Nothing was written to `/cache/achates`.
