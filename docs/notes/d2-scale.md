# D2 at scale on the sealed runtime: the emitter's random tests in both forms

M3-T11 (builder-trusted, 2026-10-03, branch `M3-T11`; decision "D2 sealed"). The default is `partial_fixpoint` and nothing about it changed: no golden, no `achates lean` option, no emitter code. What changed is the tests of `frontend/emit` that build documents at scale. M2-T3b had put them on fuel because `partial_fixpoint` did not build their documents; with the runtime's operations sealed (`docs/notes/d2-spike.md`) it does, so they now build the form that ships. This is the first `partial_fixpoint` build at the deep tier's size: the spike built nothing over 52 methods.

## What the tests do now

| test | tier | before | now |
|---|---|---|---|
| `RandomFlowRunTest.randomProgramsWithControlFlowRunAsTheIrSays` (seed `0xF10`, 6 documents of 9 methods merged: 52 distinct methods; cap 150) | gate | fuel | `partial_fixpoint`; same document, same rows |
| `RandomFlowRunTest.manyRandomProgramsWithControlFlow` (seed `0xF11`, 60 documents of 9, cap 300) | deep | fuel | `partial_fixpoint` |
| `RandomFlowRunTest.manyRandomProgramsWithControlFlowInFuel` (the same document) | deep | (did not exist) | fuel, the named fallback: a test at scale stays on it |
| `ScaleFlowTest.documentsOfRandomStructuredMethodsAtScale` (36 documents, both forms) | deep | the 5 full-range `partial_fixpoint` rows that M2 saw fail were exempt | every one of the 72 rows must build |

- The assertions on rows are the same (`rows > 200`, every line compared with the interpreter of section 4); the count of `ScaleFlowTest` rows is still 24·2 + 12·2. The only assertion that changed is the exemption, and it was removed.
- A `ScaleFlowTest` row that does not build writes its package to `frontend/emit/build/reports/scale-flow-failed/<group>-<doc>-<mode>/` (no lakefile: add one as `LeanScratch` does, or use the driver of `docs/notes/d2-spike/`), and the failure message names decision "D2 sealed", item 5.
- `ControlFlowTest` and `ControlFlowRunTest` keep both forms (not touched). Fuel is still an option of the emitter and not of `achates lean`.
- `RandomFlowRunTest` now prints and appends to `build/reports/random-flow-run.tsv` the wall seconds, the CPU seconds and the load of each build. The CPU is that of the child processes (`lake`, `lean`, the C compiler): the difference of `cutime + cstime` in `/proc/self/stat` before and after the build (the tests of one JVM run one after the other). Where `/proc` is missing the CPU is -1.

## Numbers

Run on 2026-10-03, 4 cores, shared with other sessions: the load average at the end of each build is in the table (the 1-minute figure is the one to read; the 15-minute figure is the host's recent past). `./gradlew :frontend:emit:deepTest --rerun-tasks`: BUILD SUCCESSFUL in 15 min 57 s, every test green.

### The deep test's package (`RandomFlowRunTest`, seed `0xF11`)

60 documents of nine methods are merged by method id, as the gate's test merges its six; a duplicate id is kept once, so the package has **409 methods** (the "540" of M2's notes is 60 × 9 before the merge).

| form | methods | `lake build` wall | `lake build` CPU | load (1, 5, 15 min) | test total (build, run, compare) |
|---|---|---|---|---|---|
| `partial_fixpoint` | 409 | 189.3 s | 203.8 s | 2.43 5.74 9.64 | 198.4 s |
| fuel | 409 | 149.5 s | 172.2 s | 3.77 8.60 11.28 | 155.0 s |

- `partial_fixpoint` takes 1.27 times the wall time and 1.18 times the CPU time of fuel. No build ran out of memory, hit the kernel's deep recursion, or came near the 600 s of `LeanScratch.build`. Every line the program printed agrees with the interpreter.
- Against the gate's 52-method package (this run, `0xF10`, `partial_fixpoint`: 23.2 s wall, 24.7 s CPU, load 12.50 10.73 12.42; the spike measured 28.0 s and 25.1 s): 7.9 times the methods, 8.2 times the CPU. The cost grows with the size of the text, as the spike found for `javac/review/M2-T3b/Calls`, and shows no kernel cost.
- The gate's test (52 methods, `partial_fixpoint`) passed in `./gradlew :frontend:emit:test` in 23.8 s of its own (the whole task: 1 min 42 s at a load of 10 to 14, cold daemon).

### `ScaleFlowTest` (36 documents of nine methods, 72 builds)

| constants | form | built | longest | all together |
|---|---|---|---|---|
| small, not negative (at most 1000) | `partial_fixpoint` | 24 of 24 | 9.1 s | 141.6 s |
| small | fuel | 24 of 24 | 9.2 s | 138.1 s |
| the whole range | `partial_fixpoint` | **12 of 12** | 10.0 s | 77.4 s |
| the whole range | fuel | 12 of 12 | 8.7 s | 73.5 s |

M2's figures for the whole range were 7 of 12 in `partial_fixpoint` (longest 36.9 s, 151.5 s together) and 12 of 12 in fuel (68.6 s together); the spike's, on the sealed runtime, 12 of 12 in 15.3 s and 82.3 CPU s. This run agrees with the spike. The counting loop of three million iterations: 406 ns an iteration with `partial_fixpoint`, 417 ns with fuel (410 and 388 in M2; D2 measured about 370), process start included.

The whole of `ScaleFlowTest`: 439.7 s of the run; `RandomFlowRunTest`'s two deep tests: 353.4 s.

## What this does and does not show

- It shows that the 72 random documents of `ScaleFlowTest` and the 409-method package of the deep test build in `partial_fixpoint` on the sealed runtime, and that the 409-method package's models agree with the interpreter on the rows tried. That removes "nothing over 52 methods has been built" from the spike's "What this does not show".
- The event of decision "D2 sealed", item 5 (a document that builds with fuel and not with `partial_fixpoint`) **did not occur**: nothing is a finding.
- It does not show a package of thousands of methods, M8's proofs about emitted models, or a program with the shapes M3 adds (arrays, narrow types). C1's generator run is the next test at scale.
- The timings are of a shared host. Differences below about 10 % are noise; the ratio of 1.2 to 1.3 between the forms is larger than that in the deep package and is not seen in the small ones (`ScaleFlowTest`: 141.6 s against 138.1 s).
