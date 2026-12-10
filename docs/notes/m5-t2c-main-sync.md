# M5-T2c integration before round 3

Builder scope, 2026-10-09. Starting head `edbe9845`; main `c6e77bce`
merged at `12f20078`. Only `docs/testing.md` conflicted. Its resolution
keeps main's CPU-budget rule and the branch's exact AchatesExec/Jdk import
policy. Trusted sources, fixture sets/verdicts and the T2c review document
were not edited by this session. Imported files are main's existing work.

Rule 5 of `plan/M5.md`: the foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed once
before the first commit. Foreground merge T0 passed at 85.9 s wall,
111.8 judged CPU s / 120 s share (Q=2, factor 1.00); the merge hook passed
at 80.0 s wall, 104.3 / 120 CPU s. All 1690 IR/manifest pairs and 8730
Lean files equal; all 11515 smoke methods / 575157 rows pass, zero
mismatches/errors. The fixed 180 s wall limit was respected.

The separate STATUS reconciliation commit is `ef9eb4f4`. The diff against
main contains only this branch's T2c validation, task and coverage records.
Comparing its additions with the nine lines removed by main since the
merge base found no restored stale line. No waiting line was removed.
Reconciliation T0 passed at 15.2 s wall, 11.2 / 120 CPU s; its hook passed
at 16.6 s wall, 11.1 / 120 CPU s.

Local harness inspection: `RunCatalog.checkPatches` checks every Java patch,
plants it in a scratch source copy, compiles the entire component with
Java 21 and the install's other jars, then dumps every active fixture.
Each component's unpatched control dump is made once; `changedParts`
counts fixture parts that differ. `applyPatch` uses strict `git apply`
without fuzz; line offsets can still apply and are reviewed independently
by the review sets' changed-line hashes. No suite is run by
`--check-patches`; the two requested review sets exercise the planted bugs.
A preliminary `git apply --check` passed for every patch. No patch rebase
has been made at this point.

Full catalog and final verification results follow in the run record.

The full foreground `java mutation/RunCatalog.java --check-patches` passed
once: 38/38 patches apply, compile and change active fixture parts.
Wall 2113.301 s; user 1623.966 s, system 177.408 s. No patch required a
rebase. The first timing wrapper attempt never launched Java because
`/usr/bin/time` is absent; the actual command used Bash's `time`.

Both unchanged review sets passed alone, sequentially:

| Set | Result | Wall s | Child CPU s (user + system) |
|---|---|---:|---:|
| M5-F3a | 21 patch-text checks; 22 variants; 169 expected probe lines | 35.710 | 21.469 |
| M4-F4 | 13 patch-text checks; 14 variants; 54 ownership and 49 emission probe rows | 17.913 | 12.318 |

Neither set reports a stale changed-lines pin or any other failure. Both
are below the unchanged 60 CPU-second cap even at factor 1. No reviewer
pin refresh is needed for this synchronization. Full output, final T0 and
the one gate table are recorded in `docs/runs/M5.md`.

The one gate failed at its fixed wall limit: 1805.3 / 1800 s, exit 2.
It printed no normal final table and no whole-tier CPU judgment. Recovered
observations in `docs/runs/M5.md`: 15 successful background commands,
5 ended at the wall limit, 10 memoized sets, 51 unstarted queued steps;
timed sets M1-T4b/M3-T2 also not reached. All completed reviews are below
60 CPU s without a factor discount. This is not claimed as budget-only
or as a busy-host exception. No gate rerun. The missing-table issue is
already routed to M5-cpubudget-f1 on main. Role-path check passed alone.

Main moved to `3f825762` during validation. The merged/tested snapshot is
`c6e77bce`; no second merge is claimed. The later main commits change gate
bookkeeping and plan/records, with no trusted, fixture or patch changes.
Test-writer N5/N6 and round 3 follow; dry run and activation stay pending.

Documentation T0 before the final record commit passed: 36.6 s wall,
12.1 judged CPU s / 120 s share, factor 1.00. Exact table in the run record.
