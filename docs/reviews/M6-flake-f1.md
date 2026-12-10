status: approved

Diff range: `main...M6-flake-f1` (inherited triage record at `f6015a8b`;
builder claim at `ce2d7809`, fix at `54316f9e`). Implementation scope: `mutation/NativeDomain.java`
and `frontend/cli/src/test/java/achates/cli/MutationNativeDomainTest.java`.

Implements `docs/runs/M6.md`, “M6-flake”, “Owner and fix”, items 1–4;
PLAN §9.6 and §10.3. API reading: `docs/notes/m6-flake-f1.md`.

Property to review: every syscall downcall, arities 0–6, captures errno
before control returns to Java; each Java thread owns its capture segment;
`errno()` reads only that saved state. No assertion, tolerance list or
retry in the existing native-trace tests or production tracing changes.
`NativeTrace.link` and `unreadable` already carry the primary error as an
integer across diagnostic syscalls, retaining the captured errno in the
stop message.

The fast plant runs an invalid syscall (-1, ENOSYS=38), then an independently
linked `close(-1)` downcall (EBADF=9), and only then reads `NativeDomain.errno()`.
The close's own capture segment verifies its error. Original helper
(`main` and branch base share blob `c43b6315b802f6d302497b051dccb7cd55613899`):
plant fails with `close-errno=9 saved-errno=9`. Fixed helper: all seven
arities report `close-errno=9 saved-errno=38`. It also checks the exact
`require` stop message and isolation from another Java thread's syscall.
Both unchanged-plant runs are recorded in `docs/runs/M6.md`, “M6-flake-f1”,
with XML reports and command logs in `docs/runs/M6-flake-f1/`.

Lane S1 acceptance passed: the plant; unchanged `MutationNativeTraceTest`
alone once (59 tests); both root commands (517 CLI tests each), second with
`--rerun-tasks` so it actually executes. No failures/errors/skips, no native
stop or errno reported. Root wall times 278.167 / 407.707 s. The pre-fix root
also passed; these runs do not establish the cause of the historical stop.
**No gate on S1**, by the task's lane brief. Lane T's single foreground
`make gate` on `51f81808` passed, exit 0: all 120 check rows / 97 review
sets ok (19 memo hits), wall 433.1/600 s, C1234.3/f1.02 = 1210.1/2400
CPU s, Q4/1; no cap failure, cancellation or wall-limit end. Lane checks:
`nproc=4`, cpuset `0,2,4,6`, 7 GiB; no other timed work alongside.
The table is in `docs/notes/m6-flake-f1.md`; output and timings are in
`docs/runs/M6.md`, “M6-flake-f1”, and
`docs/runs/M6-flake-f1/gate-lane-t.log.gz`. Task moved to Done;
review remains requested for the reviewer's step.

## Review, round 1 (reviewer, 2026-10-19): APPROVED, no finding

Range read: `main...M6-flake-f1` on `bb61b6f2` (`git diff --stat`: `mutation/NativeDomain.java`,
`frontend/cli/src/test/java/achates/cli/MutationNativeDomainTest.java`, records and notes only). Spec read:
`docs/runs/M6.md`, "M6-flake", "Owner and fix", items 1–4; `docs/notes/m6-flake-f1.md`; the JDK 21
`Linker.Option.captureCallState` contract as the note quotes it. No golden changed, `docs/promise/**` untouched,
no Lean, no `assumes` word. No native-trace test, tolerance list or retry changed: the diff touches only the helper's
seven handles, `call` and `errno()`.

**Property.** Every syscall downcall of `mutation/NativeDomain.java`, arities 0–6, captures errno before control
returns to Java; each Java thread owns its capture segment; `errno()` reads only that saved state, and `require`'s stop
message carries it. `NativeTrace.unreadable` keeps the primary error as an integer across its diagnostic stat.

**Fixtures filed:** `tests/fixtures/review/M6-flake-f1/` (`run.sh`, `reads`, `README.md`, `tools/Errno.java`; no
file carries the marker; about 1.5 CPU s; not timed). The probe is compiled with the eight trace units
`MutationNativeTraceTest` compiles, in the default package, and run once with native access:

1. The seven handles' shapes: `CALL[n].type()` is `(MemorySegment, long × (n+1)) long` for every arity.
2. One failing syscall per arity with its own errno (`syscall(-1)` ENOSYS 38, `rmdir("/")` EBUSY 16,
   `kill(2147483647, 0)` ESRCH 3, `socket(-1, 0, 0)` EAFNOSUPPORT 97, `openat(AT_FDCWD, "/", O_WRONLY, 0)` EISDIR 21,
   `prctl(-1, …)` EINVAL 22, `futex(0, 0xffff, …)` ENOSYS 38), then, before `errno()` and `require(-1, …)`, one of
   three clobbers of libc's errno: a separately linked `close(-1)` downcall (9), the JVM's own stat of a missing path
   through `Files.exists` (2), a write of 77 into `*__errno_location()`. The probe reads libc's errno after the clobber
   and checks it changed, so each check is live. `errno()` must answer the call's own value; `require`'s message must
   be `review-op: errno <value>`.
3. Thread ownership: two threads whose calls and reads interleave by latches (the worker's `close(-1)` lies between
   main's `syscall(-1)` and its read; main's read lies between the worker's call and its read); a thread that made no
   call does not read another thread's value; 8 threads × 200 rounds under a barrier, every call before every read,
   each thread its own errno.
4. The saved state survives 192 MB of garbage with three collections, and 300 finished threads (each with its own
   state left to the collector) with more collections.
5. The failing site's call: the probe makes and enters 23 directories of 200 bytes under its scratch, then
   `readlinkat(AT_FDCWD, "/proc/self/cwd")` fails with ENAMETOOLONG 36, the errno `NativeTrace.link` tolerates;
   under each of the three clobbers `errno()` still answers 36.
6. `new NativeTrace(…).unreadable(4194305, "readlink /proc/4194305/cwd", 36)`, a pid above the kernel's ceiling, with
   the thread's saved errno at 38: the message is exactly
   `pid=4194305 command=<unattributed> read=readlink /proc/4194305/cwd errno=36 fd-owner=unreadable(errno 2)`.

On the branch: all ok. On `main`'s helper (blob `c43b6315`, in a scratch root of the eight units): 52 FAIL, every
check of sections 1, 2 and 5 (`errno()` answers the clobber's 9, 2 or 77; the handles take no segment); sections 3,
4 and 6 pass there too, as libc's errno is already per OS thread and `unreadable` already carried an integer.

**Tried, did not break it.** Reading every `errno()` site of `mutation/` (`NativeTrace` 16 sites, `NativeTraceProbe`,
`LiteralRefusalProbe`, `DomainProbe`, `DomainLines`): each reads on the thread of its own preceding `call`; the
`T-` modes' workers call and read inside the worker (`literalAttempt`, `refused`); `unreadable`, `object` and
`link` copy the value to an integer before any further call. The link-everything lines (`execute`, `Child`, the
probes' threads) still cover `errno()`: its var-handle call site links on the warmup's `errno()`, and the thread's
state is allocated by the warmup's first `call`, before `close_range`, `PTRACE_TRACEME` or a thread's named raw
calls. The auto arena's segment is reachable from the thread-local while the thread lives, so no segment is freed
under a live thread (section 4). `NativeTrace.spawn`'s `posix_spawn` handle returns its error as a value and reads no
errno. The historical `errno=11` stop itself cannot be forced from Java (triage could not either); the fix removes
the only gap the stop needs, and a recurrence now names the captured value in the message (section 6's form).

**Gate** (this worktree, nproc 4, Q4/1, host load 6.8 at start, 14.4 at the end; no timed work of mine beside it):
one foreground `make gate` on the branch plus this set, uncommitted, 16:37:13–16:41:15 UTC: **`total ok`**, exit 0,
all rows ok, 98 review sets ok (57 memo hits), wall 240.5/600 s, C643.2/f1.05 = 612.0/2400 CPU s; the new set's row
`ok 1.4 s, cpu 1.4`; no set over its cap, nothing cancelled or ended by the limit. `make t0` before it: ok, W13.6/60 s,
C9.4/f1.05. Log: `build/review-logs/gate-1.log` (not committed).
