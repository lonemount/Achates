# M5-cpubudget: diff review round 1 repairs

Builder, 2026-10-09, on `M5-cpubudget`, after rejection `be3fd1ad`.
The review is `docs/reviews/M5-cpubudget.md`, findings D1 and D2.

`/proc/<pid>/stat` can disappear during a descendant walk in two ways:
opening after reaping gives `NoSuchFileException`, while reading a stat
opened before reaping can give `IOException: No such process` (ESRCH).
The review measured the latter in this container. Both the descendant walk
and the stopped-tier check now catch `IOException`, so a reaped process
does not terminate the supervisor or abandon cleanup.

A `Z` state in that stat describes the thread-group leader, rather than
every thread. The review's unchanged `tools/leader.py` calls `pthread_exit`
in its main thread while a worker keeps using CPU. Before classifying a
zombie as ended, the supervisor now lists `/proc/<pid>/task`: more than one
entry keeps the process in the signal list. The listing stops at two entries,
which is sufficient for that test, and closes its stream. A process reaped
during listing can raise either an opening `IOException` or an iteration
`UncheckedIOException`; both are treated as exited during the walk. Only
adopted zombies with no other thread are passed to `waitpid`; Java's process
reaper still owns the immediate tier child.

Validation uses the unchanged review `run.sh`, without `--fixed`, and the
existing `scripts/gate.sh --self-test`. Results and timings, the single
foreground gate table, and T0 are recorded in `docs/runs/M5.md`. No fixture,
budget, probe calibration, trusted path, or governance file changes.
