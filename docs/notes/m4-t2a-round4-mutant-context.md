# M4-T2a round 4: authorized M3-T18 patch-context refresh

2026-10-07, separate builder scope explicitly authorized by the person.
After reviewer main merge `6f788112`, the unchanged
`tests/fixtures/review/M3-T18/run.sh` still fails exactly the two
`own-off-alias-store-*` patches at the `MethodAnalysis` constructor.

Applied `docs/notes/m4-t2a-round3-mutant-context.patch` to the real
`mutation/patches/own-off-alias-store-{params-borrowed,fresh-allocations}.patch`.
Only a context line gains the existing `boolean classFlowsOnly` argument;
all mutant added/removed lines and catalog entries are unchanged.

The unchanged M3-T18 judge now passes: four java-patch entries, four
patches parsed, zero failures. Its strict application, changed-line
hashes/counts and bug-shape checks pass without a pin or fixture edit.
This refresh is committed separately as builder; the F13 product repair
and its final review request are the builder-trusted continuation.

The interrupted filtered Gradle command completes successfully in the
foreground. Explicit `make t0` then passes at low one-minute host load
(1.15); the normal commit hook runs T0 again. The first attempt was
budget-only (60.6/60 s), recorded in `m4-t2a-round4.md`.
