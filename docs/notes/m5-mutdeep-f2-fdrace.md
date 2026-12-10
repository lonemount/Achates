# M5-mutdeep-f2: a returned descriptor gone (closed, or its number reused) when the tracer reads it

Architect, 2026-10-14, on `b7479e50`. Evidence for the fifteenth note of 2026-10-14 to the fourth amendment
(`plan/M5-tasks.md`; decision "M5-mutdeep-f2, step 1, a returned descriptor gone at the call's end").

## The builder's stop, read

`docs/notes/m5-mutdeep-f2-domain-data/r-resume/cases-exact/`: the fourth P37 command's trace (107 lines, no end
row) and its stderr, `pid=35113 command=[... NativeDomain ...] read=stat /proc/35113/fd/7 errno=2 fd-owner=1000`.

- Rows 72 to 107 are the helper's main thread, 35107, granting: every grant's `openat` returns 8, so 7 is held
  throughout. That is the Landlock ruleset (`landlock_create_ruleset` is not traced), which `close(rules)`
  (`mutation/NativeDomain.java`:173) frees after `landlock_restrict_self` (:172).
- 35113 is another thread of the same JVM (the tracer gives a thread its process's command). Its open got 7, so it
  came after :173 and before :134, while 3 to 6 were still open. Its row is not in the record: the tracer stopped
  before writing it, so which file it opened is not recorded.
- `execute` (:127-136) then calls `close_range(3, ~0, 0)` (:134) from the main thread and `execve` (:135). The JVM's
  other threads run until the exec kills them. So the main thread closed a descriptor it does not hold, while 35113
  was held at its exit stop and the tracer was reading it: `ENOENT`, with the task's `fd` directory still uid 1000
  (dumpable, so not X3).
- The sixth note's not-claimed line said that a returned descriptor another thread closes "needs a thread that closes
  a descriptor it does not hold. No check or test of the module does either." On the head the domain's helper does:
  it runs before every K0 listing, every K1 to K5d command, every pass line and `MutationDomainTest`'s cases.

## The probe

`probe.py` (the driver), `plant.py` (the stand-in), `psi1-prototype.diff` (written by the probe), `probe.out`.
Run from the worktree's root: `python3 -B docs/notes/m5-mutdeep-f2-fdrace/probe.py`, 16.7 s (`probe.out`: the committed
run, under `env -i`; three earlier runs while it was written gave the same shape, with counts a few rows apart). Its scratch is one new
directory beneath `/var/tmp`, removed at the end. No achates command, no Gradle, nothing written in the checkout
except the diff beside the probe.

`plant.py MODE MARKER COUNT`: a second thread watches `/proc/self/fd/<k>` with `readlink` (not traced) and acts once
the link names the marker; the first thread opens the marker COUNT times, each at the lowest free number `k`. MODE
`gone` closes `k`; `file` `dup2`s `/etc/hostname` onto it; `pipe` `dup2`s a pipe's read end onto it.

### Part A: the kernel, no tracer

| | what | measured |
|---|---|---|
| A1 | `pidfd_getfd` and `kcmp(KCMP_FILES)` from a parent on its child | `pidfd_open` works; `pidfd_getfd` EPERM (held, closed and reused alike); `kcmp` EPERM, even on itself: the container's filter refuses both |
| A2 | `PTRACE_INTERRUPT` | EIO on a tracee attached by `PTRACE_TRACEME` (as `NativeTrace` attaches); 0, then a stop with event 128, on one attached by `PTRACE_SEIZE` |
| A3 | a seized thread waiting in vfork (`posix_spawn`) for a child that the same tracer holds at a stop | `PTRACE_INTERRUPT` 0, but no stop within 0.5 s; it stops at once when the child is resumed |
| A4 | Landlock (READ_FILE handled, no rule), restricted by the main thread of a process with a second thread | the restricting thread's open of `/etc/hostname` EACCES; the second thread's open succeeds |

### Part B: the head's `NativeTrace` on the plant (200 opens a run)

- B1, `gone`: 5 of 5 runs stop (exit 2, no end row) at their first marker open, `stat /proc/<pid>/fd/6 errno=2
  fd-owner=1000`, the builder's stop.
- B2, `file`: no stop; 188 of the marker's 200 open rows name `/etc/hostname`, type regular file. The head's
  `TraceKinds` with a table that does not admit the marker's place (`system,directories`) reds 12 of the 200.
- B2, `pipe`: no stop; 186 name the descriptor's literal, type `endpoint` (admitted whatever the table), and one the
  literal `unnamed` (Y1, the number moved between the link's reads); the same judge reds 14 of the 200.

So the gone half stops the trace, and the reused half is silent: 188 and 186 opens of a file the table does not admit
pass on another object's place.

### Part C: the prototype of Ψ1 and Ψ2 (exact replacements in a copy; not the builder's code)

- C1, each mode twice, 200 opens: exit 0, end row, no stop. `gone`: 191 rows `unknown` at the marker in each run, the
  rest the marker, regular file. `file`: 188 and 183 `unnamed` at the marker; `pipe`: 192 and 190. No row names
  `/etc/hostname` or `endpoint` for a marker open. One `file` row is the descriptor's literal, `unnamed`: Y1 at work
  when the number moved between the link's `stat` and its string, and red either way.
- C2, the head's `TraceKinds` on the first record of each mode:
  - `gone` (`unknown` at the marker's place, `scratch`): 0 of 200 red with `scratch,system,directories`; 191 with
    `scratch,system` (X4: `directories` absent); 200 with `system,directories` (the place absent);
  - `file` and `pipe` (`unnamed`): every `unnamed` row red under all three tables (188; 192); with
    `system,directories` all 200.
- C3, workloads with no plant: `java -version` (51 successful descriptor rows), `javac` (81), a bash with
  `/proc/self/stat`, a listing, `exec 3</dev/null; cat /dev/fd/3`, a process substitution and a created file (47),
  `git --no-optional-locks status` of the worktree (4,375), an open of `/dev/ptmx` (24), and the domain helper on
  `/usr/bin/true` three times (105 each): Ψ changes 0 rows.

## Not measured

- How often the helper's race hits under T or K0: the builder's one of four P37 commands is the record; none of K0's
  24 listings at `9bd16e6f` and no T series stopped on it; C3's three helper runs did not hit it.
- Which file 35113 opened.
- The race-free order (every sharer stopped before the call) was not built: A2 and A3 show what it would need.
