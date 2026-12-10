# M5-mutdeep-f2: (ю4)'s held copy, and (ю1) to (ю12) swept for the same class

Architect, 2026-10-15, on `2d2cae09`. Evidence for the amendment of 2026-10-15 to the twenty-second note
(`plan/M5-tasks.md`; decision "M5-mutdeep-f2, step 1, a request at a stop a SIGKILL has ended", its amendment). It answers
the builder's stop before the Ю commit (`docs/notes/m5-mutdeep-f2-yu4-hold-stop.md`, at `2d2cae09`).

## The probe

`docs/notes/m5-mutdeep-f2-yuhold/probe.py`, run as its usage line says
(`env -i PATH=/usr/bin:/bin python3 -B docs/notes/m5-mutdeep-f2-yuhold/probe.py 5`), 150 s, its scratch one new directory
beneath `/var/tmp`, removed at its end. No achates command, no Gradle, nothing of the checkout written. Output: `probe.out`.

- **The held copy.** `mutation/NativeTrace.java` at the head, with two exact substitutions, each matched once: both
  `waitFor` calls of `run` (the first report's, `long first=…`, and the loop's, `long pid=…`) go through `Hold.next`, a
  small class beside it. Before each `wait4` the copy writes `wait <pid of the last report passed to run's body>` on one
  FIFO, after it `report <pid> <status>`, and reads one byte from another: `c` goes on as the head does, `d` (at a report
  of an exit-event stop, nothing kept) keeps that report and passes it to nothing, `r` (at a `wait`, a report kept)
  passes the kept report to `run`'s body in place of a `wait4`. Anything else is the copy's own stop. The body, every
  request and every resume are the head's bytes, so every outcome below is the head's.
- **The stand-in** (`YuStand`, Java, starting no other process): T, E and M, each moved by one byte on its own FIFO,
  every pointer and downcall made before it reports its tids. T opens its marker and later ends by its own `exit`, or
  blocks in a FIFO `openat` or in `read`, or opens its marker on its byte, or starts a thread on its byte. E execs
  `/usr/bin/true` (or `/usr/bin/env /usr/bin/true`). M calls `exit_group(3)` on its byte.
- **The case** is a Python driver. It answers the copy's lines, writes the stand-in's bytes, sends signals (ordered by
  `kill`'s return) and reads `/proc/<tid>/stat`, `/proc/<tid>/syscall` and `/proc/<pid>/comm` until a named state. No
  sleep, timer or count orders anything; each wait is bounded by 20 s, which only ends a run as a failure.
- **(ю3)** runs the head's tracer unchanged, held by `SIGSTOP` as H1's cases hold it.
- **A third tree, `cleanup`,** is the held copy with one more substitution, a prototype of the proposed Ю6: after its
  kill, `run`'s `finally` resumes every task it knows, results not read, before it waits for them. Only the row so named
  runs it.

## What it shows (5 runs of each row)

| row | the order, as forced (5 of 5) | the head's outcome (5 of 5) | the row's "on the head" |
|---|---|---|---|
| (ю1) | held at T's exit report, T `t` (syscall 60); M's `exit_group(3)`; T `Z` while held | exit 2, `ptrace 12` errno 3, no end row | the same |
| (ю2) | the same, with a kill from outside | the same | the same |
| (ю3) | the head's tracer `SIGSTOP`ped (every task `T`); T `t` at syscall 60; `exit_group`; T `Z`; `SIGCONT` | end 3, T's marker row once, no stop | passes: the same |
| (ю4), FIFO-only | held at T's exit report; E `t` at syscall 59, its `execve`'s seccomp stop, unreceived; T still `t` | released first: T's registers read, end 0, no ESRCH | not forceable (the builder's stop) |
| (ю4), one kept | T's exit report kept (`d`), T `t`; E's `execve` seccomp report passed (`c`); held at `wait E`; T `Z`, E `D`; `r` | exit 2, `ptrace 12` errno 3 | the same |
| (ю5) | T `S` in the FIFO `openat`; E's exec; held at T's exit report, T `t`; kill; T `Z` while held | exit 2, `ptrace 12` errno 3, no row of the `openat` | the same |
| (ю6) | T `S` in the FIFO `openat`; E's seccomp report passed; held at `wait E`; T `t` after `S`; kill; T `Z` | exit 2, `open /proc/<T>/status` errno 2 (ENOENT); E's `execve` row -11 written before | **wrong**: "the `openat`'s row with -38 and an end row" |
| (ю7) | T `S` in `read`; E's exec; held at T's exit report, T `t`; kill; T `Z` | exit 2, `ptrace 12` errno 3 | the same |
| (ю8) | held at T's `O_CREAT` open's seccomp stop, marker absent; kill | end 137, the row once, -38 | the same |
| (ю9) | held at that open's syscall exit stop, marker present; kill | end 137, the row once, its descriptor | the same |
| (ю10) | held at T's clone event (syscall 56); kill | end 137, no stop | the same |
| (ю11), a non-leader's exec | held at E's exec stop into `true` (under the group's pid); kill | **the tracer never ends**: at the limit, its `run` frame at `NativeTrace.java`:668 (the `finally`'s `wait4`), the stand-in `t` at syscall 59 | "the exec's row and the new command" |
| (ю11), the same, `cleanup` | the same | exit 2, "unreceived exec stop of a non-leader thread: former id unavailable" | — |
| (ю11), a leader's exec | E execs `/usr/bin/env /usr/bin/true`; held at env's exec stop into `true` (by `comm`); kill | end 137; `execve` rows of `java`, `env` and `true` | the same |
| (ю12) | held at the first report (the child's `SIGSTOP` stop); the child killed | exit 2, `ptrace 16896` errno 3 | the same |

## Reading

1. **(ю4) is a member of the class the brief names:** a forced-order test whose hold blocks the only thread that can make
   the progress its order needs. E's `execve` is traced (`NativeTrace.Child.filter`, `CALLS`), so while the copy is held
   after T's exit report, E waits at its seccomp stop for the held loop; released first, the loop reads T's registers
   while T's stop is still held (5 of 5: end 0). No order of the FIFO-only copy forces it. E's entry must be passed
   before T's report is held. Once it is passed, nothing more of the tracer stands between E and its exec's kill
   ((ю6) measures it: held at `wait E`, the kill comes with no report handled), so that kill races T's report (A6).
2. **Keeping one received exit stop forces it.** The kept report enters `run`'s body later, with the kernel's state at
   that time. The sequence of reports the body handles, each with the state at its handling, is one the head's `run`
   can be given in a real run: E's entry, then T's exit stop received after it and ended by E's exec before its register
   read. Only the time at which the report is taken from the kernel moves. During the hold at `wait E`, T reaches `Z`
   needing nothing of the tracer (E `D`: its exec's `de_thread`, waiting for the killed threads).
3. **No other row is a member.** At each hold, what must happen before the release needs no report handled. Exits and
   kills end the stops or need nothing (ю1, ю2, ю5, ю7, ю8 to ю12). E's exec runs past its passed seccomp stop to
   its kill (ю6). T's own exit runs while the tracer is stopped by `SIGSTOP` (ю3). Measured, 5 of 5 each.
4. **The product has a member: `run`'s `finally`.** After a stop thrown while the tracer holds a received exit stop
   that was entered in its group's exit, the `finally` kills (dropped: the group is already exiting, A3) and then
   waits for every task. That stop's report never comes again, and only this tracer's resume would end it, so the tracer
   never ends. Measured: (ю11) with a non-leader's exec (X2's and U4's named stop, thrown in `dying` at the new image's
   exit stop) hung 5 of 5 at `NativeTrace.java`:668. The prototype, a resume of every known task after the kill, exits 2
   with that stop's name, 5 of 5. On the head this hangs every stop thrown at a held exit stop: `dying`'s throws, X3's
   strict reads there, and after Ю, Ю2's stop at the exec-ing thread's exit stop, which (ю6) and (ю7) reach as built.
   The note's sweep listed the `finally`'s resumes as checked; its wait was not read.
5. **(ю11) needs a leader's exec.** A Java stand-in's E is never its group's leader: the launcher runs `main` in a new
   thread. A non-leader's exec stop ended at receipt is X2's named stop, so "the exec's row and the new command" holds
   only for the leader's exec. With `/usr/bin/env` between, env's exec into `true` is the leader's (5 of 5).
6. **(ю6)'s "on the head" was read, not run, and was wrong.** T's termination comes with no exit stop handled. `forget`
   writes the pending `openat` with -38, and `record`'s `rowType` asks `group(T)`, which T never cached. So it opens
   `/proc/<T>/status` after T is reaped: ENOENT, X3's strict stop. Under Ю2 the Tgid kept from the first report is
   `group`'s value. No `/proc` read happens at a termination.
7. **(ю12) holds at the first report,** which `run` takes before its loop, so the copy's handshakes go around both
   `waitFor` calls of `run`. The `finally`'s reap is not one: it is the stop's own path, and nothing is judged after it
   but the stop.

## Runs

A first whole run at 1 per row (33 s) found (ю11)'s limit and (ю6)'s stop. A debugging script beneath `/var/tmp` re-ran
(ю11)'s non-leader form twice: once to read the tasks' states, once with `jstack` on the copy's pid. Both times the copy
was in `run`'s `finally` at line 668, and the stand-in `t` at syscall 59. The probe then gained the `cleanup` tree, roles
for pids in its stop lines, and the limit's diagnostic. It was run whole at 5 per row twice (150 s each); the second
run's output is `probe.out`, and the first's is not kept (the same outcomes, with pids in two order lines). Every scratch
was removed after its run. No gate; `main` is not merged.
