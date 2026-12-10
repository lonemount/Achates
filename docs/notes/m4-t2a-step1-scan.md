# M4-T2a step 1: scanner inventory and M4's complete index

Builder-trusted, 2026-10-07, after the reviewer merged main in
`20678e0a` (main `01a7e8ba`) and prior-session notes were committed in
`69467403`. **Stopped before the step-1 product commit. Owner: builder,
on this branch, for `frontend/cli` and its scanner class-path adapter.**

## Reproduction and source inspection

The candidate changed both no-dialect lifter entry points to M4,
implemented decision M4-S2 item 13's exception-name restriction, added
13 JVM-backed lift tests, and regenerated the allowed active goldens.
The exact lift/structure acceptance passed. Mandatory `make t0` then
reported `223 tests completed, 1 failed` before exhausting its time
slice. This is a substantive failure, not a budget-only run.

The completed `ScanCommandTest` XML names
`aFileThatIsNotAClassOrIsNotWhereItsNameSaysIsAFailureAndTheRestIsScanned`.
It compiles `p.B`, writes non-class text to `q/Junk.class`, and copies
`p/B.class` to `q/Moved.class`. Expected: two discovery failures and
an accepted `p.B#two()I` row. Actual: three failures; the additional
failure is attached to `p.B`:

```
q.Junk: the class file cannot be read: Unsupported class file major version 29472
```

Sources read: `docs/scan.md` section 2,
`frontend/cli/src/main/java/achates/cli/Scanner.java`
(`classesOfDirectory`, `scanUnit`),
`frontend/cli/src/test/java/achates/cli/ScanCommandTest.java`
(the named test), and `docs/notes/scan-leaf-m4-t7b.md`.

The documentation distinguishes a non-class or misplaced file (report
it and scan the rest) from a real class file with an unreadable header
(stop the whole unit). `classesOfDirectory` implements that distinction:
it excludes the junk and misplaced files from `Unit.classes`, while
retaining unreadable files with CAFEBABE class-file magic. However,
`scanUnit` constructs `ClassPath.of(u.path())` from the unfiltered roots.
Its initial parsing loop checks only `u.classes()`. M4's whole-class-path
index enumerates the raw roots again and rediscovers the excluded junk;
the class-by-class retry uses the same raw path and fails `p.B` again.

This is a scanner/class-path inventory mismatch, not a stale test
expectation. The builder repair must preserve the documented discovery
exclusions, while retaining every genuine class of the unit, including
unselected/unreachable classes and unreadable class files with class-file
magic. Do not weaken the trusted index, hide subclasses during retries,
or loosen the test. Neither the scanner nor its test is in the
builder-trusted allowlist; neither was changed here.

## Candidate validation

All commands were run in the foreground. Local logs are under `build/`
(not committed); the material results are recorded here for the next
session and for triage to transfer into `docs/runs/M4.md`, which this
role cannot edit.

| Command | Result |
| --- | --- |
| `bin/achates fixtures build --out build/fixtures` | 992 built, 1,422 waiting parts, 946 compilation-cache hits, zero errors |
| `bin/achates fixtures golden --update` | 992 IR documents, 992 manifests, 4,960 Lean modules; 201 changed files in 49 allowed active pairs; no new file or evidence result |
| `./gradlew :frontend:lift:test :frontend:structure:test --console=plain` | PASS, 41 s; 446 lift + 305 structure tests; no failures/errors/skips; structure reused its successful exact-source result |
| `make t0` with the candidate | FAIL, 60.4/60 s, with the completed scanner assertion above |
| `make t0` after restoring the entire step | PASS, 6.7/60 s; fast Gradle reused the successful exact-source result; no affected fixture/result |

The candidate's t0 table:

| Step | Result | Seconds | Budget | CPU | Factor |
| --- | --- | ---: | ---: | ---: | --- |
| content hash of the checkout | ok | 1.1 | - | - | - |
| gradle test (excluding deep, gate) | OVER BUDGET, with 1 completed test failure | 58.3 | 58.3 | 0.0 | - |
| lake build AchatesExec | ok | 0.1 | 58.8 | 0.0 | - |
| total | FAILED, over budget | 60.4 | 60.0 | - | - |

The restored-tree t0 table:

| Step | Result | Seconds | Budget | CPU |
| --- | --- | ---: | ---: | ---: |
| content hash of the checkout | ok | 1.3 | - | - |
| gradle test (excluding deep, gate) | ok (memoized) | 0.0 | - | - |
| install the achates command | ok | 1.3 | 57.6 | 1.0 |
| achates fixtures lint | ok | 0.5 | 56.3 | 0.8 |
| achates fixtures build (--affected) | ok | 0.6 | 55.7 | 0.9 |
| achates fixtures list | ok | 0.7 | 55.1 | 1.0 |
| golden IR and Lean of the fixtures (--affected) | ok | 0.6 | 54.3 | 0.9 |
| lake build AchatesExec | ok | 0.1 | 58.6 | 0.0 |
| achates diff --affected --profile smoke | ok | 0.3 | 53.6 | 0.5 |
| total | ok | 6.7 | 60.0 | - |

The full attempted pair/method/construct list is in
`docs/notes/lift-m4-calls.md`, under "Attempted step-1 default switch and
active-golden list". Exception-name sources and cases are in
`docs/notes/m4-exception-names.md`.

## Stop and continuation

Following M4-T2a's stop rule, all attempted step-1 source, spec, module
test and golden changes were restored. No change from the failing step
is committed as product code. The inherited call/index implementation
remains available through explicit M4; the default is still M3.

The unapplied `docs/notes/m4-t2a-step1-candidate.patch` preserves those
changes against `69467403`, including the new module test.
`git apply --check` passes on the restored tree. After the builder
repair, a builder-trusted session repeats step 1: reapply the source/test
candidate as appropriate, rebuild/regenerate and inspect the goldens,
run acceptance and t0, and commit only when they pass. Do not assume
the saved goldens remain current after intervening changes.

Then the independent test-writer step 2 and reviewer step 3, followed
by step 4's scoped evidence/gate and round-1 review, remain required.
No activation or Done/waiting-line change was made. No new gate or deep
run was started at this step-1 stop; they belong to the later steps.
