# M6-T2h round-2 repair

2026-10-21, builder, lane S2 (cores 16–19). Round 2 rejected the scanner on
F3, discovery ending the whole command at an unreadable directory, and F4,
`Path.normalize()` folding a parent segment across a symbolic link. This
repair follows `docs/ir-spec.md` 2.6's index rules and `docs/scan.md` section
2. No review set, fixture, golden or comparison changed.

## API and specification reading

`Files.walkFileTree` reports a path it cannot enter to `visitFileFailed`.
Returning `CONTINUE` preserves discovery of the other roots. Recording that
path alongside an unreadable class-file header assigns it to the deepest
already-discovered root that contains it, or to the class-path element when
there is no deeper root. `ClassPath.classes()` then encounters the same path
and supplies the unit stop required by the index rules. The read of a class
file can also fail after a successful visit, so discovery treats an
`IOException` from `Files.readAllBytes` the same way.

`Path.normalize()` is not a filesystem operation: it removes `..` without
considering whether the preceding name is a symbolic link. For a walked path
such as `s/link/../r1`, that changes the directory from `real/build/r1` to
`s/r1`. Root calculation, the plain-directory test and the displayed unit
name now use one lexical form that removes `.` names but retains `..` names.
The unit therefore searches and names the directory that the walk reached.

## Tests on lane S2

`ScanIndexTest` adds the three unreadable-directory layouts from F3 (one
build root, a plain unit and a link to a directory outside the class path) and
F4's parent segment across a link. Each runs entry and all-method modes. The
F3 cases require the report-writing exit, the index failure and either the
healthy root's unchanged facts or no facts from a stopped plain unit. F4
requires the three indexed classes, `UNSUPPORTED_TYPE`, and a unit name whose
real path is the discovered root.

The focused module command passed, exit 0: `ScanIndexTest` 15 cases and
`ScanCommandTest` 16 cases, with zero failures, errors or skips; the scan
module's 14 cases were up to date.

```
./gradlew -q -Pachates.t0=true :frontend:cli:test \
  --tests achates.cli.ScanIndexTest --tests achates.cli.ScanCommandTest \
  :frontend:scan:test :frontend:cli:installDist
```

The unchanged reviewer set then passed alone: all 48 checks, including U1,
U2, U3 and S1 in both modes; exit 0, wall 5.876 s, user 5.650 s, system
0.472 s. Nothing else in the set moved.

```
tests/fixtures/review/M6-T2h/run.sh
```

The required foreground root Gradle command passed before the repair commit,
exit 0 in 297.142 s, with no `MutationNativeTraceTest` stop. The ordinary
pre-commit hook's `make t0` passed for repair commit `d77aff80c`: `total ok`,
wall 21.9/180 s, C18.3, f1.75, judged10.4/240 CPU s, Q4/1. There was no known
stop. The follow-up root Gradle command before the request commit passed in
0.772 s.

No gate ran on this lane. The repair is handed to lane T for its gate, then
the reviewer performs round 3, the last round before `rejected (three
rounds)`.
