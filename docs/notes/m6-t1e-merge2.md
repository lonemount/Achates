# M6-T1e item 10: second merge preflight and continuation

2026-10-20, builder-trusted, lane T. Starting branch head:
`4a6149ad275e2ee112270b4ad0b8d1d1d699bc76` (round 2 approved).
Main: `73f28f544561469d8c8d6d324fc762ad8cbf9f28`.
The worktree was clean before the preflight.

## Prerequisite and lane

The required first-parent check finds:

```text
d4c290b15 Merge M6-T1b
```

The lane matches every required resource:

```text
nproc: 4
cpuset.cpus.effective: 0,2,4,6
memory.max: 12884901888
cpu.max: 400000 100000
```

Initial `/proc/loadavg`: `2.80 4.85 5.48 3/1387 237`.
The container process listing showed no other test, gate or deep command.
No timed tier was started before this preflight.

## Exact preflight

`git merge-tree --write-tree --name-only HEAD main`, exit **1**:

```text
415aac2c475d2d01406252c62f4c970345f71dfa
plan/M6-tasks.md
tests/fixtures/review/M4-T3b/run.sh
tests/fixtures/review/M4-T3b/tools/index3b.py
tests/fixtures/review/M5-F3b/expected/changed-lines.sha256

Auto-merging STATUS.md
Auto-merging docs/decisions.md
Auto-merging docs/ownership.md
Auto-merging frontend/own/src/main/java/achates/own/TypeClasses.java
Auto-merging mutation/catalog.toml
Auto-merging plan/M6-tasks.md
CONFLICT (content): Merge conflict in plan/M6-tasks.md
Auto-merging tests/fixtures/CATALOG.md
Auto-merging tests/fixtures/review/M3-T18/README.md
Auto-merging tests/fixtures/review/M4-T3b/README.md
Auto-merging tests/fixtures/review/M4-T3b/run.sh
CONFLICT (content): Merge conflict in tests/fixtures/review/M4-T3b/run.sh
Auto-merging tests/fixtures/review/M4-T3b/tools/index3b.py
CONFLICT (content): Merge conflict in tests/fixtures/review/M4-T3b/tools/index3b.py
Auto-merging tests/fixtures/review/M5-F3b/expected/changed-lines.sha256
CONFLICT (content): Merge conflict in tests/fixtures/review/M5-F3b/expected/changed-lines.sha256
Auto-merging tests/fixtures/review/M5-F3b/expected/patches.tsv
Auto-merging tests/fixtures/review/M5-T2c/README.md
```

## Stop and remaining work

All four conflicted files are outside `agents/paths.toml`'s
`builder-trusted` allowlist. The plan file belongs to the architect;
the three review-set files belong to the reviewer. The person's item-10
continuation says an out-of-role conflict stops the merge, recorded.
`plan/M6-tasks.md`, "Every task", R10 (a), requires a merge split or an
ordinary port by the role owning the files.

No `git merge main` was started, no index conflict was created, and no hunk
was resolved. The automatic merge-tree result above is diagnostic only;
its files were not checked out. The approved branch implementation and the
round-2 review remain unchanged.

Next: split the merge by role, then repeat item 10's preflight on the
resulting branch. Only after a permitted merge: rule 5's separate STATUS
reading/commit, module tests, fixture build, every golden read by its rule,
and every patch's `git apply --check`; items 6 to 8 for anything moved.
Item 11's gate and affected deep remain pending. Neither was run, and the
task remains under Tasks in progress. No file in `docs/reviews/` or
`docs/runs/` was edited.

Only this note and this task's STATUS sub-bullet are changed. The required
foreground root Gradle warm-up and the ordinary pre-commit T0 hook decide
this record commit; their results follow below.

## Record validation

After the STATUS edit, the exact required command ran once in the foreground:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

PASS, exit 0, W4.770 s (shell user1.699 s, sys1.266 s), no test failure or
native-trace stop. Output: `build/m6-t1e-merge2/warmup.log`.
An initial attempt to invoke `/usr/bin/time` exited 127 because that binary
is absent; it never launched Gradle. Bash's builtin `time` measured the
single actual invocation above.

`git diff --check` passed. The ordinary hook is not bypassed.

Explicit foreground `make t0`: PASS, exit 0, every step ok; Gradle memoized,
1,255 valid fixture files, no affected fixture or differential result.
W12.9/60 s, limit180 s; C9.4/f1.01, judged9.2/240 CPU s, Q4/1.
Log: `build/m6-t1e-merge2/t0.log`. Its table:

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  6.6        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  1.6    171.2      1.7
achates fixtures lint                        ok                  0.3    169.5      0.4
achates fixtures build (--affected)          ok                  0.4    169.2      0.6
achates fixtures list                        ok                  0.8    168.8      0.6
golden IR and Lean of the fixtures (--affected) ok                  0.4    167.9      0.6
lake build AchatesExec                       ok                  0.1    172.7      0.0
achates diff --affected --profile smoke      ok                  0.2    167.5      0.4
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      4.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.01
total ok wall=12.9 budget=60 limit=180.0 C=9.4 f=1.01 judged=9.2 Q=4/1 S=240.0
```

## Merge step (c), 2026-10-20: prerequisites committed, clean merge

Continuation on lane S2: nproc 4, cpuset `16-19`, cpu.max
`400000 100000`, memory.max `7516192768`; starting load
`7.07 7.33 6.37`. Starting HEAD `78b009d7d`; main remains
`73f28f544561469d8c8d6d324fc762ad8cbf9f28` and includes the
prerequisite merge `d4c290b15`.

Step (a) is committed as `aac20c477`, record `fe0a0b61b`; step (b)
as `519cd5410`, record `78b009d7d`. The three review files are still
main's exact blobs. Their branch versions remain in history for the
reviewer's step (d). The worktree was clean before this continuation.

`git merge-tree --write-tree --name-only HEAD main` exits 0 and prints only:

```text
20f2eb903dc43a7ae95f036e35d6f8ea23c6d9cd
```

`git merge --no-commit main` then succeeds without a conflict;
`git write-tree` gives the same tree and `git ls-files -u` is empty.
There are **no conflicted hunks and no manual resolutions** to enumerate.
The automatic `TypeClasses` merge keeps the value-format name guard in
both the plain-class and closed-tree-node paths (ownership sections 3
and 3.1), including the branch's node-name tests. Main's reason-detail
sanitization is retained, as are this branch's copy groups, nullable
boundaries and ascending loop heads (ownership sections 4, 5, 5.0 and
5.1). No semantics, assumption vocabulary or comparison is edited here.

Only the merge record and this task's STATUS claim are added to Git's
automatic tree. Before the merge commit: required foreground root
Gradle warm-up and explicit `make t0`, followed by the ordinary hook.
Rule 5 is recorded in a STATUS-only commit after the merge, followed
by the own module, fixture/golden and patch checks. No gate or affected
deep on S2; the task stays in progress for step (d), then item 11 on T.

The required foreground warm-up passed, exit 0, W364.845 s:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.
No test failure or native-trace stop was emitted. Log:
`build/m6-t1e-merge-step-c/merge-warmup.log`.

Explicit foreground `make t0` passed, exit 0, every step ok:
W68.5/180 s, C170.8/f1.00 = judged170.8/240 CPU s, Q4/1;
wall over the 60 s budget, CPU within its share. The affected check
compared 1,956 IR, 1,956 manifests and 10,108 Lean modules equal;
smoke passed all 14,340 methods / 686,033 rows, zero mismatches,
timeouts, crashes or errors (all memoized). No golden was written.
Log: `build/m6-t1e-merge-step-c/merge-t0.log`.
The unchanged ordinary commit hook still decides the merge commit.

### Merge and separate rule-5 commits

Merge commit `11dc3ec3a` has parents `78b009d7d` and `73f28f544`.
Its ordinary hook passed: W43.9/180 s, C129.2/f1.78,
judged72.5/240 CPU s, Q4/1; every step ok, all 14,340 smoke methods
passed, zero mismatches, timeouts, crashes or errors.

Read `git diff main -- STATUS.md` after the merge, main still at the
actual second parent. It has two insertions only: this branch's task
block (84 lines including the claim), and its closed-blocker comment
(2 lines). No main deletion was restored; nothing needs removal.
Commit `9cfa0cbcf` records that reading in **STATUS.md alone**.
The required foreground root Gradle command after that STATUS edit
passed, exit 0, W284.354 s, no native-trace stop. Its explicit T0
passed (W11.4 s, C/f26.1/240 CPU s, f1.00); that T0 used the memoized
Gradle result while the warm-up was running. The warm-up finished
before the commit's ordinary hook, which passed: W10.8 s,
C13.5/f1.71, judged7.8/240 CPU s, Q4/1. Logs are under
`build/m6-t1e-merge-step-c/`, prefixed `rule5-`.

### Post-merge acceptance, after the separate rule-5 commit

All commands ran in the foreground, in this order, from the worktree root:

| Command | Result | Wall s |
|---|---|---:|
| `./gradlew -q :frontend:own:test` | exit 0; 450 tests, zero failures/errors/skips | 1.889 |
| `bin/achates fixtures build --out build/fixtures` | exit 0; 2,043 built, 89 waiting parts, zero errors | 2.254 |
| `bin/achates fixtures golden` | exit 0; 1,956 IR, 1,956 manifests, 10,108 Lean modules equal; none missing or failing | 2.922 |
| artifact provenance and every root `git apply --check` | exit 0; all 103 Java patches apply | 0.278 |

Logs and timings: `build/m6-t1e-merge-step-c/{own,fixtures-build,golden,audit}.log`
and `validation.json`. No golden was written or updated.

**Every golden's provenance.** Of the 15,976 tracked golden/evidence
files, 15,663 equal main's complete blob (and mode). The other **313**
are each named in [goldens-vs-main.tsv](m6-t1e-merge2/goldens-vs-main.tsv),
with main's blob, the merged blob and the approved rule. Every one of
those merged blobs is exactly its pre-merge branch blob at `78b009d7d`:
56 evidence, 11 IR, 190 Lean, 56 manifests. They are the already
reviewed KN4/E1-E3 changes, repaired coverage examples and independent
test-writer parts; round 2 is approved. No golden or stored result
combines new content from both parents. The working expected tree
also equals the committed tree. Thus this merge introduces no new
golden or stored-result change for item 6.

**Every patch.** [patches.tsv](m6-t1e-merge2/patches.tsv) names all
103 catalog `java-patch` entries, exactly the set of
`mutation/patches/*.patch`, with each root `git apply --check` exit 0.
No patch was edited here; no new stale patch needs item 7.

### Step (d) handoff

The reviewer's three files still equal main's bytes:
`review/M4-T3b/run.sh`, `review/M4-T3b/tools/index3b.py` and
`review/M5-F3b/expected/changed-lines.sha256` (paths under
`tests/fixtures/`). Their branch versions remain at `fe0a0b61b`, as
step (b) recorded. Bringing them to the merged branch is step (d),
never a builder-trusted edit.

The automatic merge also combines the review sets' `M4-T3b/README.md`,
`M5-F3b/expected/patches.tsv`, `M3-T18/README.md` and `M5-T2c/README.md`.
`M5-F3b/README.md` itself keeps the pre-merge branch's bytes, including
its KN4 seven-port note; it is not one of the three main-byte files.
The combined patch table takes main's
`lift-const-d4-all-fields-not-fixed` / `Lifter.java` row, **7 added /
3 deleted** (the pre-merge branch had 9/5). Its branch-specific KN4
rows remain: `own-jdk-copyof-result-shares-source` 8/2,
`own-statics-array-write-allowed` 6/1,
`own-statics-array-write-local-alias-missed` 5/1 and
`own-statics-pass-writer-allowed` 3/2, each on `MethodAnalysis.java`.
These carried pins and the three main-byte files are for the reviewer's
step (d) before item 11; they are not re-pinned by this session.

The task stays in progress, with round-2 approval unchanged. Step (c)
is complete; step (d) is next. Item 11's gate and affected deep remain
on lane T after it. No gate, deep, review request, fixture/header edit,
promise edit or manual trusted-code resolution in this continuation.
The final STATUS edit is followed by the required foreground root
warm-up, explicit T0 and ordinary commit hook, recorded below.

After the final STATUS edit, the exact required foreground root Gradle
command passed, exit 0, W0.798 s. No failure or native-trace stop.
Log: `build/m6-t1e-merge-step-c/final-warmup.log`.

Final explicit foreground `make t0` passed, exit 0, every step ok:
W11.0/180 s, C13.7/f1.76, judged7.7/240 CPU s, Q4/1.
No fixture or differential result affected by these records.
Log: `build/m6-t1e-merge-step-c/final-t0.log`.
The hand edits pass `git diff --check`; the ordinary hook decides
the final record commit, without bypass or raised limit.

The handoff byte check confirms `M5-F3b/README.md` equals the
pre-merge branch, as corrected above. The record-only correction's
foreground root warm-up passed (W0.804 s), then explicit T0 passed
(W11.0 s, C13.7/f1.77, judged7.7/240 CPU s). Logs:
`build/m6-t1e-merge-step-c/record-correction-{warmup,t0}.log`.
