# M5-mutdeep-f2: T5's evidence-header setup repair

Builder, 2026-10-16, on `28d3a043`. No component changes after the
twenty-fourth note. Ordered step 1 passes: forced I6 has 491 fast and
17 gate-tagged tests, zero failures/errors/skips, no fill
(W264.142666/C264.199647); standalone self-test passes
(W16.538928/C44.298142).

The new step-1b series passes base T and T1–T4 exactly. Base T has nine
worker roots, zero red opens and T-fill 0. Its two Kotlin servers have
787 rows in 15 tasks, attributed to the two test workers, zero red and
zero unknown. The streaming `ServerRows` audit uses the built classifier.
Every completed comparison removes zero rows; T1 adds exactly one,
T2 six, T3 one, T4 none.

T5's forced Gradle run exits 1: the new temporary stand-in alone fails
before compiling its fixture. Its ACCEPT header incorrectly says
`evidence: none`. The saved XML reports:

```text
tests/fixtures/java/spec/Plant.java:7: evidence-mismatch: an ACCEPT has 'evidence: diff+monitor'
```

This is my setup defect, covered by the operator's standing clarification.
`docs/fixture-format.md` section 2 and section 6 require the evidence
kind. Only that field of the external stand-in becomes `diff+monitor`.
No assertion, guard, comparison, expected row, product source, existing
fixture or approved text changes. A private Java 21 setup probe extracts
the repaired literal and runs the same fixture-build command, with no
`--cache` option and its own empty store. It passes: one compiled class,
one judged method, zero errors. This is a setup probe, not a module-test
run. No plant source or class is committed.

The stopped series is retained, never resumed: T5 has a complete end row
with exit 1; T and GradleReading both stop, T-fill 0. Its failed Gradle
run has 492 fast tests (one failure) and 17 passing gate-tagged tests.
T6–W1, S bindings, K, acceptance lines, gate and route comparison have
not run. The source restoration digests verify and git status is clean.
After this separate repair-record commit, restart step 1b from base T
on one new commit, in a new series with Z1's empty stores. Step 1's
unchanged-component measurements remain records.

Evidence: `m5-mutdeep-f2-domain-data/n24-T5-evidence-setup-stop/` contains
logs/XML, command/timing records, exact comparisons, base's server audit,
source/plant digests and the repair probe. All six raw trace digests
verify after lossless compression; each run's 67 delegated copies
verifies after fresh extraction. T5 stopped before T's delegation judge;
its archive integrity is recorded, not a passing T judgment. The original
scratch is named in `scratch`; its plant sources stay there only.
