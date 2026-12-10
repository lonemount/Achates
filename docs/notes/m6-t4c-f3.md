# M6-T4c: F3, the emitted spelling of closed-tree expressions

2026-10-23, builder-trusted, lane S1: nproc 4, cpuset `12-15`,
cpu.max `400000 100000`. Starting HEAD is the committed reviewer record
`8c93dd90fd8819f99975a5ab465da3d36ebe069f`; checked both the commit and
its reachability from HEAD before editing. The worktree started clean.

The operator chose the reviewer's first repair: naming states the bytes
the emitter writes. The standing-answer source is
[person-standing-answers.md](person-standing-answers.md), commit `8f20f80f`.
This is the text repair before the reviewer's check-7 step, not a new
review round or the activation. The existing review's first line remains
`status: approved`.

## Spelling inspected

Compared naming's "Closed class trees" and the review's "Sets after the
dry run", F3, with these existing emitter paths:

- `ObjectTypes.convert`, `wrap` and `test`: every unequal-type conversion
  and tag test in scope builds one inline `((match ...) : T)` expression;
  a node operand has the parenthesized inner match. Conversion payloads
  use `payload`, the outer present value uses `value`, and an unused
  pattern uses `_`. Cases follow the source node's variants; constructor
  indices in a rewrap belong to the destination node.
- `Translator.assign`: a statement value follows `let x := `, with the
  type still inside the expression. `expr` marks a test as non-atomic;
  `Text.arg` adds one more pair when `cond` uses it as a comparison
  operand or `MethodReturn` uses it as the sole `.ok` component.
- `Doc.Writer.line` and its `If`/`Done` branches: source-line comments
  follow the complete statement line, with exactly two preceding spaces;
  the condition's comment follows `then`. An absent line adds no comment.

The text now gives A-to-S and M-to-S injections, A and S tested as A,
and S-to-A and S-to-M projections using its existing m6-tree example.
Both tests are shown as an assignment value, a comparison operand and
the sole `.ok` argument. All six expressions give their types and exact
parentheses, and the comment placement is explicit. Their meaning is the
existing injection/test/projection rule. No inconsistent spelling for the
same case or emitted form outside that meaning was found in this reading.

Only naming and the session records change. The reviewer's check 7 is
next; the activation still waits. No gate is run by this step's brief.

## Foreground validation

| Command | Result | Wall seconds |
|---|---|---:|
| `./gradlew -q :frontend:emit:test` | pass, exit 0, quiet output | 5.705 |
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` | pass, exit 0, quiet output; once before the commit, M4-S3 item 11 | 0.962 |
| `make t0` | pass, exit 0, `total ok`; Gradle result memoized | 14.929 |

The emit command's output and timing are in
[m6-t4c-f3/emit-test.log](m6-t4c-f3/emit-test.log) and
[m6-t4c-f3/emit-test.time](m6-t4c-f3/emit-test.time).
Timing uses Bash's foreground `time`; `/usr/bin/time` is absent in this
container, so the first timing-wrapper invocation exited 127 before it
could start Gradle. The Gradle acceptance command itself ran once.

The root command's [output](m6-t4c-f3/item11.log),
[timing](m6-t4c-f3/item11.time) and
[start/end load](m6-t4c-f3/item11.load) are retained. T0's complete
[output/table](m6-t4c-f3/t0.log), [timing](m6-t4c-f3/t0.time) and
[start/end load](m6-t4c-f3/t0.load) are retained as well. Its tier wall is
13.9/180 seconds, C17.2/f1.67 = judged10.3/240 CPU seconds, Q4/1.
No limit end or MutationNativeTraceTest stop occurred. No changed file can
change a differential result. The ordinary hook's `make t0` still decides
the commit; it is not bypassed. No gate or review set was run in this step.
