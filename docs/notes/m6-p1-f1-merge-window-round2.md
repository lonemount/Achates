# M6-P1-f1: limited merge-window repair round 2

Builder, 2026-10-19, continuing from reviewer rejection `c3ab3e60`.
Lane T checked first: `nproc` is 4 and `cpuset.cpus.effective` is
`0,2,4,6`. Scope: F1 and F2 in the review's top section only.
Earlier rounds and their approvals remain in `docs/reviews/M6-P1-f1.md`.

F1 restores `KotlinServer.classPath()` to the fixture code source
(`Compilers.class`) followed by the pinned Kotlin dependency jars.
`KotlinServerTest.fake()` appends `EvidenceJvm`'s code source itself,
alongside its test code source: the Fake parent's parent-death mode
constructs a checked launcher, while the product compiler child needs
no verify classes. The shared launch construction stays in the parent.
This implements `plan/C1-tasks.md`, C1-codecache-f1 step 1 item 2,
and the review's specific repair.

F2 removes the appended `  [heap-shape: ...]` diagnostic before parsing
the JVM outcome in `MutationRows.detection`. A finding can accompany
any kept value verdict (`frontend/diff/Diff.java`), as well as the
`HEAP_VIOLATION` verdict used when the values agree. Parsing only the
outcome preserves the distinction between an oracle mismatch and an
actual timeout or harness failure. This changes mutation reporting,
with no change to the verdict, comparison, fixture or review set.
The reviewer's `review/M6-P1-f1-mw` check 3 is the regression pin.

Validation outputs and exits are saved under
`docs/notes/m6-p1-f1-data/merge-window-round2/`.
The required foreground command before the first STATUS-changing commit:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

PASS, exit 0, quiet output (`root-gradle.log` and `.exit`).
The two unchanged reviewer sets then ran alone, sequentially, against
the rebuilt install:

```sh
bash tests/fixtures/review/C1-codecache-f1/run.sh .
bash tests/fixtures/review/C1-codecache-f1/run.sh --deep .
bash tests/fixtures/review/M6-P1-f1-mw/run.sh .
```

All three exited 0. C1-codecache-f1: 53 checks ok, W17.434 s,
C23.601 CPU s. Its five plants (`flags`, `text`, `tree`, `env`, `cp`)
all caught, with tree/env/cp failing exactly their one intended line:
W41.466 s, C56.488 CPU s. M6-P1-f1-mw: all four checks ok
(plus the CR escaping assertion), W0.400 s, C0.567 CPU s;
check 3 now labels the annotated MISMATCH `oracle`, while check 4's
timeout stays `error`. Bash `time` supplied these timings;
`/usr/bin/time` is absent (the initial wrapper exited 127 before
starting any test). No reviewer fixture or comparison changed.

The root Gradle run includes KotlinServerTest 7/7 and MutationRowsTest
5/5, zero failures/errors/skips. Before the repair commit, ordinary
foreground `make t0` PASS first run: W12.9/180 s, C/f23.2/240 CPU s,
f1.00, Q4/1. All rows ok; the normal commit hook is still required.
The container's normal cache stays unchanged.

## Gate and handoff

One plain foreground `make gate` on repair commit **7d714391**,
lane T alone, normal `ACHATES_CACHE=/cache/achates`: **PASS, exit 0**.
All **117 check rows / 94 review sets ok**, 15 memoized;
no row over its cap, cancellation or wall-limit end. W727.6 s,
C1842.8 CPU s / f1.00 = **1842.8 judged CPU s of S2400**, Q4/1.
Wall exceeds 600 s, but CPU is within the share and the 1,800 s wall
limit was not reached. No rerun. Preflight: nproc 4, cpuset 0,2,4,6,
cpu.max 400000/100000, memory.max 7516192768 (7 GiB),
load 1.29/1.90/1.94. A later host reading during progress was
8.48/7.06/4.35; it does not replace the gate's probe readings.
The log was redirected to a file; the gate itself stayed foreground.

Fresh gate rows include C1-codecache-f1 (W28.6, C24.4, judged22.4 s),
M6-P1-f1-mw (W1.3, C0.6, judged0.5 s), M6-P1-f1-p7
(W25.1, C17.0, judged15.6 s), and M6-P1-f1 (W25.6, C20.4,
judged19.1 s). Gradle build, determinism, quick conformance and
the other gate steps passed. Differential 14,170/14,170 pass,
2,801,913 rows, zero mismatches/errors/timeouts/crashes, all memoized;
evidence 12,282/12,282 pass and 1,903 files equal their goldens.

Full output: `merge-window-round2/lane-t-gate.log` and `.exit`.
The final table and probe readings are in `lane-t-gate-table.txt`,
also copied into `docs/runs/M6.md`. The preflight is saved separately.
M6-P1-f1 moves to Done; the limited round-2 request names F1 and F2
with their repair commit **7d714391**. All earlier review rounds and
approvals remain in the review document. The reviewer and operator
merge gate remain; no push.

Before the final records commit, ordinary foreground `make t0` PASS
first run: W5.9/180 s, C/f7.3/240 CPU s, f1.00, Q4/1, all rows ok.
Output and exit: `merge-window-round2/final-t0.log` and `.exit`.
The normal hook enforces T0 again on commit; no bypass.

## Earlier STATUS entries (historical)

The following three entries left Tasks in progress at completion.
The older stops and rejection are retained here as they stood:

M6-P1-f1 · ready for its gate on lane T · builder repair round, 2026-10-19, continued from c3ab3e60 (nproc 4, cpuset 0,2,4,6). Limited merge-window F1 repaired: product compiler classpath is fixture plus Kotlin jars; the Fake parent adds verify itself. F2 repaired: strip the appended heap-shape diagnostic before mutation outcome parsing. Required foreground root Gradle command PASS, exit 0. Both unchanged review sets alone PASS: C1-codecache-f1 53 checks, W17.434/C23.601 s; its five plants caught, W41.466/C56.488 s; M6-P1-f1-mw four checks (including F2's check 3), W0.400/C0.567 s, timeout still error. Next: one foreground gate alone, round-2 review request and Done record. Record and logs: docs/notes/m6-p1-f1-merge-window-round2.md. Earlier stops and review verdicts below remain historical.

M6-P1-f1 · stopped at its lane-T gate · builder, 2026-10-19, on e728323d. Lane checked first: nproc 4, cpuset 0,2,4,6, cpu.max 400000/100000, 7 GiB; nothing else timed beside the single foreground make gate, normal ACHATES_CACHE=/cache/achates. **FAILED, exit 2**, W445.8/1800 s, C/f1264.2/2400 CPU s, f1.00, Q4/1. The only failed row is review/C1-codecache-f1 (19.7 CPU s), whose check 4 still expects LANG, LC_ALL, TZ and a fixture-plus-Kotlin-only classpath. O1's shared EvidenceJvm construction gives LANG, TZ and needs verify on the private classpath for the existing child parent-death probe. These are reviewer-owned assertions; builder changes neither fixture nor comparison. Gradle build, review/M5-F3b-f3 and determinism were cancelled by the failed row; no cap or wall-limit end. Both task review sets passed; differential 14,170/14,170, conformance and evidence 12,282/12,282 passed. No rerun, no new Done declaration; the reviewer's limited merge-window round and reconciliation of those two assertions are next, then a separately authorized gate continuation before ops/finish. Request: docs/reviews/M6-P1-f1.md. Table, full log and stop: docs/notes/m6-p1-f1-merge-window.md and its merge-window data directory; docs/runs/M6.md. Merge 723085be, O1, CR census/plant red 2/2 and green 2/2, MutationRows heap-report fix and exact-M regression repair remain as recorded; e728323d is the separate rule-5 STATUS cleanup. Saved module acceptance 1,277/1,277 (53 gate-tagged); prior approvals and lane-S T0 passes remain historical.

M6-P1-f1 · the reviewer's limited merge-window round (reviewer, 2026-10-19, on 450af340; `docs/reviews/M6-P1-f1.md`, the top section): **REJECTED, F1 and F2.** The two check-4 assertions of `review/C1-codecache-f1`, decided from the design: the **environment** is the design's (decision "M6-P1, round 7", item 5; `docs/fixture-format.md` 6.3: exactly `LANG=C.UTF-8`, `TZ=UTC`; the JVM's defaults under the two maps measured identical, and no `LC_*` can reach a cleared environment), so the assertion now states `EvidenceJvm`'s map, exact, with a plant (`REVIEW_PLANT=env`) that it catches; the **class path** is not (`plan/C1-tasks.md`, C1-codecache-f1 step 1 item 2, "the jars kotlinc needs"; the f1 note: the tool's other project jars excluded, plants add only their own test code), so the assertion stays and is **F1**: `verify-0.1.0.jar` is on the compile server's private class path for one test's parent process (`KotlinServerTest.fake()` derives the `Fake` parent's command from `KotlinServer.command()`), while the product child loads 0 `achates.verify.*` classes with or without it and compiles byte-equal class files (measured, `build/rv-mw`). Repair: `classPath()` back to `Compilers.class` alone; `fake()` appends `EvidenceJvm`'s code source itself. **F2:** `MutationRows.detection` labels a `MISMATCH` row that carries the appended `[heap-shape: …]` finding as `error`, not `oracle` (`Diff.java` 298–299 appends the finding to every kept row with one; the repair covers the `HEAP_VIOLATION` verdict alone; pre-existing on `main` by reading; measured `2 1 error fail`); one-line repair; pinned in the new set `review/M6-P1-f1-mw` (4 checks, check 3 red; ~2 CPU s). Held: the four resolutions against `git merge-tree`'s tree `71134d04` (both parents' lines, markers only removed; `--cache-below`'s lower layer never feeds the image record); O1's launch through `EvidenceJvm.command/process`; M6-G9 reproduced with the builder's driver (main's reader RED 2/2, part 7b GREEN 2/2; records' bytes as committed; N1: a stored result can now hold a raw CR, no product reader splits on it); the exact-M test. Set `review/C1-codecache-f1` alone on 450af340: 52 ok, 1 FAIL (F1), 23.7 CPU s; plants env/cp by hand each fail their line. One `make gate` on lane T alone (nproc 4, cpuset 0,2,4,6, load 0.34): **FAILED, exit 1**, W206.1/1800 s, C/f575.8/2400, f1.00, Q4/1: `review/M6-P1-f1-mw` FAILED (1) at 0.7 s (F2's pin), then M1-S1, M3-T3b, M4-F4 cancelled and the rest of the sets not started (`C1-codecache-f1` among them); every started step ok; no cap or limit; not rerun (two filed fixtures' red). Table in the review. Next: the builder's repair round (F1, F2), both sets alone, the gate on T, then this round's reading holds.
