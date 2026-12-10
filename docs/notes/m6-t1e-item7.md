# M6-T1e item 7: Java patches after the consumer merge

2026-10-20, builder, lane L2: cpuset `9,11`, quota `200000 100000`.
Starting head `53dba10c5`; claim `fe088c817`. No gate. The parent task stays
in progress for item 8 and its later review and lane-T acceptance.

Only mutation patch files and this step's records change. The catalog entry,
fixtures, review pins and trusted sources are unchanged.

## Root inventory and ports

For each catalog entry whose `kind` is `java-patch`, from the repository root:

```sh
git apply --check mutation/patches/<id>.patch
```

Before: 99 of 103 apply. Exactly four fail, listed below. After the edits:
all 103 apply. The other 99 patch files remain byte for byte.
Full inventories: [before](m6-t1e-item7/apply-before.tsv),
[after](m6-t1e-item7/apply-after.tsv).

| ID | Basis and preserved defect |
|---|---|
| `own-statics-array-write-local-alias-missed` | KN4 port from `c12d4ad6`, as item 4 (a) requires. Keep its tracking of static local copies and row loads, and its bypass of the static-write report for an element store through such an alias, retaining invalidation. Rebase the copy hunk over the merged `if (!narrow) flow(...)`. |
| `own-summary-writes-store-readonly` | B1 form unchanged: scalar element and field stores add R rather than W; frozen stores keep their report. Rebase the field-slot context to the merged `step`, which includes the sealed-view field handling. |
| `own-summary-writes-move-readonly` | B1 form unchanged: reference moves/copies omit the universal write and its binding staleness, while separately ending covered slot holds so the copy-group partition stays valid. Rebase the same field-slot context to `step`. |
| `own-off-null-elements-maybe-null-use` | Written from item 5's revised entry: classify a non-stale, single-path M as Ref at a use that would otherwise report NULL_ELEMENTS and does not permit null. The common classifier feeds the unflagged call argument, row value and return. |

The new maybe-null patch does not alter a copy group's state or the null-test
transfers. Its condition excludes null-permitting uses, certain Null, stale
bindings, multiple paths and the field-store code NULLABLE_FIELD. Independent
alias checks remain. It records the assumed Ref in use facts as well as returning
it to the transfer, so a newly accepted row value takes the existing move path.
This is the entry's defect, not a change selected to fit a fixture part.

## Validation

Required once-only foreground warm-up:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

PASS, exit 0, W2.793 s (shell child user0.684/sys0.045 s), no test failure or
known native-trace stop. The initial attempt to wrap it with `/usr/bin/time`
found no such executable and did not start Gradle; shell `time` measured the
actual command. The claim commit's ordinary hook T0 passed: W7.7 s, C8.8,
f1.00, judged8.8/120 CPU s, Q2/1, every row ok.
[Warm-up output](m6-t1e-item7/warmup.log).

Targeted foreground acceptance:

```sh
bin/achates mutate --check-planting --tier quick --only own-off-null-elements-maybe-null-use,own-statics-array-write-local-alias-missed,own-summary-writes-store-readonly,own-summary-writes-move-readonly
```

The runner's Java-patch planting path applies, compiles and compares fixture
dumps. It does not execute the entry's suites or establish that they catch the
defect. Item 8 owns the patch/entry review, catch-table checks and re-pins; no
entry or fixture is fitted to the patch here.

Exit 0, W132.385 s (shell child user190.140/sys23.126 s).
Snapshot `3c1712500c566f168b64cfd2b578267aa6913625d3b6a4cacc13946049a638a0`.
[Full output](m6-t1e-item7/planting.log):

```text
planting own-statics-array-write-local-alias-missed not applicable: step=apply/compile/dump status=not applicable: applies, compiles, changed 0 (24.7 s)
planting own-off-null-elements-maybe-null-use     ok: step=apply/compile/dump status=survived: applies, compiles, changed 15 (29.4 s)
planting own-summary-writes-store-readonly        ok: step=apply/compile/dump status=survived: applies, compiles, changed 395 (25.2 s)
planting own-summary-writes-move-readonly         ok: step=apply/compile/dump status=survived: applies, compiles, changed 91 (26.5 s)
```

**For item 8:** the local-alias patch changes zero active parts. This is the
same gap as B1's full run (changed 0, 22.8 s in
`docs/notes/m6-t1e-compat/planting.log`, line 417). Its KN4 port is retained,
not fitted to a fixture. Thus the command exits 0 and B1-M is applicable, but
the requested literal "every line ok" is **not met**: local-alias is
`not applicable`. No other planting failure or gap is observed here. No
claim is made that the three `survived` planting statuses are mutation-score
survivors: this mode runs no mutation suites.

The patch commit's first ordinary hook T0 reached the wall-clock limit:
W180.0 s, C246.6, f1.00, judged246.6/120 CPU s, host load3.72. The Gradle
test step **finished ok**, W176.3 s; no test failure was emitted. Thread samples
showed progress between different native-trace tests at worker elapsed113.57 s
and 155.00 s; its final XML reports all 59 native-trace tests green. This is the
lane's progressing wall-limit case, not a native-trace failure occurrence or a
failure outside this task. Retry the ordinary hook at the lower host load,
as the lane rule requires; never bypass it.
[First hook output](m6-t1e-item7/hook-first.log).

Retry **PASS**, exit 0: W7.8 s, C8.9, f1.00, judged8.9/120 CPU s, Q2/1,
all rows ok. The finished Gradle test step is correctly memoized. Patch commit
`19daa1a3d` was accepted by the ordinary hook; no bypass, gate or native-trace
failure occurrence. [Passing hook output](m6-t1e-item7/hook-retry.log).
