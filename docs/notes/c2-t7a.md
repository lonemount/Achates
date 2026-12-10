# C2-T7a — milestone road

Date: 2026-11-17. Branch: `C2-T7a`, from `cbf4ba7c2` (`Merge C2-plan`). Lane S1, cores 12 to 15, 16 GB.

## One runtime order

`frontend/fixture/src/main/java/achates/fixture/Milestone.java` holds the one runtime road: M0 through M8, then M12, M10, M11, M14, M13 and M9. Its parser refuses every other token and its comparisons use road positions. Fixture headers, `STATUS.md`, waiting task ids, CLI `--milestone` values and coverage-table names all pass through that parser; fixture activation, waiting, compiler wiring, result/golden treatment, differential selection and coverage use its comparisons. The internal “all parts” calls use the road's last token instead of `Integer.MAX_VALUE`.

The road is in code already held by keys that hold a milestone: the gate/review keys hold the product tree plus the normalized `STATUS.md` token, and mutation keys hold the checkout. Extraction-store keys do not hold a milestone token; they hold the selected entries/documents and their code identity hashes the fixture module's code location through its existing `DocumentFixture` anchor. There is no second runtime road. `docs/fixture-format.md` section 3.1 states the order for the format.

## Checks

- `./gradlew --no-daemon :frontend:fixture:test :frontend:coverage:test`: exit 0 (`BUILD SUCCESSFUL`); the fixture module has 129 tests. The first local run exposed one reversed assertion in the new test, which was corrected before the passing run.
- `bin/achates fixtures build --out build/fixtures`: exit 0; 2,280 built, 0 deferred, 0 waiting, 0 skipped, 0 errors at M12.
- `bin/achates coverage --milestone M12`: exit 0; 6,922 active judged parts, 802 of 802 requirements met.
- `bin/achates coverage --milestone M10`: exit 0; the same 6,922 active judged parts, 802 of 802 requirements met.
- `bin/achates coverage --milestone M15`: exit 2, `--milestone is a token on PLAN section 14's road`.

Impact grep: `rg -l 'Milestone' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools`. It named 31 directories; `M5-mutdeep-f2` is a probe bundle with no `run.sh`, leaving 30 runnable sets. Their 30 normal modes and the 24 runners that advertise `--deep` were run. Every deep mode passed. Every normal mode passed except the first cold `M12-S7` invocation: its first check could not import `AchatesProof`, which did not yet exist in the fresh worktree; the runner continued and made the prerequisite, its immediate deep invocation passed, and its normal rerun passed with `M12-S7: 0 failure(s)`. The original red is retained under `build/C2-T7a-impact/` and is not a product or road failure.

`make gate` was not run: the task brief reserves it for the later lane-T session.

## Resumed session (2026-11-17)

The previous session ended at the OpenAI usage limit, with its work uncommitted and t0's Gradle step cold (`build/C2-T7a-final-t0.log`: the Gradle step at the 180 s limit, no test failure). This session read the whole diff (26 files, no second road, no integer comparison of a milestone left in `frontend/**`), then ran t0's own Gradle command unchanged in the foreground: `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built`: rc 0, 5 min 29 s, no failing test (`build/C2-T7a-t0-gradle-warm.log`). The commit then goes through the hook's `make t0`.

## Merge and gate session (2026-11-17, lane T)

`main` held nine commits this branch lacked (up to `e96c7de39`, `Merge C2-T2a`); `git merge main` was clean (`f427890d8`). It touched four files this task also changed (`DiffCommand`, `DiffUnits`, `EvidenceCommand`, `ExpectedResults`, all in `frontend/cli`) and `mutation/RunCatalog.java`, `scripts/gate.sh`, `scripts/gen-step.sh`, `scripts/generated-tv-sem.sh`; none of main's edits touched a comparison of a milestone (the one `milestone` line is `DiffUnits.compare`'s new `failedMethods` parameter, beside this task's `Milestone.isAfter`). After it: t0's Gradle command, rc 0; `fixtures build` 2,280 built, 0 errors; `coverage --milestone M12` and `M10` exit 0 (802 of 802, 6,922 active judged parts), `M15` exit 2. The impact rule's `--deep` modes (24 sets) were rerun on the merged tree: 24 of 24 exit 0 (`build/C2-T7a-impact2/summary.txt`, 1,460 s summed). The 30 normal modes ran in the gate's review steps. The gate and its table: `docs/runs/C2.md`, "C2-T7a — milestone tokens ordered by PLAN section 14's road".
