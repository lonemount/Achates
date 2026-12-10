# M3-T4b: the activation commit, attempt 3 (2026-10-05): done, the gate green

Session: builder-trusted on `M3-T4b`, the instruction after the reviewer's `8bf2aaf` (finding 5: `review/M3-T4a` and `review/M3-T3a` under the cap; their JVMs run one at a time with `-XX:ActiveProcessorCount=1`, every check kept). Steps 1 to 7 of `plan/M3-tasks.md`, M3-T4b, "Amended at M3-T4b-done" (decision "M3-T4b-done"). Attempts 1 and 2 are `m3-t4b-activation.md` and `m3-t4b-activation-2.md`. Logs are in `build/act3/` and `build/gate-logs/` (git-ignored).

**Result: nothing red, nothing allowed-red, no stop. The activation is committed as `b4ce432` and round 2 is requested (`docs/reviews/M3-T4b.md`, "Round 2 request").**

## What was done, as the plan says

1. `main` is at `43aed74`, the merge base (`git merge-base HEAD main`); `git merge-tree --write-tree HEAD main` clean with nothing new. Nothing to merge.
2. `STATUS.md`: `docs/notes/m3-t4b-activation/activate_status.py` (asserts 154 waiting lines and 7 comments, removes them, keeps the heading and the form comment); the two Done lines (the text of `m3-t4b-activation-2.md` section 8, with the sentence on the attempts amended: step 4 for the four findings, step 5 for the two sets' CPU). `fixtures lint`: 669 valid, 0 waiting parts.
3. `fixtures build --out build/fixtures` (992 built, all from the memo), `fixtures golden --update` (992 documents, 992 manifests, 4,960 modules, **3,220 changed**, 11 s), `evidence --all --update` (**exit 0**, 7,665 judged, 7,665 pass, 0 pending, 0 fail, 6,864 differential results read, 25 s).
4. `git status --porcelain -uall -- tests/fixtures/expected/`: **3,680 lines, all `??`**: 460 IR, 460 manifest, 2,300 Lean, 460 evidence; 460 pairs (javac 164, ecj 163, kotlinc 123, assembler 10), each with exactly 1, 1, 5, 1 (checked per key). `fixtures golden` ok (992 equal in each kind), `evidence --all` exit 0 (992 equal), `fixtures lint` 0 waiting parts. The same numbers as attempt 2: the tree is deterministic.
5. `make gate` once, in the foreground (log `build/gate-logs/m3-t4b-activation-attempt3-gate.txt`; 02:09:40 to 02:17:53): **`total ok 493.4` of 600**, no step over budget, none `OVER CAP`, nothing cancelled. The table is in `docs/reviews/M3-T4b.md`, "Round 2 request".
6. Commit `b4ce432`; the hook's `make t0` ok in 30.4 s (load 5.9 at the start).
7. Round 2 requested.

## The two sets that stopped attempt 2, now

| set | gate, attempt 2 (CPU s) | gate, attempt 3 (CPU s) | cap |
|---|---|---|---|
| `review/M3-T4a` | 93.1 | **36.6** (111.7 s of wall) | 60 |
| `review/M3-T3a` | not a completed row (alone 74.0) | **22.9** (57.1 s of wall) | 60 |
| `review/M3-T1c` | 51.9 alone | 24.7 | 60 |
| `review/M2-S1` | 49.6 alone | 16.6 | 60 |
| `review/M3-S1` | 35.9 alone | 19.1 | 60 |

The reviewer's change (one JVM at a time, `-XX:ActiveProcessorCount=1`) is what moved them; the other sets read lower here too, but I did not change them and they ran at probe factor 3.2 to 3.97 for the first 250 s and 1.00 after, so the readings are not a comparison of equal conditions. Finding 5's remaining part (the container's CPU accounting, the probe that does not see it) stays with the architect and the operator in `STATUS.md`, "Findings".

## Not done, and why

- **No deep tier:** `git diff --name-only 11eb412 HEAD` lists no file under `frontend/{ir,lift,structure,own,emit,kotlin}` or `lean/`; the deep steps of the fix ran at `11eb412` (attempt 2, section 2). The activation commit changes no trusted component (plan, "No `AFFECTED=1 make deep`").
- **No set was run alone:** the gate did not fail over budget.
- **The generator step** of `make deep` stays the person's (once, unattended, after M3-T8).

## For the reviewer of round 2

The checks of the plan's list are in the request. One thing to look at that the gate does not judge: 11 methods that the 460 new manifests list and the new evidence results do not (3,598 against 3,587). They have no header (helpers of a fixture), so `evidence --all` has nothing to judge; if the reviewer reads one as a method that should have a result, that is a finding for the test writer's header, not for the tool.
