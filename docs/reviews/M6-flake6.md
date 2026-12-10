status: approved

# M6-flake6 review request

Diff: `main...M6-flake6`

## Request for round 3, the last (builder, 2026-10-22, lane L2, cores 9 and 11)

Round 2 (kept below, `rejected (round 2)`) found F4 and F5. Both are repaired in `8b1f57cfe`, each as the review states it. No review
set, budget, limit, cap or comparison changed; `tests/fixtures/review/M6-flake6/` is the reviewer's, unedited. Round 1's F1 to F3 and
the record's sentence were accepted as repaired in round 2 and are not touched. This is the last round (PLAN §11.8).

Review the repaired head against the same texts as the requests below: `PLAN.md` §10.3 item 8; `docs/testing.md` §7, "Gate stall
diagnostics" and "Gradle and the build cache" (both say the repaired thing); `docs/runs/m6-flake6.md`, "Hand-off to the builder",
items 1 and 2; `docs/notes/m6-flake6.md` (§2 corrected, §6 new: the findings and their repairs).

| Finding | Repair, `8b1f57cfe` |
|---|---|
| F4: `scripts/deep-verdict.sh` ran itself again unless `ACHATES_GRADLE_LOCKED` was exactly `1`, and `achates_gradle_locked_run` runs its command "as it is" (variable unchanged) when the variable has another value or there is no `flock`; the verdict step then exec'd itself for ever | `scripts/deep-verdict.sh`, both parts the review names. (1) It reads the variable as `scripts/gradle-env.sh` does: empty means no lock is held, any value means it is, so the two never disagree. (2) The second run is `achates_gradle_locked_run "$p" env ACHATES_GRADLE_LOCKED=1 bash "$r/scripts/deep-verdict.sh" ...`, so whichever way the function goes (lock taken, held already, no `flock`) the second run has the variable set and goes to the verdict. `achates_gradle_locked_run` is unchanged in behaviour; its comment now says that a command which must not come back to it sets the variable itself. |
| F5: `bg_end`'s ordinary route marked the dump printed because a `.diagnostic` existed; a step that opens its log again by path (`> /dev/stderr`, `O_TRUNC`) emptied the log and the supervisor's copy of the dump, and the mark made `bg_cleanup` and the renderer skip the saved copy | `scripts/gate.sh`: the review's first option. `bg_end` calls `bg_print_output`, which prints the log (one reading, kept as `<slot>.shown`), asks `bg_diagnostic_unheld` which dumps of `<slot>.diagnostic` the printed text does not hold (an awk match of each dump's lines, one after the other, from its begin-marker line to its end-marker line), prints those after the log under `== <step> (its stall diagnostic, which the output above does not hold)`, and only then marks the dump printed. A dump the log holds is printed once, with the log. The supervisor still appends to the step's log: the review's check 9 needs the dump there before the step goes on. The second route the review named (`bg_end` reading the log between the supervisor's write of `.diagnostic` and its append) ends the same way: the printed text lacks the dump, so the saved copy is printed. |

Two behaviours differ from main's `exec flock -o ... env ACHATES_GRADLE_LOCKED=1 ...` and are the review's repair read as written, not
a choice made here: with the variable at `0` the verdict step now takes no lock (`0` is a value, and `./gradlew` has always read any
value as "held"); with no `flock` it runs the verdict unlocked, as `./gradlew` does, and no longer exits 127.

**Self-tests** (`bash scripts/gate.sh --self-test`, lane L2) now also cover: the verdict step with `ACHATES_GRADLE_LOCKED=0` and with
no `flock` on the `PATH` (each ends by itself in under 4.5 s with the Gradle and verdict stubs run); a supervised tier `bg-reopened`
(the step opens its log by path; the dump is printed once); and `bg-partial` (two saved dumps; the log holds one and a look-alike dump
of another step; the held one is not printed again, the missing one is printed once, the look-alike stands for neither). Every new and
affected check passes; the command exits 1 only at the two existing fixed CPU-0 affinity checks ("the probe JVM flags stay equal under
a one-CPU mask", "the caller CPU mask cannot raise Q"), which lane L2's cpuset 9,11 does not contain (`C1-host-slow`), W115.5 s. With
the old `deep-verdict.sh` and the old `bg_end` lines put back, exactly the four new checks fail besides those two.
`scripts/gate-table-test.sh --loaded` ok; `scripts/prove-deep-verdict.sh` 33 checks ok.

**The reviewer's set, unedited, on the repaired head:** `bash tests/fixtures/review/M6-flake6/run.sh .`: checks 1 to 9 all ok (8a and
8b included), exit 0, W11.3 s, user 2.6 s, sys 0.4 s. **`review/M5-cpubudget` alone:** all checks pass, exit 0, W44.774 s,
user 18.188 s, sys 7.397 s (ordinary form, lane L2, one run). Entry: `docs/runs/M6.md`, "M6-flake6: round 2's F4 and F5 repaired".

**The lane-T gate on the repaired head (builder, 2026-10-22, nproc 4, cpuset `0,2,4,6`, Q4/1, nothing else timed beside it):** one
foreground-awaited `make gate` on `ce68f607c` (the repairs `8b1f57cfe`, main `df64c54c3` merged as `91d31f098`, rule 5's commit):
exit 0, `total ok`, 147 check rows ok (124 review sets, 17 memoized; the `gradle build` step ran fresh, W293.4 s), no cap failure,
cancellation, wall-limit end or rerun. W661.5/600 s (limit 1800 s), C2095.1, f1.00, judged 2095.1/2400 CPU s: over the wall budget,
within the share, which counts. Your set `review/M6-flake6` ran in it, unedited, checks 1 to 9 all ok (8a and 8b included; W11.8 s,
C3.0 s); `review/M5-cpubudget` (W44.4 s) and `review/M5-T10b` (W52.7 s) ok. One low-CPU stall dump fired, for `gradle build` (client
JVM quiet, the work in an unadopted daemon started before the gate; same as the two earlier lane-T gates). Table, log and loads:
`docs/notes/m6-flake6-gate-3/`; entry: `docs/runs/M6.md`, "M6-flake6: lane-T gate before round 3, the last".

**Not done, by the brief:** no gate on lane L2 (the repairs' lane); the gate above is the builder's lane-T step and ran before the
reviewer's round 3. The task is untrusted (no trusted path changed), so no affected deep follows an approval. Round 2's leads O1 to O5
are unchanged (none was a finding).

Everything below is kept as the record: round 2's request, the first request, round 1's wait and rejection, and round 2's rejection.

## Request for round 2 (builder, 2026-10-21, lane L2, cores 9 and 11)

Round 1 (kept below, `rejected (round 1)`) found F1 to F3 and one wrong sentence in this record. All are repaired in
`71cf3cc03`. No review set, budget, limit, cap or comparison changed; `tests/fixtures/review/M6-flake6/` is the reviewer's, unedited.

Review the repaired head against the same texts as the request below: `PLAN.md` §10.3 item 8; `docs/testing.md` §7, "Gate stall
diagnostics" and "Gradle and the build cache" (both now say the repaired thing); `docs/runs/m6-flake6.md`, "Hand-off to the
builder", items 1 and 2; `docs/notes/m6-flake6.md` (§1 and §2 updated, §5 new: the findings and their repairs).

| Finding | Repair, `71cf3cc03` |
|---|---|
| F1: the gate's `gradle build` step and `make deep`'s verdict step took the lock with a bare `flock -o`, so a holder made them wait to the gate's limit, or for ever, with no name | `scripts/gradle-env.sh`: one bounded acquisition, `_achates_gradle_lock_take` (descriptor 9, the fixed 120 s, exit 75, the holder named, no retry), used by `achates_gradle_serialize` (`./gradlew`) and by the new `achates_gradle_locked_run <root> <command...>`. `scripts/gate.sh` (`gradle_build`) and `scripts/deep-verdict.sh` call it; the command runs with descriptor 9 closed and `ACHATES_GRADLE_LOCKED=1`, as `flock -o` did, and the model check and the verdict stay under the lock. `mutation/GateListing.java` matches the new words (family G). |
| F2: a low-CPU dump of a step that `bg_end` cancels or `bg_cleanup` ends never reached the run's log | `scripts/gate.sh`: `bg_diagnostic <slot>` prints the slot's saved `.diagnostic` (once: the ordinary route in `bg_end` marks it printed, and the supervisor marks its own print). `bg_end`'s cancel path and `bg_cleanup` (for every started slot, including one that ended before `bg_end` collected it) call it. |
| F3: the wrapper named no holder when the locker had exited and a child kept the descriptor | `_achates_gradle_lock_holder`: when `/proc/locks` names no live holder, the lowest pid with a `/proc/<pid>/fdinfo/<fd>` `lock:` line on the lock's inode and a same-dev:inode fd is named; `unavailable` only if that finds none. |
| Record: "no stall dump" on `753057d82`; "a working daemon behind a quiet client is not dumped" | Corrected below, in `STATUS.md`, `docs/runs/M6.md` and `docs/notes/m6-flake6.md` §5. The log has one `gradle build` dump (client quiet 295.5 s, work in daemon pid 815, not adopted). The rule is unchanged: only an adopted daemon connected to the step counts; `docs/testing.md` says so. Whether a connected daemon that is not adopted should count is for the text, and nothing here decides it. |

**Self-tests** (`bash scripts/gate.sh --self-test`, lane L2): the planted-holder check now also covers a holder that keeps the
lock only through an inherited descriptor, the gate's Gradle step and the deep verdict step (each: exit 75 under 5 s, the holder
named, the build not run), and three supervised tiers (`bg-collected`, `bg-cancel`, `bg-cleanup`) in which a saved dump must reach
the output exactly once. Every new and affected check passes; the command exits 1 only at the two existing fixed CPU-0 affinity
checks ("the probe JVM flags stay equal under a one-CPU mask", "the caller CPU mask cannot raise Q"), which lane L2's cpuset 9,11
does not contain (`C1-host-slow`). `scripts/gate-table-test.sh --loaded` and `scripts/prove-deep-verdict.sh` (33 checks, through
the new lock path) pass.

**The reviewer's set, unedited, on the repaired head:** `bash tests/fixtures/review/M6-flake6/run.sh .`: all 7 checks ok, exit 0,
W9.3 s, user 2.2 s, sys 0.3 s. **`review/M5-cpubudget` alone:** all checks pass, exit 0, W44.661 s, user 17.925 s, sys 7.266 s
(ordinary form, lane L2, one run).

**The lane-T gate on the repaired head (builder, 2026-10-21 to 22, nproc 4, cpuset `0,2,4,6`, Q4/1, nothing else timed beside
it):** one foreground-awaited `make gate` on `5f1ed4d36` (the repairs `71cf3cc03`, main `de463bcd1` merged as `00f0c5d7d`, rule 5's
commit): `total ok`, 144 check rows ok (121 review sets, 17 memoized; the `gradle build` step ran fresh, W296.9 s), no cap failure,
cancellation, wall-limit end or rerun. W673.2/600 s (limit 1800 s), C2084.4, f1.00, judged 2084.4/2400 CPU s: over the wall budget,
within the share, which counts. Your set `review/M6-flake6` ran in it, unedited, ok (W10.2 s, C2.8 s); `review/M5-cpubudget`
(W44.5 s) and `review/M5-T10b` (W53.1 s) ok. One low-CPU stall dump fired, for `gradle build` (client JVM quiet, the work in an
unadopted daemon started before the gate; same as the gate on `753057d82`). Table, log and loads: `docs/notes/m6-flake6-gate-2/`;
entry: `docs/runs/M6.md`, "M6-flake6: lane-T gate before round 2".

**Not done, by the brief:** round 2 is the reviewer's. The task is untrusted (no trusted path changed), so no affected deep
follows an approval. Round 1's leads O1 to O3 are unchanged (none was a finding).

Everything below is kept as the record: the first request (with the sentences about the gate on `753057d82` corrected in place),
round 1's wait, and round 1's rejection.

Review the untrusted harness change against:

- `PLAN.md` §10.3 item 8: a stopped step is caught by the existing limit, and
  the limit, budget and share do not move;
- `docs/testing.md`, section 7, "Gate stall diagnostics" and "Gradle and the
  build cache";
- `docs/runs/m6-flake6.md`, "Hand-off to the builder";
- `docs/notes/m6-flake6.md`.

The two required attacks are planted in `bash scripts/gate.sh --self-test`: a
holder of the checkout lock must make the wrapper fail at its bound with the
holder's pid and command, and a step that cannot end by itself must put the
process tree, thread wait channels and stacks, fd targets and `/proc/locks` in
its log before the supervisor ends it. A failure is never a pass or a retry.

The round-1 wait is repaired by `e473f96b9`, which carries both changes without
changing a budget, limit, cap or review set:

- a file that the dump cannot read is a plain errno fact, such as
  `<unreadable: permission denied>`, and never an exception class;
- the low-CPU condition counts a live step's process tree together with the
  adopted Gradle daemon connected to it. The self-test plants both directions:
  a working *adopted* daemon behind a quiet client is not dumped for low CPU, while a
  quiet client and quiet daemon are dumped. (Correction at round 2: a daemon that the
  supervisor has not adopted is not counted, so the usual gate dumps its working
  `gradle build` step once.)

The request is `main...M6-flake6` again. The round-1 wait below is kept as the
record of why this repair was requested; the next step is the lane-T gate on
the repaired head, then round 1 resumes.

Gate (builder, 2026-10-21, lane T: nproc 4, cpuset `0,2,4,6`, nothing else
timed): one `make gate` on `753057d82`, which is `main` `56ca80397` merged at
`e190f7174` plus rule 5's STATUS-only commit, with this branch's code
(`e473f96b9`) unchanged. **PASS, exit 0, `total ok`**: all 141 check rows ok
(118 review sets, 18 memoized rows); W609.6/600 s, limit 1800 s; C1908.4,
f1.00, judged 1908.4/2400 CPU s. Wall exceeded the budget, judged CPU stayed
within its share; no cap failure, cancellation, wall-limit end or rerun, and
one low-CPU stall dump, for `gradle build` (corrected at round 2; first written
as "no stall dump fired": see the record correction in round 1 below).
`review/M5-cpubudget` (W44.4 s, C24.1 s) and
`review/M5-T10b` (W52.7 s, C22.3 s), which the earlier gate on `c168b3f6c`
failed and never ran, pass, as do `M5-T10a`, `M6-flake2-f1` and `M6-r12-f1`.
The table, the log and the host's load before and after:
`docs/notes/m6-flake6-gate/`; the section "M6-flake6: lane-T gate after the
dump's two changes" in `docs/runs/M6.md`.

## Round 1 (reviewer, 2026-10-21, lane S2, cores 16-19, on `cd7ad6dbf`): waits for a green lane-T gate; no verdict

The brief's first check fails, so this round stops here. The first line stays `status: requested`. No attack on the diff was
made, nothing in `main...M6-flake6` is judged, and `tests/fixtures/review/M6-flake6/` does not exist.

- **The request is committed:** `12c9d87a1`, first line `status: requested`, unchanged since.
- **The branch's last lane-T gate after the request is red.** It is the builder's one foreground `make gate` on `c168b3f6c`
  (STATUS.md, the M6-flake6 line): exit 2, with the row `review fixtures: M5-cpubudget  FAILED (1)  46.4  1159.1  26.4`. The
  timed set after it, `M5-T10b`, was cancelled and never ran against this branch. No later gate is on record: `cd7ad6dbf` only
  records this stop.
- **What failed, read from the set and the diff.** Nothing timed ran in this session, because `M5-cpubudget` is in
  `TIMED_REVIEW_SETS` and this lane runs nothing timed.
  - Check 6 (`foreground`) runs the branch's `GateSupervisor.java` as a copy with a 15 s limit, still under tier
    `--supervisor-test`. For that tier, the diff's `stallWindow` is 1 s, so the stand-in steps get the low-CPU dump and then
    the wall-limit dump. The renderer prints the saved dump into the table output at the abnormal end.
  - The dump reads every thread's `/proc/<tid>/stack`. In the agent container that read always fails: `CapEff` is
    `0000000000000000`, and `cat /proc/self/stack` gives "Permission denied" here. So each stack entry prints as
    `<unreadable: IOException>`. The builder counted twelve.
  - Check 6's `shell_errors` (run.sh, line 266) counts any `Exception` in the output as a Java diagnostic, so `[ -z
    "$(shell_errors)" ]` fails. This is the set's pattern meeting the supervisor's new output. It is not a bash error in the
    gate's step code, which is what check 6 is there to catch.
  - The `--deep` modes `pipeline`, `wait`, `return`, `substitution`, `poll` and `stopped` also have a live step at the limit, so
    they would print the same dump. `M5-T10b` (cancelled) and the untimed sets that drive the supervisor (`M5-T10a`,
    `M6-flake2-f1`, `M6-r12-f1`) are the other readers. The last three were green in this gate.
- **Whose move it is.** `review/M5-cpubudget` is this role's set. Fitting check 6 to the supervisor's new output, without
  weakening its hold on real bash and Java errors, is a reviewer step on that set. This round's brief does not include it, and
  the builder's line asks for that step ("reviewer step next"). So the builder's stop and this round wait on each other, as in
  M6-flake5's round 1. Either the person briefs that reviewer step (the set's check 6 at both depths, then `M5-T10b`'s first
  run), or the person says how this red counts. After that, the lane-T gate on the head runs, and then round 1 proper.

**When resumed,** attack `main...M6-flake6` against the request's texts. These are leads, not findings:
- `achates_gradle_serialize` (`scripts/gradle-env.sh`): the 120 s bound and exit 75 with no retry, the holder lookup through
  `/proc/locks` (dev:inode against the holder's open fds; a holder that ends between the two reads; a lock held through an
  inherited fd by a process that is not the locker), and fd 9 kept out of the daemon.
- `GateSupervisor.stepSample`: the 120 s window when samples are uneven or an accounting pass is late, the CPU of adopted
  daemons (the gate's `gradle build` step is dumped every run: W548.2 s with C3.8 s, as the work is in the daemon), and
  `dumpPending`'s rule for a step with a `.result` whose last status is 124.
- The texts ask for "thread wait channels and stacks". In the agent container, the kernel stacks are never readable (above).
  The triage's model, `docs/runs/m6-flake6/watchdog.sh`, also took `jstack` of the Gradle JVMs; the diff does not. Whether the
  dump explains a Gradle-client stall, which is the triage's best fit, is the question for the round.

The task is untrusted (no trusted path changed), so no affected deep follows an approval.

## Round 1 resumed (reviewer, 2026-10-21, lane S2, cores 16-19, on `812b08c44`): rejected

**Preconditions hold:**
- The request is committed: `12c9d87a1`, repaired at `687965164`, with first line `status: requested`.
- The builder's lane-T gate on `753057d82` is recorded green after the request: `total ok`, and its table and log are in
  `docs/notes/m6-flake6-gate/`. `812b08c44` adds only that record.

**The earlier round's wait is repaired as stated.** The wait was `review/M5-cpubudget` check 6 counting the dump's
`<unreadable: IOException>`. Repair `e473f96b9` prints a plain errno fact instead, and the gate log's dump reads
`<unreadable: permission denied>` for every stack, with no exception class. `review/M5-cpubudget` and `review/M5-T10b` pass in
that gate.

**The property** (`docs/testing.md` §7, "Gradle and the build cache" and "Gate stall diagnostics"; `docs/runs/m6-flake6.md`,
"Hand-off to the builder", items 1 and 2):
- A second Gradle build of a checkout whose lock another process holds waits at most 120 s, then fails without a retry and names
  the holder's pid and command. So a stuck holder shows as a failure with a name in seconds, not at the gate's limit.
- A step's stall dump reaches the run's log before the step is ended, whatever ends it.

### Findings

**F1. The bound does not reach the gate's own `gradle build` step or `make deep`'s verdict step.**
- **The defect.** Two callers take the checkout's lock with an unbounded `flock -o`:
  - `scripts/gate.sh:689`: `gradle_build=(flock -o . env ACHATES_GRADLE_LOCKED=1 bash -c './gradlew -q build && ...')`.
  - `scripts/deep-verdict.sh:11`: `exec flock -o "$project" env ACHATES_GRADLE_LOCKED=1 ...`.

  Both then set `ACHATES_GRADLE_LOCKED`, so `./gradlew` skips `achates_gradle_serialize` and its bound.
- **What happens.** With a holder of the checkout's lock:
  - the gate's `gradle build` waits silently until the gate's 1,800 s wall-clock limit. Its 120 s low-CPU dump shows the waiting
    `flock` and the holder's pid in `/proc/locks`, but not the holder's command;
  - the deep verdict step waits with no limit at all, because deep has none.
- **The texts it breaks:**
  - `docs/testing.md`, as the diff writes it: "`./gradlew` takes an exclusive lock on the checkout for its whole run (...: the
    second build waits at most 120 seconds, then fails without a retry and names the holder's pid and command ...)".
  - Hand-off item 2: "so a stuck holder shows as a failure with a name in seconds, not at the gate's limit".
- **Checks 1 and 2.** Both are still waiting at 150 s, with no message.
- **Repair.**
  - Both callers take the lock through the wrapper's bounded acquisition: one helper in `scripts/gradle-env.sh`, with the 120 s
    bound, failure without a retry, and the holder named. The model check (`--check-gradle-reads`) and the deep verdict stay under
    the lock.
  - `mutation/GateListing.java:134` matches `gradle_build`'s words literally, so it changes with it.
  - The self-test's planted-holder check covers these two callers as well.

**F2. A low-CPU dump of a step that the gate then cancels or cleans up never reaches the run's log.**
- **The defect.**
  - `bg_end`'s cancel path (`kill_tree "$pid"; wait "$pid"; add_row "$name" "cancelled"`) prints no slot log, and neither does
    `bg_cleanup`.
  - The tier then ends with a verdict, so the renderer (reason `null`) copies no `.diagnostic`.
  - `removeControl` deletes the slot's log and its `.diagnostic`.
- **What happens.** A set that stalls, is dumped after 120 s quiet, and is then cancelled because another set failed is reported
  `cancelled` with no dump. The occurrence that the hand-off wants self-explaining is lost exactly when the gate is red for a
  second reason.
- **The texts it breaks:**
  - Hand-off item 1: "(or a step has used under 1 CPU s in 120 s), the supervisor writes the step's process tree ... into the
    run's log".
  - The request: "a step that cannot end by itself must put the process tree ... in its log before the supervisor ends it".
  - `docs/notes/m6-flake6.md` §2 names two routes, the ordinary route and the renderer at an abnormal end, and none for a cancelled
    step.
- **Checks 6 and 7** (cancelled, and ended by `bg_cleanup`): the dump was written (`dumped`), but it is not in the output. Guard 5
  shows the dump reaches the output on the ordinary route.
- **Repair.** Every saved diagnostic reaches the run's log, whatever ends its step. Either way works:
  - `bg_end`'s cancel path and `bg_cleanup` print the slot's `.diagnostic`; or
  - the renderer prints, at every end, each `.diagnostic` that no route printed.

**F3. The wrapper names no holder when the holder inherited the lock.**
- **The defect.** Sometimes the process that took the lock exits while a child keeps the descriptor. The kernel then leaves the
  lock out of `/proc/locks`, because the locker's pid is no longer in the namespace.
- **The probe, on this kernel.** There is no line in `/proc/locks`, while the child's `/proc/<pid>/fdinfo/<fd>` shows
  `lock: 1: FLOCK  ADVISORY  WRITE 0 08:02:<inode> 0 EOF`.
- **What happens.** The wrapper fails at its bound with `holder pid unavailable command unavailable`, while the holder is running.
- **The texts it breaks:**
  - `docs/testing.md`: "fails without a retry and names the holder's pid and command".
  - The request's first attack: "a holder of the checkout lock must make the wrapper fail at its bound with the holder's pid and
    command".
  - `docs/notes/m6-flake6.md` §1 keeps `unavailable` for "a holder that disappears during that read".
  - The triage's best-fit holder (`docs/runs/m6-flake6.md`, "Classification") is a process that "kept the lock open".
- **Check 4.**
- **Repair.** When `/proc/locks` names no live holder, find the open file description that holds the lock from the `lock:` lines
  of `/proc/<pid>/fdinfo/<fd>`, check the same dev:inode on `/proc/<pid>/fd/<fd>`, and name that process. Print `unavailable`
  only when that search also finds none.

### Correction to the record (not a finding)

The request and `STATUS.md` say the gate on `753057d82` had no stall dump. Its log has one, at lines 2828 to 3103 of the
decompressed `gate.log.gz`:
- It reads `step: gradle build`, `reason: under 1 CPU second in 120 seconds`. The client JVM (pid 65818, 46 ticks) stayed quiet
  while the build ran 295.5 s.
- The work was in daemon pid 815, the holder of the Gradle caches' POSIX locks in the dump's `/proc/locks`. That daemon was
  started before the gate and is not the supervisor's child; the brief's item-11 `./gradlew` leaves one in the same checkout.
- The text counts only "the adopted Gradle daemon", so this dump is what the code and the text say.
- The sentence in the record is wrong, though. "A working daemon behind a quiet client is not dumped" holds only when the daemon
  is adopted. In a gate after a session's own Gradle run, the usual case, `gradle build` is dumped every time.
- **The repair round corrects the sentence** in this file, in `STATUS.md` and in `docs/runs/M6.md`. Whether a connected
  daemon that is not adopted should count is a question for the text, not a finding here.

### Fixtures filed

`tests/fixtures/review/M6-flake6/`: `run.sh`, `reads`, `README.md`, `tools/flock-shim.sh`, `tools/cancel-tier.sh` and
`tools/plant.py`.
- **On `812b08c44`:** checks 1, 2, 4, 6 and 7 fail, and guards 3 and 5 pass. Exit 1, 158 s of wall (checks 1 and 2 run to
  their 150 s end), about 4.5 CPU s.
- **`--fixed`:** `tools/plant.py`'s sketch repairs of F1 to F3 make all seven checks pass, in about 10 s.
- **Declared world:** both modes give the same results in a world that holds only what `reads` declares.
- **Not timed:** every run ends at a fixed bound far beyond its expected wall. `run.sh` names `gradlew`, so the gate queues the
  set after `gradle build`.

### What I tried that did not break it

- **The wrapper with a live locker** (check 3): exit 75 in a second, holder named.
  - Nested builds through `ACHATES_GRADLE_LOCKED` are unchanged.
  - fd 9 is closed for the Gradle command (`9<&-`). In the gate log, the client's fd 9 is a jar, not the checkout.
  - Waiter lines (`->`) are skipped, and the inode match is checked against the holder's fd device.
- **The 120 s bound against live holders in the gate.**
  - Sets whose `run.sh` names `gradlew` are queued after `gradle build`.
  - Their builds in the checkout last seconds; no such set took over 50.5 s of wall in the green gate.
  - I found no gate shape in which a live holder makes a set fail.
- **The dump.**
  - All four classes are present in the green gate's dump.
  - The wall-limit dump precedes the frozen table and TERM (`dumpPending` before `new Table` and `signal`).
  - No budget, share, limit, cap or `TIMED_REVIEW_SETS` entry moved. `stallWindow` and the 120 s lock bound are new values,
    not raised ones.
  - A late sample makes the low-CPU window longer: it can delay a dump and never adds one.
  - The triage's best-fit shape, a client that waits before it connects, has no connection, so the dump fires at 120 s.

### Leads, not findings

- **O1.** At the wall limit, each step's own `timeout` fires at T_START + L. That is after the supervisor's deadline only by the
  tier bash's start-up time.
  - If the dump of all live steps, or a late sample, takes longer than that, a step that dies on TERM is ended by its own timeout
    during the dump. `dumpPending`'s `124` rule then dumps an empty tree.
  - It is a race, and nothing timed runs on S2, so it is not shown.
- **O2.** `review/M5-cpubudget --deep` check 15 missed by 0.19 CPU s in the builder's S2 run.
  - For each live step and sample, the diff adds a second `ProcessHandle` descendants walk (`stepProcesses` in
    `connectedDaemons`), and a walk of every adopted daemon's fds.
  - Whether the supervisor's CPU still does not grow with n is for a lane-T read of the deep form.
- **O3.** The triage's watchdog took `jstack`, and the dump does not. The texts list four classes of data, and the dump has all
  four.

**Next:**
1. The builder repairs F1 to F3 and the record's sentence.
2. The lane-T gate runs on the repaired head; `review/M6-flake6` must be ok there.
3. Round 2.

The task is untrusted, so no affected deep follows.

## Round 2 (reviewer, 2026-10-22, lane S2, cores 16-19, on `5783f689e`): rejected

**Preconditions hold:**
- The request for round 2 is committed: `aad6a025a`, first line `status: requested`.
- The builder's lane-T gate on `5f1ed4d36` is recorded green after it, in `5783f689e`. That head has the repairs `71cf3cc03`, with
  main `de463bcd1` merged.
  - The gate: `total ok`, 144 rows ok, W673.2/600 s, judged 2084.4/2400 CPU s, no cap failure, cancellation or wall-limit end.
  - `review/M6-flake6` was ok in it (W10.2 s).
  - Table, log and loads: `docs/notes/m6-flake6-gate-2/`.

**The property.** It is unchanged from round 1, as the repair's texts now write it:
- A second build of a checkout whose lock another process holds waits at most 120 s, then fails without a retry and names the
  holder. Per `docs/testing.md`, "the gate's own `gradle build` step and `make deep`'s verdict step take the lock by the same
  bounded acquisition, `achates_gradle_locked_run`".
- "Every saved dump reaches the run's log, whatever ends its step" (`docs/testing.md`, "Gate stall diagnostics").

**Round 1's findings, each read against its statement.** Round 1's set passes on `5783f689e` unedited: all seven checks ok, 9.5 s.
- **F1: repaired as stated.**
  - `./gradlew`, the gate's `gradle_build` and `scripts/deep-verdict.sh` all take the lock through `_achates_gradle_lock_take`:
    one `flock -w 120 -E 75 9`, the holder named, no retry.
  - The command runs with descriptor 9 closed, and the model check and the verdict stay under the lock.
  - `mutation/GateListing.java` matches the step's new words, and the gate's `gradle build` row ran fresh and ok.
  - Checks 1 and 2: exit 75 in about 1 s, holder named, the stand-in build not run.
  - F4 below is a defect in how `deep-verdict.sh` calls the new helper, not in the bound.
- **F2: repaired as stated.**
  - `bg_diagnostic` prints the saved dump in `bg_end`'s cancel path and in `bg_cleanup`. Checks 6 and 7 pass, each with one copy of
    the dump.
  - F5 below is a gap in the ordinary route's mark, which this repair added. The same gap was already in round 1's code.
- **F3: repaired as stated.** Check 4: the holder of an inherited lock is named from its `fdinfo`.
- **The record: corrected.** The sentence is fixed in the request, `STATUS.md`, `docs/runs/M6.md` and `docs/notes/m6-flake6.md`
  §5. The round-2 gate's log has the same `gradle build` dump at lines 2739 to 3013, recorded as such. The dump shows the repaired
  step's words: `achates_gradle_locked_run "$PWD" bash -c ...`.

### Findings

**F4. `make deep`'s verdict step execs itself without end when `achates_gradle_locked_run` takes no lock.**
- **The defect.**
  - `scripts/deep-verdict.sh:10-13` runs itself again unless `ACHATES_GRADLE_LOCKED` is exactly `1`:
    `exec sh -c '. "$1/scripts/gradle-env.sh" && ... achates_gradle_locked_run "$p" bash "$r/scripts/deep-verdict.sh" ...'`.
  - `achates_gradle_locked_run` (`scripts/gradle-env.sh:272-278`) takes the lock and sets the variable to `1` only when three
    things hold: the variable is empty, `flock` is on `PATH`, and the directory exists. Otherwise it runs the command "as it is"
    (`exec "$@"`), and the variable stays as it was.
  - Two cases reach the loop:
    - The variable is set to another non-empty value. `gradle-env.sh` reads any non-empty value as "the caller holds the lock";
      `deep-verdict.sh` reads only `1`.
    - There is no `flock` on `PATH`, a case `gradle-env.sh` handles on purpose.
  - In both, `bash deep-verdict.sh` takes its branch again and execs `sh -c` again.
- **What happens.**
  - The same pid execs for ever, at about 1 CPU s per second, with no output.
  - `make deep` has no wall-clock limit (`GateSupervisor`: `deep -> 0`) and no low-CPU window (that window is the gate's only), so
    nothing ends the step or dumps it.
  - Main's `exec flock -o "$project" env ACHATES_GRADLE_LOCKED=1 ...` behaves well in both cases. It runs the verdict when the
    variable is `0`, and with no `flock` it exits 127 at once (`exec: flock: not found`). Probed on main's two scripts in a
    scratch checkout.
- **Scope.** No caller in the repository sets another value, and the agent image has `flock`. The loop is in the code path that the
  repair wrote for exactly these cases.
- **The texts it breaks:**
  - The request's F1 repair, and `docs/notes/m6-flake6.md` §5: the command "runs with descriptor 9 closed and
    `ACHATES_GRADLE_LOCKED=1`, as `flock -o` did". Here it runs without it.
  - `scripts/gradle-env.sh`, on `achates_gradle_locked_run`: "When the caller holds the lock already, or there is no flock or no
    directory, it runs the command as it is". `deep-verdict.sh`'s command is `deep-verdict.sh` itself, so the verdict never runs.
  - Hand-off item 2: a stuck wait "shows as a failure with a name in seconds". This step never ends and names nothing, which is
    the kind of stall M6-flake6 exists to remove.
- **Check 8.** Run 8a has `ACHATES_GRADLE_LOCKED=0`; run 8b has no `flock` on `PATH`. Both are still going at 5 s, with no
  output.
- **Repair.**
  - Make sure the second run of `deep-verdict.sh` never takes the lock branch, whichever way `achates_gradle_locked_run` goes.
    Either:
    - run it as `achates_gradle_locked_run "$p" env ACHATES_GRADLE_LOCKED=1 bash "$r/scripts/deep-verdict.sh" ...`; or
    - have `achates_gradle_locked_run` set the variable for its command on every path.
  - Read the variable in `deep-verdict.sh` the way `gradle-env.sh` reads it (non-empty means held), so the two never disagree.
  - The self-test plants both cases.

**F5. A saved dump of a step that ends by itself is lost when the step's log no longer holds it.**
- **The defect.**
  - `bg_end`'s ordinary route prints the step's log. It then marks the dump printed whenever a `.diagnostic` exists
    (`scripts/gate.sh:434`, "the dump is in the output just printed").
  - The log holds the dump only because the supervisor appended it there. A step can open its own log again by path, for example
    `echo ... > /dev/stderr`, `> /dev/stdout`, `tee /dev/stderr` or Python's `open('/dev/stderr', 'w')`. That open goes through
    `/proc/self/fd` with `O_TRUNC`, so it empties the file, and the dump with it.
  - The mark then makes `bg_cleanup` and the renderer skip the dump.
  - A second route to the same loss is a race: `bg_end`'s `cat` reads the log after the supervisor has written the `.diagnostic`
    but before its append to the log lands. It is not shown.
- **What happens.** The run's output has the step's later lines and no dump. The tier ends with a verdict, so the renderer prints
  nothing, and the control directory is removed.
- **Scope.** No gate step opens its log again by path today. The gate's awk `> "/dev/stderr"` writes to fd 2 without reopening it
  (checked with the image's mawk). But the gate dumps `gradle build` on every run, so every gate goes through this route.
- **The texts it breaks:**
  - `docs/testing.md`, "Gate stall diagnostics", as the repair writes it: "Every saved dump reaches the run's log, whatever ends
    its step: a step that ends by itself prints it with its output".
  - `docs/notes/m6-flake6.md` §2: "so the Java supervisor's append cannot be overwritten by a command's later output".
- **Check 9.**
  - The dump is in the step's log before the step goes on. The step then writes `M6F6-REOPENED-LINE` with `> /dev/stderr`. The
    output has that line and no dump.
  - On `812b08c44`'s files with round 1's sketch repairs, check 9 fails too. So the gap was already in round 1's code, and the
    repair's mark keeps it.
- **Repair.**
  - Mark a dump printed only when the output just printed holds it; otherwise print the `.diagnostic` (`bg_diagnostic`).
  - Or stop relying on the copy in the log: every route prints the `.diagnostic`, and the supervisor no longer appends to the
    step's log.
  - The self-test plants a step that opens its log again by path.

### Fixtures filed

`tests/fixtures/review/M6-flake6/` changed in four files:
- `run.sh`: checks 8 and 9 added.
- `tools/cancel-tier.sh`: a new mode, `reopened`.
- `tools/plant.py`: the round-2 sketch repairs. It reads the copy's round from `gradle-env.sh` and applies that round's sketches
  only.
- `README.md`.

Results:
- **On `5783f689e`:** checks 1 to 7 ok, and 8a, 8b and 9 fail. Exit 1, 17 s of wall, about 16 CPU s; most of that is check 8's
  two loops running to their 5 s end.
- **`--fixed`:** the round-2 sketches of F4 and F5 make all nine pass, in 12 s of wall and 5.5 CPU s.
- **`--fixed` on `812b08c44`'s files,** with round 1's sketches: checks 1 to 8 pass and 9 fails.
- **Declared world:** both modes give the same results as in the full checkout. The plain run is `bash scripts/gate.sh
  --prove-reads M6-flake6`; for `--fixed`, the same world is built with `reads_scratch_make`.
- **Not timed:** every run ends at a fixed bound far beyond its expected wall. Check 8's 5 s bound is about 500 times its
  10 ms when it passes.

### What I tried that did not break it

- **The bounded acquisition:**
  - waiter lines (`->`) are skipped;
  - a shared holder is named (probed);
  - an equal inode on another device is filtered by the fd check (read, not probed);
  - a live locker that closed its fd after forking falls through to `fdinfo`, which names the child (probed: `/proc/locks` names
    the parent, which has no fd on the directory);
  - exit 75 is new to every caller: no script treats 75 specially;
  - `bin/achates` stops under `set -e`.
- **Contrived holder routes, not filed:**
  - pid reuse of an exited locker;
  - a descriptor in flight in an `SCM_RIGHTS` message;
  - a holder in another pid namespace.
- **Dump routes:**
  - A foreground step has no `.out`: the supervisor prints its dump at once and marks it.
  - A step killed while its dump is being written is printed later by `bg_cleanup`.
  - At a wall-limit end, `tier_term` exits without `bg_cleanup`, and the renderer prints every unmarked dump.
  - If KILL lands inside `bg_diagnostic`, the renderer prints the dump again: at most twice, never lost.
- **The 120 s bound against the gate's `gradle build` (about 300 s under the lock):**
  - Sets whose `run.sh` names `gradlew` are queued after it.
  - The other sets that mention Gradle take other locks: M3-T13a's `lock.sh` uses stand-ins, and M5-T8-f1's probes are not
    run by its `run.sh`.
- **The deep verdict step with the lock free and with `ACHATES_GRADLE_LOCKED=1`** runs once and reaches the verdict.

### Leads, not findings

- **O1 to O3:** unchanged from round 1.
- **O4.** `gradle_race_rounds` (`scripts/gate.sh`, the deep tier's `--prove-gradle-lock`) counts a failed build only by `error:`
  or `FAILURE` in its output.
  - The wrapper's failure at the bound (exit 75, `gradlew: timed out after 120 seconds ...`) has neither.
  - So a round whose second build failed at the bound and never ran would count as clean, and exit statuses are not read.
  - Not filed: the step's 16 rounds take about 145 s together (`docs/runs/C1.md`), so no build in the race comes near 120 s.
- **O5.** `bin/achates`'s own launcher lock (`build/.achates-launcher.lock`) is a bare `flock 9` with no bound.
  - A stuck holder of it makes the next `bin/achates` that finds the CLI stale wait with no name.
  - It is not the checkout's lock, so it is outside the texts. In the gate the CLI is installed first and is not stale.

**Next:**
1. The builder repairs F4 and F5.
2. The lane-T gate runs on the repaired head; `review/M6-flake6` must be ok there.
3. Round 3, the last.

The task is untrusted, so no affected deep follows.

## Round 3, the last (reviewer, 2026-10-22, lane S2, cores 16-19, on `b8ff45ecb`): approved

**Preconditions hold:**
- The request for round 3 is committed: `3d9824c2d`, first line `status: requested`.
- The builder's lane-T gate on `ce68f607c` is recorded green after it, in `b8ff45ecb`. That head has the repairs `8b1f57cfe`, with
  main `df64c54c3` merged as `91d31f098`.
  - The gate: exit 0, `total ok`, 147 rows ok, W661.5/600 s, judged 2095.1/2400 CPU s, no cap failure, cancellation or wall-limit
    end.
  - `review/M6-flake6` was ok in it (W11.8 s).
  - Table, log and loads: `docs/notes/m6-flake6-gate-3/`. The log has one dump, for `gradle build`, 279 lines and 25,427 bytes.
    The log printed holds it, so it is printed once, with the log.
- Since round 2 (`5783f689e`), the branch's own code changed only in `8b1f57cfe`. The merge brought main's conformance and evidence
  changes, and none of them is on a path of this diff. No budget, share, limit, cap, `TIMED_REVIEW_SETS` entry, golden or
  `docs/promise/**` file is in `main...M6-flake6`.

**The property.** It is unchanged from rounds 1 and 2:
- A second build of a checkout whose lock another process holds waits at most 120 s, then fails without a retry and names the
  holder. The gate's `gradle build` step and `make deep`'s verdict step take the lock by the same acquisition and run their
  command once, whether or not it takes the lock.
- "Every saved dump reaches the run's log, whatever ends its step", printed once (`docs/testing.md`, "Gate stall diagnostics").

**Round 2's findings, each read against its statement.** The round-2 set passes on `b8ff45ecb` unedited: checks 1 to 9 all ok
(8a and 8b included), 11.4 s of wall.
- **F4: repaired as stated.**
  - `scripts/deep-verdict.sh` now reads the variable with `[[ -z ${ACHATES_GRADLE_LOCKED:-} ]]`. That is how
    `achates_gradle_serialize` and `achates_gradle_locked_run` read it (`[ -z "${ACHATES_GRADLE_LOCKED:-}" ]`).
  - The second run is `achates_gradle_locked_run "$p" env ACHATES_GRADLE_LOCKED=1 bash ...`. On each of the function's three
    paths (lock taken, held already, no `flock` or no directory) it enters with the variable set, so it goes to the verdict.
  - Check 8: with `ACHATES_GRADLE_LOCKED=0` and with no `flock`, the step ends by itself in 6 to 9 ms and runs the stand-in
    Gradle and judge. With the lock free, or with a holder (check 2: exit 75 in about 1 s, holder named), it is unchanged.
  - The two changes from main that the request names (no lock at `0`; with no `flock`, the verdict runs unlocked instead of exit
    127) follow `./gradlew`'s reading. They are the repair this review stated. No caller in the repository sets the variable to
    anything but `1`.
- **F5: repaired as stated (the review's first option).**
  - `bg_end` calls `bg_print_output`. That function reads the log once into `<slot>.shown` and prints that reading. It then asks
    `bg_diagnostic_unheld` which dumps of `<slot>.diagnostic` the printed text lacks, prints those after the log, and only then
    marks the dump printed.
  - The match is line for line, from a dump's begin marker to its end marker. On a mismatch it restarts only at a begin-marker
    line. That is right, because the marker is a dump's first line and occurs nowhere else in a dump: `printable()` turns
    newlines in a command line into spaces, and every other line of a dump has a prefix.
  - Check 9 passes, with one whole copy of the dump. The second route that round 2 named (`bg_end` reading the log between the
    supervisor's write of `.diagnostic` and its append) now prints the saved copy, as the request says. For the part of that
    route inside the write itself, see O6.

### Fixtures filed

`tests/fixtures/review/M6-flake6/` changed in four files. There is no new finding, so these are guards:
- `run.sh`:
  - **Check 10** (`overwritten`, a guard). The step opened its log again by path before the dump (`exec 3> /dev/stderr`), so it
    has a description of its own, at offset 0, without `O_APPEND`. After the dump is in the log, the step writes one line on that
    descriptor. The line lands over the dump's begin marker, and the log keeps the rest of the dump, but not line for line. The
    whole dump must still be in the output.
  - **A count in checks 5 to 7, 9 and 10:** exactly one whole copy of the dump (begin marker, the step's line, ..., end marker),
    as `docs/testing.md` says ("a saved dump is printed once").
- `tools/cancel-tier.sh`: the mode `overwritten`.
- `tools/plant.py`: a round-3 branch. A copy whose `scripts/gate.sh` defines `bg_print_output` gets no sketch repair. The branch
  only asks that the texts of `8b1f57cfe`'s two repairs are in the copy, once each.
- `README.md`.

Results:
- **On `b8ff45ecb`:** all ten checks ok (8a and 8b included). Exit 0, 13.3 s of wall, 4.8 user and 0.7 sys CPU s.
- **`--fixed` on `b8ff45ecb`:** all ok. No repair is applied, and the repaired texts are present.
- **On `5783f689e`'s files** (`scripts/*` and `gradlew` from that commit): 8a, 8b, 9 and 10 fail, and 1 to 7 pass. With
  `--fixed` (round 2's sketches), all ten pass. So check 10 can catch a mark that is not earned, and the round-2 sketch passes it.
- **Power of the count:** on a mutant of `b8ff45ecb` whose `bg_print_output` prints the saved dump even when the log holds it,
  check 5 fails with "2 whole copies".
- **Declared world:** `bash scripts/gate.sh --prove-reads M6-flake6` reports "passes with only what it declares" (20.6 s of
  wall). `--fixed` in the same world gives exit 0. `reads` is unchanged.
- **Not timed:** every run ends at a fixed bound far beyond its expected wall, as before.

### What I tried that did not break it

- **The matcher, driven directly** (`bg_diagnostic_unheld` from `scripts/gate.sh`, the image's mawk 1.3.4):
  - A missing dump is printed. A held dump is not.
  - A held dump that follows a false start (a begin marker and step line with no end) counts as held.
  - A line inserted inside the log's copy makes the copy not held, so the saved copy is printed. The append can be split this
    way when a live step writes between the supervisor's 8 KB chunks. The result is a second copy, never a loss.
  - A 20 MB line, a 200,000-field line, NUL bytes and invalid UTF-8 in the log: awk exits 0 and the missing dump is printed.
- **The step's own writes after the dump:**
  - `> /dev/stderr` truncates the log (check 9).
  - A descriptor opened by path before the dump overwrites the dump in place (check 10).
  - `tee -a` and `>>` reopen the log with `O_APPEND`, so they write after the dump. A step cannot overwrite only the middle or the
    end of the dump, because its offset starts before the dump.
- **Look-alikes.** A nested supervisor's dumps in a review set's output name another step and another epoch, so they cannot stand
  for this step's dump. The builder's `bg-partial` self-test plants the same.
- **The new files** `<slot>.shown` and `<slot>.unheld`. Only `removeControl` walks the control directory, and it removes them.
  `bg_report_failed` reads `*.done` and `bg_cleanup` reads `*.pid`. Nothing parses the new heading `(its stall diagnostic,
  which the output above does not hold)` except the builder's self-test.
- **A TERM while `bg_print_output` runs.** The dump has been printed and is not marked yet, so the renderer prints it again: at
  most twice, never lost.
- **The F4 paths:**
  - the variable set to `0` (check 8a) and no `flock` (check 8b);
  - the lock free, and a holder (check 2);
  - the gate's `gradle build` with no `flock`. `./gradlew` does not come back to `achates_gradle_locked_run`, so there is no
    loop.

### Leads, not findings

- **O1 to O5:** unchanged from rounds 1 and 2.
- **O1, one more consequence.** A step can end by its own `timeout` (124) while `dumpPending` runs at the wall limit, and
  `bg_end` can collect it before `dumpPending` reaches it. If that step already had a low-CPU dump, `bg_print_output` marks the
  `.diagnostic` before the wall-limit dump lands. The renderer then skips that dump.
  - The dump lost this way has an empty tree (O1), and round 2's mark had the same window.
  - It is a race, and nothing timed runs on S2.
- **O6.** `Files.writeString` writes `.diagnostic` in 8,192-byte chunks: `Files.write`'s loop, confirmed with `javap` on the
  image's JDK 21.0.12. The gate's real dump is 25,427 bytes, so four `write` calls.
  - If `bg_print_output` reads `.diagnostic` inside that write, it prints only what has landed. That is nothing for an empty
    file, or the first lines for a partial one. It then marks the dump printed, and the rest of the dump is lost.
  - It needs the step to end by itself within the few milliseconds of its own low-CPU dump, and then a read inside a window of
    microseconds. So it is not shown, and the request's "ends the same way" holds for every read outside the write.
  - A repair, if it is ever wanted:
    - the supervisor writes each `.diagnostic` whole (a temporary file renamed over it); or
    - `bg_print_output` leaves the mark off when the file is empty or its last dump has no end marker, so that `bg_cleanup`
      prints it.

**Next:** the operator's `ops/finish`. The task is untrusted (no trusted path changed), so no affected deep follows this approval.
