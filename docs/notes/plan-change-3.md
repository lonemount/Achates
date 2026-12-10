# Plan change 3: a tier's time budget judged by its CPU over the probe's load factor

**A proposal, not applied.** Architect, 2026-10-09, branch `plan-change-3`. The architect may not edit `PLAN.md`, `CLAUDE.md`,
`AGENTS.md`, `agents/`, `.claude/` or `RUNBOOK.md` (`agents/paths.toml`; `CLAUDE.md`, "Never"). A person makes the edits of
sections 4 and 5, or some of them, or none. With this note only `STATUS.md` changes.

**Revision 2** (architect, 2026-10-09, branch `M5-cpubudget`): after reviewer step 0, round 1 (`docs/reviews/M5-cpubudget.md`,
`0a7d9355`), the design of section 2 is redesigned as rule 1 (d) asks, with section 3 to match. Edits 1, 2 and 4, the operator's line
of section 5, and sections 6 to 8 follow it. Revision 1 of sections 2 and 3 is appendix A; decision "M5-cpubudget, redesign" in
`docs/decisions.md` records the change. The person's answers to P1 to P5 stand (section 7).

**Revision 3** (architect, 2026-10-09, branch `M5-cpubudget`): after reviewer step 0, round 2 (`docs/reviews/M5-cpubudget.md`,
`640e332b`), each of F7 to F9 gets a rule of the form that closes its class, measured in this container
(`docs/notes/plan-change-3-r3.md`) and on round 2's scenarios: section 2, with section 3 to match. Edit 1 and sections 6 to 8 follow
it. Revision 2 of sections 2 and 3 is appendix B. Decision "M5-cpubudget, revision 3" in `docs/decisions.md` records the change,
which the operator decided under the person's standing OK of 2026-10-08, about 23:55. The person's answers to P1 to P5 stand
(section 7). Section 1, which revision 2 dropped by mistake, is back as it stood at `bc4192d7`.

**Source.** The person's decision of 2026-10-08, about 21:45: option A, "for now".
- A tier's time budgets are judged the way the review sets' CPU caps already are: decision "M3-S4", item 5, and M3-T13c's probe and
  factor in `scripts/gate.sh` (decision "M3-plan", item 5; `docs/notes/probe.md`).
- A step, and a tier, is over budget only when its CPU time, divided by the probe's load factor read while it ran, exceeds the
  budget's share.
- A generous wall-clock limit, about three times the budget, stays. Only it ends a step that has stopped making progress, so a hang
  is still caught.
- The budgets stay as they are and are never raised. Regression detection on a quiet host stays exact.
- Covered: t0 (the commit hook), `make gate`, the merge gate (`ops/merge`, which must be green) and the deep tier.

**What is in it.**
1. Why: the evidence.
2. The rule in closed form: the design of the builder task, which a reviewer's step 0 attacks first (revision 3, with round 2's
   findings under it).
3. What the rule does to the runs on record, and what it does not fix (revision 3).
4. The edits: `PLAN.md` §10.3 item 8, `PLAN.md` §15's risk line, and "Never" and "Always" in `CLAUDE.md` and `AGENTS.md`.
5. Other texts that state the old rule.
6. The builder task, M5-cpubudget.
7. Points for the person.
8. The order, and the milestones and tasks each edit affects.

Appendix A: sections 2 and 3, revision 1, as round 1 attacked them. Appendix B: sections 2 and 3, revision 2, as round 2 attacked
them, and edit 1's text as revision 2 had it.

Every old text in sections 4 and 5 occurs exactly once in its file at `bd5c2ff6` (checked with `grep -cF`), and again at `0a7d9355`
for revision 2, and at `640e332b` and on `main` at `e48f4c31` for revision 3.

---

## 1. Why

**Wall-clock time on this host measures the host.**
- Up to four containers share a host whose containers see four CPUs. An agent's container has a quota of two cores, and a merge
  gate's has four (decisions "M2-cores" and "M4-plan", item 8; `docs/notes/budget4.md`).
- A tier's wall time is its CPU seconds divided by the cores the host gives it. A cold gate needs 1,000 to 1,500 CPU seconds, gets
  1.4 to 1.8 cores, and "cannot fit its 600 s when the pressure is above about 70 %" (`docs/notes/budget4.md`, section 5). At load 33
  a cold gate used 866 CPU s in 605 s, 1.4 cores of its 2 (`docs/notes/gate-budget.md`).
- "Wall seconds follow the host, CPU seconds (the container's cgroup, the Gradle daemon included) follow the work"
  (`docs/notes/budget5.md`). `scripts/measure-t0.sh` already reads the container's CPU this way (`cpu_us`).

**The runs on record that failed only over budget.**
- `docs/runs/M4.md`, 2026-10-07 and 2026-10-08:
  - at least 15 gates (602.3 to 608.4 s), every finished step ok: 12 tables and 3 more in prose;
  - 5 more gates over budget with a review set over its cap as well;
  - at least 16 `make t0` runs (60.0 to 62.8 s): 13 tables and 3 more in prose.
- `docs/runs/M5.md`, whose records carry the date 2026-10-09:
  - 3 gates (604.9, 607.6 and 603.7 s);
  - 4 `make t0` runs.
- On branch `M5-t0warm`: two gates (682.0 s; then 606.8 s, in its `STATUS.md`) and five `make t0` runs (60.1 to 60.4 s).
- `docs/notes/m4-s3-handoff.md`, section 9, counts `STATUS.md`'s lines for 2026-10-05 to 2026-10-08:
  - 95 gate lines, of which 23 report an ok gate;
  - at least 41 cut at 600 s with every finished step ok;
  - at least 26 with a set over its cap and its checks passing.

**Each such run decided nothing, and hid steps.**
- Decision "M2-over-budget" lets such a run count, unrepeated, and leaves the decision to the merge gate.
- A cut run reports nothing for the steps it cancelled. M5-T9's gate (`docs/runs/M5.md`) has no row for goldens, `make check-roles`,
  `evidence --all` and near-miss quick. It cancelled the determinism check, the quick differential and two review sets.
- At M4-T2a's activation a stale reader (`review/M2-T6a`) hid behind a budget cut and failed alone (decision "M4-S3", item 7).

**The merge gate shares the host too.**
- By the person's account, merge gates were retried. M5-t0warm is done on its branch (`7cc64e60`) and not merged.
- The merge gates' logs are on the host (`~/.achates-logs`), not in the repository.

**The cap shows the way.**
- Since M3-T13c a review set's cap (60 CPU s, "two cores' worth of the 30 s", decision "M2-plan", item 9) is read at a quiet
  machine's load: the set's CPU over the probe's factor.
- The cap was never raised. A set over it is a failed step, which triage reads by decision "M3-S4", item 5.
- The decision applies the same reading to the budgets.

---

## 2. The rule in closed form (the design of M5-cpubudget), revision 3

**Revision 3** (architect, 2026-10-09). Reviewer step 0, round 2 (`docs/reviews/M5-cpubudget.md`, `640e332b`) attacked revision 2
and found F7 to F9, with notes N5 to N11. None showed that B2's form lists cases. Each finding showed a class that revision 2 closed
for some of its members only:
- **F7:** Q, S and the two `usage_usec` readings took nothing from the environment, but the programs that computed P, f and the probe's
  validity were found through PATH, and the probe's own bash read `BASH_ENV`;
- **F8:** the probe ran with no variable of the caller, but its JVMs sized themselves from the container, so its work depended on Q;
- **F9:** the tier ended the processes of its tree, but a process that left the tree outlived it, and B0 exempted daemons by an example
  ("Gradle's").

Revision 3 closes each class by a rule of the form:
- **the judgement's programs** (B7, F7): every program that the verdict uses is named by an absolute path that is a constant, and runs
  under `/usr/bin/env -i` with constants;
- **the probe's work** (B7, F8): every program of the probe is given, as constants, what it would otherwise size from the machine, so
  its work is the same whatever Q;
- **the tier's processes** (B0, B4, F9): the tier's processes are the descendants of its supervisor, a child subreaper that keeps every
  process the tier starts as its descendant, whatever session it moves to. All of them end before the end reading, and by the limit. A
  process that was there before the tier is not the tier's, whatever it is.

Each rule is measured in this container (`docs/notes/plan-change-3-r3.md`) and on round 2's scenarios (the table after B9). Revision 3
also takes N5 (the property's sentence), N6 (R_end decided on the final C), N10 (B8's citation) and N11 (a total line whatever ends
the tier). Revision 2 is kept as appendix B. The person's answers to P1 to P5 stand (section 7): revision 3 changes how the readings
are taken and what the tier ends, not what C, Q, f and L are.

Decision "M4-S3", item 6 (`plan/M5-tasks.md`, "The rules of M4-S3", rule 1) asks for this. The rule decides when a tier fails, so
it is a check task: (a) a closed form, (b) what it refuses, measured on the record (section 3 and the tables below), and (c) a
reviewer's step 0 that attacks this text before any code. B and L are the budget and the limit; T_0, E, W, C, P, R_0, R_end, f, Q,
S, G, K, the supervisor, the tier's processes and the judgement are defined below.

**The property** (round 1's, as revision 2 took it; revision 3 states its third item as N5 reads it and its last as F9 asks).
- A tier passes on time only when its work fits S = B × Q.
- Its work is C: the container's CPU from the tier's first line to its end reading E.
- C is discounted only by a factor f that is at most the factors of two readings, one at each end of the tier, that no load inside the
  container can raise. So f is 1 when the host is quiet at the tier's start or at its end. Other readings may run beside the tier's own
  load; they can only lower f (N5).
- Q is the number of cores that the container's own cgroup gives it.
- Nothing of the caller's environment reaches B, L, Q, S, P, f, the probe's work or the paths: no variable, no PATH entry, no file
  that chooses a program, and not the container's size (F7, F8).
- A tier without both CPU readings passes only within B of wall time.
- Every process the tier starts ends before E and by T_0 + L, whatever session or group it moves to. The verdict comes by
  T_0 + L + G, whatever ends the tier (F9, N11).

**B0. The tier's span and its processes** (F5, F6; revision 3: F9, N6, N11).
- **The supervisor.** A tier t0 or gate runs under a supervisor: a process that has made itself a child subreaper (Linux
  `prctl(PR_SET_CHILD_SUBREAPER)`, which `execve` keeps) and whose child is the tier's bash. `scripts/gate.sh`'s first line starts it
  (B4 gives one way).
- **The tier's processes** are the supervisor's descendants.
  - The kernel gives an orphan to its nearest living subreaper ancestor. So a process that the tier starts stays a descendant of the
    supervisor whatever it does: a new session (`setsid`), a new process group, a double fork, a daemon's detach.
  - On the record, a step's `setsid` process had the tier for its parent under a subreaper, and `tini` (PID 1) without one
    (`docs/notes/plan-change-3-r3.md`, section 6).
  - No process is the tier's, or not, by its name, its command or its session.
  - A process that was running at T_0 is not the tier's: the session's shells, a Gradle daemon that a session started outside any tier
    (rule 5's command after a merge of `main` starts one), another tier in the same container (N4). These are the rest of the
    container (B2). The tier never ends them.
  - **The form, checked:** at T_0 the tier orphans a process of its own, reads its parent in `/proc`, and ends it. When the parent is
    not the supervisor, the tier fails with the row `processes`, as a failed probe fails it (B5).
- **T_0** is the first line of the tier's bash under the supervisor. It comes before anything else of the tier: the prelude
  (`achates_gradle_env`, which copies the Gradle seed), the sourced files and `run_tier`. The supervisor's own start comes before T_0:
  12 to 13 ms of CPU on record, outside C.
- **At T_0**, in this order, the tier:
  1. reads the clock (`EPOCHREALTIME`, B7);
  2. reads `usage_usec` (B1);
  3. reads Q (B3);
  4. checks the form of its processes (above);
  5. takes the reading R_0 (B2).
- **At the end**, in this order:
  1. the tier's last step has ended;
  2. the seed is published (B8);
  3. **every one of the tier's processes still running, but the tier's bash itself, is ended:** TERM, then KILL K = 5 s later, and
     the tier waits until none remains. This includes a daemon that a step of this tier started (a Gradle daemon, when the step found
     none to take its build) and anything a step left running;
  4. **E, the end reading:** `usage_usec`, then the clock;
  5. R_end, when C > S (B2), after E;
  6. the verdict (B5), printed as the total line.
- **W**, the tier's wall time, is the clock at E minus the clock at T_0. The total line, B5's note, the limit (B4) and the fallback
  (B6) all use W.

**B1. What is counted** (F6; revision 3: F7, N6).
- C = usage at E − usage at T_0 − P.
- The two readings are the `usage_usec` line of `cpu.stat` in the cgroup of the gate's own process (B3 names it), read at T_0 and at
  E.
- That counts the CPU of every process of the container: the prelude, the steps, the tier's processes wherever they moved, the daemons
  they start or find running, the seed's publication, the probe, and anything else running there.
- **P** is the probe's CPU summed over the readings that completed between T_0 and E: R_0, the sampler's readings and any reading
  after a timed set.
  - A reading's CPU is the CPU of its processes: bash `times` in the process that waited for them, read with builtins (B7).
  - **A reading subtracts at most what the container used while it ran.** Its P is the smaller of its `times` CPU and the difference
    of `usage_usec` read just before and just after it. So no reading, read rightly or not, removes from C more than the container's
    CPU over its own span.
  - On the record `times` reads 6 to 26 ms below `usage_usec` over the same reading and never above it (round 1). So the bound
    changes no reading taken rightly.
  - A reading that L or a kill cut off is not subtracted, so the tier pays for it.
  - R_end comes after E. Its CPU is in no C, and needs no P (N6).
- A step's own `cpu` column stays as it is: a reading, not the judgement.

**B2. The factor** (F2, F3, N4; revision 3: N5, N6).
- **A reading's factor** is its CPU over the probe's quiet CPU, never below 1, exactly as for a set, computed in bash arithmetic
  (B7).
- **The boundary readings.** R_0 and R_end are taken while none of the tier's processes runs but the reading itself (the tier's bash,
  waiting, and the probe):
  - R_0 at T_0, before the tier has started anything;
  - R_end after E, when the tier's other processes have all ended (B0).

  Anything else in the container, a daemon included, is the rest.
- **The rest of the container during a boundary reading.**
  - The tier reads `usage_usec` at the start and at the end of the reading. The rest is the difference minus the probe's own CPU.
  - When the rest exceeds a twentieth of the reading's wall time (REST_MAX_MILLI = 50, in thousandths of one core), the reading
    counts with factor 1.
- **f is the lowest factor of all the tier's readings.** Those are R_0, R_end when it is taken, the sampler's (unchanged: it runs
  while a set with a cap runs) and the readings after timed sets.
- **When R_end is taken:** when C, read at E, exceeds S. C at E is the C of the verdict, so R_end is decided on the final C (N6).
  Otherwise no factor can change the verdict, since C ≤ S implies C / f ≤ S for every f ≥ 1.
- **What follows from the form:**
  - **f ≤ R_0's factor, and f ≤ R_end's when it is taken.** Neither boundary reading runs beside a process of the tier, and either
    counts 1 when anything else of the container ran beside it.
    - So no load inside the container raises f above the lower of the two boundary factors.
    - On a host that is quiet at either end, f = 1.
    - This covers the tier's own processes (F2), a process that a step detached (F9: it has ended before R_end), another tier in the
      same container (N4) and a session's other command (F3's t0).
  - **The other readings lie beside the tier's own load** (N5). A sampler reading runs beside the pool, so it can read above a reading
    taken alone at the same moment. It can only lower f, never below 1, and never raise it above the boundary factors. So through
    them the tier's own load can at most keep f from falling below the boundary factors; it cannot raise f above them.
  - **Whenever f can change the verdict, every instant of the tier lies between R_0 and R_end,** since R_end is then taken. f is at
    most the lower factor of the two. One factor, the lowest, divides all of C, so no part of C is discounted more than "the lower of
    its neighbours' factors" would. No reading is taken because of what a step is (F3).
  - **Any reading beyond R_0 and R_end can only lower f.** So the sampler's schedule and the readings after timed sets are not part
    of the soundness argument.
- **A probe that fails,** or a quiet CPU recorded for other files or other programs (B7), fails the tier with the row `probe`, as now.
  t0 now runs the probe (R_0), so this holds for t0 too.

**B3. The share** (F1, N1, N2, N3). As in revision 2 (appendix B):
- Q is the smaller of the CPUs of the cgroup's `cpuset.cpus.effective` (else the CPUs online) and the quota over the period of each
  numeric `cpu.max` of the cgroup and its visible ancestors;
- it is read once, at T_0, with bash's own redirections and arithmetic;
- S = B × Q, in integer microseconds, rounded down;
- what B3 assumes (N1) and `cpu.max.burst` (N2) are as there.

Round 2 found that B3 read by bash alone gives Q = 2 under every lever it tried.

**B4. The limit** (F5; revision 3: F9, N11).
- L = 3 × B: 180 s for t0 and 1,800 s for the gate, counted from T_0. It is a constant.
- **L bounds the tier's span and every process of the tier.** Everything the tier runs after T_0 ends by T_0 + L:
  - the prelude;
  - each step;
  - each of the tier's processes, whatever session it moved to (B0);
  - each reading;
  - the seed's publication;
  - the tier's own waits.
- **At T_0 + L the supervisor ends the tier:** TERM to every one of the tier's processes still running, the tier's bash among them,
  and KILL K = 5 s later to any that remains. On TERM the tier's bash writes `OVER LIMIT` for each step and reading still running, and
  its table.
- **The total line comes by T_0 + L + G, whatever ends the tier** (G = 15 s).
  - The tier's bash hands its verdict to the supervisor when it prints it.
  - When the tier's bash ends without handing one, for whatever reason (an `exit` in a function, an unbound variable under `set -u`,
    a KILL, the limit), the supervisor prints the total line itself: `FAILED, wall-clock limit` when L ended the tier, `FAILED, no
    verdict` otherwise. It then exits non-zero (N11).
  - The supervisor ends the tier's processes before it prints, so nothing of the tier outlives the total line.
- **One way** (the builder's choice; the self-test checks the property):
  - `scripts/gate.sh`'s first line, for t0 and gate, `exec`s `/usr/bin/python3 -I -S` with a supervisor of a few lines, passing
    gate.sh's path and an argument that marks the supervised run. An argument is part of the command, not of the environment, and a
    run that carries the marker without the supervisor fails the check of B0;
  - the supervisor calls `prctl(PR_SET_CHILD_SUBREAPER, 1)` and starts `/usr/bin/bash --noprofile --norc scripts/gate.sh <marker>
    <tier>` as its child, with a pipe for the verdict. It keeps the clock of L from its own start, a few ms before T_0, so its limit
    falls a little early: the strict side. It reaps every orphan given to it, and does the rest of this item;
  - the supervisor reads no variable: `-I` keeps Python's own (`PYTHON*`) out, and `-S` its site files. It hands the caller's
    environment to the tier's bash unread, since the steps run in it;
  - the tier's bash finds its processes as the supervisor's descendants (`/proc/<pid>/task/<tid>/children`, or the parent field of
    each `/proc/<pid>/stat`), read with builtins.
- A step may still get the time left of L as its own `timeout` (`/usr/bin/timeout`), for its row. The supervisor's limit holds without
  it.
- **B ends nothing.** A step is not ended for its CPU either. A tier over its share runs to its end, bounded by L, so that every step's
  verdict is in the table. "Stop at the first failure" stays as it is.

**B5. The verdict** (the `total` line), the first that applies:
- **FAILED**, as today, when a step failed, a set is `OVER CAP`, the probe failed, or the check of the tier's processes failed (row
  `processes`, B0);
- **FAILED, wall-clock limit**, when W > L, or when L ended anything of the tier (a step, one of its processes, a reading, the
  publication, the tier itself), whatever C is;
- **FAILED, over budget**, when C / f > S. This alone is "fails only over its budget";
- **ok** otherwise.

**FAILED, no verdict** is the supervisor's line when the tier's bash ended without a verdict (B4).

The line prints W and L, C, f, C / f, Q and S. It notes "wall over the budget" when W exceeds B, so that a reader sees the case of
section 3, (ii).

**B6. The fallback.** As in revision 2, with W ending at E:
- When `usage_usec` cannot be read at T_0, or Q cannot be computed, the tier runs under today's rule, with W: each step gets the time
  left of B from T_0 as its `timeout`, and the tier is over budget when W exceeds B.
- When the reading at E fails, the tier is judged by W against B.
- So a tier without both CPU readings passes only within B of wall time, counted from T_0.
- The supervisor, the check of the tier's processes and their end (B0, B4) hold in the fallback too.

**B7. Nothing from the environment** (F1, F4; revision 3: F7, F8, N9).
- **Constants of `scripts/gate.sh`:** B, L, the factor 3, G, K, REST_MAX_MILLI, PROBE_PERIOD_S, the paths `/proc/self/cgroup`,
  `/sys/fs/cgroup` and `/sys/devices/system/cpu/online`, the file names under `/sys/fs/cgroup`, and the absolute paths of the
  judgement's programs (below).
- **Committed files:** the probe's files, and its quiet CPU in `scripts/gate-costs.tsv` with the probe's hash.
- **The judgement** is the code that the verdict depends on: the clock; `usage_usec`; Q; each reading's CPU, its P and its factor; f;
  the probe's validity check; the tier's processes and their end; the limit; the verdict and the total line. The probe is part of it.
- **The judgement's programs** (F7). The judgement finds no program through PATH and gives none the caller's environment.
  - **In gate.sh's own bash** it uses builtins and arithmetic only, on what it reads with redirections: the cgroup files, `/proc`, and
    the tier's own files (the readings' log; the output of `times`, written to a file of the tier's). Today's `probe_factor_milli`
    (`awk`), `cpu_record` (`sed`, `awk`, `mktemp`) and `probe_file_hash` (`bash`) become builtins and arithmetic, or programs of the
    next item.
  - **The clock** is `EPOCHREALTIME`, which bash does not take from the environment. `SECONDS`, which bash does take, is not read
    (`docs/notes/plan-change-3-r3.md`, section 2).
  - **Every program the judgement runs is named by an absolute path that is a constant** of `gate.sh` or `gate-probe.sh`, and starts
    under `/usr/bin/env -i` with constants.
    - That includes the probe's interpreter: `/usr/bin/env -i <constants> /usr/bin/bash --noprofile --norc <the probe's path>`, and
      the same for `--hash`.
    - Under `env -i` no `BASH_ENV`, imported function, `LD_*` variable, JVM option or locale of the caller reaches the program.
  - **Where those paths are:**
    - the image's directories, which the container's user cannot write: `/usr/bin`, `/bin` and `/opt/java/openjdk/bin` are root's,
      mode 755, and the container runs as uid 1000;
    - and the pinned Lean toolchain's own directory, named by its version: `/cache/elan/toolchains/leanprover--lean4---v4.34.1/bin`.
      Neither elan's proxy, nor `$ELAN_HOME/settings.toml`'s overrides, nor `lean/lean-toolchain` chooses the probe's Lean (N9).
  - **A program that starts a step** (`/usr/bin/timeout`) gives the step the tier's environment, as now. Its own arguments are the
    judgement's.
  - **On the record** (`docs/notes/plan-change-3-r3.md`, section 5): the probe started this way read 1,578 to 1,632 ms from a caller
    whose PATH held a failing stand-in for every program the judgement uses today and whose `BASH_ENV` burned CPU in the probe, and
    1,581 to 1,659 ms from a plain caller. No stand-in ran. Started as revision 2 did, the same probe read 2,296 ms under that
    `BASH_ENV`.
- **The probe's work** (F8). Each program of the probe is given, as constants of `gate-probe.sh`, what it would otherwise size from the
  machine:
  - **its JVMs** (`javac` through `-J`, and `java`): one processor and a fixed memory, `-XX:ActiveProcessorCount=1` and
    `-XX:MaxRAM=2g`, and the collector that this view selects, `-XX:+UseSerialGC`. JDK 21 then takes its processor count from the
    flag, not from the cgroup's quota, its cpuset, the caller's CPU mask or the CPUs online; and it sizes its heap from the flag's
    memory, not from `memory.max`;
  - **Lean**: one thread, `-j1`, not the CPUs online.
  - So the probe's work is the same in every container: the agent's (Q = 2), the merge gate's (Q = 4), under the caller's CPU mask,
    and under any memory limit. One quiet CPU serves every Q. A quiet CPU for each Q would list the containers.
  - **On the record** (`docs/notes/plan-change-3-r3.md`, sections 3 and 4):
    - with these flags, the JVM's final flags (`-XX:+PrintFlagsFinal`) are the same in the container's own view, under `taskset -c 0`
      and in an emulated view of four cores and 16 GiB, but for the CDS archive's address, which differs between any two starts.
      Without them, the collector, the heap sizes and the GC and compiler threads differ between the three;
    - over 7 interleaved rounds at load 3.8 to 5.7, revision 2's probe read 102 to 414 ms more in the four-core view than in the
      container's own, in 7 of 7 rounds (round 2's F8: 83 to 405 ms over 16 rounds);
    - revision 3's probe read 1,591 to 1,668 ms in the own view, 1,582 to 1,738 under `taskset -c 0` and 1,580 to 1,690 in the
      four-core view. Within a round the three differ by 3 to 100 ms, in no fixed order.
  - The values (one processor, 2 GiB) are the builder's to keep or change in step 1. A change comes with the quiet CPU measured again,
    since the hash covers them.
- **The probe's identity.** Its hash covers `gate-probe.sh` (and so the constants above: the paths, the toolchain's version, the
  flags), `Probe.java`, `Probe.lean`, and the JDK's `/opt/java/openjdk/release`.
  - So a change of the image's JDK, of the probe's toolchain or of its flags needs a new quiet CPU.
  - The self-test checks that the toolchain named in `gate-probe.sh` is `versions.toml`'s Lean pin, so that a pin change reaches the
    probe and its quiet CPU.
- **The quiet CPU is an upper bound** of the probe's CPU on a quiet host (F2), as in revision 2.
  - A new line is the highest of 15 runs, measured with the probe's own constants, with the host's load recorded. Step 3 changes
    `docs/notes/probe.md`'s method to say so.
  - The line on record, 1,966 ms, was measured for the old files, so step 1 measures a new one. Revision 3's probe read 1,580 to
    1,738 ms here at load 3.8 to 5.7.
- **C and Q** are read by bash's own redirections from the files above. No command's output and no variable is read for them.
- **Variables still read:** `GATE_CPU_STAT` reaches the throttle column only, and `FAKE_PROBE_MS` only the self-test's stand-in
  function.
- **The pool's width** (`gate_jobs`, which runs `nproc`) is not part of the judgement. A wider pool adds contention, and C counts it.
- **The program's start, out of scope.** What runs or is loaded in the gate's own processes before their first line is the program, not
  its input, as gate.sh's own text is:
  - the interpreter that starts gate.sh, and the supervisor's (B4: it reads no variable and hands the environment to the tier's bash
    unread);
  - what the caller's environment makes such a program run or load as it starts: bash's start-up file (`BASH_ENV`), the functions it
    imports, `SHELLOPTS` and `BASHOPTS`, the dynamic linker's `LD_PRELOAD` and its kind.

  No line of gate.sh can see these, so no rule of gate.sh closes them. Revision 3 keeps them from going further:
  - the Makefile names `/usr/bin/bash` for its tiers, so no PATH entry chooses the gate's interpreter;
  - every program that the judgement starts after the first line starts under `env -i`.

  The merge gate runs with the operator's environment in a fresh container.
- **The toolchain's files.** The pinned toolchain's directory is on the shared volume, which the container's user can write. Writing
  into it changes the pinned Lean itself, for every Lean check in every container. It is out of scope for the same reason as gate.sh's
  own text.

**B8. Unchanged, but for one point** (F6; revision 3: N10).
- **Unchanged,** as in revision 2:
  - each set's cap and its own factor (the lowest reading that overlaps its run);
  - `TIMED_REVIEW_SETS`, and the sampler's schedule;
  - every timeout inside a step: the differential's and conformance's per-run timeouts (D13, read by `same-behavior.md`), and the
    generator step's unit timeouts. They decide outcomes; they are not budgets;
  - the memo.
- **Changed: when the Gradle seed is published** (F6).
  - The seed is published when no step failed, no set is over its cap, the probe and the check of the tier's processes did not fail,
    and L ended nothing. This comes before the end of the tier's processes, R_end and the budget verdict, inside C and W.
  - Revision 1 kept "a passing tier". Passing needs the verdict, the verdict needs C, and so C could not include the publication.
  - A tier over its share has run every step to its end, since B ends nothing.
  - Publishing it stores nothing incomplete. A Gradle cache entry is written under a temporary name and renamed into place whole
    (`docs/notes/build-cache-incident.md`, item 1), and the seed copies entries the same way (round 2, question e).
  - M3-T13d's incident was two builds at once in one checkout, which the per-checkout lock now prevents (N10). Revision 2 cited it as
    "a build that was ended stored an incomplete output", which the incident note does not say.
  - Publishing before the tier's processes end is today's order: a passing tier publishes with its Gradle daemon still running.

**B9. The deep tier.** As in revisions 1 and 2: no budget, no limit and no R_0 (PLAN §10.1: "Hours, unattended"). The same holds for
the gate it runs first (`GATE_FRESH=1 tier_gate`).
- It runs under the supervisor too, so its processes end at its end. The supervisor sets no limit for it.
- Its table may print C, from T_0, as a reading with no verdict on it.
- A hang there is caught as today: by the timeouts inside its steps and by triage reading its log.
- Decision "M4-S3", item 9 still keeps a long run off the host while a merge gate runs. That item's (c) loses "cut at its budget"
  (section 8).

**What the form refuses, where a list would take.**
- No exemption by host load. The 1-minute load counts the gate's own processes: a gate alone puts it at 8 to 10 (decision
  "M4-S2, continuation").
- No exemption by step. The Gradle step is in C through the cgroup.
- No exemption by process. No process is the tier's, or not, by its name, its command or its session. A process the tier started ends
  before E; one that was there at T_0 is the rest.
- No discount by CPU pressure (PSI). The pressure counts the tier's own waiting too.
- No load inside the container raises f above the boundary readings' factors: not the tier's own, not a process it detached, not
  another tier's, not a session's command.
- No CPU of the container between T_0 and E escapes C, except the probe's own, and no reading subtracts more than the container used
  while it ran.
- No part of the tier runs past T_0 + L: not a step, not a process it detached, not a reading, not the publication.
- No program of the judgement is found through PATH or chosen by a file of the caller's, and none receives a variable of the caller.
- No sizing of the probe comes from the container.
- No command's output and no variable reaches Q, S, C or f.
- A tier over its share is over budget on any host. A tier without both CPU readings is judged by wall time.

### Round 2's findings and notes under revision 3

"`rule2` x" is line `rule2 x` of `tests/fixtures/review/M5-cpubudget/expected/step0-r2.txt` (round 2). "Readings" is
`docs/notes/plan-change-3-r3.md`. The verdicts in the last column are revision 3's, worked by hand on the same scenarios.

| Finding | Revision 3's rule | On the record | Round 2's scenario under revision 3 |
|---|---|---|---|
| **F7.** PATH and `BASH_ENV` reach f, P and the probe | B7, "the judgement's programs": builtins and arithmetic in gate.sh's bash; every program by an absolute path that is a constant, under `env -i`, the probe's bash included. B1: a reading's P is at most the container's CPU over it | Readings, section 5: from a caller with stand-ins on PATH and a `BASH_ENV` that burns in the probe, 1,578 to 1,632 ms, exit 0, no stand-in run; from a plain caller 1,581 to 1,659; started as revision 2 did, 2,296 | `rule2` r2-F7, `BASH_ENV`: the probe reads as from a plain caller, f = 1, and the t0 of 150 is **FAILED, over budget**. An `awk` first on PATH: no `awk` is found through PATH, f = 1, **FAILED, over budget**. A `sed` first on PATH that made P 600 s: no `sed` is found through PATH, and P is at most the container's CPU over the readings, about 2 s; C of about 148 is **FAILED, over budget** |
| **F8.** The probe's work depends on Q | B7, "the probe's work": one processor, 2 GiB and the serial collector for its JVMs, one thread for Lean, constants under its hash | Readings, sections 3 and 4: the JVM's final flags equal in three views; revision 2's probe +102 to +414 ms in the four-core view in 7 of 7 rounds; revision 3's within 3 to 100 ms across the three views, in no fixed order | `rule2` r2-F8: the merge gate's R_0 and R_end read like an agent's quiet runs, which the quiet CPU bounds, so f = 1 on a quiet host. C 2,550 against S 2,400 is **FAILED, over budget** |
| **F9.** A detached process outlives the tier | B0, "the tier's processes": the supervisor's descendants, kept by the subreaper; all end before E. B4: at T_0 + L the supervisor ends them | Readings, section 6: under a subreaper a step's `setsid` process had the tier for its parent and ended at the tier's end; without one its parent was PID 1, and it ran on | `rule2` r2-F9: the detached process is ended at the end, before E. The 1 s it did is in C; the other 99 are never done. C 21 is **ok**, and nothing of the tier runs after the verdict. Had the tier's end come after T_0 + L, the process would end at T_0 + L, and the tier is **FAILED, wall-clock limit** |
| **N5.** The pool's readings in a quiet middle | The property's third item: f ≤ the lower boundary factor; the other readings only lower it | — | `rule2` r2-N5: f 1.017 ≤ 1.05, **ok**, as under revision 2. The bound is that of the boundary readings, taken beside nothing of the tier |
| **N6.** R_end decided on an earlier C | B0 and B2: E is read once the tier's processes have ended, and R_end is decided on C at E, the C of the verdict | — | `rule2` r2-N6: C at E is 120.050 > S, so R_end is taken. A quiet end gives f = 1 and **FAILED, over budget**; an end as busy as the start (1.05) gives **ok**. Either is decided on the final C |
| **N7.** A 16th quiet run above the highest of 15 | Unchanged: a t0 needs both ends above it, and the excess is the tail | — | — |
| **N8.** A cold probe | Unchanged: R_end, after the probe ran at R_0, covers it when the end is quiet | — | — |
| **N9.** A file chooses the probe's Lean | B7: the probe's Lean by its toolchain's path, named by the pin; the hash covers it; the self-test checks it against `versions.toml` | Readings, section 1: `settings.toml`'s overrides are empty today | The probe runs 4.34.1 whatever the overrides say. The steps' Lean is not this task's: since M5-t0warm (`92a75905`, on `main`) the cli, conformance and emit tests are keyed on `lake --version` in `lean/`, the toolchain that ran |
| **N10.** B8's citation | B8 cites what the incident note says | — | — |
| **N11.** The tier's own code ends it without a total line | B4: the supervisor prints `FAILED, no verdict` when the tier's bash ends without handing a verdict | — | An `exit` in a function, or an unbound variable: **FAILED, no verdict**, a non-zero exit, by T_0 + L + G |

Round 1's findings F1 to F6 and notes N1 to N4 keep revision 2's rules (B1 to B3, B5, B6), but for the points above. So the verdicts of
revision 2's table stand: `rule2` 1 to 7, N3 and N4, which round 2 found `rule2.py` to give (its question f). That table is in
appendix B.

**What revision 3 costs.**
- The supervisor: one `python3 -I -S` start per tier, 12 to 13 ms of CPU, before T_0.
- R_0 with revision 3's probe: about 1.6 CPU s, which P leaves out of C, and 1.2 to 1.4 s of wall at load 2.4 (revision 2's probe:
  1.1 to 1.4 s). So each commit's hook waits about that much longer.
- The check of the tier's processes at T_0: one orphaned process.
- **A tier ends the Gradle daemon that it started.**
  - When a step finds no daemon and starts one, the tier ends it. The next tier that runs Gradle and finds none starts its own. On
    record, `./gradlew help` with a cold daemon took about 12 s (`docs/notes/t0-budget.md`).
  - The cost falls only on a tier whose Gradle step runs (not memoized) with no daemon from outside a tier. t0's Gradle step is
    memoized under what the tests read, and rule 5's command after a merge of `main` starts a daemon outside any tier, which no tier
    ends.
  - The merge gate's container is fresh, with no daemon, as today.
- R_end runs only when C exceeds S. The other readings are reads of files.

---

## 3. What the rule does, on the record (revision 3)

Revisions 1 and 2 of this section are in appendices A and B. Revision 3 changes four things in revision 2's text:
- "exact on a quiet host" now holds in the merge gate's container too (F8);
- the lemma's clock ends at E, and the tier's processes all end inside W (F9);
- the bound of a host busy at both ends is the boundary readings' (N5);
- what the rule does not fix gains two items: work handed to a process that was there before the tier, and the program's start.

**It never fails a run that the wall clock from T_0 passes.**
- C / f ≤ C. The container cannot use more than Q cores, so C ≤ Q × W, up to a burst (B3).
- So C / f > Q × B implies W > B, on any host.
- W counts from T_0, the first line of the tier under the supervisor, to E, after the tier's processes have ended. Today's clock runs
  from `run_tier` to the last step. So a run can fail under the rule and pass today when its prelude is long (a fresh worktree's first
  tier, whose prelude copies the seed: F6), or when its end waits for a process that a step left running (F9). Both are work that
  today's rule does not see.

**It passes two kinds of runs that today's rule fails:**
- (i) runs that the host slowed, by giving the container fewer than Q cores. This is the purpose.
- (ii) runs that leave part of their Q cores idle: a serial phase, a wait for Gradle's lock, a sleep. This holds on a quiet host too.
  - Such a run passes while its CPU stays under S, up to L.
  - t0's last quiet run used 1.44 of its 2 cores: M5-T9, 45.3 s at load 1.13, about 65 CPU s in its rows (`docs/runs/M5.md`). A
    quiet t0 of that shape passes up to about 83 s.
  - No gate on record ran on a quiet host with its container's CPU read, so the gate's share of idle cores is not known.

**"Exact on a quiet host", read against this.**
- **f is 1 on a host that is quiet at the tier's start or at its end, in every container.**
  - f ≤ R_0's factor and f ≤ R_end's (B2).
  - A reading taken alone on a quiet host has factor 1 against a quiet CPU that bounds such readings (B7).
  - The probe's work no longer depends on the container (B7, F8), so the merge gate's four cores do not raise its readings.
  - So the CPU is judged as measured: no discount and no margin.
- **The tier's own load cannot change that.** The boundary readings run beside no process of the tier, a detached one included, and
  count 1 beside anything else of the container.
- The budgets and S are not raised, and C counts every process from T_0 to E, so no work escapes the count.
- (ii) is the one way the rule is less exact than the wall clock on a quiet host. It is what P2's answer accepted for now.
  - Every table keeps W and B5's note.
  - Checkpoints still read the merge gates' wall time against decision "M3-plan", item 4.

**The over-budget-only runs of section 1, read under the rule.** The record has neither the container's CPU nor its quota for them,
so the verdicts below are bounds and estimates. The first gate under the rule prints both readings.
- Revision 3 does not change the table's verdicts.
- Its f is at most R_0's, which no run on record took. Round 1's readings taken alone (factors 1.000 to 1.056 at host loads up to
  19) put R_0 near 1, and every verdict below already holds at f = 1.
- Its C adds the prelude, which in a checkout that has run a tier before copies only the entries it lacks, and the end of the tier's
  processes.

| Runs | Where the budget cut | Under the rule |
|---|---|---|
| t0, 11 tables (M4: 2853, 2867, 2881, 2924, 3503, 3508, 3939, 4489, 4812; M5: 43, 148) | the Gradle step, after a merge of `main` or a change that reruns a module's tests (its `cpu` 0.0: the work is in the daemon) | **Mostly over budget again, as it should be.** The cgroup counts the daemon. A cold Gradle test run is about 155 to 230 CPU s (`docs/notes/budget4.md`), over t0's 120; alone the step took 87.9 to 180.9 s. That work is real. The fixes stay M5-t0warm and rule 5's "build first". |
| t0, 4 tables (M4: 2648, 4428, 4604, 5040), one run in M4-genmem's prose and M5-T9's two | the affected smoke differential, Gradle warm | **Pass**, unless the smoke's remainder exceeds what is left of 120. M4-T5a's same T0 later passed in 29.6 s with 33.7 CPU s in its rows. |
| t0 on branch `M5-t0warm`, 5 runs, one at load 0.97 | the smoke over all 11,414 methods (the change was to `build-logic/`) | **Over budget again.** The smoke alone was 318.1 CPU s (`docs/runs/M5.md` on that branch). M5-diffmemo's memo, not this rule, made it pass. |
| gates, 12 tables (M4: 2513, 2626, 2814, 3037, 3458, 3639, 4086, 4162, 4211, 4536, 4691, 4926) and 3 more in prose | review sets, the determinism check, the differential, the packages | **Likely pass.** The rows' CPU at the cut was 330 to 824 CPU s, leaving 376 to 870 of a two-core share of 1,200 for the Gradle daemon and the cut steps' remainder. |
| gates in M5 (113, 314, 421) | review sets, determinism, the differential | **Likely pass.** The rows held 544, 426 and 1,282 CPU s. M5-diffmemo round 2's `time` gave 1,541.8 CPU s in 603.8 s, 2.55 cores, so its container had a quota over two and a share of at least 600 × its quota. |
| the 5 M4 gates with a set over its cap (3199, 3393, 3740, 3792, 3909) | — | **Still failed:** `OVER CAP` is a failed step (B5). |

**What the rule does not fix.**
- **CPU inflated under heavy throttling.** In M4-T6 round 2 (`docs/runs/M4.md`, line 3168) and round 5 (line 3725), sets read 69.8
  to 95.1 CPU s, with 2,000 or more throttled periods.
  - That is two to three times what they read in other gates: `M2-T1a` read 95.1 there and 31.4 in M5-T9's gate.
  - The probe read 1.00 throughout. In M5-T9's gate it read 1.00 to 1.06 at host loads of 7.5 to 18.
  - So the factor seldom discounts anything, and a tier's CPU can still grow with the host.
  - Such a tier fails on its CPU. That is the strict direction: it never hides a regression, but some failures caused by the host
    remain.
- **A host busy at both ends of a tier and quiet between them** (N5).
  - f is then at most the lower of the two boundary factors. In a gate it is the lowest reading, which may be a sampler reading beside
    the pool: 1.00 to 1.15 on record, 1.02 in M5-diffmemo's gate. t0 has no reading between, so there it is the lower of R_0's and
    R_end's factors.
  - The CPU of the quiet stretch is then discounted by up to the lower boundary factor. Readings taken alone on record never exceeded
    1.056, at host loads up to 19. So the bound is about 5 % of that stretch's CPU.
- **Work handed to a process that was there at T_0.**
  - A step can ask a process that the tier did not start, such as a Gradle daemon that a session started, to do work. That work's CPU
    is in C while the tier runs; what the process does after E is in no tier's C, as today.
  - The tier cannot end such a process without ending a session's own, or another tier's (N4).
  - In the merge gate's fresh container the processes at T_0 are those that start the gate (`tini`, `ops/sh`'s bash, `make`), and
    none of them takes work from a step.
- **The program's start** (B7): what the caller's environment makes the gate's interpreter, or its supervisor, run or load before its
  first line. It changes the program, as an edit of `gate.sh` does.
- **The sets' caps read their factor beside the gate's own pool.** That is F2, for the sets, outside this task (B8): follow-up
  **M5-capfactor** (section 8). Revision 3's probe (F8) and its programs (F7) serve the sets' caps too, since they share the probe and
  `probe_factor_milli`; so in the merge gate a set's factor no longer reads the four cores.
- **Cold work.** A cold Gradle build, a first `lake build` of a changed runtime, or a fresh worktree with an empty memo or seed is
  work. It stays over budget where it exceeds the share.
- **Time.** An over-budget gate now runs to its end instead of stopping at 600 s, up to 30 minutes. That costs the session the wait
  and the host the load, and buys a verdict for every step.

---

## 4. The edits

### Edit 1 — `PLAN.md` §10.3, item 8

**Old:**

```markdown
8. **Enforced budgets.** Over budget means trimming or parallelizing, never raising the budget.
```

**New:**

```markdown
8. **Enforced budgets, judged by the work and not by the host's load.** A tier (t0, the gate) is over its budget only when its CPU seconds, divided by the probe's load factor, exceed its share: the budget's seconds times the cores that its container's own cgroup gives it. The CPU is the whole container's from the tier's first line to its end, daemons included and the probe's own excepted. The factor is the lowest of the probe's readings during the tier over the probe's quiet CPU, never below 1, as for a review set's cap (M3-T13c). The readings include one at the tier's start and one at its end, taken while none of its processes runs, so no load inside the container raises the factor, and on a host that is quiet at either end nothing is discounted. The tier's processes are every process it starts, whatever session it moves to, and all of them end before the tier's end. The budget ends nothing: the tier runs to its end, or to a wall-clock limit of three times the budget from its first line, which ends whatever of it still runs and so catches a step or a reading that has stopped making progress; a tier that reaches the limit has failed and is not over budget only. Where the container's CPU cannot be read, the budget is wall-clock time from the tier's first line. The budgets, the share's rule, the limit, and the probe's programs, environment and view of the machine are constants of `scripts/gate.sh` and `scripts/gate-probe.sh`, and no program that judges a tier is found through `PATH`. Over budget means less work (trimming, memoizing, moving checks to T2), never raising a budget, its share or its limit.
```

**Reason.**
- This is the person's decision, as a rule a builder can implement and a reviewer can check: section 2, B0 to B7.
- Revision 2 changed this text: the cores come from the container's own cgroup, the CPU counts from the tier's first line, the
  readings include the tier's two ends, and the limit ends the tier, not only its steps. Revision 1's text is in appendix A.
- Revision 3 changed it again: the tier's processes are every process it starts, and all of them end before its end (F9); the probe's
  programs and its view of the machine are constants, and no program that judges a tier is found through `PATH` (F7, F8). Revision
  2's text is in appendix B.
- "Parallelizing" goes. It shortens the wall time but not the CPU, so it no longer brings a tier under its budget. It still shortens
  a session's wait.
- §10.1's table keeps "≤ 60 s" and "≤ 10 min, **enforced**": the budgets do not change, only how they are judged.

**Affects** (section 8): every t0 and gate from M5-cpubudget's merge on, in every milestone after it.

### Edit 2 — `PLAN.md` §15, the line "Verification cost creeps up"

**Old:**

```markdown
| Verification cost creeps up until T1 is slow | Enforced budgets; memoization; golden-driven selection; second-run speed is part of M1 acceptance |
```

**New:**

```markdown
| Verification cost creeps up until T1 is slow | Enforced budgets, judged by CPU over the probe's load factor, so that the work fails a tier and the host's load does not (§10.3 item 8), with a wall-clock limit of three times the budget for a tier, or a step of it, that hangs; every table keeps the wall seconds, and the checkpoints read the merge gates' wall time (decision "M3-plan", item 4); memoization; golden-driven selection; second-run speed is part of M1 acceptance |
```

**Reason.** The mitigation now says what it measures. It also names where wall-clock regressions are still seen: case (ii) of
section 3. Revision 2 changed "for a step that hangs" to "for a tier, or a step of it, that hangs" (B4).

**Affects:** no task.

### Edit 3 — `CLAUDE.md` and `AGENTS.md`, "Never"

The line is the same in both files.

**Old:**

```markdown
- Raise a time budget, or an input count to "gain confidence".
```

**New:**

```markdown
- Raise a time budget, its CPU share or its wall-clock limit, change the probe's quiet CPU except by measuring it as `docs/notes/probe.md` says, or raise an input count to "gain confidence".
```

**Reason.**
- The judgement now has three numbers besides the budget: the share's rule, the limit, and the probe's quiet CPU.
- Lowering the quiet CPU raises every factor, and that loosens the judgement. Raising the limit hides a hang longer.
- The cores of a container are the person's (`ACHATES_DOCKER_ARGS`), not a session's, so the line does not name them.

**Affects:** every role. The reviewer of M5-cpubudget checks `scripts/gate.sh` against it.

### Edit 4 — `CLAUDE.md` and `AGENTS.md`, "Always", the bullet on `make t0` and `make gate`

The bullet is the same in both files.

**Old:**

```markdown
- Run `make t0` before committing (the hook enforces it); `make gate` once before a merge or a review request. A run that fails only over its budget, with every step that finished ok, counts: record its table and the steps it cancelled, and do not rerun it. The merge gate (`ops/merge`) runs every step and must be green. This is `make gate`'s rule, not the commit hook's: a `make t0` that fails only over its time budget while the host is busy is not a failure outside your task; wait until the 1-minute load in `/proc/loadavg` is low, then run it again. It must pass; never `--no-verify`.
```

**New:**

```markdown
- Run `make t0` before committing (the hook enforces it); `make gate` once before a merge or a review request. A tier is over its time budget only when its CPU seconds, divided by the probe's load factor read while it ran, exceed its share, the budget times its container's cores (PLAN §10.3 item 8). The budget ends nothing; a tier, or anything in it, ends early only at the wall-clock limit, three times the budget from the tier's first line. A gate that fails only over its budget (every step finished and ok, no set over its cap, nothing ended by the limit) counts: record its table and do not rerun it. So does a gate whose limit ended a step that was still making progress on a busy host: record the table, the host's load and the steps the limit ended. A step that had stopped making progress is a failure. The merge gate (`ops/merge`) runs every step, is judged the same way and must be green. This is `make gate`'s rule, not the commit hook's: a `make t0` that fails only over its budget, or at its limit while the host is busy, is not a failure outside your task; wait until the 1-minute load in `/proc/loadavg` is low, then run it again. It must pass; never `--no-verify`.
```

**Reason.**
- **The meaning of "fails only over its budget" after the change:**
  - every step ran to its end and is ok;
  - no set is `OVER CAP`;
  - the wall-clock limit ended nothing: no step, no reading, not the tier;
  - the tier's CPU over the factor exceeds its share.

  There is no list of cancelled steps any more, because the budget cancels nothing. A run of the same tree reads about the same CPU,
  so a rerun would add nothing. The merge gate decides, as decision "M2-over-budget" says: it often reads results that the agent's
  gate stored, and it has more cores.
- **A run that the limit ended** is a failure, not an over-budget run. That is how a hang is caught. When the ended step was still
  progressing on a busy host, the gate counts as a cut gate counts today. When it had stopped, the stop is a bug to fix.
- **t0** keeps its rule: it must pass, and waiting for a lower load and running it again stays allowed. Under the new rule the load
  can still fail a t0, in two ways:
  - through the limit, at three times the budget;
  - through CPU inflated by heavy throttling, which the probe did not see on record (section 3).

  A t0 that stays over budget at a low load is the change's own work. After a merge of `main`, building first stays rule 5 of
  `plan/M5-tasks.md`.

**Affects:** every session's t0 and gate; triage's run records (they carry W, C, f, Q and S, and no "steps it cancelled"); the
operator's merge gates.

Revision 2 changed the sentence on the limit and the parenthesis after it (B4): the limit ends the tier, not only a step.

The "Commands" block of both files keeps "≤ 60 s" and "≤ 10 min": the budgets are unchanged.

---

## 5. Other texts that state the old rule

They are governance files or the person's, and change with edits 1 to 4.

**`agents/builder.md`, line 11, and `.claude/agents/builder.md`, line 18** (the same line).
- Old: `- Respect the budgets: T0 under 60 s, the gate under 10 min, a second gate run under 30 s. Over budget means trimming or parallelizing, never raising the budget.`
- New: `- Respect the budgets: T0 60 s, the gate 10 min, a second gate run 30 s, each judged by its CPU over the probe's load factor against the budget times the container's cores (PLAN §10.3 item 8). Over budget means less work, never raising a budget, its share or its wall-clock limit.`

**`agents/operator.md`, line 14.**
- Old: `` and give `ops/gate` a ten-minute time limit; the gate is budgeted to finish within that. ``
- New: `` and give `ops/gate` a time limit of thirty-five minutes; the gate ends itself at thirty, three times its budget, counted from its first line (PLAN §10.3 item 8). ``
- Without this edit the operator's own limit would end merge gates that the rule passes.
- The gate's verdict comes by thirty minutes and 15 s (B4's G). The five minutes left are for what `ops/gate` does around `make gate`.
- Revision 2 changed "ends its own steps" to "ends itself".

**`RUNBOOK.md`, line 1331.**
- Old: `` | The gate runs over its 10-minute budget | `ops/agent -d builder <M>-budget "make gate takes <N> minutes. Bring it under 10 by trimming or parallelizing (PLAN §10.3), never by raising the budget."` | ``
- New: `` | The gate is over its budget (its CPU over the load factor above its share, PLAN §10.3 item 8) | `ops/agent -d builder <M>-budget "make gate uses <N> CPU s over its load factor against a share of <S>. Bring it under by less work (PLAN §10.3), never by raising a budget, its share or its limit."` | ``

**The builder's and the architect's own texts** change in M5-cpubudget and after it (section 8):
- the header of `scripts/gate.sh` ("over budget means trim or parallelize");
- `docs/testing.md` §7;
- `plan/M5-tasks.md`, "Every task";
- `plan/M5.md`, rule 4 (c).

---

## 6. The builder task: M5-cpubudget

`[untrusted]`, builder, with a reviewer step 0 on the design and a reviewer step on the diff. The rule decides when a step and a tier
fail, so it is a check task under decision "M4-S3", item 6 (rule 1). It runs on a branch `M5-cpubudget` from `main`, after this note
is on `main`.

**Step 0 (reviewer).** Attack section 2 before any code. Write `docs/reviews/M5-cpubudget.md`.
- **Round 1** (done, `0a7d9355`) attacked revision 1, B1 to B9, with these questions:
  - Can a run pass whose work, on a quiet host with Q cores, exceeds its budget by more than case (ii) of section 3?
  - Can CPU escape C: a process outside the container's cgroup, a daemon started before the tier, or the subtraction of P?
  - Can f discount more than the load inflated the tier: the lowest reading, a reading taken after the tier, a reading over a set
    that ran alone?
  - Can Q be raised from inside the container?
  - Do L and B6's fallback ever pass a run without a CPU reading?
  - Does any environment variable reach B, L, S or the paths?

  It found F1 to F6 and notes N1 to N4. F3 showed that revision 1 listed cases, so the architect redesigned (rule 1 (d)):
  revision 2.
- **Round 2** (done, `640e332b`) attacked revision 2, B0 to B9, with the same questions and these:
  - Can anything run beside R_0 or R_end, and raise f, without making that reading count 1?
  - Can a stretch of the tier lie outside its two boundary readings, or a factor reach CPU that its readings do not bracket?
  - Can anything of the tier, outside a step, run past T_0 + L + G, or end without a total line?
  - Can a variable, a function, a PATH entry or the caller's CPU mask reach Q, S, C or the probe's run?
  - Does publishing the seed of a tier that is over its share store an incomplete output?
  - Does round 1's set (`probes.sh`, `tools/rule.py`) give revision 2's verdicts in the table after B9?

  It found F7 to F9 and notes N5 to N11. None showed that B2's form lists cases; each showed a class that revision 2 closed in part.
  The architect wrote revision 3, a rule of the form for each class (decision "M5-cpubudget, revision 3").
- **Round 3, the last** (PLAN §11.8), attacks revision 3, B0 to B9, with the questions of rounds 1 and 2 and these:
  - Can the caller choose a program that the judgement runs, or reach one, other than through what B7 calls the program's start: a
    PATH entry, a variable, a file that chooses a program, the locale?
  - Can the probe's CPU depend on the container under B7's constants: its cores, its memory, the caller's CPU mask?
  - Can a process that the tier starts leave the supervisor's descendants, or outlive E or T_0 + L + K? Can the tier end a process
    that it did not start?
  - Does a total line come by T_0 + L + G whatever ends the tier's bash? Does B0's check fail a run that lacks the supervisor?
  - Can B1's bound on a reading's P subtract more than the probe used, or leave out of C the CPU of anything but the probe?
  - Does round 2's set (`probes2.sh`, `tools/rule2.py`) give revision 3's verdicts in the table after B9?
- **If round 3 rejects the design,** the change is rejected and today's rule stays (PLAN §11.8: "The change is rejected; the current
  version stays; `STATUS.md` records the disagreement"). The architect then records the findings in `STATUS.md`, and under "Needs a
  human" what the person may decide.
- A finding outside a round's scope gets a follow-up id, as F2 for the sets' caps got M5-capfactor (section 8).

**Steps 1 to 3 (builder): `scripts/gate.sh`, `scripts/gate-probe.sh`, the Makefile and the self-test, then the docs.** They start
when step 0 approves the design.
1. **The supervisor, the span, the readings, the probe, the share and the limit.**
   - The supervisor and the tier's processes (B0, B4): T_0 under it; the check of the processes' form; the end of the tier's processes
     before E; the end at T_0 + L; the total line whatever ends the tier.
   - T_0 and E as B0 places them, and R_0.
   - C, with each reading's P bounded (B1), and Q and S (B3), read by bash's own redirections.
   - L over the tier's span (B4), with the row `OVER LIMIT`, and the total line's readings (B5).
   - The judgement's programs (B7): builtins and arithmetic in gate.sh's bash, the clock from `EPOCHREALTIME`, every program by an
     absolute path under `/usr/bin/env -i`. The Makefile's tiers run `/usr/bin/bash`.
   - `scripts/gate-probe.sh` with its programs, environment and view of the machine as constants (B7), and its hash over them and
     `/opt/java/openjdk/release`. Then a new quiet CPU line in `scripts/gate-costs.tsv`, measured as B7 says: the highest of 15 runs,
     with the host's load recorded.
   - Once in the session, a foreground command of eleven minutes (`sleep 660`). Record whether the session waited for it to its end
     (P4).
2. **The verdict, the fallback and the publication.** B5's verdict, with the row `processes` and the supervisor's `FAILED, no
   verdict`; B6's fallback; B8's publication. `--budgets` prints the budgets and the limits.
3. **Self-test checks**, one each, with stand-in functions in subshells as the probe checks do:
   - **Share and over budget.**
     - A tier whose W is over B and whose C is under S passes.
     - A tier whose C / f is over S fails "over budget" with every step finished.
   - **What C counts.**
     - A detached process that burns CPU, a stand-in for a daemon, is in C. So is one that burns CPU in the prelude, before
       `run_tier`.
     - The probe's own CPU is not.
     - **P's bound** (B1): a stand-in `times` that reads above the container's CPU over the reading subtracts only the container's
       CPU.
   - **The readings and f.**
     - Readings of twice the quiet CPU at R_0 and R_end halve C.
     - A reading under the quiet CPU counts as 1.
     - The lowest reading is the one used. A sampler reading below R_0's lowers f; one above it does not raise it.
     - A boundary reading with a CPU burner running elsewhere in the container counts as 1.
   - **R_end.** It is taken only when C at E exceeds S, and its CPU is in no C. With a stand-in `usage_usec` that grows between the
     last step and E, it is decided on C at E (N6).
   - **The tier's processes** (B0, F9).
     - A step that leaves a process in a session of its own (`setsid`), burning CPU: the process is ended before E, its CPU until
       then is in C, and none of it runs after the total line.
     - A process started before the tier, a stand-in for a session's daemon, is not ended, and its CPU during the tier is in C.
     - The tier's bash run with the marker but without the supervisor fails with the row `processes`.
   - **The limit.**
     - A step that runs past L ends with `OVER LIMIT`, and the tier fails as at its limit, not as over budget only.
     - A reading outside any step that stops making progress ends by L + G, with that verdict and a total line.
     - A tier whose steps end before L, but whose end takes W past L, fails at its limit.
     - A detached process still working at T_0 + L has ended by T_0 + L + K, and the total line comes by T_0 + L + G.
   - **The verdict whatever ends the tier** (B4, N11). A tier whose bash runs `exit 3` in a function, and one that reads an unbound
     variable, end with the supervisor's `FAILED, no verdict` and a non-zero exit.
   - **The fallback.** Without a cgroup reading, the tier is judged by W against B.
   - **Q**, with stand-in cgroup files:
     - `200000 100000` and `0-3` give 2;
     - `max` and `0-3` give 4;
     - `150000 100000` gives S of exactly 1.5 B;
     - `0-1,3` gives 3;
     - an ancestor's smaller quota wins;
     - `OMP_NUM_THREADS=64`, an `nproc` first on PATH and `taskset -c 0` change nothing.
   - **The judgement's programs** (B7, F7). The self-test's checks of the judgement give the same results with PATH set to a
     directory that does not exist, and with a `BASH_ENV` that would make any bash that reads it fail. The probe exits 0 from a
     caller whose PATH holds a failing stand-in for each of its programs.
   - **The probe's environment.** The probe still exits 0 with an unknown VM option in `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS` and
     `_JAVA_OPTIONS`, which a JVM that read them would refuse. This is the one real probe run among the checks.
   - **The probe's work** (B7, F8). The JVM's final flags with the probe's constants are the same with and without `taskset -c 0`, but
     for `SharedBaseAddress`. The toolchain named in `gate-probe.sh` is `versions.toml`'s Lean pin. The hash changes with
     `/opt/java/openjdk/release` (a stand-in file).
   - **The seed.** A tier over its share publishes it. A tier with a failed step does not, and neither does one that L ended.
   - **The environment.** No environment variable changes B, L, S or the paths.

   Then the docs:
   - `docs/testing.md` §7's rows for t0 and the gate;
   - the header of `scripts/gate.sh`;
   - `docs/notes/probe.md`'s method for the quiet CPU, and the probe's constants (B7);
   - a note `docs/notes/cpu-budget.md`, inspected and not assumed:
     - the cgroup fields read and their meaning;
     - the subreaper: `prctl`, what `execve` and `fork` keep of it, and how an orphan is given to it;
     - what bash takes from the environment (`EPOCHREALTIME`, `SECONDS`);
     - the JVM's flags and what `-XX:+PrintFlagsFinal` shows;
     - the image's tool paths and their owners, with where they come from (`ops/image`).

**Reviewer step.** The diff against B0 to B9 and step 0's findings. Fixtures go under `tests/fixtures/review/M5-cpubudget/`, within
the cap of 60 CPU s.

**Acceptance:**
```
bash scripts/gate.sh --self-test     # the checks of step 3 among them
bash scripts/gate.sh --budgets       # t0 60 gate 600, and the limits 180 and 1800
make t0                              # the hook; its table shows R_0, W, L, C, f, Q and S
make gate                            # once; the same, and B5's note when W is over 600 s
```

**Its merge.**
- The person commits the edits of sections 4 and 5 on the branch (`Role: human`), after the reviewer's approval and before
  `ops/finish M5-cpubudget`. The rules and the tool then change in one merge.
- The merge gate runs the branch's `scripts/gate.sh` after `main` is merged in, so it is judged by the new rule.
- `scripts/gate.sh` is not under `REVIEW_RE`, so `ops/merge` does not check the review. The operator runs `ops/finish` only after
  `docs/reviews/M5-cpubudget.md` says approved.

**Commands** (the operator, in order; rounds 1 and 2 and revisions 2 and 3 are done; round 3 is the last):
```
ops/agent reviewer M5-cpubudget "Reviewer step 0 of M5-cpubudget, round 3, the last (PLAN §11.8): attack revision 3 of the design (docs/notes/plan-change-3.md, section 2, B0 to B9, and the table of round 2's findings under it; its readings in docs/notes/plan-change-3-r3.md; decision 'M5-cpubudget, revision 3'), with section 6's questions for round 3. No code, no gate. Add round 3 to docs/reviews/M5-cpubudget.md: approved, or rejected with its findings. Commit."
ops/agent -d builder M5-cpubudget continue "M5-cpubudget (docs/notes/plan-change-3.md, section 6), steps 1 to 3, on revision 3 of the design, after step 0 approves it."
ops/agent reviewer M5-cpubudget "Reviewer step of M5-cpubudget (docs/notes/plan-change-3.md, section 6): the diff against B0 to B9 and step 0's findings."
# the person: the edits of sections 4 and 5 on branch M5-cpubudget, Role: human; then:
ops/finish M5-cpubudget
```
If round 3 rejects revision 3, the change is rejected (PLAN §11.8) and none of the lines after the first runs. The architect records
the findings in `STATUS.md` and puts what the person may decide under "Needs a human".

---

## 7. Points for the person

**Answered** (the person, 2026-10-08, about 22:25): P1 to P5 all as proposed, each option (a). The answers follow each point
below; the text of the points is kept as it was put to the person.

**Revision 2 keeps each answer.** It raises no new point for the person.
- **P1:** Q is still the container's cores. It is now read from the container's own cgroup files instead of `nproc`, which is
  what "the container's cores" means (F1).
- **P2:**
  - The gap that the answer accepted, idle cores (section 3, (ii)), is unchanged.
  - Revision 2 removes a discount that the answer did not accept: the tier's own load raising f (F2). On a host that is quiet at
    either end of the tier, f = 1.
  - The one residual is a host that is busy at both ends and quiet between them. That is not a quiet host, and the bound is about
    5 % (section 3).
- **P3:** L is still exactly three times the budget. It now counts from T_0 and bounds the whole tier (F5). G = 15 s is the time
  the tier has to end and print once L is reached, as `timeout --kill-after=5` gives a step 5 s today.
- **P4:** unchanged. The sleep of eleven minutes is still step 1's.
- **P5:** unchanged. The operator's line of section 5 now says "ends itself" in place of "ends its own steps". The thirty-five
  minutes cover the gate's thirty and G.

**Revision 3 keeps each answer.** It raises no new point for the person. The operator decided round 2's routing under the person's
standing OK of 2026-10-08, about 23:55 (decision "M5-cpubudget, revision 3").
- **P1:** Q is still the container's cores, read as revision 2 reads them. The probe now does the same work whatever Q (F8), so one
  quiet CPU serves the agent's two cores and the merge gate's four.
- **P2:**
  - The gap that the answer accepted, idle cores (section 3, (ii)), is unchanged.
  - Revision 3 removes a discount that the answer did not accept: the merge gate's four cores raising the probe's readings on a quiet
    host (F8). f = 1 on a host quiet at either end now holds in every container.
- **P3:** L is still exactly three times the budget, from T_0. It now ends every process of the tier, one that left its session
  included, and the total line comes by T_0 + L + G whatever ends the tier (F9, N11).
- **P4:** unchanged.
- **P5:** unchanged. The operator's line of section 5 ("ends itself at thirty") holds: the supervisor ends the tier and all its
  processes.
- **One cost the answers did not weigh:** a tier ends a Gradle daemon that it started, so the next tier that runs Gradle without a
  daemon starts one (section 2, "What revision 3 costs"). A daemon that a session starts outside a tier, as rule 5's command does, is
  never ended by a tier. The merge gate's container is fresh, as today.

**P1. Q: the container's cores (proposed), or a fixed two.**
- *Proposed:* the container's cores. A four-core merge gate's share is then 2,400 CPU s, which is what its 600 s on four cores
  allow today. On every host the rule is then never stricter than the wall clock (section 3).
- *A fixed two,* as the cap's 60 = 2 × 30, would judge every container alike. It would also judge the merge gate more strictly than
  today: a merge gate that keeps more than two cores busy over 600 s would fail. That is likely after a runtime change, which reruns
  every differential, conformance and package-build result once (`plan/M5-tasks.md`, "Every task", for M5-T2b).
- With the proposal, the cores of a container (`ACHATES_DOCKER_ARGS`) set its share, and they stay yours.
- *Answer:* the container's cores (B3 as written).

**P2. Exact on a quiet host.**
- The rule is exact on a quiet host for the work it counts. It is not exact for a run that leaves cores idle (section 3, (ii)).
- *Proposed:* accept that "for now". The wall seconds and B5's note stay in every table, and the checkpoints read the merge gates'
  wall time.
- *Not proposed:* a wall-clock rule for quiet runs only. It would need a reading that tells a quiet host from a busy one, and the
  record has none: the probe's factor read 1.00 to 1.06 at host loads of 7.5 to 18, and the load average counts the gate's own
  processes.
- *Answer:* accept the quiet-host gap for now, with the wall seconds kept in every table.

**P3. The limit: three times the budget** (proposed: exactly 3). A commit can then wait three minutes for its hook, and a session
thirty minutes for its gate.
- *Answer:* a limit of exactly three times the budget (B4 as written: 180 s for t0, 1,800 s for the gate).

**P4. A session's one command.**
- `ops/wait` says that Claude Code limits one command to ten minutes. A gate under the rule can run thirty.
- The records show gates of 603 to 616 s that finished inside sessions, so the image's limit may already be longer. I did not
  verify it.
- If it is not, sessions lose the longest gates. The fix is the person's: the image's `BASH_MAX_TIMEOUT_MS` (`ops/image`) at the
  gate's limit or more, or a pattern like `ops/wait`'s, which waits in calls under ten minutes.
- Step 1 of M5-cpubudget shows which applies, with a foreground command of eleven minutes that uses no CPU.
- *Answer:* measure it in M5-cpubudget's step 1. If a session's one command is limited, a session waits for a long gate in calls
  under ten minutes, as `ops/wait` does. No image change: `ops/image` and its `BASH_MAX_TIMEOUT_MS` stay as they are.

**P5. The other texts of section 5.** Without the operator's thirty-five minutes, the operator's own limit ends merge gates that the
rule passes.
- *Answer:* update the other texts of section 5 too (`agents/builder.md`, `.claude/agents/builder.md`, `agents/operator.md` with
  thirty-five minutes, `RUNBOOK.md`), with edits 1 to 4, on branch `M5-cpubudget` (section 8, step 4).

---

## 8. The order, and what each edit affects

**Order.**
1. The person reads this note and answers P1 to P5. "As proposed" is an answer.
2. `ops/finish plan-change-3`, which puts this note on `main`.
3. Reviewer step 0 of M5-cpubudget, then its builder steps, then its reviewer step.
   - Round 1 of step 0 is done (`0a7d9355`). The architect's revision 2 is done (decision "M5-cpubudget, redesign").
   - Round 2 is done (`640e332b`). The architect's revision 3 is done (decision "M5-cpubudget, revision 3").
   - Round 3 attacks revision 3 and is the last (PLAN §11.8). If it rejects the design, the change is rejected and today's rule stays.
   - The builder's steps start when step 0 approves the design.
4. The person's edits of sections 4 and 5 on its branch.
5. `ops/finish M5-cpubudget`.
6. An architect step:
   - decision "M5-cpubudget" in `docs/decisions.md`;
   - the task's line in `plan/M5-tasks.md` and in `STATUS.md`'s task list;
   - `plan/M5-tasks.md`, "Every task": the gate bullet in edit 4's words;
   - `plan/M5.md`, rule 4 (c): "a gate that the wall-clock limit ends, or a set read over its cap, while a long run shares the
     host, is read as decision 'M3-S4' item 5 says".

**A follow-up, outside this task: M5-capfactor.**
- Round 1's F2 holds for the review sets' caps too. A set's factor is the lowest reading that overlaps its run, and every such reading
  runs beside the gate's own pool.
- B8 keeps the sets' rule (decision "M3-plan", item 5), so revision 2 does not change it.
- One by-form fix is the tier's: a set's factor is also at most R_0's.
- M5-S2 decides whether M5 plans it. It is not in `STATUS.md`'s task list until then, as M5-cpubudget's own line waits for step 6.
- F4's fix covers the sets already, since they share the probe (B7). So do revision 3's fixes of F7 and F8: the sets' factors are
  computed by the same code, from the same probe, so in the merge gate a set's factor no longer reads the four cores.

Until step 5, the rules of `CLAUDE.md` stand as written. Decision "M2-over-budget" keeps items 1 and 3, and its item 2 reads with
edit 4's meaning from step 5 on.

**What each edit affects.**

| Edit | Milestones | Tasks |
|---|---|---|
| 1, `PLAN.md` §10.3 item 8 | M5 from M5-cpubudget's merge; C1, M6 to M9, C2: every t0 and gate | M5-cpubudget implements it. Every M5 task's verification scope (`plan/M5-tasks.md`, "Every task"). M5-t0warm's merge gate, if it comes after. M5-T10, the reducer: its gates now run whole, so its ranking reads every step. Its rule (a merge gate over 450 s at load 8 or less) reads wall time and stays. M5-S2 and M5-S3 read gates with C, f and S. C2's gate under its budget. The deep tier and C1's runs: no change (B9). |
| 2, `PLAN.md` §15 | — | none |
| 3, "Never" | all | every role; M5-cpubudget's reviewer checks `scripts/gate.sh` against it |
| 4, "Always" | all, from M5-cpubudget's merge | every session's t0 and gate; triage's run records (C, f, S; no "steps it cancelled"); the operator's merge gates (`ops/merge` is unchanged: it stops on a non-zero exit, as now) |
| 5, role prompts and `RUNBOOK.md` | all | the builder's budgets line; the operator's limit on `ops/gate`; the RUNBOOK row for a gate over its budget |
| B9, the deep tier | C1, and the focused runs after it (§10.4) | none: no budget, no limit, the in-step timeouts as they are; M5-T6a and C1 keep decision "M4-S3", item 9's resources and the merge gate's priority |

---

## Appendix A. Sections 2 and 3, revision 1 (kept for the record)

This is the text that reviewer step 0, round 1 attacked (`docs/reviews/M5-cpubudget.md`, `0a7d9355`), as it stood on `main` at `bc4192d7`. Revision 2 (sections 2 and 3 above) supersedes it. Its headings are one level down; nothing else is changed.

### A.2. The rule in closed form (the design of M5-cpubudget), revision 1

Decision "M4-S3", item 6 (`plan/M5-tasks.md`, "The rules of M4-S3", rule 1) asks for this. The rule decides when a tier fails, so
it is a check task: (a) a closed form, (b) what it refuses, measured on the record (section 3), and (c) a reviewer's step 0 that
attacks this text before any code. B and L are the budget and the limit; C, f, Q and S are defined below.

**B1. What is counted.**
- At the tier's start and at its end, `scripts/gate.sh` reads `usage_usec` from `/sys/fs/cgroup/cpu.stat`. That is the CPU of
  every process of the container: the steps, the daemons they start (Gradle's), the probe, and anything else running there.
- The tier's CPU is C = end − start − P. P is the CPU of the probe readings that completed during the tier: the third column of the
  tier's probe log, measured with `times`.
- A reading cut off at the end is not subtracted, so the tier pays for it. Anything else in the container is charged to the tier
  too. Both err towards over budget.
- A step's own `cpu` column stays as it is: a reading, not the judgement. It still leaves out a daemon.

**B2. The factor.**
- f is the lowest factor among the readings in the tier's probe log: the sampler's readings and any reading taken after a timed
  set. A factor is the reading's CPU over the probe's quiet CPU, never below 1, exactly as for a set (`probe_factor_milli`).
- With no reading, f = 1. That is the case in t0, which runs no review set, and in a gate whose sets were all memoized.
- When C exceeds S at f = 1 and there is no reading, the tier takes one reading right after its end and uses its factor. A timed
  set does the same today (`BG_PROBE_AFTER`).
- A probe that fails, or a quiet CPU recorded for other files, fails the tier with the row `probe`, as now.

**B3. The share.**
- S = B × Q, where B is 60 s for t0 and 600 s for the gate, constants as now.
- Q is the number of cores the container can use: the smaller of `cpu.max`'s quota over its period, when the quota is a number, and
  the number of CPUs the process may run on (`nproc`, which honours a cpuset). It is read once, at the tier's start.
- An agent's container gets S = 120 CPU s for t0 and 1,200 for the gate. A four-core merge gate gets 2,400 (point P1, section 7).

**B4. The limit.**
- L = 3 × B: 180 s for t0, 1,800 s for the gate. It is a constant.
- A step gets the time left of L as its `timeout`, exactly as it now gets the time left of B (`step`, `bg_begin`).
- A step that L ends gets the row `OVER LIMIT`. Every step still running then is ended the same way.
- B ends no step. A step is not ended for its CPU either: a tier over its share runs to its end, bounded by L, so that every step's
  verdict is in the table. "Stop at the first failure" stays as it is.

**B5. The verdict** (the `total` line), the first that applies:
- **FAILED**, as today, when a step failed, a set is `OVER CAP` or the probe failed;
- **FAILED, wall-clock limit**, when L ended a step, whatever C is;
- **FAILED, over budget**, when none of the above holds and C / f > S. This alone is "fails only over its budget";
- **ok** otherwise.

The line prints the wall time and L, C, f, C / f and S. It also notes "wall over the budget" when the wall time exceeds B, so that a
reader sees the case of section 3, (ii).

**B6. The fallback.**
- When `usage_usec` cannot be read at the start, or Q cannot be computed, the tier runs under today's rule: steps are ended at B,
  and the tier is over budget when its wall time exceeds B.
- When the reading at the end fails, the tier is judged by its wall time against B.
- Without the reading, a tier passes only as it does today: within B of wall time.

**B7. Nothing from the environment.**
- B, L, the factor 3, the paths `/sys/fs/cgroup/cpu.stat` and `cpu.max`, the probe's files and its quiet CPU are constants or
  committed files. No variable changes them.
- `GATE_CPU_STAT` stays only for the throttle column (M4-T12).
- The self-test replaces functions in a subshell, as its probe checks do now. `--budgets` and its self-test check show the limits too.

**B8. Unchanged.**
- Each set's cap and its own factor, and `TIMED_REVIEW_SETS`.
- Every timeout inside a step: the differential's and conformance's per-run timeouts (D13, read by `same-behavior.md`) and the
  generator step's unit timeouts. They decide outcomes; they are not budgets.
- The memo, and which tiers publish the Gradle seed (a passing one).
- The deep tier: no budget and no limit (B9).

**B9. The deep tier.**
- `run_tier deep 0` keeps no budget and no limit (PLAN §10.1: "Hours, unattended"), and so does the gate it runs first
  (`GATE_FRESH=1 tier_gate`). Its table may print C and f as readings, with no verdict on them.
- A hang there is caught as today: by the timeouts inside its steps and by triage reading its log.
- Decision "M4-S3", item 9 still keeps a long run off the host while a merge gate runs. That item's (c) loses "cut at its budget"
  (section 8).

**What the form refuses, where a list would take.**
- No exemption by host load. The 1-minute load counts the gate's own processes: a gate alone puts it at 8 to 10 (decision
  "M4-S2, continuation").
- No exemption by step. The Gradle step is in C through the cgroup.
- No discount by CPU pressure (PSI). The pressure counts the tier's own waiting too: the pool runs up to four jobs on a quota of two.
- A tier over its share is over budget on any host. A tier with no CPU reading is judged by wall time.

---

### A.3. What the rule does, on the record, revision 1

**It never fails a run that today's rule passes.** C / f ≤ C, and the container cannot use more than Q cores, so C ≤ Q × wall.
Then C / f > Q × B implies wall > B, on any host.

**It passes two kinds of runs that today's rule fails:**
- (i) runs that the host slowed, by giving the container fewer than Q cores. This is the purpose.
- (ii) runs that leave part of their Q cores idle: a serial phase, a wait for Gradle's lock, a sleep. This holds on a quiet host too.
  - Such a run passes while its CPU stays under S, up to L.
  - t0's last quiet run used 1.44 of its 2 cores: M5-T9, 45.3 s at load 1.13, about 65 CPU s in its rows (`docs/runs/M5.md`). A
    quiet t0 of that shape passes up to about 83 s.
  - No gate on record ran on a quiet host with its container's CPU read, so the gate's share of idle cores is not known.

**"Exact on a quiet host", read against this.**
- On a quiet host f is 1, so the CPU is judged as measured: no discount and no margin.
- The budgets and S are not raised, and C counts every process, so no work escapes the count.
- (ii) is the one way the rule is less exact than the wall clock on a quiet host. Every table keeps the wall seconds and B5's note,
  and checkpoints still read the merge gates' wall time against decision "M3-plan", item 4. Point P2 is the person's.

**The over-budget-only runs of section 1, read under the rule.** The record has neither the container's CPU nor its quota for them,
so the verdicts below are bounds and estimates. The first gate under the rule prints both readings.

| Runs | Where the budget cut | Under the rule |
|---|---|---|
| t0, 11 tables (M4: 2853, 2867, 2881, 2924, 3503, 3508, 3939, 4489, 4812; M5: 43, 148) | the Gradle step, after a merge of `main` or a change that reruns a module's tests (its `cpu` 0.0: the work is in the daemon) | **Mostly over budget again, as it should be.** The cgroup counts the daemon. A cold Gradle test run is about 155 to 230 CPU s (`docs/notes/budget4.md`), over t0's 120; alone the step took 87.9 to 180.9 s. That work is real. The fixes stay M5-t0warm and rule 5's "build first". |
| t0, 4 tables (M4: 2648, 4428, 4604, 5040), one run in M4-genmem's prose and M5-T9's two | the affected smoke differential, Gradle warm | **Pass**, unless the smoke's remainder exceeds what is left of 120. M4-T5a's same T0 later passed in 29.6 s with 33.7 CPU s in its rows. |
| t0 on branch `M5-t0warm`, 5 runs, one at load 0.97 | the smoke over all 11,414 methods (the change was to `build-logic/`) | **Over budget again.** The smoke alone was 318.1 CPU s (`docs/runs/M5.md` on that branch). M5-diffmemo's memo, not this rule, made it pass. |
| gates, 12 tables (M4: 2513, 2626, 2814, 3037, 3458, 3639, 4086, 4162, 4211, 4536, 4691, 4926) and 3 more in prose | review sets, the determinism check, the differential, the packages | **Likely pass.** The rows' CPU at the cut was 330 to 824 CPU s, leaving 376 to 870 of a two-core share of 1,200 for the Gradle daemon and the cut steps' remainder. |
| gates in M5 (113, 314, 421) | review sets, determinism, the differential | **Likely pass.** The rows held 544, 426 and 1,282 CPU s. M5-diffmemo round 2's `time` gave 1,541.8 CPU s in 603.8 s, 2.55 cores, so its container had a quota over two and a share of at least 600 × its quota. |
| the 5 M4 gates with a set over its cap (3199, 3393, 3740, 3792, 3909) | — | **Still failed:** `OVER CAP` is a failed step (B5). |

**What the rule does not fix.**
- **CPU inflated under heavy throttling.** In M4-T6 round 2 (`docs/runs/M4.md`, line 3168) and round 5 (line 3725), sets read 69.8
  to 95.1 CPU s, with 2,000 or more throttled periods. That is two to three times what they read in other gates: `M2-T1a` read 95.1
  there and 31.4 in M5-T9's gate. The probe read 1.00 throughout. In M5-T9's gate it read 1.00 to 1.06 at host loads of 7.5 to 18.
  - So the factor seldom discounts anything, and a tier's CPU can still grow with the host.
  - Such a tier fails on its CPU. That is the strict direction: it never hides a regression, but some failures caused by the host
    remain.
- **Cold work.** A cold Gradle build, a first `lake build` of a changed runtime, or a fresh worktree with an empty memo is work, and
  stays over budget where it exceeds the share.
- **Time.** An over-budget gate now runs to its end instead of stopping at 600 s, up to 30 minutes. That costs the session the wait
  and the host the load, and buys a verdict for every step.

### A.4. The texts of sections 4 and 5 that revision 2 changed, as revision 1 had them

**Edit 1, new text:**

```markdown
8. **Enforced budgets, judged by the work and not by the host's load.** A tier (t0, the gate) is over its budget only when its CPU seconds, divided by the probe's load factor read while it ran, exceed its share: the budget's seconds times the cores its container may use (its CPU quota). The CPU is the whole container's, daemons included and the probe's own excepted. The factor is the lowest reading of the gate's probe during the tier over the probe's quiet CPU, never below 1, as for a review set's cap (M3-T13c), so on a quiet host nothing is discounted. The budget ends no step: a step runs to its end, or to a wall-clock limit of three times the budget, which catches one that has stopped making progress, and a run that the limit ends has failed and is not over budget only. Where the container's CPU cannot be read, the budget is wall-clock time, as before. The budgets, the share's rule and the limit are constants of `scripts/gate.sh`. Over budget means less work (trimming, memoizing, moving checks to T2), never raising a budget, its share or its limit.
```

**Edit 2, new text:**

```markdown
| Verification cost creeps up until T1 is slow | Enforced budgets, judged by CPU over the probe's load factor, so that the work fails a tier and the host's load does not (§10.3 item 8), with a wall-clock limit of three times the budget for a step that hangs; every table keeps the wall seconds, and the checkpoints read the merge gates' wall time (decision "M3-plan", item 4); memoization; golden-driven selection; second-run speed is part of M1 acceptance |
```

**Edit 4, new text, the sentences that changed:**

```markdown
The budget ends no step; a step ends early only at the wall-clock limit, three times the budget. A gate that fails only over its budget (every step finished and ok, no set over its cap, no step ended by the limit) counts
```

**Edit 4, reason:** "no step was ended by the wall-clock limit".

**Section 5, `agents/operator.md`, new text:** `` and give `ops/gate` a time limit of thirty-five minutes; the gate ends its own steps at thirty, three times its budget (PLAN §10.3 item 8). ``

---

## Appendix B. Sections 2 and 3, revision 2 (kept for the record)

This is the text that reviewer step 0, round 2 attacked (`docs/reviews/M5-cpubudget.md`, `640e332b`), as it stood at `ce5f627e`. Revision 3
(sections 2 and 3 above) supersedes it. Its headings are one level down; nothing else is changed.

### B.2. The rule in closed form (the design of M5-cpubudget), revision 2

**Revision 2** (architect, 2026-10-09). Reviewer step 0, round 1 (`docs/reviews/M5-cpubudget.md`, `0a7d9355`) attacked revision 1
and found F1 to F6, with notes N1 to N4. F3 showed that revision 1's B2 listed the occasions of a reading (rule 1 (d)). Revision 2
answers each finding with a rule of the form, and the table after B9 measures each rule on the record. Revision 1 is kept as
appendix A. The person's answers to P1 to P5 (section 7) stand: revision 2 changes where and how C, Q, f and L are read, not what
they are.

Decision "M4-S3", item 6 (`plan/M5-tasks.md`, "The rules of M4-S3", rule 1) asks for this. The rule decides when a tier fails, so
it is a check task: (a) a closed form, (b) what it refuses, measured on the record (section 3 and the table below), and (c) a
reviewer's step 0 that attacks this text before any code. B and L are the budget and the limit; T_0, W, C, P, R_0, R_end, f, Q, S
and G are defined below.

**The property** (round 1's, taken as the design's).
- A tier passes on time only when its work fits S = B × Q.
- Its work is C: the container's CPU from the tier's first line to its verdict.
- C is discounted only by a factor f that no load inside the container can raise, and f is 1 when the host is quiet at the tier's
  start or at its end.
- Q is the number of cores that the container's own cgroup gives it.
- Nothing in the environment reaches B, L, Q, S, f or the paths.
- A tier without both CPU readings passes only within B of wall time.
- Everything the tier runs, every reading included, ends by T_0 + L, and the verdict comes by T_0 + L + G.

**B0. The tier's span** (new: F5, F6).
- **T_0** is the first line of `scripts/gate.sh` that runs for a tier t0 or gate. It comes before anything else of the tier: the
  prelude (`achates_gradle_env`, which copies the Gradle seed), the sourced files and `run_tier`.
- **At T_0**, in this order, the tier:
  1. reads the clock;
  2. reads `usage_usec` (B1);
  3. reads Q (B3);
  4. takes the reading R_0 (B2).
- **At the end**, in this order:
  1. the tier's last step has ended, and so has every process the tier started (today's `bg_cleanup`), but the daemons that outlive
     a tier by design (Gradle's). Those count as the rest of the container (B2);
  2. the seed is published (B8);
  3. the reading R_end is taken when B2 needs it;
  4. the tier reads `usage_usec`, then the clock;
  5. the verdict (B5) is printed as the total line.
- **W**, the tier's wall time, is the clock at the verdict minus the clock at T_0. The total line, B5's note, the limit (B4) and the
  fallback (B6) all use W.

**B1. What is counted** (F6).
- C = usage_end − usage_start − P.
- The two readings are the `usage_usec` line of `cpu.stat` in the cgroup of the gate's own process (B3 names it), read at T_0 and at
  the end (B0).
- That counts the CPU of every process of the container: the prelude, the steps, the daemons they start or find running, the seed's
  publication, the probe, and anything else running there.
- P is the probe's CPU (bash `times`) summed over the readings that completed between the two `usage_usec` readings: R_0, the
  sampler's readings, any reading after a timed set, and R_end.
  - A reading that L or a kill cut off is not subtracted, so the tier pays for it.
  - On the record, `times` reads 6 to 26 ms below `usage_usec` over the same reading and never above it, so P does not
    over-subtract (round 1, "What did not break it").
- A step's own `cpu` column stays as it is: a reading, not the judgement.

**B2. The factor** (F2, F3, N4).
- **A reading's factor** is its CPU over the probe's quiet CPU, never below 1, exactly as for a set (`probe_factor_milli`).
- **The boundary readings.** R_0 and R_end are taken while no step of the tier runs:
  - R_0 at T_0, before the tier has started anything;
  - R_end after every process of the tier has ended (B0).

  A daemon that outlives a tier (Gradle's, from this tier or an earlier one) and anything else in the container are the rest.
- **The rest of the container during a boundary reading.**
  - The tier reads `usage_usec` at the start and at the end of the reading. The rest is the difference minus the probe's own CPU.
  - When the rest exceeds a twentieth of the reading's wall time (REST_MAX_MILLI = 50, in thousandths of one core), the reading
    counts with factor 1.
- **f is the lowest factor of all the tier's readings.** Those are R_0, R_end when it is taken, the sampler's (unchanged: it runs
  while a set with a cap runs) and the readings after timed sets.
- **When R_end is taken.**
  - R_end is taken when C, read once the steps and the publication are over, exceeds S.
  - Otherwise no factor can change the verdict, since C ≤ S implies C / f ≤ S for every f ≥ 1, and R_end is not taken.
- **What follows from the form:**
  - **f ≤ R_0's factor, and f ≤ R_end's when it is taken.** Neither boundary reading runs beside a step of the tier, and either
    counts 1 when anything else of the container, a daemon included, ran beside it.
    - So no load inside the container can raise f above what the host gave at the tier's start and at its end.
    - On a host that is quiet at either end, f = 1.
    - This covers the tier's own pool (F2), another tier in the same container (N4) and a session's other command (F3's t0).
  - **Whenever f can change the verdict, every instant of the tier lies between two readings**: R_0 before it, and a later reading
    or R_end after it, since R_end is then taken. f is at most the lower factor of the two.
    - That is the form round 1 named: "the gaps take the lower of their neighbours' factors".
    - Here one factor, the lowest, divides all of C, so revision 2 discounts no part of C more than that piecewise form would.
    - No reading is taken because of what a step is. No CPU lies before R_0 or after R_end, so no factor reaches CPU that its
      readings do not bracket (F3).
  - **Any reading beyond R_0 and R_end can only lower f.** So the sampler's schedule and the readings after timed sets are not part
    of the soundness argument.
- **A probe that fails,** or a quiet CPU recorded for other files, fails the tier with the row `probe`, as now. t0 now runs the probe
  (R_0), so this holds for t0 too. The probe needs `javac`, `java` and `lean`, as t0's own steps do.

**B3. The share** (F1, N1, N2, N3).
- **The cgroup** is that of the gate's own process: `/sys/fs/cgroup` joined with the path on the `0::` line of `/proc/self/cgroup`.
  In the containers on record that path is `/`: a private cgroup namespace.
- **Q** is the smaller of:
  - the number of CPUs in that cgroup's `cpuset.cpus.effective`. When the cgroup has no cpuset controller, the CPUs of
    `/sys/devices/system/cpu/online`, any of which the container's processes may then run on;
  - for that cgroup and each of its ancestors under `/sys/fs/cgroup` whose `cpu.max` quota is a number, the quota over the period.
- Q is read once, at T_0, with bash's own redirections and arithmetic. No command runs for it, so no variable, PATH entry, CPU mask
  of the caller or exported command reaches it. `cpuset.cpus.effective` belongs to the cgroup, not to the process, so
  `taskset` does not change it (F1).
- **S = B × Q**, in integer microseconds, rounded down: B × 10^6 × quota / period, or B × 10^6 × the CPUs. A quota of
  `150000 100000` gives 1.5 cores exactly (N3).
- **What B3 assumes** (N1):
  - the container's CPU limit is on the cgroup it sees, or on an ancestor it sees;
  - a quota on a cgroup above its namespace is invisible to it, for example a `--cgroup-parent` slice with a limit;
  - `ops/` adds no such parent, and the `--cpus` of `ACHATES_DOCKER_ARGS` sets the container's own `cpu.max`: `200000 100000` at the
    agent container's namespace root (round 1);
  - the table prints Q and the file each bound came from, so a reader sees which held.
- **`cpu.max.burst`** is read, and printed when it is not 0 (N2).
  - With a burst the container can exceed its quota for a while, so section 3's C ≤ Q × W holds only up to the burst.
  - That can make the rule stricter than the wall clock, never looser.

**B4. The limit** (F5).
- L = 3 × B: 180 s for t0 and 1,800 s for the gate, counted from T_0. It is a constant.
- **L bounds the tier's span, not only its steps.** Everything the tier runs after T_0 ends by T_0 + L:
  - the prelude;
  - each step;
  - each reading (R_0, the sampler's, after a timed set, R_end);
  - the seed's publication;
  - the tier's own waits.
- **The total line and a non-zero exit come by T_0 + L + G**, with G = 15 s, whatever runs or hangs.
- **The mechanism is the builder's; the self-test checks the property.** One way:
  - the tier runs under one `timeout` set to the time left of L, which sends TERM and, 10 s later, KILL;
  - on TERM the tier ends its processes, writes `OVER LIMIT` for each step and reading still running, and prints its table and total
    line;
  - when the tier cannot print in time, the process that ended it prints the total line.
- A step still gets the time left of L as its own `timeout`, as it now gets the time left of B.
- **B ends nothing.** A step is not ended for its CPU either. A tier over its share runs to its end, bounded by L, so that every
  step's verdict is in the table. "Stop at the first failure" stays as it is.

**B5. The verdict** (the `total` line), the first that applies:
- **FAILED**, as today, when a step failed, a set is `OVER CAP` or the probe failed;
- **FAILED, wall-clock limit**, when W > L, or when L ended anything of the tier (a step, a reading, the publication, the tier
  itself), whatever C is;
- **FAILED, over budget**, when C / f > S. This alone is "fails only over its budget";
- **ok** otherwise.

The line prints W and L, C, f, C / f, Q and S. It notes "wall over the budget" when W exceeds B, so that a reader sees the case of
section 3, (ii).

**B6. The fallback.**
- When `usage_usec` cannot be read at T_0, or Q cannot be computed, the tier runs under today's rule, with W: each step gets the time
  left of B from T_0 as its `timeout`, and the tier is over budget when W exceeds B.
- When the reading at the end fails, the tier is judged by W against B.
- So a tier without both CPU readings passes only within B of wall time, counted from T_0. Today's clock starts at `run_tier`, later
  than T_0, so the fallback is stricter than today, never looser.

**B7. Nothing from the environment** (F1, F4).
- **Constants of `scripts/gate.sh`:** B, L, the factor 3, G, REST_MAX_MILLI, PROBE_PERIOD_S, the paths `/proc/self/cgroup`,
  `/sys/fs/cgroup` and `/sys/devices/system/cpu/online`, and the file names under `/sys/fs/cgroup`.
- **Committed files:** the probe's files, and its quiet CPU in `scripts/gate-costs.tsv` with the probe's hash.
- **The probe's environment is part of the probe** (F4).
  - `scripts/gate-probe.sh` runs its commands under `/usr/bin/env -i`, with constants that it holds itself:
    - a PATH of the image's directories of `javac`, `java` and `lean`, then `/usr/bin:/bin`;
    - the toolchain homes that `lean` needs.
  - No variable of the caller reaches it: not `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`, `CLASSPATH` or `LD_*`, nor any
    other.
  - The constants are in `gate-probe.sh`, so the hash on the quiet CPU's line covers them: changing them needs a new quiet CPU.
  - The sets' caps use the same probe, so F4 closes for them too.
- **The quiet CPU is an upper bound** of the probe's CPU on a quiet host (F2).
  - A new line is the highest of 15 runs, not their median. It is measured under the probe's own environment, and the host's load is
    recorded with it. Step 3 changes `docs/notes/probe.md`'s method to say so.
  - The line on record, 1,966 ms, is above each of the 11 readings at host load 3 or less (1,696 to 1,900 ms). So a reading taken
    alone on a quiet host has factor 1.
  - A median, which half of such readings exceed, would give a quiet R_0 a factor above 1.
  - The highest of 15 runs taken on a busy host is higher still, so it errs to the strict side.
- **C and Q** are read by bash's own redirections from the files above. No command's output and no variable is read for them.
- **Variables still read:** `GATE_CPU_STAT` reaches the throttle column only, and `FAKE_PROBE_MS` only the self-test's stand-in
  function.
- **The pool's width** (`gate_jobs`, which runs `nproc`) is not part of the judgement. A wider pool adds contention, and C counts it.
- **Out of scope:** a caller that puts bash functions named like builtins (`read`, `[`) into the environment controls every line of
  `gate.sh`, its steps included. That changes the program; it is not a reading of the environment. The merge gate runs with the
  operator's environment in a fresh container.

**B8. Unchanged, but for one point.**
- **Unchanged:**
  - each set's cap and its own factor (the lowest reading that overlaps its run);
  - `TIMED_REVIEW_SETS`, and the sampler's schedule;
  - every timeout inside a step: the differential's and conformance's per-run timeouts (D13, read by `same-behavior.md`), and the
    generator step's unit timeouts. They decide outcomes; they are not budgets;
  - the memo.
- **Changed: when the Gradle seed is published** (F6).
  - The seed is published when no step failed, no set is over its cap, the probe did not fail and L ended nothing. This comes before
    R_end and the budget verdict, inside C and W.
  - Revision 1 kept "a passing tier". Passing needs the verdict, the verdict needs C, and so C could not include the publication.
  - A tier over its share has run every step to its end, since B ends nothing, so its outputs are complete. Complete outputs are what
    the seed's rule protects (M3-T13d: a build that was ended stored an incomplete output).

**B9. The deep tier.** As in revision 1: no budget, no limit and no R_0 (PLAN §10.1: "Hours, unattended"). The same holds for the
gate it runs first (`GATE_FRESH=1 tier_gate`).
- Its table may print C, from T_0, as a reading with no verdict on it.
- A hang there is caught as today: by the timeouts inside its steps and by triage reading its log.
- Decision "M4-S3", item 9 still keeps a long run off the host while a merge gate runs. That item's (c) loses "cut at its budget"
  (section 8).

**What the form refuses, where a list would take.**
- No exemption by host load. The 1-minute load counts the gate's own processes: a gate alone puts it at 8 to 10 (decision
  "M4-S2, continuation").
- No exemption by step. The Gradle step is in C through the cgroup.
- No discount by CPU pressure (PSI). The pressure counts the tier's own waiting too.
- No load inside the container raises f: not the tier's own, not another tier's, not a session's command.
- No CPU of the container between T_0 and the verdict escapes C, except the probe's own.
- No part of the tier runs past T_0 + L: not a step, not a reading, not the publication.
- No command's output and no variable reaches Q, S, C or f.
- A tier over its share is over budget on any host. A tier without both CPU readings is judged by wall time.

#### Round 1's findings and notes under revision 2

"`rule.py` n" is line `rule n` of `tests/fixtures/review/M5-cpubudget/expected/step0.txt`, as in round 1. The verdicts in the last
column are revision 2's, worked by hand on the same scenarios.

| Finding | Revision 2's rule | On the record (round 1's readings) | Round 1's scenario under revision 2 |
|---|---|---|---|
| **F1.** Q from `nproc` | B3: Q from the cgroup's own `cpu.max` and `cpuset.cpus.effective` (and visible ancestors' `cpu.max`), read with bash redirections at T_0 | `cpu.max` `200000 100000`, `cpuset.cpus.effective` `0-3`, `/proc/self/cgroup` `0::/`: Q = 2. `OMP_NUM_THREADS=64`, an exported `nproc`, an `nproc` first on PATH and `taskset -c 0` are not read | `rule.py` 4: quota `max` and `0-3` give Q = 4, S = 2,400; C 3,000 is **FAILED, over budget**. `rule.py` 5: under `taskset -c 0`, Q = 2 and S = 1,200; C 1,083 in 570 s is **ok**, as today |
| **F2.** The probe reads the container's own load | B2: f ≤ the factors of R_0 and R_end, taken while no process of the tier runs, each counting 1 when the rest of the container used over 5 % of a core; B7: the quiet CPU is an upper bound | 36 readings alone at host loads 2.6 to 19: factors 1.000 to 1.056, 32 of them 1.000. 11 at load 3 or less: 1,696 to 1,900 ms, factor 1.000 against 1,966. The idle container's rest: 16 to 32 ms in a 3 s window (0.5 to 1.1 % of a core). Beside four JVMs the rest is about two cores | `rule.py` 1: R_0 on the quiet host has factor 1.000, so f = 1; C 1,250 is **FAILED, over budget**. With a quiet CPU measured again as B7 says (the highest of 15 quiet runs), a quiet R_0 has factor 1 unless it exceeds all 15, and C 1,300 is **FAILED, over budget** |
| **F3.** Occasions, and one factor over all of C | B0 and B2: R_0 and R_end bracket the tier; f is the lowest reading, so each stretch is divided by at most the lower factor of the readings around it | M5-diffmemo round 2's gate (`docs/runs/M5.md`): the first sampler reading came at 177.9 s of 603.7 s. Under revision 2, R_0 at 0 s brackets those 178 s | `rule.py` 2: R_0 at the quiet start has factor 1.000, so f = 1; C 1,500 is **FAILED, over budget**. `rule.py` 3: R_0 before the t0 is clean, factor 1.000; R_end, taken since C 150 exceeds S 120, runs beside four JVMs of the container and counts 1; C 150 is **FAILED, over budget**. Had the JVMs run at R_0 as well, R_0 would count 1 too: the same verdict |
| **F4.** JVM option variables reach f | B7: the probe runs under `env -i` with constants held in `gate-probe.sh` | `JAVA_TOOL_OPTIONS=-Xint`: 2,406 to 2,524 ms (1.223 to 1.283). `JDK_JAVA_OPTIONS=-Xint`: 2,183 to 2,358 (1.110 to 1.199). None: 1,755 to 1,900 (1.000) | The probe reads as with no variable set. The tier's own CPU under such a variable stays in C, undiscounted (the strict side) |
| **F5.** L bounds steps only | B4: L bounds the span from T_0, and the total line comes by T_0 + L + G. B5: "wall-clock limit" when W > L or L ended anything | `probes.sh hang`: a tier with a budget of 5 s was still running after 20 s, with no total line | `rule.py` 7: W 200 > L 180 gives **FAILED, wall-clock limit**. The hang probe's tier, with L = 15 s, ends by 30 s with a total line |
| **F6.** The readings are not placed | B0: T_0 is the first line, before the prelude; the end comes after the publication. B8: the publication is inside C | Sourcing `gate.sh` in a fresh worktree copied the seed (3,052 entries; `.gradle-user` 626 MB) for more than 47 s of wall, before any `T_START` | The copy is in C and in W |
| **N1.** A quota above the namespace | B3: stated as the assumption, with Q's sources printed | `cpu.max` sits on the container's own cgroup | — |
| **N2.** `cpu.max.burst` | B3: printed when not 0; the lemma holds up to it, on the strict side | 0 here | — |
| **N3.** A fractional quota | B3: S in integer microseconds, rounded down | — | `150000 100000` gives S = 900 s for the gate |
| **N4.** Two tiers in one container | B1: each is charged the other's CPU (strict). B2: a boundary reading beside the other counts 1 | — | f = 1 for both |

**What revision 2 costs.**
- R_0 runs on every t0 and every gate: one probe run, about 2 CPU s, which P leaves out of C.
- Its wall time is about 2.5 s on a quiet host. The fastest readings in M5-diffmemo round 2's gate took 2.4 to 2.7 s; the slowest,
  beside the pool on a busy host, took 8.7 s.
- So each commit's hook waits about 2.5 s longer.
- R_end runs only when C exceeds S.
- The readings of the `usage_usec` file are reads of a file.

---

### B.3. What the rule does, on the record, revision 2

Revision 1's text of this section is in appendix A. Revision 2 changes three things in it: the lemma's clock, the reading of "exact
on a quiet host", and what the rule does not fix.

**It never fails a run that the wall clock from T_0 passes.**
- C / f ≤ C. The container cannot use more than Q cores, so C ≤ Q × W, up to a burst (B3).
- So C / f > Q × B implies W > B, on any host.
- W counts from T_0, the first line of `gate.sh`, and today's clock from `run_tier`. A run whose prelude is long can fail under the
  rule and pass today: a fresh worktree's first tier, whose prelude copies the seed. That prelude is work that today's rule does not
  see (F6).

**It passes two kinds of runs that today's rule fails:**
- (i) runs that the host slowed, by giving the container fewer than Q cores. This is the purpose.
- (ii) runs that leave part of their Q cores idle: a serial phase, a wait for Gradle's lock, a sleep. This holds on a quiet host too.
  - Such a run passes while its CPU stays under S, up to L.
  - t0's last quiet run used 1.44 of its 2 cores: M5-T9, 45.3 s at load 1.13, about 65 CPU s in its rows (`docs/runs/M5.md`). A
    quiet t0 of that shape passes up to about 83 s.
  - No gate on record ran on a quiet host with its container's CPU read, so the gate's share of idle cores is not known.

**"Exact on a quiet host", read against this.**
- **f is 1 on a host that is quiet at the tier's start or at its end.** f ≤ R_0's factor and f ≤ R_end's (B2), and a reading taken
  alone on a quiet host has factor 1 against a quiet CPU that bounds such readings (B7). So the CPU is judged as measured: no
  discount and no margin.
- **The tier's own load cannot change that.** The boundary readings run beside no step of the tier, and count 1 beside anything
  else of the container.
- The budgets and S are not raised, and C counts every process from T_0, so no work escapes the count.
- (ii) is the one way the rule is less exact than the wall clock on a quiet host. It is what P2's answer accepted for now.
  - Every table keeps W and B5's note.
  - Checkpoints still read the merge gates' wall time against decision "M3-plan", item 4.

**The over-budget-only runs of section 1, read under the rule.** The record has neither the container's CPU nor its quota for them,
so the verdicts below are bounds and estimates. The first gate under the rule prints both readings.
- Revision 2 does not change the table's verdicts.
- Its f is at most R_0's, which no run on record took. Round 1's readings taken alone (factors 1.000 to 1.056 at host loads up to
  19) put R_0 near 1, and every verdict below already holds at f = 1.
- Its C adds the prelude, which in a checkout that has run a tier before copies only the entries it lacks.

| Runs | Where the budget cut | Under the rule |
|---|---|---|
| t0, 11 tables (M4: 2853, 2867, 2881, 2924, 3503, 3508, 3939, 4489, 4812; M5: 43, 148) | the Gradle step, after a merge of `main` or a change that reruns a module's tests (its `cpu` 0.0: the work is in the daemon) | **Mostly over budget again, as it should be.** The cgroup counts the daemon. A cold Gradle test run is about 155 to 230 CPU s (`docs/notes/budget4.md`), over t0's 120; alone the step took 87.9 to 180.9 s. That work is real. The fixes stay M5-t0warm and rule 5's "build first". |
| t0, 4 tables (M4: 2648, 4428, 4604, 5040), one run in M4-genmem's prose and M5-T9's two | the affected smoke differential, Gradle warm | **Pass**, unless the smoke's remainder exceeds what is left of 120. M4-T5a's same T0 later passed in 29.6 s with 33.7 CPU s in its rows. |
| t0 on branch `M5-t0warm`, 5 runs, one at load 0.97 | the smoke over all 11,414 methods (the change was to `build-logic/`) | **Over budget again.** The smoke alone was 318.1 CPU s (`docs/runs/M5.md` on that branch). M5-diffmemo's memo, not this rule, made it pass. |
| gates, 12 tables (M4: 2513, 2626, 2814, 3037, 3458, 3639, 4086, 4162, 4211, 4536, 4691, 4926) and 3 more in prose | review sets, the determinism check, the differential, the packages | **Likely pass.** The rows' CPU at the cut was 330 to 824 CPU s, leaving 376 to 870 of a two-core share of 1,200 for the Gradle daemon and the cut steps' remainder. |
| gates in M5 (113, 314, 421) | review sets, determinism, the differential | **Likely pass.** The rows held 544, 426 and 1,282 CPU s. M5-diffmemo round 2's `time` gave 1,541.8 CPU s in 603.8 s, 2.55 cores, so its container had a quota over two and a share of at least 600 × its quota. |
| the 5 M4 gates with a set over its cap (3199, 3393, 3740, 3792, 3909) | — | **Still failed:** `OVER CAP` is a failed step (B5). |

**What the rule does not fix.**
- **CPU inflated under heavy throttling.** In M4-T6 round 2 (`docs/runs/M4.md`, line 3168) and round 5 (line 3725), sets read 69.8
  to 95.1 CPU s, with 2,000 or more throttled periods.
  - That is two to three times what they read in other gates: `M2-T1a` read 95.1 there and 31.4 in M5-T9's gate.
  - The probe read 1.00 throughout. In M5-T9's gate it read 1.00 to 1.06 at host loads of 7.5 to 18.
  - So the factor seldom discounts anything, and a tier's CPU can still grow with the host.
  - Such a tier fails on its CPU. That is the strict direction: it never hides a regression, but some failures caused by the host
    remain.
- **A host busy at both ends of a tier and quiet between them.**
  - f is then at most the lowest reading between the ends. In a gate that is a sampler reading beside the pool: 1.00 to 1.15 on
    record. t0 has no reading between, so there it is the lower of R_0's and R_end's factors.
  - The CPU of the quiet stretch is then discounted by up to that factor. This is the bound of the form "the lower of the
    neighbours' factors" (B2).
  - Readings taken alone on record never exceeded 1.056, at host loads up to 19. So the bound is about 5 % of that stretch's CPU.
- **The sets' caps read their factor beside the gate's own pool.** That is F2, for the sets, outside this task (B8). It gets the
  follow-up id **M5-capfactor** (section 8).
- **Cold work.** A cold Gradle build, a first `lake build` of a changed runtime, or a fresh worktree with an empty memo or seed is
  work. It stays over budget where it exceeds the share.
- **Time.** An over-budget gate now runs to its end instead of stopping at 600 s, up to 30 minutes. That costs the session the wait
  and the host the load, and buys a verdict for every step.

### B.4. The text of section 4 that revision 3 changed, as revision 2 had it

**Edit 1, new text:**

```markdown
8. **Enforced budgets, judged by the work and not by the host's load.** A tier (t0, the gate) is over its budget only when its CPU seconds, divided by the probe's load factor, exceed its share: the budget's seconds times the cores that its container's own cgroup gives it. The CPU is the whole container's from the tier's first line to its verdict, daemons included and the probe's own excepted. The factor is the lowest of the probe's readings during the tier over the probe's quiet CPU, never below 1, as for a review set's cap (M3-T13c). The readings include one at the tier's start and one at its end, taken while none of its processes runs, so no load inside the container raises the factor, and on a host that is quiet at either end nothing is discounted. The budget ends nothing: the tier runs to its end, or to a wall-clock limit of three times the budget from its first line, which ends whatever of it still runs and so catches a step or a reading that has stopped making progress; a tier that reaches the limit has failed and is not over budget only. Where the container's CPU cannot be read, the budget is wall-clock time from the tier's first line. The budgets, the share's rule, the limit and the probe's environment are constants of `scripts/gate.sh` and `scripts/gate-probe.sh`. Over budget means less work (trimming, memoizing, moving checks to T2), never raising a budget, its share or its limit.
```
