# M6-S1-f3 — the domain helper's descriptors closed by construction: the architect's form, round 2, for step 0

Architect, 2026-10-19, branch `M6-S1-f3` (base `e63f2d49`). Round 1 of this form (`ffbc7e5d`) was rejected at step 0 (`a8dc52ce`; `docs/reviews/M6-S1-f3.md`, F1 and O1 to O7). This round revises the note in place; round 1's text is `git show ffbc7e5d:docs/notes/m6-s1-f3-form.md`. The helper is read on `main` at `53511791` (Merge M6-flake-f1). Rule 1 applies: by construction, not a list of cases. The brief allowed no run for this note but the root Gradle command and the hook's `make t0`. So every statement below about the kernel or the JDK that round 1's probes did not measure is a reading, marked *reading*, and sections 8 and 9 measure them. Nothing is built until a reviewer's step 0 approves the form.

## 0. Round 2 in brief

- **F1, as measured.** Round 1's step 1, `close_range(3, ~0U, CLOSE_RANGE_UNSHARE)`, took from the exec'ing thread's table the one descriptor HotSpot held there: the runtime image, `lib/modules` (the review's census: 0, 1, 2, and 3 for the image). After step 1, every path on which HotSpot read the image ended in SIGSEGV, exit 139, with no report: step 2's own stop, a class not yet loaded, and a thread the exec'ing thread starts. The success path lived only because the start check had already loaded every class step 2 uses.
- **The lesson.** Round 1 read the window for what it *makes*. A window inside a JVM must also be read for what it *needs*. A repair must take nothing the runtime needs, by construction, and not rely on the order in which HotSpot loaded things.
- **The answer, U′.** Close nothing before the exec. Steps 1 and 3 become `close_range(3, ~0U, CLOSE_RANGE_UNSHARE | CLOSE_RANGE_CLOEXEC)`. The calling thread still gets a table no other task holds. But the kernel copies every entry into it and marks 3 and up close-on-exec instead of closing them. The JVM keeps every descriptor it held until `execve`, and `execve` closes the marked ones (section 2).
- **Three repairs weighed** (section 3): the review's repair 1 (keep the image's descriptor, and run only downcalls after the last close), U′, and S (a separate program). U′ is chosen.
  - U′ is the person's (b) for Ψ4's class. S is stronger in two rows, at the cost of a program whose bytes enter the claim.
  - The choice goes to the person as an informational entry under the standing answers (O7).
- **The observations.**
  - O1 (`main`'s stop after a refused `execve` dies 139): closed by U′; row U6, plant (p6).
  - O2 (a task the exec'ing thread starts shares its table): row U4, plant (p8).
  - O3 (binfmt_misc's `O` flag): route (iv) in section 1, row U5.
  - O4 (the helper's other readers): section 5.
  - O5 (the trace rows, not measured under the tracer): section 5 keeps the reading and says why there is no plant.
  - O6 (cost): held, and unchanged.
- **What changed from round 1:** the form (section 2), the weighing (section 3), row U6 and the wording of U4 and U5, the readers in section 5, and plants (p5) to (p8). The module case now asserts the stops.

**Sources.**
- `mutation/NativeDomain.java` at `53511791`: `descriptors` (:94-107), `execute` (:133-143: the pre-link loop at :137-138, the flushes at :139, the close at :140, `execve` at :141), `run`'s start check (:165), `no_new_privs` (:177), `landlock_restrict_self` (:178), and `main`'s catch (:184).
- `docs/reviews/M6-S1-f3.md`, step 0, round 1, and its record `tests/fixtures/review/M6-S1-f3/step0/records/probe.txt` (kernel 6.14.0-37-generic, Temurin 21.0.12.1+1).
- `plan/M5-tasks.md`: item 9 ("The domain's helper"), and the fifteenth note to the fourth amendment (Ψ4 and its row).
- `plan/M6-tasks.md`, M6-S1-f3.
- Decision "M6-S1, the person's answers of 2026-10-18": Ψ4's (b), by `8f20f80f`. The entry as the person read it: `git show bd838984:STATUS.md`, its Ψ4 entry.
- `docs/runs/M6.md` at `53511791`: "M6-flake" and "M6-flake-f1".
- `mutation/NativeTrace.java` (`CALLS`; the descriptor reads in `record`); `mutation/TraceKinds.java`; `mutation/DomainProbe.java` (`inherited`); `frontend/cli/build.gradle.kts`:70.
- The review sets and module tests named in section 5.

## 1. The class and the claim

Item 9 says: "every descriptor but 0, 1 and 2 closed before the command starts, and each of those a pipe, a socket, `/dev/null` or a file beneath a write grant, else the helper stops (exit 2)". Landlock checks a file when it is opened, so a descriptor opened outside the domain and then inherited is a way out of it. That is why the sentence exists.

**What happens on `main`.**
- The helper's Java main thread checks 0, 1 and 2 (:165), builds the ruleset, sets `no_new_privs` (:177) and restricts itself (:178).
- It then closes 3 and up with `close_range(3, ~0U, 0)` (:140) and calls `execve` (:141).
- `landlock_restrict_self` and `no_new_privs` bind the calling thread alone. The JVM's other threads stay outside the domain and run until the exec ends them.
- Every thread shares the table. So a descriptor that one of them makes without close-on-exec, between :140 and the exec's end, is in the table the command inherits (Ψ4).
- On the head none is made: HotSpot's opens carry `O_CLOEXEC` (the builder's record). Calls the tracer does not trace (a pipe, a socket, an eventfd) are not seen.
- The close at :140 acts on the shared table, so it takes the image from every thread. When `execve` then fails (a Landlock refusal, measured), the helper prints its `STOP:` line and dies with 139, not 2 (O1).

The person answered (b): HELD by construction.

**The class, by what reaches the command.** A descriptor in the command's table at its start that is not one of 0, 1 and 2 as the helper checked them. *Reading* (the kernel's file table, `fs/file.c`, and its callers of `fd_install`; `fs/exec.c`; `fs/binfmt_misc.c`): a descriptor enters a task's table only
- (i) by a call of a task that holds that table: the task itself, or another task sharing it. That is another thread, or a task it starts with `CLONE_FILES`, as every Java thread is;
- (ii) by `SECCOMP_IOCTL_NOTIF_ADDFD` on a notification the task raised, which the task performs when it resumes;
- (iii) by a call that a ptracer makes the task perform;
- (iv) by the kernel at the task's own `execve`, when the binary matches a binfmt_misc entry with the flag `O` (`AT_EXECFD`: the binary's own descriptor, for its interpreter) (O3).

Ψ4's member is (i), made by another thread. The same window holds a sibling: another thread replacing 0, 1 or 2 (`dup2`, or `close` and then an open) after the helper checked them.

**The second half of the sentence** is "else the helper stops (exit 2)". F1 shows a class of its own here: a descriptor that the step takes from the JVM and that the JVM then needs. A stop that needs one dies with 139 and no report.

**The claim after this task** (section 4's rows).
- (i) by any task other than the exec'ing thread and the tasks it starts after step 1, and their replacement of 0, 1 and 2: HELD by construction (U1, U3).
- A descriptor already in the table at step 1: HELD by construction (U2).
- (i) by the exec'ing thread, or by a task it starts after step 1: HELD by construction up to step 3; after step 3, held by the helper's code (U4).
- (ii), (iii) and (iv): NOT CLAIMED, with no member (U5).
- A descriptor the step takes and the JVM then needs: the step takes none, HELD by construction. So every stop before the exec's point of no return is the helper's own exit 2 with its line (U6).

## 2. The form (U′)

The step is the exec'ing thread itself, on a table that no other task holds, and it closes nothing until the exec. `execute` becomes, in order:
1. `close_range(3, ~0U, CLOSE_RANGE_UNSHARE | CLOSE_RANGE_CLOEXEC)` (flags 2 | 4 = 6), in place of :140's flags 0. Its label stays "close inherited descriptors".
2. `descriptors(scratch, tmp)`, the start check's own method, once more.
3. The same call as step 1, labelled "close before execve": the thread's last call on its table.
4. `execve`, as now.

Both labels say what the step is for; the kernel closes those descriptors at the exec. Three more changes:
- `descriptors` reads `/proc/thread-self/fd/<n>` in place of `/proc/self/fd/<n>`, at both calls (one rule, read in one place).
- `run` passes `scratch` and `tmp` to `execute`.
- The pre-link loop and its comment (:137-138) go. Their reason, "before closing JVM descriptors", no longer holds. The flushes at :139 stay, before step 1.

Nothing else in the file changes.

**Why it holds** (*reading*: `__close_range` and `dup_fd` in `fs/file.c`; `begin_new_exec` and `do_close_on_exec` in `fs/exec.c`. `CLOSE_RANGE_UNSHARE` exists since Linux 5.9 and `CLOSE_RANGE_CLOEXEC` since 5.11. The host runs 6.14, and the helper already requires Landlock ABI 6, which is Linux 6.12.)
- **Step 1 makes the table private and closes nothing.**
  - When more than one task holds the table, the kernel copies it and marks 3 to ~0 close-on-exec in the copy. It installs the copy as the calling task's table alone and drops its reference to the old one.
  - With `CLOSE_RANGE_CLOEXEC` it copies every entry (the source: the caller "still want[s] to use them"). The old table, with its entries and their flags, stays with the other threads.
  - A slot that another thread has reserved but not yet filled is left out of the copy, and that thread fills the old table (`dup_fd`).
  - The copy and the split were measured at round 1 with flags 2: (p1) and (p2b).
- **After step 1, other threads reach only the old table.** That covers any call (an open, a socket, a pipe, a `dup`, an `accept`, an `eventfd`), with or without close-on-exec, traced or not.
- **The marks are what the exec closes.** After `execve`'s point of no return:
  - `de_thread` ends the other threads;
  - `unshare_files` finds the table private;
  - `do_close_on_exec` closes every marked entry.

  So the command's table is the exec'ing thread's table at its `execve`, less every marked entry: 0, 1 and 2, plus any descriptor made after step 3 without close-on-exec.
- **A descriptor made after a mark carries its own flag** (`alloc_fd`, `do_dup2`, `fcntl`). The flag is set by `O_CLOEXEC` (or `dup3`'s flag) and cleared otherwise; a `dup2` onto a marked number clears the mark.
  - That is why step 3 repeats step 1: it marks everything the exec'ing thread, or a task it started, made since step 1.
  - On a table no other task holds, step 3 copies nothing.
  - If a task that the exec'ing thread started after step 1 holds the table too, step 3 copies again and leaves that task on the first copy.
- **From step 3 to the exec, only the exec'ing thread runs on the table the command gets.** It runs `require`'s return and the `execve` downcall. It makes no descriptor and starts no task (U4).

**What the window needs (F1).** Steps 1 and 3 take nothing from the JVM. Every descriptor the JVM held at step 1 stays open in the exec'ing thread's table, at the same number, until `execve`'s close-on-exec pass. The mark changes what the exec does, not what the JVM can read. So:
- a class first loaded after step 1 or step 3, on the exec'ing thread or on a thread it starts, reads the image as before (p7);
- step 2's stop is `main`'s catch and `System.exit(2)` on a whole JVM: exit 2 with its line (p2a, p5);
- a refused `execve` (Landlock's execute check, a missing file, `ENOEXEC`) fails before the point of no return. It returns with the table and the JVM as they were: `require` throws, and the helper exits 2 with its line (O1; p6);
- after the point of no return, the kernel ends the process with SIGSEGV on any failure (`force_fatal_sig`), and no command runs. That is the kernel's, as on `main` and under S (section 4, outside the class).

The one thing the exec'ing thread could need and lack is a descriptor that another thread makes after step 1 and that the exec'ing thread then uses by number. There is none on this path. The descriptors HotSpot uses on that thread are those it held at step 1 (the image, by the census) and those it opens there itself (*reading*). Such a use would fail on the exec'ing thread before the exec, and no command would run.

**0, 1 and 2.**
- The copy takes the three the thread holds at step 1 (the same open files, unmarked), and step 2 reads them in the copy.
- Why `/proc/thread-self`: `/proc/self` names the thread-group leader, whose table is the old one once the exec'ing thread has its own. The launcher runs `main` in a new thread, so the exec'ing thread is never the leader. Both were measured at round 1: a re-check on `/proc/self/fd` after (p2b)'s thread acted stopped falsely, and the exec'ing thread was the leader in 0 of 20 runs.
- Another thread replacing one of them between the start check (:165) and step 1: the replacement is in the copy, and step 2 stops the helper (exit 2, the message naming the descriptor).
- Another thread replacing one after step 1: it reaches only the old table.

**What runs the step, and why it holds as a single-threaded step would.** The helper's exec'ing thread, the JVM's main thread, runs the step: no program and no process. A separate single-threaded program would ensure that no other task acts on the table the command inherits between the close and the exec. Here that table has exactly one holder from step 1 to the exec:
- unless the exec'ing thread starts a task. It starts none, and step 3 leaves a task started before it on the first copy.
- The process keeps its other threads until the exec, and none of them can reach that table.

**How it stays inside the domain.** The exec'ing thread is the thread that set `no_new_privs` (:177) and called `landlock_restrict_self` (:178). Both are per thread, and both are kept across `execve`. A task it starts inherits both. Across `execve` the command inherits:
- that thread's credentials with the domain, and `no_new_privs`;
- its private table: 0, 1 and 2, every marked entry closed by the exec;
- the tracer's seccomp filter and its ptrace attachment, when it is traced;
- its signal mask, and the process's dispositions (caught ones reset to the default);
- its limits and interval timers;
- its working directory, root and umask (shared by the threads);
- the arguments and environment the helper builds, as now.

**Cost.**
- A domain command gains no process, no exec and no file read.
- What is added: the kernel's copy of the table at step 1 (every entry, four on the head by the census), a second copy at step 3 only if a task shares the table, the marks, and in step 2 three `stat` calls (plus a `realpath` for a regular file).
- What is removed: the pre-link loop's seven `getpid` downcalls.
- That is microseconds. It is not measured, since nothing waits on it.

## 3. The repairs weighed, and the choice

The review names two repairs, and both keep (b). This round adds a third, U′.

**R1, the review's repair 1.** Step 1 runs in two ranges around the image's descriptor, so that it alone stays. Step 3 closes it. After step 3 only downcalls that are already linked run: `execve`, and on its failure a `write` of a message built before step 1, then `exit_group(2)`. `System.exit` is never called there.
- It answers the measured paths: with the image's descriptor kept, the review's `keep-modules` probe loaded a new class after step 1.
- But it finds the image's descriptor by a reading of HotSpot ("the one descriptor the JVM holds"). Another JVM state holds others, and each would be one more case. An example is a jar on the class path: the JDK's zip reader keeps the jar open, and `DomainProbe`'s `inherited` mode runs `run` in a JVM on its driver's class path.
- Its last window rests on HotSpot's linkage state, since "already linked" means call sites HotSpot has already resolved (*reading*).
  - A method handle invoked for the 128th time is customized (`CUSTOMIZE_THRESHOLD`, 127), which spins a class on the calling thread. That needs the image after step 3, and the stop is 139 again.
  - A message with the errno needs its digits written by downcalls alone.
- **Not taken.** It repairs F1 by relying on the loading order that F1 says (b) must not rest on.

**U′** (section 2). It takes nothing: the JVM is whole until the exec, on every path. No descriptor is named and nothing needs to be linked first. It keeps round 1's construction for the table (U1 to U3), and it costs what round 1 cost.

**S, a separate program P after the helper's `execve`** (round 1's section 3; the full text is in `ffbc7e5d`). P must meet four requirements:
- **R1.** Single-threaded by construction.
- **R2.** It closes every descriptor but 0, 1 and 2, and then makes none without close-on-exec before its own `execve`.
- **R3.** It passes the command what the helper gives, byte for byte, for every environment a caller gives.
- **R4.** It stays inside the domain.

Two programs in the image fail R3, and a third kind meets all four:
- **bash fails R3 by its manual.** It puts `_`, `SHLVL` and `PWD` into the environment it passes. Its environment decides what it does (`BASH_ENV`, `SHELLOPTS`, exported functions, and `GLOBIGNORE`, which can empty the loop over `/proc/self/fd/*`). A constant environment of bash's own would move secrets into argv, which every user can read and every trace row records.
- **python3 fails R3 by its documentation and source** (*reading*). It ignores SIGPIPE and SIGXFSZ, and ignored dispositions survive `execve`. It coerces a C locale (PEP 538), and `-I` does not stop that. The image has python3 only through nodejs's `Depends`.
- **A freestanding program** (no interpreter, no C library) meets R1 to R4. It reads argc, argv and envp from its first stack. It calls `close_range(3, ~0U, 0)`, then `execve(argv[1], &argv[2], envp)`. On failure it writes one line to descriptor 2 and calls `exit_group(2)`.

**What S gains over U′: two rows.**
- U4's last window is P's own code, with no runtime in it. Under U′ it is the helper's code in a JVM.
- U5's (ii) fails closed. P's exec ends the helper's threads, so a listener that one of them attached has no reader left, and P's trapped call fails.

**What S costs.** Round 1 listed an exec row in every domain trace, P's exec row (its `command` field then P's argv), one more exec in each K process tree, and a home for P's bytes that moves T's model or the scratch scans. Round 2 adds three costs:
- **P's bytes enter the claim.** A P that a domain command could write would pass the helper's leftover descriptors on, Ψ4's among them. So P needs a home that no domain command can write, checked by its bytes (the rule that a byte check needs an immutable image). The other home is a sealed memfd run by `execveat`, and how Landlock and `vm.memfd_noexec` treat it is not measured.
- **The check of 0, 1 and 2 is written a second time, in a second language** (`fstat`, the `/proc` link, a prefix compared by components, the `" (deleted)"` suffix). Without that, U3 is NOT CLAIMED. Two statements of one rule drift apart.
- **The helper must drop its own close,** or O1 stays: a refused exec of P would die with 139.

**The choice: U′.**
- It holds by construction three routes: Ψ4's class, the descriptors already in the table, and the replacement of 0, 1 and 2. The construction is the kernel's copy and its close-on-exec pass. It adds no artifact, process, exec or trace row.
- It answers F1 at its cause: no step takes a descriptor from the JVM, so no stop and no class load depends on what HotSpot loaded first.
- Section 4 names its residual rows.
  - U4 after step 3: the exec'ing thread's own calls, which make no descriptor. Any member would be made by a task inside the domain, so each open is checked by the domain's rules.
  - U5: no member.

**Is U′ the person's (b)? (O7)** The person's text reads: "a single-threaded step between the helper and the command that closes every descriptor but 0, 1 and 2 and then execs (for example a bash loop over `/proc/self/fd`), at one more process for each domain command". It was recommended as "the sentence held by construction, not by HotSpot's behaviour".
- The entry was about Ψ4's class: descriptors that other threads make, outside the domain. For that class U′ holds the sentence by construction, since other threads never reach the table the command gets. The stop path no longer rests on HotSpot's behaviour either (F1).
- U′ is not a separate program.
  - Its last window, from step 3 to the exec, runs the helper's code in the JVM, inside the domain. S's runs P's code.
  - U5's (ii) is NOT CLAIMED, where S fails closed.
- Under the standing answers (`docs/notes/person-standing-answers.md`, `8f20f80f`), a choice with a recommended option is answered with that option. This one departs from (b)'s example, so it goes to the person as an informational entry in `STATUS.md`'s "Needs a human", with U′ recommended; nothing waits for it.
- If the person says S, or step 0 holds (b) to a separate program, this note is first amended with S's rows, measured, and then the builder starts.

## 4. Rows (an assumptions table, with a plant per row)

| row | what would reach the command, or stop it wrongly | bound by | status | plant |
|---|---|---|---|---|
| U1 | a descriptor ≥ 3 made by another thread of the helper after step 1, by any call, with or without close-on-exec, traced or not (Ψ4) | step 1: the exec'ing thread's table has no other holder, and other threads install into the old one | HELD by construction | (p1) |
| U2 | a descriptor ≥ 3 already in the table at step 1 (inherited, or made earlier by any thread) | step 1 marks every entry from 3 up in the copy, and the exec closes every marked entry | HELD by construction | `review/M5-mutdeep-f2`'s descriptor 7; `DomainProbe`'s descriptor 200 (its 38 attempts) |
| U3 | 0, 1 or 2 replaced by another thread after the start check | before step 1: step 2 reads the copy and stops (exit 2). After step 1: the old table only | HELD by construction | (p2a), (p2b) |
| U4 | a descriptor the exec'ing thread makes after step 1, or that a task it starts after step 1 makes (the task shares its table and its domain; O2); and such a task replacing 0, 1 or 2 | before step 3: step 3 marks it, and leaves on the first copy a task that shares the table. After step 3: the helper's code makes no descriptor and starts no task; only `require`'s return and the `execve` downcall run, and HotSpot's own opens set close-on-exec (`os::open`). A task started after step 1 replacing 0, 1 or 2 between step 2 and step 3 (before step 2, step 2 stops; after step 3, it is on the first copy): none is started. Any member is made by a task inside the domain, under its rules | HELD by construction before step 3; after step 3, and for a replacement, held by the helper's code (*reading* for HotSpot's) | (p3), (p8) |
| U5 | a descriptor put into the exec'ing thread's table other than by its own code's calls: (ii) `ADDFD` on a notifying filter attached to that thread (by itself, or by another thread with `SECCOMP_FILTER_FLAG_TSYNC`); (iii) a call a ptracer makes it perform; (iv) the kernel at the exec, for a binfmt_misc entry with flag `O` | (ii): the helper attaches no filter, and its JVM's code calls no `seccomp` (*reading*); the tracer's filter returns `SECCOMP_RET_TRACE` and has no listener. (iii): the tracer makes only `PTRACE_SETOPTIONS`, `GETEVENTMSG`, `GETSIGINFO`, `GET_SYSCALL_INFO`, `CONT` and `SYSCALL`, reads memory through `/proc/<pid>/mem` opened read-only, and writes nothing into any tracee. (iv): binfmt_misc is not mounted in the container, and the commands are x86-64 ELF (the review's reading, O3) | NOT CLAIMED, no member | (p4) for (ii), which reaches the command on both helpers; (iii) and (iv) by reading |
| U6 | a descriptor the step takes and the JVM then needs (F1): a class not yet loaded, the stop's own path, a thread the exec'ing thread starts; and a refused `execve` (O1) | steps 1 and 3 close nothing; every descriptor the JVM held at step 1 is open in its table until the exec's close-on-exec pass; a refused `execve` returns before the point of no return with the table as it was | HELD by construction: every stop before the point of no return is exit 2 with its line | (p2a), (p5), (p6), (p7) |

**Outside the class, as now and under every form.** None of these is a capability that Landlock does not check again. They are named so that the class's edge is stated:
- what other threads set for the whole process before the exec: the working directory, root and umask (the threads share them, and Docker's profile refuses `unshare(CLONE_FS)`); limits, dispositions and interval timers; filters they attach with TSYNC, as restrictions (a listener's `ADDFD` is U5);
- the status flags of the open files behind 0, 1 and 2, which every holder shares;
- arguments or environment rewritten in memory before the kernel copies them (the fifteenth note's not-claimed line);
- a process that another thread forks before the exec, outside the domain, running beside the command (item 9's not-claimed channels and its scopes);
- a failure after `execve`'s point of no return: the kernel ends the process with SIGSEGV (139), and no command runs. None of the helper's refusals comes there: Landlock's, a missing file and a non-executable file all fail before it.

No member of any of them is known on the head: the helper's other threads are HotSpot's, and its Java code runs on its main thread.

## 5. What it adds or moves

- **Each trace.** These are `NativeTrace`'s records of domain commands: K0's 24 listings, K1 to K5, the pass, P37's commands, the T series, and the module cases that run the helper.
  - **No row is added.** `close_range`, `stat` and `readlink` are not traced calls (`CALLS` holds `open`, `openat`, `openat2`, `creat`, `execve`, `execveat`, `getdents` and `getdents64`). The header, the end row and the command's exec row stay. The exec'ing thread makes that exec row, as now, and it is never the leader.
  - **One kind of row moves:** an open by another thread whose descriptor `main`'s close closed, or whose number it freed for reuse, before the tracer read it at the call's end.
    - On `main` that row was Ψ2's `unknown` (or Ψ2′'s `unnamed`). The fifteenth note's member is one of the builder's four P37 commands; none of K0's 24 listings and no T series had one.
    - Under the form, the descriptor stays in the other threads' table until the exec ends them, so the row is the descriptor's own (Ψ1).
    - The tracer resolves a returned descriptor through `/proc/<tid>/fd/<n>`, the calling task's own table (`NativeTrace.record`; the review's O5). So an open by another thread after step 1 reads from the old table.
    - An exec victim held at its exit stop still holds the old table, because the stop comes before the table is released.
    - The Ψ2 class itself is unchanged: the module stand-ins (ψ1h) and (ψ2h) plant it.
    - O5: this move is not measured under the tracer, and no plant is asked. On `main` the row comes from a race: the close falls between another thread's open and the tracer's read at that call's exit stop. A pass that needs that order would have to hold it (the tracer held between the stop and its read), and the stand-ins above already do that for the class.
  - **Every other row stays**, the command's among them. A stop after step 1 (only plants and failures reach one) now runs the JVM's ordinary exit, as the start check's stops do. On `main` it died with 139.
- **K (a)** reads the installs' jars, and the helper is in none ("never installed in the CLI jar"): no row.
- **K (b):** the branch changes `mutation/`, `frontend/cli/src/test` (the module case), `docs/`, `plan/`, `STATUS.md` and `tests/fixtures/review/`. All are inside its list, so no row is red.
- **K (c):** the CLI jar's code is untouched: no row.
- **K (d):** every domain command of K0, K1 to K5 and the pass goes through the new `execute`, on A's side and on B's alike, since both take the checkout's `mutation/` classes. No install byte changes. So no key moves, and no listing differs between the trees. The task runs no K (d).
- **T's model** (the CLI's `test` and `gateTest`, against Gradle's model of their inputs).
  - The file lies in the declared input `mutation/` (`frontend/cli/build.gradle.kts`:70), so both tasks run again once.
  - The form adds no read. The re-check makes `stat` and `readlink` calls on `/proc`, not opens; `TraceKinds` counts `/proc` as `system`.
  - The module case reads only `mutation/` and its own temporary directory.
- **The helper's readers on `main`** (round 1's list with the review's O4). Each compiles the file or calls `command`, `run`, `executable`, `call`, `errno`, `require`, `string` or `close`. None calls `execute` or `descriptors`, so neither the new signature `execute(command, scratch, tmp)` nor the re-check's path moves any of them.
  - Module tests:
    - `MutationDomainTest`. Its 38 attempts: `DomainProbe.inherited` puts descriptor 200 in the table and runs `run` in-process; step 1 marks it and the exec closes it, so "write inherited fd" stays refused. Its "descriptor 0" stop is the start check's, before the window.
    - `MutationNativeDomainTest`: it calls `call`, `errno` and `require` directly, and reads no line of `execute`.
    - `MutationKDriverTest` (`B2Cases`), `MutationExitStopTest`, `MutationPathSettingsTest` (`executable`), `MutationStreamingTraceTest`, `MutationTestReadsTest` and `MutationNativeTraceTest`.
  - In `mutation/`:
    - `RunCatalog.structuralChecks`: it runs the helper on absent directories, a stop before the window.
    - `DomainProbe`, `DomainLines`, `DomainPlatform`, `K0`, `K0Cases`, `KPass`, `KSteps`, `B2Cases`, `TestReads`, `LiteralRefusalProbe` and `NativeTraceProbe`.
    - `key-check.sh`, `overlay-pass.sh` and `test-reads.sh`.
  - Review sets (no expectation moves):
    - `review/M5-mutdeep-f2`. `step2.sh domain` (probes, no `run.sh`) keeps three lines. Its attempts line stays. Its `fd7-closed` stays: descriptor 7 is marked at step 1 and closed by the exec. Its descriptor-1 stop stays: it comes from the start check, before the domain line. Its other readers are `tools/domline2.sh`, `tools/race2.sh` and `tseries/plants/PlantRv2{J7b,O1,V2}Test`. `tseries/srows.sh`'s S1 says that a change of this file moves the CLI tests' key, which is what happens.
    - `review/C1-S5-f1` and `review/M6-flake-f1` compile the helper as a unit (for the stand-ins, `call` and `errno`). They never call `execute`, and neither reads the pre-link loop.
    - `review/M1-T6`, `review/M3-T12` and `review/M3-T13a` read `mutation/` for their copies and keys, and run no helper. No `scripts/` literal is added, so M3-T13a's check 8 stays.
    - `review/M6-S1-f3/step0` (the review's probes, no `run.sh`) inserts at the labels "restrict self" and "close inherited descriptors", and both stay.
- **The gate's rows.** Every memo entry whose key reads this file misses once and runs again: the Gradle steps, the whole-tree `memo_step`s, and the sets above by their reads. Their outcomes stay; the builder's lane-T gate shows them.

## 6. M6-flake and M6-flake-f1

M6-flake's record (`docs/runs/M6.md`, "M6-flake", `f6015a8b`) found that the stops of 2026-10-18 came from the native errno read, not from this window.
- `MutationNativeTraceTest`'s `readlink ... errno=11` stops come from a trace-only run: no domain, no command, no descriptor.
- The errno was read by a second downcall after `syscall`.
- Its own line: "Not M6-S1-f3 … Its single-threaded step touches neither `NativeTrace.link` nor `errno()`."

M6-flake-f1 merged at `53511791` during the first session. In lines 8 to 37 it changes `NativeDomain`'s downcall handles (`captureCallState("errno")`), `call` (a state segment per thread) and `errno()` (which reads the captured value), and removes the `__errno_location` downcall. It also adds `MutationNativeDomainTest` and `review/M6-flake-f1`.

**The form does not touch what M6-flake-f1 changes.**
- The form's lines are `descriptors` (94 to 107), `execute` (133 to 143) and `run`'s call of `execute` (180). None of them is one of f1's lines.
- The pre-link loop (:137-138) goes. f1 left `errno();` on its line, but nothing reads that line: `MutationNativeDomainTest` calls `call`, `errno` and `require` itself, and `review/M6-flake-f1` compiles the units.
- The window calls `call` three times. Each call reads the thread's state segment, which `run`'s first `call` made on this thread.
- f1 makes `require`'s errno in the window the call's own, so a failing `close_range` or `execve` reports its own errno. That is the line (p6) expects.
- This branch's base `e63f2d49` predates f1, so the builder merges `main` first. No conflict is expected in the file: the hunks are separate.

## 7. The builder's work, after step 0 approves

1. Merge `main` (M6-flake-f1 among it), with `STATUS.md` by rule 5.
2. In `mutation/NativeDomain.java`, section 2's changes and nothing else:
   - steps 1 to 4, with flags 6 at steps 1 and 3;
   - `descriptors` on `/proc/thread-self/fd`;
   - `run` passing `scratch` and `tmp`;
   - the pre-link loop and its comment removed.
3. A module case beside `MutationDomainTest`, tagged as its cases are.
   - At test time it builds one plant copy from the checkout's file, by section 8's insertion; the copy chooses its planted code at run time by a variable.
   - It asserts the branch's outcomes in three helper runs: (p1); (p2a), exit 2 with the line naming descriptor 1; and (p6) on the real helper, exit 2 with `execve: errno 13`.
   - Then t0 goes red for any of four wrong forms of `execute`: without the unshare ((p1)), without the re-check ((p2a)), or with a close in place of the mark at step 1 ((p2a)) or at step 3 ((p6)).
   - The case's CPU seconds go in the record, since t0 is the budget's.
   - `main`'s outcomes are a record, not a test.
4. Plants (p1) to (p3) and (p5) to (p8), each run on `main`'s helper (`53511791`'s bytes) and on the branch's. Record the commands and outputs in `docs/runs/M6.md`, "M6-S1-f3".
5. `bin/achates mutate --self-test`, `scripts/gate.sh --self-test` and the hook's `make t0`. Then write "M6-S1-f3 · ready for its gate on lane T".

## 8. The plants, and the acceptance

**How each plant is made.**
- It is a copy of the file under test (`main`'s at `53511791`, or the branch's head), with code inserted at a place found by its label string. The labels are "restrict self" and "close inherited descriptors" on both helpers, and "close before execve" on the branch's.
- It is compiled alone, as the tests compile the helper, and run alone (not under a tracer).
- Two latches hold its order; no timer is involved. A planted thread starts where its plant says and waits. At the insertion, the exec'ing thread releases it and waits until it has acted.
- The denied file lies beneath the helper's denied store. The outside file lies in a directory beside the scratch, outside `/tmp`, in no write grant.
- Outcomes marked *measured* are the review's round 1 record (`probe.txt`). Round 1's form had flags 2, where this form has 6. The others are predictions.

**The plants.**
- **(p1), for U1.** Insertion after each helper's last step before `execve`: "close before execve" on the branch, "close inherited descriptors" on `main`. Acting after step 3, the plant also catches a form whose step 1 marks without the unshare, since no later mark could then catch its descriptor. The planted thread is outside the domain. It opens the denied file with `openat(AT_FDCWD, path, O_RDONLY)` (no `O_CLOEXEC`) and `dup2`s it to 200. The command is `/usr/bin/bash -c 'cat <&200'`.
  - On `main`: the denied bytes are printed (*measured*, `p1-main`). The descriptor reached the command from outside the domain.
  - On the branch: bash reports "200: Bad file descriptor", and nothing of the file is printed (*measured* with flags 2 after step 1: `p1-unshare`, `form-p1`).
- **(p2a), for U3 and U6.** Insertion after "restrict self". The planted thread `dup2`s the outside file onto descriptor 1. The command is `/usr/bin/bash -c 'echo reached'`.
  - On `main`: "reached" lands in the file, exit 0 (*measured*, `p2a-main`).
  - On the branch: the helper stops with exit 2 and the `STOP:` line naming descriptor 1. The command never runs, and the file stays empty. (Round 1's form printed the line and then died with 139: F1.)
- **(p2b), for U3.** As (p2a), but inserted after "close inherited descriptors".
  - On `main`: "reached" lands in the file (*measured*).
  - On the branch: "reached" goes to the helper's own standard output, and the file stays empty (*measured* with flags 2).
- **(p3), for U4,** on the branch only. The exec'ing thread itself, inside the domain, opens a file of the scratch without `O_CLOEXEC` and `dup2`s it to 202. The command is `cat <&202`.
  - Inserted before "close before execve": bash reports a bad descriptor, because step 3 marked it and the exec closed it (*measured* with a close at step 3).
  - Inserted after "close before execve": `cat` prints the file (*measured*). That is the claim's edge, the helper's own code after its last step; on the head only `require`'s return and the `execve` downcall run there.
- **(p4), for U5 (ii).** The reviewer's, at step 2; the builder may skip it.
  - Insertion before "close inherited descriptors". The planted thread sets its own `no_new_privs` and attaches a filter that returns `SECCOMP_RET_USER_NOTIF` for `execve`, with `SECCOMP_FILTER_FLAG_NEW_LISTENER | SECCOMP_FILTER_FLAG_TSYNC | SECCOMP_FILTER_FLAG_TSYNC_ESRCH`.
  - It then serves one notification: `ADDFD` of the denied file at a fixed number n with `SECCOMP_ADDFD_FLAG_SETFD`, then `SECCOMP_USER_NOTIF_FLAG_CONTINUE`.
  - On both helpers, `cat <&n` prints the denied bytes. That is the row's cost, NOT CLAIMED. Under S the same plant ends with no command.
  - If the container refuses the call, the refusal is recorded, and the row stays NOT CLAIMED by reading.
- **(p5), for U6.** Insertion after "close inherited descriptors": `throw new IOException("planted stop after step 1")`.
  - On `main`: the `STOP:` line, then 139 (the review's mechanism; a record).
  - On the branch: exit 2 with the line.
- **(p6), for U6 and O1.** No plant. The command lies in the denied store, so Landlock refuses the exec with errno 13.
  - On `main`: the `STOP:` line `java.io.IOException: execve: errno 13`, then 139 (*measured*, `main-execve-fail`).
  - On the branch: exit 2 with that line.
- **(p7), for U6.** Insertion after "close before execve" (on `main`, after "close inherited descriptors"): `Class.forName("java.util.concurrent.Exchanger")`, a class not loaded before. The command is `/usr/bin/true`.
  - On `main`: 139 (the review's `load-window` measured it after a close).
  - On the branch: the class loads (from `jrt:/java.base`), and the exit is 0.
- **(p8), for U4 (O2).** The exec'ing thread starts a thread after "close inherited descriptors" and releases it after "close before execve". The thread opens a file of the scratch without `O_CLOEXEC` and `dup2`s it to 201. The command is `cat <&201`.
  - On the branch: bash reports a bad descriptor, because step 3 left the thread on the first copy.
  - The same run with the denied file in place of the scratch file: the thread's open fails with errno 13, since the thread is inside the domain (*measured* with the image kept: `p5-kept-denied`).
  - On `main`: a record.

**Acceptance.**
- (p1) to (p3) and (p5) to (p8) on both helpers, recorded by the builder and run again by the reviewer, together with (p4);
- the module case;
- `bin/achates mutate --self-test`;
- `scripts/gate.sh --self-test`;
- one gate on lane T.

There is no K (d), no affected deep (the task is untrusted, changes no fixture, and the helper is in no install), and no other run.

## 9. For step 0, round 2: what to attack

- **The kernel reading of flags 6**, on copies of `main`'s helper with the form's steps (the round-1 tools take the flags as a knob). What to measure:
  - the copy is whole and marked from 3 up, and the old table keeps its flags. The `flags` line of `fdinfo` reports the table's own close-on-exec bit, so compare `/proc/thread-self/fdinfo/3` with the leader's `/proc/self/fdinfo/3` after step 1;
  - the command's table holds 0, 1 and 2 only;
  - the container's seccomp profile accepts flags 6.
- **F1's paths on the form:** (p2a), (p5), (p6), (p7) and (p8). Every stop is exit 2 with its line; a class loads after each step; a thread started after step 1 runs.
- **The window after step 3** against U4, and the point of no return against U6.
- **U′ against R1 and S** (section 3). Is the comparison fair? Is any cost or gain of S missing?
- **Section 5's lists against the head**, with the review's O4 readers among them. A trace row, a K row, a T read or a review set's expectation that moves and is not named is a finding.
