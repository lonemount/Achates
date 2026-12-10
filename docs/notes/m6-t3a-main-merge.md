# M6-T3a: merge of main and lane-T continuation (2026-10-19)

The sections through “Remaining continuation” record the first session,
stopped on lane S2. The lane-T continuation below supersedes that pending
state without changing either staged specification resolution.

Builder-trusted continuation of `plan/M6-tasks.md`, “Order”, item 4.2.
The architect's port is already committed (`4d71b6b7`, recorded at
`0c53e6f0`). Main includes the approved metadata text. This session ran
`git merge --no-commit --no-ff main`, resolved the two conflicted files,
and staged them. The merge has **not been committed**:

- `HEAD`: `0c53e6f07f8fdc307aa93d97bc47d8b8a0e24152`.
- `MERGE_HEAD`: `edf3e1acc4d7bd242d5a35db514e1502646020c9`.
- Lane in this container: cpuset `16-19`, nproc 4, quota `400000 100000`.

The preflight `git merge-tree --write-tree main HEAD` named only
`docs/ir-spec.md` and `docs/ownership.md` as conflicts. Both plan files
equal main after the merge. No new API or specification rule was
introduced; the inputs are the two approved texts, including the
companion text's round-2 repair `d87a59db`.

## Resolution map

Each entry describes one original conflict region. A script split each
original conflicted file at its conflict markers and compared the
intervening bytes with the resolved file: all text outside the four IR
and five ownership regions is byte-identical to the automatic merge.
The staged role-path check passed; only the two spec files differed
from Git's automatic merge before the stop record was written.

| Region | Resolution |
|---|---|
| IR section 4 | Retain the marker/companion meaning paragraphs and main's flags/JVM meaning paragraphs verbatim, separated by a blank line. |
| IR L40 / section 6a | Retain the entire L40 marker rule, followed by main's entire metadata section 6a, verbatim. |
| IR V-TYP-1 / V-FLAG-1 | Retain the branch's V-TYP-1 marker exception and main's V-FLAG-1 flag-placement rule. V-MARK-1 still requires both flags false on a marker. |
| IR V-CLS-1 / V-CLS-2 | Retain main's V-CLS-1 boolean flags and the branch's V-CLS-2 class-set rule over ordinary parameters. |
| Ownership initial state | Retain main's nullable/unflagged bindings and copy groups, changing only “A reference parameter” to “An ordinary reference parameter” so the absent marker remains excluded. |
| Ownership call sites / use | Retain the branch's ordinary-parameter argument/position paragraph and main's nullable-boundary use rule. |
| Ownership call result | Retain main's allocation event, nullable result binding and group; replace “An accepted callee” with “A callee in S*”, preserving callable marker helpers. |
| Ownership rule table | Retain main's `null-elements` and `nonnull-params` rows and the branch's `callee-models` row. |
| Ownership object-methods / section 6.2 | Retain the entire branch object-methods text, followed by main's entire fixture inventory section 6.2, verbatim. |

These implement the already approved IR 2.3, 4, L38, L40, 6a, V-TYP-1,
V-FLAG-1, V-CLS-1/2 and 10e, and ownership 4, 5, 5.0, 5.1, 6, 6.2 and 8;
PLAN sections 3, 4 (D12), 6 and 7 are their parent contracts. The limited
review must read the eventual merge commit's resolutions alone, as
“Order” item 4.2 requires. No such commit exists to request yet.

## Completed validation and observed failure

Commands ran in the foreground. Logs are in
`docs/notes/m6-t3a-main-merge/`.

1. Required one-off post-merge warm-up:
   `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.
   **PASS, exit 0**, wall 408.904 s (`warm.log`). XML results after this
   command: IR 164 tests, emitter 121, CLI 503, zero failures, errors or
   skips. The shell time's user/sys fields account for the launcher,
   not the Gradle daemon's full CPU; no tier CPU claim is made from them.
2. `./gradlew -q :frontend:ir:test`: **PASS, exit 0**, wall 1.013 s
   (`ir.log`); the IR test result from the warm-up remained current.
3. Additional `bash tests/fixtures/review/M6-T3a/run.sh .`:
   **FAIL, exit 1**, wall 7.218 s (`companion-acceptance.log`). Its diff
   contains two JVM error-message lines: the unnamed-module hash
   `0x6842775d` becomes `0x6f79caec`, and loader hash `@768debd` becomes
   `@387c703b`. The rest of those lines is equal. The script reports
   the example and all nine patches parse/apply/violate their own row,
   the Lean name matches, KD4 remains ten rejected entries/zero accepted,
   all other probe lines match, and product verdicts remain 34 accepted /
   118 rejected. This is an unresolved reviewer-owned pin discrepancy;
   no fixture was edited and no comparison was relaxed.
4. First ordinary merge commit attempt:
   `git commit -m 'M6: spec: merge main and preserve both approved Kotlin texts'`.
   Its normal pre-commit **T0 FAILED at the wall-clock limit**, and Git
   created no commit. Exact table in `commit-hook.log`: wall 180.3 s /
   limit 180; Gradle OVER LIMIT at 174.8 s; raw C296.3, f1.69,
   judged174.8 / S240 CPU s, Q4/1, final host load2.48. The background
   Lean step completed. The hook reran CLI tests after the successful
   warm-up; its reason was not investigated or repaired in this task.

The person's continuation explicitly says an outside-task hook failure
stops this session (2026-10-17 evening instruction). The limit failure
was recorded under this task in STATUS; no second hook, retry, bypass,
budget change or further test was attempted. The resolved merge and
stop records are staged but uncommitted because that hook rejected the
only commit attempt.

## Remaining continuation

The text's original lane-T gate passed on `e36a506f`, and remains in
`docs/notes/m6-t3a-lane-t/`; it was not rerun on this editing lane.
The builder's current merge brief calls for module tests and the hook.
The final operator merge gate must still pass.

After the hook blocker is handled through its owner, commit the resolved
merge normally. Then perform rule 5's STATUS cleanup **in a commit of
its own**: remove the 19 nonblank lines present in the merge-base STATUS
(`9ad4c4a1`) but removed by main and restored here by the union driver.
They are the old C1-S2-f4 gate header, the old M6-plan Done line, and the
old C1-host-note Done record with its subordinate lines. Remove the
branch's superseded top gate paragraph as well, retaining its result in
the historical Done entry and notes, so main's header stays first.
The current task's progress/stop line must be updated as work resumes.
The cleanup has not been applied here: there is no merge commit yet,
and the cleanup must be a separate commit.

The reviewer owns the two differing probe pins. Once the merge is
committed, write the limited resolution-review request with first line
`status: requested`, diff range `main...M6-T3a`, the merge commit's id,
and the resolution scope above. Preserve earlier reviews. The current
`docs/reviews/M6-T3a.md` approval still describes the prior text review,
not this pending merge. Do not claim the present continuation Done
until its required commits/checks are complete. Nothing was pushed.

## Lane-T continuation: preflight and required warm-up

The operator explicitly resumed this work on lane T on 2026-10-19.
Before any change, `nproc` returned 4, `taskset -pc $$` reported
`0,2,4,6`, and `/sys/fs/cgroup/cpuset.cpus.effective` was `0,2,4,6`.
`HEAD`, `MERGE_HEAD` and main remain the hashes recorded above; no
unmerged paths or unstaged tracked changes existed at the preflight.
The staged resolutions are unchanged, including these Git blob hashes:

- `docs/ir-spec.md`: `b1a9dc5f639436685b963e444235a452877d6860`.
- `docs/ownership.md`: `3db2d54a2c9d5159aa0b02e37c03a468fe8b7ba8`.

The required command ran once, in the foreground:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.
**PASS, exit 0, wall 143.953 s**; log `lane-t-warm.log` beside this note's
earlier logs. The IR, emitter and CLI XML totals are 164, 121 and 503
tests, respectively, with zero failures, errors or skips. Bash's user/sys
fields cover the launcher, not the daemon's CPU; they are not tier CPU
accounting. An initial attempt to use `/usr/bin/time` failed because that
program is absent, before Gradle was invoked; the single actual command
used Bash's `time` keyword.

The merge committed normally as
`754531dee64bf3f30ce78c28d3a5b936f05aa116`, with parents `0c53e6f0` and
`edf3e1ac`. Its ordinary pre-commit T0 **PASS, exit 0**, W20.1/180 s,
raw C53.9, f1.04, judged51.4/240 CPU s, Q4/1, every step ok. Both
specification blob hashes above still match the merge commit. The smoke
differential in that hook reports 14,170/14,170 methods, 678,810 rows,
zero mismatches, errors, timeouts or crashes; all results memoized.

Rule 5's STATUS reading is its own commit, `9383173af4cb4260175eb39dfbc56497a61e517f`.
`git diff main -- STATUS.md` was read, and exactly the 19 restored
nonblank lines identified above plus the superseded branch gate paragraph
were removed. The header prefix through the M6 task-list heading now equals
main's byte for byte. Its normal hook T0 **PASS, exit 0**, W7.5/180 s,
C/f6.6/240 CPU s, f1.00, Q4/1, every step ok.

The final continuation commit requests the limited resolution round in
`docs/reviews/M6-T3a.md`, with `status: requested`, range `main...M6-T3a`,
the merge id and all nine resolution regions. It preserves the four
earlier reviews and names the two module/loader identity-hash pin
discrepancies from the earlier additional probe run. No fixture, pin or
comparison changed; the extra set did not run again. STATUS moves this
continuation to Done, with the review and operator merge gate still due.
The request commit runs the normal hook again. No new `make gate` here,
by the explicit continuation instruction; the operator merge gate decides.

The exact completed hook tables follow (the final request hook runs after
this record). No new API or specification rule was introduced in this
continuation.

### Merge hook

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
gradle test (excluding deep, gate)           ok                  0.4    176.8      0.3
install the achates command                  ok                  0.1    175.8      0.1
achates fixtures lint                        ok                  0.2    175.7      0.3
achates fixtures build (--affected)          ok                  1.1    175.4      2.0
achates fixtures list                        ok                  0.4    174.3      0.5
golden IR and Lean of the fixtures (--affected) ok                  1.3    173.9      2.3
lake build AchatesExec                       ok                  0.1    177.8      0.0
achates diff --affected --profile smoke      ok                 12.5    172.5     43.2
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      4.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.04
total ok wall=20.1 budget=60 limit=180.0 C=53.9 f=1.04 judged=51.4 Q=4/1 S=240.0
```

### Separate STATUS cleanup hook

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.1    174.5      0.1
achates fixtures lint                        ok                  0.2    174.3      0.3
achates fixtures build (--affected)          ok                  0.3    174.1      0.5
achates fixtures list                        ok                  0.3    173.7      0.5
golden IR and Lean of the fixtures (--affected) ok                  0.3    173.3      0.5
lake build AchatesExec                       ok                  0.1    175.9      0.0
achates diff --affected --profile smoke      ok                  0.2    172.8      0.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      4.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   2.4  cpu   0.8  factor 1.00
total ok wall=7.5 budget=60 limit=180.0 C=6.6 f=1.00 judged=6.6 Q=4/1 S=240.0
```
