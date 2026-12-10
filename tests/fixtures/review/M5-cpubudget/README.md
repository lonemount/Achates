# Review set M5-cpubudget: reviewer step 0 (rounds 1 to 3)

Probes of the design of `docs/notes/plan-change-3.md`, section 2: a tier's time budget judged by the container's CPU over the probe's load
factor. Round 1 attacked revision 1 (B1 to B9) with `probes.sh` and `tools/rule.py`; round 2 attacked revision 2 (B0 to B9) with
`probes2.sh` and `tools/rule2.py`; round 3, the last (PLAN §11.8), attacked revision 3 (B0 to B9) with `tools/rule3.py` and
`tools/subreaper.sh`. Each round's files are its record and are not changed by a later round. The verdict, the findings and what each
probe showed are in `docs/reviews/M5-cpubudget.md`.

**A gate set since the diff review.** Step 0's probes (rounds 1 to 3) read this container, its cgroup and the host's load, not the
tree, and `run.sh` does not run them. `run.sh` is the reviewer step on the builder's diff (section "Diff review, round 1" at the end).
Until then the directory had no `run.sh`, and the paragraphs below, each round's, say so.

| File | What it is |
|---|---|
| `probes.sh <mode> [root]` | one mode per question of the note's section 6; `all` runs them in order, once, on a quiet host (about 120 CPU s) |
| `tools/rule.py` | the closed form B1 to B6, read from the text alone, and its verdict on the step's scenarios, fed with what `probes.sh` measured |
| `tools/Burn.java` | a JVM load for `probes.sh self` (a helper, not a fixture) |
| `expected/step0.txt` | the output of `probes.sh all` in this session: a record, not a pin (it reads the host) |
| `expected/session-readings.txt` | the readings taken earlier in the session by hand, with the same commands, verbatim |

| Mode | Question of section 6 | What it reads |
|---|---|---|
| `q` | 1, 4, 6 | B3's Q: `cpu.max`, `cpuset.cpus.effective`, and what `nproc` prints under `OMP_NUM_THREADS`, `OMP_THREAD_LIMIT`, an exported function, a PATH entry and `taskset` |
| `escape` | 2, 4 | the cgroup mount, the writes and the user namespace that would raise Q or move a process out of C; a detached process started before a window |
| `ptimes` | 2 | P: the probe's CPU by `times` against `usage_usec` over the same reading |
| `self [n]` | 1, 3 | the probe alone, and beside the container's own load (four one-thread JVMs; two shell loops), interleaved, n rounds |
| `env` | 6 | the probe's CPU under `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`; its Lean part alone |
| `hang` | 5 (L) | today's `scripts/gate.sh`, sourced: a timed set over its cap and a reading after it that stops making progress |
| `rule` | 1, 3, 5 | `tools/rule.py` on the readings above |

Scratch goes to `build/rvcpu-<pid>/` (a new directory each run).

**Round 2** (revision 2, B0 to B9; the findings F7 to F9 and notes N5 to N11 are in the review, step 0, round 2):

| File | What it is |
|---|---|
| `probes2.sh <mode> [root] [rounds]` | one mode per attack on section 6's questions for round 2; `all` runs `q cores path benv orphan elan rule2` once (about 80 CPU s) |
| `tools/rule2.py` | revision 2 (B0 to B6) read from the text alone; its verdicts on round 1's scenarios (the table after B9) and on round 2's |
| `tools/probe-b7.sh` | a prototype of `gate-probe.sh` as B7 describes it (each command under `/usr/bin/env -i` with constants); a helper |
| `tools/burn-env.sh`, `tools/detach.sh`, `tools/orphan-body.sh` | a `BASH_ENV` file that works only in the probe; a step that detaches its work; helpers |
| `expected/step0-r2.txt` | `probes2.sh all`, `probes2.sh cores . 6` and `rule2.py` on the quiet series, in this session: a record, not a pin |
| `expected/session-readings-r2.txt` | the readings taken earlier in the session (the quiet `cores` series, `mem`, first forms), verbatim |

| Mode | Question of section 6, round 2 | What it reads |
|---|---|---|
| `q` | d | B3 as written, in bash alone: Q and S under `OMP_NUM_THREADS`, an exported `nproc`, an `nproc` on PATH, `taskset -c 0` |
| `cores [n]` | a, d | the probe under the JVM view of 1, 2 and 4 cores (`-XX:ActiveProcessorCount` in `JAVA_TOOL_OPTIONS`) and under `taskset -c 0`, interleaved (F8) |
| `path` | d | today's `probe_factor_milli`, `cpu_record`, `probe_file_hash` and `probe_cpu_ms` (B1, B2 name them) with an `awk`, `sed` or `bash` first on PATH (F7) |
| `benv [n]` | a, d | B7's prototype probe with and without `BASH_ENV`, and B2's rest over each reading (F7) |
| `orphan` | b, c | a step that detaches its work, under today's `run_tier` and under one `timeout` as B4 suggests (F9) |
| `elan` | d | a private `ELAN_HOME` whose `settings.toml` overrides the toolchain under B7's constants; the Lean part per toolchain (N9); never writes `/cache/elan` |
| `mem [n]` | a | the probe with the container's page cache at `memory.max` and dropped; writes and deletes a 7.6 GB file under `build/` (not in `all`) |
| `rule2` | f | `tools/rule2.py` on the readings above |

Scratch goes to `build/rvcpu2-<pid>/`.

**Round 3** (revision 3, B0 to B9, the last round; the findings-free verdict and the notes R3-N1 to R3-N5 are in the review, step 0,
round 3). There is still no `run.sh`: the probes read the container and the kernel, not the tree. Round 2's `probes2.sh`/`rule2.py`
are unchanged (they encode revision 2's rule and reproduce round 2's findings).

| File | What it is |
|---|---|
| `tools/rule3.py` | revision 3 (B0 to B9) read from the text alone; it reproduces the table after B9 (revision 3's column) and round 1's scenarios — 17 checks, no measured input needed |
| `tools/subreaper.sh` | F9's mechanic in this container: a step orphans a sleeper; with the supervisor it reparents to the supervisor and the walk from the supervisor finds it (the walk from the tier bash misses it); with no supervisor it reparents to PID 1 (tini) |
| `expected/step0-r3.txt` | `rule3.py`, `subreaper.sh`, the JVM-flag check (F8) and the locale check (Q1) in this session: a record, not a pin (the pids and loads change) |

| Check | Question of section 6, round 3 | What it shows |
|---|---|---|
| `python3 tools/rule3.py` | the fifth, f | revision 3's rule gives the table-after-B9 verdicts and keeps round 1's |
| `bash tools/subreaper.sh` | the third, fourth | the subreaper keeps a detached orphan as the supervisor's descendant; the walk must root at the supervisor, not the tier bash |
| the JVM-flag lines of `step0-r3.txt` | the second | `-XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC` pins the JVM's view against the caller's CPU mask |
| the locale lines of `step0-r3.txt` | the first | `times` is period-radix whatever `LC_NUMERIC`, and no comma-decimal locale is installed; the locale is no soundness hole |

## Diff review, round 1 (the builder's steps 1 to 3, `52133e3e`)

The verdict and findings D1 and D2 (D for the diff: step 0 used F1 to F9) are in the review, "Diff review, round 1". `run.sh [--fixed]
[<root>]` runs the branch's `scripts/GateSupervisor.java`, compiled once and started as `scripts/gate-supervise.sh` starts it, on a tier
whose step leaves one helper in a session of its own. It checks B0, B4 and N11 of revision 3: every process the tier starts ends before E;
the total line comes whatever ends the tier; nothing of the tier outlives it. About 15 to 27 CPU s alone on a supervisor that holds the
property; no wall-clock check of its own, so it is not a timed set. What it reads is in `reads`.

| File | What it is |
|---|---|
| `run.sh` | checks 1 (the walk, D1: shapes a, b twice, c), 2 (a running zombie leader, D2) and 3 (the guard: the same process with its main thread kept); `--fixed` runs them on `tools/fixed.py`'s copy of the supervisor, where they pass |
| `reads` | `scripts/GateSupervisor.java` and `scripts/gate-budget.sh` |
| `tools/tier.sh` | the tier's bash (a helper): sources the branch's `scripts/gate-budget.sh`; leaves a helper of a shape (`churn`, `cleanup`, `leader`, `plain`) and ends as a mode says (`exit`, `hang`, `end`: `processes_end`, then E) |
| `tools/leader.py` | a process that burns CPU in a second thread; `exit` ends its main thread with `pthread_exit` (its stat then reads Z), `keep` does not (a helper) |
| `tools/fixed.py` | writes a copy of the supervisor with the two corrections the findings ask for (an `IOException` of the walk is "exited"; a zombie with a live thread runs); `--fixed` only |
| `expected/diff-r1.txt` | `run.sh` on the branch, then `run.sh --fixed`, in this session: a record, not a pin (which runs of check 1 (b) race changes) |

## Diff review, round 2 (the builder's repair, `5daa5376`)

The verdict and finding D3 are in the review, "Diff review, round 2". Round 1's checks pass on the repair. Round 2 adds to `run.sh`:
- check 2, a second line: the zombie leader of D2 orphaned when the tier's bash exits with no verdict. It is then the supervisor's
  child, whose zombies the walk reaps, so it must be signalled, not taken for a zombie (fails on round 1's supervisor, passes on the
  repair);
- check 4 (D3): a process whose name (comm) is not UTF-8, as `processes_end` ends it, when the tier's bash exits with no verdict, and
  at the limit. The walk's `Files.readString` throws `MalformedInputException`, an `IOException`, which the repair takes as "exited".

| File | What it is |
|---|---|
| `run.sh` | as round 1, with check 2's orphaned line and check 4 (D3: shapes a, b, c) |
| `tools/tier.sh` | two more shapes: `cutname` (`sleep` run by a name of 14 ASCII bytes and an `é`, which the kernel cuts to 15 bytes) and `selfname` (a process that names itself `m5cb-` and the Latin-1 byte 0xE9 through `/proc/self/comm`) |
| `tools/fixed.py` | now also applies to the repaired supervisor: each stat read as bytes, one char per byte (ISO-8859-1), and a read that fails while `/proc/<pid>` is still there keeps the process on the walk's list; round 1's edits apply only to round 1's supervisor |
| `expected/diff-r2.txt` | `run.sh` on the branch (4 checks FAILED), `run.sh --fixed` (all pass), check 2 on round 1's supervisor, and the read itself: a record, not a pin |

Cost: 13.8 CPU s on the branch, 16.4 on `--fixed` (the container's CPU over the run, at host load 20 to 31). Still no wall-clock check
of its own, so it is not a timed set.

## Diff review, round 3 (the builder's repair, `e7abad14`; the last round)

The verdict is in the review, "Diff review, round 3": approved. Every check of rounds 1 and 2 passes on the repair. Round 3 adds to
`run.sh`:
- check 5, a guard on round 3's parse: a process that names itself `m5cb) Z 1 `. Read from the first `)`, its stat says a zombie whose
  parent is 1, so a walk that parsed from there would neither keep it nor reap it. Read from the last `)`, the kernel's own, it says S.
  It runs in two cases: (a) `processes_end` ends it; (b) the tier's bash exits with no verdict. It passes on the branch, and it fails
  on a copy of the supervisor that parses from the first `)`.

| File | What it is |
|---|---|
| `run.sh` | as round 2, with check 5 (shapes a, b) |
| `tools/tier.sh` | one more shape: `parenname` (a process that names itself `m5cb) Z 1 ` through `/proc/self/comm`) |
| `tools/fixed.py` | on round 3's supervisor, which has all three corrections, it writes the supervisor unchanged |
| `expected/diff-r3.txt` | a record, not a pin: `run.sh` on the branch (all pass), `run.sh` on the plant (check 5 FAILED, three lines) and `fixed.py` on the branch (identical) |

Cost alone: 18.8 CPU s on the branch, as the container's CPU over the run at host load 9 to 16. That is under the 60 CPU s cap.
The set still has no wall-clock check of its own, so it is not a timed set.

## M5-cpubudget-f1, the reviewer step (the builder's `4ea6a698`)

The verdict and findings F1 and F2 are in `docs/reviews/M5-cpubudget-f1.md`. The task (`plan/M5-tasks.md`, "M5-cpubudget-f1", TL1 to
TL4): every row is a record when decided, and the supervisor prints the table and the total line from the records at every end. This
round adds checks 6 to 9 to `run.sh`; checks 0 to 5 are unchanged and pass.

- **6, the limit.** `tools/limit.sh` is a tier's bash that sources the branch's `scripts/gate.sh` and runs its own `run_tier` on a
  stand-in of `tier_gate`: the gate's step names in its order, through the gate's `step`, `memo_step`, `bg_begin`, `bg_end`, `q_add`,
  `q_run` and `skip`, with stand-in commands (and the probe's reading a constant). When the limit comes, there are finished,
  memoized and skipped rows, a collected and an uncollected pool step, a pool memo hit, `gradle build` started and burning CPU, and
  queued steps; and bash is in one state of eight: a foreground step's subshell, a pipeline, `wait`, a RETURN trap, a command
  substitution, `q_run`'s poll, stopped in `processes_end`, or (no verdict) gone on an unbound variable. The table must show each row
  once, as TL3 says, in the order bash decided them, the probe's reading, a total line with the host's load by T_0 + L + G, and no
  shell error. The supervisor's self-test limit (2 s) is shorter than the stand-in's setup on a loaded host (measured at load 23:
  the limit came during the setup), so check 6 runs a copy of the branch's supervisor whose self-test literal reads 15: the copy
  differs in that line alone, or the check fails. A run whose bash did not reach its state before the limit runs again (three runs).
- **7, the normal end.** `tools/limit.sh normal`: the clock, the container's CPU, each step's CPU and the probe's readings are
  constants, so the tier's whole output is a function of the code. It must equal `expected/normal-main.txt`, the same tier run on
  main (`3f825762`) with main's `gate.sh`, `gate-budget.sh` and supervisor. A `Terminated` line (bash's notice when `bg_cleanup` ends
  the probe's sampler, a race of both versions) is left out.
- **8, F1.** The branch's real `gate.sh` prelude, in a copy of the files it reads whose probe hash is wrong: the prelude decides the
  row `probe FAILED` (INIT_FAILURE), and the tier then ends with no verdict (`--supervisor-test` is not a tier that gate.sh runs). The
  row must be in the table; on the branch it lives only in bash's memory until `run_tier`.
- **9, F2.** The real `gate.sh t0`, in a copy whose committed quiet CPU of the probe is not a number (`1,906`; an empty field, which
  `read` with a tab as IFS skips, so that the hash is read as the quiet CPU). main prints the table with `probe FAILED` and the total
  line; the branch's renderer parses the quiet CPU at every end and dies (`NumberFormatException`), with no total line.

| File | What it is |
|---|---|
| `run.sh` | checks 0 to 5 as before; 6 to 9 above (8 (b), (c) and 10 from round 2, below); `--fixed` also applies `tools/fixed-prelude.py` to the copies of checks 8 to 10 |
| `reads` | now also `scripts/gate.sh` and what it sources and reads, and the probe's files (checks 8 and 9 copy them) |
| `tools/limit.sh` | the tier's bash of checks 6 and 7 (a helper); its modes are listed at its top |
| `tools/fixed.py` | on M5-cpubudget-f1's supervisor: reads a quiet CPU that is not a long as 0 (F2), at both places it is parsed (F3, round 2) |
| `tools/fixed-prelude.py` | writes a gate.sh whose prelude records the row it decides, in place of `run_tier`'s `add_row` of INIT_FAILURE (F1); copies b74249ba's gate.sh, which does so, unchanged |
| `tools/wrap.sh` | round 2, check 8 (b) and (c): a bash between the supervisor and gate.sh, so that gate.sh's real processes check fails (a helper) |
| `expected/normal-main.txt` | a pin: check 7's tier on main. A change of the table's format, by intent, is a reason to pin it again (on the reviewer) |
| `expected/diff-f1.txt` | a record, not a pin: `run.sh` on the branch (checks 8 and 9 FAILED), `--fixed` (all pass), and on main's scripts (check 6 FAILED in every mode, 8 FAILED, 9 passes) |
| `expected/diff-f1-r2.txt` | round 2's record: `run.sh` on b74249ba (check 10 FAILED, the rest pass), `--fixed` (all pass), check 8 (c)'s tier on main, the F3 prototype |
| `expected/diff-f1-r3.txt` | round 3's record: `run.sh` on b966ef87 and `--fixed` (all pass), check 10 on b74249ba's scripts and check 6 on main's (FAILED), the 2^64 probe |

Cost alone: about 25 container CPU s and 230 s of wall (most of it check 6 asleep until each limit), at host load 31 to 41. Under the
60 CPU s cap. Check 6's runs wait for a 15 s limit and need bash to reach its state first; three runs of each allow a loaded host.

## M5-cpubudget-f1, reviewer step round 2 (2026-10-10, on the builder's `b74249ba`)

The verdict is in `docs/reviews/M5-cpubudget-f1.md`, "Reviewer step, round 2". The builder's repairs: the prelude records
`processes FAILED` / `probe FAILED` with the `printf` builtin when it decides it, and `run_tier` no longer adds it (F1); the renderer
reads the META quiet CPU in a `try`, as 0 when it is not a long, where it prints the probe readings (F2). Checks 0 to 9 pass on it.

- **8 (b) and (c), the other row of F1.** `tools/wrap.sh` sits between the supervisor and the real `gate.sh` (run as its child), so
  the orphan of gate.sh's processes check is adopted by the supervisor, not by gate.sh's parent: the real processes check fails and
  the prelude decides `processes FAILED`. (b) `--supervisor-test` (no verdict), (c) `t0` (run_tier ends it). Each table has the row
  once. Pass on the branch (and (c)'s table is main's, but for timings: `expected/diff-f1-r2.txt`).
- **10, F3.** The renderer parses the same META field a second time, for the factor of a set with a cap that ended and was not
  collected before an abnormal end, outside the `try`. A committed quiet CPU of 2^63 (`9223372036854775808`) passes gate.sh's own
  `probe_check` (the pattern `^[1-9][0-9]*$` and the probe files' hash; run.sh checks this first) and bash's arithmetic (it reads
  it as a negative number, so each factor is 1.00), but is no Java `long`. `tools/limit.sh caplimit` / `capunbound`, in a copy
  with that line: a review set with the review cap waits for the reading of the sampler that its start starts, ends, and bash
  waits for it as `bg_wait` does (no row); then the limit comes (check 6's 15 s copy), or bash exits on an unbound variable. The
  set's row, with a factor, and the total line must come by T_0 + L + G. On the branch: `NumberFormatException` at the capped row's
  factor, no total line, the control directory left. `--fixed` passes.
- `tools/limit.sh`'s prelude now records `probe FAILED` as gate.sh's does (it never fails there: the probe's reading is a constant).
  In the cap modes `probe_check` is gate.sh's own.

Cost alone: 27.4 container CPU s on the branch (286 s of wall) and 31 on `--fixed` (293 s), at host load 25 to 42. Under the
60 CPU s cap. 8 (b) runs on check 6's 15 s copy of the supervisor: at load 44 the 2 s limit came before the prelude ended in two runs
of three. Its power: on round 1's scripts (4ea6a698) the table has no `processes` row (`expected/diff-f1-r2.txt`, section 5).

## M5-cpubudget-f1, reviewer step round 3 (2026-10-10, on the builder's `b966ef87`; the last round)

The verdict is in `docs/reviews/M5-cpubudget-f1.md`, "Reviewer step, round 3": approved. The builder's repair of F3: `Table.render`
parses the META quiet CPU once, in a `try`, before any row, and uses that value for the capped rows' factor and the readings' header.
Checks 0 to 10 pass on it, and `--fixed` too (`tools/fixed.py` now writes this supervisor unchanged).

- **Check 6 `unbound` and check 10 `capunbound` run the branch's own supervisor as the `t0` tier** (L = 180 s), not check 6's 15 s
  copy. In the builder's first gate of round 3 (load 40), bash reached its planted exit near 15 s, the supervisor's cleanup after the
  exit crossed the copy's limit, and the supervisor then reported `FAILED, wall-clock limit`, as main's precedence does (limit before
  no verdict). Those modes are about the no-verdict end, so a limit they never meant to reach no longer comes. `tools/limit.sh` does
  not read the tier's name. Both still fail where they did: `unbound` on main's scripts (17 lines), `capunbound` on `b74249ba`
  (`expected/diff-f1-r3.txt`, sections 3 and 4).
- `expected/diff-f1-r3.txt` is the round's record: the branch, `--fixed`, the two power runs, and a probe of a quiet CPU of 2^64
  through the real `gate.sh t0` (bash divides by 0, drops the rest of the prelude, and the supervisor prints `FAILED, no verdict`).

Cost alone: 26.8 CPU s on the branch (232 s of wall, load 19 to 36), 36.7 on `--fixed` (177 s, load 9 to 15). Under the 60 CPU s
cap; not timed.

**Since M5-T10b's port to main** (reviewer, 2026-10-11, the merge `0f305126`): `scripts/review-reads.sh` sources
`scripts/review-loaded.sh` (M5-T10b's reducer), so `copy_root` copies it with the other files gate.sh reads, and `reads` declares it.
Without it, checks 8 to 10 fail on the merged tree on bash's `review-loaded.sh: No such file or directory` (7 checks), not on the
table. No expected file changes: check 7's output equals `expected/normal-main.txt` on the merged tree.

## M5-T10b, F5's repair: the gate form (reviewer, 2026-10-11)

The verdict is in `docs/reviews/M5-T10b.md`, "F5's repair, the reviewer's round". In M5-T10b's step-2 gate this set ran last, as a
timed set, and read 87.1 judged CPU s (OVER CAP, f 1.00, no throttling) with every check passing; 43 to 47 alone. Not the cores
(46.9 alone on four, 41.9 beside review/M5-T10b, 44.9 beside a busy loop) and not the port or F4's repair (no check changed). Each
supervisor run walks all of /proc through `ProcessHandle` (5 times a second for its accounting, 50 in its cleanup) for a fixed wall
time, so the set's CPU grows with the processes in the container's PID namespace. The gate's supervisor reaps an adopted process
only in its cleanup at the tier's end, so a gate's last stage runs beside the zombies of the whole gate. Beside 2,000 zombies the
set read 107.0; in gate.sh's own timed stage after a step that left 1,500 orphans, 89.7, OVER CAP (`expected/f5r-record.txt`).

- **`run.sh` (the gate) runs every check with one long supervised form each.** 1 (a) and the first run of (b); 2 to 5; check 6's
  `foreground` and `unbound`; 7 to 9; check 10's `capunbound`. **`run.sh --deep`** (the deep tier runs it, not under the cap) adds
  1 (b)'s second run and 1 (c), check 6's `pipeline`, `wait`, `return`, `substitution`, `poll` and `stopped`, and check 10's
  `caplimit`. No check, comparison or `reads` line is removed; the supervised wall time of the gate form is about 35 s, not 154.
- Cost of the gate form: 17.4 CPU s alone (two CPUs), 21.2 in gate.sh's own timed stage, 32.2 to 37.2 there after 1,500 adopted
  orphans. Its slope is about a quarter of the old form's, so it stays under the cap up to about 5,000 adopted processes.
  `--deep`: all checks pass, 27.1 CPU s alone. `--prove-reads M5-cpubudget` passes.
- **`tools/orphans.sh <n> <set>...`** (with `tools/orphans-tier.sh` and `tools/orphans.py`; not run by `run.sh`) is the program of
  the gate-side cause (F6 of the review, for the builder): the branch's real supervisor on gate.sh's prelude, a step that leaves
  `<n>` short-lived orphans, then gate.sh's own timed stage on the named sets, with a census of /proc before and after.
- `expected/f5r-record.txt`: the readings above, per check, and review/M5-T10b's beside them.

## M5-cpubudget-f3: the supervisor reaps what it adopts (reviewer, 2026-10-11)

The verdict is `docs/reviews/M5-cpubudget-f3.md`. The property (decision "M5-cpubudget-f2", Z1 to Z4): the supervisor reaps each
process it adopts at the first sample after the process's thread group has ended, by its pid, never the tier's bash, after the
daemon row's last reading of it; so no zombie of the supervisor stays, whatever way a process came to it, and its own CPU does not
grow with the processes that have ended; the judged total, the step rows, the tier's exit code and its ends are what they were.
`run.sh` runs `tools/reap.sh` after check 10, on the supervisor it compiled (`--fixed`: tools/fixed.py's copy, which is the branch's
supervisor unchanged here).

| File | What it is |
|---|---|
| `tools/reap.sh [--deep] [--only <n>] <root> <classes>` | checks 11 to 14 (15 and 16 with `--deep`); its header says each. `--only` is for power runs on planted supervisors |
| `tools/reap-tier.sh` | the tier's bash for them (a helper): sources `scripts/gate-budget.sh` as `tools/tier.sh` does; modes `census`, `exit37`, `noverdict`, `hang`, `churn` |
| `tools/reap.py` | the processes (a helper): `burst <n>` orphans that end over 300 ms, `late` (zombies adopted a second after they ended), `twice` (through a nested child subreaper), `hold` (a live parent's zombies), `daemon` and `leader` (Gradle daemons by their arguments; `leader`'s main thread leaves first), `churn <s> <rate>` |
| `tools/stopreaper.py <out> <command>...` | check 13: runs the supervisor as its child and stops, with ptrace, the JDK thread that waits for the tier's bash ("process reaper"), so the bash stays a zombie that the samples see; then lets it go and exits with the supervisor's code |
| `tools/orphans.sh <n> sleep:<s>` | the program of F6 with a stand-in stage (one step that sleeps), for check 15; `orphans-tier.sh` runs it |
| `expected/diff-f3.txt` | this round's runs, the plants and what each fails, the probes: a record, not a pin |

| Check | Clause | Planted supervisors it fails on |
|---|---|---|
| 11 | Z1, Z4 (a) at n = 1,500: none of the supervisor's zombies a second after the last of 1,500 orphans, 20 late zombies and a twice-re-parented zombie and process have ended; a live parent's zombies and a running zombie leader kept; a second after those end, none | main's; reap only a pid seen running; one reap per sample; a blocking waitpid |
| 12 | Z2, Z4 (c): the daemon row at the end of cleanup holds at least the CPU three daemons read of themselves at their end | reap before the reading; no reading of a zombie; waitpid(-1) |
| 13 | Z1 "never the tier's bash", Z4 (d): with the JDK's waiting thread stopped, the bash that exits 37 stays a zombie for a second, and the supervisor exits 37 | no exclusion of the tier's pid; waitpid(-1) (both exit 0) |
| 14 | Z4 (e): `FAILED, no verdict` and `FAILED, wall-clock limit`, non-zero, just after 200 orphans; nothing left running | (none of the plants: the ends do not depend on the reap) |
| 15 (`--deep`) | Z4 (b): `orphans.sh 1500 sleep:40` exceeds `orphans.sh 0 sleep:40` by at most 1 CPU s of the supervisor's own; no zombie after | main's: +21.95 CPU s, 1,503 zombies |
| 16 (`--deep`) | a long tier: 1,800 orphans over 120 s; at most 100 of the supervisor's zombies at each 30 s reading, and its CPU from 90 to 120 s at most 1 CPU s over that from 30 to 60 s | main's: 1,800 zombies, 9.8 to 14.8 CPU s per 30 s |

Not caught, by construction: dropping the task count (`tasks(pid) == 1`) changes nothing, since the kernel does not let a parent
reap a thread-group leader whose other threads run (`wait_consider_task`, `delay_group_leader`): check 11's leader stays `Z 2` until
its thread ends. Check 13 needs ptrace of a child (the yama scope 1 here; the perimeter profiles of `containers/` allow it: seccomp
from kernel 4.8, AppArmor `ptrace (trace,tracedby,...)` within the profile).

Cost alone, four cores, quiet host: the gate form 35.0 CPU s (48.7 s of wall), of which checks 11 to 14 are 8.8; in gate.sh's own
timed stage (`tools/orphans.sh 0|1500 M5-cpubudget`) 33.9 to 36.2 at both n; `--deep` 95.3 (375 s of wall); `--prove-reads
M5-cpubudget` passes. Check 15 reads the supervisor's process CPU, which holds its JIT threads: at a quiet host its pairs differ by
-0.25 to +0.58 CPU s; with this set as the stage (`orphans.sh <n> M5-cpubudget`, whose own check 11 starts 1,500 processes) one
pair of three read +1.28.

## C1-host-probe: checks 6 and 7 plant their own quiet CPU (reviewer, 2026-10-15)

The repair of triage's entry of 2026-10-15 (`STATUS.md`, "Failures under triage", C1-host-probe at `c5099f18`). `tools/limit.sh`
reads the probe at a fixed 2287 ms, and check 6's assertions (`f=1.19`, `quiet CPU 1.9`, `factor 1.19`) and check 7's
`expected/normal-main.txt` were written for OLD's committed quiet CPU, 1906 ms. gate.sh reads the quiet CPU from the committed
`scripts/gate-costs.tsv` of the root it runs in (`span_start`'s META line, then `table_meta`'s and `probe_quiet_line`'s), and
`tools/limit.sh` ran in the repository root itself, so the set tested the host's calibration as well as the arithmetic. With NEW's
847 committed (C1-host-probe, `ed1ae158`), checks 6 (`foreground`, `unbound`: total line and probe table) and 7 failed with every
other check passing.

The property the checks keep: given the quiet CPU committed in the tsv line and the probe's reading, the table and the total line
show factor = reading × 1000 / quiet CPU (truncated, at least 1.00), the quiet CPU in seconds, and judged CPU = CPU / factor, in
the rows and order main prints them.

- **Checks 6 and 7 (a) run in a copy** (`calib_root`): `copy_root`'s files of the root's own scripts (`copy_root <dir> own`: never
  `--fixed`'s prelude, which `tools/limit.sh` does not run), with the line `probe quiet cpu<TAB>1906<TAB><hash>`, the hash as
  gate.sh's `probe_program --hash` prints it in the copy. gate.sh's own `probe_check` must accept the line, or the checks fail. gate.sh's
  `cd` makes the copy the tier's directory, so every read of the tsv is the copy's. So the fixed reading (factor 1.19, quiet CPU 1.9)
  and `expected/normal-main.txt` mean what they meant on OLD, byte for byte, whatever the root commits. The same form checks 8 to 10
  already used (`copy_root` + `plant`); those two functions moved above check 6, unchanged but for `own`.
- **Check 7 (b), new: the same tier at 847 ms** (factor 2.70, quiet CPU 0.8), against `expected/normal-main-847.txt`. That is the
  output of main `3f825762`'s `gate.sh`, `gate-budget.sh` and supervisor at that value, the same provenance as `normal-main.txt`.
  It differs from it in five lines only: the capped row's factor/judged (1.19/1.0 → 2.70/0.4), the probe header (1.9 → 0.8), the two
  readings' factor (1.19 → 2.70) and the total's f/judged (1.19/25.0 → 2.70/11.1). By hand: 2287000/1906 = 1199 → 1.19,
  1234000/1199 = 1029 → 1.0, 30000000/1199 = 25020 → 25.0; 2287000/847 = 2700 → 2.70, 1234000/2700 = 457 → 0.4,
  30000000/2700 = 11111 → 11.1. The branch's scripts give the same bytes at both values, and main's `3f825762` with this round's
  `tools/limit.sh` reproduces `normal-main.txt` at 1906. Why a second value: with one planted value, a quiet CPU fixed in the code at
  that value (in place of the committed line's) passes. On OLD the old set could not see the quiet CPU fixed at 1906 in the code
  (plant F below), the error that a host move brings out. Two values catch any constant.
- Nothing is loosened. Check 6's regexes and `normal-main.txt` are unchanged; no assertion reads the root's committed value. Checks 8 to
  10 plant their lines as before; check 8 still copies the root's value with a wrong hash, which fails at any value.

Power (scratch roots under `/var/tmp`: HEAD's `scripts/`, one plant, the set's `run.sh <root>`; `expected/c1-host-probe.txt`):

| Plant (in the copy's scripts) | unrepaired set, tsv 1906 | repaired set, tsv 847 |
|---|---|---|
| A `probe_reading` rounds the factor up (`(ms*1000+q-1)/q`) | 5 FAIL: 6 ×4, 7 | 5 FAIL: 6 ×4, 7 (a) (7 (b): 2701 prints 2.70) |
| B the supervisor's `factor()` rounds (`(milli%1000+5)/10`) | 5 FAIL: 6 ×4, 7 | 5 FAIL: 6 ×4, 7 (a) |
| D `probe_quiet_line` drops the value's last digit | 5 FAIL: 6 ×4, 7 | 6 FAIL: 6 ×4, 7 (a), 7 (b) |
| E the supervisor parses META field 8 (the limit) as the quiet CPU | 3 FAIL: 6 ×2, 7 | 4 FAIL: 6 ×2, 7 (a), 7 (b) |
| F `probe_quiet_ms` prints 1906 whatever the line | **all pass** | 1 FAIL: 7 (b) |
| G `probe_quiet_ms` prints 847 whatever the line | 5 FAIL: 6 ×4, 7 | 5 FAIL: 6 ×4, 7 (a) |
| C `span_start` reads the tsv with the default IFS (META quiet 0) | all pass | all pass |

Not caught, by construction (C, a note): `span_start`'s META line is a placeholder. `run_tier` records META again (`table_meta`, from
`probe_quiet_ms`) before any row, and the supervisor keeps the last one. So span_start's quiet CPU shows only in the readings'
header of a tier that ends inside the prelude after its boundary reading. No check of this set ends there (8 ends there without a
reading). It is display only: no factor or verdict reads it.

Runs alone, foreground, cores 16-19 (4 CPUs, cpu.max 400000 100000), `TMPDIR` and store under `/var/tmp/rv-c1hp`: on the branch
(tsv 847) exit 0, 47.3 s of wall, 34.2 CPU s (user+sys), no throttling, load 0.3 to 1.9; on a copy whose tsv line is 1906 (main's;
HEAD's `scripts/` and this set) exit 0, 47.4 s, 34.5 CPU s (M5-cpubudget-f3 recorded 35.0 for the gate form). On the branch also:
`--deep` exit 0 (373.1 s, 88.6 CPU s; check 6's eight modes at the planted 1906), `--fixed` exit 0 (46.7 s, 32.8 CPU s), and
`scripts/gate.sh --prove-reads M5-cpubudget` passes. `reads` needs no new line, since the copies hold `copy_root`'s files. Under the
60 CPU s cap; not timed.

| File | What it is |
|---|---|
| `run.sh` | checks 6 and 7 (a) in `calib_root`'s copy at 1906; 7 (b) at 847; `copy_root` and `plant` moved above check 6 (`copy_root <dir> own`) |
| `tools/limit.sh` | comments only: `M5CB_ROOT` is run.sh's planted copy, and the `normal` constants' factors at both values |
| `expected/normal-main-847.txt` | a pin: check 7's tier on main `3f825762` at a quiet CPU of 847 ms (five lines differ from `normal-main.txt`) |
| `expected/c1-host-probe.txt` | a record, not a pin: how the 847 pin was made and checked, the two runs, `--deep`, and each plant's FAIL lines in both sets |
