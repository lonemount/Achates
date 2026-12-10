# M5-T1b: five M5-F3a ownership patch rebases

Builder step, 2026-10-09–10, starting at `e3529675`. Only the five requested
`mutation/patches/` files and this step's status/run documentation change.
Trusted sources, catalog entries, fixtures and `docs/reviews/M5-T1b.md`
are unchanged. The affected deep is not repeated by this step.

## Boundaries preserved

The two ALIAS_RETURN patches keep their existing `Binding` changes,
including the OR join for borrowed provenance, the AND join for definite
moved provenance, and each move's provenance update. Their return condition
now gates only the parameter clause on `moved`; the new frozen-root clause
always remains a rejection, independent of that flag. The original tracked
result, usability, nullable and stale tests stay in place. Thus a join of
borrowed and moved provenance at one usable path still rejects under both
mutants. A reference newly read from a moved slot remains borrowed; a
reference rewritten by the move retains its moved provenance.

The NULL_ELEMENTS-at-return patch changes only hunk context and position.
Its added/deleted lines remain byte for byte the reviewed lines: const null,
a Null local and the return's maybe-null report are disabled; ALIAS_RETURN,
AMBIGUOUS_PATH and every other use's maybe-null report remain as before.

M5-T1b's `write(path, line)` also reports STATIC_ARRAY_WRITE for frozen
roots. The scalar-store mutant therefore replaces writes with reads only
for non-frozen roots, retaining `write(path, line)` for frozen roots. The
move/copy mutant similarly retains that call for a frozen slot, suppresses
parameter writes, and keeps its original removal of covered-path killing.
Neither suppresses a static-write report. Moves still rebind fresh roots,
index validity/staleness still runs, and constructor copy checks remain.

The changed-line pins ignore hunk positions and context. The NULL_ELEMENTS
return pin should therefore remain valid. The other four rebases necessarily
change the return-condition/write-call bytes to preserve M5-T1b's additional
checks; their reading and pins require reviewer validation, not an automatic
pin refresh by the builder.

## Scoped validation

One foreground scoped invocation:

```sh
java mutation/RunCatalog.java --check-patches --only own-off-alias-return-params-borrowed,own-off-alias-return-fresh-moved,own-off-null-elements-return,own-summary-writes-store-readonly,own-summary-writes-move-readonly
```

Exit 0. Every patch applies, compiles and changes fixture parts: borrowed
return 41 (314 s), fresh-moved return 14 (37 s), null return 19 (22 s),
scalar-store writes 365 (30 s), move/copy writes 75 (32 s). The first row
also pays for the shared ownership control dump. These counts are changes,
not suite catches; `--check-patches` runs no catching suite.

One unchanged `tests/fixtures/review/M5-F3a/run.sh` alone: exit 1,
49.643 s wall, 28.147 user + 1.842 system = 29.989 CPU s.
`plant5: 22 variants, 0 failure(s)`; all 169 probe-table lines match
`expected/plant.tsv`. Only `tools/patches5.py` fails: eight text-reading
differences (added and deleted lines for each of the four rebases above).
The null-return reading passes. The reviewer must validate those four
readings and pins; move-readonly's changed-line count is now 4 additions /
4 deletions instead of 2 / 4. No reviewer-owned file is edited.

No pin mismatch is attributed to a moved hunk: pins hash only changed
lines. Frozen-root preservation accounts for the changed bytes. The gate's
M3-T18 result records the pin checks themselves.

## Gate

One foreground `make gate`, exit 2: wall 1545.9 s, judged CPU 1763.4 s /
1200 s share, factor 1.00, two container CPUs, fixed wall limit 1800 s.
It fails at M5-F3a's unchanged text reading (129.1 s wall / 22.3 CPU s);
all 22 planted variants and 169 probe-table lines pass there too. Every
other completed step passes, no set is over its CPU cap, and nothing hits
the wall limit. This is a real review failure as well as a CPU overrun,
not a budget-only passing result. No gate retry.

Cancelled: M1-T2, M3-S1 and M4-F4. M3-T18's pin check is not reached;
there is no claimed passing result for it or the other unreported steps.
Direct inspection using its changed-line hashing rule confirms that the
four changed pins differ and the null-return pin still matches. These
hashes are evidence for review, not replacement reviewer pins.

Full gate table and scoped output: `docs/runs/M5.md`, "M5-T1b: M5-F3a
mutation rebases". The next affected deep still requires reviewer
validation of the four changed readings/pins and the move-readonly count.
This builder step does not claim that acceptance or the gate is green.

## T0 and commit

Foreground `make t0` passes, exit 0: wall 39.6 s, judged CPU 19.5 s /
120 s share, factor 1.00, two CPUs, fixed wall limit 180 s. No fixture or
method is affected by these patch/documentation edits. Full T0 table is
in `docs/runs/M5.md`. Commit uses the normal role/path and T0 hooks.

The approved T1b review's SHA-256 remains
`a8018d3d0348fbc3366740738819c3d1bec45ecc13277bc71445014a7b8078da`.
No trusted code, catalog, fixture, verdict, golden, budget, probe,
resource, governance or reviewer-owned file changes. The only source
edits are to the five named mutation patch files.
