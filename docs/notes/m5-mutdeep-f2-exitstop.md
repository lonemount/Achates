# M5-mutdeep-f2: a request at a stop a SIGKILL has ended (the exit stop's register read)

Architect, 2026-10-15, on `d46e15f7`. Evidence for the twenty-second note of 2026-10-15 to the fourth amendment
(`plan/M5-tasks.md`; decision "M5-mutdeep-f2, step 1, a request at a stop a SIGKILL has ended").

The builder's forced I6 run stopped in the self-test: the TraceKinds crash-table target's trace ended at
`read=ptrace 12 errno=3 fd-owner=0` (`NativeTrace.dying`'s strict `PTRACE_GETREGS` at an exit stop), with no end row
(`docs/notes/m5-mutdeep-f2-sha-stop.md`). The same bytes had passed before. This note measures why.

## The probe

`docs/notes/m5-mutdeep-f2-exitstop/probe.py`, run as its usage line says
(`env -i PATH=/usr/bin:/bin python3 -B docs/notes/m5-mutdeep-f2-exitstop/probe.py 12`), 342 s, its scratch one new
directory beneath `/var/tmp`, removed at its end. No achates command, no Gradle, nothing of the checkout written. Its
output: `probe.out` beside it.

- **Part A, the kernel.** A Python tracer (ctypes) with NativeTrace's options (`PTRACE_O_TRACEEXIT` among them) and a
  filter on `openat` and `execve`. Each case holds the stop under test by not resuming it, makes the event under test
  happen, waits for its effect, and only then makes its requests: the order is forced, never timed.
- **Part B, the head's tracer.** `mutation/` at the head, unchanged, compiled as the self-test compiles it; the
  self-test's crash table (`RunCatalog.crashChecks`, 17 targets), each traced 12 times; then the TraceKinds target 60
  times beside one busy shell loop per CPU the JVM reports (20; the container has 4 cores).
- **Part C, a copy that prints.** The head's `NativeTrace` with lines that print each exit stop's `orig_rax` and every
  ESRCH, and two probe switches: a spin before the exit stop's register read (a measurement of the window, never a
  case), and the note's rule as a prototype.
- **Part D, the domain helper's exec.** The copy, tracing `NativeDomain --scratch … --store … -- /usr/bin/true`.

## What it shows

**A. The kernel** (Linux 6.14; `probe.out`, lines `A1` to `A8`).

| case | the exit stop | then | the tracer's requests |
|---|---|---|---|
| A1c | a thread's own `exit` (60), others alive | nothing | `GETREGS` `orig_rax` 60 |
| A1 | the same, held | a sibling's `exit_group(3)` | `GETREGS`, `GETEVENTMSG`, `GET_SYSCALL_INFO`, `PTRACE_CONT`: ESRCH; the thread a zombie, its `Tgid` readable; its next report its termination (status 3) |
| A2 | the same, held | a SIGKILL from outside | ESRCH |
| A3 | entered in the group's exit (the leader's `exit_group`) | a SIGKILL from outside | `GETREGS` reads (`orig_rax` 0, `rax` -512): held |
| A4, A4c | a single thread's own `exit` (60) | a SIGKILL from outside, or none | `GETREGS` reads (60): held; the last thread's exit starts its group's exit |
| A5, A5c | a thread (in `read`) killed by a sibling's exec | a SIGKILL from outside, or none | ESRCH; or reads (`orig_rax` 0, `rax` -512). The exec-ing thread's own exit stop: `orig_rax` 59, `rax` -11 (the exec unmade) |
| A5p, A5pc | a thread in a traced FIFO `openat` (a pending entry) killed by a sibling's exec | a SIGKILL from outside, or none | ESRCH; or reads (`orig_rax` 257, `rax` -512): the call's result is in the stop only |
| A6 | a thread's own `exit`, not received | a sibling's `exit_group` | the exit stop's report goes; its termination comes in its place |
| A7 | the first stop (the child's `SIGSTOP`) | a SIGKILL | `SETOPTIONS` ESRCH; the next report its termination (signal 9) |
| A8 | a thread's own `exit`, held | a sibling's exec, then made | ESRCH; the exec stop follows and `/usr/bin/true` exits 0 |

So the exit stop is held against a SIGKILL only when its thread entered it in its group's exit (A3, A4). The source as
read (Linux 6.14, `kernel/exit.c`, not on this host): `do_exit` calls `synchronize_group_exit` before
`ptrace_event(PTRACE_EVENT_EXIT)`, and that starts the group's exit when the last thread exits; a signal sent to a group
already exiting is dropped. A thread that ends alone while others live, or that an exec kills, enters a stop the next
SIGKILL to its group ends: another thread's `exit_group`, a kill from outside, an exec's own kill (A1, A2, A5, A8).

The kernel's documentation (man-pages 6.19, `ptrace(2)`) allows exactly this. "Death under ptrace": "The tracer cannot
assume that the ptrace-stopped tracee exists. There are many scenarios when the tracee may die while stopped (such as
SIGKILL). Therefore, the tracer must be prepared to handle an ESRCH error on any ptrace operation. … The tracer needs to
keep track of the stopped/running state of the tracee, and interpret ESRCH as "tracee died unexpectedly" only if it
knows that the tracee has been observed to enter ptrace-stop." BUGS: "A SIGKILL signal may still cause a
PTRACE_EVENT_EXIT stop before actual signal death. This may be changed in the future; SIGKILL is meant to always
immediately kill tasks even under ptrace." Its `PTRACE_EVENT_EXIT` entry says the tracee "needs to be PTRACE_CONTed or
PTRACE_DETACHed to finish exiting", which A1, A2, A5 and A8 show is not so for these stops.

**B. The head, unchanged.** In the kept run, one of 204 crash-table runs stopped, the TraceKinds target's, at
`read=ptrace 12 errno=3 fd-owner=0`: the builder's stop. Two earlier runs of the same script (before A8 and D were added;
their B part the same code) stopped once each in 204, at References' `check` and `reflective` targets, the same read.
So 3 in 612. Beside 20 busy loops, 0 in 60. The NativeTrace target's 12 lines are its own expected stop (its
delegation needs a record directory the crash row withholds), not the tracer's.

**C. Where the window is.** Each run of the TraceKinds target has 15 exit stops: one thread ends by its own `exit`
(60), one calls `exit_group` (231), and 13 die in its exit (202, `futex`). In 12 of 12 runs the tracer's resume of the
lone exit's stop is refused with ESRCH: the group's exit ends that stop between the register read and the resume, every
time. The builder's stop is the run where it came one request earlier. A spin of 2 ms or 20 ms before the register read
makes the head stop in 12 of 12 runs. The note's rule as a prototype never stops: with the spin, each run has exactly
one unread exit stop (nothing held, no exec in its group) and every record (rows with pids masked, and the end row)
equals the natural run's; without it, the same.

**D. An exec in a group with other threads, on the head.** Every domain command is one: the helper is a JVM that
execs its command. Each of 12 runs: the exec kills 17 threads, each exit stop read while the exec is pending (192 in
`futex`, 12 in user mode, `orig_rax` -1), then the command's `exit_group`; no stop. These stops are held until the
tracer resumes them (A5c), and no rule may stop on an exec alone.

## Reading of the head's code

- `NativeTrace.dying` (:572 to :600) runs at every exit stop, reads the registers strictly (:574, the one
  `request(…, true)`), and returns at once for a thread that holds nothing and whose last call is no call of the eight
  and no fork. So for a thread that ended alone the registers add no row.
- `forget` (:601) writes a pending entry with -38 at a termination (X2's last bullet), on the premise that the tracer's
  own resume ended a held exit stop. Read, not run: on A5p's thread in A6's order (its exit stop ended before the
  tracer receives it), the head writes that row, with no read of what the call did.
- `NativeTraceProbe.nonAcknowledging` (D1's stand-in owner) makes every request strict through `NativeTrace.ptrace`,
  its resumes and `GETEVENTMSG` included.
