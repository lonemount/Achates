# Scan units read the shared class-path index

M6-T2h, builder, 2026-10-20; lane S1, based on `6c5698e0`.
Implements `plan/M6-tasks.md`, M6-T2h and KU3's "One reading",
`docs/ir-spec.md` 2.6, and PLAN D14 / 6.5.

## API reading

`frontend/lift`'s `ClassPath.of(searchPath).classes()` enumerates the
non-platform classes of the search path. It applies first-hit origin rules,
excludes the pinned Kotlin standard library, and classifies module descriptor
candidates using their bytes, version and `ACC_MODULE` flag. An ordinary class
called `module-info` remains a class. The jar reader excludes versioned entries
only when the manifest declares a multi-release jar; other `META-INF/` entries
can name ordinary JVM-loadable classes. Enumeration can fail, notably while
classifying a malformed `module-info.class`.

Enumeration alone does not parse every ordinary class. Scan retains its
unit-wide `Lifter.methods` precondition before lifting any selected method.
The index's classes and the very same `ClassPath` now supply entry routing,
method enumeration, lifting and the closed-world cross-check. The removed
wrapper could replace the index's inventory with discovery's smaller list.

Directory discovery now returns roots only. It inspects every `*.class` file
without a filename exclusion, follows directory links as the index does, and
keeps unreadable class-file headers associated with their unit. Each root is
indexed with its unit's entire search path, including the Kotlin library when
needed. Jars have no separate scan-specific class inventory.

## Failure behavior

An index failure records `unit stopped: cannot read the class-path index`,
with no verdict or closed-world facts from that unit; other units continue.
The unit has zero enumerated classes when enumeration failed. A stopped index
cannot prove a requested entry absent, so its failure takes precedence over
the absent-entry usage error. With complete indexes, absent entries still
exit 1.

Discovery continues to report junk files and misplaced class names. It no
longer filters them out of the search path seen by the index. If parsing such
a file stops the shared index, the unit stops too. The earlier test that
expected a good method's verdict beside junk now requires no rows and no
closed-world facts, while retaining both discovery diagnostics. This follows
the task's rule that the index's stop stops the unit; `docs/scan.md` section 2
documents it.

## Module validation on S1

The initial required foreground root Gradle warm-up exited 0. The claim
commit's hook passed t0: W13.1/180 s, C15.8, f1.84, judged 8.5/240 CPU s,
Q4/1; all steps ok.

Before the repair, `ScanIndexTest`'s three specified plants yielded two
failures: the directory's `p/module-info` and the jar's `META-INF/x/Sub`
were incorrectly accepted. The jar's `p/module-info` already agreed with
extract/check. Each plant is loaded independently with `URLClassLoader`, and
the no-subclass control is accepted with `p.Base` as a leaf constraint.

After the repair:

```
./gradlew -q -Pachates.t0=true :frontend:cli:test \
  --tests achates.cli.ScanIndexTest --tests achates.cli.ScanCommandTest \
  :frontend:scan:test
```

Exit 0: 23 CLI cases, zero failures/errors/skips; the unchanged scan-report
module's test task is up to date (14 cases). The seven index cases compare
scan's verdict, reasons, leaf constraints and cross-check with extract/check,
in both entry and all-method modes: the three plants, a genuine module
descriptor, the two manifest states of a versioned jar entry, and an index
failure beside a healthy build unit. Existing scan tests cover multiple roots,
build-unit isolation, determinism, the Kotlin platform search and malformed
ordinary classes.

The final foreground root Gradle warm-up also exited 0, after all source,
test and status edits; the final commit runs the hook's t0. No T1/T2 run,
gate, review request or Done line on S1: the operator
continues on lane T for the gate and the planned reviewer step. The reviewer
also checks every existing review set that runs scan, as M6-T2h requires.
