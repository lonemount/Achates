# M6-F6 builder step

Date: 2026-10-21. Lane L2 (cores 9,11). Branch base for the entries and patches: `a7e4893f5`; branch head before this step: `b04832f3b`.

## Result

Eight `java-patch` files are exact plants of entries that exist on this tree:

- `kotlin-nullable-fact-dropped-return`
- `kotlin-nullable-fact-dropped-param`
- `kotlin-nullable-fact-dropped-field`
- `kotlin-arity-guard-dropped`
- `kotlin-unsigned-classifier-as-signed`
- `own-kn4-refine-equal-binding`
- `own-kn4-allocation-rule-dropped`
- `own-kn4-null-arg-unflagged-param`

Each patch touches only `frontend/<component>/src/main/java`, adds or removes no source file, and passes `git apply --check`. No catalog entry was edited.

The three ownership patches completed the whole requested route. `bin/achates mutate --check-planting --tier quick --only <the three own ids>` exited 0: each applied, compiled and changed the dump (2, 3 and 2 parts). The quick `mutate --only` line exited 0 with a green unmutated control and 3/3 caught by the entry's `evidence:all` suite:

| Entry | Changed | Catch named by the report |
|---|---:|---|
| `own-kn4-refine-equal-binding` | 2 | `OwnMaybeNullEscape#twoLocals` |
| `own-kn4-allocation-rule-dropped` | 3 | Java and Kotlin `OwnMaybeNullStale#prev` |
| `own-kn4-null-arg-unflagged-param` | 2 | `OwnMaybeNullEscape#passMaybe`, `twoLocals`, `testWrongOne` |

The report is the ignored build output `build/mutation-m6-f6-own.{md,json}`. Snapshot: `6b890b5b88d912873f96047a50b17058c0e1e1475efdcef7aaf759c5c65a4fdb`. The run took about 31 minutes wall; most of the cold first plant was the smoke differential's fixture-model builds. No gate was run, by the continuation brief.

The required foreground command `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` exited 0 before the first commit (about 200 seconds, no output and no M6-flake3 stop).
The standalone `bin/achates mutate --self-test` then exited 0 in 25.3 seconds with `RunCatalog self-test: all checks pass`.

## Findings left for the test writer and prerequisites

1. **`kotlin-fact-wrong-overload` cannot be planted as written.** A change that selects the first metadata candidate by method name still meets KN2 guard 3 in `MetadataFacts.matches`: the entry's stated `[I` candidate does not match the `[J` descriptor position, so the method gets no fact. Making the entry's stated nullable flag appear on `[J` would also disable the independent type guard, planting more than the entry's named name/descriptor defect. No patch was written.
2. **The five exact Kotlin patches cannot yet run through the mutation path on this tree.** Both before and after the required `installDist`, `--check-planting` exited 2 before an entry with `the install ... has 0 jars of the module kotlin`. The distribution has Kotlin compiler/library jars, but no `kotlin-0.1.0.jar`: current `frontend/lift/build.gradle.kts` does not depend on `:frontend:kotlin`. M6-T1c's unmerged branch adds that dependency. The patches are left for review, but have no planting or caught verdict here.
3. **The four lift entries name code not present on this tree.** KD2/KD3's companion/marker implementation is on unmerged M6-T3b (`Markers.java` is absent here); KS1/KS3's lifter activation is M6-T4c and is absent here. Writing diffs against either future implementation would fail the required `git apply --check` against this task's tree. No patch was written for `lift-kd2-marker-ctor-body-unchecked`, `lift-kd3-marker-slot-read-allowed`, `lift-ks1-final-check-dropped` or `lift-ks3-cast-without-must-analysis`.
4. **The two `replace-def` targets are absent**, as the catalog already records: `Jdk.Integer.divideUnsigned` and `Jdk.Long.remainderUnsigned` come with unmerged M6-T2b. They need no `java-patch`, but no focused mutant run can give them a verdict on this tree.

These are dependency/spec findings, not reasons to edit an entry or broaden a patch. Decision `M3-mutkinds`, item 5 requires the entry to remain unchanged and a plant to contain exactly its described defect.

## Commands

```text
git apply --check mutation/patches/<each of the eight ids>.patch
bin/achates mutate --check-planting --tier quick --only <eight ids>
  exit 2: installed CLI has 0 jars of module kotlin
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
  exit 0
bin/achates mutate --check-planting --tier quick --only <eight ids>
  exit 2: same missing Kotlin module jar
bin/achates mutate --check-planting --tier quick --only <three own ids>
  exit 0; all three apply, compile and change output
bin/achates mutate --targets own --tier quick --only <three own ids> --report build/mutation-m6-f6-own.md
  exit 0; control pass; 3 selected, 3 caught, 0 other verdicts
bin/achates mutate --self-test
  exit 0; all checks pass
```

## Round 1 repairs

Date: 2026-10-21. Lane L2 (cores 9,11). The required test-writer settlement is commit `5b685adca`.

- **F1, `kotlin-unsigned-classifier-as-signed`: repaired.** The refreshed patch leaves the complete `UNSIGNED` descriptor table in place for KN2 guard 3 and restricts only KN3's `widen` placement to `kotlin/UByte` and `kotlin/UShort`. It therefore removes the `unsigned` placement for `kotlin/UInt` and `kotlin/ULong` without making either classifier an uncompared type.
- **F2, `kotlin-nullable-fact-dropped-param`: answered by the settlement.** Commit `5b685adca` widened the entry to every parameter position of a guarded member, including a setter's last position. The existing patch already clears exactly those parameter positions while leaving result and field placement unchanged, so no patch edit was needed.
- **F3, `kotlin-fact-wrong-overload`: patched after the settlement corrected the entry.** The new patch keeps method candidates in their recorded order and, for each JVM method, selects the first recorded signature with the same name. Arity and descriptor-type guards then run unchanged. Thus the `h([ILjava/lang/Object;)I` shape can receive position 0 from the first `h` while the compared-position `g([J)I` shape still gets no fact.
- **F4 remains waiting** exactly as commit `5b685adca` records: Kotlin planting needs M6-T1c's installed module jar; KD2/KD3 need M6-T3b; KS1/KS3 need M6-T4c; the two JDK replacement definitions need M6-T2b.

All nine patch files currently supplied by M6-F6 passed `git apply --check` against this tree: the six Kotlin patches and the three KN4 ownership patches. `git diff --check` passed too.

The required foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` exited 0 with no output and no M6-flake3 stop. After that install, the focused commands for F1 to F3 used mutation snapshot `a17fab6dfee7ddcd4375392cde063cac85752e94cd5c5e51348c58baa317cc08`:

```text
bin/achates mutate --check-planting --targets kotlin --tier quick \
  --only kotlin-unsigned-classifier-as-signed,kotlin-nullable-fact-dropped-param,kotlin-fact-wrong-overload \
  --report build/mutation-m6-f6-round1-check.md
  exit 2: the install's shared CLI has 0 jars of module kotlin

bin/achates mutate --targets kotlin --tier quick \
  --only kotlin-unsigned-classifier-as-signed,kotlin-nullable-fact-dropped-param,kotlin-fact-wrong-overload \
  --report build/mutation-m6-f6-round1.md
  exit 2: 0 of 3 entries came from the memo; both unmutated controls passed, then the install's shared CLI had 0 jars of module kotlin
```

The two reports are ignored build outputs. No mutant verdict was claimed, and no gate was run, as the continuation brief requires.

## M6-F6-order item 2: held catalog count

Date: 2026-10-21. Lane L2 (`nproc` 2, cpuset `9,11`). Item 1's uncommitted hold has 253 entries and 112 `java-patch` entries across five components. The `dump` control is therefore 1 shared command + 5 component commands + 112 entry commands = 118. `mutation/RunCatalog.java`'s one count literal changed from 122 to 118; no other source line changed.

The required foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` exited 0 after about 180 seconds. Its `MutateCommandTest` report has 10 tests, 0 skipped, 0 failures and 0 errors; `selfTestUsesTheSameRunnerAsTheGate()` passed in 26.245 seconds with the 118 literal. There was no `MutationNativeTraceTest` stop, so this was not an M6-flake3 occurrence.

`bin/achates mutate --self-test` then exited 0 in 24.6 seconds and ended with `RunCatalog self-test: all checks pass`. No gate ran: decision `M6-F6-order`, item 2 is the count commit before the test writer commits the held catalog in item 3.

## Item 7, lane T: the merge and one refresh (stopped for item 8)

Date: 2026-10-22. Lane T (`nproc` 4, cpuset `0,2,4,6`); nothing else was timed beside these commands. Branch head before the session: `b0df1ad9b`; `main` `9463f3b80`.

- **Preconditions (item 7, first two bullets).** `git log --first-parent main` has `Merge M6-T1c` (`9463f3b80`) and `Merge M6-T2b` (`0b85f44a9`); `Merge M6-T3b` (`de463bcd1`) is on `main` too. `docs/reviews/M6-F6.md` begins `status: approved`. `git merge-tree --write-tree --name-only HEAD main`: exit 0, no file named.
- **Merge.** `git merge --no-commit --no-ff main`: no conflict (2583 files). The item-11 command `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` once in the foreground before the merge commit: exit 0, 170 s, no M6-flake3 stop. Merge commit `089ddc7e9`; its hook `make t0`: total ok, W40.1/60 s, judged 122.3/240 CPU s (f 1.00). Rule 5 (`fc90023ca`, its own commit): `git diff main -- STATUS.md` has 0 removed lines and 40 added, all this branch's; nothing removed. The item-11 command again before that commit: exit 0, 163 s; its hook t0 total ok, W6.5 s.
- **`git apply --check` at the root, the nine patches of this branch.** Eight apply. `own-kn4-null-arg-unflagged-param` does not (`MethodAnalysis.java:577`), as the decision measured: M6-T3b's `c2963f941` renamed `callee.params()` to `callee.ordinaryParams()` on the two source lines that the patch deletes.
- **The refresh.** The hunk offset `577 -> 578` and the two deleted lines, which now read `callee.ordinaryParams().get(k)`; nothing else. The two added lines are byte-identical (`// Planted: every reference parameter is treated as nullable at this boundary.` and `boolean nullable = true;`), so the plant is the entry's bug as before: the callee's `nullable` flag is not read at the boundary for a `Const` or a `Load` argument. `git apply --check` ok; `git diff --check` clean. The counts per file are unchanged (2 added, 2 deleted in `MethodAnalysis.java`).
- **Check 4 of review/M3-T18** (`python3 tests/fixtures/review/M3-T18/tools/patches.py "$PWD" "$PWD/tests/fixtures/review/M3-T18"`, 0.1 s): 112 java-patch entries, 112 patches parsed, **1 failure**: `own-kn4-null-arg-unflagged-param: the changed lines differ from the reviewed ones (5b249aa90570 vs 250dbce6bfde)`. The other 111 pass, including the eight other M6-F6 patches. The changed lines must differ here: the deleted lines are `main`'s source text, and `main` renamed it. Full hashes of the changed lines: pinned `250dbce6bfdee1a529b055d1bd5f3f161de2680134883dd900bf4d2c8f15d968` (`tests/fixtures/review/M6-F6/expected/changed-lines.sha256`), now `5b249aa9057053ab430e7982e0eceb7c8f9a600d763bc53d2380e63a124349bc`.
- **Stopped there, as item 7 says.** The patch is committed, not re-pinned (the pin is the reviewer's file, outside this role's paths). The root Gradle command for R6, R6, the eight entries never planted, the self-test and `make gate` did not run; they come after item 8 ("item 7 again from its R6"). A gate now would be red in review/M3-T18 by this one line, and the reviewer's.
- **For item 8 (the reviewer's limited round):** this patch against its entry (`own-kn4-null-arg-unflagged-param`'s `bug` and `spec` in `mutation/catalog.toml`), re-pinned in `review/M6-F6/expected/changed-lines.sha256` (the line for it) by review/M3-T18's rules; `patches.tsv` counts (2 and 2) are unchanged. The old patch is the branch's earlier `mutation/patches/own-kn4-null-arg-unflagged-param.patch` (`git show b0df1ad9b:mutation/patches/own-kn4-null-arg-unflagged-param.patch`); `git diff b0df1ad9b -- mutation/patches/own-kn4-null-arg-unflagged-param.patch` is the refresh and nothing else.

## Item 7 again, from R6 (lane T, 2026-10-22)

Date: 2026-10-22. Lane T (`nproc` 4, cpuset `0,2,4,6`); the host's other lanes ran beside the container (1-minute load 2.3 to 9.0 before and between the commands; 5.96 before the gate and 2.96 after), nothing else of this session was timed beside a command. Branch head `0309e6807`; `main` `9463f3b80` is an ancestor, so no merge step.

**Preconditions.**
- The reviewer's line (`M6-F6 reviewer, item 8: own-kn4-null-arg-unflagged-param re-pinned`) is committed (`0309e6807`) and `docs/reviews/M6-F6.md` begins `status: approved`.
- `python3 tests/fixtures/review/M3-T18/tools/patches.py "$PWD" "$PWD/tests/fixtures/review/M3-T18"`: 112 java-patch entries, 112 patches parsed, 0 failures (check 4 passes with the re-pin). `git apply --check` of each of the nine patches of this branch at the root: all ok.

**Commands and results.**

```text
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
  exit 0, 2.4 s (up to date from the reviewer's run in this worktree); the install has kotlin-0.1.0.jar
bin/achates mutate --check-planting --one-per-path --tier quick           (R6)
  exit 0, 3 m 24 s wall (user 6 m 50 s); snapshot d5a69825f849949b4c736ebe1290099c5575a184f7691e24ec03e8ed4aa6bcd2
  9 paths planted, 9 "ok"; the path for the kotlin component is kotlin-nullable-fact-dropped-return (changed 1)
bin/achates mutate --check-planting --tier quick --only <six kotlin ids, two rt-jdk ids>
  exit 0, 2 m 02 s wall; same snapshot
bin/achates mutate --self-test
  exit 0, 17.7 s wall; "RunCatalog self-test: all checks pass"
make gate   (one, in the foreground, started 13:18:19Z)
  total ok, exit 0, wall 648.9 s
```

Logs: `docs/runs/M6-F6-r6.log`, `docs/runs/M6-F6-eight-entries.log`; the gate's table `docs/runs/M6-F6-gate-table.txt` and log `docs/runs/M6-F6-gate.log.gz`.

**The eight entries never planted before** (`docs/runs/M6-F6-eight-entries.log`):

| Entry | Line | Detail |
|---|---|---|
| `kotlin-nullable-fact-dropped-return` | ok | applies, compiles, changed 1 |
| `kotlin-nullable-fact-dropped-param` | ok | applies, compiles, changed 13 |
| `kotlin-nullable-fact-dropped-field` | ok | applies, compiles, changed 9 |
| `kotlin-fact-wrong-overload` | **not applicable** | applies, compiles, changed 0 |
| `kotlin-arity-guard-dropped` | **not applicable** | applies, compiles, changed 0 |
| `kotlin-unsigned-classifier-as-signed` | **not applicable** | applies, compiles, changed 0 |
| `rt-jdk-integer-divide-unsigned-signed` | ok | apply/build/suite:smoke, caught |
| `rt-jdk-long-remainder-unsigned-signed` | ok | apply/build/suite:smoke, caught |

Three `not applicable` lines. By item 7 they are not failures: each patch applies and compiles, and the dump that the planting check reads changes in no part (`changed 0`). Item 7 calls that the test writer's gap (decision "M3-mutkinds", item 4): the fixtures of that dump do not exercise what the entry's defect changes. I did not trace which construct is missing; the reviewer's round 2 gives one reason for the wrong-overload entry (note N7: its `caught_by` names "a Kotlin file with such a pair", which names no fixture on this tree). The three are recorded in `STATUS.md`, "Failures under triage", for review/M3-T18's `--deep` step and the test writer. No entry, patch or pin was edited here. The reviewer judged these three plants by review/M6-F6's own reader over the 143 class files' members (`docs/reviews/M6-F6.md`, round 2, parts 1 to 6): each plants exactly its entry's bug and nothing else; this builder record adds only that the dump does not see them.

**The gate** (`docs/runs/M6-F6-gate-table.txt`): `total ok wall=648.9 budget=600 limit=1800.0 C=1936.1 f=1.00 judged=1930.3 Q=4/1 S=2400.0 (wall over the budget)`. 154 step rows: 128 ran ok, 26 memoized ok, none failed, no set over its cap, nothing ended by the limit. The wall passes the 600 s budget by 48.9 s, which is not counted: the rule judges CPU over the probe's factor (1,930.3 of 2,400 CPU s share), and the step `gradle build` alone took 339.4 s wall. Probe factors 1.00 to 1.20 (23 readings, quiet CPU 0.8). Review rows of this task: `review fixtures: M6-F6` ok (15.4 s, CPU 20.6), `review fixtures: M3-T18` ok (0.1 s); `mutation runner self-test` ok (34.7 s, CPU 48.8). No MutationNativeTraceTest stop in this session (the root command, the self-test and the gate).
