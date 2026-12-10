# Review set M6-flake5 (round 1)

The reviewer's fixtures for M6-flake5: the mutation self-test's structural check JVMs start with `-XX:-UsePerfData`
(`mutation/RunCatalog.java`, `structuralCheckCommand` and `commandRow`). Untrusted task. The verdict and the reading are in
`docs/reviews/M6-flake5.md`, "Round 1 (resumed)".

**The property** comes from `plan/M5-tasks.md` C8 (one starter, one row of table C per check), the eighteenth note's Ξ1 (a pass needs no
race, at any order), and `docs/decisions.md` S5 (the perf file; the worker's flags stay).
- RunCatalog's one starter launches every check JVM with `-XX:-UsePerfData`. A traced check JVM then opens no file of
  `/tmp/hsperfdata_<user>`: not its own, and not another JVM's. The startup cleanup's open of another JVM's file is the open that can meet
  a file whose name is gone before the tracer's naming read.
- The ordinary row of table C requires the flag before `--class-path`. The native rows keep their words, and no rule of the tracer or
  the judge moves.

**Run:** `tests/fixtures/review/M6-flake5/run.sh [<repo root>]`. It needs java, javac and python3, and no CLI install. It takes about
21 s wall and 33 CPU s (children's user plus sys) on lane S2 at load 11 to 13. There is no wall-clock check: each traced check has the
starter's own 60 s no-progress guard (Ξ3), against about 1 s for a check, so the set needs no `TIMED_REVIEW_SETS` entry. `reads`
declares the thirteen units, and `scripts/gate.sh --prove-reads M6-flake5` passes with only those.

**Files.** None carries the `// achates-fixture` marker: these are drivers, and nothing here is judged by `achates evidence`.

| file | what |
|---|---|
| `run.sh` | Compiles the thirteen units that the self-test's structural checks compile, with the branch's RunCatalog. Then, for each variant, it compiles RunCatalog again (the branch's or a plant) with Perf5, and judges Perf5's lines. |
| `tools/Perf5.java` | Runs in RunCatalog's unnamed package, so it calls the product's own starter and matcher.<br>**W1** checks each check's exact words, ordinary and native.<br>**W2** checks each command's row of table C, for both References modes.<br>**W3** checks that the form without the flag, or with the flag after the class (where it is an argument), is no check row.<br>**T1** runs each of the eleven checks through `RunCatalog.structuralCommand` with E1's missing input, under the real tracer and judge, and requires its own STOP.<br>**T2** requires that the check's record has no row whose path or real path is under `/tmp/hsperfdata_`.<br>**T3** requires the JVM's rows under `java.home`.<br>T2 holds at every order: with the flag the JVM makes no perf file and runs no cleanup, and without it the JVM always makes and opens its own file. The record is read even when the judge is red. |
| `tools/plant5.py` | Plants of RunCatalog. Each anchor must occur exactly once.<br>**no-flag:** the starter drops the flag. It is red at T2 (7 rows each for ClassFiles and StoreWalk, the first the `O_DIRECTORY` open of `/tmp/hsperfdata_agent`) and at W1.<br>**main-matcher:** main's ordinary matcher. It is red at W2 (the branch's words give `SELF_TEST`) and at W3.<br>**optional-flag:** a matcher that skips the flag when present. It is red at W3 alone. |
| `reads` | The thirteen units. |
