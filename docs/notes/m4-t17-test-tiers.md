# M4-T17: CLI tests in t0 and the gate

The convention plugin's `test` task excludes JUnit's `deep` tag; `deepTest` includes
that tag and is separate from `check` and `build`. A class-level JUnit tag applies
to its test methods, including methods with their own tags. Thus adding `gate`
to `GeneratedArraysTest` keeps its `deep` methods in `deepTest`: only `test` under
`-Pachates.t0=true` excludes `gate`. Normal `test` and `build` still run every
test they ran before. `make deep` starts with the normal gate and later runs
`deepTest` as before.

`JavaModulePlugin` reads the Gradle property through `ProviderFactory`, during
configuration. Its value chooses the `JUnitPlatformOptions.excludeTags` of
`test`. The filter belongs to the test task's inputs, so the filtered execution
cannot satisfy the normal task's up-to-date or build-cache check. Inspection
with `javap -v` of the pinned Gradle 8.10 `gradle-testing-jvm` jar confirms that
`JUnitPlatformOptions.getExcludeTags()` is annotated `org.gradle.api.tasks.Input`.
The shell memo
also hashes the step name and command, including the property: t0's filtered
test and the gate's build have different entries even on an identical tree.
`gate.sh --self-test` checks the commands and their distinct memo keys. No gate
or deep command is given the t0 property.

The relative-root failure needs `fixtures golden --affected` and at least one
fixture. The selection relativizes each fixture's absolute path against the
root. Without an absolute root, `Path.relativize` throws because the two paths
have different types. An ordinary golden check did not reproduce it. The new
`AffectedCommandTest` uses a committed fixture in a scratch Git repository and
a relative root containing `..`; before the fix it failed with the reported
exception at `FixturesCommand.Golden.call`. Shared fixture options now return
an absolute, normalized root before loading or selecting fixtures, which also
covers `fixtures build --affected`'s use of the same operation.

Only the three classes required by the task are tagged: `GeneratedArraysTest`,
`LeanBuildTest`, and `RunCommandTest`. Measurements and acceptance results are in
`docs/runs/M4.md`, under M4-T17.

The smoke differential stores each completed method result inside `Diff.runMethod`,
before collecting the unit futures or printing its report. An interrupted tier
therefore keeps completed methods. A key that cannot be computed is a miss and
stores nothing. The standalone completion reused 2,910 method results, then
stored the remaining passing results; it used the same methods and smoke profile
as t0. The later t0 still enforces its original 60-second limit.
