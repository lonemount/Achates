# M6-T2b: unsigned scalar models

Builder-trusted, 2026-10-20, lane S2 (effective CPUs `16-19`). Base
`4cf7bbbab`; rule text read from branch `M6-T2a`, approved through its
limited merge round at `18629b0a`. No plan, promise or fixture changes.

## 1. KU5 is approved: include K here

**Yes: KU5's part is in the approved v4.** The person's approval commit is
`2bc50bf2` (`Role: human`, 2026-10-14 19:09:12 -0700). The decision
"M6-P1" item 0.2 explicitly includes KU5's standard-library external models,
standing condition 2 and P2k; decision "M6-P1, the person's approval" item 10
confirms the dependency is satisfied. The lock's hashes match the current
five promise files (`make check-promise`, exit 0).

In particular, `soundness.md` section 5 defines an external to include a model
of a method of the pinned Kotlin standard library, names the pinned version
as the reference, and states the standard-library class identity conditions.
`assumptions.md` sections 1 and 3 supply those conditions. These are the
approved texts, despite the conditional DRAFT wording in their headers: the
headers themselves make the lock's matching hashes decide approval.

Thus this branch supplies all seven K models as well as the seven J models.
The later K activation still has its own dependencies. PLAN section 8's
optional extension to mention the library explicitly is not a prerequisite
(decision "M6-P1, the person's approval", item 3); no PLAN edit is made.

## 2. Pinned bytecode and Lean core inspected

Read the exact public methods with the pinned JDK's `javap -c -p`:
`java.lang.Integer`, `java.lang.Long`, and the four unsigned wrapper classes,
`kotlin.jvm.internal.Intrinsics`, `kotlin.UnsignedKt` in the installed
`kotlin-stdlib-2.4.20.jar`. The JDK is Temurin `21.0.12.1+1`; pins are
`versions.toml` and `lean/lean-toolchain`.

- Integer unsigned division/remainder zero-extend both operands into longs,
  execute `ldiv`/`lrem`, and narrow the result. Zero reaches the instruction's
  `ArithmeticException`. `toUnsignedLong` is `i2l; 4294967295L; land`.
- Long unsigned division/remainder use finite scalar branches, logical shifts
  and signed division with correction. Zero enters the signed division with
  a zero divisor. High-bit divisors take the other finite branch.
- Integer and Long unsigned comparisons add their sign-bit constant before
  the ordinary signed compare. Kotlin's helpers xor that bit, then call the
  corresponding signed Intrinsics compare. On the fixed-width carrier these
  express unsigned order, with the exact result -1, 0 or 1. Intrinsics' int
  compare itself is signed. Its long overload is not a new public model row.
- Each `constructor-impl` only loads and returns its argument. The byte and
  short model signatures are their descriptor-width carriers, `JByte` and
  `JShort`; scalar widening/narrowing at a call belongs to the pipeline.

Read Lean 4.34.1's source at
`src/lean/Init/Data/BitVec/Basic.lean` in the pinned toolchain:

| API | Source lines | Meaning used here |
|---|---:|---|
| `BitVec.udiv`, `Div` | 264–274 | `x.toNat / y.toNat`, returned at the same width; zero division in Lean is total, so the model must check zero first |
| `BitVec.umod`, `Mod` | 276–284 | `x.toNat % y.toNat`, returned at the same width; the model likewise checks zero first |
| `BitVec.ult` | 385 | unsigned order via `toNat` |
| `BitVec.slt` | 405 | signed order via `toInt` |
| `BitVec.setWidth`, `zeroExtend` | 494–501 | widening copies `toNat` with zero high bits, rather than sign extending |

The definitions directly implement the fourteen meanings of the approved IR
section 4 and the names/signatures of naming's "Unsigned boundaries and
external rows (M6)". All return `JResult`, have no heap write-back, and take
parameters in JVM order. All paths are finite and none returns `div`.

## 3. Sealing and the offline edge cells

Read `AchatesExec/Java/Sealed.lean` and `AchatesProof/SealedEquations.lean`:
`sealed def` generates the ordinary `.real`, opaque holder, public holder
projection and proved `@[csimp]` substitution. The equation generator adds
`_def` in `AchatesProof`. No hand-written substitution or additional global
assumption is needed.

The existing scanner already covers every definition directly in any
`Jdk.<Class>` namespace, including `Jdk.Kotlin`. Its exact expected count is
now **130 = 116 + 14**. The original seven kernel probes remain, with three
new probes for int unsigned division, long unsigned remainder and the narrow
Kotlin constructor. All ten require the kernel to stop at the public name
and reduce the corresponding `.real` application.

`AchatesProof/Unsigned.lean` compares the compiled public operations against
literal results from the reviewer's N1 table:

- Source: `18629b0a:tests/fixtures/review/M6-T2a/expected/probes.txt`.
- Source SHA-256: `5a756f0f16363bf15333ae65435733d26ed81e4b212eb24fbc17d53b86abf96c`.
- Extract just the 898 lines of form `edge <row>(<arguments>) = <result>`.
  Check argument order against the probe's 9-int and 11-long lists; group by
  exact row name, preserving order. Each division/remainder zero becomes the
  literal exception result; each successful signed carrier becomes
  `BitVec.ofInt` at the declared result width. This extraction was also checked
  against Python integer unsigned quotient/remainder and signed/unsigned order
  while preparing the literals; the committed tests contain the literal data.
- Seven J rows contribute 615 cells; the three K comparisons contribute 283.
  The resulting tests compare values directly, including comparison results
  of exactly -1, 0 or 1, without applying signum to the model result.
- The N1 cells include sign-boundary divided by unsigned maximum, maximum
  divided by itself, maximum modulo maximum minus one, both zero-divisor
  widths, comparison across the sign boundary and zero extension of negative
  int carriers. There is no build-time or startup read of the source table.
- The four constructors have equations for all carrier values, using the
  generated `_def` theorems, plus 32 compiled identity checks: the same 9-int
  and 11-long lists, and six boundary patterns each at byte/short widths.

This is an offline regression check of the models, not a new conformance
runner or an activation. The later conformance task compares running JVM
methods. No input count, profile, budget, cap, fixture or comparison rule moves.

## 4. S2 validation and lane-T handoff

Passed on S2:

- Before the claim commit, the required foreground
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` (exit 0).
- `make check-promise` (exit 0).
- `cd lean && lake build AchatesExec AchatesProof` (48 jobs, exit 0), including
  all 898 literal cells, constructor checks, equation/holder/substitution scans,
  all ten kernel probes, and the runtime's core-only import scan. The first
  build succeeded; after adding the three probes the changed scanner rebuilt
  successfully (15 s reported by Lake).
- `./gradlew -q -Pachates.t0=true :frontend:emit:test :frontend:emit:gateTest
  --tests achates.emit.JdkRunTest --tests achates.emit.JdkCallsTest
  --tests achates.emit.RuntimeNamesTest` (exit 0): 126 fast module tests,
  plus the generated-package JDK execution test, all pass. The relevant XML
  rows report JdkCallsTest 5, RuntimeNamesTest 3, JdkRunTest 1, no failures/errors.
- `./gradlew -q -Pachates.t0=true :frontend:cli:test
  --tests achates.cli.RuntimeImportsTest` (exit 0): one test, no failures/errors;
  it asks Lean for dependencies of every runtime module, including Kotlin.
- Forbidden-word scan of `AchatesExec.lean` and `AchatesExec/`: no matches;
  `git diff --check`: clean.

The claim's explicit `make t0` passed (wall 12.6 s; judged 8.9/240 CPU s),
and its pre-commit hook passed (wall 10.2 s; judged 7.4/240 CPU s).
The implementation commit's required root Gradle runs and t0 are recorded below.

**No gate or affected deep on S2.** Next is lane T, 12 GB, nothing timed beside
it: its gate and affected deep, recomputing the differential, conformance and
package-build results for the whole runtime, on this single runtime branch.
Keep the in-progress line and all waiting lines until that acceptance is
recorded; only then write the Done line and start the review. The review
request file is prepared with that validation prerequisite, as the task brief
requires. T1/T2 tables belong to the lane-T continuation's `docs/runs/M6.md`.

### Implementation pre-commit root run, occurrence 1

The required root command after the STATUS edit exited 1 after **4m57s**:
525 CLI tests, one failure, `MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate`.
Its ClassFiles missing-input probe stopped on an unnamed trace row:
`openat` flags 524288, fd 9, `file:///tmp/hsperfdata_agent/58914`.
The test's mutation self-test reported 1 failed check (exit 1 instead of 0).
The scoped model acceptance tests above still pass. The failure XML at the time was
`frontend/cli/build/test-results/test/TEST-achates.cli.MutateCommandTest.xml`;
a scratch copy of its failure text is `build/m6-t2b/root-gradle-failure.txt`.
No production/test/trace rule changes were made for this outside-task failure.
It is not the brief's narrowly named `MutationNativeTraceTest` exception.
The load just after the command was `4.36 6.10 4.46`.

The occurrence is recorded under this task's in-progress line. The root command
runs once after that STATUS edit as item 11 requires; the required t0 still
decides whether the handoff can be committed. An outside-task failure in t0
stops the session, without bypassing its hook.

### Required root run after recording occurrence 1

`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed, exit 0.
The CLI report has 525 tests and no failure/error, including the previously
failing mutation self-test. This is the once-required root command after the
STATUS edit recording occurrence 1. The first failure remains on the record;
no trace/test code or flags were changed, and no test was excluded.

### Implementation t0

`make t0` passed, exit 0, on the implementation and the recorded STATUS line.
All steps finished and passed. Wall **98.0 s**, limit 180.0 s; C 312.6 CPU s,
f 1.74, **judged 178.8 / share 240.0 CPU s**, Q4/1. Its wall is over the nominal
60 s budget; its judged CPU is within its share, so the tier reports `total ok`.
No rerun was needed. Log: `build/m6-t2b/t0-implementation.log`.

| Step | Result | Wall seconds | CPU seconds |
|---|---|---:|---:|
| Content hash | ok | 2.5 | — |
| Gradle fast tests | ok | 0.7 | 0.6 |
| CLI install | ok | 0.3 | 0.5 |
| Fixture lint | ok | 0.6 | 0.8 |
| Affected fixture build | ok | 1.8 | 3.3 |
| Fixture list | ok | 0.8 | 1.1 |
| Affected goldens | ok | 0.7 | 1.1 |
| AchatesExec build | ok | 0.1 | 0.0 |
| Affected smoke differential | ok | 85.6 | 294.7 |
| Gate shell accounting | ok | — | 10.2 |

The smoke differential recomputed **913 methods in 97 units, 43,574 rows**:
913 pass, 0 mismatches, no not-modeled/error rows, no timeouts, crashes or
batches stopped by a failure; 0 memoized. This is the mandatory t0's smoke
check, not lane T's gate or affected deep. The in-progress ready line stays;
Done is still for the lane-T continuation after its acceptance.

### Final handoff metadata check

Implementation commit `8d770ecd0` passed its pre-commit t0 too: wall 17.2 s,
C 24.7, f 1.78, judged 13.8/240 CPU s; all 913 smoke methods were memoized.
Log: `build/m6-t2b/commit-implementation.log`.

The final section check caught a STATUS editing mistake: the replacement had
matched the task's row in "M6 task list" and left its original claim in "Tasks
in progress". The correction restores the task-list row byte for byte from
base `4cf7bbbab` and puts readiness, acceptance and occurrence 1 under "Tasks
in progress". The Done section and waiting lines stay untouched. The check
now splits STATUS by section and asserts exactly one progress line and the
unchanged task-list row. No model or test changes follow their successful
acceptance. The once-required root command runs after this STATUS correction,
then explicit t0 and the commit hook, before handoff.

The required root command after the handoff metadata correction passed, exit 0.
The section-specific STATUS check passed: against base `4cf7bbbab`, the entire
file differs only by the one ready line inserted under Tasks in progress.

The metadata correction's explicit `make t0` passed: wall 10.6 s, C 13.4,
f 1.76, judged 7.6/240 CPU s, `total ok`. No runtime result is affected by
this correction. Log: `build/m6-t2b/t0-handoff.log`.
