# M5-T2-f1: GeneratedMemoryTest compatibility with J4

Builder step, 2026-10-20, on `dc329d00`, lane T: nproc 4,
cpuset 0,2,4,6. No gate in this step; the builder-trusted continuation
runs it before the Done line and review request.

`GeneratedMemoryTest`'s whole-world control now accepts a bare
`OutOfMemoryError`, or a `LiftFailure` for which `internal()` is true and
`getCause()` is an `OutOfMemoryError`. Every other `LiftFailure` is rethrown.
The existing assertion still fails if the whole-world lift returns, and
other throwable types still escape. No other part of the test changed.

Local API inspection: `LiftFailure.internal(id, message, cause)` preserves
the supplied cause and sets `internal()` to true; its public constructors
set it to false. `AnalysisThread.run` wraps a worker's `VirtualMachineError`
with that factory and the error as its immediate cause. This is the J4
form documented in `docs/ir-spec.md` L41. The control reads neither a
message nor a deeper cause chain.

Validation, sequentially in the foreground:

- `./gradlew :frontend:cli:gateTest --tests 'achates.cli.GeneratedMemoryTest.manyChunksFitSmallHeapAndTheOldWholeWorldDoesNot' --console=plain`:
  exit 0, 7.034 s wall; JUnit reports 1 test, 0 failures, 0 errors,
  0 skipped, test time 2.456 s.
- `./gradlew build --continue`: exit 0, 315.784 s wall; 187 actionable
  tasks, 2 executed, 185 up to date. All gate-only test tasks included;
  CLI gate tests: 40 tests, 0 failures, 0 errors, 0 skipped, including
  all three `GeneratedMemoryTest` methods. CLI regular tests: 517 tests,
  0 failures, 0 errors, 0 skipped. Other modules' tests were up to date.
- `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
  exit 0, 0.593 s wall (decision M4-S3, item 11, before the first commit).
- The commit must pass the hook's `make t0`.

Shell timings measure elapsed time; shell CPU timings exclude the Gradle
daemon. These commands are scoped Gradle checks, not a T1 or T2 tier.

Kept output and timings in `docs/notes/m5-t2-f1/`:
`compatibility-memory-test.log.gz` (the targeted test's JUnit XML too),
`compatibility-build.log.gz` (the CLI gate tests' JUnit totals too), and
`compatibility-root-gradle.log.gz`.
