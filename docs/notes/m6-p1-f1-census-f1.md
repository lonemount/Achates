# M6-P1-f1: parts-7/7b round-1 F1 repair

Builder, 2026-10-14; starting head `c6e92091`, lane S (slow cores
12–15, untimed). Scope: the census test only, as the reviewer requested
in `docs/reviews/M6-P1-f1.md`, F1. Parts 1–6 retain their approval.

`OutputConstructionTest` walks every main Java source in `jvmrun`,
`conformance`, `diff` and `verify`, including new files. It checks the
following rules before granting the existing stdout-construction exceptions:

- `ChildLines` belongs only to its defining construction and the Lean
  path of `BatchProcess.attempt`, after the JVM dispatch guard. The
  `BatchProcess` import is allowed, and all other main sources are scanned.
  The JVM attempt must still call `frames.read`.
- `getErrorStream` and `errorReader`, including method references, belong
  only to `BatchProcess`'s named drain thread and the exact stderr-to-drain
  call inside `EvidenceChannel.connect`. The rest of those files is scanned.
- `redirectOutput`, including method references, is forbidden except a
  direct `Redirect.DISCARD` or `Redirect.INHERIT` call.

The named-block helper balances braces while ignoring Java literals and
comments, and rejects a missing, ambiguous or unclosed scope. This
keeps the exception on the named block rather than the rest of its file.
The original stdout rule, named constructions, two jar-entry reads and
four declared Gradle source-directory inputs remain applicable.

The reviewer's unchanged whole set ran in the foreground:

```sh
bash tests/fixtures/review/M6-P1-f1-p7/run.sh .
```

**PASS, exit 0: 32 ok, 0 failed.** `reviewer.log` in
`m6-p1-f1-data/census-f1/` retains the complete output, including the
control C- and all seven compiled census plants. C0 (Worker) and C1
(JvmRunner), the required strengthened-test reds, both fail the census
with `ChildLines outside BatchProcess's Lean path`; so do C2 (a new
jvmrun file) and C3 (Harness). C4 fails the redirect rule; C5 and C6 fail
the stderr rule. The worker, JVM batch and held/killed reply checks all
pass. Every achates process and JvmRunner store in that script uses its
scratch directory. This is an untimed lane-S probe, not a cap record.

The module acceptance command, including gate-tagged cases and the
previously touched value module, uses a separate scratch store:

```sh
ACHATES_CACHE="$PWD/build/m6-p1-f1/census-f1/store-acceptance" \
  ./gradlew :frontend:verify:test :frontend:jvmrun:test \
  :frontend:conformance:test :frontend:diff:test :frontend:cli:test \
  :frontend:value:test --rerun-tasks --console=plain
```

**PASS, exit 0: 948 tests, no failures/errors/skips.** Gradle reports
3m27s and all 116 tasks executed. Normal/gate counts: verify 105/1,
jvmrun 175/8, conformance 209/4, diff 58/0, CLI 303/37, value 48/0.
The five named modules total 900 tests; value adds 48. `acceptance.log`
and `acceptance-summary.txt` retain the complete output and the JUnit
XML totals read immediately after acceptance, before T0. The XML counts
include all 50 gate-tagged tests. No tier budget or review-set cap is
judged by this untimed module command.

Ordinary foreground `make t0` **PASS first run, exit 0**: all rows ok,
W11.6/180 s, C/f13.9/240 CPU s, Q4/1/f1.00. Full output/table in
`m6-p1-f1-data/census-f1/t0.log`. The command used this container's own
unchanged `ACHATES_CACHE`; the normal commit hook enforces T0 again.

## Gate hand-off

The plan asks a new lane-T gate before this repaired head is declared
Done or requests round 2: `plan/M6-tasks.md`, **Every task**, requires
`make gate` once before Done/review, on lane T, and **Where it runs**
requires a slow-lane session with passing acceptance to commit
`M6-P1-f1 · ready for its gate on lane T` and end. There is no test-only
exception. The same provisions are on `M6-P1:plan/M6-tasks.md`; its
part-7b Acceptance also names the combined lane-T gate. The earlier
parts-7/7b gate at `b41dd0fd` remains its historical record.

No gate runs on lane S and no new review request is written here. The
operator continues on lane T, runs the gate, records its table in
`docs/runs/M6.md`, moves the task to Done, and requests round 2 of the
limited parts-7/7b review. The existing rejected round-1 verdict and
parts-1–6 approval remain intact. No trusted path is changed on this
branch, so no trusted-path review request or affected deep is triggered.
Ordinary `make t0` and the commit hook use this container's own
`ACHATES_CACHE=/cache/achates`, unchanged; no load wait or hook bypass.
