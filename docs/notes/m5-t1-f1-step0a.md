# M5-T1-f1 step 0a: fixture reason registration

Builder, 2026-10-10, branch `M5-T1-f1`, after step 0 round 3
(`9d2d8704`). This implements only step 0a of `plan/M5-tasks.md`.
Current main `bf7b6392` is already an ancestor through `c8e20eeb`, so
this session needed no merge.

`docs/fixture-format.md` section 6.1 and `ReasonCodes` now register
`VERIFIER_CHOICE` with evidence `none`, a cautious rule, as PLAN section 7
prescribes after plan change 4. The demo's M5 row also names the code.
`HeaderParserTest.theReasonTableMatchesTheDocument` checks both the evidence
mapping and the order of the two tables. The header parser and coverage
reader consume this shared registry; the lifter's implementation is step 1.

Acceptance, one foreground command from the worktree root:

```
./gradlew :frontend:fixture:test :frontend:coverage:test --console=plain
```

Result: **BUILD SUCCESSFUL**, exit 0, 4 m 54 s reported wall time;
35 actionable tasks (8 executed, 27 up-to-date). The test XML records
91 fixture tests and 34 coverage tests, all passing, zero failures,
errors or skips. `git diff --check` passes.

Initial foreground T0: exit 2 at the wall limit on the busy host. No
comparison failure was reported. The printed table was:

```
step                                  result       wall s  limit s  CPU s
content hash of the checkout           ok              3.6        -      -
lake build AchatesExec                 ok              0.2    171.7    0.0
gradle test (excluding deep, gate)      OVER LIMIT    167.6    167.7    0.9
total FAILED, wall-clock limit: W 180.2/180, C/f 112.6/120,
Q 200000/100000, f 1.00, host-load 25.33.
```

The total CPU includes the Gradle workers. This does not satisfy the
commit requirement. Before the retry, run rule 5's foreground warm-up
command `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
**PASS**, exit 0. The normal hook still has to pass. No budgets or
limits are changed.

After the warm-up and waiting for lower host load, the foreground T0
retry **passes**, exit 0: W 125.0/180 s, C/f 47.3/120 CPU s share,
Q 2, f 1.00. Every row is `ok`; 1,869 IR documents and manifests and
9,657 Lean modules equal their goldens. Smoke differential: 2,571/2,571
methods, 131,700 rows, zero mismatches or errors. Its full step table
is in `docs/runs/M5.md`. The commit's normal hook also runs T0.

No gate, as step 0a specifies. Steps 0b (test writer), 0c (architect),
then the trusted implementation, dry run, activation and review remain.
The overall task stays under Tasks in progress; it is not activated here.
