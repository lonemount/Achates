# M5-mutdeep-f2: a tracee gone or unreadable when the tracer reads it (architect, 2026-10-14)

The evidence for the sixth note of 2026-10-14 to the fourth amendment (`plan/M5-tasks.md`;
decision "M5-mutdeep-f2, step 1, a tracee gone or unreadable at the tracer's read"), after the
builder's stop at `ddf9d2cf`.

## The stop, read from the builder's record

`docs/notes/m5-mutdeep-f2-domain-data/j10-O/final-base/` (the record has no end row).

- Pid 66365 was `RunCommandTest`'s stand-in, `bash /tmp/junit-…/main ex.Q#q(II)I`. Its last
  complete row is its open of that script (descriptor 3). Its child 66369 was `sleep 30`, the
  stand-in's answer to a line whose first argument is 13.
- The record's last rows are the Gradle worker's thread 55463: a listing of `/proc`, then each
  process's `stat`, then `66369/stat` and `66365/stat` again. That is `ProcessHandle.descendants()`
  and the checks before `destroyForcibly`. On a timeout, `BatchProcess` kills the descendants and
  then the process with SIGKILL (`frontend/conformance/src/main/java/achates/conformance/BatchProcess.java`:201-202).
- The stop names `/proc/66365/fd/3`. The read that failed is `NativeTrace.type` on a returned
  descriptor at an exit stop (`mutation/NativeTrace.java`:259-261). Which call returned it is not
  in the record. The kill's timing is consistent with the class below. Part A reproduces it
  deterministically.

## The probe

`probe.py` drives ptrace itself in part A, the way `NativeTrace` does on x86-64:
`PTRACE_TRACEME` and a stop, then `no_new_privs` and a seccomp filter that returns TRACE for
`openat`. From a seccomp stop it resumes with `PTRACE_SYSCALL` to reach the call's exit stop, and
with `PTRACE_CONT` otherwise. Part B compiles the branch's `NativeTrace` and `NativeDomain` (as
`test-reads.sh` does) and runs the tracer on small targets. Everything is made beneath one new
directory of `/var/tmp`, removed at the end.

It was run once after its last edit, from the worktree's root, as
`python3 -B docs/notes/m5-mutdeep-f2-race/probe.py`: exit 0, 13.7 s wall. Its output is
`probe.out`.

Earlier runs:
- The first hung in A8 on the probe's own race (its grandchild read its parent after the parent
  had exited) and was ended at 300 s by `timeout`. Its scratch was removed by hand.
- Four complete runs followed, as A9, its `PTRACE_GETSIGINFO`, the fix of its parse, A10 and
  A10's `si_code` were added. They agree with `probe.out` on every reading they had, but one. A10's
  first form read the state `R` once, 0.2 s after the kill, on a host whose load was 4.4: the
  tracee had not yet reached its exit stop. Its request was still served at the exit stop, and the
  next report was the termination, as here.
- B1's counts differ between runs, as a race's must. Across the five complete runs, 9, 7, 7, 6 and
  8 of 10 runs stopped. Two runs also stopped once at the descriptor, the builder's error.

The host: uid 1000, no capability, Yama `ptrace_scope` 1, `fs.suid_dumpable` 2, kernel 6.14.

## What it shows

**A SIGKILL at a stop the tracer holds** (the class's first cause).
- **A1**, the tracer's options: a SIGKILL at the exit stop of `openat(marker)`, the stop not
  resumed. 0.2 s later the tracee is a zombie. Its `fd` directory is uid 0, the descriptor's link
  and type are EACCES, and `cwd` is ENOENT. `PTRACE_GET_SYSCALL_INFO` and `PTRACE_CONT` for the
  stop are ESRCH. This is the builder's error.
- **A2**, with `PTRACE_O_TRACEEXIT`: the same kill. 0.2 s later the tracee is stopped at
  `PTRACE_EVENT_EXIT`. Its `fd` directory is uid 1000, and the link (the marker), the type
  (regular file) and `cwd` read as before the kill. `PTRACE_GET_SYSCALL_INFO` for the stop the
  tracer had received answers op 0, the exit stop's. The exit stop is the next report, and its
  registers give `orig_rax` 257 and `rax` 3. A second SIGKILL leaves it stopped, its state still
  readable.
- **A3**: a SIGKILL at the seccomp stop of an `O_CREAT` open of a new name. At the exit stop,
  `rax` is -38 (ENOSYS), and the name was never created: the kernel did not make the call.
- **A4**: a SIGKILL while `openat` of a FIFO blocks, after the tracer resumed it from its
  seccomp stop. No syscall exit stop is reported. The exit stop comes next, with `rax` -512.
- **A9**: a SIGKILL at the fork stop of glibc's `fork`. `PTRACE_GETEVENTMSG` then answers 9, the
  exit stop's message, not the child's pid. `PTRACE_GETSIGINFO` after it gives `si_code` 0x605,
  the exit event's. At the exit stop, `orig_rax` is 56 (`clone`) and `rax` is the new process's
  pid, which its first stop confirms.
- **A10**: a SIGKILL at the seccomp stop of an `O_CREAT` open, after the tracer read it, then the
  tracer's `PTRACE_SYSCALL` for that stop. 0.2 s after the kill the tracee is at its exit stop
  (`si_code` 0x605), and the request is served there. The next report is the termination, with no
  exit stop reported, and the name was never created. So a resume ends whichever stop the tracee
  is in. An entry still pending at termination is a call the kernel did not make.

**A tracee that is not dumpable** (the class's second cause).
- **A5**: the tracee calls `prctl(PR_SET_DUMPABLE, 0)` and then opens the marker. Its `fd`
  directory is uid 0, and `cwd` is EACCES. A new open of its memory is EACCES and
  `PTRACE_PEEKDATA` is EIO, but a memory descriptor opened before the `prctl` still reads. At
  the exit stop, the descriptor's link and type are EACCES, while `PTRACE_GET_SYSCALL_INFO`
  answers: the tracee is alive.
- **A6**: an exec of an execute-only copy of `cat` (mode 0111) succeeds under the trace, and
  every later read is refused as in A5.

**Not causes.**
- **A7**: a setuid-root binary (`passwd --help`) under `no_new_privs` keeps `Uid` 1000 four times
  and stays dumpable. Every read succeeds.
- **A8**: an orphan, reparented to pid 1 (`PPid=1`), under Yama's relational scope. A new open of
  its memory and `PTRACE_PEEKDATA` both read its path. Yama exempts a process's own tracer.

**The branch's NativeTrace** (part B).
- **B0**, a `cat`: exit 0, its end row.
- **B1**, a loop of opens killed by SIGKILL from its parent after 0.3 s, 10 runs: 8 stop at the
  resume (`ptrace 7 pid …: errno 3`, ESRCH), and 2 end with their end row. In earlier runs the
  descriptor's refusal (`AccessDeniedException: /proc/<pid>/fd/6`) also appeared.
- **B2**, `prctl(PR_SET_DUMPABLE, 0)` and then an open: a stop, `AccessDeniedException` on the
  returned descriptor.
- **B3**, an orphan that execs and opens: exit 0, its end row.
- **B4** to **B6**, refused opens: beneath a directory of mode 000 (EACCES), through a file
  (ENOTDIR), and of a link to itself (ELOOP). Each stops the trace, though the kernel only
  refused the call (`type`'s `stat`; `canonical`'s 41-link limit).
- **B8** to **B10**, a descriptor argument that names no path. A relative name against a closed
  descriptor, against a pipe, and `getdents64` of a pipe each stop the trace (`absolute` and
  `entry` require a path).
- **B7**, a successful exec through `/proc/self/fd/6` of a close-on-exec descriptor: exit 0. But
  its row's real path is `/proc/4737/fd/6`, type `absent`. The walk runs at the exec stop, after
  the exec closed the descriptor: a wrong row, silently.

## Read from the code (`ddf9d2cf`)

- `OPTIONS` (`mutation/NativeTrace.java`:16) has no `PTRACE_O_TRACEEXIT` (64).
- `ptrace` (:30) makes every refusal a stop, the resumes included. The last branch of `run` (:358)
  resumes any other event stop with its stop signal.
- `canonical` (:215) reads a component with `Files.isSymbolicLink` and `Files.exists`, which
  return false on any failure. So a refused component reads as a missing one: B4's real path,
  and the builder's `/proc/66365/fd/3` before `type` threw. `type` (:123) maps ENOENT to `absent`
  and lets any other failure stop the trace.
- `record` (:256) walks a refused call's path and an exec's path at the stop where it writes the
  row, after `exec` has already changed the tracee (B7).
- `exe`, `maps` and `environ` are not read.
