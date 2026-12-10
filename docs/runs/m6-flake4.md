# M6-flake4: the cold-directory failure of review/M6-T4e (triage, 2026-10-24, lane S2)

Subject: M6-S2's lane-T gate row `review fixtures: M6-T4e` (8 javac rows of `Boundary4eJ.java`, "`lake build` failed in build/fixtures-lean/javac/review/M6-T4e/Boundary4eJ", `docs/notes/m6-s2-gate.md`). Base: `main` at `8eaa9ffc0` merged into the branch; nothing timed; no product code, fixture or limit touched.

## Reproduction attempts (10 runs, none failed)

Runs 1-9: `build/flake4/trial.sh N` (not committed): `rm -rf build/fixtures-lean`, then `run.sh .` of review/M6-T4e, review/M1-S1 and review/M2-T1a together in the background (the three writers of build/fixtures-lean that the gate's failed run had; `ACHATES_NO_REBUILD=1`), `wait`. 4 cores, load 3.5 to 7 at the end of each.

| run | wall s | exits (T4e, M1-S1, M2-T1a) | "lake build failed" rows |
|---|---|---|---|
| 1 | 43 | 0 0 0 | 0 |
| 2 | 38 | 0 0 0 | 0 |
| 3 | 38 | 0 0 0 | 0 |
| 4 | 39 | 0 0 0 | 0 |
| 5 | 38 | 0 0 0 | 0 |
| 6 | 39 | 0 0 0 | 0 |
| 7 | 39 | 0 0 0 | 0 |
| 8 | 38 | 0 0 0 | 0 |
| 9 | 39 | 0 0 0 | 0 |

Run 10: `make gate` on this tree, `build/fixtures-lean` NOT cold (a permission denial stopped my `rm -rf` in that command, so I did not remove it): exit 0, 433 s wall, judged 542 of 600 budget, f=1.70 (load from my own parallel Gradle), M6-T4e row `ok (memoized)`, 0 "lake build failed" rows.

## What the logs show (`docs/notes/m6-s2/gate.log.gz`, read, not rerun)

- The row text ends at the colon because the set prints only `^review/` lines: the detail of `LeanBuild.failureMessage` (up to 3,000 characters of the lake log, `LeanBuild.java:69`) follows on lines the set drops. So "the detail is empty" is not shown: the failure may be a `ProcessBuilder` that could not start (`LeanBuild.operation`, line 122: exit -1) or a `lake` that ran and exited non-zero ("L2").
- Where the directory is written: `DiffUnits.fixtures` (`DiffUnits.java:182-186`): per pack, in `Once`, `LeanPackage.write(pkg, ...)` (always writes `lakefile.toml`, so `Files.createDirectories` at `LeanPackage.java:100` makes the directory) and then `LeanBuild.prepare` (`LeanBuild.java:98`). So the directory exists before `lake` runs at all; a failure "in" a directory that is absent afterwards means it was removed after, or the message is from a pack whose write was not that one. I found no code or script that removes a directory under build/fixtures-lean while a set runs (`scripts/gate.sh:1640` and `scripts/measure-changes.sh:42` remove it only in a scratch copy).
- The name `Boundary4eJ` (not `_pack-Boundary4eJ`) is the single-member plan of `evidence Boundary4eJ.java` alone (`PackagePlan.single`); the ecj twin of the same call wrote its directory in the same second.

## Classification

PLAN §9.6 has no row for it. **Not reproduced in 10 runs; untrusted tooling (frontend/cli, the fixtures build's package writer/builder), cause not shown, flaky.** Owner: **builder** (`frontend/cli`: `DiffUnits.fixtures`, `LeanPackage.write`, `LeanBuild.operation`) if it recurs. What would settle it, as a request and not a fix: the gate's log of a red M6-T4e row with the detail lines (run the set with its `grep "^review/M6-T4e/"` widened, or keep its scratch on failure), and `ls -la --time=birth build/fixtures-lean/javac/review/M6-T4e` at that moment. No pin: there is no shrunk case.
