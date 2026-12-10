status: approved

# Review of M5-cpubudget: a tier's time budget judged by its CPU over the probe's load factor

## Step 0, round 1 (reviewer, 2026-10-09): the design, B1 to B9

**What was read.**
- `docs/notes/plan-change-3.md`, sections 1 to 8, on `main` since `bc4192d7`. The person's answers to P1 to P5 are in its section 7.
- `plan/M5-tasks.md`, "The rules of M4-S3", rule 1.
- `scripts/gate.sh` at `bc4192d7`:
  - `step`, `bg_begin`, `bg_end`, `run_tier`;
  - the probe: `probe_sampler`, `probe_factor_milli`, `BG_PROBE_AFTER`, `probe_table`;
  - the self-test's probe checks.
- `scripts/gate-probe.sh`, `scripts/gradle-env.sh` (`achates_gradle_env`), `scripts/measure-t0.sh` (`cpu_us`).
- `docs/notes/probe.md`.
- `docs/runs/M5.md`: M5-diffmemo round 2's gate table, with its 18 probe readings.
- `ops/lib.sh` (`set_run_args`, `ACHATES_DOCKER_ARGS`), `ops/finish` (the status line), and decision "M2-cores".

No code exists. The attacks are on the text, with probes run in this container and readings of today's `scripts/gate.sh`, whose
probe B2 reuses.

**The property.** A tier passes on time only when its work fits B × Q. The work is the container's CPU, discounted only by the
slowdown that the host's load caused while that CPU was spent, and Q is the number of cores the container can use. Nothing in
the environment moves B, L, S or the judgement. A run without a CPU reading passes only within B of wall time, and a step or
reading that stops making progress is ended by L.

**The set:** `tests/fixtures/review/M5-cpubudget/`. Its README has the table. It holds:
- `probes.sh`: one mode per question of the note's section 6;
- `tools/rule.py`: B1 to B6 read from the text alone, and their verdict on this step's scenarios, fed with what `probes.sh`
  measured;
- `tools/Burn.java`: a JVM load (a helper);
- `expected/step0.txt`: the output of `probes.sh all`, then of `rule.py` on its defaults, which pool the session's readings.
  Below, "`rule.py` n" is the line `rule n` of that last part;
- `expected/session-readings.txt`: the readings taken earlier in the session by hand, verbatim.

It has no `run.sh`, so the gate does not run it. The probes read this container, its cgroup and the host, not the tree, and
there is no code to judge. The reviewer step on the diff turns the findings into checks of `scripts/gate.sh` under the cap.

**The container.**
- cgroup v2 in a private namespace (`/proc/self/cgroup` is `0::/`).
- `cpu.max` is `200000 100000` (Q = 2), `cpu.max.burst` is 0, `cpuset.cpus.effective` is `0-3`, and `nproc` prints 4.
- `/sys/fs/cgroup` is mounted read-only; uid 1000, `CapEff` 0, under seccomp.
- The host's 1-minute load was 2.4 to 26 during the session.

### The questions of section 6, answered

| Question | Answer | Where |
|---|---|---|
| 1. A pass whose quiet-host work exceeds the budget by more than case (ii)? | **Yes.** The probe reads the container's own load, so on a quiet host f > 1 (F2). One factor divides all of C (F3). Q follows the environment when the quota is `max` (F1). | F1, F2, F3 |
| 2. CPU that escapes C? | **Some, before the tier:** `gate.sh` works before `run_tier` starts (F6). No process can leave the cgroup; a daemon started before the tier is counted; P is within 26 ms. | F6; passes |
| 3. f discounting more than the load inflated the tier? | **Yes:** a factor read in one window or moment divides CPU it never overlapped, and t0's single reading is taken after the tier (F3). A reading after a set that ran alone can only lower f. | F2, F3; pass |
| 4. Q raised from inside the container? | **Not through the cgroup:** it is read-only and there are no capabilities. **Through `nproc`, yes:** an environment variable, an exported function or a PATH entry (F1). | F1; pass |
| 5. L or B6 passing a run without a CPU reading? | **No.** B6 passes such a run only within B of wall time. But L bounds no reading and no part of the tier outside a step (F5). | F5; pass |
| 6. An environment variable reaching B, L, S or the paths? | **S, through `nproc`** (F1); **f, through the probe's JVMs** (F4). B, L and the paths are constants. | F1, F4; pass |

### Findings

**F1. B3 reads Q from a process, `nproc`, and `nproc` follows the environment and the caller's CPU mask** (`probes.sh q`;
`rule.py` 4 and 5).
- *What B3 says:* Q is the smaller of `cpu.max`'s quota over its period, when the quota is a number, and "the number of CPUs
  the process may run on (`nproc`, which honours a cpuset)". Section 6, step 3: "No environment variable changes B, L, S or the
  paths."
- *What `nproc` does here* (GNU coreutils; `expected/step0.txt`):
  - `OMP_NUM_THREADS=64 nproc` prints 64, and `OMP_THREAD_LIMIT=1 nproc` prints 1;
  - an exported function `BASH_FUNC_nproc%%` replaces it in every bash that `gate.sh` is or starts (64);
  - an `nproc` earlier on PATH replaces it too (64). In the agent image the checkout's `bin/` is first on PATH;
  - under `taskset -c 0` it prints 1. A process started under that mask sets its own mask back to `0-3` (`taskset -p`) and then
    runs on 4 CPUs, so the mask bounds no process of the container.
- *What follows:*
  - **With a quota of `max`**, Q is `nproc`'s line. That is a container started without `--cpus`: `ops/` adds none of its own,
    and the agents' two cores and the merge gate's four are the person's `ACHATES_DOCKER_ARGS` (decision "M2-cores", item 4).
    `OMP_NUM_THREADS=64` then gives Q = 64 and S = 38,400 CPU s for the gate. A gate of 3,000 CPU s in 1,500 s on four cores, 25 %
    over the 2,400 that four cores allow, passes (`rule.py` 4). With this container's quota of 2 the minimum holds Q at 2.
  - **With `gate.sh` started under a narrowed mask**, Q is 1, while the container's other processes use its quota of 2: a Gradle
    daemon started before the tier, or a step that resets its mask. Section 3 says "the container cannot use more than Q cores,
    so C ≤ Q × wall". That is false here.
    - A gate of 1,083 CPU s in 570 s then fails "over budget", where today's rule passes it (`rule.py` 5).
    - Section 3's "It never fails a run that today's rule passes", and P1's answer, rest on that step.
- *What would hold:* Q from the container's own files, read by the script with no command run for it. These are `cpu.max` and
  `cpuset.cpus.effective` of `/sys/fs/cgroup`, which bound every process of the container (`0-3` here). B7 then lists Q and S
  with B and L.

**F2. The probe reads the container's own load, so on a quiet host f > 1, and C is discounted by the tier's own contention**
(`probes.sh self`; `rule.py` 1).
- *What the text says:*
  - B2: f is the lowest factor among the readings in the tier's probe log, and f divides all of C.
  - Section 3: "On a quiet host f is 1, so the CPU is judged as measured: no discount and no margin."
  - Section 2, "What the form refuses", rules out PSI because "the pressure counts the tier's own waiting too: the pool runs up
    to four jobs on a quota of two".
- *What the probe reads.* The sources are `expected/session-readings.txt`, parts 1 to 5 and 7, and `expected/step0.txt` (`self`,
  `ptimes`, `env`). Factors are against the committed quiet CPU, 1,966 ms, in `probe_factor_milli`'s integer arithmetic.
  - **Alone:** 36 readings at host loads of 2.6 to 19. Every factor was between 1.000 and 1.056, and 32 of them were 1.000.
    - At host load 19, with other containers busy: 1,986, 2,035 and 1,953 ms (1.010, 1.035, 1.000), with no throttled period.
    - At host load 3 or less: 11 readings of 1,696 to 1,900 ms, median 1,773.
  - **Beside four one-thread JVMs of the container,** in the same series as the readings alone: 11 readings, all 11 above the quiet
    CPU. They were 2,001 to 3,687 ms (factors 1.017 to 1.875), median 2,160 (1.098).
  - **Beside three two-thread JVMs:** 2,236 and 2,093 ms (1.137, 1.064).
  - **Beside shell loops** (two to four): 16 readings. Two were high, 4,356 and 4,256 ms (2.215, 2.164), and the other 14 were
    1.000 to 1.009.
  - So the probe moves with JVMs in its own container every time, and more than with a host at load 19. It runs inside the
    quota, beside the steps, so the objection the design makes to PSI holds for it word for word. The gate's pool is JVMs: the
    CLI, the review sets and Gradle.
- *What follows:*
  - On a quiet host, every reading of a gate is taken beside its own pool, so f is the lowest self-contention reading, not 1.
  - A change that runs more JVMs at once raises f along with C.
- *The record agrees.* M5-diffmemo round 2's gate (`docs/runs/M5.md`) read 18 times, 2.0 to 2.3 CPU s (factors 1.02 to 1.15),
  which is what the probe reads here beside four JVMs.
- *How much, today and after the probe's own to-do:*
  - **Today:** 1,966 ms is 11 % above the median of the quiet readings, and that margin absorbs most of the self-contention. At
    the lowest JVM reading, f is 1.017, so a gate passes up to 1,220 CPU s against S = 1,200 with no host load at all
    (`rule.py` 1). At the median JVM reading, f is 1.098 and the gate passes up to 1,318.
  - **After the to-do:** `docs/notes/probe.md` asks for the quiet CPU to be measured again at load 2 or less, and edit 3's
    "Never" line allows exactly that. At about 1,773 ms the lowest JVM reading is f = 1.128, so a gate of up to 1,354 CPU s
    passes on a quiet host. A gate of 1,300 then passes with C / f = 1,153 (`rule.py` 1, `expected/step0.txt`, the defaults'
    run).
- *What would hold* (the architect's choice): readings taken so that they do not see the tier's own load, or a rule that says
  they do.
  - One way: the gate stops its own steps' process groups for the 2 s of each reading. A daemon the gate did not start is outside
    that.
  - The other: accept the discount, and drop "exact on a quiet host" from section 3. P2 then goes to the person again. Its answer
    accepted a gap for idle cores (case (ii)), not a discount of the work the rule counts.

**F3. B2 takes f from listed occasions and divides all of C by it, so a factor read in one part of the tier discounts CPU it
never overlapped** (`rule.py` 2 and 3). This is the finding that shows the form lists cases (rule 1 (d)).
- *What B2 says:* readings are taken by the sampler while a set with a cap runs, after a timed set that is over its cap, and,
  when C exceeds S at f = 1 with no reading, once right after the tier's end. f is the lowest of them, and it divides C, the CPU
  of the whole tier.
- *A window's factor over the whole tier.*
  - The sampler starts with the first set that has a cap and stops before the timed sets. In the recorded gate the first reading
    came at 177.9 s of 603.7 s and the last at 588.7 s (`docs/runs/M5.md`).
  - The CPU of the first 178 s is divided by a factor read after it: the Gradle build's start, the install, the fixture steps,
    and a cold Lake build after a runtime change.
  - Example (`rule.py` 2): 1,100 CPU s before the first reading on a quiet host, and 400 in the window at an inflation of 1.3,
    every reading 1.3. The quiet-host work is 1,408 against S = 1,200, and the verdict is ok (C / f = 1,155).
- *One reading, after the tier.*
  - t0 has no sampler, and neither has a gate whose sets were all memoized. One reading taken after the tier then decides f
    alone, at a moment the tier did not run in.
  - If anything else of the container runs then (a session's other command, a second tier), that reading can be 1.875 beside
    four JVMs, or 2.2 beside two shell loops (F2's numbers). A t0 of 150 CPU s on a quiet host, 25 % over its 120, then passes
    with C / f = 80 (`rule.py` 3). On an idle container the same t0 fails.
- *Why this is a list:* each occasion is named, and each one's factor is extended to the whole of C. A closed form would tie
  each part of C to a reading of that part:
  - read `usage_usec` at each reading's start and end, as well as at the tier's;
  - divide only the CPU spent during a reading by that reading's factor;
  - count CPU that no reading saw at f = 1, or else name the rule for the gaps between readings. A gap is 20 s
    (`PROBE_PERIOD_S`) against a reading's 2 to 9 s, so this choice decides how much is discounted at all. Either the gaps take
    the lower of their neighbours' factors, or the sampler reads without gaps.

  t0's reading after the tier then has nothing to discount, and goes.
- *What holds of B2* (tried): a reading after a set that ran alone can only lower f (the lowest is taken). A reading below the
  quiet CPU counts as 1.

**F4. The environment reaches f through the probe's JVMs** (`probes.sh env`).
- B7 lists the probe's files and its quiet CPU as committed. The probe's CPU also depends on what its `javac` and `java` read
  from the environment. Six readings of each, from `expected/session-readings.txt` (parts 4 and 7) and `expected/step0.txt`
  (`env`):
  - `JAVA_TOOL_OPTIONS=-Xint`: 2,406 to 2,524 ms (factors 1.223 to 1.283);
  - `JDK_JAVA_OPTIONS=-Xint`, which only the `java` launcher reads: 2,183 to 2,358 ms (1.110 to 1.199);
  - none: 1,755 to 1,900 ms (1.000);
  - `_JAVA_OPTIONS=-Xshare:off` and `JAVA_TOOL_OPTIONS=-Xshare:off`: 1.000 to 1.017;
  - its Lean part alone stays at 495 to 564 ms under each.
- `scripts/gate.sh` clears none of these variables, and the containers take an env file (`set_run_args`, `--env-file`).
- *What follows:* f divides the whole tier, its Lean builds included, which these variables do not slow. Such a variable in a
  container's environment discounts the tier, and the host has no part in it. Today the same exposure reaches a set's cap; the
  design extends it to the tier.
- *What would hold:* the probe runs in a fixed environment (`env -i` with a committed PATH and no JVM option variables), or the
  tier fails with the row `probe` when one of them is set. B7 says which.

**F5. L ends steps, not the tier: a reading outside a step can hang the tier, and B5 has no verdict for a tier past L**
(`probes.sh hang`; `rule.py` 7).
- *What the text says:* B4 gives each step the time left of L, and the note says L "ends a step that has stopped making progress,
  so a hang is still caught". B2 adds a reading after t0's end, as `BG_PROBE_AFTER` does after a timed set.
- *Today's code:* the reading after a timed set runs in `bg_end`, outside any `timeout`.
- *The probe:* a tier of today's `scripts/gate.sh`, sourced, with a budget of 5 s. It has a timed set over its cap, a reading
  after it that stops making progress, and a stand-in for the checkout's hash, as the self-test replaces functions. It was still
  running after 20 s, four times its budget, having printed only its set's line and no total line (`expected/step0.txt`). Under
  B2 the same reading ends every t0 over its share, in the commit hook.
- *B5:* "FAILED, wall-clock limit" applies only "when L ended a step". Take a tier whose steps end before L, and whose
  after-reading, cleanup or seed publication then takes it past L. It is judged by C / f alone: a t0 of 200 s, with L 180, prints
  ok (`rule.py` 7).
- *What would hold:* every reading, and the tier's own code after its last step, runs under the time left of L. A tier whose
  wall time exceeds L fails "wall-clock limit", whatever ended it.

**F6. B1 does not place its two readings, and `gate.sh` works before `run_tier` starts** (question 2;
`expected/session-readings.txt`, part 6).
- *What B1 says:* "At the tier's start and at its end, `scripts/gate.sh` reads `usage_usec`." Today's clock starts in `run_tier`
  (`T_START`).
- *The probe:* sourcing `scripts/gate.sh` in this fresh worktree runs `achates_gradle_env`, which copied the Gradle seed (3,052
  build-cache entries; `.gradle-user` holds 626 MB).
  - Three runs were stopped by my timeouts while still copying, so the copy took more than 47 s of wall. The third run's trace
    has 19,713 lines in 20 s, all before any `T_START`.
  - The copy runs again, for the entries a home lacks, in every checkout's next tier after another checkout publishes.
  - Neither today's rule nor a C read at `T_START` counts it.
- *At the end:* `run_tier` publishes the seed of a passing tier "in the measured time". Under B5 the verdict needs the end
  reading, so either the publication is outside C, or a tier that fails only over its budget has already published. B8 keeps
  "a passing one".
- *What would hold:*
  - the start reading at the first line of `gate.sh`, before the prelude;
  - the end reading after everything the tier runs, the seed's publication included;
  - B2's reading after the tier either inside C and in P, or in neither: B1 says which.

### What did not break it

- **Q cannot be raised through the cgroup** (`probes.sh escape`).
  - `/sys/fs/cgroup` is read-only (cgroup2, `nsdelegate`). Creating a child cgroup, writing `cgroup.procs` and writing `cpu.max`
    all fail with "Read-only file system".
  - There are no capabilities (`CapEff` 0, uid 1000), and `unshare -Ur` fails with "Operation not permitted" (seccomp).
  - `cpu.max` stays `200000 100000`. Only F1's process-side reading moves Q.
- **No process leaves C, and a daemon started before the tier is counted.**
  - The probes above also show that no process can move itself out of the container's cgroup.
  - A detached process (`setsid`), started 1.5 s before a 3 s window, is in that window's `usage_usec`. In three runs the window
    read 1,455 to 3,037 ms with it, and 16 to 32 ms without it (`expected/step0.txt`: 3,037 and 21).
  - Each container has its own network namespace, so a Gradle client cannot use another container's daemon
    (`scripts/gradle-env.sh`). A daemon of the container is in its cgroup.
  - Not measured: the kernel threads that write back the container's files run outside its cgroup. An I/O-bound phase is case
    (ii) in any case.
- **P is subtracted exactly.** In 16 readings the probe's CPU by `times` was 6 to 26 ms below `usage_usec` over the same
  reading, never above it (`ptimes`; `expected/session-readings.txt`, parts 1 and 7). Subtracting P does not over-subtract.
- **No run without a CPU reading passes beyond B** (`rule.py` 6).
  - Without a start or end reading, B6 judges the wall time against B: 590 s ok, 601 s FAILED.
  - A container whose cgroup namespace is the host's would read the root's `usage_usec`. That is more than the tier, the strict
    side.
  - L never passes a run.
- **The lowest reading:** adding a reading can only lower f.
- **The environment does not reach B, L or the paths.**
  - B and L are constants, and B7 makes the cgroup paths constants.
  - `GATE_COSTS_FILE` and `PROBE_PERIOD_S` are assigned in `gate.sh`, not read from the environment.
  - `FAKE_PROBE_MS` is read only by the self-test's stand-in function, and `GATE_CPU_STAT` reaches only the throttle column.
  - The exceptions are F1 (S) and F4 (f).

### Notes (not findings)

- **N1.** Q is read from the namespace root's `cpu.max`, so it sees only the container's own limit. A limit on an ancestor
  cgroup is invisible: a `--cgroup-parent` slice with a quota, for example. Q would then be the CPUs, and S twice what two cores
  can do. Today's containers carry the limit on their own cgroup (`cpu.max` `200000 100000` here). B3 should say that it
  assumes so.
- **N2.** `cpu.max.burst` lets a container exceed its quota for a while. It is 0 here; section 3's C ≤ Q × wall holds up to
  the burst.
- **N3.** A fractional quota (`--cpus=1.5`) gives Q = 1.5. B3 should say whether S is exact or rounded down.
- **N4.** Two tiers in one container, a session's background gate and the hook's t0, are each charged the other's CPU (the
  strict side). Each also reads the other in its probe (F2).

### Routing

- All six findings go to the architect, who writes the design (rule 1 (d)).
  - F3 shows that B2 lists the occasions of a reading instead of a form over C.
  - F2 shows that the reading itself is not of the host alone. Whether "exact on a quiet host" stays is a question for the
    person (P2) after the redesign.
  - F1 (B3, B7), F4 (B7), F5 (B4, B5) and F6 (B1) are amendments of the kind each "What would hold" names. The redesign can
    take them with F2 and F3.
- The builder's steps 1 to 3 wait for the redesign. Round 2 of step 0 attacks it, and round 3 is the last (PLAN §11.8).
- The status line on the first line is not one that `ops/finish` takes.
- No gate: there is no code, and this branch adds a review and a probe directory without a `run.sh`. `make t0` runs in the
  commit hook.

## Step 0, round 2 (reviewer, 2026-10-09): revision 2, B0 to B9

**What was read.**
- `docs/notes/plan-change-3.md` at `ce5f627e`: sections 2 and 3 (revision 2), the table of round 1's findings under B9, sections 4 to 8,
  and appendix A.
- Decision "M5-cpubudget, redesign" in `docs/decisions.md`, and `plan/M5-tasks.md`, "The rules of M4-S3", rule 1.
- `scripts/gate.sh` at `ce5f627e`, where B1 and B2 name or reuse its code:
  - `probe_factor_milli`, `cpu_record`, `probe_cpu_ms` and `probe_file_hash`;
  - `step`, `bg_cleanup`, `kill_tree` and `run_tier`.
- `scripts/gate-probe.sh`; `scripts/gradle-env.sh` (`achates_gradle_seed_publish`).
- `docs/notes/probe.md`, `docs/notes/build-cache-incident.md` and `versions.toml`.
- This container's cgroup files, its PATH, and its `ELAN_HOME`.

There is still no code. The attacks are on the text, with probes in this container, prototypes of what B3 and B7 describe, and today's
functions that B1 and B2 name.

**The property** (the note's, revision 2, taken as written).
- A tier passes on time only when its work, C, fits S = B × Q.
- C is discounted only by a factor f that no load inside the container can raise, and f is 1 when the host is quiet at the tier's start
  or at its end.
- Nothing in the environment reaches B, L, Q, S, f or the paths.
- Everything the tier runs ends by T_0 + L, and the verdict comes by T_0 + L + G.

**The set, round 2.** Added to `tests/fixtures/review/M5-cpubudget/`; round 1's files are unchanged.
- `probes2.sh`, one mode per attack: `q`, `cores`, `path`, `benv`, `orphan`, `elan`, `mem` (not in `all`) and `rule2`. The README has
  the table.
- `tools/rule2.py`: revision 2 (B0 to B6) read from the text alone. It gives the verdicts on round 1's scenarios and on this round's,
  fed with what `probes2.sh` measured.
- Helpers, none of them a fixture:
  - `tools/probe-b7.sh`: a prototype of `gate-probe.sh` as B7 describes it, with each command under `/usr/bin/env -i` and constants;
  - `tools/burn-env.sh`: a file for `BASH_ENV`;
  - `tools/detach.sh` and `tools/orphan-body.sh`: a step that hands its work to a process of its own session.
- `expected/step0-r2.txt`: the output of `probes2.sh all` (host load 7 to 17), of `probes2.sh cores . 6` (load 5.6 to 11), and of
  `rule2.py` on the quiet series.
- `expected/session-readings-r2.txt`: the readings taken earlier in the session, verbatim. The quiet series of `cores` (load 1.8 to 3.1)
  is its part 1.

There is still no `run.sh`. The set reads the container, its toolchains and the host, not the tree.

**The container**, beyond round 1's description:
- PATH begins with the checkout's `bin/`, then `/cache/elan/bin` and `/opt/java/openjdk/bin`;
- `ELAN_HOME` is `/cache/elan`, on the volume every container mounts, owned by `agent` and writable by every agent container. It holds
  the toolchains v4.34.1, v4.34.0 and v4.0.0;
- the JDK is 21.0.12.1;
- the host is an i5-7600K with 4 CPUs, intel_pstate, governor powersave.

### The questions of section 6, answered

| Question (round 2) | Answer | Where |
|---|---|---|
| a. Something beside R_0 or R_end that raises f without making it count 1? | **No process:** the rest test sees any process of the container, and the idle container's rest over a reading is 8 to 21 ms against a threshold of 54 to 160 ms. **But three things that are not a process beside the reading raise it:** the container's cores, through the probe's JVMs (F8); `BASH_ENV`, inside the probe's own bash (F7); and a cold page cache (N8). A page cache at `memory.max` does not. | F7, F8, N8; passes |
| b. A stretch outside the two boundary readings, or a factor on CPU they do not bracket? | **Yes:** a step's detached process works after the verdict (F9). The window between the C that decides R_end and the final C is milliseconds (N6). A quiet stretch between busy ends is bracketed, but the gate's lowest reading there reads the tier's own pool (N5). | F9, N5, N6 |
| c. Anything of the tier, outside a step, past T_0 + L + G, or ending without a total line? | **Yes:** a step's detached process, under today's `step` and under B4's suggested single `timeout` (F9). The tier's own code can end it without a total line (N11). | F9, N11 |
| d. A variable, a function, a PATH entry or the caller's CPU mask reaching Q, S, C or the probe's run? | **Q and S: no.** B3's files, read by bash alone, give Q = 2 under every lever. **C, through P: yes, by PATH.** **f and the probe's run: yes, by PATH, `BASH_ENV`, and the container's cores** (F7, F8). Not by an exported function named `/usr/bin/env`, which bash refuses, and not by the caller's CPU mask, which lowers the probe's CPU. A file chooses the probe's Lean (N9). | F7, F8, N9; passes |
| e. Does publishing the seed of a tier over its share store an incomplete output? | **No.** Such a tier ran every step to its end, and an entry is renamed into place whole. B8's citation of the incident is not what the incident note says (N10). | passes; N10 |
| f. Does round 1's set give the verdicts of the table after B9? | **Yes.** `rule2.py` gives each verdict of the last column: rules 1 to 7, N3 and N4. B3's prototype gives the F1 row's Q = 2, and B7's prototype the F4 row's "reads as with no variable set". | passes |

Round 1's six questions under revision 2:
1. **A pass whose quiet-host work exceeds the budget by more than case (ii):**
   - in the merge gate's four-core container, yes (F8);
   - through PATH or `BASH_ENV` (F7);
   - and work that a step detaches past the verdict (F9).

   In an agent's container on a quiet host, no (`rule2` 1 to 3).
2. **CPU that escapes C:** P read through PATH (F7), and a detached step's work after the verdict (F9). Otherwise none: the prelude and
   the publication are now inside C.
3. **f discounting more than the load inflated the tier:**
   - in the merge gate on a quiet host (F8);
   - a quiet stretch between busy ends, by the pool's own readings, up to the lower boundary factor (N5);
   - a cold R_0 (N8).
4. **Q raised from inside:** no.
5. **L or B6 passing a run without a CPU reading:** no (`rule2` 6).
6. **The environment reaching B, L, S or the paths:** no. It reaches f, and C through P (F7).

### Findings

**F7. f, P and the probe's interpreter are found through the caller's PATH, and `BASH_ENV` reaches the probe's own bash before its
`env -i`** (`probes2.sh path`, `benv`; `rule2` r2-F7).
- *What the text says:*
  - B2: a reading's factor is computed "exactly as for a set (`probe_factor_milli`)".
  - B1: "P is the probe's CPU (bash `times`)".
  - B7: "`scripts/gate-probe.sh` runs its commands under `/usr/bin/env -i` ... No variable of the caller reaches it ... nor any other",
    and "the hash on the quiet CPU's line covers them".
  - "What the form refuses": "No command's output and no variable reaches Q, S, C or f."
- *Today's functions, which B1 and B2 name, with a stand-in first on PATH.* The agent image puts the checkout's `bin/` first on PATH, and
  a file there that git does not track is in no diff.
  - `probe_factor_milli` runs `awk`. A reading of 1,900 ms has factor 1.000, and factor 2.000 with an `awk` first on PATH.
  - `cpu_record` runs `sed` and `awk`; it reads P and every reading's CPU from `times`. A loop of 164 ms reads 600,000 ms with a `sed`
    first on PATH, so C minus P is 0.
  - `probe_file_hash` runs `bash scripts/gate-probe.sh --hash`. After `Probe.lean` is changed in a copy, the real `bash` prints
    `71c77f9310318ea3`, and a `bash` first on PATH prints the line's `b3cb47e57534f7e5`. So the check of "a quiet CPU recorded for other
    files" passes.
  - `probe_cpu_ms` runs `bash scripts/gate-probe.sh`, and a `bash` first on PATH ran it.
- *`BASH_ENV`.*
  - B7 puts `env -i` inside `gate-probe.sh`, and the bash that runs `gate-probe.sh` reads `BASH_ENV` before its first line.
  - The prototype of B7's probe reads 1,734 to 1,921 ms plain. With a `BASH_ENV` file that works only in the probe it reads 2,440 to
    2,727 ms (factors 1.241 to 1.387). That is 6 rounds of two readings: `step0-r2.txt`, part 1, and the session readings, part 3.
  - The rest over each reading stays at 8 to 21 ms, against 54 to 160 ms, so no reading counts 1. The file's work sets the factor to
    any value.
- *What follows:*
  - The design keeps Q, S and the `usage_usec` readings free of commands. It does not keep f, P (and so C) or the probe's validity
    check free of them, although it says so.
  - The "Out of scope" sentence names exported functions named like builtins, because they change the program. `BASH_ENV`,
    `SHELLOPTS`, `BASHOPTS`, and the bash that `make` finds belong to that class for `gate.sh`'s own bash. But the probe is a second
    bash, which the sentence does not reach.
  - PATH is not of that class. It is an ordinary variable, which the image sets.
- *What would hold:*
  - At its first line, before T_0, `gate.sh` gives PATH a constant and unsets `BASH_ENV` and `ENV`. Every command it runs, `bash`
    included, is then found the same way, whoever calls it.
  - The probe starts under `/usr/bin/env -i` with its constants, interpreter included: `/usr/bin/env -i ... /usr/bin/bash
    scripts/gate-probe.sh`.
  - f and P are computed in bash arithmetic, or by commands found on that PATH.
  - "Out of scope" names the class: what bash reads when `gate.sh` itself starts.
  - The steps' own use of the checkout's `bin/` on PATH is the builder's to check.

**F8. The probe's CPU depends on the container's cores, so in the merge gate's four-core container f > 1 on a quiet host**
(`probes2.sh cores`; `rule2` r2-F8).
- *What the text says:*
  - B2: "a reading taken alone on a quiet host has factor 1 against a quiet CPU that bounds such readings (B7)".
  - B7: the quiet CPU is "the highest of 15 runs ... measured under the probe's own environment".
  - Section 3: "f is 1 on a host that is quiet at the tier's start or at its end".
  - Q is the container's cores, P1's answer: two for an agent, four for the merge gate (decision "M2-cores").
- *What the probe's JVMs do.* They size themselves from the cgroup: their active processor count is the smaller of the CPU mask and the
  quota.
  - Seeing 2 CPUs, as here, they take G1 with 2 GC threads and 2 compiler threads.
  - Seeing 4, as in the merge gate's container, they take G1 with 4 GC threads and 3 compiler threads.
  - Seeing 1, as under the caller's `taskset -c 0`, they take the serial collector.

  `-XX:ActiveProcessorCount=N` in `JAVA_TOOL_OPTIONS` gives a JVM here the view of a container of N cores. The Lean part does not
  change: its threads follow the CPUs online, which are 4 in both containers.
- *The readings,* interleaved by round:
  - **Quiet series** (host load 1.8 to 3.1; session readings, part 1):
    - two cores (this container's view, and N = 2): 1,713 to 1,872 ms, 10 runs;
    - four cores: 1,936 to 2,063 ms, 5 runs. Every one is above every two-core run.
  - **Two more series** (load 5.6 to 16; `step0-r2.txt`, parts 1 and 2): in 11 of 11 rounds the four-core run read above the N = 2
    run of its round. It read above both two-core runs in 10 of 11; the exception is a two-core run of 2,208 ms at load 16.
  - So over all 16 rounds the four-core run read above the N = 2 run of its round, by 83 to 405 ms, median about 190 ms (10 %).
    It read above both two-core runs in 15 of 16.
  - The caller's mask, `taskset -c 0`, read 1,643 to 1,863 ms: below the quiet CPU, so the strict side.
- *What follows:*
  - R_0 and R_end in the merge gate run beside nothing of the container, so the rest test does not fire. f is the lower of two
    four-core readings.
  - On a quiet host, from the quiet series, f is 1.000 to 1.049 against the committed 1,966 ms. Against a quiet CPU measured as B7 says,
    in an agent's container, it is 1.034 to 1.102: 1,872 ms is the highest of the ten two-core runs.
  - `rule2` r2-F8: with that quiet CPU, a merge gate of 2,550 CPU s, 6 % over its share of 2,400, passes on a quiet host (f 1.081).
  - The merge gate is the one that must be green, and the person's answer to P2 accepted idle cores, not a discount on a quiet host.
  - The same holds today for every review set's cap in the merge gate, which reads its factor from the same probe. That is M5-capfactor's
    ground (F2 for the sets).
- *Caveat:* the four-core view is the JVM's, emulated in a container whose quota is two. A real four-core container was not measured;
  it is the person's.
- *What would hold:* the probe's JVMs run with flags that fix their view of the machine, held in `gate-probe.sh` as B7's constants and
  covered by its hash. For example `-XX:ActiveProcessorCount=2` and the collector, given to `javac` with `-J`. The quiet CPU is then
  measured with them. A quiet CPU for each Q would list the containers.

**F9. A step's detached process outlives the tier, its limit and its verdict, and B0 names its exemption by an example ("Gradle's")**
(`probes2.sh orphan`; `rule2` r2-F9).
- *What the text says:*
  - B0, at the end: "every process the tier started (today's `bg_cleanup`), but the daemons that outlive a tier by design (Gradle's)" has
    ended.
  - B4: "Everything the tier runs after T_0 ends by T_0 + L". The suggested mechanism is one `timeout` for the tier.
  - The property: "Everything the tier runs, every reading included, ends by T_0 + L".
- *The probes:*
  - **Today's `run_tier` and `step`** (B4 keeps `step`'s `timeout`), with a budget of 2 s, which makes L 6 s and T_0 + L + G 21 s. The
    one step starts its work in a session of its own (`setsid`) and returns 0.
    - The total line came at 0.0 s, ok, with C 23 ms.
    - The process then did its 1.2 million loop rounds, about 2 CPU s. The container used 4,282 ms of CPU in the 22 s after the verdict.
    - At 22 s it was still running.
  - **B4's suggested mechanism:** a tier under one `timeout` of 3 s, with KILL 1 s later. It ended with exit 124 at 3.3 s, and the
    process its step had left was still running. Only its session id ended it.
  - Why: `bg_cleanup` ends only background steps that are still running, and `kill_tree` follows parent links (`pgrep -P`). `timeout`
    signals its own process group, and `setsid` leaves it.
- *What follows:*
  - "Ends by T_0 + L" holds for the tier's process tree, not for a process that leaves it.
  - The work such a process does after the end reading is in no tier's C.
  - B0's exemption is one example, where a rule is needed: what makes a process part of the tier.
  - Today's wall-clock rule has the same gap, so nothing is looser than today. But revision 2 claims to close it.
- *What would hold* (the architect's choice):
  - (a) **State the rule.** The tier's processes are its process tree. A process that leaves it is the rest of the container by B2: its
    CPU is in C while the tier runs, and a boundary reading beside it counts 1. L does not end it. Section 3 names the work done after
    the verdict as outside C, as it is today. The self-test's "a detached process that burns CPU ... is in C" then holds for its CPU
    before the end.
  - (b) **Keep every descendant.** `gate.sh` becomes a child subreaper: `PR_SET_CHILD_SUBREAPER` survives `execve`, and `python3` can set
    it. Every process the tier starts then stays its descendant, and can be ended and waited for at the end and at L. Keeping Gradle's
    daemon then needs a rule that does not name it.

### What did not break it

- **Q and S** (`probes2.sh q`): B3 as written, in bash alone:
  - the cgroup from `/proc/self/cgroup`, the CPUs of `cpuset.cpus.effective`, and each numeric `cpu.max` up to `/sys/fs/cgroup`;
  - it gives Q = 2, S 1,200 for the gate and 120 for t0;
  - and the same under `OMP_NUM_THREADS=64`, an exported `nproc`, an `nproc` first on PATH, and `taskset -c 0`.
- **The rest test** sees any process of the container. On the idle container the rest over a reading was 8 to 21 ms, against a threshold
  of 54 to 160 ms (5 % of the wall). Beside four JVMs it is about two cores.
- **A state with nothing running beside the reading:** the container's page cache at `memory.max` (session readings, part 2).
  - Full: 1,948 to 2,062 ms. Dropped: 1,869 to 2,106 ms. Two rounds of three, host load 11 to 14.
  - The first reading after each fill reclaimed 18,816 and 22,848 pages (`pgscan`) and was not out of line.
- **The caller's CPU mask** lowers the probe's CPU (the serial collector), so its factor is 1. It does not reach Q, which comes from the
  cgroup's cpuset.
- **F4's fix:** B7's prototype under `JAVA_TOOL_OPTIONS=-Xint`, `JDK_JAVA_OPTIONS=-Xint` and `_JAVA_OPTIONS=-XX:+NoSuchOption` read 1,718
  to 1,758 ms with exit 0, as with none (session readings, part 7).
- **Exported functions:** bash 5.2.21 refuses to import a function named `/usr/bin/env` ("error importing function definition"). It does
  import one named `env`, so B7's call by absolute path is what holds.
- **f ≤ the lower of R_0 and R_end:** f is the lowest reading, and any added reading only lowers it.
- **C ≤ S passes whatever f is,** and R_end is not taken then (`rule2` 5).
- **B6:** W counts from T_0, against B (`rule2` 6), which is stricter than today.
- **Q-e:** a tier over its share has run every step to its end. Gradle stores an entry under a temporary name and renames it
  (`docs/notes/build-cache-incident.md`, item 1), and the seed copies entries the same way. So publishing stores nothing incomplete.

### Notes (not findings)

- **N5. "No load inside the container can raise f" holds above the lower of R_0 and R_end, not below it** (`rule2` r2-N5).
  - On a host busy at both ends and quiet between, a gate's f is its lowest sampler reading, which runs beside the tier's own pool.
  - Readings at 1.05 at both ends, a pool reading of 2,001 ms in the quiet middle, and C 1,220: f 1.017, and the gate passes. With
    middle readings taken alone, it fails.
  - Section 3 bounds this by "readings taken alone on record never exceeded 1.056". For the gate the bound is the pool's lowest reading,
    1.02 in M5-diffmemo's gate. For t0 it is the boundary readings, as section 3 says.
  - The property's sentence could say "above the lower boundary factor".
- **N6. R_end is decided on a C read before the final one** (`rule2` r2-N6).
  - A t0 whose C is 120.000 at the decision and 120.050 at the end passes with f 1.049, from R_0 alone.
  - The window is the container's CPU in the instants between the two readings.
  - To close it, read `usage_usec` for C before R_end and decide on that; R_end's CPU then needs no P. Or take f = 1 when R_end is not
    taken.
- **N7.** A 16th quiet run exceeds the highest of 15 with probability 1/16 when the runs are alike. A t0 needs both of its ends to do so
  for f > 1, and the excess is the distribution's tail. It is small.
- **N8. A cold probe reads far above its quiet CPU.**
  - The first run of v4.34.0, a toolchain no container had run lately, took 1,575 ms of CPU for the Lean part; later runs took 486.
  - So R_0 after a reboot, or after a toolchain change, reads above 1 on a quiet host, and the start of "quiet at its start or at its
    end" needs warm files.
  - R_end covers it when the end is quiet.
- **N9. A file, not a variable, chooses the probe's Lean, and the line's hash does not cover the programs.**
  - Under B7's constants, the elan proxy chooses the toolchain from the `[overrides]` of `$ELAN_HOME/settings.toml` and from
    `lean/lean-toolchain`.
  - `settings.toml` is on the shared volume, writable by every agent container. A private copy with an override ran 4.34.0 and 4.0.0
    under the same constants. The probe's hash stayed `b3cb47e57534f7e5`, and the shared file was not touched.
  - The two installed 4.34 toolchains read alike (510 to 580 ms in pairs). 4.0.0 fails the probe with exit 1, a loud failure.
  - `versions.toml` pins the JDK and Lean, and a pin changes only by a decision. The quiet CPU's line could carry the versions that the
    memo's keys carry (`tree_versions`), so that a pin change needs a new quiet CPU.
- **N10.** B8 cites M3-T13d as "a build that was ended stored an incomplete output". `docs/notes/build-cache-incident.md` describes two
  builds at once in one checkout, which the per-checkout lock now prevents. The answer to Q-e does not change.
- **N11. A tier's own code can end it without a total line.**
  - An `exit` in a function that runs in the tier's shell, or an unbound variable under `set -u`.
  - B4's suggested mechanism prints the line only when L ended the tier.
  - The outer process could print `FAILED` whenever the tier ended without its line, and the self-test could include it.

### Routing

- F7, F8 and F9 go to the architect: revision 3 of `docs/notes/plan-change-3.md`, section 2.
  - None shows that B2's form lists cases: the boundary readings, the rest test and f as the lowest reading hold.
  - Each is an amendment of the kind its "What would hold" names: F7 of B1, B2 and B7; F8 of B7 and B2; F9 of B0 and B4.
  - F9 replaces an example with a rule.
- F8 also holds for the review sets' caps in the merge gate today. That is M5-capfactor's ground, so it gets no new id.
- Round 3 attacks revision 3 and is the last (PLAN §11.8). The builder's steps 1 to 3 wait for it.
- The status line on the first line is not one that `ops/finish` takes.
- No gate: there is no code, and this branch adds a review and probe files without a `run.sh`. `make t0` runs in the commit hook.

## Step 0, round 3 (reviewer, 2026-10-09): revision 3, B0 to B9 — the last round (PLAN §11.8)

**Verdict: approved.** No finding. Revision 3 closes round 2's F7, F8 and F9 each by a rule of the form, not by a list of cases, and
the three new attack surfaces of section 6's round-3 questions (a program the caller chooses, the probe's view of the machine, a
process that escapes the tier) are closed or neutral. Five notes (R3-N1 to R3-N5) go to the builder and to the reviewer step on the
diff. On three rounds and still a disagreement, PLAN §11.8 would reject the change; this round agrees, so the change stands and the
builder's steps 1 to 3 may start.

**What was read.**
- `docs/notes/plan-change-3.md` at `b81f34f1`: section 2, revision 3 (B0 to B9), the paragraphs of F7 to F9 and N5 to N11 above B0, the
  table after B9 (round 2's findings under revision 3, with the hand-worked verdict column), "What revision 3 costs", section 3
  (revision 3), and section 1 (restored). Appendix B (revision 2) for the diff.
- `docs/notes/plan-change-3-r3.md`: the architect's readings (the container; what bash takes from the environment; the JVM's final
  flags in three views; the probe's CPU in three views over 7 rounds; the probe from a hostile caller; a detached process with and
  without a child subreaper; the scripts).
- Decision "M5-cpubudget, revision 3" in `docs/decisions.md`.
- `docs/reviews/M5-cpubudget.md`, rounds 1 and 2 (this file): F1 to F9, N1 to N11, and what did not break revisions 1 and 2.
- `plan/M5-tasks.md`, "The rules of M4-S3", rule 1; PLAN §11.8.

There is still no code. The attacks are on the text (revision 3), with probes in this container and `tools/rule3.py`, an encoding of
revision 3 (B0 to B9) read from the text alone.

**The property** (revision 3's, taken as written).
- A tier passes on time only when its work C fits S = B × Q.
- C is the container's CPU from T_0 to E, the probe's own excepted (bounded, B1), discounted by f, which is at most the lower of two
  boundary factors that no load inside the container can raise; f = 1 on a host quiet at either end, in every container.
- Nothing of the caller's environment reaches B, L, Q, S, P, f, the probe's work or the paths: no variable, no PATH entry, no file
  that chooses a program, and not the container's size.
- Every process the tier starts ends before E and by T_0 + L, whatever session it moves to; the verdict comes by T_0 + L + G, whatever
  ends the tier.

**The set, round 3.** Added to `tests/fixtures/review/M5-cpubudget/`; rounds 1 and 2 are unchanged.
- `tools/rule3.py`: revision 3 (B0 to B9) from the text alone. It reproduces the table after B9 (revision 3's column) and round 1's
  scenarios — 17 checks, no measured input (revision 3's probe reads honestly whatever the caller or the container, so the hostile
  inputs of round 2 become the honest reading). P's bound (B1) is `p_bounded_s = min(times, container CPU over the reading)`.
- `tools/subreaper.sh`: F9's mechanic in this container — a step orphans a sleeper; the script reads where it reparents and which walk
  finds it, with the supervisor (python3 `prctl(PR_SET_CHILD_SUBREAPER)`, forking the tier bash as a separate child) and without it.
- `expected/step0-r3.txt`: `rule3.py`, `subreaper.sh`, the JVM-flag check (F8) and the locale check (Q1), in this session: a record.

There is still no `run.sh`. The design has no code; the probes read the container and the kernel, not the tree.

### The questions of section 6, round 3, answered

| Question | Answer | Where |
|---|---|---|
| Can the caller choose or reach a program the judgement runs, other than through the program's start (a PATH entry, a variable, a file, the locale)? | **No, within scope.** Every judgement program is an absolute-path constant under `env -i` with constants; gate.sh's own bash uses builtins; the clock is `EPOCHREALTIME` (not from the environment) and `SECONDS` is not read. The locale can reach `EPOCHREALTIME`'s radix, but `times` (the CPU and budget path) is period-radix whatever `LC_NUMERIC`, no comma-decimal locale is installed, and a corrupted `EPOCHREALTIME` parse fails strict. N9's file (the probe's Lean) is chosen by the toolchain's path, not `settings.toml`. | passes; R3-N3 |
| Can the probe's CPU depend on the container under B7's constants (cores, memory, the caller's CPU mask)? | **The JVMs: no.** `-XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC` pins the final flags against the normal view and `taskset -c 0` (and, in the readings, an emulated four-core view). Lean's **threads** are pinned by `-j1`; its **memory** is not pinned. | passes; R3-N2 |
| Can a process the tier starts leave the supervisor's descendants, or outlive E or T_0 + L + K? Can the tier end a process it did not start? | **No, for killable processes.** Confirmed: an orphan reparents to the supervisor (the subreaper), and the walk from the supervisor finds it; without the supervisor it reparents to tini and escapes. A pre-existing process is not a descendant of the fresh supervisor, so it is never ended. An unkillable (D-state) process is the one edge. | passes; R3-N1, R3-N4 |
| Does a total line come by T_0 + L + G whatever ends the tier's bash? Does B0's check fail a run that lacks the supervisor? | **Yes** (N11: the supervisor prints `FAILED, no verdict`), and **yes** (B0's orphan check: a run with the marker but no supervisor orphans to a parent that is not the supervisor). The one gap is the supervisor dying itself. | passes; R3-N5 |
| Can B1's bound on P subtract more than the probe used, or leave out of C the CPU of anything but the probe? | **No.** P = min(`times`, container CPU over the reading). `times` read with builtins is the probe's children's CPU; the container bound caps it when `times` is corrupted. Over a boundary reading (nothing of the tier runs) the container bound is the probe's own CPU, so P = probe CPU. Only probe CPU leaves C. | passes |
| Does round 2's set give revision 3's verdicts in the table after B9? | **`rule2.py` is revision 2's rule; it reproduces the vulnerabilities, not the fixes** — as expected. `tools/rule3.py` (revision 3) reproduces each verdict of the table's last column and keeps round 1's: 17 of 17 checks. | passes |

### Why each fix holds (revision 3, not a list of cases)

**F7 — the judgement's programs** (`tools/rule3.py` r3-F7; `expected/step0-r3.txt`, the locale lines).
- B7 states a universal form, not an enumeration: "Every program the judgement runs is named by an absolute path that is a constant...
  and starts under `/usr/bin/env -i` with constants", "the probe's bash too"; and in gate.sh's own bash "builtins and arithmetic only".
  So the round-1 defect (a list) does not recur: no awk/sed/bash/hash program is reached through PATH, and no `BASH_ENV` reaches the
  probe's bash (the architect's readings: 1,578 to 1,659 ms from a hostile caller, against 2,296 ms started as revision 2 did).
- B1's P bound is the second half: a reading subtracts `min(times, container CPU over it)`. So the round-2 `sed`-makes-P-600s attack
  removes at most the container's CPU over the reading (about 2 s), not 600 s. `rule3.py` r3-F7 gives C ≈ 148 → FAILED, over budget.
- The one residual, declared out of scope by B7 and equivalent to editing `gate.sh`: what the caller's environment makes gate.sh's own
  bash load at its start (`BASH_ENV`, imported functions, `LD_PRELOAD`). The Makefile names `/usr/bin/bash` and every judgement
  subprocess runs under `env -i`, so it goes no further. This is the same class the person's P-answers leave to the image. Defensible.

**F8 — the probe's view of the machine** (`expected/step0-r3.txt`, the JVM-flag lines).
- Measured here: with `-XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC`, `-XX:+PrintFlagsFinal` is identical under the normal
  view and `taskset -c 0` (`ActiveProcessorCount=1`, `ParallelGCThreads=0`, `UseSerialGC`, `MaxHeapSize` 512 MiB). Without them the flags
  track the container (`ActiveProcessorCount=-1`, `ParallelGCThreads=2`, G1, 1.8 GiB) — the F8 vulnerability. The architect's readings
  add the emulated four-core view (identical but for the CDS address) and the CPU across views (within 3 to 100 ms, no fixed order).
- So one quiet CPU bounds a reading in the merge gate's four-core container as it bounds one in an agent's two-core container, and f = 1
  on a quiet host in every container. `rule3.py` r3-F8: a merge gate of 2,550 CPU s over S 2,400 is FAILED, over budget on a quiet host.

**F9 — the tier's processes** (`tools/subreaper.sh`; `rule3.py` r3-F9).
- Measured here, the real design shape (a supervisor that is a separate child subreaper): a step's `setsid` orphan reparents to the
  **supervisor** (its new parent is the supervisor's pid), and the walk rooted at the supervisor FINDS it; the walk rooted at the tier
  bash MISSES it. Without a supervisor the orphan reparents to tini (PID 1) and both walks miss it — today's gap.
- B0 states the form: "the tier's processes are the supervisor's descendants ... whatever it does: a new session, a new process group,
  a double fork, a daemon's detach", and "No process is the tier's, or not, by its name". Gradle's daemon is covered by the form (a
  daemon a step starts is a descendant and is ended; one from before the tier is not), not by an example. The round-2 example is gone.
- `rule3.py` r3-F9: the detached process is ended before E; the 1 CPU s it did is in C (C 21, ok), the other 99 never run; had the end
  come past T_0 + L it would be killed at the limit and the tier fail at its limit.

### What did not break it

- **The locale.** `times` is a bash builtin whose `0mN.NNNs` format is period-radix whatever `LC_NUMERIC` (confirmed under a comma
  attempt). `EPOCHREALTIME` does follow `LC_NUMERIC`'s radix, but (a) only C/POSIX/`*.utf8` locales are installed, all period-radix, and
  a custom comma locale via `localedef`+`LOCPATH` did not take (`LC_ALL=en_US.UTF-8` is set); and (b) the CPU judgement uses `usage_usec`
  (integers) and `times` (period), not `EPOCHREALTIME`. A corrupted `EPOCHREALTIME` parse would break the wall clock (W, the limit, the
  fallback) toward an arithmetic error → `FAILED, no verdict` (strict), not a lax pass. So the locale is no soundness hole (R3-N3).
- **The subreaper against an outer subreaper.** The container already has a subreaper (PID 15, the harness) above the gate. The gate's
  own supervisor is nearer, so the tier's orphans reparent to it, not to the harness — confirmed (they reparented to the supervisor, not
  to 15).
- **B0's T_0 order.** The process check (step 4) and R_0 (step 5) are both after `usage_usec` (step 2), so their CPU is inside C and
  R_0's is removed by P. The orphaned test process of the check is one process, its CPU negligible.
- **P over-subtraction.** P cannot exceed the probe's CPU: over a boundary reading the container bound equals the probe's own CPU, and
  over a sampler reading `times` (the probe's children only) is below the container bound. So C never loses non-probe CPU.
- **Q and S** are revision 2's (B3), which round 2 found give Q = 2 under every lever; revision 3 does not touch them. `rule3.py`
  computes S gate 1,200 and S t0 120 here, and S gate 2,400 for a four-core merge gate.
- **R_end on the final C** (N6): `rule3.py` r3-N6 decides on C at E; a quiet end gives f = 1 (FAILED), an end as busy as the start gives ok.

### Notes (not findings)

- **R3-N1. The walk must root at the supervisor, not the tier bash.** Confirmed: an orphan reparents to the supervisor, so a walk rooted
  at the tier bash misses it. B0 and B4 say "the supervisor's descendants", which is correct; this is a check for the reviewer step on
  the diff — the builder must enumerate from the supervisor's pid (the tier bash's PPID), not from `$$`.
- **R3-N2. Lean's memory is not pinned.** B7 pins the JVMs' memory (`-XX:MaxRAM=2g`) and Lean's threads (`-j1`), but not Lean's memory
  (`-M`). Lean's `--help` has `-M, --memory`. More container memory would, if anything, lower Lean's CPU (fewer collections), the safe
  direction, and the hash covers `gate-probe.sh` so a later `-M` is covered; but the text is silent and the readings did not vary Lean's
  memory. The builder may pin `-M` for symmetry with the JVM flags and measure the quiet CPU with it.
- **R3-N3. The locale could reach `EPOCHREALTIME`.** No soundness hole (above), but for determinism the builder may set `LC_ALL=C` (or
  `LC_NUMERIC=C`) in gate.sh's own bash, so the clock parse does not depend on an image that later ships a comma-decimal locale.
- **R3-N4. An unkillable process.** B0's "the tier waits until none remains" and B4's TERM/KILL end killable processes. A process in
  uninterruptible sleep (a disk or FUSE hang) survives SIGKILL until it leaves D-state; the supervisor still prints the total line by
  T_0 + L + G and exits, at which point such a process reparents to tini. This is a pathological kernel state, as it is today; the
  design's guarantee holds for killable processes.
- **R3-N5. The supervisor dying.** If the supervisor itself is killed (for example OOM), no total line comes and L is not enforced. The
  supervisor is `python3 -I -S`, a few lines, a tiny RSS beside the JVMs and Lean, so it is an unlikely OOM target; no change asked. The
  self-test's `FAILED, no verdict` check covers the tier's bash dying, not the supervisor's.

### Routing

- **Approved.** Revision 3 is the design of M5-cpubudget. The builder's steps 1 to 3 may start (the note, section 6).
- R3-N1 to R3-N5 go to the builder and to the reviewer step on the diff; none is a finding, and none blocks the start.
- R3-N1 is the one to check on the diff: the tier must walk the supervisor's descendants, not its own.
- The status line on the first line is informational; it is not one that `ops/finish` takes.
- No gate: there is no code, and this round adds `tools/rule3.py`, `tools/subreaper.sh` and a record to the set without a `run.sh`.
  `make t0` runs in the commit hook.

## Builder diff review requested (2026-10-09)

Range: `main...M5-cpubudget`. Design: revision 3, approved at `856c0e39`,
`docs/notes/plan-change-3.md` section 2 (B0–B9) and section 6 (steps 1–3).
Related PLAN sections: §10.1 and §10.3; their wording remains the person's
sections 4 and 5 step after this review. No governance or PLAN edit is in
this builder diff.

The implementation uses Java 21's preview FFM for the subreaper, following the
builder's no-Python rule. `scripts/gate-budget.sh` contains the builtin CPU,
share and factor judgement; `GateSupervisor.java` owns descendant cleanup,
the wall limit and missing-verdict reporting. Makefile tier interpreters and
all probe programs use absolute paths. The probe hash includes its fixed
program paths/flags and the JDK release file.

Please check the implementation against B0–B9 and the earlier findings, with
particular attention to R3-N1. Routing of round 3's notes:

- R3-N1: the walk roots at the supervisor's ProcessHandle, and the orphan-parent
  and detached-session tests verify it. The bash waits stopped during cleanup,
  avoiding polling children in the tree being emptied.
- R3-N2: Lean's memory is pinned with `-M2048`, alongside `-j1`; the new hash
  and highest-of-15 CPU calibration cover this change.
- R3-N3: the clock normalizes its decimal separator; steps retain their locale.
  Setting LC_ALL=C globally broke Gradle's Unicode class-file restoration.
- R3-N4: an uninterruptible kernel sleep can survive KILL; bounded cleanup
  reports failure after the grace period. This limitation is documented.
- R3-N5: death of the supervisor itself can suppress its total line. Tier bash
  death, exit from a function, an unbound variable and a hung reading are tested.

Acceptance: 197 self-test checks passed (182.266 s wall, 53.179 user,
17.042 system); `--budgets` prints `t0 60 gate 600 limits t0 180 gate 1800`.
A final correction to the readings table displays the boundary's adjusted
factor; its stand-in row, final T0 and gate verify that display. T0 passed,
W=15.4 s and C/f=10.8/120 CPU s. The single foreground gate passed all steps,
W=1115.7 s, L=1800 s, C/f=1019.4/1200 CPU s, Q=2, f=1.00, nothing cancelled
and no set over cap. No second gate run. Full quick differential and evidence
passed. The foreground eleven-minute command completed without cancellation.

Full tables: `docs/runs/M5.md`. Inspection and calibration:
`docs/notes/cpu-budget.md`, `docs/notes/probe.md`.
The baseline was measured on a busy host and is a conservative upper bound;
this is recorded with all 15 readings and loads, rather than described as a
quiet-host measurement. The reviewer step's fixtures belong under
`tests/fixtures/review/M5-cpubudget/`, within the existing 60 CPU-second cap.

## Diff review, round 1 (reviewer, 2026-10-09): the builder's steps 1 to 3 at `52133e3e`

**Verdict: rejected (round 1).** Two findings, D1 and D2. "D" marks the diff; step 0 used F1 to F9. Both are in the supervisor's walk,
`scripts/GateSupervisor.java`, the code that R3-N1 asked this step to check. The walk does root at the supervisor, so R3-N1 holds.
But it ends too early for two kinds of process:
- **D1:** a descendant that its parent reaps while the walk reads it. The supervisor dies with no total line, and the tier's processes
  run on.
- **D2:** a process whose main thread has exited while its other threads run. The walk drops it, so it runs past E and past the total
  line.

Both checks are filed in `tests/fixtures/review/M5-cpubudget/run.sh`. Both fail on the branch, and both pass on a copy of the
supervisor with the two corrections (`run.sh --fixed`). Everything else read against B0 to B9 holds (below).

**What was read.**
- `docs/notes/plan-change-3.md` at `52133e3e`: section 2 (revision 3, B0 to B9) and section 6 (steps 1 to 3, the reviewer step).
- Step 0's findings and notes in this file (F1 to F9, N1 to N11, R3-N1 to R3-N5), and the builder's request above.
- `git diff main...M5-cpubudget` on the paths of the change:
  - `scripts/gate.sh`, `scripts/gate-budget.sh`, `scripts/gate-budget-test.sh`;
  - `scripts/GateSupervisor.java`, `scripts/gate-supervise.sh`, `scripts/gate-probe.sh`, `scripts/gate-costs.tsv`;
  - the `Makefile`;
  - `docs/notes/cpu-budget.md`, `docs/notes/probe.md`, and the tables in `docs/runs/M5.md`.

**The property** (revision 3's, as approved). For this step the parts that matter are these:
- B0 and B4: every process the tier starts ends before E and by T_0 + L, whatever session it moves to;
- B4 and N11: the total line comes by T_0 + L + G whatever ends the tier, and nothing of the tier outlives it;
- B1 and B2: C, P and f as the form gives them;
- B7: nothing of the caller's environment reaches the judgement.

**The set, this step.** `tests/fixtures/review/M5-cpubudget/` now has a `run.sh`, so the gate runs it. Step 0's files are unchanged, and
`run.sh` does not run them.
- `run.sh [--fixed] [<root>]`:
  - It compiles the branch's supervisor once and starts it as `scripts/gate-supervise.sh` does: under `env -i`, with the same JVM flags.
  - It runs the supervisor on `tools/tier.sh`, a tier's bash that sources the branch's `scripts/gate-budget.sh`. The tier's step leaves
    one helper in a session of its own (`setsid`).
  - The tier is `deep` (no limit, B9), except for the limit check, which uses the supervisor's own `--supervisor-test` (limit 2 s).
- `tools/tier.sh`, `tools/leader.py` and `tools/fixed.py` are helpers. `reads` names `scripts/GateSupervisor.java` and
  `scripts/gate-budget.sh`.
- `expected/diff-r1.txt` records `run.sh` on the branch (9 checks FAILED) and `run.sh --fixed` (all pass).
- Cost: 6 to 27 CPU s alone, depending on how much CPU the churning helpers get before KILL. There is no wall-clock check of its own, so
  this is not a timed set.

### Findings

**D1. The walk dies on a descendant that its parent reaps while the walk reads it** (`scripts/GateSupervisor.java:29` to `35`; also
`:72` to `76`, the read of the tier's bash's own stat). Check 1 of `run.sh`.
- *What the text says:*
  - B4: "The total line comes by T_0 + L + G, whatever ends the tier", and "the supervisor ends the tier's processes before it prints,
    so nothing of the tier outlives the total line".
  - B0, the end, item 3: every process of the tier still running is ended, "and the tier waits until none remains".
- *What the code does:*
  - `descendants()` reads `/proc/<pid>/stat` for each descendant, and catches only `NoSuchFileException` as "exited during the walk".
  - If the stat was opened before the process was reaped, the read fails with `ESRCH`. In Java that is
    `java.io.IOException: No such process`, not a `NoSuchFileException` (measured in this container: a stat opened, its process killed
    and reaped, then read).
  - The exception leaves `main`. The JVM prints a stack trace and exits 1, with no total line.
  - Cleanup stops with it. A helper that has not yet ended keeps running after the supervisor is gone.
  - In `processes_end`, the tier's bash stays stopped: nothing sends it `SIGCONT`, so it never reads E or writes a verdict.
- *When it happens:* in any walk during which a descendant reaps a child. That covers `processes_end`, the end after the tier's bash
  exits, and the limit.
  - The limit is the most exposed: every process of the tier gets TERM at once, and parents reap their children (`timeout`, bash
    subshells, a Gradle daemon and its workers).
  - The builder's self-test does not reach it. Its detached helpers (`while :; do :; done`) fork nothing, so nothing is reaped during
    a walk.
- *On record, this session* (the record holds the last run):
  - (a) A helper that ignores TERM and reaps the `true` children it forks; the tier's bash then exits with no verdict. The supervisor
    died in 11 of 11 runs, and the helper outlived it.
  - (b) A helper whose TERM trap runs a cleanup of 400 short commands, ended by `processes_end` as `run_tier` ends it. The supervisor
    died in 5 of 11 runs. The tier's bash then stayed stopped and never read E.
  - (c) The helper of (a), in a tier that hangs past the limit. The supervisor died in 4 of 5 runs, with no
    `FAILED, wall-clock limit` line.
- *What would hold:*
  - The walk takes every `IOException` of a `/proc` read as "exited". That is `tools/fixed.py`; `run.sh --fixed` passes checks 1 (a),
    (b) and (c).
  - Better still, no exception of the walk ends the supervisor before it has ended the tier's processes and printed a `FAILED` total
    line.
  - This is not R3-N5. That note is the supervisor killed from outside. Here the supervisor's own error is triggered by the tier's
    ordinary processes.

**D2. The walk drops a running process whose main thread has exited** (`scripts/GateSupervisor.java:31` to `34`). Check 2 of `run.sh`.
- *What the text says:*
  - B0: the tier's processes are the supervisor's descendants, "whatever it does".
  - B0: "No process is the tier's, or not, by its name, its command or its session".
  - B0, the end, item 3: every process still running is ended before E.
- *What the code does:*
  - It keeps a descendant only when its stat's state is not `Z`.
  - On Linux, `/proc/<pid>/stat` shows the state of the thread-group leader. A leader that has called `pthread_exit` stays a zombie
    until the group's last thread ends, while the other threads run.
  - Measured here (`tools/leader.py exit`):
    - the stat reads `Z` while the process's CPU grows: utime 147 to 245 ticks in 1 s, and 51 to 72 in 0.3 s;
    - `/proc/<pid>/task` lists two threads, and `Threads:` reads 2;
    - after KILL, only the leader is listed.
  - The walk never signals such a process, so `processes_end` returns 0 with it running.
- *What follows:*
  - E is read while the process runs. Its CPU after E escapes C, and it keeps running past the total line and past the supervisor.
    Check 2 fails on the branch in every run.
  - This is round 2's F9 class: a process of the tier that outlives it, so its work can carry over to a later tier. The subreaper closed
    that class, and this rule of the walk reopens it.
- *Scope:* a program that ends `main` with `pthread_exit` while its worker threads go on, a documented C idiom.
  - None of the project's tools does it today: the `java` launcher runs `main` in a second thread, and bash and Lean are
    single-threaded at that level.
  - B0's form covers it all the same ("whatever it does").
- *What would hold:* a zombie whose task directory lists more than its leader is running. The walk keeps it and signals it (KILL ends
  the whole group), and reaps only a zombie with no thread left (`tools/fixed.py`).
- *The guard, check 3:*
  - The same process with its main thread kept is ended before E, and when orphaned it is ended before the supervisor's line. So
    check 2 fails because of the exited main thread alone.
  - `alive()` counts a `Z` process with a listed thread as running only while its CPU grows. A group that a signal ended lists its last
    thread for a moment while it exits; the first version of the guard read that as running once, on the branch.

### Checked against B0 to B9, and not broken

- **R3-N1.** The walk is `ProcessHandle.current().descendants()`, rooted at the supervisor.
  - Check 3 and the builder's detached and orphan-parent tests show an orphan found and ended.
  - A process that was running before the tier is not a descendant, so it is never ended (the builder's baseline test).
- **B0's order.**
  - At T_0: `EPOCHREALTIME` comes first in the tier's bash (`gate.sh`, top), then `usage_usec`, then the sourced budget file, Q, the
    process check and R_0. All of these come before `gradle-env.sh`'s prelude.
  - At the end: the last step, then the seed (`FAILED` = 0 only), then `processes_end`, then E (`usage_usec`, then the clock), then
    R_end when C > S, then the verdict.
- **B1.** P comes from the log.
  - A reading's p is `min(times, usage_usec over the reading)`.
  - A reading cut off (the sampler killed, the limit) is not in the log.
  - R_end is left out by `b > E`.
  - `cpu_record` parses `times` with builtins, minutes included.
- **B2.**
  - f is the lowest factor in the tier's log.
  - The rest check (over 50 thousandths of a core: factor 1) applies to the boundary readings only.
  - Sampler readings and readings after a timed set are appended to the tier's log, so they can only lower f.
  - R_end is taken on C at E.
- **B3.**
  - Q comes from `cpuset.cpus.effective` (else `online`) and every `cpu.max` up to the namespace root, read with builtins.
  - S is rational until it is rounded down.
  - `cpu.max.burst` is printed when it is not 0. For a missing `cpu.max`, see DN3.
- **B4.**
  - The supervisor keeps L on `System.nanoTime()` from its own start, the strict side.
  - Steps get `/usr/bin/timeout` with L − elapsed.
  - At the limit the supervisor sends TERM, then KILL after K. `run.sh --fixed` (c) prints `FAILED, wall-clock limit` with the helper
    ended.
  - The `exit`, `unbound` and `reading` modes are the builder's tests.
- **B5 and B6.**
  - `budget_verdict` puts FAILED, then the limit, then `C·1000 > S·f`.
  - The fallback judges by W against B, with step windows of B. For the fallback's labels, see DN1.
- **B7.**
  - The probe's hash matches its line (`b70e669c16374321`, run here). It covers `gate-probe.sh`, the two probe files and
    `/opt/java/openjdk/release`.
  - `gate-probe.sh` re-enters itself under `env -i`, and every program it runs has an absolute path.
  - The JVM flags and Lean's `-j1 -M2048` are constants.
  - `probe_check`, `probe_quiet_line`, `probe_factor_milli`, `probe_sum` and `cpu_record` are builtins and arithmetic.
  - The supervisor starts under `env -i` with constant flags. The caller's environment reaches the tier's bash only through
    `export -p`. `BASH_ENV` and imported functions there are the program's start, which B7 leaves out.
- **The quiet CPU.** 1906 ms is the highest of the 15 readings recorded in `docs/notes/cpu-budget.md`, taken at load 15 to 16. A busy
  host's maximum is at or above the quiet CPU, so the factors are lower: the strict side.
- **B9.** For `deep`: the supervisor has no limit, there is no R_0 and no budget, and the process check and the end of the tier's
  processes still run.

### Notes (not findings)

- **DN1. B5's order in the fallback** (`scripts/gate.sh:496` and `497`).
  - In the fallback, a step killed at B (`FALLBACK_OVER`) makes the verdict `FAILED, over budget`. That holds even when another step
    failed, a set was over its cap or the probe failed. B5 puts `FAILED` first.
  - Today's code did the same, the table still shows the failed step, and the containers on record never reach the fallback. No
    fixture.
  - With CPU readings, a step over the limit labels the tier `wall-clock limit` over a failed step. That is not a lenient label.
- **DN2. `processes_end`'s status is ignored** (`scripts/gate.sh:481`).
  - A `SIGCONT` from outside can continue the stopped tier bash before `clean` exists: a process of the tier, or the terminal's job
    control. The tier then reads E with its processes running.
  - The supervisor also stops cleaning, because its `T` test fails, until the bash exits.
  - Failing the tier with the row `processes` when `processes_end` returns non-zero would close it. An honest step does not reach it, so
    no fixture.
- **DN3. A cgroup with no `cpu.max` at an ancestor falls back** (`scripts/gate-budget.sh:45` to `52`).
  - The root cgroup never has a `cpu.max`. So without a private cgroup namespace (`0::/system.slice/...`), `share_read` returns 1 and
    every tier is judged by wall time. Measured with a stand-in tree: rc=1.
  - B3 bounds by each ancestor "whose `cpu.max` quota is a number", so a missing file should bound nothing.
  - This is the strict side, and the containers on record have `0::/`.
- **DN4. The supervisor's start is a Java source launch.**
  - About 1.7 CPU s before T_0 here (measured with a trivial tier), against the 12 to 13 ms the design recorded for a Python
    supervisor. It is outside C, as B0 places it: about 1.4 % of t0's S at Q = 2.
  - Each start also prints javac's preview notes ("uses preview features of Java SE 21") into the tier's output.
  - A precompiled class would remove both. No change is asked.

### Routing

- **Rejected (round 1).** D1 and D2 go to the builder.
  - Both fixes are local to `scripts/GateSupervisor.java`'s walk. `tools/fixed.py` is one way, and `run.sh --fixed` passes on it.
  - The builder's self-test may take checks 1 and 2 as its own.
- DN1 to DN4 go to the builder too. None of them blocks.
- The gate was not run in this step. `run.sh` fails on the branch by design, and the set was measured alone (above). `make t0` runs in
  the commit hook.
- Round 2 reruns `run.sh` on the builder's fix. Its record is `expected/diff-r1.txt`.

## Builder repair: diff review round 2 requested (2026-10-09)

D1: both `/proc` stat reads now tolerate `IOException` when a process is
reaped during the read. D2: a zombie leader with another task stays in the
cleanup signal list; only a zombie with no worker is reaped. Task enumeration
is bounded to two entries and closes its stream. No fixture changed.

The unchanged review `run.sh` passes alone and in the single foreground gate.
`make gate` passed every step: W=1030.1 s, C/f=972.6/2400 CPU s, Q=4, f=1.00,
no cancellation or set over cap. Full output/timings: `docs/runs/M5.md`;
inspection: `docs/notes/cpu-budget-r2.md`. The first full self-test passed all
supervisor/budget checks but failed the existing background-step wall assertion
(196 pass, 1 fail); the unchanged full recheck passed all 197 checks in 119.755 s.
Both self-test results and final T0 are recorded with the gate table.
Final foreground `make t0` passed: W=16.9 s, C/f=11.1/240 CPU s, Q=4, f=1.00.

## Diff review, round 2 (reviewer, 2026-10-09): the builder's repair at `5daa5376`

**Verdict: rejected (round 2).** One finding, D3. D1 and D2 are repaired: round 1's checks pass on the branch, and a new line of check 2
passes too. But the repair of D1 takes every `IOException` of the walk's `/proc` read as "exited". One such exception is thrown for a
process that is running: `Files.readString` decodes UTF-8 and throws `MalformedInputException` on a process name that is not UTF-8. The
walk then drops the process by its name. It is never signalled, `processes_end` returns 0 with it running, and it outlives the total
line and the supervisor.

Round 1's "What would hold" asked for exactly this catch, and `tools/fixed.py` had the same hole. The finding is the reviewer's as much
as the repair's; round 2's `tools/fixed.py` corrects it.

**What was read.**
- `git diff be3fd1ad 5daa5376`: `scripts/GateSupervisor.java` (the repair), `docs/notes/cpu-budget-r2.md`, the request above.
- `git diff main...M5-cpubudget -- scripts/`: `GateSupervisor.java` whole; `gate-budget.sh`'s `processes_check` and
  `processes_end`; `gate.sh`'s start and `run_tier`'s end.
- `docs/notes/plan-change-3.md` section 2: B0, B4 and B7, including "the program's start".

**The property** (as round 1): every process the tier starts ends before E and by T_0 + L, whatever it does. B0: "No process is the
tier's, or not, by its name, its command or its session". The total line comes by T_0 + L + G, and nothing of the tier outlives it
(B4, N11).

**The set.** `tests/fixtures/review/M5-cpubudget/run.sh` gets two additions. The rest of the set is round 1's, and its README has a
round-2 table.
- **Check 2, a second line:** the zombie leader of D2, orphaned when the tier's bash exits with no verdict. It is then the
  supervisor's child, the case where the walk reaps zombies, so the walk must signal it, not take it for one to reap.
  - Branch: passes. Round 1's supervisor: fails (`expected/diff-r2.txt`).
- **Check 4 (D3):** a process whose name is not UTF-8, in three cases:
  - (a) `processes_end` ends it;
  - (b) the tier's bash exits with no verdict;
  - (c) the tier hangs past the limit.
- **`tools/tier.sh`:** two more shapes.
  - `cutname`: `/usr/bin/sleep`, run through a symlink named with 14 ASCII bytes and an `é`;
  - `selfname`: a python3 that writes `m5cb-` and the Latin-1 byte 0xE9 to `/proc/self/comm`, then sleeps.
- **`tools/fixed.py`:** now applies to the repaired supervisor as well as to round 1's.
- **`expected/diff-r2.txt`:** the record.
  - On the branch: 4 checks FAILED, all of them check 4's. Check 1 (a, b twice, c), check 2 (both lines) and check 3 pass.
  - On `--fixed`: all pass.
  - Cost alone: 13.8 CPU s on the branch, 16.4 on `--fixed` (container CPU at host load 20 to 31). This is under the 60 CPU s cap,
    with no wall-clock check, so it is not a timed set.

### Finding

**D3. The walk drops a running process whose name is not UTF-8** (`scripts/GateSupervisor.java:31` and `:40` to `43`). Check 4 of
`run.sh`.
- *What the text says:*
  - B0: the tier's processes are the supervisor's descendants. "No process is the tier's, or not, by its name, its command or its
    session".
  - B0, the end, item 3: every process still running is ended before E.
  - B4: nothing of the tier outlives the total line.
- *What the code does:*
  - `descendants()` reads each descendant's stat with `Files.readString`, which decodes UTF-8 and throws
    `java.nio.charset.MalformedInputException`, a subclass of `IOException`, on bytes that are not UTF-8.
  - The stat holds the process's name (`comm`, at most 15 bytes) between parentheses. The kernel sets it from the basename of the
    file executed, cut to 15 bytes, or the process sets it itself (`/proc/self/comm`, `prctl(PR_SET_NAME)`).
  - The repair's `catch (IOException ignored)` takes the exception as "reaped during the read". The process is neither kept nor
    signalled.
- *Measured here* (`expected/diff-r2.txt`):
  - `Files.readString` of the stat throws `MalformedInputException` for a process named `x\xe9y` (Latin-1). It also throws for
    `/usr/bin/sleep` run through a symlink named `aaaaaaaaaaaaaaé`, whose name the kernel cuts to 15 bytes, the last of them `0xC3`:
    half a character.
  - Check 4 (a): `processes_end` returns 0 with the `cutname` sleep running. E is read, and the sleep outlives the supervisor.
  - Check 4 (b): the `selfname` process outlives the supervisor's `FAILED, no verdict` line.
  - Check 4 (c): the supervisor prints `FAILED, wall-clock limit`, and the sleep is never signalled and outlives it.
  - The guards are check 3's: the same exits with a UTF-8 name pass. On `--fixed` all three cases pass.
- *What follows:*
  - The work of such a process after E escapes C, and it can carry over into a later tier: round 2's F9 class, which the subreaper
    closed, reopened by the name.
  - Before the repair, the same exception killed the supervisor (D1's class). The repair turned a missing total line into a process
    that outlives the tier with a verdict printed.
- *Scope:* any program that a step runs from a file whose name has a non-ASCII character across byte 15, or that renames itself. No
  file in the tree has a non-ASCII name today. B0's form covers the case all the same ("by its name", "whatever it does").
- *What would hold* (`tools/fixed.py`; `run.sh --fixed` passes on it):
  - read each stat as bytes, one char per byte (`Files.readAllBytes`, ISO-8859-1), so that no name can fail the read. That applies
    to the tier bash's stat at `:85` as well;
  - and drop a process only when it is gone. After a failed read, `fixed.py` keeps the process on the list if `/proc/<pid>` is still
    there, so it is signalled and waited for.
  - On any other read error, such as `ENOMEM` in a cgroup at `memory.max`, the strict side holds: the cleanup ends by G with
    `FAILED, wall-clock limit`, not by dropping the process.

### Checked, and not broken

- **D1's repair.** Check 1 passes on the branch: (a) a churning helper after a tier with no verdict, (b) a helper with a TERM trap
  that runs 400 commands, ended by `processes_end` (twice), and (c) the churning helper at the limit.
  - No ESRCH ends the supervisor in any of them.
  - The tier bash's stat read (`:85`) catches `IOException` as well. The tier bash's name is `bash` and can be set only by its own
    process.
- **D2's repair.** `tasks(pid) > 1` keeps a zombie leader with a live thread, and the walk reaps only a zombie with no other task.
  - Check 2 passes in `processes_end`. Its new line passes when the leader is the supervisor's orphan.
  - The `WNOHANG` reap is not tried on a running group. Even if it were, it would return 0, since a group leader is not reapable until
    its last thread ends.
  - `limit(2)` and the closed stream hold for any count. A listing that fails (the group exited) gives 0, and the process is then a
    true zombie.
- **Other exceptions of the main loop.**
  - `Files.createFile(clean)` throws only if `clean` already exists. Only `processes_end`'s request creates it, once (`acknowledged`).
  - The control directory's deletion comes after the tier's verdict, so its exceptions are on the strict side (exit 1).
- **Races of the walk.** `ProcessHandle.descendants()` reads the stats natively, so no name fails it.
  - A child that is reparented during a walk is reached through its parent in the same snapshot, or through the supervisor: the
    parent shows as a zombie until it is reaped.
  - A fork during the walk leaves its parent in the list, so the walk is not empty.
  - Missing a process needs the pid to wrap around inside one snapshot. Not constructed.
- **A TERM handler that respawns.** It forks a new child on each TERM. KILL after K ends it, and the next walk finds any child forked
  just before. Not filed: KILL converges.
- **Exported functions that shadow builtins** (`times`, `read`, `printf`, `exec` in the supervisor's `bash -c`). Such a function
  reaches the tier only through `export -pf`, which B7's "program's start" puts out of scope ("the functions it imports"). Not a
  finding.

### Notes (not findings)

- **DN5. Adopted zombies wait for the end.** Orphans that exit during the tier stay zombies under the supervisor until a cleanup walk:
  the loop reaps only while cleaning. Before the change, `tini` reaped them at once.
  - Measured with a trivial `deep` tier: three `sleep 0.1` orphaned by `bash -c '... & exit 0'` were zombies, with the supervisor as
    their parent, 1 s later. The tier still passed: the supervisor exited 0.
  - A tier that orphans many short processes holds a pid for each until its end, which counts against the cgroup's `pids.max`.
  - The strict side: a fork that fails fails a step. The builder's gates show no sign of it.
  - Reaping adopted zombies on every pass of the loop, as the walk already does at the end, would remove it.
- DN1 to DN4 stand as round 1 wrote them. The builder did not take them up, which is the builder's choice for notes.

### Routing

- **Rejected (round 2).** D3 goes to the builder. The fix is local to the walk's read: read the stat as bytes, and drop only a
  process that is gone (`tools/fixed.py`).
  - The builder's self-test may take check 4 as its own.
  - DN5 is optional.
- **Round 3 is the last** (PLAN §11.8). It reruns `run.sh` on the builder's fix; its record is `expected/diff-r2.txt`.
- The gate was not run in this step: `run.sh` fails on the branch by design, and the set was measured alone (above). `make t0` runs in
  the commit hook.

## Builder repair: diff review round 3 requested (2026-10-09)

D3: both stat reads now use bytes decoded with ISO-8859-1, so an arbitrary
process name cannot fail UTF-8 decoding. Stat and task-directory read errors
retain the process unless its disappearance is confirmed, including when
existence cannot be determined. No fixture changed.

The unchanged review set passes separately and in the single foreground
gate. Every gate step passed: W=1575.2 s, C/f=1010.9/2400 CPU s, Q=4,
f=1.00; nothing cancelled or over cap. The review set used 9.6 CPU s in the
gate. Inspection: `docs/notes/cpu-budget-r3.md`; tables and timings:
`docs/runs/M5.md`.

## Diff review, round 3 (reviewer, 2026-10-09): the builder's repair at `e7abad14` — the last round

**Verdict: approved.** No finding.
- D3 is repaired: check 4 passes in all three cases.
- Rounds 1 and 2's checks pass on the repair: check 1 (a, b twice, c), check 2 (both lines) and check 3.
- Round 3 adds check 5, a guard on the new parse. It passes on the branch and fails on a copy of the supervisor that parses from the
  first `)`.
- Nothing in the diff changes a golden or `docs/promise/**`, and no `assumes` word is new.

**What was read.**
- `git diff 58faa817 e7abad14`: `scripts/GateSupervisor.java` (the repair), `docs/notes/cpu-budget-r3.md`, the request above.
- `scripts/GateSupervisor.java` whole at `e7abad14`.
- `scripts/gate-budget.sh`: `processes_check` and `processes_end`. Its one stat read is of its own `sleep`, so no name of the tier's
  reaches it.
- `git diff main...HEAD --stat`, for the rules of rejection.

**The property** (as rounds 1 and 2):
- Every process the tier starts ends before E and by T_0 + L, whatever it does.
- B0: "No process is the tier's, or not, by its name, its command or its session".
- The total line comes by T_0 + L + G, and nothing of the tier outlives it (B4, N11).

**The set.** `tests/fixtures/review/M5-cpubudget/run.sh` gets check 5. The rest of the set is as round 2 left it, and its README has a
round-3 table.
- **Check 5 (round 3's guard):**
  - The shape: a process that names itself `m5cb) Z 1 ` through `/proc/self/comm`.
  - Read from the first `)`, its stat says a zombie whose parent is 1. A walk that parsed from there would neither keep it nor reap
    it.
  - It runs in two cases: (a) `processes_end` ends it; (b) the tier's bash exits with no verdict.
  - Branch: passes. The plant (`indexOf` for `lastIndexOf` in the walk, in a scratch root) fails three lines:
    - (a) the process runs at E;
    - (a) and (b): it outlives the supervisor.
- **`tools/tier.sh`:** one more shape, `parenname`.
- **`tools/fixed.py`:** round 3's supervisor has all three corrections, so `fixed.py` writes it unchanged. `--fixed` therefore runs the
  branch.
- **`expected/diff-r3.txt`:** the record: the branch (all pass), the plant (3 FAILED) and `fixed.py` (identical).
- **Cost alone:** 18.8 CPU s on the branch, as container CPU at host load 9 to 16. That is under the 60 CPU s cap. The set has no
  wall-clock check of its own, so it is not a timed set.

### Checked, and not broken

- **The byte read.** Both stat reads decode the file as ISO-8859-1, one char per byte, so no name can fail the decode.
  - Check 4 shows this: the cut `é` (a trailing 0xC3) and the Latin-1 byte 0xE9, at the end, with no verdict and at the limit.
- **The parse.** The kernel writes `) ` after the name, and no field after it holds a `)`. So `lastIndexOf(')')` finds the kernel's own
  parenthesis whatever the name holds. Check 5 pins this.
- **A read error keeps the process.** A failed stat read drops the process only when `Files.notExists(/proc/<pid>)` holds, which needs
  `ENOENT`. Any other outcome keeps it, so it is signalled and waited for, up to G and `FAILED, wall-clock limit`: the strict side.
  - A child reaped during the read still leaves the walk: its `/proc/<pid>` is gone. Check 1 (a) ends at K (wall 5.3 s), not at G,
    so the cleanup does not stall on reaped processes.
  - A read error on a live process's stat was not constructed. `/proc/<pid>/stat` is mode 0444 for every process here, the
    supervisor's uid is the tier's, and `ENOMEM` needs the cgroup at `memory.max`.
- **A kept pid that is reused.** A pid kept after a failed read may be reused by a process outside the tier. `ProcessHandle`'s
  signal checks the start time, so the outside process is not signalled. The next walk no longer lists the pid, so the cleanup costs
  one more pass at most. Not constructed: it needs the pids to wrap.
- **`tasks()` on an error.** It returns 2 only while `/proc/<pid>` may exist.
  - A true zombie whose task directory cannot be listed would be kept, not reaped, until G: the strict side.
  - The kernel lists a zombie leader's task directory until it is reaped (round 1: after KILL, the leader alone is listed). So no
    honest tier gets there.
- **The tier bash's stat** (`:102`). On a read error, `request` is false for that pass only. The loop reads it again 20 ms later, so a
  passing error delays the acknowledgement and cannot skip it.

### Notes

- DN1 to DN5 stand as rounds 1 and 2 wrote them. The builder did not take them up, which is the builder's choice for notes.

### Routing

- **Approved.** The builder's steps 1 to 3 hold B0 to B9 as far as the checks here reach. Next come the person's wording for
  `plan-change-3.md` sections 4 and 5 on this branch, then `ops/finish M5-cpubudget`.
- The reviewer did not run the gate.
  - The builder's single gate at `e7abad14` passed every step, with this set at 9.6 CPU s.
  - With check 5 the set measures 18.8 CPU s alone.
  - The merge gate runs it again. `make t0` runs in the commit hook.
