# M5-t0warm: test cache inputs, round 2

Round 1 (`docs/reviews/M5-t0warm.md`) found four omissions in Gradle's test task keys. The repairs stay in builder-owned configuration:

- F1: fixture declares `docs/fixture-format.md`; conformance declares `docs/conformance-format.md`.
- F2: conformance declares the runtime sources, `lean/Conformance`, the Lake build file/manifest/toolchain and the value vectors. CLI adds the runner, manifest and vectors to its existing declarations.
- F3: the shared convention plugin declares `ACHATES_FUZZ_N` and `ACHATES_FUZZ_SEED` on every IR `Test` task, without changing trusted build files. Each provider gives `unset` when absent and `set:` followed by the exact text when present. Thus absence cannot collide with a supplied invalid string, including the empty string; no parsing or fuzz defaults are duplicated in build logic.
- F4: every `Test` task declares the actual `javaLauncher` metadata's full runtime version, VM version and vendor. This follows the launcher that runs the tests rather than assuming it is the build daemon's JVM. Installation paths are omitted so identical JDK installations remain relocatable.

Local API inspection: `javap -v` of Gradle 8.10's `gradle-toolchains-jvm-shared-8.10.jar` confirms that `JavaInstallationMetadata` exposes `getJavaRuntimeVersion`, `getJvmVersion` and `getVendor` as strings, all annotated `@Internal`. Explicit leaf properties add them to the task key.

The first validation gate found a Gradle 8.10 configuration-cache decoding error (`OrElseFixedValueProvider.fallbackValue: null array`) when the absent environment value was represented by `List.of()`. The final representation uses strings. Configuration-cache reuse must be tested as well as the review set, whose dump deliberately disables configuration caching.

New file declarations use relative path sensitivity, and module changes use `tasks.withType<Test>().configureEach`, so `test`, `gateTest` and `deepTest` receive them. Existing declarations in trusted modules are untouched. Fixtures and comparisons are unchanged.

The round-1 review set passes all 40 rows after the repairs, including the full JDK identity for all 19 module test tasks. Those rows cover the observed reads, not every future read. The review's recommendation for isolation by each task's declared inputs remains a follow-up for the architect; this repair closes F1–F4.

Validation and the required foreground gate table are recorded in `docs/runs/M5.md`.
