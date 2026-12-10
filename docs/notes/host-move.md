# The host move: evidence for decision "C1-host" (architect, 2026-10-13)

The person's choice (2026-10-12, about 18:40 -0700): "switch tonight". The project moves from OLD to NEW between C1's step 2 (the deep run, on OLD, ending about 21:30 -0700 = 04:30 UTC 2026-10-13) and everything after it: M5-mutdeep-f2's builder, C1's step 3 and on. This note holds the evidence the decision reads: the two machines, the operator's benchmarks and trial, what `scripts/gate-budget.sh` reads on NEW, and the three reports still to come. The decision is `docs/decisions.md`, "C1-host"; the plan's changes are `plan/C1.md`, "Amended at C1-host", and `plan/C1-tasks.md` (C1-host, C1-host-probe). Nothing here changes a script, a budget, a cap, a limit or the probe's committed value.

Entered after the move, at C1-host-note (architect, 2026-10-13, from the operator's facts): the store's check as made (section 6), the move as done and where it departed from the plan (section 8), the three reports and what they settle (section 5), the supervisor finding, the models and the order on NEW (section 10).

Every number below is the operator's (their scripts, the same on both machines; `newhost-qualify.sh` for the trial) or read from the repository at `48dcc2ea`, as this session's brief gave them. The architect ran nothing on NEW and measured nothing on OLD beside the deep run.

## 1. The two machines

| | OLD (`wy-home-linux`) | NEW (`wy-home-dual`) |
|---|---|---|
| CPU | Intel Core i5-7600K: 4 equal cores, no hyper-threading | Intel Core i5-13600K, bare metal: 6 fast cores with two threads each (logical CPUs 0-1, 2-3, 4-5, 6-7, 8-9, 10-11) and 8 slower cores (12 to 19); 20 logical CPUs |
| Memory | 31 GB | 62 GB |
| Disk | NVMe | system disk a SATA SSD, slower than OLD's under heavy writing; two other disks are Windows's, unused |
| OS, kernel | Linux Mint 22.2, 6.14.0-37-generic | Linux Mint 22.3, the same 6.14.0-37-generic |
| Landlock | ABI 6 | ABI 6 |
| Docker | 29.5.2, cgroup v2, systemd driver, overlayfs | 29.5.2, the same drivers |
| Image | `sha256:40a26b6cb410...` | the same image id, copied, not rebuilt |
| User, path | uid 1000, `/home/wenye/projects/codetrans/achates` | the same |
| What a container sees | `--cpus=4`: 4 CPUs (the host's 4) | `--cpus=4`: all 20 (`nproc` 20; the JVM 4 by the quota); `--cpus=4 --cpuset-cpus=0,2,4,6`: exactly four fast cores (`nproc` 4) |
| Where the committed numbers come from | every budget, cap and the probe's quiet CPU (`scripts/gate-costs.tsv`, 1906 ms) | nothing yet |

What stays constant through the move, and so moves no key: the image, the kernel, Landlock's ABI, the JDK and toolchains in the image (`versions.toml`, `make bootstrap` exit 0 on NEW), the uid, the repository's path on both sides of the mount, the container's hostname (`ops/lib.sh` gives every container `--hostname achates`), and the store's path inside the container (`/cache`, `ACHATES_CACHE` preset to `/cache/achates`). The trial's gate on a copied store kept most steps (section 3), which is the measured sign that the keys hold across the move.

## 2. Benchmarks (the operator's scripts, the same on both)

**One core, `xz -6` of a fixed text.**

| | seconds |
|---|---:|
| OLD, one copy | 10.29 |
| NEW, one copy | 4.14 |
| NEW, 2 at once | 4.35 |
| NEW, 4 at once | 4.49 |
| NEW, 8 at once | 6.74 |
| NEW, 16 at once | 11.07 |

So a fast core of NEW does this work in about 0.40 of OLD's time; a slow core takes about 1.6 times a fast core's time (about 6.6 s, still under OLD's); and with every thread busy a job takes about what it takes alone on OLD.

**The project's JDK in the image, a fixed job, ms per thread.**

| | ms per thread |
|---|---:|
| OLD, 1 thread | 2,976 |
| OLD, 4 threads, two sessions running beside | 8,823 |
| NEW, 1 thread | 1,708 |
| NEW, 4 threads | 2,507 |
| NEW, 4 threads on cpuset 0,2,4,6 | 2,362 |
| NEW, 8 threads | 3,138 |
| NEW, 16 threads | 5,425 |

One thread on NEW's fast core is 0.57 of OLD's time. Four threads on the cpuset are faster than four left to the scheduler (2,362 against 2,507): the scheduler put some of the four on siblings or slow cores. OLD's four-thread line was taken beside two sessions and is not a quiet number.

## 3. The trial on NEW (`newhost-qualify.sh`)

A scratch worktree `Z-qual` at `main` `48dcc2ea`, a second copy of the store (taken while step 2 was still running on OLD: see section 6), shape `--memory=12g --cpus=4 --cpuset-cpus=0,2,4,6`, host load 1.8 from the person's desktop.

| step | result |
|---|---|
| `make bootstrap` | exit 0 |
| the probe, 15 readings as `docs/notes/probe.md` gives them (ms) | 856 878 835 827 812 821 825 810 817 835 813 816 826 824 816; highest **878** (OLD's committed line: 1906) |
| `make t0` | `total ok wall=38.7 C=44.3 f=1.00 judged=44.3 Q=4/1 S=240.0`; again: `wall=4.7 C=5.3` |
| `make gate` | `total ok wall=52.0 C=84.4 judged=84.4 S=2400.0` (most steps kept by the copied store); again: `wall=46.5 C=57.3` |
| `scripts/gate.sh --self-test` | exit 0, 98 s |
| `--check-gradle-reads` | exit 0, 17 s |
| `--check-keys-reading` | exit 0, 5 s |
| `--prove-t0-key` | exit 0, 143 s |
| `--prove-gradle-lock` | exit 0, 79 s |
| `--prove-deep-verdict` | exit 0, 28 s |
| `--prove-keys` | exit 0, 291 s (on OLD, inside a deep run: 568.9 s wall, 1,380.6 CPU s) |

What the trial shows: the image, the toolchains, the hooks, the budget rule's readings (`Q=4/1`, `S=240.0` and `2400.0`: the cpuset's four CPUs and the quota of four agree, so Q is 4 as on OLD) and the store's keys all work on NEW's fast cores, and every self-check of the deep route passes alone. What it does not show: a cold gate (every review set fresh, each cap judged on a fresh run), a tier on the slow cores, and a tier under `--cpus=4` with 20 visible CPUs. Those are the three reports of section 5.

## 4. What the budget rule reads on NEW

Read from `scripts/gate-budget.sh` at `48dcc2ea` (nothing changes):

- **Q and the share.** `share_read` counts the CPUs of `cpuset.cpus.effective` (4 under the shape; 20 under `--cpus=4` alone, where the file lists 0-19) and takes the smaller of that count and every visible `cpu.max` quota (`400000 100000`: 4). Under both shapes Q is 4/1, so t0's share S is 240 CPU s and the gate's 2,400, as the trial printed. Under a light session's `--cpus=2 --cpuset-cpus=8,10`, Q is 2 and t0's share 120, as OLD's two-core sessions had.
- **The factor.** `probe_reading` computes `factor = ms * 1000 / quiet`, floored at 1000 (`(( factor >= 1000 )) || factor=1000`), and `probe_factor_milli` takes the lowest overlapping reading, floored the same way. `budget_verdict` is over budget when `cpu * 1000 > share * factor`; `cap_judged_ms` divides a set's CPU by the same factor. So with the committed 1906 on a core where the probe reads 878, the factor is 1 until a reading passes 1906 ms, which is 2.17 times the trial's highest: every tier and every cap is judged by its raw CPU seconds. That is stricter than the exact factor on NEW (which would discount a loaded reading sooner), never looser. The boundary readings' rest-of-container check (`REST_MAX_MILLI`) and the wall-clock limit (`LIMIT_MULTIPLIER` 3) are unchanged by the value.
- **Raw CPU on NEW is lower than on OLD for the same work** (section 2: 0.57 per JDK thread; `--prove-keys` 291 s alone), so no verdict that passed on OLD turns red by the move, and a budget-only failure on a busy NEW host is read by `CLAUDE.md`'s rule as before (recorded, not rerun).
- **One committed value for two kinds of core.** Once the probe's quiet CPU is NEW's fast-core value (about 880), a tier on the slow cores would read a factor near the slow core's slowness (about 1.6 by section 2, if the probe moves as `xz` does: not measured) and have its CPU discounted by it. By PLAN §10.3 item 8 that is what the factor is for: the probe is the sets' kind of work, and a core that runs it slower is read as load. Whether the probe's factor tracks the sets' slowdown on a slow core is the same open question as `docs/notes/probe.md`, "Does the probe move with the load?": report (c) answers it (section 5). Until then no timed tier runs on the slow cores. (Report (c) came in and does not show it: the slow cores stay untimed, section 5.)
- **Tools that read the CPU count, not the quota.** `gate_jobs` caps itself at 4 whatever `nproc` says. `Parallel` and `DiffCommand` read `availableProcessors`, which the JVM takes from the quota (4 under both shapes). Lake's default job count is read from the threads it sees, not from the quota; under `--cpus=4` alone that would be 20 jobs throttled to four CPUs. The cpuset makes every such tool see four, as on OLD; report (b) measures what `--cpus=4` alone does.

## 5. The three reports (asked for at C1-host; received 2026-10-13, entered at C1-host-note)

Each is the trial of section 3 again, under one other condition. Each report holds: the shape line, `nproc`, `cat /sys/fs/cgroup/cpu.max` and `cpuset.cpus.effective` inside the container, the host's load at the start and the end, every table `gate.sh` prints, unchanged, and the probe readings with their loads.

- **(a) One gate on an empty result store, under the shape** (`--cpus=4 --cpuset-cpus=0,2,4,6`). It must show: every step `ok`; every review set fresh, none memoized; each set's CPU, factor and judged CPU against the 60 CPU s cap, the four timed sets (`M1-T4b`, `M3-T2`, `M5-T10b`, `M5-cpubudget`) among them; the tier's C, f, judged and S; the wall time against the 1,800 s limit; the throttling column; no step ended by the limit. This is the only evidence so far that the caps hold on NEW: the trial's gate kept most steps, and a kept step shows nothing about its cap. If a set is over its cap at factor 1 on NEW's fast cores, it is a finding for the architect (the set's work grew, or a cap depends on the machine in a way the rule does not read), never a raised cap.
- **(b) The same trial under `--cpus=4` alone** (the container sees 20 CPUs). It must show, beside (a)'s columns: what Lake, the JVM and `gate_jobs` sized themselves to (the gate's own rows: the `lake build` steps' CPU against (a)'s; `nr_throttled` and the throttled ms); the probe readings; whether the tier's CPU seconds exceed (a)'s by more than one reading's spread. The shape stays the rule whatever (b) shows; (b) tells whether a container started without a cpuset by mistake gives a record that may be read, or one that is discarded.
- **(c) The same trial under `--cpuset-cpus=12,13,14,15`** (four slow cores, CPU 0 not among them). It must show: `gate.sh --self-test` exit 0 or the names of the checks that fail (on OLD a cpuset without CPU 0 failed self-tests that mask CPU 0: `scripts/gate-budget-test.sh` runs the probe's programs under `taskset -c 0`); the probe's 15 readings there, against the fast cores' 878 and OLD's 1906 (the slow core's factor under each value); t0's and the gate's tables; each review set's CPU against (a)'s on the fast cores, next to the probe's factor there (this is what tells whether the factor reads a slow core as the sets do); the timed sets' results. Only with (c) in hand does the decision say whether a timed tier may run on the slow cores, and under which committed value it is judged. A self-test red by the fixed mask is a defect of the test, not of the machine, and gets its own task; it does not make the slow cores usable meanwhile.

### What came in (the operator's numbers, 2026-10-13)

The reports are the operator's files on the host, under `~/achates-operator/newhost/reports/`, with every table `gate.sh` printed. They came to the architect in summary, as below. Each bullet above asks for more than the summary carries: the in-container readings, the loads, the per-set rows, the throttling column, the Lake rows. Nothing below is decided from a number the summary does not give. The full files stay on the host as the record.

- **(a) `--cpus=4 --cpuset-cpus=0,2,4,6`.**
  - The trial of section 3: probe readings 810 to 878 ms (highest 878); `make t0` total ok, wall 38.7 s, C 44.3, again 4.7 s; `make gate` total ok, wall 52.0 s, C 84.4, again 46.5 s, C 57.3; `gate.sh --self-test` exit 0; `--check-gradle-reads` 17 s, `--check-keys-reading` 5 s, `--prove-t0-key` 143 s, `--prove-gradle-lock` 79 s, `--prove-deep-verdict` 28 s, `--prove-keys` 291 s, all exit 0.
  - **One gate on an empty result store.** Every row ok but one: `review fixtures: M5-cpubudget` FAILED (1), on its check 12 (section 10).
    - Total 4,691.2 CPU s against the 2,400 share, wall 1,365.8 s against the 1,800 s limit.
    - The largest rows: `build of generated code` 2,367.5 CPU s, `diff --profile quick` 629.2, `conformance quick` 105.2.
    - So every other review set's cap holds on the fast cores, each on a fresh run. M5-cpubudget's cap is shown again by its first fresh pass after the fix.
- **(b) `--cpus=4` alone.** The container sees 20 CPUs; Q reads 4 (`cpu.max` 400000 100000).
  - Probe highest 895 ms.
  - `make t0` total ok, 5.8 s; `make gate` total ok, wall 64.5 s, C 80.9.
  - `--self-test` exit 0; all six deep self-checks exit 0 (`--prove-t0-key` 217 s, `--prove-keys` 350 s).
- **(c) `--cpus=4 --cpuset-cpus=12,13,14,15`** (slow cores, CPU 0 not among them).
  - Probe highest 1,429 ms.
  - `make t0` total ok, 8.7 s; `make gate` total ok, wall 82.6 s, C 101.9.
  - `--self-test` **exit 1**, on two checks: "the probe JVM flags stay equal under a one-CPU mask" and "the caller CPU mask cannot raise Q". Both run under `taskset -c 0` (`scripts/gate-budget-test.sh`, lines 44 to 49), so both are the fixed mask this section foresaw.
  - `--prove-t0-key` **exit 1**: 1 of 102 tests of `:frontend:conformance:test` failed in its scratch build. The summary does not name the test or its failure.
  - The other four self-checks exit 0 (`--prove-keys` 501 s).

### What the reports settle (architect, C1-host-note, 2026-10-13)

- **(a): the caps.** Every review set but M5-cpubudget ran fresh within its 60 CPU s cap at factor 1 on the shape. That is the evidence decision "C1-host", item 6, asked for. M5-cpubudget's row is red on a check, not on its cap (section 10).
  - **The total over the share is not a finding of the budget.** The gate ran on an empty result store, which no counted gate does: every gate of the project reads the store. It is not budget-only either, since one row failed. The overage is mostly the fresh build of generated code (2,367.5 of 4,691.2 CPU s).
  - **The trigger of `plan/C1.md`, "Amended at M5-t0cost-f1, the reading", does not fire:** this is not a counted gate, and without the quick differential's row (629.2) the total would still be 4,062.0, over the share, so the regeneration does not make the difference.
  - **The wall.** 1,365.8 s of the 1,800 s limit is the cold number item 7 asked for: nothing was ended at the limit.
  - Both numbers go to M6's budget planning (item 3), with the gates still to come. No budget, cap or limit moves.
- **(b): a record made by mistake under `--cpus=4` alone** (item 1's open point). Every verdict (b) gives is the one (a)'s trial gave: t0, the gate, the self-test and the six self-checks. Q reads 4, because `share_read` takes the smaller of the cpuset's count (20) and the quota (4), so S is the same.
  - The CPU seconds of work spread over siblings and slow cores are no lower than on the shape. The probe, however, may read whichever core it lands on.
  - So such a record is read by the same rules as any record, with two exceptions:
    - **A red that reads time is run again on the shape, and that run is the record.** That is a set over its cap, a timed check's own ms limit, or a step ended at the tier's limit that `CLAUDE.md`'s rule would not count. A budget-only failure counts as anywhere.
    - **Its passes that read time are read only if every probe reading in its table shows factor 1.00.** Then every row and the total were judged by raw CPU. With any factor above 1.00, the probe may have read a slow core while the work ran on fast ones: those passes are discarded and the tier runs again on the shape.
  - Verdicts and counts that read no time are read as they are.
  - The shape stays the rule. Nobody starts a timed tier without the cpuset on purpose.
- **(c): the slow cores stay untimed** (item 1 and item 2's "if it does not").
  - The self-test exits 1 there, and so does `--prove-t0-key`.
  - Whether the probe's factor tracks the sets' slowdown on a slow core is not shown:
    - The probe's highest is 1,429 against the fast cores' 878, 1.63 times, near `xz`'s 1.6.
    - The summary gives no per-set CPU. Its gate totals come from gates that kept most steps (C 101.9 against (b)'s 80.9 and (a)'s 84.4 and 57.3), and they compare no set.
  - So no committed value judges the slow cores, and the rule of item 1 stands: untimed work only.
  - Two things follow, both in `plan/C1-tasks.md`, C1-host-slow; nothing of C1 waits on either while the slow cores stay untimed:
    - **The self-test's fixed mask** is a defect of the test, as this section said. It is a builder's task for when a decision proposes the slow cores for timed work, or for M6.
    - **The conformance test that failed in `--prove-t0-key`'s scratch build** is not classified. It passed in (a), on 0,2,4,6, and in (b). If its outcome depends on the core's speed, the same test can fail on a busy fast host, so triage classifies it from the report's log: the operator gives the lines.
  - **A future case for timed work on the slow cores** needs all three: the mask fixed, that test classified, and one comparison of fresh runs of every set on both kinds of core under one committed value.

## 6. The store

- Step 2's store is `ACHATES_CACHE` (`/cache/achates` in the container) on OLD, about 106 GB, written until step 2's tier ends. The trial's copy (section 3) was taken in step 2's seventh hour and then written by the trial's own gates: it is not step 2's store.
- The copy that is step 2's store is taken after step 2's table is printed and no process of the project writes the store on OLD (no session, no daemon of a tier). It is byte-identical at the same path inside the container: the same files, no extra entry on either side, the same bytes. The check is one checksum over the sorted list of every file's relative path and checksum, computed on OLD and on NEW, the two lines equal. The record (section 2 of the decision; `docs/runs/C1.md`'s step 2 entry carries it, or a line in `STATUS.md` until triage writes it) holds: the two checksum lines, the command that made them, the number of files and bytes, the time (the person's clock, -0700, and UTC), and who ran them (the person, with the operator).
- An extra entry on NEW's side (the trial's) fails the check; the copy is made again or the extras removed, and the check run again. Nothing of C1's step 3 or of M5-mutdeep-f2's builder runs on NEW before the two lines are recorded equal.
- Gradle's and elan's caches in the same volume are a convenience: a missing one is rebuilt by the first tier and moves no result key.

**The check, as made** (the person, with the operator, 2026-10-13; entered at C1-host-note; the operator's record `~/achates-operator/newhost/reports/store-checksums-20261013.txt` on the host). The two lines are equal, so this copy is step 2's store (decision "C1-host", item 4).

- **The copy.** `rsync -aH --numeric-ids --delete` of the Docker volume `achates-cache`, OLD to NEW, ended about 09:45 -0700 (16:45 UTC).
  - It was taken after step 2's table was printed (`make deep` exit 0 at 04:08:40 -0700, 11:08:40 UTC), after triage's record (`2ed7c823`), and after the two merge gates on OLD (C1-S2 at 04:15 and C1-host at 04:20 -0700). Those gates were the store's last writes there.
  - Between the copy and the checks nothing wrote either store. No container ran on OLD (its session cap was 0 from 09:06 -0700), and none had been started on NEW.
- **The commands**, both typed on OLD, the second over ssh. Verbatim from the operator's record:
  ```
  sudo sh -c 'cd /var/lib/docker/volumes/achates-cache/_data && echo "files: $(find . -type f | wc -l)" && echo "bytes: $(find . -type f -printf "%s\n" | awk "{s+=\$1} END{print s}")" && echo "links: $(find . -type l -printf "%p -> %l\n" | LC_ALL=C sort | sha256sum)" && echo "checksum: $(find . -type f -print0 | LC_ALL=C sort -z | xargs -0 sha256sum | sha256sum)"; date "+%F %T %Z"'
  ```
  On NEW (the directory the volume `achates-cache` is bound to), the same after: `ssh wenye@wy-home-dual.local 'cd ~/achates-volumes/achates-cache && ...'`.
- **The result.** The four lines are equal on both machines.

  | | OLD (`wy-home-linux`) | NEW (`wy-home-dual`) |
  |---|---|---|
  | files | 6056793 | 6056793 |
  | bytes | 109103369063 | 109103369063 |
  | links (the sorted list of every symlink and its target, one checksum) | `59e5e3638bda67b0d5a345805b0417d7ccab20adb01d0e6788550c7c9b4aee83` | the same |
  | checksum (one checksum over every file's checksum and path, sorted by path) | `f389d9ab2c93337add8f32bf9e10ec8f0f0d543816e8781b1ee2895996a69cf8` | the same |
  | time | 2026-10-13 10:41:11 -0700 (17:41:11 UTC) | 2026-10-13 10:14:07 -0700 (17:14:07 UTC) |

  The time on each side is when that side's check ended; NEW's was made first.
- **Against section 6's form.** The checksum is over `sha256sum`'s lines, each a file's checksum and its relative path, sorted by path. So equal lines mean the same paths with the same bytes, and no extra regular file on either side. The equal file counts and the equal links line say the same for the counts and the symlinks. The form asked for one checksum over that sorted list; this is it, with the count, bytes and links lines beside it. Directories are not in the lines. `rsync --delete` made them the same, and a store lookup reads files.

## 7. Durations stated as facts of OLD

These notes state a duration, a CPU count or a projection measured on OLD ("this host"). They stay as records of OLD. A plan line that reads one to decide something on NEW measures again first; none is typed into a decision as NEW's number: `docs/notes/probe.md` (the quiet CPU and its readings), `cpu-budget.md` (the 15 readings and loads), `gen-step-heap.md` (the generator step's 7.6 h projection and 45 s per unit), `t0-cost.md` (the smoke step's 107 CPU s and the regeneration's 66 to 84), `gate-budget.md`, `budget4.md`, `budget5.md`, `emitter-m3-gate.md` (the 16 h generator estimate), `plan-change-3.md`, `plan-change-5.md`, `m3-s4-handoff.md`, `m4-s2-checkpoint.md`, `M4-T1c-gate.md`, `m5-deeprow-f1.md`, `m5-deeprow-f3.md`, `m5-t2c-refused-callers.md`, `c1-s2-f4-build.md`, and `plan/M5-tasks.md`'s "Measured on this host; measure again where the builder runs" (M5-mutdeep-f2's P38, K4's time lines, K (d)'s cost), which already says the builder measures each where it runs. `scripts/gate-costs.tsv`'s step lines order the gate's steps and change no budget; they may stay OLD's until a builder refreshes them from NEW's cold gate, which is not tonight's.

The two triggers of `plan/C1.md`, "Amended at M5-t0cost-f1, the reading" (t0 over its share on four cores on a quiet host; a counted gate over its share by the quick differential's regeneration) are read on NEW's numbers from now on, and on the shape.

## 8. The order tonight

1. Step 2 ends on OLD (about 21:30 -0700). Triage's `C1-S2` reading session runs on OLD, the last session there: the record in `docs/runs/C1.md` with the machine named, `verified/`, the commit. Nothing uncommitted crosses to NEW.
2. OLD stops: no session starts, no tier runs, the store is not written. OLD stays as it is, untouched, until C1's report (step 6) is written: it is the fallback.
3. The store's verified copy (section 6) and its record. The repository moves by git (every branch `git branch --no-merged main` lists, `main`, the tags `c1-trusted` and `c1-trusted-b`); the home volumes and the credentials are the person's (`STATUS.md`, "Needs a human").
4. On NEW, in this order, each on the shape: `make bootstrap`; C1-host-probe (the builder's measurement, on a quiet machine: nothing else of the project running); `ops/finish C1-host-probe`; then M5-mutdeep-f2's builder (its K (d) wants a quiet host), then its reviewer, `ops/finish M5-mutdeep-f2`, `ops/finish M5-F3b-f2`, step 3.
5. The operator's three reports (section 5) run when nothing timed runs on NEW: (a) before M5-mutdeep-f2's builder if there is time, since every gate's caps rest on it; (b) and (c) whenever a slot is free. Each report that comes in is read by the next architect session against section 5.

**As done** (the person, with the operator, 2026-10-13; entered at C1-host-note):

- Steps 1 and 2 as written. Step 2 ended on OLD at 04:08:40 -0700. Triage's record was committed (`2ed7c823`), and C1-S2 and C1-host merged on OLD (04:15 and 04:20 -0700). OLD then stopped and stays untouched.
- **Step 3, amended.** The final copies to NEW were three:
  - the repository;
  - the ten role volumes;
  - the store (section 6, its check).

  The repository did not move by git. It moved as a whole-directory copy (`rsync`), which carried everything as it was: `main`, every branch, the tags `c1-trusted` and `c1-trusted-b`, and the worktrees. Two worktrees had work left uncommitted on purpose, and it crossed as it was: `wt/M5-T7d` with 35 staged files and `wt/M4-T10` with 7,036.

  So the plan's "by git, nothing uncommitted crosses" (this section, step 3; decision "C1-host", item 10) is amended to that. What it protected holds: every record of a run on OLD was committed there before the copy, step 2's included. The two worktrees' work is theirs to commit when their tasks go on, as it would have been on OLD.
- **Step 4, amended (section 10).** `make bootstrap` passed on NEW, and `make t0` ran total ok on the shape. Then the order changed, because review/M5-cpubudget's check 12 fails on NEW (section 10). C1-host-probe's gate re-runs that set, so the probe waits for the fix. M5-mutdeep-f2's builder went first, as decision "C1-host", item 2 allows: every tier may run under OLD's value meanwhile, which is stricter and never looser.
- Step 5: the three reports came in; section 5 holds them and what they settle.

## 9. C1-host-probe's record (builder, 2026-10-15; NEW wy-home-dual)

Decision "C1-host", item 2; `plan/C1-tasks.md`, C1-host-probe.
Base `311e68ef`, after C1-host-sup's merge `2b65f154`; claim
`aa5c274e`. Claim hook T0: exit 0, W33.1/180 s, C/f38.9/240 CPU s,
Q4/1, f1.00.

### Measurement

At 2026-10-15 12:43:50 UTC: `nproc` **4**, `cpu.max`
**400000 100000**, `cpuset.cpus.effective` **0,2,4,6**.
Nothing else of the project was running; no test, tier or build ran
beside the readings. The exact loop in `probe.md`, "The quiet CPU",
ran its 15 calls sequentially. Every probe call exited 0 and the loop
exited 0; every load printed was at most 2.0. At 12:44:02 UTC the
post-loop load was 0.84. No discarded set.

| Reading | 1-minute load | CPU ms | Exit |
|---|---:|---:|---:|
| 1 | 0.90 | 847 | 0 |
| 2 | 0.90 | 830 | 0 |
| 3 | 0.90 | 832 | 0 |
| 4 | 0.90 | 832 | 0 |
| 5 | 0.90 | 831 | 0 |
| 6 | 0.90 | 838 | 0 |
| 7 | 0.90 | 833 | 0 |
| 8 | 0.91 | 844 | 0 |
| 9 | 0.91 | 831 | 0 |
| 10 | 0.91 | 844 | 0 |
| 11 | 0.91 | 842 | 0 |
| 12 | 0.91 | 826 | 0 |
| 13 | 0.91 | 838 | 0 |
| 14 | 0.91 | 838 | 0 |
| 15 | 0.91 | 838 | 0 |

Highest **847 ms**. `bash scripts/gate-probe.sh --hash`: exit 0,
**b70e669c16374321**, matching the expected hash.
The one changed tsv row is
`probe quiet cpu<TAB>847<TAB>b70e669c16374321`.
The previous 1906 ms was OLD's value. The probe files, comment above
the row, other tsv rows, budgets, shares, caps and limits are unchanged.

### Validation

`bash scripts/gate.sh --self-test`: **exit 0, all 333 checks ok**,
including the CPU-mask checks. Nothing timed ran beside it.
Implementation commit `ed1ae158` passed the hook's `make t0`: exit 0,
W4.2/180 s, C/f4.8/240 CPU s, Q4/1, f1.00.

### One foreground gate: FAILED; stopped for reviewer

`make gate` ran once, in the foreground, with nothing of the project
beside it, on the same shape; start 2026-10-15 about 12:46:37 UTC.
Tree `ed1ae158`, store `/cache/achates`.
Make exit **2** (gate error 1). W**165.4/1800 s**,
C/f**406.4/2400 CPU s**, Q**4/1**, f**1.00**.
`review/M5-cpubudget` failed five checks; `review/M5-T10b` was
cancelled. This is a real check failure, not a budget-only or cap
failure; there was no wall-limit end and no code-cache failure.
No rerun and no Done line. The task remains in progress.

The failed checks depend on OLD's quiet CPU in the review set:
`tests/fixtures/review/M5-cpubudget/tools/limit.sh` fixes the probe at
2287 ms and comments that its factor over 1906 is 1.19. The set uses
the checkout's `gate-costs.tsv`, which now correctly records 847.
Its factor is consequently 2.70. Inspection only; no fixture was edited.

- Check 6 (`foreground`): the total-line assertion fails on
  `f=2.70 judged=0.7`; its probe-table assertion also fails.
- Check 6 (`unbound`): the total-line assertion fails on
  `f=2.70 judged=0.1`; its probe-table assertion also fails.
- Check 7: the whole-output comparison to `expected/normal-main.txt`
  differs only in the calibration-dependent fields shown by its diff:
  the capped row's factor/judged CPU (1.19/1.0 versus 2.70/0.4),
  quiet CPU (1.9 versus 0.8), both probe factors (1.19 versus 2.70),
  and the total's factor/judged CPU (1.19/25.0 versus 2.70/11.1).

`run.sh` lines 317–318 explicitly require quiet CPU 1.9 and factor
1.19. The normal whole-output comparison is at lines 330–332.
These are reviewer-owned paths outside this task. The reviewer must
handle the fixed-reading tests' dependence on host calibration while
preserving their assertions; the builder cannot change them.

The earlier C1-host-sup repair holds: check 12 passed, reporting
`row 880000 us, the daemons' own 88 ticks at their end (CLK_TCK 100)`;
checks 11–14 passed. Quick differential: 14,157/14,157 methods,
2,797,659 rows, zero mismatches/errors; all results memoized.
Host load was 3.82 after the gate (the review set's totals print loads
9.03 down to 4.82). Quiet calibration readings preceded the gate and
were all at load 0.90–0.91.

The complete gate table, unchanged:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.6        -        -
install the achates command                  ok                  0.2   1797.3      0.1
achates fixtures lint                        ok                  1.1   1794.4      0.4
achates fixtures build                       ok                  1.8   1793.2      1.7
achates fixtures list                        ok                  0.5   1791.4      0.5
no forbidden keyword in AchatesExec          ok                  0.0   1790.8      0.0
mutation runner self-test                    ok                  4.4   1790.8     12.5
deep verdict judge self-test                 ok                  0.3   1786.3      1.0
make check-promise                           ok                  0.0   1786.0      0.0
lake build AchatesExec AchatesProof conformance ok                  7.9   1798.7     26.8
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  3.2   1718.6      2.0
JDK model closure (35 roots)                 ok                  1.4   1706.6      1.0
make check-roles                             ok                  0.0   1721.5      0.0
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.3   1751.5      0.2
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                  1.0   1722.8      0.8
review fixtures: M2-T1a                      ok                  0.2   1751.8      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.3   1751.5      0.2
review fixtures: M2-T1e                      ok                  0.1   1751.8      0.0
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok (memoized)       0.0        -        -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok (memoized)       0.0        -        -
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok (memoized)       0.0        -        -
review fixtures: M3-T13a                     ok                 19.4   1748.6     11.8     1.12     10.5         2/1ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok                  0.1   1699.6      0.0
review fixtures: M3-T1c                      ok                 12.3   1720.7     14.1     1.06     13.2       33/16ms
review fixtures: M3-T3a                      ok                  0.3   1699.8      0.2
review fixtures: M3-T3b                      ok                 24.9   1747.8     19.4     1.12     17.3         2/1ms
review fixtures: M3-T3c                      ok                  3.1   1751.1      2.4
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok                  0.2   1699.8      0.1
review fixtures: M4-F4                       ok                  0.5   1721.3      0.4
review fixtures: M4                          ok                  0.1   1700.1      0.0
review fixtures: M4-T15a                     ok                  0.1   1700.1      0.0
review fixtures: M4-T15b                     ok                  0.1   1700.3      0.0
review fixtures: M4-T16b                     ok                  0.1   1700.3      0.0
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.2   1700.8      0.1
review fixtures: M4-T1c                      ok                  0.4   1701.0      0.2
review fixtures: M4-T1d                      ok                  0.4   1701.2      0.2
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  1.2   1701.2      0.7
review fixtures: M4-T2b                      ok                  0.3   1701.5      0.1
review fixtures: M4-T3a                      ok                 21.3   1729.1     12.9     1.06     12.1       34/16ms
review fixtures: M4-T3b                      ok                  4.1   1707.6      2.7     none      2.7         8/3ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok                  0.2   1701.5      0.1
review fixtures: M4-T8e                      ok                  0.2   1701.5      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  1.4   1708.2      1.1
review fixtures: M5-t0warm                   ok                 13.5   1715.2      1.4     1.06      1.3       28/13ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                  9.9   1728.7      8.2     none      8.2         2/0ms
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.4   1702.2      0.2
review fixtures: M5-T2a                      ok                  0.3   1702.6      0.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.2   1703.0      0.2
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.1   1703.3      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  3.3   1704.9      2.1     none      2.1         4/1ms
build of generated code                      ok                 30.0   1751.8     37.7
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  2.9   1751.8      3.8
determinism check (extract, lean twice, cmp) ok                 22.2   1751.1     16.3
near-miss quick (11 programs, all compilers) ok                  0.6   1699.8      0.5
diff --profile quick, fixtures + generated   ok                 27.6   1721.8     59.7
evidence --all                               ok                 12.9   1694.1     46.2
coverage rule (achates coverage)             ok                  0.7   1790.8      0.7
licenses of the public fixtures (achates licenses check) ok                  2.3   1790.8      2.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                FAILED (1)         44.4   1679.8     24.9
review fixtures: M5-T10b                     cancelled             -        -        -
gradle daemons                               accounting            -        -     12.5
the gate's own shell                         accounting            -        -     72.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at     48.1  took   1.1  cpu   0.9  factor 1.09
  at     69.3  took   1.2  cpu   0.9  factor 1.12
  at     90.6  took   1.5  cpu   0.9  factor 1.06
  at    112.1  took   0.9  cpu   0.8  factor 1.03
total FAILED wall=165.4 budget=600 limit=1800.0 C=406.4 f=1.00 judged=406.4 Q=4/1 S=2400.0
make: *** [Makefile:22: gate] Error 1
```

Next: a reviewer-owned repair of the calibration-dependent assertions,
then the operator's continuation of this blocked task. This session
ran no further gate or review set; final handoff commit uses hook T0.

### Continuation after the reviewer's repair: PASS

Resumed 2026-10-15 on tree `eff4a1a7`, after triage's classification
`c5099f18` and the reviewer's repair `eff4a1a7`. Before the run,
`nproc` was **4**, `cpu.max` **400000 100000**, and
`cpuset.cpus.effective` **0,2,4,6**. The measured line remains
**847 ms**, hash **b70e669c16374321**; no new calibration or self-test
was run. The earlier measurements, self-test and failed gate above stay
as recorded.

One `make gate` ran in the foreground, starting at **17:19:22 UTC**,
store `/cache/achates`, with nothing else of the project running (the
operator held every other session). **PASS, make exit 0**:
W**210.8/1800 s**, C**521.2 CPU s**, f**1.00**, judged
C/f**521.2/2400 CPU s**, Q**4/1**, S**2400.0 CPU s**.
All **109 check rows** passed (**46 memoized**); no cap failure,
cancellation, wall-limit end or code-cache failure. No gate rerun.
Host 1-minute load was **2.13** just before the run, **9.31** during it
and **4.56** just after it; the minimum probe factor was 1.00.

`review/M5-cpubudget` passed all checks, W45.0 s, C/f25.7 s (no
overlapping reading, factor 1). Checks 6 and 7 ran at the set's planted
1906 ms, and 7 (b) also at 847 ms; both whole-output comparisons
passed. Check 12 again read **880000 us = 88 ticks**, and checks 11–14
passed. `review/M5-T10b` also passed, W52.5 s, C/f22.7 s.
Quick differential: **14,157/14,157 methods**, **2,797,659 rows**, zero
mismatches or errors, all results memoized. Evidence: **12,239/12,239**
pass, all **1,884** stored results equal. Determinism: **1,227** fixtures
with recorded passes.

The complete continuation gate table, unchanged (the printed quiet CPU
0.8 s is the table's rounding of the committed **847 ms**):

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.6        -        -
install the achates command                  ok                  0.1   1798.2      0.1
achates fixtures lint                        ok                  0.2   1797.2      0.3
achates fixtures build                       ok                  0.7   1797.0      1.7
achates fixtures list                        ok                  0.3   1796.2      0.5
no forbidden keyword in AchatesExec          ok                  0.0   1795.8      0.0
mutation runner self-test                    ok                  4.3   1795.8     12.4
deep verdict judge self-test                 ok                  0.3   1791.4      1.0
make check-promise                           ok                  0.0   1791.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.5      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  2.7   1674.5      2.0
JDK model closure (35 roots)                 ok                  1.5   1663.3      0.9
make check-roles                             ok                  0.1   1690.6      0.0
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 12.3   1754.8     10.7     1.07     10.0         2/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.3   1755.2      0.2
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 16.4   1697.3     16.5
review fixtures: M2-T1a                      ok                  0.2   1755.5      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.3   1755.2      0.2
review fixtures: M2-T1e                      ok                  0.1   1755.4      0.0
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 15.8   1690.4     10.9     1.02     10.6       30/11ms
review fixtures: M3-D2spike                  ok                 30.4   1727.9     20.1     1.09     18.3      100/34ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 13.0   1676.6      9.9     1.09      9.0       32/11ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 48.7   1752.3     11.0     1.09     10.1       90/25ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.1   1659.9      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.1   1659.2      0.0
review fixtures: M3-T1c                      ok                 13.5   1690.3     14.0     none     14.0       29/11ms
review fixtures: M3-T3a                      ok                  0.2   1659.6      0.2
review fixtures: M3-T3b                      ok                 27.4   1733.8     19.3     1.09     17.6       74/18ms
review fixtures: M3-T3c                      ok                 17.9   1664.4     21.6
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 14.3   1742.3     14.0     1.11     12.6         3/0ms
review fixtures: M4-F2                       ok                  0.1   1659.9      0.1
review fixtures: M4-F4                       ok                  6.2   1659.9      8.3
review fixtures: M4                          ok                  0.0   1660.1      0.0
review fixtures: M4-T15a                     ok                  0.0   1660.1      0.0
review fixtures: M4-T15b                     ok                  0.0   1660.1      0.0
review fixtures: M4-T16b                     ok                  0.0   1660.3      0.0
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1   1660.4      0.1
review fixtures: M4-T1c                      ok                  0.2   1660.4      0.2
review fixtures: M4-T1d                      ok                  0.2   1660.6      0.2
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  0.7   1661.7      0.8
review fixtures: M4-T2b                      ok                  0.1   1660.6      0.1
review fixtures: M4-T3a                      ok                 17.9   1703.4     12.7     1.02     12.4       40/18ms
review fixtures: M4-T3b                      ok                  7.1   1671.6      2.8     1.09      2.6        14/5ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok                  0.1   1660.6      0.0
review fixtures: M4-T8e                      ok                  0.1   1660.8      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 15.7   1706.3     12.1     1.02     11.7       49/23ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  1.2   1662.3      1.1
review fixtures: M5-t0warm                   ok                  3.3   1694.0      1.3     1.02      1.2         7/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                 14.4   1680.7      7.1     1.09      6.5       30/15ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.2   1660.8      0.2
review fixtures: M5-T2a                      ok                  0.1   1660.8      0.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.1   1661.1      0.2
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok (memoized)       0.0        -        -
review fixtures: M5-T8-f1                    ok                  3.5   1666.0      2.1     none      2.1        16/4ms
build of generated code                      ok                 29.0   1755.5     37.5
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  3.0   1755.4      3.7
determinism check (extract, lean twice, cmp) ok                 20.8   1754.7     16.2
near-miss quick (11 programs, all compilers) ok                  0.4   1659.7      0.5
diff --profile quick, fixtures + generated   ok                 31.9   1726.2     60.7
evidence --all                               ok                 24.0   1685.2     47.6
coverage rule (achates coverage)             ok                  0.7   1795.8      0.7
licenses of the public fixtures (achates licenses check) ok                  2.2   1795.8      2.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok                 45.0   1642.4     25.7     none     25.7         0/0ms
review fixtures: M5-T10b                     ok                 52.5   1642.7     22.7     none     22.7         0/0ms
gradle daemons                               accounting            -        -     24.7
the gate's own shell                         accounting            -        -     58.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at     44.5  took   1.2  cpu   0.9  factor 1.07
  at     65.7  took   1.4  cpu   0.9  factor 1.11
  at     87.2  took   1.4  cpu   0.9  factor 1.09
  at    108.6  took   0.9  cpu   0.8  factor 1.02
  at    129.6  took   1.9  cpu   0.9  factor 1.09
  at    151.5  took   0.5  cpu   0.8  factor 1.00
total ok wall=210.8 budget=600 limit=1800.0 C=521.2 f=1.00 judged=521.2 Q=4/1 S=2400.0
```

Task acceptance is complete. The builder's Blockers entry and triage's
calibration-dependent review-set entry are resolved by this passing
gate. The Done line is in `STATUS.md`; completion commits through the
normal hook's `make t0`. No review request (no trusted path). The
operator's `ops/finish C1-host-probe` merge gate remains.

## 10. After the move: the supervisor finding, the models, the order on NEW (architect, C1-host-note, 2026-10-13)

**The finding.** review/M5-cpubudget's check 12 fails on NEW every time. The check: "the daemon row holds each daemon's final CPU (three daemons, one whose main thread left first)" (Z2, Z4 (c), in the set's `run.sh`).
- It is the only red row of report (a)'s empty-store gate.
- The person ran the set alone five times on 0,2,4,6, on an idle machine. The daemon row read 590,000 to 600,000 µs, against the daemons' own 89 ticks. On OLD the row read 900,000 to 920,000 µs against 90 to 91 ticks.
- So on OLD the row and the ticks agree at 10,000 µs a tick. On NEW the row holds about two thirds of what the ticks show.
- By decision "M5-cpubudget-f2" (item "The daemon row needs the final reading, before the reap"), the row is display only and C is the cgroup's. If that holds, no tier's judged total on NEW rests on the row. The set's check is red, and with it every gate that runs the set fresh.

**What it blocks.** A gate runs the set fresh when its tree changes the set itself or a file the set reads (`tests/fixtures/review/M5-cpubudget/reads`):
- `scripts/GateSupervisor.java`, `gate-budget.sh`, `gate.sh`, `gradle-env.sh`, `memo.sh`, `review-reads.sh`, `review-loaded.sh`, `gate-costs.tsv`, `gate-probe.sh`, `probe/`;
- otherwise it reads the kept result.

C1-host-probe changes `gate-costs.tsv`, so its gate and its merge gate run the set: it waits for the fix. Until the fix merges:
- **A gate whose only red is this check** is recorded with its table, and the row is named as C1-host-sup's. The task stays in progress: no Done line and no merge rest on that gate. After the fix merges, the task merges `main` and runs its gate on that new tree. That is not a rerun of the same tree.
- **Never** a loosened check, a re-pin of its expected numbers without the classification, or a raised cap.

**Who.** Triage reproduces and classifies the finding (C1-host-sup, on 8,10, started 2026-10-13). The fix's task is named by triage's classification (`plan/C1-tasks.md`, C1-host-sup).

**The models from 2026-10-13.**
- The reviewer runs on Fable (high), by the operator's launch override. `agents/models.toml` still says opus, xhigh.
- The architect runs on Opus (xhigh), as `agents/models.toml` says. That is the person's choice.
- `agents/models.toml` is unchanged. It is a governance file, the person's.

**The order on NEW as it stands** (2026-10-13, about 11:20 -0700):
1. M5-mutdeep-f2's builder is running on 0,2,4,6, since about 11:20 -0700 (18:20 UTC).
2. Beside it:
   - triage's C1-host-sup on 8,10;
   - this architect session on 9,11 (`--cpus=2`): reading and editing, its commits through the hook's `make t0` (Q 2, share 120).

   9 and 11 are the siblings of 8 and 10. Triage's readings taken while this session's t0 ran had a busy sibling, so its record names the cores.
3. When the builder reaches K (d) (its acceptance, item 3), nothing of the project runs beside it, as its brief says.
4. C1-host-sup's fix, by its classification, then that fix's merge.
5. C1-host-probe, on a quiet machine (nothing of the project on any core), so in a gap of the builder's work, never beside it. Then `ops/finish C1-host-probe`.
6. Then as before: M5-mutdeep-f2's reviewer, `ops/finish M5-mutdeep-f2`, `ops/finish M5-F3b-f2`, step 3.

Whichever merge gate first runs the set fresh after the fix also shows M5-cpubudget's cap on NEW.
