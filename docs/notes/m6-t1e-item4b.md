# M6-T1e, item 4 (b): merge the closed-tree consumers

2026-10-20, builder-trusted, lane L2 (cores 9,11). Merge parents:
`69aedeeda` (this branch) and `4375df17` (`main`, including the approved
closed-tree consumers). No gate; the task remains in progress.

## The resolutions and their rules

Four files conflict. Both approved texts remain in force:

- `MethodAnalysis`: a proved narrowing skips the ordinary downward class-flow
  refusal, but copies its operand's copy group, just like an ordinary reference
  copy. A field store still classifies its operands before the universal write,
  reads the field's nullable flag, and applies value-constructor rules 4 and 5.
  Its path uses the same field-step function as a read.
- `Heap`: both `Ref` and `Maybe` bindings supply a path. A root is followed only
  when the local has a valid view of that path; a dead sibling narrowing uses
  its local snapshot.
- `Flow`: moved roots are live only for path-following accesses, retaining the
  null snapshot as a separate live input for a maybe-null value.
- `Translator`: a moved value uses its root only for a path-following,
  definitely present access. Nullable call write-backs guard the whole present
  update by the snapshot; within that arm a node view reconstructs its original
  inductive case before updating the root.

These implement `docs/ownership.md` 3.1, 4 (Copy groups, null refinements,
universal write), 5.0 and 9 E1–E3; `docs/ir-spec.md` 3.3 and 6.1;
`docs/naming.md`, Closed class trees. No assumption word or comparison changes.

The Java SE 21 JVMS [6.5, checkcast](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.checkcast)
was inspected: a successful cast leaves the same reference on the stack,
including null. Combined with the approved IR's proof requirement for
`narrow: true`, this is why a narrowing preserves the copy group rather than
making an independent binding or refining nullness by itself.

## Rule 5

Read `git diff main -- STATUS.md` after the union merge: only this branch's
task records and its closed-blocker comment were added (38 lines before this
session's claim). No line that main removed was restored. A separate STATUS
commit records this reading after the merge commit.

## Validation and follow-ups

The foreground command logs and timing JSON are in
`build/m6-t1e-item4b/`; the small records are copied beside this note in
`m6-t1e-item4b/`. No command used a background launch.

| Command | Result | Wall seconds |
|---|---|---:|
| `./gradlew -q :frontend:ir:test :frontend:own:test :frontend:emit:test` | PASS: IR 181, own 444, emit 128; zero failures, errors or skips | 92.433 |
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` (once) | PASS; native trace 59/59, no known stop this time | 208.026 |
| `bin/achates fixtures build --out build/fixtures` | PASS: 1,919 built, 8 waiting parts, zero errors | 5.427 |
| `bin/achates fixtures golden` | PASS: 1,919 IR, 1,919 manifests and 9,915 Lean modules equal | 16.571 |
| `bin/achates mutate --check-planting --tier quick --only ir-swap-arms` (once) | exit 2, harness error, as below | 30.310 |

No golden moved. All active IR, manifests and emitted modules are identical
to the committed goldens, so the merge adds no changed header verdict or
stored evidence result to items 5 and 6. The previously recorded 31 evidence
files of the six reviewer sets still belong to item 6. Headers, reviewer pins,
catalog entries and stored evidence were not rewritten here.

### b03, for round 1

Generated the reviewer's documents from `review/M6-T4b/tools/docs4b.py` and
ran its `Judge4b` on b03 and b03c only, using the merged IR and checker.
Both validate, round-trip and are ACCEPT, reads `[a]`, writes `[]`,
returns `value`. b03 has `closed_world`; b03c has no tree operation and does
not. The reviewer's own `judge4b.py`, restricted to those two documents,
prints both recorded `M6-T1e` findings as **STALE**, with zero failures.
The original pins and findings are left for item 8's reviewer.

Both packages also emit and `lake build`, and their generated models run
with `a = {n: 7, w: [1]}` at k=0 and k=1. b03 gives -1 and 7;
b03c throws NPE and gives 7. All four saved outcomes were read back and
compared exactly (`b03-outcomes.log`). The temporary probe initially supplied
an unsupported `run --out`, then expected an object instead of the specified
exception-class string; those probe errors were corrected without changing
the product or rerunning the model inputs.

### ir-swap-arms, for round 1

The once-only command's exact line (`mutation.log`):

```text
planting ir-swap-arms                             FAILED: step=rewrite/diff:smoke status=harness error: diff:smoke, exit 1: tests/fixtures/review/M3-T1a/Guards.java:1: manifest-failed: javac: review.Guards#whileNull([I)I needs more than 1000000 statement judgements (a nest of loops is judged again for each pass of the loop around it) (docs/ownership.md section 1, "Limits"): no manifest (17.2 s)
```

Snapshot `de9ac54e40cbe8018f49cde22e45ac4e5cdb5a9b7d6fb9c58d6e63420514e13e`.
It is a harness error, not a catch. No limit was raised.

**Cause confirmed on the rewritten whileNull document.** A scratch copy of
`MethodAnalysis` prints just its first eight loop heads; the product is
unchanged and the scratch check uses the same million-statement limit.
`swap-cause.log` shows a period-two cycle in the normal ownership pass:

1. Head: `a = Ref(P(0))`, in the group holding `P(0)`. The exchanged null
   test lets the analysis continue down its null arm even for `Ref` (the
   existing transfer prunes only definitely-null values). The exchanged
   inner assignment joins `a` with null. The next head is `M(P(0))` in a
   separate group, while the slot-only group keeps `Ref(P(0))`.
2. Head: that `M(P(0))`. The null arm now refines `a` to `Null`; its following
   `check.nonnull` makes the back edge bottom. `next = in.join(bottom)`
   restores the original `Ref` head **and its original copy/slot group**.
3. Repeat until the unchanged limit refuses to produce a manifest.

Read against ownership 4, Copy groups: the finite-partition argument says
groups only split along loop passes. Here the back-edge transfer and the
iteration from `in` put the earlier group back together every second pass.
This is a failure to converge, not a large finite input or evidence that the
million-statement limit needs increasing. It is recorded for round 1;
this merge does not change either approved transfer rule to mask it.

During validation `main` advanced separately to `8d38f4aaf` (another task's
merge). This merge's actual second parent remains `4375df17`; its rule-5
reading is against that parent. Later changes on main are not union-driver
restorations and are not imported by copying their STATUS lines.

The first ordinary hook T0 reached the unchanged wall limit while Gradle's
CLI tests were progressing (the worker's elapsed time and CPU increased and
no test failure was emitted). W180.4/180 s, C252.3, f1.44,
judged174.5/120 CPU s, Q2/1, host load15.83. Its full table is
`m6-t1e-item4b/merge-commit.log`. This is the lane's progressing wall-limit
case: wait for low load and retry the ordinary hook, without bypassing it.
Subsequent hook results are recorded under item 4 (b) in `STATUS.md`.


The retry also reached the unchanged wall limit: W180.0/180 s, C247.9,
f1.00, judged247.9/120 CPU s, host load9.91; no test failure emitted.
At worker elapsed166.87 s its thread dump shows
`MutationPathSettingsTest.runCatalogRequiresRoot`, runnable while reading
its child. This is not recorded as a native-trace failure. The unchanged
CLI module tests are run to completion in the foreground before retrying
the ordinary hook; no test is skipped or given a larger limit.

Foreground CLI completion: `./gradlew -q -Pachates.t0=true :frontend:cli:test`
PASS, W201.907 s, 518 tests, zero failures/errors/skips. The ordinary
hook is retried with these successful test outputs; its T0 still decides.
