# M5-mutdeep-f2: a stop the tracer has not received when a SIGKILL ends it (architect, 2026-10-14)

The evidence for the seventh note of 2026-10-14 to the fourth amendment (`plan/M5-tasks.md`;
decision "M5-mutdeep-f2, step 1, a stop the tracer has not received"), after the builder's stop
at `208d5343`. That stop: X2(c), `MutationNativeTraceTest.killingAnOpeningThreadKeepsItsOneWholeRow("seccomp",137)`,
passes alone and fails under the final base T with no row of the marker.

## The stop, read from the builder's record

`docs/notes/m5-mutdeep-f2-domain-data/j10-X/repaired-base-stopped/seccomp-last-rows.tsv`.

- The target's copy ends with its end row, exit 137. There is no row of the marker. The last row
  is the monitor's open of `/proc/self/task/178897/stat`, the descriptor it reads with `pread`.
- The stand-in (`mutation/NativeTraceProbe.java`, `killedOpen`) arms after `Thread.start` returns,
  then makes the marker's `O_CREAT` open. Its monitor kills the process when the opening thread's
  state in that `stat` is `t`.
- Two explanations fit the record, and it cannot tell them apart. In both, the name is never
  created and no row is written:
  - a kill at an earlier stop of the opening thread, before it entered the open;
  - a kill at the open's seccomp stop before the tracer received that stop (B11 below reproduces
    the record exactly).
  The builder was right not to choose one.

## The probe

`probe.py` drives ptrace itself in part A, as the sixth note's probe does
(`docs/notes/m5-mutdeep-f2-race/probe.py`). Its tracer does not wait for the stop under test. It
reads the tracee from outside, and it peeks at the report the kernel holds for it with
`waitid(WNOWAIT)`, which leaves the report pending. Its filter returns TRACE for `openat`. Its
options are `NativeTrace`'s as built, `PTRACE_O_TRACEEXIT` included.

Part B compiles the branch's `NativeTrace` and `NativeDomain` at `208d5343` and runs them on a
Python stand-in. B11 and B13 stop the tracer process with SIGSTOP, every task of it in state `T`,
before the stand-in makes its call, so that the tracer cannot receive the stop. They then kill
the stand-in at that stop and continue the tracer with SIGCONT. B12 does not stop the tracer.

Everything is made beneath one new directory of `/var/tmp` and removed at the end. It was run
from the worktree's root as `python3 -B docs/notes/m5-mutdeep-f2-unreceived/probe.py`: exit 0,
26.3 s wall. Its output is `probe.out`.

An earlier run, before its last edit, gave the same readings in every line. It took 56.3 s, because
the probe's A12 left its tracee at an exit stop that it never resumed. That tracee held the probe's
later waits until a 10 s limit each, shown as "PROBE TIMEOUT". The fix resumes it.

The host: uid 1000, Yama `ptrace_scope` 1, kernel 6.14, 4 CPUs in the container's affinity (20 on
the host), `pid_max` 4194304.

## What it shows

**A stop the tracer has not received, then a SIGKILL** (part A).
- **A11**, the seccomp stop of `openat(new name, O_CREAT|O_WRONLY)`. The report the kernel holds is
  the seccomp stop (status 0x705). Once `kill(SIGKILL)` returns, it is the exit stop (0x605). The
  seccomp stop is never reported.
  - At the exit stop, the registers give `orig_rax` 257 and `rax` -38, and
    `PTRACE_GET_SYSCALL_INFO` gives op 0.
  - The name was never created: the kernel did not make the call.
- **A13**, the fork stop of glibc's `fork` (`clone`, 56). The fork stop is never reported either.
  - The parent's next report is its exit stop, with `orig_rax` 56 and `rax` the child's pid.
  - The child's first stop comes after it.
- **A14**, the exec stop of `execve(/usr/bin/true)`, with the exec made (`exe` is `/usr/bin/true`).
  The exec stop is never reported. The next report is the exit stop, with `orig_rax` 59 and
  `rax` 0.

**What a reading from outside shows** (A12, one thread, the tracer holding each stop):

| point | `stat` state | `/proc/<tid>/syscall` | O_CREAT name exists |
|---|---|---|---|
| (1) the seccomp stop of the open | t | 257, its arguments | no |
| (2) its syscall exit stop | t | 257, the same | yes |
| (3) a signal stop on the way out of the same call | t | 257, the same | yes |
| (4) running in user mode | R | `running` | — |
| (5) a signal stop in user mode | t | -1 | — |
| (6) the seccomp stop of `openat(fifo, O_CREAT|O_WRONLY)` | t | 257, its arguments | — |
| (7) the same, resumed, blocked in the call (no reader) | S | 257, the same | — |
| (8) the exit stop after a SIGKILL at (7) | t | 257, the same | — |

- At (8), `rax` is -512, the kernel's `-ERESTARTSYS`, as A4 of the sixth note's probe found.
- At (7), no report is pending.
- A11's exit stop reads like (1).

So:
- `t` means a ptrace stop of any kind.
- The syscall line names the call the thread is in, not the stop. It reads the same at that
  call's seccomp stop, its exit stop, a signal stop on its way out, and the exit stop after a kill.
- Only the call's own effect separates before its body from after it.
- No reading, from inside the tracee or from outside, shows whether the tracer has received a stop.

**The branch's tracer** (part B):
- **B11**: the tracer stopped before the stand-in's `O_CREAT` open, and the stand-in killed at the
  open's seccomp stop. The tracer then exits 137 with the end row, no STOP, no row of the marker,
  and no name. This is the builder's record.
- **B12**: the tracer not stopped, and the kill sent as soon as the stand-in's thread reads from
  outside as stopped in that open. In 10 of 10 runs, the tracer exits 137 with one row of the
  marker, its result -38, and no name. Alone, the tracer received the stop before the kill each
  time.
- **B13**: the tracer stopped before the stand-in's fork, and the stand-in killed at its fork stop.
  The tracer is still running 20 s later, with no end row: the child waits, parked, for an
  attribution that never comes. The probe then kills it.

## Read in the kernel's source, not on this host

This host has no kernel source, and the source sites refused the fetch (HTTP 429). From the
kernel's source as recalled (6.x):
- A SIGKILL wakes a thread at a ptrace stop and clears its traced state (`signal_wake_up`), unless
  a ptrace request holds it at that moment.
- `wait` reports a ptrace stop only for a thread still in that state (`task_stopped_code`).
- `__seccomp_filter` skips the call when a fatal signal is pending after the seccomp event's
  notification. Its comment says that such a signal may skip the tracer's notification silently.
- `ptrace_stop` returns at once when a fatal signal is already pending, so a SIGKILL that comes
  before the stop leaves no stop at all.

The rules in the seventh note rest on the measured outcomes above (A11, A13, A14, B11, B13), not
on this reading.
