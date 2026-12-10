# M6-P1-f1: completed plain lane T gate

2026-10-14, builder, from `c7749957` (parts 1–6; implementation through
`3f7ae538`). Lane T, cpuset `0,2,4,6`, `cpu.max=400000 100000`,
unchanged `ACHATES_CACHE=/cache/achates`.

**PASS, make exit 0.** One plain foreground command:

```sh
make gate > docs/notes/m6-p1-f1-data/plain-lane-t/gate.log 2>&1
```

No wrapper, observer, watcher, other command or timed work ran around
or beside the gate. Tool calls only waited for that foreground command;
even the log and store were read after it exited. No gate rerun, load
wait, cache cleaning/seeding, implementation repair, fixture/reviewer-set
edit, cap/budget/share/limit change or hook bypass. The earlier observer
interruption at `c7749957` had no verdict; this is the operator-directed
gate itself, as the continuation instruction explicitly permits.

## Acceptance and complete table

| Required result | Plain gate | Previous complete gate |
|---|---:|---:|
| review/M5-T2c judged CPU s, required <=48 | **26.7**, f1.00 | 127.7, over cap 60 |
| review/M5-T2c checks | 272/272 | 272/272 |
| Tier judged CPU s / share | **1642.8 / 2400.0** | 2380.1 / 2400.0 |
| Tier wall s / fixed limit | 500.2 / 1800.0 | 628.3 / 1800.0 |
| All check rows / review sets ok | **109 / 86** | 103 / 81; one cap failure |

90 check rows ran fresh and 19 were memoized. The tier's factor is 1.00,
Q4/1. No red row, cap failure, cancellation or wall-limit end. No
CodeCache-full warning/error occurred, so no C1-codecache warm-up.
The gate's own daemons and shell accounting remain in the table.
The judged tier total is 737.3 CPU seconds below the prior complete gate;
the memoized rows/results differ, so this difference is not an isolated
measurement of part 6's saving.

Saved full module acceptance **891/891**, zero failure/error/skip,
including gate-tagged cases, and all required red/green plants remain
applicable (`m6-p1-f1-launchers.md`, rounds 13–14). Not repeated.
The gate passes full goldens (1884 IR, 1884 manifests, 9732 Lean),
125 conformance operations, determinism for all 1227 fixtures,
near-miss quick's 11 programs, differential **14157/14157** methods and
2797659 rows (1056 memoized, zero mismatch/error/timeout/crash/unrun
model rows/stopped batches), evidence **12239/12239** and all 1884 stored
evidence documents equal, coverage 765/765 and public licenses 104/104.

Whole log, captured make exit, complete table and UTC command boundaries:
`m6-p1-f1-data/plain-lane-t/{gate.log,gate.exit,gate-table.txt,start.txt,end.txt}`.
The full unmodified final table is also appended to `../runs/M6.md`.

## Image records counted after the gate

The store was not enumerated during the gate. After exit, `find` listed
every regular file in `/cache/achates/jdk-image-check`, including mtime,
size and path: **6 records**. Three have mtimes after the saved start
boundary and before the end boundary; each is exactly 64 bytes and
equals the packaged pin
`f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e`.
Thus **3 new records / full image hashes in the shared store**. The
production check writes these records only after hashing equal to the
pin; timestamping a record is not CPU instrumentation.

The separate post-run listing of this worktree's `build`, `frontend`
and `/tmp` contains **299 retained scratch records, none newer than the
gate's start**. Listings and new pin-valued records are saved in
`plain-lane-t/*image-records.tsv` and `new-image-record-values.tsv`.

**Scope of this count:** shared-store writes and surviving scratch
records. A post-run listing cannot recover records in temporary stores
that their owning step removed, nor count full hashes under `--no-cache`
or an unavailable store. For example, the unchanged M5-T2c set creates
its own temporary explicit cache and removes it on exit. Those hashes
and repeated checking-code/key hashes are included in the gate's CPU
total, but are not attributed separately by its log. No exact count of
all transient hashes or exact hash-only gate CPU is asserted. The
operator explicitly directed post-run accounting with no observer.

## Remaining hashing cost, measured after exit

`m6-p1-f1-tools/PostGateHash.java` loads the **installed verify jar**,
captures the production walk once, and calls the unchanged production
`hashLeaves` on that captured list. Reflection supplies access to the
private method without an overlay or product edit. Each mode performs
one full hash, checks equality to the packaged pin, then separately
measures the checking jar's own hash. `ThreadMXBean` measures the main
thread's CPU; this is not whole-process CPU or a tier/cap judgment.
Every helper selects a scratch `ACHATES_CACHE` below `build/`; it starts
no evidence JVM and writes no image record.

| Post-run mode | Leaves | Walk CPU s | Full image hash CPU s | Checking jar hash CPU s |
|---|---:|---:|---:|---:|
| Gate flags: C1, SerialGC, no perf data | 451 | 0.026884 | **1.402406** | 0.000689 |
| Default JVM compiler | 451 | 0.031712 | **0.184843** | 0.000534 |

The gate's new shared-store records correspond to three full hashes;
applying the separate C1 measurement gives **4.207218 CPU s** for three
such hashes as an illustrative cost, not a measured component of the
gate. The actual transient/no-cache work and checking-key work remain
in **1642.8 judged CPU s**. No probe ran during the gate, and no costly
`-Xint` hash or acceptance/set rerun was added.

Reproduction (Java 21 only, sequentially, after the gate):

```sh
javac --release 21 -cp 'frontend/cli/build/install/achates/lib/*' \
  -d build/m6-p1-f1/post-gate/classes \
  docs/notes/m6-p1-f1-tools/PostGateHash.java
ACHATES_CACHE="$PWD/build/m6-p1-f1/post-gate/store-c1" \
  java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData \
  -cp 'build/m6-p1-f1/post-gate/classes:frontend/cli/build/install/achates/lib/*' \
  achates.verify.PostGateHash gate-c1
ACHATES_CACHE="$PWD/build/m6-p1-f1/post-gate/store-default" \
  java -cp 'build/m6-p1-f1/post-gate/classes:frontend/cli/build/install/achates/lib/*' \
  achates.verify.PostGateHash default
```

Raw measurements: `plain-lane-t/{hash-c1.log,hash-default.log}`.
Task moved to Done; `docs/reviews/M6-P1-f1.md` requests the reviewer step
on `main...M6-P1-f1`. Reviewer verdict and operator merge gate remain
required; merge after C1 closes, before M6-P1. No push or merge here.
Ordinary T0 and normal hook outcome follow below.

Checkpoint ordinary foreground `make t0`: **PASS, exit 0**, W4.6/180 s,
C/f5.5/240 CPU s, Q4/1/f1.00, every row ok. No affected fixture or
result input; valid Gradle fast-test memo reused. Full log:
`plain-lane-t/t0.log`. No retry, load wait or cache change. The normal
commit hook enforces T0 again on the staged record, without bypass.
