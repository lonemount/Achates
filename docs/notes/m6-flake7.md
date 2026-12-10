# M6-flake7: the Java-patch class path keeps Achates' Kotlin reader

Builder, 2026-10-21, lane L2 (cores 9,11), starting from `main` at
`bb7475deb` and the claim commit `747bd216e`. No gate runs on this lane.

## Reproduction on `main`

After `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, the
installed CLI had these 38 jars under `frontend/cli/build/install/achates/lib`,
in sorted order:

```text
adapter-0.1.0.jar
affected-0.1.0.jar
annotations-13.0.jar
asm-9.10.1.jar
asm-analysis-9.10.1.jar
asm-commons-9.10.1.jar
asm-tree-9.10.1.jar
asm-util-9.10.1.jar
cli-0.1.0.jar
conformance-0.1.0.jar
coverage-0.1.0.jar
diff-0.1.0.jar
ecj-3.46.100.jar
emit-0.1.0.jar
evidence-0.1.0.jar
fixture-0.1.0.jar
generator-0.1.0.jar
ir-0.1.0.jar
jackson-annotations-2.22.jar
jackson-core-2.22.3.jar
jackson-databind-2.22.3.jar
jdkclosure-0.1.0.jar
jvmrun-0.1.0.jar
kotlin-build-tools-api-2.4.20.jar
kotlin-compiler-embeddable-2.4.20.jar
kotlin-daemon-embeddable-2.4.20.jar
kotlin-reflect-1.6.10.jar
kotlin-script-runtime-2.4.20.jar
kotlin-stdlib-2.4.20.jar
kotlinx-coroutines-core-jvm-1.8.0.jar
license-0.1.0.jar
lift-0.1.0.jar
own-0.1.0.jar
picocli-4.7.7.jar
scan-0.1.0.jar
structure-0.1.0.jar
value-0.1.0.jar
verify-0.1.0.jar
```

The predicate at `RunCatalog.plant` dropped exactly these six:

```text
kotlin-build-tools-api-2.4.20.jar
kotlin-compiler-embeddable-2.4.20.jar
kotlin-daemon-embeddable-2.4.20.jar
kotlin-reflect-1.6.10.jar
kotlin-script-runtime-2.4.20.jar
kotlin-stdlib-2.4.20.jar
```

`kotlinx-coroutines-core-jvm-1.8.0.jar` did not match the bare `kotlin-`
prefix and stayed. `main`'s installed CLI did not contain
`kotlin-0.1.0.jar` or `kotlin-metadata-jvm-2.4.20.jar`: its lifter does not
yet depend on `frontend/kotlin`. The reported stop therefore did not reproduce
on this tree. The reviewer's exact planting-check mode passed:

```text
$ bin/achates mutate --check-planting --tier quick --only lift-const-d4-all-fields-not-fixed
mutation-snapshot  b05a4f82cf2e88015b588686e80cc93d7ff210b13cb931d7e6bf1ffecb53182e
planting lift-const-d4-all-fields-not-fixed  ok: step=apply/compile/dump status=survived: applies, compiles, changed 3 (25.4 s)
```

Exit 0; W49.313 s, user 59.310 s, system 10.166 s. On branch `M6-T1c`,
the same command instead stops before planting because that branch's installed
CLI has `kotlin-0.1.0.jar`, the lifter imports `achates.kotlin.MetadataFacts`,
and the prefix predicate removes the module jar. Its recorded diagnostic is
`KotlinFlags.java:4: package achates.kotlin does not exist`
(`docs/notes/m6-t1c-f3.md` on that branch).

## Regression and repair

The runner now obtains the planted compiler class path through one tested
function. A self-test supplies a planted install containing
`lift-0.1.0.jar` (the replaced module), `ir-0.1.0.jar`, Achates'
`kotlin-0.1.0.jar`, the pinned Kotlin distribution artifacts, and
`kotlinx-coroutines-core-jvm-1.8.0.jar`.

With the old prefix predicate retained, the targeted
`MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate` run failed exactly one
self-test assertion:

```text
FAIL a planted install keeps Achates' kotlin jar and leaves out Kotlin's compiler and standard library jars
RunCatalog self-test: 1 check(s) fail
```

Every other self-test check passed. After the repair the same test passed.

The production predicate names the third-party artifact ids it omits:
`kotlin-build-tools-api`, `kotlin-compiler-embeddable`,
`kotlin-daemon-embeddable`, `kotlin-metadata-jvm`, `kotlin-reflect`,
`kotlin-script-runtime`, and `kotlin-stdlib`, each followed by a numeric
version and `.jar`. It no longer classifies jars by the bare `kotlin-`
prefix. Thus it keeps Achates' `kotlin-0.1.0.jar`, still leaves out the
compiler and standard-library jars (and the other pinned third-party Kotlin
artifacts), and keeps `kotlinx-coroutines-core-jvm` exactly as before. The
module's own jar remains omitted independently.

## Acceptance

- `./gradlew -q :frontend:cli:test --tests 'achates.cli.Mutat*Test'`: exit 0;
  every `MutateCommandTest` and `Mutation*Test` passed. No
  `MutationNativeTraceTest` stop occurred.
- `bin/achates mutate --check-planting --tier quick --targets lift`: 48 lift
  entries selected; 47 reported `ok: step=apply/compile/dump` and the standing
  counted gap `lift-cf2-name-only` alone reported its pinned harness error
  (`ArrStoreNarrow`, `the reader failed during a link`). Exit 2; W996.007 s,
  user 1,579.955 s, system 154.270 s. The original
  `lift-const-d4-all-fields-not-fixed` reproducer passed (`changed 3`, 15.6 s).
  No entry stopped because the unpatched lift module failed to compile. The
  CF2 result is unchanged and must stay counted (`STATUS.md`, mutation-report
  item 2); it was not excluded for a green rerun.

The required root Gradle command before the claim commit passed, exit 0,
quiet, in about 226 s, with no M6-flake3 occurrence. The claim's explicit T0
passed (`total ok`, W11.3/180 s, judged 8.1/120 CPU s, Q2/1), and its hook T0
passed (`total ok`, W7.8/180 s, judged 7.1/120 CPU s). On the implementation
tree, two T0 attempts reached the unchanged 180 s wall limit while the
invalidated Gradle tests were still progressing (first: W180.0 s, judged
126.6/120 CPU s, host load 12.81; second: W180.4 s, judged 236.0/120 CPU s,
host load 11.81). The required root Gradle command then completed on that exact
tree, exit 0 and quiet in about 179.5 s, with no M6-flake3 occurrence. The next
T0 passed (`total ok`, W7.3/180 s, judged 8.0/120 CPU s, Q2/1). The ordinary
hook still decides the commit. No gate runs by this task's lane instruction.

## The gate on lane T (2026-10-21, builder continuation)

Lane check first: `nproc` 4, `cpuset.cpus.effective` `0,2,4,6`,
`cpu.max` 400000/100000, 7 GiB. No other process of this container ran beside
the gate (the host's 1-minute load was 2.06 at its start, 6.85 ten minutes in
and 4.76 at its end: `docs/notes/m6-flake7-gate/load.txt`).

Main (`de463bcd1`, "Merge M6-T3b") was merged at `5297d44ea`
(`git merge-tree --write-tree --name-only HEAD main` showed no conflicted
file). Rule 5's reading, `git diff main -- STATUS.md`, shows only this
branch's own lines (the "Tasks in progress" line and the "Failures under
triage" entry); the union driver restored no line that `main` removed, so there
is nothing to remove and no commit of its own. The item 11 command,
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, ran once in
the foreground after the merge: exit 0, quiet, 2 m 41 s, no M6-flake3 stop.

One `make gate` on `5297d44ea` (the code and tests of the gate: this record's
commit adds only documents and `STATUS.md`):
**`total ok`, exit 0.** W637.8 s (budget 600 s, limit 1800 s), raw C1861.3 CPU
s, probe factor 1.00, judged 1861.3 of the share 2400 CPU s (budget 600 s x 4
cores), Q4/1. The wall passed the budget, the judged CPU did not exceed its
share; no failed row, cap failure, cancellation, wall-limit end, missing
verdict or rerun. All **143 check rows / 120 review sets ok (25 memoized, 95
run)**, among them `review/M3-T12` (W35.5 s, judged 11.6 s), `review/M3-T18`,
`review/C1-S5-f1`, `review/M6-flake5` and the mutation runner self-test (W23.8
s). `gradle build` W529.8 s.

Quick conformance: 125 operations run, 0 failed, 0 timeouts or crashes. Quick
differential: 14,367 methods in 1,378 units, 14,367 pass, 0 fail, 0 not
modeled, 0 errors, 2,833,781 rows, 0 mismatches. `evidence --all`: 12,477
methods judged, 12,477 pass, 0 pending or fail, 87 stops; all 1,969 stored
results equal their goldens. All 1,969 IR and manifest goldens and all 10,175
Lean modules equal. Determinism: 81 fixtures identical in two runs. Near-miss
quick: 11 programs, 33 exact-code rejections, 0 failures.

How it ran: the Bash tool of this session caps one foreground call at 10
minutes, and the gate took about 10.6. So `make gate` ran under `setsid nohup`
from `docs/notes/m6-flake7-gate/run.sh` (log to `build/`, not committed:
17,901 lines), and the session stayed active, polling with bounded foreground
waits until it exited. Nothing else was timed beside it, and the session did
not end while it ran. The load samples are every 600 s (and at its end).
The full table: `docs/notes/m6-flake7-gate/table.txt`.

## Round 1's finding F1, repaired (2026-10-21, builder, lane L2, cores 9,11)

`docs/reviews/M6-flake7.md`, round 1 (reviewer, on `dac87eee1`): rejected on one
finding. **F1:** the predicate left out `kotlin-stdlib` and
`kotlin-metadata-jvm` for every module, but `frontend/kotlin` declares the
metadata reader and imports `kotlin.Metadata` and `kotlin.metadata.*`. On an
install with `kotlin-0.1.0.jar` (M6-T1c's), the control of every
`component = "kotlin"` entry stopped at "the unpatched module kotlin does not
build" (`MetadataAnnotation.java:6: package kotlin does not exist`), so
M6-F6's `--check-planting` could not pass. The reviewer's set
`tests/fixtures/review/M6-flake7` was red at K1 and K2 on the branch.

**The repair** (`mutation/RunCatalog.java`; the filter names what it means and
never a bare prefix):

- `KOTLIN_THIRD_PARTY_ARTIFACTS` is unchanged: the seven third-party Kotlin
  artifact ids, each matched as `<id>-<digit>...jar` by the new
  `isArtifactJar` (the same test as before, now shared).
- `DECLARED_KOTLIN_LIBRARIES` is new: for the module `kotlin`, the two
  libraries it compiles against, `kotlin-metadata-jvm` and `kotlin-stdlib`.
- `plantClassPath(jars, own)` leaves out the module's own jar and the seven,
  except that the libraries the planted module declares stay (the module is
  read from the name of `own`, `<module>-<version>.jar`). So the compiler's
  five jars (`kotlin-build-tools-api`, `kotlin-compiler-embeddable`,
  `kotlin-daemon-embeddable`, `kotlin-reflect`, `kotlin-script-runtime`) are
  left out for every module; `kotlin-stdlib` and `kotlin-metadata-jvm` stay for
  the planted `kotlin` alone. Every other module's class path is what the lane-T
  gate on `5297d44ea` ran, so that gate's evidence for `lift`, `own` and the
  rest is untouched. This is the review's own second option ("keeping them only
  for `component = "kotlin"` also satisfies the set"). It was chosen over the
  first (keep both for every module) because the reviewer's `repair` plant
  edits the text of `KOTLIN_THIRD_PARTY_ARTIFACTS`; its anchors must occur once
  for the set to go green unedited, which the first option would have removed.
- The self-test `plantClassPathChecks` has two cases over one planted install
  (`kotlin-reader-0.1.0.jar` is added: a project jar that the bare `kotlin-`
  prefix would drop): a planted `lift` keeps `ir`, `kotlin-0.1.0.jar`,
  `kotlin-reader-0.1.0.jar` and `kotlinx-coroutines-core-jvm` and leaves out its
  own jar and all seven; a planted `kotlin` keeps `kotlin-stdlib`,
  `kotlin-metadata-jvm`, `ir`, `kotlin-reader`, `kotlinx-coroutines-core-jvm`
  and `lift` and leaves out its own jar and the five compiler jars.
- `docs/notes/mutation.md`, "The build": "the Kotlin ones" is replaced by the
  seven artifact ids, the rule for the compiler's five, and why
  `kotlin-stdlib` and `kotlin-metadata-jvm` stay for the module `kotlin`.

### Evidence

- `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` (item 11),
  once in the foreground after the edit: exit 0, quiet, 3 m 0.5 s; no
  M6-flake3 stop.
- `./gradlew -q :frontend:cli:test --tests 'achates.cli.Mutat*Test'`: exit 0,
  quiet, 7 m 18.4 s (the self-test, with the two new cases, is in it).
- **The reviewer's set, unedited:** `bash
  tests/fixtures/review/M6-flake7/run.sh .`: exit 0, "all ok", W10.1 s, user
  12.8 s. On the branch N1-N5, L1, L2 and K0-K2 are ok; the plant `prefix` is
  red at N2, N4, N5 and L1; `own-kept` is red at N1 (lift and kotlin); the
  plant `repair` passes L1, L2, K0-K2, N1-N4 (it applies cleanly to the
  repaired file and then keeps both libraries for every module). K1 and K2
  were the two red checks of round 1.
- **`mutate --check-planting --tier quick --targets lift`** on the 48 lift
  entries, in three foreground calls with `--only` (the Bash tool caps a call
  at 10 minutes; the one call of the first session took 16 m 36 s):
  entries 1-16 W5 m 21.4 s, exit 0, 16 ok; entries 17-32 W4 m 51.8 s, exit 2,
  15 ok and **`lift-cf2-name-only` alone FAILED** (`step=apply/compile/dump
  status=harness error: fixtures dump, exit 2: ... 16 more`); entries 33-48
  W5 m 4.4 s, exit 0, 16 ok. So **47 of 48 pass, and no entry stopped because
  the unpatched lift module did not compile.** `lift-const-d4-all-fields-not-
  fixed`, the M6-T1c reproducer, passes (`changed 3`, 16.4 s). The standing
  failure is the one already recorded and unchanged: run alone with `--keep`
  (W40.7 s), its mutant's dump is of `assembler/java/spec/ArrStoreNarrow` and
  the planted `JvmVerifier` throws "the reader failed during a link". Its owner
  is the person (`STATUS.md`, "The open gaps", item 2: it stays counted, the
  answer at M6-S1's continuation, decision "M6-S1, the person's answers of
  2026-10-18"); it was not excluded for a green run.
- There is no `component = "kotlin"` entry in `mutation/catalog.toml` yet (M6-F6
  adds them), so the `kotlin` rule is checked by the self-test and by K0-K2
  of the reviewer's set, which compile the real `frontend/kotlin` against the
  planted class path and compare the rebuilt jar with the installed one
  (`requireInstalledEntries`).

## The gate on lane T before round 2 (2026-10-22, builder continuation)

The repairs (`19c857c5d`) and the round-2 request (`720280d7f`) were committed
before anything else. Lane check: `nproc` 4, `cpuset.cpus.effective`
`0,2,4,6`, `cpu.max` 400000/100000, 7 GiB. No other process of this container
ran beside the gate (`ps` showed only the session itself). The host's 1-minute
load was 7.5 before the merge and 7.7 at the gate's start; other lanes of the
host were busy (13.90 ten minutes in, 9.43 at the end: `docs/notes/m6-flake7-gate2/load.txt`),
which the gate's probe measured (factor 1.03 to 1.21 over 25 readings).

`main` had moved to `f6977ba1e` ("Merge M6-T2e"). `git merge-tree --write-tree
--name-only HEAD main` named no conflicted file (exit 0), and `git merge main`
merged at `3cd634467` without conflict. Rule 5's reading, `git diff main --
STATUS.md`, shows 154 insertions and no deletion, all of them this branch's own
lines (the reviewer's and the builder's "Tasks in progress" lines, the "Done"
entry with its table, the "Failures under triage" entry): the union driver put
back no line that `main` had removed, so there was nothing to remove and no
commit of its own. The item 11 command, `./gradlew -q -Pachates.t0=true test
:frontend:cli:installDist`, ran once in the foreground after the merge: exit 0,
quiet, 3 m 10 s, no M6-flake3 stop.

One `make gate` on `3cd634467` (the code and tests of the gate: this record's
commit adds only documents and `STATUS.md`): **`total ok`, exit 0.** W671.0 s
(budget 600 s, limit 1800 s), raw C1966.0 CPU s, probe factor 1.03, judged
1903.2 of the share 2400 CPU s (budget 600 s x 4 cores), Q4/1. The wall passed
the budget, the judged CPU did not exceed its share (CLAUDE.md); no failed row,
cap failure, cancellation, wall-limit end, missing verdict or rerun. All **145
check rows / 122 review sets ok (25 memoized, 97 run)**, among them
`review/M3-T12` (W41.6 s, judged 11.8 s), `review/M3-T18`, `review/M6-flake7`
(the reviewer's set, W20.0 s, judged 13.0 s: ok, K1 and K2 included),
`review/M6-flake8` (new from `main`) and the mutation runner self-test (W24.6
s, with the planted `kotlin` case). `gradle build` W562.1 s.

Quick conformance: 125 operations run, 0 failed, 0 timeouts or crashes. Quick
differential: 14,367 methods in 1,378 units, 14,367 pass, 0 fail, 0 not
modeled, 0 errors, 2,833,781 rows, 0 mismatches (all memoized). `evidence
--all`: 12,477 methods judged, 12,477 pass, 0 pending or fail, 87 stops; all
1,969 stored results equal their goldens. All 1,969 IR and manifest goldens
and all 10,175 Lean modules in 1,969 packages equal. Determinism: 1,383
fixtures with a recorded pass. Near-miss quick: 11 programs, 33 exact-code
rejections, 0 failures.

How it ran: the Bash tool of this session caps one foreground call at 10
minutes, and the gate took about 11.2. So `make gate` ran once under `setsid
nohup` from `docs/notes/m6-flake7-gate2/run.sh` (log to `build/`, not
committed: 18,013 lines), and the session stayed active, polling with two
bounded foreground waits (`timeout 570 ... until [ -e end.txt ]`) until it
exited. Nothing else was timed beside it, and the session did not end while
it ran. The full table: `docs/notes/m6-flake7-gate2/table.txt`.
