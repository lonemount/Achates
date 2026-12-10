# M6-P1-f1: bounded census inputs, lane S

2026-10-14, builder, continuation of `3657a2c6`. Effective cpuset
`16-19`, quota four cores; module acceptance is untimed. The failed lane T
gate remains recorded in `m6-p1-f1-lane-t.md` and `../runs/M6.md`.

`PathProperties` marks its location map `@Internal`: absolute worktree
locations do not enter Gradle's test cache key. Its contract requires
declaring the contents read at those locations as task inputs with
relative path sensitivity. The gate's read check additionally inspects
the actual JVM arguments, so passing the checkout root still declares a
read of `.` for that comparison. No read-check or memo-tree rule changed.

The repair removes `achates.launch.root` and separates each reader's
locations in `frontend/jvmrun/build.gradle.kts`:

| Reader | Reads | Declaration |
|---|---|---|
| `LaunchConstructionTest` | All `.java` files in `frontend/{jvmrun,conformance,verify}/src/main/java`, with direct checks of `Worker.java` and `Harness.java` | Three source directories, each named `LaunchConstructionTest.<module>.sources`, `PathSensitivity.RELATIVE`; one bounded `achates.launch.<module>.sources` location per directory |
| `PropertyWritesTest` | Every `.class` in `frontend/{jvmrun,conformance,verify,value}/build/classes/java/main` | Four class directories, each named `PropertyWritesTest.<module>.classes`, `PathSensitivity.RELATIVE`, with explicit dependencies on their `compileJava` producers; one `achates.properties.<module>.classes` location per directory |
| `ImmutableRoutesTest` | Three archived Java-source trees (`verify`, `jvmrun`, `conformance`) from fixed revision `cdf3e972`; its generated fixture, archive/classes, copied images and scratch stores | Baseline revision and the three archive pathspecs remain fixed in test code, which is a compilation/cache input. `achates.launch.scratch` points only to `build/m6-p1-f1`; generated content is outside the source memo tree |

The census needs no whole-tree read. It preserves all existing source,
bytecode, launch, image and property assertions. The fourth module,
`value`, is a bytecode census input, not a source census input. Generated
class paths are ignored by the read check as build outputs, while Gradle
tracks their contents explicitly for both test tasks.

Git resolves `archive` pathspecs relative to its working directory.
`ImmutableRoutesTest` derives that command's checkout working directory
from the bounded jvmrun source location, and archives only the same three
named trees at the fixed revision. It does not walk, list or archive the
checkout as a whole. Other subprocesses run in scratch. This avoids
declaring a checkout-root read merely to locate the archive command.

Verification commands, run in the foreground:

```sh
bash scripts/gate.sh --check-gradle-reads
ACHATES_CACHE="$PWD/build/m6-p1-f1/read-inputs/store" \
  ./gradlew :frontend:jvmrun:test --console=plain
make t0
```

Both read checks passed, exit 0, zero excluded-path intersections; the
final check took W4.087 s, shell U+S4.287 s (untimed). The 8,009-row model
lists the three bounded source properties for each of
`:frontend:jvmrun:test` and `:frontend:jvmrun:gateTest`; neither lists `.`.
The final full listing stays under
`build/m6-p1-f1/read-inputs/gradle-reads.log`; its 84 scoped rows are in
`m6-p1-f1-data/read-inputs-gradle-reads.tsv` beside the timing.

Final module acceptance **PASS, exit 0, 125 tests**: 121 normal tests plus
four gate-tagged tests, zero failures, errors or skips. Both test tasks
executed on the final source, reusing the configuration cache.
W183.893 s, whole-container CPU delta 200.080612 s, shell U+S1.349 s;
these are untimed lane S observations, not a cap or tier judgment.
`m6-p1-f1-data/read-inputs-modules.*` retains the log, timing and CPU
readings; `read-inputs-modules-counts.log` retains the XML suite totals.
The prior five-module 795-test acceptance is not repeated: only jvmrun's
configuration and tests changed in this continuation.

Two initial module attempts stopped before normal tests: a missed use of
the removed root variable at compilation, then Git's relative pathspec
lookup at gate-test setup. Both were repaired without changing an
assertion. The failed logs/timings are retained with the final acceptance.

Ordinary foreground `make t0` **PASS, exit 0**, W47.0/180 s,
C/f112.6/240 CPU s, Q4/1, f1.00. All rows ok; Gradle test task passes,
1,884 fixture variants built with 1,810 compile memo hits and zero fresh
compiles, no affected golden change, and smoke passes 14,157/14,157
methods, 678,126 rows, all method results memoized, zero mismatches,
errors, timeouts or crashes. The complete table is retained in
`m6-p1-f1-data/read-inputs-t0-table.log`; full output stays under
`build/m6-p1-f1/read-inputs/t0.log`. The ordinary commit hook enforces T0
again on the final staged changes.

The normal T0 and commit hook use the container's unchanged
`ACHATES_CACHE=/cache/achates`. No shared-store cleaning, manual seeding,
host-load wait, gate on lane S, budget change or hook bypass. The task
stays under Tasks in progress for its lane T gate; no Done or review
request is made here.
