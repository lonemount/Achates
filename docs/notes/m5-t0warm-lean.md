# M5-t0warm: resolved Lean test input, round 3

Round 2's F5 showed that `lean/lean-toolchain` does not identify the Lean
the tests run. elan applies `ELAN_TOOLCHAIN` and directory overrides before
the pin, and the tests find `lake` through `PATH`.

The shared Java convention plugin now declares `achates.lean.version` on
every `Test` task of CLI, conformance and emit. Its value is the output of
`sh -c 'lake --version 2>&1'`, run in the root's `lean/` directory. This
matches the resolution used by the tests and the shell tier's
`tree_versions`. It also matches the identity query used by the conformance
and differential memos. Resolution errors become input text; the tests
still decide whether the toolchain works. No test is forced to the pin.

Local API inspection with `javap` of Gradle 8.10's generated API jar:
`ProviderFactory.exec(Action<ExecSpec>)` returns `ExecOutput`, whose standard
output exposes a text provider. `ExecSpec` supplies the working directory,
command line and ignored-exit-value options. Using this provider as a task
input avoids computing the identity once during configuration and retaining
that string in a saved configuration. No absolute toolchain installation
path is included in the key, preserving relocation.

Validation covers both execution and configuration caching: the unchanged
review set's 46 rows pass, including all six toolchain rows. Filtered
`HarnessTest` and `EmitterTest` pass under the pin; another unchanged run
reuses the configuration and reports both tasks up to date. Changing to
Lean 4.0.0 through `ELAN_TOOLCHAIN` makes both tasks execute and fail even
while the configuration is reused. Returning to the pin restores both
passing task results from the build cache. The separate `PATH` probe also
makes both tasks execute and fail, then restores both passing results from
cache, without setting `ELAN_TOOLCHAIN` in Gradle's environment. Both probes
and their restoration runs reuse the saved configuration.

The repair changes only builder-owned configuration and documentation.
Round 2's unrelated notes remain follow-ups; this change closes F5. Run
details and the required foreground gate table are in `docs/runs/M5.md`.
