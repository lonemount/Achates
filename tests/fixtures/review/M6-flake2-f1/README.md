# Review set M6-flake2-f1

The reviewer's step on M6-flake2-f1 (`docs/reviews/M6-flake2-f1.md`; the triage record `docs/runs/M6.md`, "M6-flake2").

**Property.** The gate self-test's stand-in Gradle daemon (the worker of `orphan_budget_self_test` in
`scripts/gate-budget-test.sh`, started with the daemon marker as its third argument) reports its own `/proc` utime+stime
only once that is at least two ticks. Then the case's assertion "a daemon ending mid-tier retains its final own CPU in
the daemon row" (`daemon > 0 && final >= daemon`) no longer fails on its premise. The burn always ends. The assertion,
the tier and the 200 plain workers are unchanged. The assertion still fails a supervisor that loses the daemon's final
CPU.

`run.sh [--deep] [<root>]` judges the root's `scripts/gate-budget-test.sh` and `scripts/GateSupervisor.java`. It takes
about 14 CPU s in the gate form and 46 CPU s with `--deep` (both measured alone on lane L1, at loads 5 to 30). It has no
wall-clock judgement: each standalone worker gets RLIMIT_CPU of 1 s, and the case keeps the supervisor's own t0 limit.

| Check | What | Red when |
|---|---|---|
| 1 | Pins read by `tools/extract.awk`: the worker is `expected/worker.txt`; the tier (`expected/tier.txt`) and the reading-mode assertions (`expected/assertions.txt`) are the base's text; the worker without the daemon's block is the base's worker (`expected/worker-base.txt`). Since M6-S1-f2, the worker and the tier pins are that branch's reviewed text (see "Ported at M6-S1-f2" below); the assertions are unchanged. | Any edit to the worker, the tier or the assertions; a burn that reaches the plain workers. |
| 2 | `tools/premise.py`: the root's worker, started as the daemon (release after 0.2 s, `env` PATH and LC_ALL only), exits 0. Its report is `<own pid> <times-us> <ticks>` with ticks of at least 2, and its zombie's utime+stime (read with `waitid` WNOWAIT before reaping) is at least the reported ticks. 8 runs; 40 with `--deep`. | `main`'s worker: 0 of 8 (it burns about 13 ms, so it reports 0 or 1 tick). |
| 3 | Plants of the worker, judged by check 2. **children**: the burn reads cutime+cstime, which never move after the release. It is cut by SIGXCPU at 1 CPU s and must fail. With `--deep`: **one** (threshold 1 tick), **after** (the burn after the report), **second** (keyed on `${2:-}`). Each must fail in at least one of 8 runs; these three escape only on a host whose pre-burn CPU reaches 20 ms. | A plant check that stops failing. |
| 4 | Control: `tools/case.sh` runs the root's case alone (mode list cut to `reading`, nothing else rewritten) on the root's supervisor. Its daemon assertion passes (1 run; 3 with `--deep`). | `main`: the case's own flake (own 0, final 0). |
| 5 | Plants of the supervisor, one sed line each, refused when it does not apply. **first**: the daemon row keeps only its first reading. **zero**: the row is written as 0. The case's daemon assertion must fail. With `--deep`: **nozombie** (the zombie's reading is dropped, so the row keeps the last live sample; at least 4 of 5 runs fail) and **ownless** (fields 14 and 15 are dropped from the row; at least 2 of 3 fail). | The assertion no longer catches a lost final reading. |

**Seeing it red.** Take a scratch root of `main`'s scripts (`git archive main scripts | tar -x -C <dir>`), then run
`run.sh <dir>`. Check 1 (worker) fails, check 2 holds in 0 of 8, check 3's plant does not apply, and check 4 fails with
own 0 and final 0.

**Observations** (not findings; `tools/slack.py` reproduces O1):

- **O1, the children's slack.** The supervisor's daemon row adds four fields: utime, stime, cutime and cstime. The worker
  reports only its own utime+stime. Each `sleep .02` child that the daemon starts while it waits for the release adds
  CPU to cutime+cstime. A row that lost the final reading still holds its last live sample. When the wait before the
  release is long, the children's ticks alone reach the reported 2 ticks, and `final >= daemon` passes. The slack.py
  runs on lane L1 (load 20 to 33): with a 1.5 s wait the last live sample was 1 tick; with 2 s, 2 or 3 ticks (reported
  2); with 2.5 to 3 s, 14 to 19 ticks (reported 3 to 5). The case's own wait is a 0.4 s sleep plus the start of 200
  workers, about 0.6 to 1 s on L1 by a traced supervisor. There the row's children were 0 ticks in every run, also with
  six CPU hogs beside it, and nozombie failed 10 of 10. The lane-T acceptance shows final 30000 against own 20000, a
  margin of one tick. The same mix of fields is on `main` with a lower bar (own 0 or 1 tick), so the change strictly
  raises the bar. The assertion is unchanged by design. A repair, if wanted, would compare like with like: report the
  same four fields, or burn until utime+stime is 2 ticks above the whole row's reading at the release.
- **O2, nozombie can pass legitimately.** After release the daemon competes with 200 workers. It stays runnable for
  about 0.8 s, and the supervisor's samples come 0.2 to 0.6 s apart under that load. A live sample taken after the
  daemon's last tick increment and before its exit holds the final CPU at tick resolution. That is why nozombie runs
  only with `--deep`, with a tolerance.
- **O3, why the burn ends.** /proc's utime and stime come from `cputime_adjust`, which scales them to the precise
  runtime and keeps each one monotonic. Each field is then cut to whole ticks, so their sum is at least
  floor(runtime / 10 ms) - 1. The loop forks nothing, so its own runtime grows, and it ends by about 30 ms of CPU
  (premise.py measured 21 to 30 ms). The worker's report re-reads the same fields after the loop, so it never reads
  below 2.

**Ported at M6-S1-f2** (that task's reviewer, `docs/reviews/M6-S1-f2.md`, "Before round 2", after its F3 repair
`c78f2f689`). M6-S1-f2 changes the case on purpose, and the pins are now its reviewed text, byte for byte:
- `expected/worker.txt` and `expected/worker-base.txt`: the release wait has a 20 s deadline (`exit 124`), a limit of
  the case's own (Ξ3), and the comment about two samples is gone. The daemon's block is unchanged, so the burn still
  reaches only the daemon.
- `expected/tier.txt`: two orphan sentinels replace the `sleep .4` before the release. Each ends only after a file that
  the tier writes when its launcher has returned, so the release follows a whole supervisor pass that read the daemon
  alive (`review/M6-S1-f2`, checks 2 and 2b). The end wait has a 20 s deadline.
- `expected/assertions.txt`: unchanged.
Nothing that this set checks changed: the same four pins, the premise, the plants and the control. For O1, the time
before the release is now at least two supervisor samples, 0.2 s apart, instead of the 0.4 s sleep. Alone on lane S1
(cores 12-15) at host load 9 to 11: all ok, 14.7 s of wall, 24.5 CPU s; the `first` plant read `final-us=0`, the
daemon's live reading before the burn.

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** `--deep` failed alone on `main`: its deep plants were judged on readings that move with the host. Check 3's `one`, `after` and `second` escape whenever the worker's CPU before the burn already reaches 2 ticks (about 25 ms here: they held in 8 of 8 runs alone and failed only under load). They are judged on a scripted reading (`tools/premise.py --scripted`: BASH_ENV unsets BASHPID and sets it so that the worker's `/proc/$BASHPID/stat` is the tool's file; 1 tick from the release until the worker's own CPU has reached 40 real ticks, then 2): the root's worker holds in 8 of 8, each plant in 0 of 8. Check 5's plants are judged on scripted readings of the daemon row (`tools/Row.java` calls the compiled supervisor's `daemonReading` and `daemonTable` on given stat fields: final, fields, largest, not-ours); `first` and `zero` keep their case-based line too. `nozombie` and `ownless` (its line re-cut to the product's since `e473f96b9`) failed the case in 0 or 1 runs alone and in most under load (README O1, O2): the case's count is still printed and is no longer judged, because whether the case's assertion fails for them is decided by the samples' timing and the `sleep` children's ticks, which this set cannot fix (the case and the worker are pinned text of `scripts/gate-budget-test.sh`); what the case does on an idle lane is O1's observation, the builder's to repair if wanted.
