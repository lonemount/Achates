# M6-T1b: lane-T acceptance, 2026-10-19

## Merge and rule 5

The required initial checks printed nproc 4 and cpuset `0,2,4,6`.
`git merge-tree --write-tree main HEAD` named no conflict; `git merge main`
merged main's head `e63f2d49` into the branch as `2b0d20ea`, without a
resolution. No other timed command ran beside the acceptance commands.

Read `git diff main -- STATUS.md` after the merge. Its single hunk adds only
this branch's own implementation and reviewer-prerequisite records under
Tasks in progress. The header, task list, waiting lines and other tasks'
records are main's. No line main removed was restored by the union driver,
so there is nothing to remove. This reading is a commit of its own.

Before that commit, the required item 11 command ran once in the foreground:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0,
wall 5.696 s (quiet; warmed results). Log:
`build/m6-t1b-lane-t-rule5-item11.log`. The normal commit hook runs `make t0`.

The reviewer prerequisite is already committed at `8c81d120`; its record and
round-1 observations remain in `docs/reviews/M6-T1b.md`. The remaining lines
are module acceptance, R12, R6 and one foreground gate, in that order.
By decision "M6-runs", item 1 (a), and plan/M6-tasks.md, M6-W<n>, Members,
its affected deep is a stack's (M6-W1, with M6-T4b). No affected deep runs here.

## Acceptance on b28d08c9

Each command below ran in the foreground, alone, in the specified order. The
item 11 command before the rule 5 commit was also required before that commit;
the first row here is the separate command after the reading commit.

| Command | Exit | Wall s | Result |
|---|---|---|---|
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` | 0 | 0.493 | quiet, warmed results |
| `./gradlew -q :frontend:kotlin:test :frontend:own:test` | 0 | 0.662 | 15 Kotlin tests (10 ordinary, 5 gate), 423 ownership tests; no failures/errors/skips |
| `scripts/gate.sh --prove-t0-key && scripts/gate.sh --check-gradle-reads && scripts/gate.sh --prove-gradle-lock` | 1 | 182.949 | failed at the first command; the other two did not run |
| `bin/achates mutate --check-planting --one-per-path --tier quick` | 0 | 141.017 | all eight selected planting paths ok |
| `make gate` | 0 | 545.8 | all 121 check rows / 98 review sets ok; 19 memoized |

Logs are `build/m6-t1b-lane-t-{item11,module,r12,r6,gate}.log`.
The rule 5 commit's normal hook passed `make t0`: W8.1 s, C10.0 s,
factor 1.05, judged 9.4/240 CPU s, all rows ok. No hook was bypassed.

## R12: a fresh copy without history meets tests that archive history

The install comparison finished successfully; the test-copy phase reported:

```
5 tests completed, 1 failed
20 tests completed, 2 failed
Execution failed for task ':frontend:jvmrun:gateTest'.
Execution failed for task ':frontend:cli:gateTest'.
BUILD FAILED in 2m 41s
```

Before the helper removed the scratch copy, its JVM-runner XML was saved as
`docs/notes/m6-t1b-r12-ImmutableRoutesTest.xml`. It records
`ImmutableRoutesTest.initializationError`, from `setup` line 33 and `shell`
line 47:

```
fatal: not a valid object name: cdf3e972
 ==> expected: <0> but was: <128>
```

Reading the unchanged sources explains that failure:

- `scripts/gate.sh`, `scratch_make` (995–1013), makes its copy with `git init`
  and no objects or history. `gradle_scratch` (1045–1053) runs
  `./gradlew -q --no-build-cache cleanTest test` there, which includes the
  gate-tagged tests.
- `frontend/jvmrun/src/test/java/achates/jvmrun/ImmutableRoutesTest.java:33`
  archives `cdf3e972` during setup. That object exists in this worktree's real
  repository, and is absent from the helper's new repository.
- `frontend/cli/src/test/java/achates/cli/ImageRoutesTest.java:88` archives
  `4927fbcd1ea8c77e1fcd9a5d201abb47f2f2014a` from `mainRunner`, called by
  setup. `ToolImageRoutesTest.setup` calls that same setup. This is a second
  history dependency in the failed CLI gate task. The CLI XML finished just
  before the helper deleted its scratch copy and was not saved; attribution of
  its two failures to these setups is an inference, not a captured assertion.

`git diff main --` the helper and those test files is empty. No source under
`frontend/kotlin` or `frontend/own` appears in the captured failure. The later
ordinary gate's reports have zero failures/errors/skips: CLI 516 ordinary +
40 gate tests; JVM runner 180 ordinary + 8 gate tests. The module acceptance
and the gate both pass all 15 Kotlin and 423 ownership tests. This supports
the scratch-context diagnosis without rerunning R12 or running a main tier.

The standalone helper also printed:

```
scripts/gate.sh: line 113: /checkout-hash.identity: Permission denied
scripts/gate.sh: line 98: /records: Permission denied
```

`gradle_scratch` calls `memo_prepare` outside a supervised tier. That function
writes a step identity and START record through `CONTROL`, which is empty in
this standalone invocation. These diagnostics precede the Gradle failure;
they are recorded separately from the captured assertion.

R12 is **failed**, not a budget exception or the native-trace flake. Its two
later commands did not run, and it was not retried. Repairing the history
dependency belongs to an untrusted task: its sources are outside this role's
allowlist. No test, helper, key, fixture, comparison or hook was changed here.

## R6

The snapshot was
`6eef4fa04cb91f7a42063ba8f0d0935cac57b34b4c5ae37be25b54866117bb5f`.
Each selected plant reported `ok`:

| Plant | Path | Recorded stage / outcome |
|---|---|---|
| `rt-ishl-mask6` | replace-def, runtime | apply/build/suite:smoke; caught |
| `ir-break-outer` | ir-rewrite, structure | rewrite/diff:smoke; caught, 80 |
| `lean-exit-tag-swap` | lean-rewrite, emit | rewrite/diff:smoke; caught, 4 |
| `lift-drop-check-index` | java-patch, lift | apply/compile/dump; changed 648 |
| `own-off-alias-store-params-borrowed` | java-patch, own | apply/compile/dump; changed 17 |
| `emit-tuple-drop-this` | java-patch, emit | apply/compile/dump; changed 111 |
| `rt-jdk-abs-i-saturate` | replace-def, jdk | apply/build/suite:smoke; caught |
| `ir-reader-long-const-wraps-32` | java-patch, ir | apply/compile/dump; changed 141 |

The java-patch lines say `status=survived`: this command checks planting by
apply/compile/dump, as its `ok` and changed counts report. It is not a kill-rate
run. No mutation count, tier, path selection or profile was changed.

## One gate

The gate ran from 2026-10-19T16:04:10Z to 16:13:17Z on `b28d08c9`.
The cgroup printed cpuset `0,2,4,6`, quota `400000 100000`, memory
`7516192768` (7 GiB). Host load at start: `6.66 10.53 8.36`; read while
running at 16:07:00Z: `12.13 10.48 8.65`, and 16:11:16Z:
`12.57 11.69 9.64`; at end: `7.38 10.44 9.46`.

The complete table and probe readings are in
`docs/notes/m6-t1b-lane-t-gate-table.txt`, ending:

```
total ok wall=545.8 budget=600 limit=1800.0 C=1755.3 f=1.00 judged=1755.3 Q=4/1 S=2400.0
```

All 121 check rows / 98 review sets are ok (19 memoized). No set exceeded its
cap, no step was cancelled or ended by the limit, and the gate was not rerun.
All 1,910 IR documents and manifests and 9,870 Lean modules matched their
goldens. Evidence judged 12,312 methods, all pass, zero pending or failed.
The prerequisite's sets passed again: M5-T2a (36.8 CPU s), M5-T2c
(26.7 CPU s), M5-F4 (26.4 CPU s), M6-T1a (22.8 CPU s), and M6-T1b
(1.8 CPU s). Their files were not edited by this continuation.

## Handoff

M6-T1b remains under Tasks in progress because R12 failed. The round 1
source review is requested in `docs/reviews/M6-T1b.md`, with the open acceptance
blocker disclosed and the prerequisite's record and O1–O4 retained. The
continuation needs an untrusted repair and instructions for the remaining R12
acceptance. The completed gate is not rerun merely to refresh the record.
Its affected deep is a stack's (M6-W1, with M6-T4b); none ran here.

Before the final record commit, item 11 ran once again in the foreground
because this commit edits STATUS.md: exit 0, W0.456 s, quiet;
`build/m6-t1b-lane-t-final-item11.log`. The prerequisite's record from its
section heading through the end of the review file was compared with
`8c81d120` and is byte for byte unchanged. `git diff --check` passed.
