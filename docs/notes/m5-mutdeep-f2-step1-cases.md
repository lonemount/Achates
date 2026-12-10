# M5-mutdeep-f2 step 1: the architect's reading of items 4 to 19 against the code (2026-10-13)

What the architect read and ran for the second dated amendment of the consolidated section
(`plan/M5-tasks.md`, "Amended 2026-10-13 (second)"; decision "M5-mutdeep-f2, step 1, evidence's units and
the cases the approved sentences did not name"). Branch head `ae3a3ec0`, merge base `e9e38f2b`. Every probe
ran in seconds, in the foreground, in a private scratch beneath the worktree's `build/` (removed after),
on NEW, CPUs 0,2,4,6. Nothing here is a K (d) run, an acceptance line or a measurement of a tier.

## Probes

1. `ACHATES_NO_REBUILD=1 bin/achates conformance --check-cases`: `124 case file(s), 124 valid, 0 error(s)`,
   and no `no case file yet` line, so every operation has a case file and `no case` cannot occur today.
2. `ACHATES_NO_REBUILD=1 bin/achates mutate --list-commands` with each acceptance line's arguments
   (exit 0 each, nothing on stderr):

   | line | arguments | rows | `control` and `shared` rows (the pass's lines) |
   |---|---|---|---|
   | first | `--targets runtime --tier quick --only rt-ishl-mask6,rt-ishl-nomask,rt-ishl-mask4` | 9 | `conformance --ops all --profile quick` |
   | second | `--targets structure,own --tier quick --only ir-break-outer,own-off-alias-store-params-borrowed` | 17 | fixture build; `diff` quick; `diff` smoke; `evidence --all --profile quick`; shared dump |
   | third | `--targets lift --tier quick --jobs 2 --only lift-icmp-operands-swapped,lift-iushr-as-ishr` | 18 | the second line's five |
   | fourth | the same at `--jobs 1` | 18 | the same five; only the mutant rows differ (`--jobs 1`) |
   | deep | `--targets runtime,structure,lift --tier deep --only rt-ishl-mask6,ir-swap-arms,lift-icmp-operands-swapped` | 18 | fixture build; `conformance` deep; `diff` deep; `evidence --all --profile deep`; shared dump |

   The other roles printed: `mc2-control` and `mc2` (each `conformance ... --ops all --profile smoke` or
   `diff`/`evidence` at smoke), `mc2-dump` (one per patched component), `mutant`. No `proofs` row in any of
   the five. The first and the deep line hold `mc2-control` and `mc2` smoke conformance rows.
3. Step 2's tree against the merge base: `git diff --stat 1323f209 e9e38f2b -- lean conformance tests
   frontend versions.toml build.gradle* settings.gradle* gradle` and `-- scripts Makefile`: both empty.
   `1323f209..main` on the first set: one file, a shell script under `tests/fixtures/regression/` (the
   fixture set reads only `java`, `kt` and `asm`: `FixtureSet.EXTENSIONS`).
4. The gate's step lines, `13eb0920` (after round 18) against this head: every line that calls `step`,
   `q_add`, `bg_begin`, `bg_begin_always`, `bg_begin_after`, `memo_step` or `skip`, sorted and compared.
   Two differ: the gate's Gradle build (`bg_begin "gradle build" "${gradle_build[@]}"`, the array now
   `flock -o . env ACHATES_GRADLE_LOCKED=1 bash -c './gradlew -q build && bash scripts/gate.sh
   --check-gradle-reads'`, earlier `bash -c './gradlew -q "$0"' build`) and a new queued step
   `q_add "keys: the proof's reading of the reports" "build of generated code" bash scripts/gate.sh
   --check-keys-reading` (`keys_reading`). Both came with `main`'s merge at `3469ea68`.
5. P37's rule (`docs/notes/m5-mutdeep-f2-r14/probes14.sh`, the functions whose body names `memo_dir`,
   `memo_path`, `memo_entry` or `cost_file`) over today's sourced gate, `env -i` with the JDK on `PATH`:
   `bg_begin cost_file cost_record install_cli memo_entry memo_path memo_step reads_loaded_state self_test
   step_cost`, the same ten.
6. Fixture headers (`git ls-files` of `tests/fixtures/**.{java,kt,asm}`): 862 parts say `evidence: none`;
   13 of F's 24 fixtures (`docs/notes/m5-mutdeep-f2-r11/selection.txt`) hold such a part; four parts name two
   kinds (`static-write, monitor` three times, `static-read, static-write` once), none of them in F.
7. K (b)'s list against the branch: `git diff --name-only e9e38f2b...HEAD`: 207 paths, none outside
   `mutation/`, `frontend/cli/src/`, `docs/`, `plan/`, `tests/fixtures/review/`, `STATUS.md`.

## Read in the code

- `EvidenceJudge.judge`: one monitor run per part (all the part's entries its targets); `witness` one run
  for `static-write`, two for `shared-vs-copied` (`SHARED`, `COPIED`); `check("none")` returns a pass with
  nothing run; `static-read` reads the class files. `run`'s key: kind, tool, JDK, class path, witness,
  options, targets; no profile. `JvmRunner.classpathHash` hashes each entry's relative names and bytes.
- `EvidenceCommand`: `Diff.run` over every ACCEPT method of `DiffUnits.fixtures` when there is one (none
  for an all-REJECT selection); the closing units are judged methods plus item 3's harness units; no
  closing line when a method is deferred (no check makes `pending` today).
- `ConformanceCommand`: a `no case` result is not counted in the closing line's units; `--affected` with
  no repository: `achates conformance: --affected: <git's error>`, exit 2. `main`'s at the merge base has
  `--root`, `--cases`, `--ops`, `--profile`, `--mutation-rows`.
- `Harness.runOperation`: `OpResult.noCase(name)` before any key or store read.
- `DiffCommand`: closing units are the results; `Report.print` prints one row per method up to
  `METHOD_LINES` (400), else one row per unit; the gate's `keys_rows` refuses the per-unit header.
- `keys_rows` (gate, since `main`'s merge): prints the name, every column but the name and the two wall
  times, and kept or run; refuses a line it does not know.
- RunCatalog: E_D holds exactly `PATH`, `JAVA_HOME`, the toolchain home, `HOME`, `XDG_CACHE_HOME`,
  `XDG_CONFIG_HOME`, `TMPDIR`, `GIT_CEILING_DIRECTORIES`, `ACHATES_CACHE`, `ACHATES_NO_REBUILD`, `LANG`,
  `LC_ALL`; its self-test checks that E_D refuses `ACHATES_CACHE_BELOW`. The listing's roles come from
  `listedCommands`; `mc2-control` is MC1's smoke command, `mc2` a stand-in's, `mc2-dump` a component's
  unpatched rebuild's dump.
