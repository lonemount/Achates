# M6-T4b — static-array local-alias mutation compatibility

2026-10-19, builder, branch `M6-T4b`, starting at `2d8e198e`.
Lane T verified: `nproc` 4, cpuset `0,2,4,6`, `cpu.max` `400000 100000`.
The two requested checks ran sequentially in the foreground. No gate here;
the builder-trusted acceptance gate follows this compatibility step.

## Port and declared defect

Only `mutation/patches/own-statics-array-write-local-alias-missed.patch`
changes: the third hunk's context now reads
`if (!narrow) flow(types.get(x), types.get(y.name()), line);`.
The checked narrowing guard remains in the patched source. All five hunks'
added and removed lines are byte-identical to the old patch (compared
directly with `HEAD`); only that context line changes. No trusted source,
other patch, catalog entry, fixture, pin or assertion changes.

The catalog's defect remains a missed `STATIC_ARRAY_WRITE` for a store
through a local holding a static array, including a row reached through
that local. The plant still records frozen local copies in `staticAliases`,
propagates that marker through row loads, removes the general frozen-write
report and suppresses the element-store report for marked aliases. A direct
static-load operand retains its element-store report.

## Requested checks

`git apply --check mutation/patches/own-statics-array-write-local-alias-missed.patch`
passed.

```text
bin/achates mutate --check-planting --one-per-path --tier quick \
  --targets own --only own-statics-array-write-local-alias-missed \
  --report build/m6-t4b-patch-port/planting.md

planting own-statics-array-write-local-alias-missed (java-patch, own)
planting own-statics-array-write-local-alias-missed not applicable: step=apply/compile/dump status=not applicable: applies, compiles, changed 0 (20.0 s)
```

Exit 0, W37.611 s, user63.140 s, sys9.560 s. The patch plants and
compiles; the lifter-produced documents still give no changed verdict.
This is the existing M6-G4 applicability gap, not an apply or compile
failure and not a mutation kill.

```text
bash tests/fixtures/review/M5-F3b/run.sh .

plant6: 66 variants, 0 failure(s)
probes6: 420 lines, 0 difference(s) from expected/plant.tsv
M5-F3b review set: all ok
```

Exit 0, W15.578 s, user19.337 s, sys1.345 s. The unchanged table includes
`copyPut`, `copyRowPut` and `copyRowReplace`: each changes from
`REJECT STATIC_ARRAY_WRITE` to `ACCEPT` for this mutant. Thus the reviewer's
hand-written document reaches and confirms the declared fault. There is
no stale-pin failure to route to the reviewer.

## M6-G4 impact and hand-off

**The patch bytes M6-G4 reads change; its declared defect and required
checker behavior do not.** M6-G4's design is in progress on branch
`M6-G4` (read at `53511791` here). Its two catalog entries are unchanged.
It must consume this context port when planting on M6-T4b's checked
narrowing source. Content hashes that include the patch must change;
the plant's added/removed-line pins and expected manifest differences
remain unchanged. Its need for a valid IR-document fixture independent
of the lifter remains, as the planting output above demonstrates.

The prior failed gate and reviewer findings F1/F2 remain on record.
This step requests no review and declares no M6-T4b Done transition.
Before the commit, the required foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed,
exit 0, W153.497 s. Then foreground `make t0` passed, exit 0:
`total ok wall=7.9 budget=60 limit=180.0 C=9.6 f=1.00 judged=9.6 Q=4/1 S=240.0`.
The normal pre-commit hook also runs `make t0`. Local command logs are
under `build/m6-t4b-patch-port/` (ignored build output).
