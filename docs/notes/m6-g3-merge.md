# M6-G3: the merge of `main` (architect, 2026-10-20)

Lane L1 (cores 8,10; nproc 2). Why: triage's stop `4ccdd431`. `git merge-tree --write-tree --name-only HEAD main` named one conflicted file, `plan/M6-tasks.md`, which is the architect's path. The mutate line of `docs/notes/m6-g3.md`, section 7, step 5, waits on this merge. Nothing was built.

## 1. The merge

- Branch head before: `4ccdd431`. `main`: `fbc3c8e6` (Merge M6-G5). Merge base: `53511791` (Merge M6-flake-f1).
- `git merge main`: one conflict, in `plan/M6-tasks.md`, one hunk. Git merged every other path itself, with no conflict: `STATUS.md`, `docs/decisions.md` and `tests/fixtures/CATALOG.md` by union (`.gitattributes`), and `docs/fixture-format.md`, `docs/ir-spec.md`, `docs/testing.md`, `frontend/fixture`'s `Assembler.java`, `frontend/lift`'s `ClassFiles.java` and `ClassFilesTest.java`, and `mutation/catalog.toml` by the ordinary three-way merge. No conflict outside the architect's paths.
- The merge commit is `9b191b19`. Rule 5 is `d1456b3a`, a commit of its own (section 3).
- After the merge, `git merge-tree --write-tree --name-only HEAD main` printed only the tree id, exit 0: no conflicted file.

## 2. The one resolved hunk: `plan/M6-tasks.md`, "Commands"

**Where.** The base has nothing between these two lines:
- `# M6-F7: a test-writer session on S1, then its triage step. M6-G3, M6-G4, M6-S1-f3 and M6-S1-f5: an architect session each on L (the form or design), then a reviewer's step 0.` (base line 2306);
- the next line, `ACHATES_DOCKER_ARGS="$S1" ops/agent triage M6-F1 continue …`.

Both sides inserted lines at that one point, so the base side of the hunk is empty:
- **This branch** (`53511791..4ccdd431`) added 7 lines: M6-G3's step 0. They are a comment, round 1's reviewer line, the comment on round 1's rejection, round 2's line, the comment on round 2's rejection, round 3's line, and the comment `# then, after an approved step 0, on branch M6-G3, …` that lists M6-G3's later steps.
- **`main`** (`53511791..fbc3c8e6`) added 4 lines: M6-S1-f3's step 0. They are a comment, round 1's reviewer line, a comment, and round 2's reviewer line.

**Resolution.** Both sides are kept, byte for byte, and nothing is reworded. This branch's 7 lines come first, then `main`'s 4. In the merged file they are lines 2372 to 2378 and 2379 to 2382.
- *Why this order:* the comment line above them, which both sides have unchanged, names the tasks in the order "M6-G3, M6-G4, M6-S1-f3 and M6-S1-f5". Each block also stays whole: M6-G3's last comment describes M6-G3's own later steps and stays with its block.
- The texts make no other choice here. Neither block reads or changes the other's lines.
- The result is byte-equal to `git merge-file --union -p` of the three versions.

**Checks on the whole file:**
- `git diff main -- plan/M6-tasks.md` gives the same sorted set of `+`/`-` lines as this branch's own change, `git diff 53511791 4ccdd431 -- plan/M6-tasks.md`. So the file is `main`'s lines plus this branch's, with nothing lost or doubled.
- `main`'s other three hunks in the file merged without a conflict and touch none of this branch's lines:
  - M6-S1-f3's "The form, written" and "The form, round 2";
  - M5-T2-f1's row in the carried table;
  - M5-T2-f1's two command lines.
- `plan/M5-tasks.md` and `plan/M6.md` are `main`'s.

## 3. The union files and rule 5

Checked by line sets: for each union file, `git diff main HEAD -- F` against this branch's own change, `git diff 53511791 4ccdd431 -- F`.
- **`STATUS.md`** (rule 5): the line sets are equal. No line that `main` removed came back, and nothing is removed. This branch's two parts sit where the branch had them: its M6-G3 row in "M6 task list" in place of `main`'s, and its M6-G3 lines at the top of "Tasks in progress". The header is `main`'s.
- **`docs/decisions.md`:** one line short. The union join lost the blank line between this branch's last entry, the "**Runs:**" paragraph of decision "M6-G3-r2", and `main`'s next heading, "## M5-T2-f1, J2's gap (CF6)". `d1456b3a` restores it, and the line sets are then equal. This is the same garble that M6-P1's merge had (`941979cd`).
- **`tests/fixtures/CATALOG.md`** (the test writer's file): the line sets are equal and this branch's hunks are contiguous. Nothing to do.
- The ordinary three-way files above also give equal line sets.

## 4. Runs

- **The hook's `make t0` on the merge commit's first try: ended at its wall-clock limit, and the commit was not written.** `git commit` that ends a conflicted merge runs the pre-commit hook. The first try came before the root Gradle command.
  - Its Gradle step ran cold after the merge, 174.0 s of its 174 s limit, and the tier ended at wall 180.7 of 180 s.
  - Nothing else failed: no test failed, and its only other step was ok.
  - The host was busy: `/proc/loadavg` was 26.95 26.11 18.57 just before, and its total line printed host-load 6.55.
  - By CLAUDE.md that is no failure outside the task. The merge state stayed whole (MERGE_HEAD `fbc3c8e6`, the resolution staged).
- **The root Gradle command** (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, decision "M4-S3", item 11): run once in the foreground, then. Exit 0, wall 260.3 s, no output.
  - No MutationNativeTraceTest stop, so no occurrence of M6-flake3.
  - `/proc/loadavg` was 18.93 8.45 11.31 before it and 10.98 9.34 10.96 after.
- **The hook's `make t0` on the merge commit, run again** at a 1-minute load of 11.06 (20 host CPUs): total ok.
  - W81.5 s; C 131.2, f 1.48, judged 88.4 CPU s; Q 2/1.
  - Over its 60 s budget only. The Gradle step took 0.9 s.
- **The hook's `make t0` on `d1456b3a`:** total ok, W9.9 s, its Gradle step memoized.
