# M5-mutdeep-f2, the twenty-first note: a listed line that reads more than the run prepared

Architect, 2026-10-15, on `c183a9ff`. The answer to the builder's stop at K1's line 5, `coverage` (`docs/notes/m5-mutdeep-f2-k1-coverage-stop.md`; `docs/notes/m5-mutdeep-f2-domain-data/K-d-m5-f2-K-full.D4cIHHgG/`). The plan's text is the twenty-first note of 2026-10-15 to the fourth amendment (`plan/M5-tasks.md`); the decision is "M5-mutdeep-f2, step 1, a line that reads more than the run prepared".

## 1. The stop, read

- K1 ran Λ_W's first five word lists under A in `T_A` and passed them. Line 1 is the gate's fixture build with F added (item 15), so `T_A/build/fixtures` held F's 12 fixtures (20 compiler outputs). Line 5 is `coverage`, as listed: no selector, no `--built`.
- `CoverageCommand` checks every active fixture's output under `build/fixtures` (`Coverage.collect`, `FixtureSet.load(repo, List.of(), …)`: the whole set). Each missing output is an error, and `Coverage.check` returns before judging any requirement when there is one (`Coverage.java`:175). Exit 2, "the check could not be made" (its class comment), with 1,626 "no build output" lines.
- `KSteps.java`:114 stops K (d) on exit 2 of a line that judges no result ("undecided command"). The builder stopped and changed nothing. That was right.

## 2. What the plan already said, and why it does not decide this

- Round 13, 5 (d) (`docs/decisions.md`; item 15's families, `plan/M5-tasks.md`:3225; C12, :3400): family N goes; a line that judges no result (`fixtures lint`, `coverage`, `licenses check`, `jdk-closure --check`, `fixtures list`) "is compared by its exit, B's against A's, and need not exit 0 on F's trees (`coverage` reads only F's build)".
- The parenthesis is false on the code: `coverage` has no fixture selector and reads the whole set's build. No later note narrowed the sentence. The exit-2 stop at :114 is the builder's own guard, not a rule; it agrees with E1's reading of a 2 (item 13), which is written for K's own checks.
- Read by its letter, round 13 passes this line: A's exit 2 equals B's exit 2. The probe's (ш2) shows what that letter also passes: a usage error under both installs. And on F's trees the line never reaches its reading: the walk then shows only that the early return keeps nothing, while round 13 put the walk in place of round 11's bytecode scan for the whole line.

## 3. The probe

`probe.sh` and `run.py` in `m5-mutdeep-f2-wideclass/`. Usage line: `env -i PATH=/usr/bin:/bin bash docs/notes/m5-mutdeep-f2-wideclass/probe.sh <new scratch>`; its scratch was `/var/tmp/m5-f2-wideclass`, removed afterwards. Two trees, `T_B` (`git archive c183a9ff`) and `T_A` (`git archive e9e38f2b`, the merge base), each with a copy of the branch's install (the line's code, `CoverageCommand.java`, `frontend/coverage`, `frontend/fixture`, `plan/coverage.toml` and `conformance/`, is equal at both revisions: checked by the probe). Every command through `run.py`: an environment built from nothing, a new store of the scratch's own (never the session's `ACHATES_CACHE`), a private `HOME` and `TMPDIR`, `ACHATES_NO_REBUILD=1`, the gate's `JAVA_OPTS` for Λ_W's lines and none for Λ_R's (E_D gives none). No Gradle. Four cores, load about 1 to 2.6. The final form ran in 362 s; its output is `probe.out`.

| step | what | result |
|---|---|---|
| a | F's build, then `coverage` | exit 2; 1,626 stderr lines, every one "no build output", the first `OwnAmbigIfJoin.java` as in the builder's record |
| b | the rejected form: K1's line 1 made whole (the gate's words, no F), cold, the gate's `JAVA_OPTS` | exit 0, 117.1 s wall, 188.5 s CPU, 1,884 built; code cache max used 44,401 of 49,152 KB (90%) |
| p | Ш1 on `T_B`: `fixtures build --out build/fixtures --no-cache`, no `JAVA_OPTS` (with `-XX:+PrintCodeCache` for the reading), a new store | exit 0, 73.6 s wall, 240.1 s CPU, 1,884 built; code cache max used 115,018 of 245,760 KB (47%); the store holds 0 entries after |
| p | then K1's line 1 (F) into a new store, then `coverage` | line 1: 20 built, 85 entries. `coverage`: exit 0, 5 lines, "765 of 765 met", "coverage M5: ok"; the store's walk unchanged by it |
| c | Ш1 on `T_A` (no `JAVA_OPTS`), line 1 over a copy of p's store (S_AB's form), `coverage` | 70.8 s; 0 entries; line 1 adds none (walks equal); the two trees' `build/fixtures` equal, 3,591 files; (ш0) `coverage` T_B against T_A: PASS |
| d | `fixtures lint` F, N59's `fixtures list` line, `licenses check`, `jdk-closure --check`, both trees | every exit 0; each pair PASS under Ш2 (stdout 3, 0, 105 and 1 lines; stderr empty) |
| e | Λ_R's shared build with F, then `fixtures dump` as listed and with F, each over its own copy of that store, no `JAVA_OPTS` | both exit 0, "dumped", 34 s each. As listed: 1,899 units, 1,864 `.error` files, every one `not-built`. With F: 35 units, none. The two stores' walks equal (963 entries); the dumps' other 249 files equal |
| f | the plants, against `T_A`'s `coverage` of c | (ш1) after F's build alone: STOP (the letter: RED). (ш2) `--no-such-option` under both, exit 2 and 2: STOP (the letter: PASS). (ш3) an `[M1]` operation with no case: exit 1 against 0, RED (the letter: RED). (ш4) an `[M5]` operation with no case: exit 0 both, stdout line 3 moves ("765 of 765" to "765 of 766"), RED (the letter: PASS). (ш5) no build at all: STOP |

Earlier forms of the probe, kept here as readings:

- *The first form* (185 s) ended at step e on its own `diff | head` under `pipefail` (exit 141). Its step b, the rejected form: exit 0, 118.6 s; the store held 7,720 entries after it; a second build over that store, 1.4 s, added none.
- *The second form* (221 s): step b exited **1** at 116.1 s. The JVM printed its code-cache report on stdout (`CodeCache: size=49152Kb used=49151Kb … free=0Kb`, "Compilation: disabled") and threw `java.lang.InternalError` at `FixtureBuild.build(FixtureBuild.java:122)`, caused by `VirtualMachineError: Out of space in CodeCache for adapters`. The failure came in the loop that resolves and reports each job, after `compileAll` had written every output (`FixtureBuild.java`:97; the loop :101 to :124), so the later steps read complete outputs and gave the table's results; the line itself exited 1.
- *The third form* (363 s), the final one but with step e under the gate's `JAVA_OPTS` (a slip: K runs Λ_R's lines in E_D, which gives none): step b exit 0 with 46,392 of 49,152 KB (94%); the preparation 68.2 s, 121,593 of 245,760 KB (49%); the listed dump's JVM filled its code cache ("Compilation: disabled") and still ended 0, "dumped"; every other result as in the table.

So the whole set, cold, in one JVM under the gate's `JAVA_OPTS` (C1 alone, a 48 MiB code cache) failed once in four runs and reached 90 to 100% of the cache in the others. Under the CLI's default JVM, 47 to 49% of 240 MiB.

## 4. The reading

- **The class.** A listed line that reads more than the run prepared for it: K (d) prepares F (the fixture build, the dumps), and a line reads the prepared outputs of a wider set. Its reading of what is missing is either an exit that says it could not read (`coverage`: 2), or a result written for each missing output (`fixtures dump`: a `not-built` error file, exit 0).
- **Its neighbours, not members.** A line that reads sources, which each tree holds whole (`fixtures lint`, N59's `fixtures list`, `licenses check`, `jdk-closure --check`, the goldens beside `fixtures golden`); a line that prepares what it reads itself (the differential's generated programs, `near-miss`'s output); a line that reads what K prepares whole (the tree's cold Lean build: `conformance`, the proof builds; the install: `mutate --self-test`).
- **The two members on today's lines.** `coverage` (Λ_W). `fixtures dump` (Λ_R's shared dump; MC2's four of the same words, run once by C10; K3's mutant dump of `lift-drop-check-index`): it declares the fixture selection, so item 15's rule, "added where the line takes paths and gives none", gives it F, but `KLines.selection` tests a typed list (`diff`; `fixtures build`, `golden`, `lint`) that leaves it out.
- **Why not make K1's line 1 whole.** Item 15 gives line 1 F, and its keys are compared over F. Made whole, it runs the whole set cold under the gate's `JAVA_OPTS` in K1 and K4, which filled the code cache once in four runs: K (d) would be red by the cache, not by f2 (the eighteenth note's class: a pass that requires an outcome the line does not control).
- **Why not keep round 13's letter.** It passes (ш2) and (ш4), and on F's trees `coverage` never reaches its reading.

## 5. Ш1 to Ш4

The decisions are the note's, in `plan/M5-tasks.md`. In short:
- **Ш1.** Each tree in which K runs Λ_W's lines is prepared with its whole fixture set, by its own install, with no store and the CLI's default JVM, after its cold Lean build and before its first line; A's and B's preparations are compared file for file.
- **Ш2.** A line that judges no result is judged by its exit and its masked output, B's against A's.
- **Ш3.** Its exit 2, or any exit but 0 and 1, is a stop before any comparison (the guard at :114, as built).
- **Ш4.** F is added where the subcommand declares the fixture selection, read from the installs' models, never a typed list.

## 6. Outside f2: the gate's own cold build

The probe's step b is the gate's own build line with the gate's `JAVA_OPTS` (`scripts/gate.sh`, `short_jvm`) on an empty store. A `make gate` whose store is new (a new container or host, a fresh store) builds the whole set cold in one JVM, which filled its 48 MiB code cache once in four runs here. Recorded under "Findings" in `STATUS.md`, for the person: not f2's, and nothing in f2 waits for it. M5-T8 measured the same class for `deepTest` (`docs/notes/m5-t8-codecache.md`).
