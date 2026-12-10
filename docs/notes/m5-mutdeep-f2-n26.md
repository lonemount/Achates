# M5-mutdeep-f2: the twenty-sixth note's sweep (a negative case's script literal and the two source scanners)

Architect, 2026-10-16, on `af2282cf` (the builder's stop record on
`b633dea5`; merge base `a8f36156`). The form is in `plan/M5-tasks.md`,
the twenty-sixth note to the fourth amendment (Э1). The decision is
"M5-mutdeep-f2, step 5, a negative case's script literal read as a build
dependency". This note says what the probe reads and what it printed.

## The probe

`m5-mutdeep-f2-n26/probe.sh`, from the checkout's root:

```text
env -i PATH=/usr/bin:/bin bash docs/notes/m5-mutdeep-f2-n26/probe.sh > docs/notes/m5-mutdeep-f2-n26/probe.out
```

It takes two trees from git's objects: A, the merge base, and B, `HEAD`.
Each holds the scanned roots, `scripts/` and `tests/fixtures/review/M3-T13a`,
and is a git repository of its own, in a new scratch beneath `/var/tmp`.
The probe removes the scratch at its end.

1. It lists the names that the two scanners' one pattern finds outside a
   comment, on each side, each against its own `scripts/`. The pattern is
   the `mapfile` of `tools/memo-inputs.sh` and `scripts/gate.sh`'s
   `named_scripts`, word for word. For B's new names it also gives the
   file and line that names each.
2. It computes the plant's word by Э1's rule:
   - the names of A that exist in B;
   - less the names `memo-inputs.sh` pins (its `for p in ...` list);
   - less those that B's `GateListing.family` puts in a family as
     `bash <name>`. It reads `family` through `Families.java`, which is
     compiled with the three units that `MutationGateListingTest` compiles.
     It runs two controls: `scripts/gen-step.sh`, which is in S, and B's
     absent name.

   Any result but exactly one word is a stop.
3. R is B with that word in place of the literal at
   `MutationGateListingTest.java`:69. The probe runs B's `memo-inputs.sh`,
   unchanged, five times:
   - on B;
   - on R;
   - on R with build-logic naming an absent script, (p1);
   - on R with build-logic joining the pinned name from parts, (p2);
   - on (p2) with the pinned name as the word.
4. It computes `gate.sh`'s two left-out lists on B and on R: the Gradle
   steps' key (`gradle_left_out`) and the install's (`install_left_out`).
   It sources `gate.sh` as `memo-inputs.sh` does.

It starts no CLI and no Gradle and names no store. It took 1.3 s, exit 0,
once in its committed form.

## What it printed (`m5-mutdeep-f2-n26/probe.out`)

- **The names.**
  - On A there are two, both present: `fetch-sv-benchmarks.sh`
    (`Adapter.java`'s message) and `jar-complete.sh` (build-logic's
    `VerifyClasses`).
  - On B there are eleven. The nine new with f2 are named by:
    - `GateListing.java`:127 to 140, the family table;
    - `K0Cases.java`'s stand-in;
    - `MutationChangedPathsTest.java`:44;
    - `MutationGateListingTest.java`:32 and :69.
  - Of B's names, only `scripts/other.sh` (:69) is absent.
- **The rule's word.**
  - Pinned: `scripts/jar-complete.sh`.
  - Both of A's names are in no family. The control `gen-step.sh` is in
    `S`.
  - The rule gives `scripts/fetch-sv-benchmarks.sh`, exactly one.
- **R against B.** R names B's names less `scripts/other.sh`, and nothing
  new.
- **`memo-inputs.sh` on each tree.**

  | tree | exit | what it printed |
  |---|---|---|
  | B | 1 | `FAIL scripts/other.sh is named by a build file and does not exist` (the gate's red) |
  | R | 0 | all ok |
  | R + (p1) | 1 | the absent name red; the pin and both key rows for `jar-complete.sh` red |
  | R + (p2) | 1 | the pin red; both key rows red |
  | (p2), the pinned name as the word | 0 | the test's literal holds the pin green while build-logic no longer names the script. This is why the rule excludes a pinned name. |
- **`gate.sh`'s lists.** The Gradle list (50 lines) and the install list
  (48 lines) are equal on B and on R.
  - `keep_named` replaces `scripts/` with the tree's paths beneath it, less
    the named files. A named file that does not exist matches no path.
  - So `gate.sh` does nothing with an absent name. Only `memo-inputs.sh`'s
    check 8 requires that a named script exists.
  - These counts are for the probe's partial trees. A first form of the
    probe on the whole checkout gave 154 and 68 lines, equal with and
    without the literal.

## The rest of the sweep (read, not probed)

- **`gate.sh`'s other source scan.** `_gradle_left_out` scans for the
  review sets that a source names. It keeps a named set in the Gradle
  key and has no existence check.
  - f2 adds `review/M5-mutdeep-f2`, which exists.
  - f2 also adds `review/M5-mutdeep-f2-K5` (`KPlants.java`:10), a plant's
    path that K5 writes in its own scratch tree. It is absent here, so the
    scan never iterates it and it has no effect. `main`'s
    `CoverageTest.java`:113 names the absent `review/T` the same way.
- **`review/M3-T12`'s scans** read environment and property names in
  `frontend/deepverdict` and the CLI's tests, not paths. They passed in
  the gate.
- No other script or review set greps these sources.
- **The eight new names that exist** are now in both memo keys, so a
  change to any of those scripts reruns the Gradle steps and the install.
  That is the safe direction, a key that holds more. Check 8 passed each
  of them in the gate.
- **What reads `MutationGateListingTest.java`:**
  - the CLI module tests: the hook's `make t0` (it is tagged `fast`), I6,
    the T series and the S rows' Gradle runs;
  - the gate's Gradle steps;
  - `review/M3-T13a`'s check 8, whose `reads` declares `frontend`, so the
    set's key moves;
  - K (b)'s path list, which has named the file since `fd6d132d`.

  It is in no jar: `installDist` does not compile `src/test`, and
  `_install_left_out` leaves it out. No product command reads it.
  RunCatalog compiles mutant modules from main sources and refuses a test
  patch (`RunCatalog.java`:3558, a self-test check).
