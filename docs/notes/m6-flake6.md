# M6-flake6: bounded Gradle serialization and gate stall dumps

Builder, 2026-10-21, lane S1 (cores 12–15). The triage record is
`docs/runs/m6-flake6.md`; this note records the builder's implementation and
acceptance. No fixture, verdict, comparison, budget, cap or wall-clock limit
changes.

## 1. Gradle checkout lock

`achates_gradle_serialize` still locks the checkout root for one whole Gradle
run, and a nested build still inherits `ACHATES_GRADLE_LOCKED` rather than
waiting on its parent. The outer wrapper now opens the directory on descriptor
9, takes the lock there, and closes that descriptor in the Gradle command. The
daemon therefore cannot inherit the lock.

A contended acquisition uses the fixed command `flock -w 120 -E 75 9`. Exit 75
fails the wrapper; it does not run the Gradle command and does not retry. The
message gives the fixed bound and resolves the holder from `/proc/locks`.
Resolution requires both the locked inode and an open fd with the same device
and inode, then prints the holder's pid and NUL-separated command line. When
`/proc/locks` names no live holder (the process that took the lock has exited
and a child keeps the descriptor, so its pid is no longer in the namespace),
the open file description that holds the lock still shows a `lock:` line in
`/proc/<pid>/fdinfo/<fd>`; the lowest pid with such an fd on the same device
and inode is named. Only a holder that both searches miss, such as one that
disappears during the read, is `unavailable`.

The gate self-test plants an external `flock` holder, shortens only its private
test invocation of `flock`, and checks exit 75, the fixed-bound message, and the
planted holder's exact pid and command. The existing turn-taking, nested-build
and surviving-daemon checks remain.

## 2. Gate-step diagnostic

`GateSupervisor` already has each live step's identity and process-tree CPU.
For the gate it now retains a sliding 120-second sample window. A tree that
uses less than one CPU second in that window gets one low-CPU dump; it keeps
running. A tier wall-clock end gets a second dump for each still-live step,
before TERM or KILL. Completed background steps awaiting collection are not
dumped.

The dump contains:

- the step and trigger;
- the root and descendants with pid, parent, process group, session, state,
  CPU ticks, wait channel and command;
- every thread's wait channel and `/proc/<tid>/stack`;
- every process's fd symlink targets;
- `/proc/locks` in full.

Background commands open their step output with append semantics, but a
command that opens its log again by path (`> /dev/stderr`, `tee /dev/stderr`)
truncates it, and the supervisor's copy of the dump with it (§6, F5). So the
log's copy is a convenience and the saved `.diagnostic` is what is relied on. A
normal step prints its log in the ordinary route, then any dump the printed
text does not hold. On an abnormal
tier end the renderer prints the saved diagnostic before its rows, then the
control directory is removed. A foreground step writes directly to the tier
output. A step that `bg_end` cancels or `bg_cleanup` ends has its log
discarded, so both print the saved diagnostic (`bg_diagnostic`) unless a route
has printed it; the supervisor's own print marks it printed
(`<slot>.diagnostic-printed`), and the ordinary route marks it only after
printing every dump that the log it printed does not hold (`bg_print_output`).
That makes three routes for a background step, and none loses a dump (§5, §6).

The supervisor self-test's fixed two-second tier uses a one-second diagnostic
window (selected only by its literal test tier, with no environment override).
Its planted `sleep 30` is a background-style step with a real step log. The
test checks both triggers, the sleeping command, and all four required dump
sections.

## 3. Verification

- `dash -n scripts/gradle-env.sh`, `bash -n` on the two changed gate scripts,
  and Java 21 preview compilation of `GateSupervisor.java`: pass.
- `bash scripts/gate-table-test.sh --loaded`: pass, all eight checks. This is
  the focused regression for completed pool rows at an abnormal end.
- `bash scripts/gate.sh --self-test`: both new planted checks say
  `self-test ok`, as do all affected abnormal-table checks. The command exits 1
  only for its two pre-existing `taskset -c 0` assertions: lane S1's cpuset is
  `12-15`, so CPU 0 is unavailable. That fixed-mask issue is already owned by
  `C1-host-slow`; it is not changed here.
- `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: exit 0,
  quiet, wall 0.878 s (warm); after the final `STATUS.md` edit, the required
  second foreground run also exits 0, quiet, wall 0.988 s.
- The implementation commit `12c9d87a1` and its hook's `make t0`: pass,
  `total ok`, W12.6/60 s, C/f16.2/240.0 CPU s, factor 1.00, Q4/1.

No gate was run on lane S1. The next state is `M6-flake6 · ready for its gate
on lane T`.

## 4. Round-1 wait repair

Builder, 2026-10-21, lane S2 (cores 16–19). The reviewer kept round 1 waiting
after the lane-T gate stopped in `review/M5-cpubudget`. Its check 6 treated the
dump's `<unreadable: IOException>` stack entries as Java failures, and its lead
also showed that the gate's working Gradle build was always eligible for a
low-CPU dump because the client tree did not include work in the adopted
daemon.

The dump now turns a failed proc read into a plain errno fact. In this
container the kernel-stack entry is `<unreadable: permission denied>`; no
exception class enters the diagnostic. Other read failures use the filesystem
reason, with `input/output error` as the reason-less fallback.

The stall sample now associates a step tree and an adopted Gradle daemon only
when their open TCP socket endpoints are the two sides of one established
connection. Per-step daemon CPU is a monotone sum of positive daemon
tick deltas observed while that connection exists. It is added only to the
diagnostic's process-tree CPU sample: the tier CPU, review cap, step result,
budget, share and wall limit are unchanged. A daemon's earlier work and an
unrelated daemon do not count.

The self-test adds three direct plants:

- an absent proc file renders `<unreadable: no such file or directory>` and no
  exception class;
- a quiet client connected to a four-thread working Gradle-shaped daemon does
  not get the one-second test form of the low-CPU dump;
- the same quiet client connected to a quiet daemon gets that dump and the
  wall-limit dump.

Validation on lane S2:

- syntax, `git diff --check` and Java 21 preview compilation: pass;
- `bash scripts/gate.sh --self-test`: every new plant and every affected
  supervisor/table check passes; the command exits 1 only on the two existing
  `taskset -c 0` assertions because lane S2's cpuset is 16–19;
- `tests/fixtures/review/M5-cpubudget/run.sh .`: all checks pass, exit 0,
  W46.583 s, user 22.455 s, sys 9.766 s;
- `tests/fixtures/review/M5-cpubudget/run.sh --deep .`: checks 1–14 and 16 pass;
  diagnostic-only timed check 15 misses by 0.19 CPU s (the 1,500-orphan case
  exceeds the zero-orphan reference by 119 ticks where its threshold is 100),
  so exit 1, W373.292 s, user 51.388 s, sys 25.968 s. The set is timed and this
  lane is not lane T; no cap, threshold or set changes, and no rerun.

No gate was run on lane S2, as the resumed brief requires.

## 5. Round 1 findings F1 to F3

Builder, 2026-10-21, lane L2 (cores 9, 11). The reviewer rejected round 1 on
`812b08c44` (`docs/reviews/M6-flake6.md`, set `tests/fixtures/review/M6-flake6/`).
No review set, budget, limit, cap or comparison changed.

**F1: two callers took the lock with a bare `flock -o`.** The gate's `gradle
build` step (`gradle_build` in `scripts/gate.sh`) and `scripts/deep-verdict.sh`
ran `flock -o <dir> env ACHATES_GRADLE_LOCKED=1 ...`: no bound, and the variable
made `./gradlew` skip the wrapper's bounded wait. A holder made the gate step
wait to the gate's 1,800 s limit, and the deep verdict step wait for ever, with
no name. `scripts/gradle-env.sh` now has one acquisition,
`_achates_gradle_lock_take` (descriptor 9, the 120 s bound, exit 75, the holder
named, no retry), used by `achates_gradle_serialize` (`./gradlew`) and by the new
`achates_gradle_locked_run <root> <command...>`, which the two callers use. It
runs the command with descriptor 9 closed and `ACHATES_GRADLE_LOCKED=1`, as
`flock -o` did, and does not look at the command's arguments. The model check
(`--check-gradle-reads`) and the verdict still run under the lock.
`mutation/GateListing.java` matches the step's new words (family G). The step's
memo key changes with its words, so the first gate after this change runs it.

**F2: a dump of a cancelled or cleaned-up step was lost.** `bg_end`'s cancel
path and `bg_cleanup` printed no slot log, the tier then ended with a verdict (so
the renderer copied nothing) and the supervisor removed the control directory.
Both now call `bg_diagnostic <slot>`, which prints the slot's `.diagnostic`
under `== <step> (ended before it finished; its stall diagnostic)` unless it is
marked printed; the ordinary route in `bg_end` marks it when it prints the
step's log (the dump is in it). `bg_cleanup` also covers a step that had already
ended when the tier stopped before `bg_end` collected it.

**F3: an inherited lock named nobody.** When the locker exits and a child keeps
the descriptor, the kernel lists no live pid in `/proc/locks`; the wrapper then
printed `holder pid unavailable command unavailable` for a live holder. The
search in §1 (fdinfo) names it.

**Record correction.** The earlier texts said the gate on `753057d82` had no
stall dump, and that a working daemon behind a quiet client is not dumped. The
gate's log has one, at lines 2828 to 3103: `step: gradle build`, `reason: under
1 CPU second in 120 seconds`. The client JVM (pid 65818, 46 ticks) stayed quiet
for the 295.5 s of the step; the work was in daemon pid 815, which holds the
Gradle caches' POSIX locks in the dump's `/proc/locks`. That daemon started
before the gate (a session's own Gradle run, the usual case) and is not a child
of the supervisor, so it is not adopted and not counted. The rule is as the
code and `docs/testing.md` say: only an adopted daemon connected to the step
counts. In the usual gate the working `gradle build` step is dumped once. A
connected daemon that is not adopted could count too; that is a question for
the text, and nothing here changes it.

**Self-test** (`bash scripts/gate.sh --self-test`) adds: an inherited-descriptor
holder named by pid and command; the gate's Gradle step and the deep verdict
step against a planted holder (exit 75 within five seconds, holder named, the
build not run); and three supervised tiers (`bg-collected`, `bg-cancel`,
`bg-cleanup`) in which a saved dump must reach the output exactly once.

---
## 6. Round 2 findings F4 and F5

Builder, 2026-10-22, lane L2 (cores 9, 11). The reviewer rejected round 2 on
`5783f689e` (`docs/reviews/M6-flake6.md`, set `tests/fixtures/review/M6-flake6/`,
checks 8 and 9). Round 3 is the last (PLAN §11.8). No review set, budget, limit,
cap or comparison changed.

**F4: the verdict step could run itself for ever.** `scripts/deep-verdict.sh`
ran itself again through `achates_gradle_locked_run` unless
`ACHATES_GRADLE_LOCKED` was exactly `1`. The function takes the lock, and sets the
variable, only when the variable is empty, `flock` is on the `PATH` and the
directory exists; otherwise it runs the command as it is and leaves the variable
alone. With the variable at another non-empty value (which
`scripts/gradle-env.sh` reads as "the caller holds the lock") or with no `flock`,
the second run found the variable not `1` and ran itself again, at about one CPU
second per second, with no output, and `make deep` has no limit. Repaired in
`scripts/deep-verdict.sh` in two parts, each of which the reviewer named:
(1) the script reads the variable as the wrapper does (empty means no lock is
held; any value means it is), so the two never disagree; (2) the second run is
`achates_gradle_locked_run "$p" env ACHATES_GRADLE_LOCKED=1 bash ...`, so
whichever way the function goes (lock taken, held already, no `flock`) the second
run has the variable set and goes to the verdict. `achates_gradle_locked_run`
itself still runs its command "as it is"; its comment says that a command which
must not come back to it sets the variable itself. A difference from `flock -o`:
with the variable at `0`, the old script took the lock and the new one does not,
because `0` now means "held", as `./gradlew` has always read it; with no `flock`,
the old script exited 127, the new one runs the verdict unlocked, as `./gradlew`
does (the model check under the gate's step is unchanged).

**F5: a dump could be lost on the ordinary route.** `bg_end` marked a step's
saved dump printed because a `.diagnostic` existed, on the ground that the dump
is in the log it had just printed. It is there only because the supervisor
appended it; a step that opens its log again by path (`> /dev/stderr` opens it
with `O_TRUNC`) empties the log and the dump with it, and the mark made
`bg_cleanup` and the renderer skip the saved copy. Repaired in `scripts/gate.sh`:
`bg_end` calls `bg_print_output`, which prints the log (one reading, kept as
`<slot>.shown`), compares each dump of `<slot>.diagnostic` with that text
(`bg_diagnostic_unheld`: an awk match of the dump's lines, one after the other,
from its begin-marker line to its end-marker line; the begin marker occurs once in
a dump, so a mismatch restarts at that line or nowhere), prints the dumps the text
does not hold under `== <step> (its stall diagnostic, which the output above does
not hold)`, and only then marks the dump printed. A dump of another step with the
same markers, and a dump the log holds, are told apart by their lines (the dump
has the step, the reason and an epoch in it). The second route to the same loss
that the reviewer named, `bg_end` reading the log between the supervisor's write
of `.diagnostic` and its append to the log, ends the same way: the printed text
lacks the dump, so the saved copy is printed. The supervisor still appends to the
log (the reviewer's check 9 needs the dump there first, and a failed step's log
is read by people); the saved file is what is relied on.

**Self-test** (`bash scripts/gate.sh --self-test`) adds: the verdict step with
`ACHATES_GRADLE_LOCKED=0` and with no `flock` on the `PATH`, each ending by
itself in under 4.5 s with the Gradle and verdict stubs run (in the old script both
run to the `timeout`); and two supervised tiers, `bg-reopened` (the step opens
its log by path; the dump is printed once) and `bg-partial` (two saved dumps, the
log holds one and a look-alike dump of another step: the held one is not printed
again, the missing one is, the look-alike stands for neither). With the old two
code paths put back, exactly these four checks fail.

## 7. Main merged after round 3

Builder, 2026-10-22, lane S1 (cores 12-15, nproc 4). Round 3 approved on
`b8ff45ecb`; the operator's `ops/finish` at 23:03 refused because main had moved
(84 commits, to `fa06aeb5c`, the merge of M6-G4-r).

**The conflict.** `git merge-tree --write-tree --name-only HEAD main` named one
file, `scripts/gate-budget-test.sh`, and nothing else. `git merge main` stopped
at that one file, one hunk: main's baseline process (`sleep 60` became
`sleep infinity`, with the comment "Only this case's cleanup can end the
pre-existing process") against this branch's extended mode list (the loop over
`detached exit unbound reading detached-limit` gains `step-stall
step-daemon-working step-daemon-quiet bg-collected bg-reopened bg-partial
bg-cancel bg-cleanup`). Resolved with both: main's baseline line and comment,
the branch's mode list. Read back against both parents: against the branch's
parent the only removed lines are main's own replacements (`sleep infinity`
stand-ins, the readiness waits with their 20 s limits, `self_test_limit 20`
around the supervisor runs, the sentinel handshake); against main the only
removed lines are the loop's mode list and the line that exports the
environment, both replaced by the branch's longer form (`DAEMON_PLANT_CLASSES`
and `ACHATES_CACHE` in the exported environment). No check dropped or weakened
on either side. Every other file is as git merged it: `STATUS.md` has 0 lines
removed against main and 20 added, all this task's own; `docs/runs/M6.md` 0
removed; `docs/decisions.md` and `tests/fixtures/CATALOG.md` equal main's. The
merge is `5bed991ce`; the hook's `make t0` passed (`total ok`, W27.3/60 s,
limit 180, C47.9, f1.72, judged 27.7/240 CPU s).

**A second conflict, not textual.** The first `bash scripts/gate.sh --self-test`
on the merge result (W148.8 s) had 370 ok and three FAIL. Two are the known
fixed CPU-0 affinity checks (`taskset: failed to set ... Invalid argument`: CPU
0 is outside cpuset 12-15; `C1-host-slow`). The third was new: "two builds of one
checkout take turns (the second waits, and says so)". Main rewrote that check as
a bounded handshake that waits for the words `waiting for it to end` on the
second build's stderr; round 1's F1 (`71cf3cc03`) had changed the message in
`scripts/gradle-env.sh` to `waiting at most 120 seconds for it to end`. The two
sides merge cleanly and disagree: the handshake never saw its words, ran into
`self_test_limit 20` and was killed. Replayed alone with the stub: the second
build prints the new message at once, the old grep never matches (20 s), the
new one matches at 0 s and the log reads `start a end a start b end b`.
Repaired in a separate commit, `bf27e2aba`, after the merge commit so that the
merge commit stays what git made of it: line 2602 of `scripts/gate.sh` greps the
message as the branch prints it. The check keeps both assertions (the second
build says it waits; the turn-taking log).

**Checks, lane S1, foreground, one run each unless stated:**

- `bash scripts/gate.sh --self-test` on the repaired tree (W120.3 s): 371 ok;
  exit 1 only at the two CPU-0 affinity checks. Of the budget self-test
  (`scripts/gate-budget-test.sh`, run inside it): all ok, both sides'
  checks: main's (prelude work and detached CPU counted before E, detached
  process ended before the total line, the pre-existing process left alive in
  every mode, reading and detached-limit bounded, a tier ended by L cannot publish
  the seed) and the branch's (the unreadable proc file, the planted stalled step,
  the quiet client with a working and with a quiet daemon, `bg-collected`,
  `bg-reopened`, `bg-partial`, `bg-cancel`, `bg-cleanup`).
- `bash scripts/gate-table-test.sh --loaded`: exit 0.
- `bash scripts/prove-deep-verdict.sh`: 33 checks passed, exit 0.
- `tests/fixtures/review/M6-flake6/run.sh .`, unedited: every check ok (1 to 4,
  8a, 8b, 5 to 7, 9, 10), exit 0.
- Item 11's command (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`),
  foreground, before each of the two commits: exit 0 (W294.9 s and W291 s; the
  first after main's 84 commits). No M6-flake3 stop.

The timings of the three short standalone runs were not captured. No gate was
run: the lane-T gate on `ce68f607c` (`docs/notes/m6-flake6-gate-3/`) is the last
one, and this brief asked for the merge and the script self-tests only. No set,
budget, share, cap, limit or comparison changed.

**An observation, not repaired (the brief says both sides as they are).**
`docs/testing.md` now says the timeout and cleanup stand-ins of
`gate-budget-test.sh` use `sleep infinity`. The branch's own stand-ins in that
file are still bounded sleeps: `sleep 30` for the planted stalled step and the
`bg-cancel`/`bg-cleanup` waiting step, and `Thread.sleep(30_000)` in
`GateDaemonPlant`. Each is ended by the tier's wall limit or by the cancel path
under test, never by its own timer, and the stall check's expected text names
`/usr/bin/sleep 30`. Changing them is a decision for whoever owns that sentence
of `docs/testing.md`.
