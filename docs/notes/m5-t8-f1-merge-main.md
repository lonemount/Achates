# M5-T8-f1: merge of main and acceptance (2026-10-10)

Merged main `7880c1b4` into approved M5-T8-f1 (`572b6fa6`, architect's port
`bbefe817`) at merge commit `0ed70594`. Only `docs/testing.md` and
`scripts/gate.sh` conflicted. Resolutions retain main's mutation CLI self-test,
whole and affected mutation deep steps, CPU-budget/limit table implementation,
and memory guidance, together with this branch's deep judge self-test and
whole/affected deep verdict steps. `scripts/deep-verdict.sh` still deletes both
outputs before Gradle under one checkout lock and judges each module afterward.
No R1–R7 rule or budget changed.

Rule 5: the single foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed before the
merge commit. Standalone T0 passed (91.5 wall seconds; 111.0/120.0 judged CPU
seconds) and the merge hook's T0 passed (89.2 seconds; 106.8/120.0). The union
comparison against main found no resurrected nonblank deleted line. Surplus
blank lines and the obsolete current merge status were cleaned in a separate
STATUS-only commit `c49358c7`; its standalone/hook T0 passed (15.5/18.5 seconds).

Acceptance ran as separate foreground commands, never together:

- `bash scripts/gate.sh --self-test`: 243 checks pass, including the judge's
  23 checks; 167.304 wall seconds, 82.140 shell-measured user+system CPU seconds.
- `bash tests/fixtures/review/M5-T8-f1/run.sh`: 22 checks pass; 4.209 wall
  seconds, 3.429 CPU seconds.
- `bash tests/fixtures/review/M5-cpubudget/run.sh`: all checks 0–10 pass;
  172.305 wall seconds, 37.324 CPU seconds, below the unchanged 60-second cap.
  This is the combined M5-cpubudget/M5-cpubudget-f1 set; no separate f1 run.sh
  exists. Its limit cases exercise the actual merged supervisor and gate code.
- `make t0`: pass; 14.9 tier wall seconds, 11.3/120.0 judged CPU seconds.
- One `make gate`: **actual failure**, not a counting gate. Table and failure
  output are in `docs/runs/M5.md`, "M5-T8-f1: acceptance after merging main".
  Tier wall 636.6 seconds, judged CPU 835.1/1200.0 seconds, factor 1.00, quota
  200000/100000. Outer make exit 2, 639.411 wall seconds. Nothing hit the limit
  or a set cap. The gate was not rerun.

## Blocker: review/M3-T12

The set reports three groups of failures: the property inventory in the checkout,
the inventory in a copy, and deep keys differing between them. Its expected
emit/structure deep properties omit `achates.deep.record`, and its check refuses
the property's absolute path. Only the two deep keys differ between checkout
and copy; the ordinary and gate test keys match. Declared-root key checks pass.

The absolute-path key is already approved review note D-N2 of
`docs/reviews/M5-T8-f1.md` (lines 665–668): Gradle's system property is an input;
this loses cross-worktree reuse and does not admit a wrong ok. Main's M3-T12 set
also has a fixed property inventory that predates the recorder. A subsequent
builder/reviewer step must reconcile D-N2's relocatable-path option with that
inventory. This session changes no review fixture and relaxes no comparison.
The current request allows one gate only, so the merge is committed but cannot
be reported MERGED-MAIN or sent to ops/finish as having a counting gate.

Final documentation-only foreground T0 passed: 22.3 wall seconds,
11.5/120.0 judged CPU seconds, f 1.00. The result records are committed after
that check and the hook's required T0; the failed gate is not rerun.
