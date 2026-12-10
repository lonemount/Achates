# M5-mutdeep-f2: another task's /proc entries (architect, 2026-10-14)

Evidence for the twelfth note of 2026-10-14 to the fourth amendment (`plan/M5-tasks.md`; decision "M5-mutdeep-f2, step 1, another task's /proc entries"). The builder's stop: post-R2 T1's Z4 comparison on `b21c25fc`, recorded at `962cb771` (`docs/notes/m5-mutdeep-f2-post-r2.md`, `j10-PostR2/`).

Two scripts, both run from the worktree's root:
- `m5-mutdeep-f2-procstate/probe.py`: the kernel (Part A), the built tracer alone (Part B), HEAD's two judges on Part B's rows (Part C), and the pinned JDK's process API under the same tracer (Part D). 4.6 s, its scratch one new directory beneath `/var/tmp`, removed at its end. Output `probe.out` (the host's load was 4.0 at its start). It opens one checkout file, `docs/testing.md`, read-only, through another process's `cwd` and `root`; it writes nothing in the checkout.
- `m5-mutdeep-f2-procstate/records.py`: the retained trace records, read only. About 20 s. Output `records.out`.

## 1. The stop

T1's Z4 printed `removed=0 added=2 expected=1`: the plant's `docs/testing.md` and one more row, `red-unnamed`, `openat` 0, opened descriptor 9, requested `/proc/251980/stat`, real `/proc/251634/fd/9`. The caller is `MutateCommandTest`'s source-launched `RunCatalog`; the target, `jspawnhelper` then a `NativeTrace` of a check. Three earlier opens of the same path are named `regular-file` rows (`T1/stat-opens.tsv`).

`RunCatalog.run` (:5056 to :5075) collects `p.descendants()` twice and calls `isAlive` and `destroyForcibly` on each. Part D shows what the pinned JDK opens for those: `descendants()` the `stat` of every process (it lists `/proc`), the others the child's `stat`.

What the record cannot show, the probe shows (Part A, A2): once a process is reaped, a descriptor of its `stat` still holds the same object and its link still reads `/proc/<n>/stat`, but `stat` of that string is ENOENT. That is exactly Y1's second reading failing. So the target was reaped between the open and the tracer's reading at the exit stop, or its number reused (not plantable here, A5; it would fail the same reading with another object).

## 2. The probe (`probe.out`)

**Part A, the kernel.** A child P of the probe (its directory the checkout; fd 3 a file of the scratch, fd 4 a pipe, fd 5 and 6 another child Q's `environ` and `stat`), and a thread of the probe.
- The probe's `/proc`: inode 1, `statfs` type 0x9fa0 (procfs).
- A1, P alive: `stat`, `status`, `environ`, `cmdline`, `mem`, `maps`, P's directory, `task`, `task/<tid>/stat`: each on the procfs, its link the entry's name, `stat` of the name the same object. `root/<checkout>/docs/testing.md`, `cwd/docs/testing.md`: the checkout's file system (8:2). fd/3: the scratch's file system. fd/4: pipefs, `pipe:[n]`. fd/5, fd/6: the procfs, Q's names. exe: `/usr/bin/python3.12`. ns/net: nsfs, `net:[n]`. cwd as a directory: the checkout. `map_files` lists 62 entries; opening one is EPERM.
- A2, P killed and reaped, the same descriptors: every object unchanged. The procfs entries' links read the same names but P's directory, which reads `/proc/<n> (deleted)`; `stat` of each name is ENOENT. Reads: `stat`, `status`, `cmdline`, `maps` ESRCH; `environ`, `mem` 0 bytes. Reopen through `/proc/self/fd`: ok for `stat`, `status`, `cmdline`, `task/<tid>/stat`; ESRCH for `environ`, `mem`, `maps` and the two directories. `openat(<P's directory>, "stat")` ESRCH; the `task` listing 0 entries. The objects off the procfs (the checkout file, the scratch file, the pipe, the executable, the namespace, the directory) are unchanged, named as before, and reopen.
- A3, a thread of the probe: `/proc/self/task/<T>/stat` and `/proc/<T>/stat`, named while it lives, ENOENT by name once it has ended.
- A4, a zombie: its entries stay, named, until the reap; then ENOENT.
- A5, pid reuse on demand: `/proc/sys/kernel/ns_last_pid` is read-only (EROFS); `clone3` with `set_tid` is ENOSYS.

**Parts B and C, the tracer at `962cb771` alone, and HEAD's judges on its rows** (`TestReads.kind` for T, `TraceKinds.kind` for item 14, through a harness with an empty model and a table admitting `system`, `jdk`, `tmp`, `scratch` and `other`):

| mode | row (call, result, path → real path, type) | T | item 14 |
|---|---|---|---|
| live | `openat` 6 `/proc/<P>/stat` → same, `regular-file` (and `status`, `environ`, `cmdline`, `task/<t>/stat` alike) | N1-system-files | system |
| live | `openat` and `getdents64` `/proc/<P>/task` → same, `directory` | N1-system-directories | directories |
| reaped | `openat` 10 `/proc/self/fd/6` (P's `stat`, held) → `/proc/<S>/fd/10`, `unnamed` | red-unnamed | unnamed |
| reaped | `openat` -3 `/proc/self/fd/7` (P's `environ`, held) → `/proc/<S>/fd/7`, `unnamed` | red-unnamed | unnamed |
| reaped | `getdents64` -2 on P's `task`, held → `/proc/<S>/fd/11`, `unnamed` | red-unnamed | unnamed |
| reaped | `openat` -3 beneath P's directory, held → `/proc/<S>/fd/8/stat`, `unnamed` | red-unnamed | unnamed |
| reaped | `openat` -2 `/proc/<P>/stat` → same, `absent` | N1-system-files | system |
| thread | `openat` 7 `/proc/self/fd/6` (the ended thread's `stat`) → `/proc/<S>/fd/7`, `unnamed` | red-unnamed | unnamed |
| reach | `/proc/<P>/root<checkout>/docs/testing.md`, `/proc/<P>/cwd/docs/testing.md` → `<checkout>/docs/testing.md` | red-checkout | source-text |
| reach | `/proc/<P>/fd/3` → the scratch file; `fd/4` → `endpoint`; `fd/5`, `fd/6` → `/proc/<Q>/environ`, `/proc/<Q>/stat` | red-other; N1-endpoint; N1-system-files | scratch; endpoint; system |
| reach | `exe` → `/usr/bin/python3.12`; `environ`, `cmdline`, `mem` → same | N1-system-files | system |
| reach | `ns/net` → `/proc/<S>/fd/16`, `unnamed` | red-unnamed | unnamed |
| reach | `openat` -2 `/proc/<P>/cwd/docs/no-such-file` → `<checkout>/docs/no-such-file`, `absent` | red-checkout | checkout-other |
| reach-reaped | the descriptors of `cwd/…`, `root/…`, `fd/3`, `fd/5` reopened after P's reap → the checkout file (×2), the scratch file, `/proc/<Q>/environ` | red-checkout; red-other; N1-system-files | source-text; scratch; system |
| reach-reaped | `openat` -2 `/proc/<P>/cwd/docs/testing.md` → same, `absent` | N1-system-files | system |

(`red-other` for the scratch file: the probe's scratch lies beneath `/var/tmp`, where T reds every path but the domain cases' roots.)

**Part D, the pinned JDK's process API** (a Java program under the same tracer; rows of its calling thread between markers): `descendants()` lists `/proc` and opens the `stat` of every process (its child, nine others, its own); `ProcessHandle.of`, `isAlive` and `destroyForcibly` open the child's `stat`; `parent` the child's and its own; `info` the child's `cmdline` and `stat`.

## 3. The records (`records.out`)

The thirteen retained records of the tracer with Y1 (trace/5), every row whose requested path names another task's numbered directory (the caller's own process read from the record: its tid, or a tid of a row with its command):

| worker | entry | outcome | type | rows (13 runs) |
|---|---|---|---|---|
| test workers | `stat` | opened | `regular-file` | 53,646 (3,950 to 4,368 per run) |
| test workers | `stat` | refused (-2) | `absent` | 624 (45 to 50 per run) |
| test workers | `stat` | opened | `unnamed` | 1: post-R2 T1's row |
| test workers | `environ` | refused (-13) | `regular-file` | 13: `DomainProbe`'s "proc outside", refused by its domain |
| test workers | `cmdline` | opened | `regular-file` | 3: O1's plant reading its tracer's `cmdline` to find T's record (Ω, Θ and Z series) |
| test workers | `fd` | opened | `unnamed` | 1: Y's plant, (y11)'s `fexecve` of a memfd, its own expected row |
| the build (worker 0) | `stat` | opened | `regular-file` | 60 |

Post-R2 base T's callers: `RunCatalog` (3,089 opened, 7 refused), the two test JVMs (843 and 165 opened, 43 refused), `NativeTraceProbe`'s cases (`kill-loops` 20, `opens` 2, `outlive` 1), `DomainProbe` (1, and its refused `environ`). Its 59 delegated copies hold 27 such rows, all `stat`, all in `MutationNativeTraceTest`'s own delegated cases (`kill-loops`, `outlive`, `opens`); T1's copies the same.

The records of the tracers before Y1 (trace/1 to /4) took a link's string as its path, so they could not show the race.

Π2 reads the real path and the caller's thread group (X3's `Tgid`), which the record does not hold. `records.py`'s last section reads post-R2 base T's and T1's worker rows by real path. It splits each `/proc/<n>/…` with `<n>` not the caller's thread by whether `<n>` made a successful exec with the caller's command, that command's group leader:
- the rows naming another process are its `stat` (4,121 opened, 50 refused) and `DomainProbe`'s refused `environ`;
- every other row names its command's leader: `cgroup`, `coredump_filter`, `mountinfo`, `mounts`, `net`, `stat`, `status`, `task`, and `fd` literals (`endpoint`);
- none names another thread by a top-level number.

So under Π, base T's and T1's red sets gain nothing: every `process` row there is state. (The leader is read from the record, which has no thread-group column; these rows ask for `/proc/self/…` or the JVM's own number.)

## 4. The sweep (against `962cb771`)

### NativeTrace: every link Y1 reads, and every walk through `/proc`

| place | member? | why |
|---|---|---|
| `record`: a returned descriptor's link (Y4) | member, Π1 and Π2 | the builder's row; the probe's reaped reopen and the thread |
| `base` for `getdents`: the listed descriptor's link | member, Π1 | the probe's reaped listing |
| `base` for an at-call's descriptor argument | member, Π1 | the probe's `openat` beneath a held directory of a reaped task; its string ends ` (deleted)` |
| `absolute`/`base`: the working directory's link | member, Π1 | a process whose directory is a task's directory, reaped: the same reading as the descriptor argument's |
| `link` from `canonical`: each link a walk meets | member, Π1 | a live task's fd/<n> holding a reaped task's entry, or a task's `cwd` inside another task's directory |
| `entry` and `record`: the type of every row | member, Π2 | the same name has one type whatever the outcome |
| `referenceProc`: read once, taken for the procfs root | member, Π1 | now required: inode 1, `statfs` type 0x9fa0 |
| the root's link (`foreign`) | checked | a foreign row is `unnamed` by Y5 (b), whatever it names |
| `canonical`'s components beneath `/proc/<n>` | checked | no link inside a task's directory but those reaching another object (above); a reaped task's component is absent and keeps the rest, as now |
| `self`, `thread-self` (Y5 (a)) | checked | the caller's own, by identity |
| `group`, `memory`, `unreadable`, `tracerPid`, `foreign`'s own readings, `ownProc` | checked | the tracee's own entries (X3), read at its own stops, alive |

### The readers in `mutation/` and f2's tests

| place | what it opens (Part D) | under Π |
|---|---|---|
| `RunCatalog.run`, :5056 to :5075 (`descendants`, `isAlive`, `destroyForcibly`) | every process's `stat` | state: the builder's row |
| `NativeTrace`, :632 (a delegating tracer's `ProcessHandle.of(owner).isAlive`) | the owner's `stat` | state |
| `DomainPlatform`, :61 (`ProcessHandle.of(candidate).isPresent` over numbers live or not) | `stat`, opened or refused | state |
| `DomainProbe`, :81 ("proc outside") | another process's `environ`, refused by the domain | state (refused); opened, red-process |
| `Process.destroy`/`destroyForcibly`: `RunCatalog`, `NativeTraceProbe` (`killLoops`; the held case's cleanup, :282), `JdkClosureCommandTest` :44, `MutationDomainTest` :44, `MutationNativeTraceTest` :37, `main`'s tests | the child's `stat` | state |
| `NativeTraceProbe.killedOpen`'s monitor (X2 (c), also under T) | `/proc/self/task/<tid>/stat` of the thread it kills | the caller's own group: named by Π1 in both outcomes, its own type |
| `NativeTraceProbe`, :228 to :246 (`state`, `held`, `syscall`) | a tracer's tasks' `stat`, its `task` listing, a thread's `syscall` | checked, not a member: the held cases return under T (their `TracerPid` test); alone, their reader is the case's driver, the tracer's parent, outside every trace. Traced, the listing and `syscall` would be red-process |
| `ProcessHandle.info` | `cmdline`, `stat` | checked: no caller in `mutation/`, f2's tests or `main`'s CLI tests |
| O1's plant (fifth note) | its tracer's `cmdline` | a plant, not committed code: red-process under Π3. O1 does not run again in the builder's line; the reviewer's run of it adds that row to its expected rows, from its printout (Z3) |

### The judges and the comparisons

| place | member? | why |
|---|---|---|
| `TestReads.kind`, :79 (`/proc` by text: N1-system) | member, Π3 | another task's `environ`, `cmdline`, `mem` judged as the system's files (Part C) |
| `TraceKinds.kind`, :50 (`/proc` by text: system) | member, Π3 | the same, for item 14 |
| `TraceRecord`'s type set | member, Π2 | `process`, `trace/6` |
| Z4, J2's set | the stop | after Π the class adds no red row but Π5's |
| `MutationNativeTraceTest`'s cases | checked | each selects its rows by marker; the three-level case's records hold the owner's one row each (D3), so a raced row was one row in every record, red only under T |
| V1's copies | checked | the owner's same rows |
| item 14's tables in the self-test | member, Π1 | a check that ends a child reads its `stat`; raced, it was `unnamed`, red whatever the table. Base T's copies show none in a check of the self-test |

## 5. Runs

- `probe.py`, three times. The first stopped in Part A: a child's descriptors 3 to 6 overwrote its signal pipe (fixed by moving the pipe to descriptor 100), and its one stray child was killed by its number. The second ran whole, with Part B's children labelled by their order of appearance, which mislabelled one mode. The third adds Part D and labels the children from the stand-in's own printout. `probe.out` is the third's, 4.6 s. Each run removed its scratch.
- `records.py`, twice, about 20 s each, read only: the second adds its last section (rows by real path). `records.out` is the second's.
- Read-only readings of the head's sources (`NativeTrace`, `TraceRecord`, `TestReads`, `TraceKinds`, `NativeTraceProbe`, `RunCatalog`, `DomainPlatform`, `DomainProbe`, the CLI's tests) and of the builder's committed records.
- No achates, Gradle or test run; no gate; `main` not merged; the hook's `make t0` with the container's own `ACHATES_CACHE`.
