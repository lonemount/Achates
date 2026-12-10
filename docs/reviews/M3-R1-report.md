# M3-R1: every review set declares what it reads

Reviewer, 2026-10-04, branch `M3-R1`. Not the review of a branch: `plan/M3-tasks.md` (M3-R1) asks for a declaration (`reads`,
the form of `docs/testing.md` section 7, M3-T13b) for each of the 31 sets under `tests/fixtures/review/`, the proof of each
alone (`bash scripts/gate.sh --prove-reads <set>`), and, for a set above 48 CPU-seconds alone at a quiet load, cuts behind
`run.sh --deep`. No trusted path changed; no set's checks changed; no `run.sh` or tool changed. **Every set has a declaration,
every proof passes, `make gate` passed in budget with the new keys, and no set is above the line, so nothing moved.**

## The property

A set's key holds exactly what the set reads: a change to a file the set reads, or to the part of `STATUS.md` or the CLI it
depends on, runs it again, and a change to anything else does not. The proof (a copy with only the declared files, the guard
CLI when `cli` is not declared) shows the first half for files; the second half is the reviewer's reading of `run.sh` and the
tools, since the proof cannot show that a declared path is read.

## Method

1. Read every `run.sh`, `check.sh`, `keywords.sh` and the tools' sources for what they open under the root: `$root/...` paths,
   `STATUS.md`, `./gradlew` targets, `lake` in `lean/`, `bin/achates` commands, `java -cp` on the install's `lib/`, and the
   string literals of the Java and Python tools (`"docs/..."`, `"tests/fixtures/..."`, `"build/fixtures/..."`).
2. Wrote a draft per set; parsed all 31 with the gate's own parser (`reads_parse`); proved each alone, one after the other,
   from `build/m3r1/prove.sh` (scratch: `time` around `--prove-reads`, the log per set). Two drafts failed and were fixed
   (below); the rest passed first time.
3. The two things the proof cannot see (`docs/notes/review-reads.md`) were settled by reading: a set that runs product
   classes from the install's `lib/` declares `cli`; no set reads a build output that is not a fixture's, except the jars its
   own Gradle run writes from declared sources (`frontend/<module>/build/libs`) and `lean/.lake` (under `path lean`).

## The declarations

Common blocks: *Gradle* = `build.gradle.kts`, `settings.gradle.kts`, `gradle.properties`, `gradle/`, `gradlew`, `build-logic/`,
`versions.toml`, `scripts/gradle-env.sh` (sourced by `gradlew`), `scripts/jar-complete.sh` (named by `build-logic`); *ASM* =
`gradle/libs.versions.toml` (the pinned ASM version, the jars from a Gradle cache or the install); *reserved* = the emitter's
`lean-reserved.txt`. A module's dependencies are declared with it (`lift` needs `ir` and `fixture`; `structure` those and `lift`;
`emit` needs `ir` and `value`).

| Set | Declares | Why `cli` / `status` |
|---|---|---|
| M0-T3b, M0-T4, M0-T6, M1-T3, M2-T3a | `path lean` | Lake in `lean/`; the spikes and the proof pins are under `lean/` |
| M0-T5 | `path lean`, `docs/notes/partial-fixpoint.md`, `docs/decisions.md` | the JDK oracle program and its pasted output |
| M1-S1 | `tests/fixtures/{java,review}`, `expected/{ir,lean}/javac`, reserved, ASM | Goldens.java walks both directories; javac only |
| M1-S2 | `review/M1-S1`, `review/M1-T1a/tools`, 8 `output` lines, reserved, ASM | |
| M1-T1a | `docs/ir-spec.md`, 8 `output ir javac` lines | Canon reads the spec's examples and patches |
| M1-T1d | `cli`, `review/M1-T1a/tools` | `validate-ir` on its own documents, `extract` on classes compiled under `/tmp` |
| M1-T2 | `status milestone`, Gradle, ASM, `frontend/{lift,ir,fixture}` | `run.sh` reads the milestone line |
| M1-T4b | `path lean`, `tests/values`, `frontend/value/src/main` | Diff.java compiled from the value sources |
| M1-T6 | `cli`, Gradle, `frontend`, `generator`, `mutation`, `lean` | `./gradlew :frontend:cli:installDist`, the install's `lib/` |
| M2-S1 | `cli`, `lean/lean-toolchain`, `tests/fixtures/java`, `expected/{ir,lean}/{javac,ecj}`, M1-S1 and M1-T1a tools, reserved, ASM, 4 `output` lines, 2 `fixture` lines | `extract` on classes under `/tmp`; every ECJ golden needs its fixture (two are review fixtures) |
| M2-T1a | `cli`, `docs/ir-spec.md`, ASM | `validate-ir` on its own documents |
| M2-T1c | Gradle, ASM, `frontend/{lift,ir,fixture}` | |
| M2-T1d | `cli`, `docs/ir-spec.md`, `review/M2-T1a`, Gradle, ASM, `frontend/{lift,ir,fixture}` | `validate-ir` |
| M2-T1e | `cli`, `review/M2-T1a`, `review/M2-T1d`, Gradle, ASM, `frontend/{lift,structure,ir,fixture}` | `validate-ir` |
| M2-T2a | `review/M2-T1a`, `review/M2-T1d`, Gradle, ASM, `frontend/{structure,lift,ir,fixture}` | no CLI |
| M2-T2b | the M2-T1a, M2-T1d, M2-T1e dirs, `review/M2-T2a/tools`, Gradle, ASM, `frontend/{structure,lift,ir,fixture}` | kotlinc through Gradle |
| M2-T3b | `cli`, `status waiting`, M2-T1a and M2-T1d dirs, Gradle, ASM, `frontend/{emit,ir,value}`, `lean` | `fixtures lint` (no golden stands for it; it reads the active set) |
| M2-T6a | `cli`, `status waiting`, `lean/lean-toolchain`, `tests/fixtures/{java,kotlin,review}`, `expected/{ir,lean}`, reserved, and one `fixture` line per fixture (403) | M2Goldens runs the product's lifter from `lib/` (Linked.java); `fixtures ir|lean|build` |
| M3-D2spike | `cli`, `status waiting`, `lean`, `tests/fixtures/review`, `expected/{ir,lean}`, reserved, 4 `output` lines | `extract` on classes under `/tmp`; reads the waiting entries itself |
| M3-R2 | `cli`, `frontend/ir/src/test/resources/ir`, `expected/ir`, the `expected/` of M1-T1a, M2-T1a, M3-T1a | the product's reader and validator from `lib/` |
| M3-S1 | `cli`, `status waiting`, `lean`, `tests/fixtures/review`, `expected/{ir,lean}`, reserved, 4 `output` lines | M2Goldens from `lib/`; may run `fixtures build` |
| M3-T11 | Gradle, ASM, `frontend/{emit,ir,value}`, `lean` | the emit test classes in-process |
| M3-T12 | `status waiting`, Gradle, `scripts/gate.sh`, `frontend`, `generator`, `mutation`, `lean`, `tests/fixtures`, `tests/values`, `docs/ir-spec.md` | the three modules' test tasks run (filtered); structure's deepTest declares `STATUS.md` as an input |
| M3-T13a | `cli`, `scripts`, `lean`, Gradle, `frontend`, `generator`, `mutation` | RuntimeKey from `lib/`; `determinism.sh`, the lock, `gate.sh` sourced |
| M3-T1a | `cli`, `docs/notes/ir-spec-check-m3`, ASM | the kit; the product's validator from `lib/`; `validate-ir` |
| M3-T2 | `lean`, ASM | |
| M3-T3a | `cli`, `docs/notes/ir-spec-check-m3`, `docs/notes/ownership-v1`, ASM | the kit and the prototype; `lib/` jars |

## What the proofs found

- **M0-T5's old key left out what it reads.** The set re-runs the JDK oracle of `docs/notes/partial-fixpoint.md` against the
  output pasted into `docs/decisions.md`; the old key (`review_tree`) leaves out `docs/notes` and `docs/decisions.md`, so an
  edit to either would not have run the set. The declaration holds both.
- **M2-S1** (draft failed): every ECJ golden must belong to a fixture that lists `ecj`, and two of those are review fixtures
  (`M2-T6a/EmitShapes.java`, `M3-D2spike/D2Shapes.java`); and `achates lean` refuses a root without `lean/lean-toolchain`
  (`LeanCommand.java`). Fixed with two `fixture` lines and `path lean/lean-toolchain`.
- **M3-T12** (draft failed): `:frontend:structure:deepTest` declares `STATUS.md` as a task input, and Gradle prints no build
  cache key for a task whose input file is absent, so the probe found no key in the copy. Fixed with `status waiting` (the part
  the active set is read from).
- **The guard refuses a class path under `/tmp`.** A set that compiles a declared fixture itself and runs `achates extract
  --classpath <tmp>` is refused (an existing path outside the copy), so M1-T1d, M2-S1 and M3-D2spike declare `cli` although
  their inputs are declared fixtures. Honest enough: `extract` on an arbitrary class path is not what a golden stands for.
- **Eight sets run product classes from the install's `lib/`** (the blind spot the note names): M1-T6, M2-T6a, M3-S1,
  M3-D2spike (Linked.java: the product's `Lifter`, `Structurer`, `BlockForm`), M3-R2 (`IrReader`, `IrValidator`), M3-T13a
  (`RuntimeKey`), M3-T1a and M3-T3a (the lift, ir and fixture jars). All declare `cli`.

## Every set alone: the proof, and the set in the gate

The proof's CPU is user+system of `--prove-reads <set>` (the copy and the set), from `build/m3r1/results.tsv`; the host's load
was 3 to 20 (other containers). It is **not** the set's cost: the copy carries the checkout's `lean/.lake`, and this worktree
had not built `AchatesProof` before the first proofs, so every set that runs `lake build AchatesExec AchatesProof` rebuilt it in
its copy (about 30 CPU s: M1-T3, M1-T4b, M2-T3a, M2-T3b, M3-S1, M3-D2spike). Run the gate (or `lake build AchatesExec
AchatesProof` in `lean/`) before `--prove-reads`. The gate's columns are the measurement that the 48 line is read against:
the cap's `cpu`, the probe's `factor` and the `judged` CPU, from the `make gate` below (factors 1.00 to 1.04: a quiet reading).

| Set | proof | proof CPU s | gate cpu s | factor | judged | above 48? |
|---|---|---|---|---|---|---|
| M0-T3b | ok | 4.8 | 3.0 | 1.00 | 3.0 | |
| M0-T4 | ok | 8.9 | 8.7 | 1.00 | 8.7 | |
| M0-T5 | ok | 21.9 | 22.1 | 1.00 | 22.1 | |
| M0-T6 | ok | 21.3 | 22.2 | 1.00 | 22.2 | |
| M1-S1 | ok | 31.5 | 32.5 | 1.00 | 32.5 | |
| M1-S2 | ok | 14.3 | 14.3 | 1.00 | 14.3 | |
| M1-T1a | ok | 22.2 | 21.3 | 1.00 | 21.3 | |
| M1-T1d | ok | 25.0 | 19.3 | 1.00 | 19.3 | |
| M1-T2 | ok | 20.2 | 16.5 | 1.00 | 16.5 | |
| M1-T3 | ok | 43.8 (AchatesProof rebuilt) | 12.0 | 1.00 | 12.0 | |
| M1-T4b (timed) | ok | 56.4 (AchatesProof rebuilt) | 25.4 | none | 25.4 | |
| M1-T6 | ok | 38.8 | 35.4 | 1.00 | 35.1 | |
| M2-S1 | round 1 FAIL, round 2 ok | 16.4 | 14.8 | 1.00 | 14.8 | |
| M2-T1a | ok | 29.8 | 31.5 | 1.04 | 30.2 | |
| M2-T1c | ok | 14.5 | 10.3 | 1.00 | 10.3 | |
| M2-T1d | ok | 32.3 | 32.0 | 1.00 | 32.0 | |
| M2-T1e | ok | 27.8 | 30.4 | 1.02 | 29.6 | |
| M2-T2a | ok | 22.1 | 17.6 | 1.00 | 17.6 | |
| M2-T2b | ok | 32.6 | 29.7 | 1.04 | 28.4 | |
| M2-T3a | ok | 46.9 (AchatesProof rebuilt) | 15.7 | 1.00 | 15.7 | |
| M2-T3b | ok | 80.2 (AchatesProof rebuilt) | 42.2 | 1.00 | 42.2 | no (the nearest) |
| M2-T6a | ok | 18.7 | 11.7 | 1.00 | 11.7 | |
| M3-D2spike | ok | 66.1 (AchatesProof rebuilt) | 32.8 | 1.00 | 32.5 | |
| M3-R2 | ok | 27.0 | 27.5 | 1.00 | 27.5 | |
| M3-S1 | ok | 54.4 (AchatesProof rebuilt) | 17.2 | 1.00 | 17.2 | |
| M3-T11 | ok | 16.1 | 11.8 | 1.00 | 11.8 | |
| M3-T12 | round 1 FAIL, round 2 ok | 29.2 | 15.6 | 1.04 | 14.9 | |
| M3-T13a | ok | 31.1 | 19.5 | 1.02 | 19.1 | |
| M3-T1a | ok | 33.7 | 33.1 | 1.00 | 33.1 | |
| M3-T2 (timed) | ok | 10.2 | 9.4 | none | 9.4 | |
| M3-T3a | ok | 23.6 | 23.3 | 1.00 | 23.3 | |

No set is above 48 judged CPU-seconds (the highest is M2-T3b at 42.2, whose gate part M2-R1 already cut to that size), so
no check moved behind `run.sh --deep` and no check was dropped.

## `make gate` (2026-10-04, commit after the declarations, host load 9 to 29)

**ok, 597.1 s of 600**, every step ok, no `OVER CAP`; every review key is new (the declarations), so every set ran. The sets'
rows are the table above; the other steps: install 1.3 s, lint 1.3, build 2.8, list 0.8, keywords 0.0, mutation self-test 3.1,
check-promise 0.0, `lake build AchatesExec AchatesProof conformance` 7.0, gradle build 11.3, golden IR and Lean 25.8,
check-roles 0.1, build of generated code 29.1, conformance quick 10.0, determinism 46.2, diff quick 36.1, coverage 1.9;
probe readings 19, quiet CPU 1.9, factors 1.00 to 1.31 (the first, at 34.6 s, overlapped no set's cap but the Lake build).
`make t0` before it: ok, 58.1 s (the Gradle tests cold at 52 s under load 12). Log: `build/m3r1/gate.log` (scratch).

## For the deep tier and the next reviewer

- **M2-T6a's 403 `fixture` lines** serve the proof's copy only (its `build/fixtures` holds the declared fixtures' class files,
  and M2Goldens judges every golden); the key is right without them (the `path` lines hold every fixture and golden). A new
  fixture with a golden changes the key and is judged in the gate as before; its `--prove-reads M2-T6a` fails with `no build
  output build/fixtures/<compiler>/<stem>` until a line is added. The list is one command, in the file's comment.
- **`status waiting` where the CLI reads the active set** (`fixtures lint|build|ir|lean`: M2-T3b, M2-T6a, M3-S1, M3-D2spike,
  M3-T12 through the structure tests); `status milestone` where only the set's own script reads the line (M1-T2).
- **What got narrower.** The Lean sets (M0-T3b, M0-T4, M0-T6, M1-T3, M2-T3a, M3-T2) no longer re-run on a change to
  `frontend/`, `scripts/` or the fixtures; the golden judges (M1-S1, M1-S2, M1-T1a) no longer re-run on a change to `lean/` or
  `frontend/` that alters no golden; the Gradle sets (M1-T2, M2-T1c, M2-T1d, M2-T1e, M2-T2a, M2-T2b, M3-T11) are keyed on
  the modules they build, not every module. The `cli` sets (12) are keyed on the install (all of `frontend/`, as before) plus
  what they name; the ones that only read the install's ASM jars (M1-S1, M1-S2, M2-T1a, M2-T2a, M2-T2b, M3-T2) are not.
- **A proof needs the checkout's build outputs**: `frontend/*/build` (the Gradle sets' jars are rebuilt from declared
  sources in the copy, but the test results and the install are copied), `lean/.lake` with `AchatesProof` built, and
  `build/fixtures` for the declared fixtures (`bin/achates fixtures build --out build/fixtures`); `make gate` leaves all three.
