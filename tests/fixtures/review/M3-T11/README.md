# Review fixtures: M3-T11 (the emitter's random tests in D2's form)

Reviewer, 2026-10-03. Request: `docs/reviews/M3-T11.md`. Diff: `frontend/emit/src/test/java/achates/emit/RandomFlowRunTest.java` and
`ScaleFlowTest.java` (tests of the trusted emitter; no main code). Run: `run.sh [--deep] [<repo root>]`; the gate runs the part
without `--deep` (about 11 CPU s besides Gradle), `make deep` runs the rest (about 9 minutes, most of it Lean's kernel failing on the plain runtime).

**The property** (plan/M3-tasks.md, M3-T11; decision "D2 sealed", items 1, 3 and 5): no assertion became weaker. The gate's test of
`RandomFlowRunTest` runs the same document (seed `0xF10`, six documents of nine methods merged by id: 52 methods) and the same rows
(`Samples.rows` at cap 150, seed `^` the id's hash: 3500 rows, compared line by line with the interpreter of section 4) as before, in
`partial_fixpoint` instead of fuel; and every one of the 72 rows of `ScaleFlowTest` (36 documents, both forms) must build, with no exemption,
a failing row failing the test and keeping its package.

| file | what |
|---|---|
| `run.sh` | the checks; builds the test classes of `frontend/emit` with Gradle and compiles the driver against them |
| `tools/Review.java` | the driver, in the test package `achates.emit`: `pins` (the documents and rows by content), `gate-test` and `scale-test` (the real test methods, run in this process; `achates.lean.dir` picks the runtime) |
| `tools/skeleton.py` | the assertion skeleton of a test source: declarations, `run(...)` calls, assertions, forms, the sampler, the comparison, the builds, the generator, every `if`/`for`/`continue`/`return`/`throw` |
| `expected/skeleton.txt` | the skeleton of the two tests at the review (56 lines). Against `main` it differs in the gate test's form, the new deep fuel test, the measuring code, the kept package and the removed guard, and in nothing else |
| `expected/documents.tsv` | the method count and IR hash of the gate's document (52), the deep test's (409) and the 36 `ScaleFlowTest` documents; the rows the two `RandomFlowRunTest` tests compare (3500 and 59064) and their hash; the `partial_fixpoint` count of each default-form `Funs` and that the fuel form writes the fuel constant |

Checks: (1) the skeleton is the pinned text, the gate's test calls `run(0xF10, 6, 9, 150, FIXPOINT)`, the rows loop is followed at once by the
assertion on `built` and the count of 72 is asserted; (2) the pins; (3) the failure path, which M3-T11 had not seen: `ScaleFlowTest`'s
method against a runtime directory that builds nothing fails with the row's assertion naming decision "D2 sealed" item 5 and the kept
package, writes 72 rows `built=false` and keeps all 72 packages. `--deep`: (4) the gate's test against `lean/` passes and reports
`0xF10 FIXPOINT 52`; (5) against a copy of `lean/` with `sealed def` read as `def` it fails in `LeanScratch.build` (Lean killed at the
container's memory limit, exit 137: the tests pass no `-M`, so the kernel's runaway ends at the host's limit, which `LeanScratch.attempt`
reads as the kernel's too); (6) `ScaleFlowTest` against that copy fails on `wide-1-fixpoint`, every small-constant and every fuel row
builds, 5 of the 12 full-range `partial_fixpoint` rows do not (wide 1, 3, 6, 8, 9: the spike's five, `docs/notes/d2-spike.md`), and the kept
packages are exactly those rows. The driver never re-implements the generator, the sampler or the tests: it calls them.

**M12-S4, round 1 (reviewer, 2026-11-12): the memory limit is the driver's.** Checks 5 and 6 run the tests against the plain runtime,
where Lean's kernel runs away; the build ended at the container's memory limit, and `LeanScratch.attempt` reads Lean's exit 137 as the
kernel's. What the OOM killer took there was the host's choice. `--deep` alone failed twice in that round: once the driver's JVM was
taken (`ScaleFlowTest against the plain runtime: exit 137`, no `scale-flow.tsv`), and once, with the JVM out of the killer's reach, the
first process of the next row's build (`wide-6-fuel` not built): a second kill before the first victim's memory was back. The runs of
M12-S3a and of M12-S4's part 2 had lost only `lean`. `tools/Review.java` now has a watcher: every 50 ms it reads each descendant of the
driver (`scripts/lake.sh`, `lake`, `lean`) and ends, with the kernel's own signal, one whose resident and swapped memory is over 6 GiB
(or three eighths of the container's limit, where less), so a runaway is ended once, alone, long before the container's limit, and the
tests read it as they read the kernel's kill. As a second line every descendant is given `oom_score_adj` 1000 (no privilege needed for
one's own children; the driver keeps 0). Check 6 wants the driver's line with at least one process ended, and prints the container's
`oom_kill` count before and after. The rows judge the limit itself: every small-constant and every fuel row must still build under
it, and the five rows that do not are the review's five. The tests are not touched (they are the builder's).
