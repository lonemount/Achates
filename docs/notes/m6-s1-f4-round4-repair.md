# M6-S1-f4 round-4 repair

> **Round 5 moved the init script.** Where this note says `scripts/gradle-install-ready.init.gradle`, the file is now `gradle/install-ready.init.gradle` (round 4's F5; `docs/notes/m6-s1-f4-round5-repair.md`). The text below is the record of its day.

Date: 2026-10-22. Lane L2: CPUs 9, 11 (nproc 2, cpu.max 200000/100000). Branch base for the repair: `5c10a8296`
(`docs/reviews/M6-S1-f4.md`, round 3, F3 and F4). No gate ran on this lane: the gate runs on lane T, then round 4.

**The allowance.** Round 3 rejected the change after three rounds. The person allowed a round 4 for F3 and F4 only, to the
operator, 2026-10-22 about 08:50 -0700: "4th round for both" (this task and M6-T6; PLAN §11.8, as for M6-S1-f2). `STATUS.md`
keeps the reviewer's question under "Needs a human", marked answered with these words.

## F3, F4 and the repair

Rounds 1 to 3 made the wrapper find the project itself (`cd -P` on the value of `-p`, `-p=`, `--project-dir`, attached `-p`)
and append `--no-configuration-cache -x :frontend:cli:installDist` when that project was the prepared checkout. Round 3 showed
that this is a second implementation of Gradle's choice of build, and a different one:

- F3: Gradle removes `.` and `..` by name before any link counts, converts a `file:` URI, never searches `CDPATH`, and also
  selects a build by the deprecated `-b` and `-c`. The shell's `cd -P` follows a link before `..`, searches `CDPATH`, cannot
  enter a `file:` URI and ignores `-b`/`-c`. Other builds got the exclusion and failed at configuration; the checkout's build
  sometimes got none and planned a second writer of the install.
- F4: the options were appended after the caller's arguments, so after a `--` Gradle read them as task options.

The repair is the review's first form for F3, "Let Gradle decide", with F4's placement:

- `gradlew`: while `ACHATES_INSTALL_READY_ROOT` equals `APP_HOME`, it runs
  `set -- --no-configuration-cache -I "$APP_HOME/scripts/gradle-install-ready.init.gradle" "$@"`. The project-directory loop
  and the `cd -P` resolution are gone; the wrapper adds no `-x`.
- `scripts/gradle-install-ready.init.gradle` (new, beside `gradle-reads.init.gradle`): in `settingsEvaluated`, when the settings'
  `rootDir` and `ACHATES_INSTALL_READY_ROOT` are the same canonical file, it adds `:frontend:cli:installDist` to
  `gradle.startParameter.excludedTaskNames`. Gradle has by then chosen the build by whatever means, so every form is decided in
  one place. The reviewer's check 8 plants this form as `tools/ready.gradle` (with `RV_READY`); the product's file differs in
  the variable's name and in using the setter.
- `docs/testing.md` section 7 describes this, and says that every build through the wrapper under the variable, another
  project's too, then runs without the configuration cache (the build cache stays on). The gate's own build keeps its explicit
  `--no-configuration-cache` and `-x` (`gradle_build`), unchanged.
- `scripts/gate-install-test.sh`: the wrapper cases follow the new placement and keep every case. Each now compares the whole
  list of words Gradle's main class receives (the options and the init script, then the caller's words untouched) instead of
  the last three words. Two cases are new: a link followed by `..`, a `file:` URI, a relative name, `-b` and `-c` reach Gradle
  as written (F3), and the options stay before a `--` (F4). The scratch-checkout and the ordinary-invocation cases now compare
  the whole list too, so that "nothing is added" is checked, not only the last two words. 21 of 21 pass; against the round-3
  wrapper, 8 of them fail.

Not changed: R1, every build file, `scripts/gate.sh`, `mutation/GateListing.java`, any budget, cap, limit, comparison or input
count, the reviewer's set (it ran unedited).

## What it costs, and what it leaves

- Builds of other projects through the checkout's wrapper under the variable run without the configuration cache (the
  reviewer asked for this to be said in section 7; it is). No set on the tree asserts cache reuse (`grep` for
  `Reusing configuration`, `Configuration cache entry`: none); M3-T12, M5-t0warm and `mutation/test-reads.sh` already pass
  `--no-configuration-cache`.
- A caller's own later `--configuration-cache` overrides the wrapper's leading option: probed with a dry run twice, the second
  reloads the stored graph and fails with `Task with path 'installDist' not found in project ':frontend:cli'`
  ([r4-probes.out](m6-s1-f4/r4-probes.out)). It fails loudly, never as a stale pass. No call on the tree passes the flag, and
  section 7 says so. The previous placement (options last) would have won this case; the review asks for options first.
- Round 2's O3 is closed: from `frontend/cli`, `../../gradlew --dry-run test` under the variable plans no `installDist` (0; the
  control without the variable plans it once).
- O1 (round 1) stands: under the variable an explicit `:frontend:cli:installDist` of the checkout is a silent no-op
  (probed: real run, `BUILD SUCCESSFUL`, no install task).

## Focused checks

All ran in the foreground, alone, on lane L2, after the repair. Wall and user+sys seconds from bash's `time`.

| Command | Result | Wall s | User+sys s |
|---|---|---:|---:|
| `bash scripts/gate-install-test.sh` | PASS, 21/21 (19 earlier cases, 2 new) ([out](m6-s1-f4/r4-install-test.out)) | 0.1 | 0.2 |
| `tests/fixtures/review/M6-S1-f4/run.sh` (unedited, alone) | PASS, all 16 checks, exit 0 ([out](m6-s1-f4/r4-set-plain.out)) | 15.5 | 15.6 |
| `tests/fixtures/review/M6-S1-f4/run.sh --deep` | PASS, exit 0: check 1 with the whole prover, control 7 (7 of 7), planted repair 8 (13 of 13) ([out](m6-s1-f4/r4-set-deep.out)) | 59.9 | 76.9 |
| `bash scripts/gate.sh --self-test` | exit 1 only at `the probe JVM flags stay equal under a one-CPU mask` and `the caller CPU mask cannot raise Q`; 364 checks ok, `the install writer, external marker and launcher checks` among them ([out](m6-s1-f4/r4-self-test.out)) | 97.9 | 59.4 |

The two self-test failures are the ones recorded on S2 (`docs/notes/m6-s1-f4.md`, "Focused validation"): they run
`taskset -c 0`, and this lane's cpuset is `9,11` (`Invalid argument`). Nothing about the mask, the probe or a comparison changed.
They pass on lane T.

The reviewer's check 1 (the prover through `deep-verdict.sh -p`, with the product's wrapper and init script on the route) is
green plain (cut prover) and with `--deep` (whole prover): the stand-in project is not the checkout, so the script
excludes nothing there. Checks 3a, 3b, 3d, 4a to 4c, 5a to 5f and 6 hold with the product's file; controls 7 and 8 hold as before.

## Every older review set that can reach the change

The census is the one of rounds 1 and 2: eight older sets start this checkout's wrapper. This round's change reaches them in one
more way (builds of other projects through the wrapper lose the configuration cache under the variable), so each ran alone with
the gate's prepared environment, `ACHATES_INSTALL_READY_ROOT=<physical checkout>` and `ACHATES_NO_REBUILD=1`
([out](m6-s1-f4/r4-older-sets.out)):

| Review set | Result | Wall s | User+sys s |
|---|---|---:|---:|
| M1-T2 | PASS | 6.5 | 11.5 |
| M1-T6 | PASS | 15.9 | 22.6 |
| M2-T1c | PASS | 4.8 | 7.9 |
| M2-T2a | PASS | 8.9 | 14.6 |
| M2-T2b | PASS | 19.0 | 27.6 |
| M3-T3b | PASS | 25.0 | 32.7 |
| M3-T12 | PASS | 40.3 | 18.0 |
| M5-t0warm | PASS | 2.9 | 2.0 |

These direct alone runs do not perform the gate's factor-based cap judgement; the gate does, on lane T.

## Next

The gate on lane T (one `make gate`, after the request is committed), then round 4. The request is in
`docs/reviews/M6-S1-f4.md`; round 4 holds the change to F3's and F4's repairs and to checks 1 to 8 of the set.
