# M4-T2a activation-stop A2: evidence diagnostic

2026-10-07, builder, on M4-T2a after reviewer A1 commit `6dab07ad`.
This is the narrow prerequisite repair; activation is still a separate
builder-trusted step. No fixture, expected result, trusted component or
waiting line changes here.

`DiffUnits.shapes` already reads the checker's manifest to obtain each
method's written parameters. It now reads the `REJECTED` statuses there
and skips shape preparation for those methods. Their selected ids stay
in the differential unit and in evidence's judgment. The codec's refusal
and the exact header/manifest comparison are unchanged. A rejected method
with an open-class descriptor becomes an ordinary failed method rather
than an exception that aborts the entire command.

The regression is a temporary repository in `EvidenceCommandTest`, not
a repository fixture. Its first method declares ACCEPT / diff+monitor
but has a parameter whose class extends a non-Object class; the checker
rejects it with `UNSUPPORTED_TYPE:Lspec/Shadow;`. A second method in that
fixture and a following fixture correctly declare REJECT / FLOAT / none.
The command must exit 1, print the exact verdict mismatch, judge three
methods (two pass, one fail), write no result for the failed fixture and
write the following passing fixture's result.

Before the repair, that same regression fails with the A2
`IllegalStateException` caused by `ValueFormatException` in
`HarnessShapes.of`. After the repair, all ten tests in
`EvidenceCommandTest`, `DiffUnitsShapesTest` and `ObjectShapesTest` pass
(Gradle 19 s). The accepted array, instance and constructor shapes still
pass their existing checks. Logs are ignored under
`build/m4-t2a-a2-{regression-before,tests}.log`.

Foreground T0 initially exceeds its budget, 60.4/60 s, cutting the
Gradle step at 58.3 s; the completed Lake build passes and no assertion
failure is reported. The interrupted Gradle command completes separately
with exit 0. At host load 1.57, the foreground T0 retry passes 6.6/60 s,
all steps ok. Logs: `build/m4-t2a-a2-t0.log`,
`build/m4-t2a-a2-t0-gradle.log`, `build/m4-t2a-a2-t0-retry.log`.

Implements PLAN 9.4 and docs/fixture-format.md 3.2 and 6.2.
One foreground gate fails only over budget, 603.1/600 s, exit 2; every
completed step passes, with no assertion failure or OVER CAP reported.
Gradle and generated-code builds pass. Cut: M1-S1, M3-T4a, M3-T12 and
quick differential (no slice). The other 51 review sets, full goldens,
check-roles, determinism, quick conformance and evidence are unstarted.
Probe factors are 3.45 to 3.76 during the review pool. No gate rerun.
The table is in `docs/runs/M4.md`, activation-stop A2; log:
`build/m4-t2a-a2-gate.log`. This is not the activation gate.

Final explicit foreground `make t0` passes **5.8/60 s**, all steps ok;
log: `build/m4-t2a-a2-t0-final.log`. The normal commit hook stays enabled.
