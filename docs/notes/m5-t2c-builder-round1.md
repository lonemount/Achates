# M5-T2c round-1 builder repairs

Scope: F1, F3 and B3 of `docs/reviews/M5-T2c.md`. No trusted code,
fixtures, evidence, waiting lines or review document changes.

## Writers (F1)

`Emitted.writeTo` creates `JdkExternal_Template.lean` with CREATE_NEW and
preserves any existing path, including an earlier generated template.
The CLI now passes its emission (after optional deterministic rewrites) to
that writer through the `LeanPackage.write` overload taking `Emitted`.
The overload filters unchanged module bytes first, retaining Lake's
incremental timestamps. Package roots, settings and imports are unchanged.

The map overload retains regeneration for tool-owned fixture output
(`GoldenIr.writeLean`) and differential packages. Those outputs must refresh
their templates as their source documents change. Tests cover this distinction,
a CLI write of a different document over an earlier generated template and a
user declaration, and unchanged bytes/timestamps on repeated writes.

## Generated imports (F3)

The import check accepts exact existing module names from the library root
`lean/AchatesExec.lean` and source tree `lean/AchatesExec/**/*.lean`, plus
the four package modules. `lean/lakefile.toml` declares this library separately
from AchatesProof and Conformance. A namespace prefix alone grants nothing.
The self-test admits all five JDK model modules and refuses a missing module,
a nonexistent descendant of Math, a lookalike prefix, AchatesProof and
Conformance. The matching `docs/testing.md` step description is updated.
The check still runs before memoized package builds; runtime contents and this
script remain in the existing build key.

## Ownership mutants (B3)

The four patches apply to the current parameter-list form of MethodAnalysis:

- `own-off-alias-args` omits the independence call entirely.
- `own-off-alias-args-both-written` omits only the clause-3b report.
- `own-alias-args-receiver-skipped` removes the receiver only from the refs
  supplied to independence for an instance callee. Static calls keep every
  ref, and effect propagation uses the original refs.
- `own-alias-args-read-only-rejected` adds the same reached-tree overlap
  rejection regardless of writes, with parameter types read from `params`.

The reviewer must refresh M3-T18's changed-lines pin after inspecting these
rebases. B2 belongs to the test writer; F2 and B1 to builder-trusted, followed
by round 2. This scoped repair does not activate fixtures or request review.

## Validation

All commands ran in the foreground. The generated-import self-test passed all
rows. `LeanCommandTest` passed 20 tests (15.305 s), including the preservation
regression (1.335 s); the final `LeanPackageTest` passed three tests, including
tool-owned template regeneration. Repository fast tests plus CLI install
(`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`) passed.

The real build check ran with
`BUILD_GENERATED_PATHS=tests/fixtures/review/M2-T1a/Calls2.java bash scripts/build-generated.sh build/m5-t2c-f3`:

```text
build of generated code: 1 package(s), 0 with a recorded pass, 1 built with no warning, each executable lists its registry
build of generated code: planted failures caught (a loop with no CCPO instance, a bottom that is not div), the good package accepted
```

The package's Funs imports `AchatesExec.Jdk.Math`. This exercises the repaired
script with real Lake as well as the self-test's five model modules and refusals.

`java mutation/RunCatalog.java --check-patches --only own-off-alias-args,own-off-alias-args-both-written,own-alias-args-receiver-skipped,own-alias-args-read-only-rejected`
passed (the named repairs only, no whole catalog rerun):

```text
own-off-alias-args                       applies, compiles, changed 33 (116 s)
own-off-alias-args-both-written          applies, compiles, changed 8 (81 s)
own-alias-args-receiver-skipped          applies, compiles, changed 9 (47 s)
own-alias-args-read-only-rejected        applies, compiles, changed 25 (37 s)
```

Foreground `make t0` passed 36.0/60 s. Goldens: all 1690 IR documents,
1690 manifests and 8730 Lean files equal. Affected smoke: 2571 methods,
131700 rows, all pass, zero mismatches/errors. No gate or review request in
this scoped repair; B2, F2/B1 and the reviewer's mutation pin update remain
the next owners' work.
```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.2        -        -
gradle test (excluding deep, gate)           ok                  1.4     56.1      0.7
install the achates command                  ok                  0.4     53.9      0.4
achates fixtures lint                        ok                  0.8     53.4      0.8
achates fixtures build (--affected)          ok                  3.4     52.6      3.7
achates fixtures list                        ok                  1.3     49.1      1.2
golden IR and Lean of the fixtures (--affected) ok                  3.7     47.7      4.4
lake build AchatesExec                       ok                  0.1     57.7      0.0
achates diff --affected --profile smoke      ok                 19.6     44.0     24.6
total                                        ok                 36.0     60.0
```
