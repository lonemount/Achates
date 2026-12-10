status: approved

# M6-flake4-f1 — `review/M6-P1-f1-p7`'s `batch sigquit` check, by construction (reviewer, lane L2, 2026-10-19)

The reviewer's own set; no builder code changes. On branch `M6-flake4-f1` from `70f9fbe2` (the triage record,
`docs/runs/M6.md`, "M6-flake4"; STATUS.md, "Failures under triage"). Changed: `tests/fixtures/review/M6-P1-f1-p7/`
`tools/Batch7.java`, `run.sh` (one word, the new row), `README.md`, and the new `tools/flake4/Margin7.java` (the plant,
not run by `run.sh`). The runner, its 2,000-character window and every other check are as they were.

## The property

The row asserts that the planted `Conf.run` made HotSpot write its thread dump on SIGQUIT, and that the dump's bytes
reached the runner's diagnostics (`Result.stderr()`, the last 2,000 characters) without taking a row: each row its own sum,
no crash, no timeout, nothing not run.

## The change

`Batch7.written("sigquit")` names `JNI global refs:` in place of `java.lang.Thread.State`. A new row, `sigquit-deep`
(run by `run.sh`), pins the old flaw without load: the plant first starts the process reaper (`/bin/true`), then a daemon
thread parked 60 frames deep, then sends the same SIGQUIT. That thread is the dump's last Java thread, and its frames
follow its `Thread.State` line. Each `ok`/`FAIL` line of `Batch7` now also prints where in the window the named bytes
start (`yes, at <offset> of <window length>`), so every run records its margin.

**Why the line sits well inside the window.** HotSpot prints the dump (`VM_PrintThreads`) as every thread, then
`JNI global refs: <n>, weak refs: <m>`, then a blank line, and then the heap block (`Universe::print_heap_at_SIGBREAK`).
The batch JVM runs with `-XX:+UseSerialGC` (`Harness.jvmCommand`), so the heap block is a header and eight lines whose widths
change only with the digits of their sizes. In all 35 sigquit windows I measured, the line starts **765 or 766 characters before
the window's end, at offset 1,235 or 1,234 of 2,000**. Only bytes written after the line could move it: the heap block's
digits (one character in these runs) or a later write by the plant (it writes nothing). The last Java thread's stack is
printed before the line, so it cannot move it. The thread parked 60 frames deep left it at 1,234 to 1,235. The old string
belongs to the last Java thread. It started at offset 4 (the Common-Cleaner last) or 991 (another thread last), and it
fell out of the window when the last thread's stack was deeper.

**Why the check is not weaker** (CLAUDE.md, "Never": relax a rule or loosen a comparison).
1. *Same writer, and only that writer.* `libjvm.so` holds the line's format string once
   (`JNI global refs: %lu, weak refs: %lu`). `lib/modules` has 0 occurrences and no other `lib/*.so` holds it, so no
   Java code of the JDK prints it. On this JVM's standard output only a thread dump prints it, and the plant's SIGQUIT is
   the only thread dump here. `-XX:+DisableAttachMechanism` rules out `jcmd Thread.print`, whose output would go to the
   attach socket anyway. The plant writes nothing itself.
2. *It implies what the old string showed, and more.* HotSpot writes the line after every thread of the dump, all to
   fd 1. `EvidenceChannel`'s stdout drain appends that stream's bytes in order. So when the line is in the diagnostics,
   every earlier byte of the dump has passed through the same drain before it, every thread's `java.lang.Thread.State`
   line among them. The old string showed that at least one thread's line got through. The new one shows that the whole
   thread list did, so a dump cut short after a few threads would satisfy the old check and fail the new one.
3. *It is red without the dump* (plants below): no SIGQUIT gives `FAIL batch sigquit ... NO`. The no-signal control
   leaves an empty window.
4. *Nothing else moved.* The rows, crash, timeout and not-run conditions are unchanged. The window (2,000, the runner's)
   is untouched. There is no retry, no skip, and no second chance: each run is judged once. The added row only adds a check.

## Runs

The plant is `tools/flake4/Margin7.java`, compiled with `Batch7.java` against the install's `lib/*` (driver
`build/rv-flake4/margin.sh <out> <mode> <n> [<loops>]`, not committed). It runs Batch7's own call
(`BatchProcess.runJvm` over `Harness.jvmCommand`, iadd, 5 rows) n times and prints both strings' offsets.

The load I made is busy loops `(while :; do :; done)` in this container: cpuset 9,11, `cpu.max` 200000/100000, nproc 2.
They started 20 s before the measured command and were killed at its end; no loop was left afterwards. "Load" is the
host's 1-minute `/proc/loadavg` at start / end, which includes the other lanes.

Before the runs, the root command (decision "M4-S3", item 11) ran once in the foreground:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: exit 0, wall 211.5 s, quiet log (load 5.38 / 7.05).

| # | what | loops | load | result |
|---|---|---|---|---|
| P1 | plant `sigquit` ×10 | 0 | 4.85 / 5.18 | rows right 10/10; `JNI global refs:` at 1,235 in 10/10; old string at 4 (8), at 991 (2); wall 7.8 s |
| P2 | plant `sigquit` ×10 | 0 | 6.91 / 7.56 | rows right 10/10; new at 1,235 in 10/10; old at 4 in 10/10; wall 7.8 s |
| P3 | plant `plain` ×3 (control) | 0 | 7.56 / 8.16 | rows right; window 0 characters; neither string |
| P4 | **plant `sigquit` ×20, loaded** | 12 | 14.67 / 17.42 | rows right 20/20; **new at 1,235 in 20/20**; **old absent in 4/20** (runs 4, 5, 13, 15: complete dump, heap block present, window opening inside the reaper's `MethodHandles$Lookup` / `AbstractQueuedSynchronizer` frames), at 991 (15), at 4 (1); wall 35.7 s |
| P5 | plant `sigquit-deep` ×5 | 0 | 9.04 / 9.04 | rows right 5/5; new at 1,234 (3) / 1,235 (2); old absent 5/5 |
| P5b | plant `sigquit-deep` ×2, the committed `Margin7` (plant from `Batch7.plant`) | 0 | 5.75 / 5.75 | rows right 2/2; new at 1,235 2/2; old absent 2/2; wall 3.3 s |
| P6 | red: `Batch7` with the `sigquit` plant's kill removed (sleep kept), modes `sigquit plain` | 0 | not sampled (no loops of mine) | `FAIL batch sigquit: ... NO (0 chars)`, `ok batch plain`; exit 1 |
| P7 | red: `Batch7` with the old string on `sigquit-deep`, ×3 | 0 | 20.13 (my loops' decay) | `FAIL batch sigquit-deep ... NO (2092 chars)` 3/3; exit 1 |
| S1 | **`run.sh .`, the set alone, quiet** | 0 | 7.24 / 6.19 | **exit 0, 55 ok, 0 failed**; `sigquit` at 1,235 of 2,000, `sigquit-deep` at 1,235 of 2,000; wall 16.9 s, user 16.5 + sys 1.2 s |
| S2 | **`run.sh .`, beside a load** | 12 | 7.85 / 13.61 | **exit 0, 55 ok, 0 failed**; both rows at 1,235 of 2,000; wall 96.6 s, user 15.9 + sys 1.2 s |
| S3 | **`run.sh .`, beside a heavier load** | 24 | 14.42 / 25.69 | **exit 0, 55 ok, 0 failed**; both rows at 1,235 of 2,000; wall 172.7 s, user 15.5 + sys 1.2 s |

P4 reproduces the triage's failure (1 of 4 there, 4 of 20 here) on the same plant and the same load ratio (6 loops a
core). The new string held in every run in which the old one failed. The set's cost grows by one batch JVM (17.7 CPU s
quiet, against about 17 before by the triage's run 1), well under the 60 CPU s cap per set. It is not a TIMED set and
needs no entry there.

No gate here: one file set of my own changed, and the operator's merge gate runs it. The hook's `make t0` runs on the
commit.

## What I tried that did not break it

- The last thread's stack depth, by construction (60 frames, P5, `sigquit-deep`), and by load (P4, S2, S3): the margin
  stayed 1,234 to 1,235.
- The heap block's variation over 35 windows: it differs only in its numbers (eden `used`, percentages, Metaspace
  `used`/`committed`), at most one character in length.
- Other producers of the string: none in the JDK's classes or other libraries, attach off, and the plant prints nothing.
- Interleaving with stderr: the drains append 1,024-byte chunks of each stream, so another writer's chunk could split the
  line. In the 35 windows nothing but the dump's text follows the line (the tails differ only in their numbers), and
  the `plain` control's window is empty: these JVMs write nothing else.
