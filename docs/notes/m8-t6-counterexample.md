# M8-T6: `achates counterexample`, what was inspected and how it was checked

Task: `plan/M8-tasks.md`, "M8-T6". The command is `frontend/cli`'s `CounterexampleCommand` (units, options, exit codes) over `Counterexample` (inputs and comparison). `docs/testing.md`, section 2.2, "The counterexample helper", is the user's text.

## What was read in the existing code, and what follows from it

- `Unit.prepared()` (the built model: executable and registry) is package-private in `achates.diff`; only `Diff` calls it. A command outside the package cannot build a unit's model without running `Diff`. `Diff` keeps at most `MethodResult.KEPT` (20) mismatches, draws its own inputs from the profile (a file of inputs cannot be given) and memoizes the whole result. So the command cannot be `Diff` with a different `Sides`: it is its own small loop (`Counterexample.compare`: the same `Verdict.of` and monitor rule as `Diff.compute`), and `DiffUnits` and `CorpusUnits` hand out the builder of each unit's model by unit name (`preparers`; four lines each).
- Nothing under `frontend/diff/` or `DiffCommand` or `LeanBuild` was touched: those paths are `Affected.DIFF_TOOL` (every fixture is affected by a change to them, which puts t0 over its budget), and `Diff.toolHash` is the hash of `Diff`'s class (every memo key moves with it). `DiffUnits` and `CorpusUnits` are in neither list; the hook is a field and a `put`. The hook's tier run: `achates diff --affected --profile smoke` selected nothing.
- The input lines are `DiffInputs.lines(...)` with a profile made for the call, `new Profile("counterexample", 60, false, 0, count, true)`: the pins, the curated diagonals (60 at most, the cap of `quick`), no exhaustive part, then `count` random rows; the command takes the first `count` of them, so a smaller count is a prefix of a larger. The profile is not one of the three of PLAN §10.2 and no tier uses it. The curated rows are diagonals (`InputGenerator.curated`), so `(MAX, MAX)` is an edge row of `add(II)I` (row 7) and `(MIN, -1)` is not.
- The model of a class-path method is `CorpusUnits.build("counterexample", compiler, path, List.of(method), out, 1)`: the pipeline of `eval-corpus` for one accepted method, the package in `<out>/c0000`. The printed package is a Lake package whose `lakefile.toml` names `lean/` by absolute path, so a copy of it without `.lake` builds anywhere (`--package`). With debug names in the class files the parameters are `a`, `b`; without them `p0`, `p1` (a test that edits the Lean must not assume one).
- Exit 1 must mean "an input was found": picocli's default for an exception thrown by `call()` is 1, so `call()` catches everything and returns 2.

## Checked by hand (worktree `M8-T6`, lane L2; the cache `build/ce-manual/cache`)

| command | result |
|---|---|
| `--method 'p.A#add(II)I' --class-path <classes of a 2-method class>` | exit 0, `no disagreement in 200 inputs` |
| the same with `--package` a copy whose `add` is `if p0 == MAX && p1 == MAX then 0 else iadd p0 p1` | exit 1, `row 7 mismatch: {"v":"achates-value/0.1","args":[2147483647,2147483647]}`, jvm `ok -2`, model `ok 0`, `1 disagreement(s) in 200 inputs` |
| the same copy with `--inputs` of two lines (the printed one and `[1,2]`) | exit 1, `row 1`, `1 disagreement(s) in 2 inputs`; the unchanged package: exit 0, `no disagreement in 2 inputs` |
| `--inputs` with a line of one argument | exit 2, `line 1: arity: args has 1 values, the signature has 2` |
| `--method 'p.A#nope(II)I'` | exit 2, the lifter's reason and `no model for p.A#nope(II)I on the class path` |
| `--class-path /nonexistent/dir` | exit 2, `class path element does not exist` |
| the fixture route: `spec.Arith#add(II)I` on `tests/fixtures/java/spec/Arith.java` | two units (javac, ecj), both exit 0 |
| `spec.ArithKt#add(II)I` on `tests/fixtures/kotlin/spec/Arith.kt` | kotlinc unit, exit 0 |
| `spec.ArrInt#store([III)V --count 30` (an array parameter, a written post-state) | javac and ecj units, exit 0 |

The tests: `CounterexampleTest` (14 tests, `fast`, the two sides replaced by functions, no Lean; 2.1 s) and `CounterexampleModelTest` (`gate`, one test: a jar's model built by `lake`, a copy of its package edited, 5.7 s). Not tested automatically: the fixture route against Lean, because `DiffUnits` writes its packages to `build/fixtures-lean/` under the root, the place the gate's `diff` step builds in at the same time.
