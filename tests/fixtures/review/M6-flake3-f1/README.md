# M6-flake3-f1 — reviewer's set (round 1, 2026-10-20; check 3 brought to the F1 repair before round 2; check 3 (c) in round 2)

`run.sh` is the gate's set for the reviewer's step on `main...M6-flake3-f1` (the held protocol's deadlines in
`mutation/NativeTraceProbe.java`, and the evidence that `MutationNativeTraceTest.run` keeps at its 60 s guard). The verdict is in
`docs/reviews/M6-flake3-f1.md`. Nothing here carries the `// achates-fixture` marker: every file is a driver or a record.

**The property** (`docs/runs/M6.md`, "M6-flake3", "Owner and fix", items 1-3, as the person's repair brief amends item 2 after
round 1; Ξ3 of `plan/M5-tasks.md`'s eighteenth note; `run.sh`'s header has it whole). Every wait of the held protocol is bounded by
the unchanged 60 s guard alone, its limit: no diagnostic deadline ends a case, so a held case that keeps making progress and ends
within the guard ends as it does on main, and a wait whose event does not come is ended by the guard only, red. The probe names each
wait as it begins and ends (driver and tracee); at the guard the test keeps the output so far, the waits begun and not ended, and
every live descendant's task states and syscall text, before cleanup. Nothing is rerun and no assertion changes.

| File | What |
|---|---|
| `run.sh [--deep] [<root>]` | compiles the eight trace units the test compiles, from `<root>/mutation/`, and runs `NativeTraceProbe held-trace` with the test's `java(...)` words. Check 1 (gate): the `[3] file` held case with its tracee started by `/bin/sh` after 60 traced runs of `/bin/sleep 0.5`; the probe must complete it, and the record must hold the 60 `execve` rows and the FIFO's one row as the test judges it (`openat`, flags 65, the printed descriptor, path and real path, `unnamed`, exit 0). `--deep`: 2, the same in the gone-nested form (and the owner's record); 3, two held cases that stall, under the test's own guard (`tools/Stall3.java`): ended by the guard, not before it, the report naming exactly the waits begun and not ended and keeping every live task, every listed process gone after its cleanup; (a) readiness (`exit` form, tracee `/usr/bin/cat`: the driver's `trace-ready line`; cat in `read(0)`), (b) the tracee's descriptor discovery (its marker a symlink to the FIFO: the observer's finding, the opener's FIFO openat and the driver's `psi-held-acted line`; the opener at `t` in that open; the tracer held), (c, round 2) (b) in the gone-nested form: the same three waits, at least four processes (driver, held owner, inner tracer, tracee), all gone. Round 1's form of 3 (ended before 60 s) is what the repair removes; 4, `tools/Storm3.java` |
| `tools/extract.py` | writes `Guard3.java`: the test's `record Result`, `procValue`, `stallReport` and `run`, verbatim, in a class with the test's imports (no JUnit). It fails when those methods move |
| `tools/Stall3.java` | `Stall3 <scratch> <command...>`: the command under `Guard3.run`; prints `completed exit N` and the output if it ends by itself, else `guard after <ms> ms`, the guard's report whole, and `gone <pid>` or `alive <pid>` for each pid the report lists, 5 s after the guard's cleanup |
| `tools/Storm3.java` | `Storm3 <shells> <seconds>`: shells that fork `/bin/true` without pause; `stallReport` on snapshots of them (root and live descendants) until the time is up; prints `calls N escaped E unlisted U` (an exception out of `stallReport` would lose the guard's report and skip its cleanup) |
| `reads` | the eight trace units and the test's source (`--deep`'s extraction) |
| `records/run.txt` | the set's output on the branch at `2afbd5ff` (gate form, `--deep`, a copy holding only the declared files) and on `main`'s files; before round 2, on `5bf2debe` (gate form, `--deep`, the declared copy) and check 3 against four plants; round 2, on `d679e0f7` (gate form, `--deep`, the class fresh and its gate pair) and check 3 against five plants (the fifth, a guard that lists two levels of descendants, red in (c) alone) |
| `records/hold.txt` | before round 2: the tracee's VM Thread at `t` in a traced `openat` of `/sys/fs/cgroup/cpu.max` during a hold that does not end (observation O5 of the verdict; a measurement); round 2, (c)'s case once by hand: the tracee's thread creation stopped at `t` in clone while the owner is held |
| `records/load.txt` | the held case beside busy loops on lane L1, branch against main, and the sleep-count threshold of check 1's form |

Cost in the gate: about 2.5 CPU s (one `javac` of the units, three JVMs of the held case and the sleeps); 31 s wall on a probe that
completes check 1 (21 s on round 1's probe). Not timed: its only limit (120 s) is a hang's stop, four times the case. `--deep`: three 60 s
guards, about 36 CPU s and 253 s wall on lane T (check 4's shells burn two cores for 10 s; 25 CPU s and 193 s on L1 with two guards).

Also changed in this round: `tests/fixtures/review/C1-S5-f1/tools/plant5.py`, plant `taker-held`, now scoped to `heldDescriptor`
(the fix moved the go read into `heldGo`; see the verdict).
