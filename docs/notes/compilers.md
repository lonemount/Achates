# The fixture compilers: ECJ and kotlinc in the build, and the M2-S1 trial (M2-T4, 2026-10-01)

## How they run

`frontend/fixture` (`Compilers`, `CompileCache`) runs the pinned artifacts inside the build's own JVM: `javac` from the JDK
(`javax.tools`), ECJ 3.46.100 (`org.eclipse.jdt.core.compiler.batch.BatchCompiler`), kotlinc 2.4.20 (`K2JVMCompiler` from
`kotlin-compiler-embeddable`), all through `gradle/libs.versions.toml`. Flags: `docs/fixture-format.md` section 5. kotlinc compiles
are serialized by a lock (global compiler state); javac and ECJ compile four at a time. Every compile is memoized per file under
`$ACHATES_CACHE/compile/` (decision "M2-T4", item 2): 119 variants cold in 4.8 s, from the store in 0.6 s.

## The trial for M2-S1

Done in a scratch copy of the branch (`git archive`, a fresh `git init`) with `**Milestone:** M2` in `STATUS.md` and the coverage
step stubbed (`bin/achates coverage` replaced by `true`; M2-T8 is not merged). Commands: `achates fixtures build --out
build/fixtures`, `achates fixtures golden --update`, `make gate`. No golden was copied back.

**1. The M1 lifter against the ECJ variants.** All 51 ecj variants of M1's fixtures lift: 0 refused methods, 119 IR documents and 595
Lean modules written, the build's 119 units all built. `achates diff --method all --profile quick` over everything, ecj
included: `1189 method(s) in 123 unit(s): 1189 pass, 0 fail, 0 not modeled, 0 error(s); 308809 row(s), 0 mismatch(es)`.

**2. ECJ variants that differ from javac's in IR** (the `compiler` field aside): 5 of 51, all harmless and all javac/ECJ choices
of code, not lifter defects:

| fixture | ECJ's code | javac's code |
|---|---|---|
| `spec/BoolLogic`, `spec/ConstInlined` | folds `a & 0`, `a & 1`, `a \| 0` inside boolean returns (`toBool(0)`, `toBool(a)`) | keeps `iand` / `ior` with the constant |
| `spec/StackDup` | no local for `x = k * 3` when it is used once as a stack value (`dup`) | stores it in `x` first |
| `spec/ArithNested` | evaluates `x + 1` where it is used | stores `t1 := x + 1` first |
| `spec/LocalsWide` | no store for the last, unused local `v259` (a dead store is dropped) | keeps it |

The other 46 are equal to javac's IR, byte for byte except the `compiler` field. M1's coverage tokens that need the javac shapes
(for example `iinc` forms) are met by javac alone; M2-T8's table counts compilers per token.

**3. Gate steps under the M2 line**, after the goldens:

- Failing: `review fixtures: M1-T2` only, on `FrameTop` (the JVM says `VerifyError`, the lifter lifts it): M2-T1c's verifier rule.
  Expected; it also cancelled `diff` and `review fixtures: M1-T6` in the gate, so those were run apart (`diff`: above; M1-T6 was
  not run under the M2 line).
- Passing: lint, build, list, golden, the keyword check, check-promise, check-roles, lake, the other review fixtures, the
  gradle build, the generated code (833 package files), conformance quick, determinism (`119 IR document(s) and 833 package
  file(s) identical in two runs`). The cold gate took 376 s with the failure (limit 600 s).
- A separate failure, at M1 and M2 alike: `tests/fixtures/review/M1-T1d/run.sh` calls `achates extract` without `--compiler` on
  a class path that is a temporary directory (line 90), which `extract` now refuses. The fix is one word (`--compiler javac`) in a
  reviewer path (`tests/fixtures/review/**`); `STATUS.md` "Needs a human" asks for it. Until then `make gate` is red on this branch
  at that one step.

kotlinc was not part of the trial: M1 has no Kotlin fixture, and the build has no Kotlin file to compile before M2-F7. Its unit
tests (`CompilersTest`) compile a source through it and run the result against `kotlin-stdlib`.
