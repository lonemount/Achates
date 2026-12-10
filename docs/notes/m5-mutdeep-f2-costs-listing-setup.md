# M5-mutdeep-f2: snapshot-cost listing setup repair

Builder, 2026-10-15, on 4d3b49db. An own driver wiring defect, repaired
under the operator's standing clarification; no plan change.

The new external item 18 measurement driver called phaseA, then requested
`git ls-files -z -co --exclude-standard` through RunCatalog.run to obtain
the complete input list for its independently timed snapshot call.
phaseA had already set `frozen`. RunCatalog.commandRow correctly permits
the checkout listing only before the snapshot, and stopped the call:

    command is not a row of table C: [git, ls-files, -z, -co, --exclude-standard]

Phase A completed (wall 3.890068 s, container CPU 5.340311 s). No cold
build, C8, fixture build or MC2 measurement started. The failed driver,
its frozen snapshot and private store remain in
`/var/tmp/m5-f2-xi-costs.ZkDnpMOH`; native streams, times, checked source
digests and the exact repair diff are in domain-data/costs-listing-setup/.

Only the order of the driver's calls changes: obtain its listing before
phaseA, while the existing table-C rule permits that checkout read.
The phaseA and freezeInputs calls, their inputs, every check, guard,
assertion and expected row remain unchanged. No production source or
installed jar changes, and no plant is committed. The repaired helper
and launcher stay outside the checkout; their SHA-256 values are kept.
Resume in a new scratch, preserving the failed run as a record.

Earlier records stand: forced I6 474 fast/17 gate, standalone self-test,
baseline T and T1–T8/W1 exact on one commit, and S1/S2/S4/S5/S6(a,a′,b)/
S7/S8/S9/S10. All temporary plants were restored. No new T series is
needed for this external call-order repair: its check code and declared
test inputs are unchanged. Remaining item 18 measurements and acceptance
steps 2–7 remain pending. No gate, Done or requested review is claimed.
