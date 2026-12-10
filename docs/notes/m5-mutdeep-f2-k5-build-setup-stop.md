# M5-mutdeep-f2: item 16 stopped at K5's fixture-build setup

Builder, 2026-10-15, after f28ca851. Not Done.

The operator's initialization repair is committed alone at f28ca851.
The old K5 setup entry is answered by the operator: a defect of the
builder's own setup; repaired; no plan change. KPlants loads caseOps
before suite selection and restores it afterward. Guard, catalog and W
are unchanged. Foreground T0 and the ordinary hook passed that tree.

## Resumed conformance plant development

Restored KSteps and K5Cases from the archived attempt. Previous /var/tmp
installs were absent, so each case run built A and B by C13, outside the
domain, and restored frontend/cli/src before starting a case. Each compile
gave absolute class/source/output paths; every start named its directory.
The session's ACHATES_CACHE stayed /cache/achates; target processes used
private stores and the domain denied the session store. No tier or hook
was given another ACHATES_CACHE.

The first run, k5-resume, selected the approved W and ran K5a. W had 20
mismatches in 60 rows with no timeout; S had one row and one model timeout.
The unvalidated archived case then stopped because it expected S's report
status to be error. API inspection established two different fields:

- ConformanceCommand.report prints OpResult.Status. OpResult.Status.FAIL
  includes a mismatch, timeout or crash; ERROR means the run could not be
  made. The report's timeouts column is a separate count.
- The mutation-result row's cause kind is error for this timeout, while
  its outcome is fail. That cause kind is not the table's status.

The case's assertion was corrected to require S's table status fail and
its own timeouts=1 field, retaining its aggregate-limit check and W's fail
check. No producer, plant, judge, table or approved comparison changed.
This was completion of the archived, unvalidated case, not a change to
the approved K5 rule. The first run remains a record, not a pass.

In new scratch, k5-pair passes under both installs: each W has 20
mismatches in 60 rows and no timeout; each S has one model timeout in
one row, no crash. A's and B's CLI commands each exit 1, as planted; the
case exits 0. B has its final closing row. Complete stdout/stderr/rows,
commands, source digests and timings are retained. The pair's exact case
source is the old attempt with the documented assertion correction,
before the later --six entry; its reconstructed digest was checked.
This shows the conformance pair only, not K5d or a complete K(d).

## The new stop

The attempt then added K5's remaining differential/evidence plant driver
and whole-store/read-back scaffolding, compiled it, and started its named
real-tree first-step case in another new /var/tmp scratch. Its very first
fixture-build line was constructed incorrectly:

    <A>/bin/achates fixtures build tests/fixtures/review/M5-mutdeep-f2-K5/K5Plant.java

The domain starts and the CLI exits 2:

    Missing required option: '--out=<out>'

The wrapper then exits 2:

    STOP: K5 real-tree cases: java.io.IOException: K5a plant line stopped: .../K/K5a/line-0

This is the builder's own command-construction defect. It is not a
catalog, W, domain, fixture verdict or product defect. P3 was written
only into the private archive trees; the CLI did not compile it. No
differential or evidence command, K5b/c/d or six-outcome check ran here.
The case used a hand-assembled build line rather than taking the listed
line with its required output argument. The real tier's fixture_steps
build vector is `bin/achates fixtures build --out build/fixtures`
(scripts/gate.sh:664); RunCatalog.fixtureBuildCommand also requires and
supplies --out (mutation/RunCatalog.java:1308). Neither producer changes.

The task's explicit stop applies: plan/M5-tasks.md, consolidated section,
Where it starts, says a listed line that does not run as written stops
the builder and goes under Needs a human. No retry or repaired build
line was run. The concrete resume need is to correct the builder's own
K5 line derivation to use the approved listed fixture-build vector with
its --out argument and P3 selection, then resume the remaining named
K5 cases in fresh scratch; all other K5 words must likewise follow the
approved tier/RunCatalog forms. No changed guard, catalog, W, format,
comparison, key, budget, share or limit is proposed.

## Retained state and next step

Evidence is m5-mutdeep-f2-domain-data/{k5-resume,k5-pair,k5-six}/.
k5-six/attempt.patch.gz retains KSteps, K5 and K5Cases at the failed
checkpoint, with all compiled source digests checked before archival.
They are unvalidated scaffolding, not a base or completed component.
All three source additions were then fully reverted. Nothing is restored
after T0 or the hook: the final production tree remains f28ca851's
validated initialization repair. The stop-record commit adds records
only. The retained scripts reproduce the archived checkpoint only when
the matching source attempt is restored; they are not an acceptance
script.

Earlier Ψ/I6/self-test/P37/item-15/readers and K0/T records stand. Items
16–19, ordered acceptance, gate, route comparison and review request
remain pending. No new T series, module measurement, Ψ4 work, Done line,
push, host-load wait or hook bypass. Resume at this setup disposition.

Final stop-record foreground T0 PASS W4.6/C5.4/f1/Q4/S240, every step
ok, on the actual repair-plus-records tree after the attempt was archived
and reverted. Complete printed output/table is retained in
k5-six/t0-record.log and docs/runs/M5.md. The ordinary hook follows.
