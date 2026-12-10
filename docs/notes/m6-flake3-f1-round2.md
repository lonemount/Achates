# M6-flake3-f1: round-1 F1 repair

Builder, 2026-10-20, lane L1 (nproc 2, cpuset `8,10`, cpu.max
`200000 100000`). Base `689f0d07`. This note supersedes the deadline design
in `m6-flake3-f1-waits.md`; that file preserves the first round's record.

## Lifetime and evidence

The person's round-2 brief requires that no diagnostic deadline end a case.
The repair removes `HeldDeadline` altogether. `HeldWait` records a wait's
begin/end; it neither reads a clock nor ends the wait. Readiness, tracer
stopping, FIFO state, descriptor discovery, go byte, observer completion,
output EOF and tracer exit all wait for their original events. The unchanged
60-second test guard remains responsible for a hung case. There is no retry,
skip, new case time assertion, or changed row/syscall/type/completion check.

The tracee reports observer readiness, descriptor discovery, go byte, FIFO
open and observer completion. Each record includes the process ID and Java
thread ID (the latter is not the kernel TID). The guard separately enumerates
kernel TIDs with their states and syscall text. The driver reports each of
its waits. Its independent output reader forwards the tracer/tracee's output
as they arrive, including an incomplete final line, even while the driver is
waiting for another event. Complete diagnostic lines do not enter the
readiness/action protocol queue. At the guard, begin records without a
matching end form an explicit pending-waits list, followed by every process's
task evidence, all captured before cleanup. This answers review O1: tracee
evidence no longer depends on the driver's named wait ending first.

The tracee prepares its diagnostic messages before readiness and emits them
using raw `write(2)` calls. The messages use Java 21's preview foreign-memory
API (`Arena.ofAuto().allocateUtf8String`); their memory segments retain their
scope and include a trailing NUL, which is excluded from the write length.
This preparation matters because the tracer is deliberately signal-stopped
while the FIFO observer acts: lazy class loading or console formatting in
that window can itself require a traced file open. The diagnostic path and
native-call arities are exercised before readiness. The FIFO reader remains
nonblocking and retained until the opener's `t` stop; the original syscall
assertion still follows that event.

## Development stop captured by the guard

The first development class run (before message preparation) had 59/60
passing tests; held `gone` reached the guard, class 132.707 s, XML timestamp
`2026-10-20T01:16:03`. Its new evidence retained all three pending waits:

```text
pid=3985 thread=17 observer finding FIFO descriptor /tmp/junit-3070461776026163724/psi-held-gone/fifo
pid=3985 thread=1 FIFO openat
pid=3945 thread=1 psi-held-acted line
```

The driver (3945) was sleeping, its reader thread 3982 in `read(0)`; tracer
3963 and every listed tracer task were `T`. The tracee's opener 4004 was `t`
in `257 ... 0x41 0x180 ...`; another JVM thread 4011 was also `t` in
`257 ... 0x80000 ...`. The report retained all other JVM task states/syscalls
before killing the tree. This is evidence of an additional traced file open
while the tracer was held, not proof of which Java initializer caused it.
Preparing messages before readiness removes that instrumentation work from
the held window. Saved development XML: untracked
`build/m6-flake3-f1/round2/development-class.xml`.

## Review fixture's early-stop assertion

The person's repair brief explicitly says a diagnostic deadline, if retained,
"reports and never ends a case" and specifically requires review checks 1
and 2. The existing `review/M6-flake3-f1 --deep` check 3 instead requires a
standalone held driver with a silent `cat` to exit before 60 seconds. These
are incompatible requirements. The guard plant now checks the missing-ready
case at the actual 60-second guard, including its named pending wait and live
descendant syscall evidence. The reviewer owns check 3; this branch does not
edit or skip it. Round 2 must reconcile that assertion with the person's
brief. The gate form runs only check 1.

Validation results are recorded in `docs/runs/M6.md`, round-2 section.
