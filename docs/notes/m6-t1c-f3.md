# M6-T1c: F3 patch rebase before round 1

Builder, 2026-10-21, lane S1 (cores 12–15, Q4/1, 7 GiB), starting at
`45a19b77f`. This step rebases only
`mutation/patches/lift-const-d4-all-fields-not-fixed.patch` onto the branch's
`Lifter.java`. It changes no catalog entry, review set, pin, fixture, trusted
source, budget, cap or comparison. No gate runs by the task brief.

## Rebase

Before the edit, `git apply --check` failed at `Lifter.java:345`. The earlier
F1 repair leaves `KotlinFlags flags = new KotlinFlags(compiler);` between the
patch's `List<Stage> out` context and its loop. The rebase moves that hunk from
line 345 to line 357 and carries the `KotlinFlags` declaration as context.
Every mutation line is byte for byte unchanged.

The changed-line inventory remains 23 lines with SHA-256
`680d710c9fa56ecea43979b325ed0b605036349b8a05ed6fc635e81779ca7ceb`,
equal to the existing `review/M5-F3b` pin. After the edit, `git apply --check`
passes for the target patch and for all 103 files in `mutation/patches/`.
`git diff --check` passes. This establishes that the rebase changes context
only; the reviewer still owns the required re-reading and re-pin step for
`review/M5-F3b` and `review/M3-T18`.

## Focused mutation commands: harness stop

Both required commands ran in the foreground on the rebased working tree.
Neither reached a planting verdict:

| Command | Result | Wall seconds |
|---|---|---:|
| `bin/achates mutate --check-planting --tier quick --only lift-const-d4-all-fields-not-fixed` | exit 2 before planting: the unpatched lift module does not build | 26.680 |
| `bin/achates mutate --tier quick --only lift-const-d4-all-fields-not-fixed` | exit 2 after its three unmutated controls passed, at the same unpatched lift build | 157.945 |

The exact diagnostic in both is:

```text
RunCatalog: the unpatched module lift does not build: KotlinFlags.java:4: package achates.kotlin does not exist
```

This is independent of the patch. `frontend/lift` now imports
`achates.kotlin.MetadataFacts`, and the installed distribution contains
`kotlin-0.1.0.jar`. `RunCatalog.plant` builds a scratch module against the
installed jars after filtering out every jar whose filename starts with
`kotlin-`; that filter removes both upstream Kotlin jars and Achates' own
module jar. The control therefore cannot compile before the selected patch is
judged. The full run's unmutated diff quick, diff smoke and evidence controls
all passed before it reached the same stop.

The task brief says to commit only the patch and records, so this session does
not repair `mutation/RunCatalog.java`, rename an install artifact, alter the
catalog, or weaken the focused check. M6-T1c cannot truthfully move to Done:
an authorized harness repair (or an explicit expansion of this task) must
make the scratch lift build include Achates' Kotlin module; then both focused
commands must be rerun. After they pass, the reviewer re-reads the unchanged
defect lines and re-pins `review/M5-F3b` and `review/M3-T18` as decision
`M6-T1e-B1M` orders.

## Commit checks

The required foreground root Gradle command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed,
exit 0, in 293.703 s. It printed no test failure and had no
`MutationNativeTraceTest` stop, so this session adds no M6-flake3 occurrence.
An explicit `make t0` follows this record edit; its result is appended before
the commit. The ordinary hook's own T0 still decides the commit. No gate is
run.

The explicit foreground `make t0` passed, exit 0, `total ok`: W14.8/180 s,
raw C18.2 CPU s, f1.71, judged10.6/S240 CPU s, Q4/1. Every row passed; no
native-trace stop. The ordinary pre-commit hook reruns T0 and remains the
commit's deciding check.
