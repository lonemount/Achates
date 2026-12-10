# M6-P1-f1: part-6 lane T attempt, interrupted by its observer

2026-10-14, builder, implementation `3f7ae538`, cpuset `0,2,4,6`,
`cpu.max=400000 100000`, unchanged `ACHATES_CACHE=/cache/achates`.
One `make gate` was started; no other test or benchmark ran beside it.
No host-load wait, cache cleaning/seeding, budget/cap/share/limit change,
fixture edit, implementation repair or hook bypass.

**INCOMPLETE / NOT COUNTED.** The gate has no final verdict. The builder's
new read-only `GateRecordWatch.java`, which launched and waited for the
foreground gate while observing image-record creation, failed with
`NoSuchFileException` registering a generated compiler directory that
had already disappeared:

```text
build/gen/s1-n50/classes/.compile-17828056537734898025/gen
sun.nio.fs.LinuxWatchService$Poller.implRegister
```

The complete unchanged stack is in `part6-lane-t/gate.log`.
The observer exited 1. By the subsequent process inspection neither
`make`, the gate shell nor `GateSupervisor` remained, but four detached
step groups and the gate-started Gradle daemon remained. Those owned
process groups were terminated; `cleanup.txt` confirms that no test,
daemon or gate process survived. **Owner: this continuation's builder and
its measurement wrapper**, not the reviewer or product implementation.
The observer failure interrupted supervision; its exit is not a captured
`make` exit. `gate.exit` and `end.txt` are the wrapper's exit/time.
There is no CodeCache-full failure and no warm-up or gate rerun.

The acceptance command and plants saved at `3f7ae538` remain unchanged:
891 module tests passed, including gate-tagged cases and both refusal
plants (`m6-p1-f1-launchers.md`, round 14). They were not repeated.
This gate completed fixture lint/build/list (1,884 variants, zero errors,
1,810 compile memo hits and zero fresh compiles), the keyword check,
mutation and deep-judge self-tests, promise check and Lean build (66 jobs).
Other steps had started but no final gate table was produced. The
negative lines in the deep-judge self-test are its deliberate plants.
Likewise the saved cut-world `ImageStoreOptions` class-loading failures
in M1-T1d, M2-T1a and M3-T3c are followed by passing whole-world fallbacks
and zero wrapper exits; `scripts/review-loaded.sh:reads_loaded_gate`
explicitly permits that fallback. They are not a failed final review row.

## Acceptance accounting that could not be completed

| Required datum | This attempt | Previous gate |
|---|---|---|
| review/M5-T2c judged CPU, required <=48 s | Not run to a recorded row | 127.7 s, over its 60 s cap |
| Complete tier judged CPU | Unavailable; no verdict | 2,380.1 s / 2,400 s |
| Image records / full hashes during the complete gate | Unavailable; observation interrupted | Not counted |
| CPU spent hashing during the complete gate | Unavailable; no post-gate benchmark run after the stop | Round-13 measurements/projection, not a gate measurement |

The observer logged 303 baseline records and **one new pin-valued record**
before failing, at 15:04:05.421769702 UTC:
`/cache/achates/jdk-image-check/cc/cca45bc9435b1d12f632d4db7eb3aba47068a53476ca83d450ee09220f983b00`.
That is a lower bound, not the complete gate count. The new record
follows a successful full image hash by construction; no hash CPU is
inferred from the record timestamp. The gate starts at approximately
15:04:02 UTC (its META wall timestamp); the observer started its child
at 15:04:01.824935608 UTC. At the 15:06:20 interruption/cleanup checkpoint,
container CPU minus the gate's META baseline is 498.232420 s, including
observer work and the detached work after supervisor loss, before probe
subtraction. This is **partial raw consumption**, not the gate's judged
total, and cannot be compared as a completed acceptance to 2,380.1.

The raw control records were preserved in `interrupted-control.tar.gz`,
excluding the exported environment file (unnecessary to reproduce the
table, and potentially containing credentials). `partial-table.txt`
comes from the unchanged supervisor's `--render` on the saved controls.
It prints only finalized rows; its synthetic library-render total
(`wall=0.0`, CPU sampled later) is **not** a gate measurement. The same
finalized rows are copied to `docs/runs/M6.md` with this limitation.
`start.txt`, `interrupted.txt` and `cleanup.txt` retain actual UTC,
load and cgroup readings; no reading was used to wait for the host.

## Observation failure learned here

Registering a WatchService watch on an enumerated temporary directory
can race with its deletion. The failed historical observer source is
retained for audit, **not ready for reuse**. A future observer must
tolerate disappearance and must always keep waiting for its foreground
gate child even when observation fails. An observer must never own the
gate's ability to finish. No fix or further probe was made after this
stop. No product source or reviewer set changed.

The task remains in **Tasks in progress**, with no Done line or review
request. A later operator continuation must arrange the remaining
acceptance; this session does not repeat its single gate. Ordinary
foreground T0 and the normal commit hook remain required below.

Checkpoint ordinary foreground `make t0`: **PASS, exit 0**, W4.6/180 s,
C/f5.5/240 CPU s, Q4/1, f1.00, all rows ok. Gradle fast tests reuse their
valid memo; the documentation-only continuation affects no fixture or
differential result. Full output: `part6-lane-t/t0.log`. No retry, host-load
wait or cache change. The normal commit hook enforces T0 again.
