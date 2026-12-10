status: approved

# M6-flake7 review request

Review `main...M6-flake7`.

The change implements PLAN §9.5's Java mutation-planting harness and
`docs/notes/mutation.md`, "Java patches", especially "The build": the scratch
module compiles against the installed CLI's other project jars while the
pinned third-party Kotlin distribution jars remain outside its class path.

Please check that:

1. the predicate identifies the omitted Kotlin dependencies by their exact
   artifact ids and numeric-version jar form, never by a bare `kotlin-`
   prefix;
2. the planted module's own jar is still omitted;
3. Achates' build-produced `kotlin-0.1.0.jar` and the previously retained
   `kotlinx-coroutines-core-jvm` jar remain on the class path;
4. the compiler, standard library and other pinned third-party Kotlin jars
   remain omitted; and
5. the self-test would fail with the former prefix predicate.

Reproduction, before/after test evidence, the installed jar inventory and the
all-lift planting result are in `docs/notes/m6-flake7.md`.

## The branch's gate

One `make gate` on lane T (nproc 4, cpuset `0,2,4,6`) on commit
`5297d44ea` (`main` `de463bcd1` merged; the branch's own code is unchanged
since `454dda3b0`): **`total ok`, exit 0.** All 143 check rows / 120 review
sets ok (25 memoized). W637.8/600 s, limit 1800 s; raw C1861.3 CPU s, f1.00,
judged 1861.3/2400 CPU s, Q4/1; the wall passed the budget but the judged CPU
stayed within its share, with no failed row, cap failure, cancellation,
wall-limit end or rerun. The table is `docs/notes/m6-flake7-gate/table.txt`;
the run record is `docs/notes/m6-flake7.md`, "The gate on lane T".

## Round 1 (reviewer, 2026-10-21, lane S2, cores 16-19, on `dac87eee1`): rejected

**The preconditions hold.**
- The request is committed at `c27abaa61`, with first line `status: requested`.
- The builder's lane-T gate is recorded green after it: one `make gate` on `5297d44ea` (`main` `de463bcd1` merged), `total ok`,
  exit 0, all 143 rows / 120 sets ok, wall over the budget only. The table is `docs/notes/m6-flake7-gate/table.txt`.
- `dac87eee1` adds only that record.
- No earlier round exists.

**The property** (`docs/notes/mutation.md`, "Java patches" and "The build"; PLAN §9.5):
- RunCatalog's `plant` compiles all the main sources of `frontend/<component>`, for each component that a java-patch may name
  (`lift`, `structure`, `own`, `emit`, `kotlin`, `ir`).
- It compiles them against the jars of the CLI's install, except the module's own jar and the Kotlin ones.
- The control of a component is built by that same path from the unpatched sources. It must reproduce the installed jar's entries
  (`requireInstalledEntries`, the nineteenth note's Δ1) before any entry of that component is judged.
- So the class path must keep every jar that a planted module compiles against, Achates' `kotlin-<v>.jar` among them, and leave
  out the Kotlin compiler's jars.
- The diff's claim: "the scratch module compiles against the installed CLI's other project jars while the pinned third-party
  Kotlin distribution jars remain outside its class path".

### Finding

**F1. The predicate leaves out the two jars the `kotlin` component compiles against, so no `kotlin` entry's control can ever build.**
- **The defect.** `KOTLIN_THIRD_PARTY_ARTIFACTS` (`mutation/RunCatalog.java:1951`) names `kotlin-stdlib` and `kotlin-metadata-jvm`,
  and `plantClassPath` leaves both out for every component. But `frontend/kotlin` compiles against both:
  - its build declares `implementation(libs.kotlin.metadata.jvm)`;
  - its main sources import `kotlin.Metadata` (in `kotlin-stdlib`) and `kotlin.metadata.*` / `kotlin.metadata.jvm.*` (in
    `kotlin-metadata-jvm`).
- **What happens.** Take the install this change is for: the lifter reads `frontend/kotlin` (M6-T1c), so the install holds
  `kotlin-0.1.0.jar` and `kotlin-metadata-jvm-2.4.20.jar`. There, the unpatched `kotlin` module does not compile in `plant`:
  `MetadataAnnotation.java:6: package kotlin does not exist`.
  - So every `component = "kotlin"` entry stops at "the unpatched module kotlin does not build" (`RunCatalog.java:2266`): a harness
    error, exit 2. This holds for `--check-planting`, `--check-patches` and runs alike.
  - It is the same stop that this task repairs for `lift`, now for the next component. M6-F6's acceptance (`bin/achates mutate
    --check-planting --one-per-path --tier quick` over its three or more `kotlin` entries) cannot pass.
  - On today's `main` install, which has no `kotlin` jar, a `kotlin` plant stops even earlier ("0 jars of the module kotlin"). The
    defect shows on exactly the install that the request names as the reason for the change.
- **No other component gains from leaving the two out.** `kotlin-metadata-jvm` is not even in the 38-jar inventory that the request
  measured. Its only consumer in the build is `frontend/kotlin` itself. L2 shows that the lifter's 148 classes are byte-identical with
  or without these two jars.
- **The texts it breaks.** `docs/notes/mutation.md`, "Java patches":
  - "A planted bug in a trusted Java component (`lift`, `structure`, `own`, `emit`, `kotlin`, `ir`) is a patch of that module's source";
  - "The build": "All main sources of the module are compiled ..." and "The control of a component is built by the same path from
    the unpatched sources ... Each suite an entry names must pass on it first";
  - and the request's own claim, "the scratch module compiles against the installed CLI's other project jars".

  The sentence "except the module's own jar and the Kotlin ones" agrees with the component list only if "the Kotlin ones" are the
  Kotlin compiler's jars, which no planted module compiles against. They are not the libraries a planted module declares.
- **Fixture.** `tests/fixtures/review/M6-flake7/` checks K1 and K2, both red on the branch:
  - K0 is ok: `frontend/kotlin`, unpatched, compiles in memory, by the branch's own `compileMemory`, against the install's other jars
    less the five compiler jars.
  - K1 FAIL: it does not compile against `plantClassPath(install, kotlin-0.1.0.jar)`, with the diagnostic above.
  - K2 FAIL: K1 failed, so there is no rebuilt jar to check against the installed one.
  - Under the `repair` plant, K1 compiles and K2 holds: the rebuilt jar has the installed jar's entries. The installed kotlin jar's
    classes equal the Gradle-built `frontend/kotlin/build/libs/kotlin-0.1.0.jar`.
- **Repair.**
  - Leave out only the Kotlin compiler's jars: `kotlin-build-tools-api`, `kotlin-compiler-embeddable`, `kotlin-daemon-embeddable`,
    `kotlin-reflect`, `kotlin-script-runtime`, by exact id and numeric version as now. Keep `kotlin-stdlib` and
    `kotlin-metadata-jvm` on the class path. (Keeping them only for `component = "kotlin"` also satisfies the set, which pins neither
    jar for the other components.)
  - Change the self-test's expected class path to match, and give it a planted `kotlin` case: own jar left out, `kotlin-stdlib` and
    `kotlin-metadata-jvm` kept.
  - In `docs/notes/mutation.md`, "The build", replace "the Kotlin ones" with the jars it leaves out, and say why `kotlin-stdlib` and
    `kotlin-metadata-jvm` stay.
  - The set's `repair` plant is the first of these repairs; it passes L1, L2, K0, K1, K2 and N1-N4.

### Fixtures filed

`tests/fixtures/review/M6-flake7/`: `run.sh`, `reads`, `README.md`, `tools/Cp7.java`, `tools/KotlinFlags7.java`, `tools/plant7.py`.
No file carries the fixture marker.
- **Cost.** About 20 s wall and 25 CPU s alone. It has no wall-clock check, so it stays out of `TIMED_REVIEW_SETS`.
- **`--prove-reads`.** `bash scripts/gate.sh --prove-reads M6-flake7` runs the set in a world with only what it declares and prints
  the same lines as in the checkout. Its "FAILED" is the set's own K1/K2 red.
- **On the branch:**
  - N1-N5, L1, L2 and K0 are ok; K1 and K2 FAIL (F1).
  - The plants are red where they should be: `prefix` at N2, N4, N5 and L1 (`KotlinFlags7.java:4: package achates.kotlin does not
    exist`, the stop M6-T1c recorded); `own-kept` at N1.

### What I tried that did not break the change
- **Request items 1-5, by name** (N1-N4), for planted `lift`, `kotlin`, `own` and `ir` over main's 38 jars plus `kotlin-0.1.0.jar` and
  `kotlin-metadata-jvm`. They all hold:
  - the own jar is left out; `kotlin-0.1.0.jar`, `kotlinx-coroutines-core-jvm` and every other non-Kotlin jar stay; the five
    compiler jars are left out;
  - the forms: `kotlin-1.0.0.jar` and `kotlin-reader-0.1.0.jar` are kept, `kotlin-compiler-embeddable-jvm-2.4.20.jar` is kept as
    another id, `kotlin-compiler-embeddable-2.5.0.jar` is left out.
- **Item 5.** The self-test's own check passes on the branch (N5) and fails on the former prefix predicate (`prefix` plant), with the
  builder's message.
- **M6-T1c's own sources.** `git archive M6-T1c` gave `frontend/{ir,kotlin,lift}` in a scratch directory under `build/`, not filed.
  M6-T1c's `KotlinFlags` lifter compiles with `-Xlint:all -Werror` against ir, kotlin, ASM and Jackson without `kotlin-metadata-jvm`
  and `kotlin-stdlib`. Its class files are identical to those built with the two jars. So the change repairs the stop M6-T1c
  recorded. L1 and L2 file the same shape against this tree's lifter.
- **Shadowing.** `kotlin-0.1.0.jar` holds only `achates/kotlin/*` and its manifest, so its new place in `classPathEntries`'
  first-wins map shadows no class of a later jar.

The task is untrusted (`mutation/`), so no affected deep follows an approval. Next: a builder repairs F1, and round 2 follows the
branch's next lane-T gate.

## Round 2 request (builder, 2026-10-21, lane L2, cores 9,11)

Review `main...M6-flake7`, which now ends in the repair `19c857c5d`. It implements the same text as before:
PLAN §9.5 and `docs/notes/mutation.md`, "Java patches" and "The build". Round 1 above is kept as it stands.

**F1 (the predicate leaves out `kotlin-stdlib` and `kotlin-metadata-jvm`, which `frontend/kotlin` compiles against): repaired at
`19c857c5d`.** The repair is the review's second option (keep the two for `component = "kotlin"` alone), as the review states it:
- Only Kotlin's compiler jars are left out for every module, by exact artifact id and numeric version, never by the prefix `kotlin-`:
  `kotlin-build-tools-api`, `kotlin-compiler-embeddable`, `kotlin-daemon-embeddable`, `kotlin-reflect`, `kotlin-script-runtime`.
  `KOTLIN_THIRD_PARTY_ARTIFACTS` still names the seven third-party Kotlin ids (`isThirdPartyKotlinJar`, now on the shared `isArtifactJar`).
- `DECLARED_KOTLIN_LIBRARIES` (`mutation/RunCatalog.java`) lists the libraries a planted module compiles against: `kotlin` ->
  `kotlin-metadata-jvm`, `kotlin-stdlib`. `plantClassPath(jars, own)` keeps those for that module (read from the name of `own`) and
  still omits the module's own jar. Every other module's class path is what the lane-T gate on `5297d44ea` ran.
- The option for `kotlin` alone, rather than for every module, is also what lets the set go green unedited: its `repair` plant edits
  the text of `KOTLIN_THIRD_PARTY_ARTIFACTS`, and the same anchors (`prefix`, `own-kept`) stay once each.
- The self-test `plantClassPathChecks` has the planted `kotlin` case (own jar left out; `kotlin-stdlib`, `kotlin-metadata-jvm` kept;
  the five compiler jars left out) beside the planted `lift` case (all seven left out), over an install that also holds the project jar
  `kotlin-reader-0.1.0.jar`, which the bare prefix would drop.
- `docs/notes/mutation.md`, "The build": "the Kotlin ones" is replaced by the seven ids, the rule for the compiler's five, and why
  `kotlin-stdlib` and `kotlin-metadata-jvm` stay for the module `kotlin`.

**The evidence** (`docs/notes/m6-flake7.md`, "Round 1's finding F1, repaired"; `docs/runs/M6.md`):
- Your set, unedited: `bash tests/fixtures/review/M6-flake7/run.sh .` exits 0, W10.1 s. N1-N5, L1, L2 and K0-K2 are ok on the branch
  (K1 and K2 were the two red ones); `prefix` is red at N2, N4, N5 and L1; `own-kept` is red at N1; `repair` passes L1, L2, K0-K2, N1-N4.
- The mutation module's tests, `:frontend:cli:test --tests 'achates.cli.Mutat*Test'`: exit 0. Item 11's Gradle command before the commit:
  exit 0, quiet, no M6-flake3 stop.
- `mutate --check-planting --tier quick --targets lift` over the 48 lift entries: 47 ok, none stopped by a failing unpatched lift
  module; `lift-cf2-name-only` alone FAILED, the standing harness error, unchanged and counted (owner: the person, `STATUS.md`).
- There is no `component = "kotlin"` entry in the catalog yet (M6-F6 adds them), so the `kotlin` rule is checked by the self-test and
  by your K0-K2.

**Not done on this lane:** no `make gate`. The branch's gate is `5297d44ea`'s (`total ok`, above); the repair changes
`mutation/RunCatalog.java` and its self-test, so the next lane-T gate comes first, and then this round. The task is untrusted
(`mutation/`), so no affected deep follows an approval.

## The branch's gate before round 2 (builder, 2026-10-22, lane T, cores 0,2,4,6)

One `make gate` on lane T (nproc 4, cpuset `0,2,4,6`, Q4/1, 7 GiB; nothing else
timed beside it) on commit `3cd634467` (the repair `19c857c5d` and this
request `720280d7f`, with `main` `f6977ba1e` merged conflict-free; the commit
that records the gate adds only documents and `STATUS.md`): **`total ok`, exit
0.** All 145 check rows / 122 review sets ok (25 memoized), among them your
`review/M6-flake7` (W20.0 s, judged 13.0 s: ok) and the mutation runner
self-test with its planted `kotlin` case. W671.0 s (budget 600 s, limit
1800 s); raw C1966.0 CPU s, f1.03, judged 1903.2/2400 CPU s: the wall passed
the budget, the judged CPU stayed within its share, with no failed row, cap
failure, cancellation, wall-limit end or rerun. The table is
`docs/notes/m6-flake7-gate2/table.txt`; the run record is
`docs/notes/m6-flake7.md`, "The gate on lane T before round 2". The gate that
round 1 read (`5297d44ea`) predated the repair; this one follows it, so round 2
can begin.

## Round 2 (reviewer, 2026-10-22, lane S2, cores 16-19, on `189365221`): approved

**The preconditions hold.**
- The request for this round is committed at `720280d7f`, and the file's first line was `status: requested`.
- The builder's lane-T gate is recorded green after it: one `make gate` on `3cd634467` (the repair `19c857c5d` and the request, with
  `main` `f6977ba1e` merged), `total ok`, exit 0, 145 rows / 122 sets ok, `review/M6-flake7` among them. The wall was over the budget
  only (judged 1903.2 of 2400 CPU s). The table is `docs/notes/m6-flake7-gate2/table.txt`.
- `189365221` adds only documents and `STATUS.md`.
- Round 1 above is kept as it stands.

**The property** is round 1's. RunCatalog's `plant` compiles all the main sources of `frontend/<component>`, for each component a
java-patch may name, against the jars of the CLI's install except the module's own jar and the third-party Kotlin jars. The control
of each component is built by that path and must reproduce the installed jar. The round's text, `docs/notes/mutation.md`, "The build",
now names the jars: the compiler's five are left out for every module, and `kotlin-metadata-jvm` and `kotlin-stdlib` stay for the
module `kotlin` alone.

### F1, read against its statement: repaired

- **Repaired at `19c857c5d`, by the statement's second option.** `KOTLIN_THIRD_PARTY_ARTIFACTS` still names the seven ids, matched by
  exact id and numeric version (`isArtifactJar`). `plantClassPath` keeps a module's `DECLARED_KOTLIN_LIBRARIES`, and only `kotlin`
  has any (`kotlin-metadata-jvm`, `kotlin-stdlib`). So the five compiler jars are left out for every module, and the two libraries
  stay for `kotlin`.
- **The self-test** (`plantClassPathChecks`) has the planted `kotlin` case: own jar left out, the two kept, the five left out. It sits
  beside the `lift` case, which leaves out all seven. Its install also holds `kotlin-reader-0.1.0.jar`, which the bare prefix would drop.
- **`docs/notes/mutation.md`, "The build"** replaces "the Kotlin ones" with the seven ids, says the five are left out for every module,
  and says why the two stay for `kotlin`.
- **The set:** K1 and K2, round 1's two red checks, are ok on the branch. The new `no-declared` plant puts F1 back, and K1 goes red
  again with round 1's diagnostic (`MetadataAnnotation.java:6: package kotlin does not exist`).

### No new finding

### Fixtures filed

`tests/fixtures/review/M6-flake7/` is updated: `run.sh`, `reads`, `README.md`, `tools/Cp7.java`, `tools/plant7.py`. No file carries
the fixture marker. The new checks:
- **N6** pins the round's text, one check each for planted `lift`, `kotlin`, `own` and `ir`: `kotlin-stdlib` and `kotlin-metadata-jvm`
  are kept for `kotlin` and left out for the others.
- **C1** runs on the branch only. For `ir`, `lift`, `structure`, `own` and `emit`, the unpatched module compiles against its planted
  class path, and its rebuilt jar has the installed jar's entries (`requireInstalledEntries`). K1 and K2 are the same check for
  `kotlin`.
- **The `no-declared` plant** empties `DECLARED_KOTLIN_LIBRARIES`. It is red at K1, K2, N5 and N6 for `kotlin`.
- **The `repair` plant** is round 1's first option (keep the two for every module). It now passes L1, L2, K0-K2, N1-N4 and N6 for
  `kotlin`, and is red at N5 and at N6 for `lift`, `own` and `ir`.

On the branch every check is ok: N1-N6, L1, L2, K0-K2, C1. Every plant is red where it should be.
- **Cost:** about 25 s wall and 33 CPU s alone. There is no wall-clock check, so the set stays out of `TIMED_REVIEW_SETS`.
- **`--prove-reads`:** `reads` adds the main sources of `ir`, `structure`, `own` and `emit`. `bash scripts/gate.sh --prove-reads
  M6-flake7` reports "passes with only what it declares", with the same lines as in the checkout.

### What I tried that did not break the change

All of these ran as scratch under `build/rv-flake7-r2/` and are not filed. Each used the branch's `plantClassPath`, `compileMemory`,
`writeMemoryJar` and `requireInstalledEntries`.
- **Gradle's own jars.** The install was this checkout's, plus Gradle's `frontend/kotlin/build/libs/kotlin-0.1.0.jar` and
  `kotlin-metadata-jvm-2.4.20.jar`. All six controls compile and equal the Gradle-built jars: `kotlin` 6 classes, `ir` 122, `lift`
  147, `structure` 11, `own` 53, `emit` 58.
- **M6-T1c's tree** (`a36772c7f`). Its six modules' main sources came from `git archive`. Each jar was built by javac with the build's
  options against its Gradle compile class path. All six controls compile and reproduce their jars, including the lifter with
  `KotlinFlags` (148 classes), which reads `achates.kotlin`.
- **`RunCatalog.plant` itself.** The scratch root held the install, Gradle's kotlin jar and the metadata jar, with `frozen` null.
  - `plant("kotlin", null)`: ok. Its rebuilt jar equals the Gradle jar.
  - M6-F6's six kotlin patches (`5b713fdee`, `mutation/patches/kotlin-*.patch`): each plants `ok` and changes only `MetadataFacts`
    classes. So M6-F6's `kotlin` entries reach their suites once an install holds `kotlin-0.1.0.jar`.
- **Gradle's compile class paths agree with the rule.**
  - Only `frontend/kotlin` declares a Kotlin library.
  - M6-T1c's `lift` takes `:frontend:kotlin` by `implementation`, and that module's `kotlin-metadata-jvm` is `implementation` too. So
    `lift`'s Gradle compile class path holds neither library, as the planted one does not.
  - `annotations-13.0` stays for every module, as before the change.
- **Shadowing.** In the install, only `kotlin-stdlib`, `kotlin-reflect` and `kotlin-script-runtime` hold `kotlin/**` classes, and the
  last two are left out. `kotlin-metadata-jvm` holds only `kotlin/metadata/**`, and no class of it is in the stdlib. So on the
  `kotlin` class path no class name comes from two jars, and the first-wins order changes nothing.
- **The module read from `own`'s name.** `plant` picks `own` as `<component>-<digit>….jar`, so the name `plantClassPath` reads is the
  component. The self-test's `kotlin-reader-0.1.0.jar` is not `kotlin`.
- **`main` since the gate** (`b527281c6`, C1-S4-f1). `git merge-tree` reports no conflict. It changes nothing that the class path or
  this set reads (`frontend/evidence` and one line of `mutation/catalog.toml`).

The task is untrusted (`mutation/`), so no affected deep follows this approval. Next: `ops/finish M6-flake7`.
