# Review set M6-S1-f4: the install's one writer in the gate

`run.sh [--deep] [<repo root>]`, exit 0 when every check passes. The review is `docs/reviews/M6-S1-f4.md`; the texts are
`plan/M6-tasks.md` ("M6-S1-f4"), decision "M5-mutdeep-f2, step 1, the install's marker" (items 5 and 6, G1), `docs/testing.md`
section 7 and PLAN §10.3.

**The property.** While the gate's other steps run, the install step is the one writer of the install. The marker lies outside
the install. The exclusion that keeps Gradle's `installDist` out of the gate applies to builds of the prepared checkout only
(`docs/testing.md` section 7, as the branch amends it; since `b8a42a2cc`: "subsequent wrapper calls that build that checkout
(selected by their working directory or `-p`/`--project-dir`) configure afresh and exclude the same task ... A build of another
project through that wrapper is unchanged"). A build of another project, even through the checkout's wrapper, runs as it did on
`main`. So does every step of a tier that runs the gate first and something else after it: the whole deep tier, whose step "deep
verdict: planted worker failures" (`scripts/prove-deep-verdict.sh`) "also runs in the whole deep tier" (section 7).
Since round 4, the exclusion is an init script that the prepared checkout's `./gradlew` passes to Gradle, so the memo key of every
step that runs that wrapper holds the script: a memo reuses a pass only when the step would read the same files again
(`docs/testing.md` section 7: a review set "is remembered under a hash of the files it can read", a set with a declaration "is
keyed on exactly what it names"; `scripts/gate.sh`: the Gradle steps' key leaves out "what is known not to be read").

| Check | What it runs | Branch `4da8a2842` (round 1) | Branch `8b0757689` (round 2) | Branch `fe113781f` (round 3) | Branch `893be66b4` (round 4) | Branch `3744131fc` (round 5) |
|---|---|---|---|---|---|---|
| 1 (F1) | `tools/route.sh`: the root's `tier_deep` (whole), with its real `tier_gate`, `install_step`, `fixture_steps` and `review_deep`; all work is stubbed but the step under test. That step runs the root's prover up to its first passing control (`--deep`: the whole prover) in the environment the route gives it. | **FAIL**: `Cannot locate excluded tasks that match ':frontend:cli:installDist' as project 'cli' not found in project ':frontend'` | ok | ok (cut and `--deep`) | ok (cut and `--deep`) | ok (cut and `--deep`) |
| 2 | control: the same cut prover with `ACHATES_INSTALL_READY_ROOT` unset | ok | ok | ok | ok | ok |
| 3a | guard, in the environment the gate's Gradle build starts with: review/M1-T6's explicit `:frontend:emit:jar :frontend:cli:installDist` from the root, dry run, plans no `installDist` | ok | ok | ok | ok | ok |
| 3b | guard: `<root>/gradlew -p <root> --dry-run :frontend:cli:test` from another directory plans no `installDist` | ok | ok | ok | ok | ok |
| 3c | control: without the variable, `:frontend:cli:test` plans `:frontend:cli:installDist` | ok | ok | ok | ok | ok |
| 3d | guard: `<root>/gradlew -p=<root> --dry-run :frontend:cli:test` from another directory plans no `installDist` | — | ok | ok | ok | ok |
| 4a (F2) | in the same environment, from the root, `./gradlew -p<stand-in> --dry-run a` (Gradle's attached `-p`; a stand-in with its own settings, outside the checkout) builds the stand-in | — | **FAIL**: `Cannot locate excluded tasks that match ':frontend:cli:installDist' as project 'frontend' not found in root project 'standin'` | ok | ok | ok |
| 4b (F2) | from the stand-in's directory, `<root>/gradlew -p<root> --dry-run :frontend:cli:test` plans no `installDist` | — | **FAIL**: `:frontend:cli:installDist` planned | ok | ok | ok |
| 4c | control: from the root, the spaced `./gradlew -p <stand-in> --dry-run a` builds the stand-in | — | ok | ok | ok | ok |
| 5a (F3) | in the same environment, from the root, `-p <stand-in>/lnk/..` with `lnk` a link to the root's `frontend`: Gradle removes `..` by name and builds the stand-in | — | — | **FAIL**: `Cannot locate excluded tasks ... not found in root project 'standin'` | ok | ok |
| 5b (F3) | from another directory, `-p deep/../<path to the root>` with `deep` a link three levels down: the root to Gradle, not to `cd -P` | — | — | **FAIL**: `installDist` planned | ok | ok |
| 5c (F3) | from the stand-in's directory, `-p file:<root>` (Gradle's file resolver converts a `file:` URI) | — | — | **FAIL**: `installDist` planned | ok | ok |
| 5d (F3) | with `CDPATH` set to the root's parent, from the stand-in's directory, `-p <root's name>`, where the stand-in holds another build of that name: Gradle builds that build, `cd` finds the root | — | — | **FAIL**: `... not found in root project 'inner'` | ok | ok |
| 5e (F3) | from the root, the deprecated `-b <stand-in>/build.gradle` builds the stand-in | — | — | **FAIL**: `... not found in root project 'standin'` | ok | ok |
| 5f (F3) | from the root, the deprecated `-c <stand-in>/settings.gradle` builds the stand-in | — | — | **FAIL**: `... not found in root project 'standin'` | ok | ok |
| 5g (guard) | in the same environment, from the subproject directory `frontend/cli`, `<root>/gradlew --dry-run test` (round 2's O3; section 7 now names "a subproject's" directory) plans no `installDist` | — | — | — | ok | ok |
| 6 (F4) | from the root, `--dry-run help --`: the wrapper appends its options after `--`, where Gradle reads them as task options | — | — | **FAIL**: `Problem configuring task :help from command line. > Unknown command-line option '--no-configuration-cache'.` | ok | ok |
| 7 (`--deep`) | control: each of 5a to 6 with the variable unset builds what the check says Gradle selects (5b, 5c: the checkout, `installDist` planned once) | — | — | ok (7 of 7) | ok (8 of 8, with 5g) | ok (8 of 8) |
| 8 (`--deep`) | a repair planted: the variable unset, `--no-configuration-cache -I tools/ready.gradle` first, `RV_READY` the gate's root; 3a, 3b, 3d, 4a to 4c, 5a to 5g and 6 hold | — | — | ok (13 of 13) | ok (14 of 14, with 5g) | ok (14 of 14) |
| 9a (F5) | `tools/keys.sh`: the gate's `gradle build` memo key, `memo_key "$(gradle_tree)" "gradle build" "${gradle_build[@]}"`, in a stand-in checkout holding the wrapper's files, before and after a one-line change to each init script the wrapper passes to that step's Gradle (from 9d's record) | — | — | — | **FAIL**: the key is the same for `scripts/gradle-install-ready.init.gradle` (`scripts/` is left out of `gradle_tree`) | ok: the key changes for `gradle/install-ready.init.gradle` |
| 9b (F5) | the declarations (`reads`) of M1-T2, M1-T6, M2-T1c, M2-T2a, M2-T2b and M3-T12, the sets of the builder's census that start the checkout's `./gradlew` in the gate, select that init script (`reads_sels`, then `tree_pick` on its line, as `reads_key` picks the key's lines) | — | — | — | **FAIL**: none of the six selects it | ok: six of six select it (`path gradle`) |
| 9c | control: a change to `scripts/gradle-reads.init.gradle` (the model check's init script, hashed by `gradle_tree`) changes the gate's key; each of the six declarations selects `scripts/gradle-env.sh` | — | — | — | ok | ok |
| 9d (guard) | the gate's own `gradle build` words, run in the root through main's bounded lock with a `java` that records its arguments: Gradle's main class gets the wrapper's words, then the row's words, last and untouched; the model check's call (`--check-gradle-reads`) gets no init script of the wrapper | — | — | — | ok: `--no-configuration-cache -I <root>/scripts/gradle-install-ready.init.gradle`, then `-q --no-configuration-cache build -x :frontend:cli:installDist` | ok: `--no-configuration-cache -I <root>/gradle/install-ready.init.gradle`, then the row's words |
| 9e (guard, round 5) | `tools/keys.sh`: the census from the tree, not from a list. Every declaration that selects `gradle/wrapper/gradle-wrapper.jar` (only those can start a checkout's `./gradlew`: `reads_prove` runs a declared set in a copy of what it declares, and a `path` takes no `*`, so only `path gradle`, `path gradle/wrapper` or the jar's path selects it) selects each init script of 9d (`reads_sels`, `tree_pick`); the sets without a declaration keep it (`tree_without` of every line `review_left_out` can print: `REVIEW_LEFT_OUT` and `tests/fixtures/review/`). Controls: the gate's own selection picks the jar for every set the line search finds, and the six of 9b are among them | — | — | — | not run then; round 5's `tools/keys.sh` on a sparse clone of `893be66b4`: the six declarations of 9b do not select `scripts/gradle-install-ready.init.gradle` (M3-T13a, `path scripts`, does), so 9e would fail | ok: 7 found (the six and M3-T13a), all select it; kept for the tree-keyed sets |
| 10a (F5, `--deep`) | the whole memo keys (`review_tree`) of the eight sets of the census, with the tree's line for that init script given another hash; control: each changes with `scripts/gradle-env.sh` | — | — | — | **FAIL**: the six declared sets' keys are the same (M3-T3b and M5-t0warm, keyed on the tree, change) | ok: all eight keys change |
| 10b (F5, `--deep`) | a stand-in checkout prepared as `install_step` prepares one (the variable its physical path; the root's Gradle home): the gate's `gradle build` words pass; a line Gradle cannot compile added to the init script makes them fail; the step's memo key must then move | — | — | — | **FAIL**: exit 0, then exit 1 with "Could not compile initialization script", and the key is the same | ok: exit 0, then exit 1, and the key moves |

The route takes the gate's environment from the root's own `install_step`, and the step's command from the root's own
`review_deep`. So a repair in `gradlew`, `scripts/deep-verdict.sh`, `review_deep`, `tier_deep` or `tier_gate`, or in the prover
before its first control, is what check 1 sees. The guard keeps the gate's own exclusion: a repair must not get F1 green by
dropping it.

Checks 5 and 6 (round 3) ask the same of every way Gradle 8.10 selects a build, and of where the wrapper's options land. Gradle
turns a `-p` value into a file with its own resolver (`file:` URIs converted; a relative value joined to the working directory;
`.` and `..` removed by name, before links count). It also selects by `-b` and `-c`, which are deprecated and still read. The
wrapper's `cd -P` follows links before `..` and searches `CDPATH`. It reads neither `file:` nor `-b`/`-c`. Check 7 shows Gradle's
own choice for each form. Check 8 plants one repair, Gradle deciding by the root directory it chose (`tools/ready.gradle`), and
shows that every form and the gate's guards hold under it. It plants Gradle's side only, in dry runs, and not check 1's prover.

Check 4 (round 2) asks that the wrapper read every form of Gradle's `-p` that Gradle reads: `-p <dir>`, `-p=<dir>` and the
attached `-p<dir>` (Gradle's parser takes the rest of a short option's word as its value). Check 3d keeps the `=` form for the
checkout: a repair that reads `-p=<dir>` as `=<dir>` fails it.

**Files.** `run.sh` (the checks), `tools/route.sh` (the tier route: it sources `scripts/gate.sh` and replaces each piece of work
with a stand-in, keeping the functions under test), `tools/ready.gradle` (check 8's planted repair, an init script), `tools/keys.sh`
(checks 9 and 10: it sources `scripts/gate.sh` for `gradle_build` and the key functions, records what the gate's words give Gradle,
and computes the keys; the sets' keys on the checkout's paths with a stand-in hash, since a key's question is which lines it picks). No file here is a judged fixture: nothing carries the `// achates-fixture`
marker.

**Cost.** Round 5, with 9e: plain about 34 CPU s (bash's `times`, as below), 24 s wall at load 1 to 2; 9e's census adds about 2 s (one `reads_sels` for each of the seven declarations its line search finds; the gate's own parse of all 120 declarations and `review_left_out` of all 14 undeclared sets took 62 s together, which is why 9e takes the sound short form). `--deep` 120 s wall, about 197 CPU s, at load 1. Round 4: plain about 30 CPU s (user+sys of the set's own processes by bash's `times`, Gradle clients only), 21 s wall at
load 8.5; `tools/keys.sh` takes about 7 s of it (no Gradle: a recording `java`, `git ls-files`, one index of the paths). `--deep`
165 s wall, about 205 CPU s, at load 7 (10a computes 24 whole set keys, about 45 s). Before: plain about 22 CPU s since round 3 (user+sys of the set's own processes, Gradle clients only; the daemon is not
counted), 13 s wall at load 6 (round 2: 14.4 CPU s, 8 s; round 1: 9.5 CPU s, 5 s). `--deep` adds the whole prover (33 checks;
it passes on the branch since round 2) and checks 7 and 8: 69 s wall, about 139 CPU s with the prover's test JVMs, at load 7. The set names `tests/fixtures/review` whole: the prover reads
M5-T8-f1's stand-in consumer, a set name that the key's token rule cannot spell.

Checks 9 and 10 (round 4) find the init scripts from the wrapper's own words (9d), not from a name, so a repair that moves the file
is judged where it lands. Both repairs that round 4 states were planted in sparse clones (`build/rv-s1f4r4/cloneA`, `cloneB`, not
committed) and `tools/keys.sh` run on each with `deep`: the script moved to `gradle/install-ready.init.gradle` (the wrapper's path
with it), and the script kept with a `sha256sum` line in `gradle_tree` plus `path scripts/gradle-install-ready.init.gradle` in the six
declarations. Under each, every line of 9a, 9b, 10a and 10b holds (gate key changed, six selected, eight set keys changed, the
end-to-end key moved), and the 15 controls hold.

Round 5 (2026-10-22, on `3744131fc`) reads the repair that round 4 called (a): the script moved to `gradle/install-ready.init.gradle` (`e621d4af9`), and 9a to 10b pass unedited. Check 9e asks the same of every set, not only of the builder's census of eight, so a later set that starts the checkout's `./gradlew` with a declaration that leaves `gradle/` out (say `path gradle/wrapper` and `path gradle/libs.versions.toml`) fails it. Run against a sparse clone of `893be66b4` (`build/rv-s1f4r5/old`, not committed), its lines name the six declarations of 9b as not selecting the old script.

**Probes behind it** (round 1, 2026-10-21, `build/rv-s1f4r1/`, not committed): `ACHATES_INSTALL_READY_ROOT=<root> bash
scripts/prove-deep-verdict.sh` fails its first check in 6.5 s; unset, it passes all 33 checks. In a copy of `tools/route.sh` with
`review_deep` redefined to unset the variable first, check 1 passes while `gate.env` still carries it.

Round 2 (2026-10-21, `build/rv-s1f4r2/p/`, not committed): Gradle 8.10 dry runs under the gate's two variables. `-p<stand-in>` from
the root fails at configuration; `-p <stand-in>`, `-p=<stand-in>` and, with the variable unset, `-p<stand-in>` build the stand-in;
`-p<root>` from elsewhere plans `installDist`, `-p <root>` and `-p=<root>` do not. A shell copy of the wrapper's loop with an arm
`-p?*) achates_project_dir=${achates_arg#-p} ;;` after the `=` arm (`build/rv-s1f4r2/repair/`) decides as Gradle selects for every
form, from the root and from elsewhere.

Round 3 (2026-10-21, `build/rv-s1f4r3/`, not committed): Gradle 8.10 dry runs under the gate's two variables. An empty value
(`-p ""`, `-p=`, `--project-dir=`) is refused by Gradle ("An empty argument was provided"), and so are two `-p` options
("Multiple arguments"). An option that takes a value does not take a following `-p...` word as that value: `-x`, `-I`,
`--exclude-task` and `-D` before `-p<dir>` are refused ("No argument was provided for command-line option ..."). The forms of checks 5 and 6 are the ones Gradle accepts and the wrapper
judges otherwise. `--project-dir=file:<root>` and `-pfile:<root>` plan `installDist` as 5c does. With the prototype init script
(`build/rv-s1f4r3/repair/`, the same as `tools/ready.gradle`), a subproject's directory (round 2's O3:
`frontend/cli$ ../../gradlew test`) plans no `installDist` either. Without `RV_READY`, the script leaves `:frontend:cli:test` from the root planning it once.
