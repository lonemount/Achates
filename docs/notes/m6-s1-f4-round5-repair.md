# M6-S1-f4 round-5 repair

Date: 2026-10-22. Lane L2: CPUs 9, 11 (nproc 2, cpuset.cpus.effective `9,11`). Branch base for the repair: `d1f381a31`
(`docs/reviews/M6-S1-f4.md`, round 4, F5). No gate ran on this lane: the gate runs on lane T, then round 5.

**The allowance.** Round 4 rejected the change with one finding, F5. The person allowed a round 5, limited to F5 and to the
reviewer's repair (a), to the operator, 2026-10-22 about 11:45 -0700: "5th round" (PLAN §11.8; the operator's recommendation was a
fifth round limited to F5 with repair (a)). `STATUS.md` keeps the reviewer's question under "Needs a human", marked answered with
these words.

## F5 and the repair

F3's repair has `gradlew` pass an init script to every Gradle run of the prepared checkout (`-I <APP_HOME>/scripts/
gradle-install-ready.init.gradle`). The memo keys of the steps that run the checkout's `./gradlew` did not hold that file:
`gradle_tree` (the gate's `gradle build`) leaves out `scripts/`, and the `reads` of M1-T2, M1-T6, M2-T1c, M2-T2a, M2-T2b and M3-T12
name `gradle`, `gradlew`, `scripts/gradle-env.sh` and `scripts/jar-complete.sh` but not that file. A commit that changed only the
script reused the seven passes.

Repair (a), as the review states it: the file moves to where those keys already look.

- `git mv scripts/gradle-install-ready.init.gradle gradle/install-ready.init.gradle`. `gradle_tree` keeps `gradle/` (it is in no
  `GRADLE_LEFT_OUT` entry), and each of the six sets declares `path gradle`. No key, declaration, test or budget changed.
- `gradlew`: the `-I` word and the comment name `$APP_HOME/gradle/install-ready.init.gradle`. Nothing else in the wrapper changed
  (the options still go before the caller's arguments).
- `scripts/gate-install-test.sh`: the expected word list names `$gd/wrapper/gradle/install-ready.init.gradle`. All 21 cases kept.
- `docs/testing.md` section 7: the path, and why it is under `gradle/` (a change to the script reruns the steps that run the wrapper).
- The init script's header says the same in two lines, so the next reader does not move it back under `scripts/`.
- The notes: `m6-s1-f4.md` follows; the three round-4 notes (repair, merge, gate) keep their text as the record of their day and
  begin with a line that names the new path.

The init script's body is unchanged (byte for byte, below the header lines it gained). F3's and F4's repairs stand as round 4 read
them: no assertion, timeout, budget, cap, key or count was loosened.

The reviewer's set finds the init scripts from the wrapper's own words (its check 9d), not by name, so it judges the moved file where
it lands. Its README still names `scripts/gradle-install-ready.init.gradle` in the description of repair (b); that is the reviewer's
text, not changed here.

## Checks, alone and in the foreground, after the repair (lane L2)

| Command | Result |
|---|---|
| root Gradle command (decision 'M4-S3', item 11) `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, after the move | exit 0, quiet, W3.2 s (up to date) |
| `bash scripts/gate-install-test.sh` | 21 of 21 ok (`r5-install-test.out`) |
| `tests/fixtures/review/M6-S1-f4/run.sh`, unedited | all ok: checks 1 to 6 and 5g, **9a, 9b, 9c, 9d ok**; W17.9 s, user+sys 16.1 s (`r5-set-plain.out`) |
| `tests/fixtures/review/M6-S1-f4/run.sh --deep` | all ok, 45 ok and 0 FAIL: check 1 with the whole prover, control 7, planted repair 8, **10a and 10b ok**; W71.9 s, user+sys 95.9 s (`r5-set-deep.out`) |
| `bash scripts/gate.sh --self-test` | exit 1 only at the two `taskset -c 0` checks that this lane's cpuset (9,11) cannot run ("the probe JVM flags stay equal under a one-CPU mask", "the caller CPU mask cannot raise Q": `taskset: failed to set pid's affinity: Invalid argument`); 387 checks ok, W107.2 s, user+sys 59.4 s (`r5-self-test.out`); the same two stopped it on S2 and on this lane in round 4 |

9a and 9b were the checks that failed on `893be66b4`; 10a and 10b were the `--deep` ones. All four pass without an edit of the set.
The eight older sets that start the wrapper (M1-T2, M1-T6, M2-T1c, M2-T2a, M2-T2b, M3-T3b, M3-T12, M5-t0warm) run in the gate on lane T.

Limits and observations: unchanged from round 4 (O1 stands; a caller's own later `--configuration-cache` overrides the wrapper's
option and fails loudly; O4, `scripts/gradle-env.sh` outside `gradle_tree`, is `main`'s). The edit does not move `gradle/` out of any
other key: `gradle/libs.versions.toml` and the wrapper's `gradle/wrapper/` were already in it.
