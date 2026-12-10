# M5-T9: an unfinished consumer at the CLI

2026-10-09, builder, base `07eef605` (`main` after M5-plan).
Implements `plan/M5-tasks.md`, M5-T9, and decision "M4-plan", item 3.

## Baseline

`rg -n 'NodeNotHandled|M4Nodes\.' --glob '*.java'` found no remaining
product use of the M4 guards outside their definitions in `frontend/ir`.
The checker, emitter and structurer now implement those constructs.
Thus a document cannot currently reproduce the old CLI stack trace through
those consumers. This is the case the task's first bullet asks to record.

Before changing the CLI, the hand-written document now kept at
`frontend/cli/src/test/resources/m5-t9/object.json` was tried with:

```sh
bin/achates check build/m5-t9/object.json --out build/m5-t9/manifest.json
bin/achates lean build/m5-t9/object.json --manifest build/m5-t9/manifest.json --out build/m5-t9/pkg
```

Both exited 0 with empty stderr: one accepted method and one modeled method.
The document declares `p.A` with the integer field `x`; `p.A#get()I` checks
its receiver, loads the field, and returns it. Its SHA-256 is
`ea883223da6cdab1133528005985625182ae68c42059e5260c34cbbb1b6b466d`.
The module test repeats this baseline with the actual commands.

## Picocli boundary and propagation

Inspected the pinned local picocli 4.7.7 API with `javap` and exercised its
exception dispatch in the module tests. `Main.commandLine()` installs an
`IExecutionExceptionHandler` on the command tree. Normal command execution
wraps an exception in `ExecutionException`, which passes the failed command
and its failure to that handler. The handler finds `NodeNotHandled` through
worker/consumer wrappers and prints the qualified command name and the
node's existing diagnostic, replacing Java regex `\R` line breaks with
spaces. It returns 2. Other failures retain picocli's default behavior.

`NodeFailures` is a package-private CLI helper. Cause chains are checked
by identity so cyclic causes terminate. No trusted source changes.
The scanner's per-class retry, package assembly's optional merge, and
checked extraction/checking/emission reports rethrow a node stop before
those fallbacks. Such a stop therefore does not become an ordinary method
result or a memoized failure. The extraction identity includes the helper.

The differential engine receives already emitted packages. `GoldenIr`
and `DiffUnits` check and emit IR before constructing its units. The
deferred unit preparation writes those modules and calls `LeanBuild.prepare`,
which builds the executable and checks its registry; it does not consume IR.
The engine and verification module therefore need no change for this task.

## Tests and their limits

Since current consumers no longer stop at M4 nodes, command-boundary tests
install an execution strategy that runs the real `M4Nodes.requireNone`
guard on the hand-written document, then uses picocli's normal exception
wrapper. This models a guard that a later trusted task adds without
changing trusted consumers or fixtures. It tests parsing, inherited
exception dispatch, command names, exit 2, empty stdout and one stderr line
for each of these commands:

- `check`, `lean`, `extract`, `diff`, `evidence`, `scan`, `near-miss`, `affected`;
- `jvm-run`, `run` (their object metadata uses checker classification);
- `fixtures golden`, `fixtures ir`, `fixtures lean`, `fixtures dump`.

Separate tests cover the actual checker/emitter baseline, a wrapped stop
whose diagnostic contains CRLF, U+0085 and U+2028, an unrelated failure,
a cyclic cause chain. There are 17 new test cases in total. The
command-boundary tests do not claim to
exercise a current missing-node branch inside a trusted consumer.

Acceptance output and the gate table are in `docs/runs/M5.md`.

The initial implementation also guarded generic differential callbacks.
That unnecessary engine change affected every differential result key,
selecting 11,414 methods in 1,164 units and requiring cold native builds
in this fresh worktree. The standalone smoke check passed all methods
and 570,015 rows in 2,032.568 s. Even with all results memoized, that
selection exceeded T0's budget; `--jobs 4` was slower (85.078 s).
Inspecting the actual CLI pipeline above showed why the engine additions
were outside the task's consumer paths. They and their two callback tests
were removed, with engine and verification files restored byte for byte
to the base. Budgets, profiles, input counts and comparisons were unchanged.

In that timing investigation, `Diff.runMethod` was found to generate object
input candidates through `JvmRunner.objectInput` before the result lookup,
even on a memo hit. `Worker.shape` already skips resending the same current
shape, and `RunShape.wire` memoizes its serialization. None of those APIs
was changed by this task.
