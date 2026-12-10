# M5-diffmemo round 2: object inputs are part of the key

Builder, 2026-10-09, repairing round 1 on branch `M5-diffmemo`.

The review's F1 and F2 show that a hook deterministic in its seed within one
worker need not be a function of the classpath, seed and version strings.
The worker also holds class initialization and JVM-wide state and inherits
the caller's environment. The fixture-format requirement does not exclude
these hooks. No new guard or interpretation of that requirement is added.

`diff-result/5` retains the recipe dependencies of round 1. When
`MethodId.params()` contains an object type (including an instance receiver),
it first runs the original candidate loop and input generator and adds
`Hashes.lines(inputs)` to the key. Thus differences in the actual lines from
any source invalidate a comparison. Generation failure returns an error
before a stored result can be used. Methods with only scalar and array inputs
still look up their recipe before running the pure in-process generator.
Constructors with no object arguments also use this recipe path: their new
receiver is a result, not a generated input.

Both paths share the original generation code. Neither changes candidate
counts, seeds, selection, row order, pins, comparisons, storage conditions,
worker isolation or budgets. A hit skips the JVM and model comparison and
package preparation. Object hits still generate inputs, so they pay for
their workers; this is the cost of closing F1/F2 without assuming hook purity.

The builder-owned receiver test now requires 60 regenerated candidates on
each hit while forbidding both comparison sides. A regression changes only
candidate values under an unchanged recipe, requires a miss with different
lines, restores the original candidates and requires a hit, then forces
generation failure and requires an error rather than a hit. Existing tests
retain dependency invalidation and unchanged input-list assertions. The
review fixtures are untouched. Checks and timing records: `docs/runs/M5.md`.

All 50 differential tests and the unchanged review set pass. Full smoke
passes all 11,414 methods and 570,015 rows both cold and warm. The warm path
takes 30.767 s with all comparisons memoized, including object regeneration,
against the earlier line-keyed handoff's 162.087 s under another load.
One gate completed every reported check successfully, including the full
quick differential and evidence, but stopped only at its 600 s budget
(603.7 s); its cancelled sets and table are recorded, and it is not rerun.
Foreground T0 passes in 34.1/60 s, with all smoke comparisons memoized and
the required object inputs still regenerated (the smoke step takes 25.6 s).
