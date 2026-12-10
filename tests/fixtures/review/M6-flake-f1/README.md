# Review set M6-flake-f1

Reviewer fixtures for `docs/reviews/M6-flake-f1.md` (the diff `main...M6-flake-f1`: `mutation/NativeDomain.java` captures
each syscall's errno in per-thread state; `docs/runs/M6.md`, "M6-flake", "Owner and fix", items 1–3).

**Property.** Every syscall downcall of the helper, arities 0–6, captures errno before control returns to Java; each Java
thread owns its capture segment; `errno()` reads only that saved state, and `require`'s stop message carries it.
`NativeTrace.unreadable` keeps the primary error as an integer across its diagnostic stat.

| file | what |
|---|---|
| `run.sh [<repo root>]` | compiles `tools/Errno.java` with the eight trace units `MutationNativeTraceTest` compiles, runs it once; exit 0 when every check passes |
| `tools/Errno.java` | the probe (default package): 1 the seven handles' shapes; 2 one failing syscall per arity, each with its own errno, under three clobbers of libc's errno (a `close(-1)` downcall, the JVM's own stat of a missing path, a write into `*__errno_location()`) before `errno()` and `require`; 3 two threads whose calls and reads interleave, a thread that made no call, 8 threads × 200 rounds with every call before every read; 4 collections and 300 finished threads between a call and its read; 5 the failing site's call, `readlinkat` of `/proc/self/cwd` deeper than `PATH_MAX` (ENAMETOOLONG 36), under each clobber; 6 `NativeTrace.unreadable(pid, read, 36)` of a pid that cannot exist: `errno=36 fd-owner=unreadable(errno 2)` |
| `reads` | the set's declaration: the eight units under `mutation/` |

On `main`'s helper (blob `c43b6315`, the separate `__errno_location` downcall) the set fails 52 checks: every handle's shape,
every arity under every clobber (`errno()` answers the clobber's 9, 2 or 77), and the deep-cwd ENAMETOOLONG under each clobber.
Sections 3, 4 and 6 pass there too: libc's errno is already per OS thread, and `unreadable` already carried an integer.
No fixture file carries the `// achates-fixture` marker: the probe and the driver are the reviewer's own. About 1.5 CPU s.
