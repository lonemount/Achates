# Review set M6-flake7 (rounds 1 and 2)

The reviewer's checks of `main...M6-flake7`: the class path of a planted Java module in `mutation/RunCatalog.java`
(`plantClassPath`, `isThirdPartyKotlinJar`; `docs/reviews/M6-flake7.md`).

**The property** (`docs/notes/mutation.md`, "Java patches" and "The build"; PLAN §9.5). RunCatalog's `plant` compiles all the main
sources of `frontend/<component>` for each component that a java-patch may name (`lift`, `structure`, `own`, `emit`, `kotlin`, `ir`).
It compiles them against the jars of the CLI's install, except the module's own jar and the third-party Kotlin jars. Since round 2
"The build" names them by artifact id and numeric version: the compiler's five are left out for every module, and `kotlin-metadata-jvm`
and `kotlin-stdlib` stay for the module `kotlin` alone. The control of a component is built by that same path from the unpatched
sources, and must reproduce the installed jar's entries (the nineteenth note's Δ1). So the class path keeps every jar that a planted
module compiles against, Achates' `kotlin-<v>.jar` among them, and leaves out the Kotlin compiler's jars.

`run.sh [<repo root>]` exits 0 when every check passes. It needs `java`, `javac`, `jar` and `python3`, plus the CLI's install, and
`kotlin-metadata-jvm` at `versions.toml`'s `metadata_jvm` pin. That jar comes from the install, else from a Gradle dependency cache,
where `frontend/kotlin`'s build put it. It takes about 25 s wall and 33 CPU s alone, with no wall-clock limit of its own.

| File | What it is |
|---|---|
| `run.sh` | Builds the set's install and the units. Runs Cp7 on the branch, then on the three plants. |
| `reads` | `cli`, `mutation`, the main sources of `frontend/{ir,lift,structure,own,emit,kotlin}`, `versions.toml` (`--prove-reads` gives the same lines as in the checkout) |
| `tools/Cp7.java` | The driver. It is compiled in RunCatalog's unnamed package, so it calls the branch's own `plantClassPath`, `classPathEntries`, `compileMemory`, `writeMemoryJar` and `requireInstalledEntries`, in `plant`'s order. |
| `tools/KotlinFlags7.java` | A probe class of the lifter that reads `achates.kotlin.MetadataFacts` the way M6-T1c's `KotlinFlags` does. It is not a fixture: no marker. |
| `tools/plant7.py` | Plants of RunCatalog: `prefix` (the former `kotlin-` predicate), `own-kept`, `repair` (round 1's first option for F1: the two libraries kept for every module) and `no-declared` (round 2: F1 again). |

**The set's install.** This is the checkout's install, plus what an install holds once the lifter reads `frontend/kotlin` (M6-T1c):
- `kotlin-<v>.jar`, built with `javac` from `frontend/kotlin` with the build's options, when the install has none. Its classes equal
  the Gradle jar's: this was checked against `frontend/kotlin/build/libs` on 2026-10-21.
- `kotlin-metadata-jvm-<pin>.jar`.

**The checks**
- **N1-N3** (one each for planted `lift`, `kotlin`, `own` and `ir`, over main's 38 jars plus those two):
  - N1: the module's own jar is left out.
  - N2: every other project jar stays, and so does every non-Kotlin third-party jar (`kotlinx-coroutines-core-jvm` among them).
  - N3: the Kotlin compiler's jars are left out: `kotlin-build-tools-api`, `kotlin-compiler-embeddable`, `kotlin-daemon-embeddable`,
    `kotlin-reflect` and `kotlin-script-runtime`.
- **N4:** the predicate reads an exact artifact id and a numeric version, never the bare prefix.
- **N5:** the self-test's own check passes.
- **N6** (round 2, one each for the four modules): `kotlin-stdlib` and `kotlin-metadata-jvm` are kept for `kotlin` and left out for the
  others, as "The build" now says.
- **L1:** `frontend/lift` plus the probe compiles in memory against the planted class path.
- **L2:** it gives the same classes, byte for byte, with `kotlin-stdlib` and `kotlin-metadata-jvm` on the class path as well.
- **K0:** `frontend/kotlin`, unpatched, compiles against the install's other jars less the Kotlin compiler's.
- **K1:** the same, against the planted class path.
- **K2:** the rebuilt jar has the installed jar's entries (`requireInstalledEntries`).
- **C1** (round 2, the branch only): K1 and K2 for each other component a java-patch may name (`ir`, `lift`, `structure`, `own`,
  `emit`): the unpatched module compiles against its planted class path, and its rebuilt jar has the installed jar's entries.

**Round 1 (2026-10-21):** red on the branch at K1 and K2. This is F1 in `docs/reviews/M6-flake7.md`.
- K1 fails with `MetadataAnnotation.java:6: package kotlin does not exist`. The predicate leaves out `kotlin-stdlib` (`kotlin.Metadata`)
  and `kotlin-metadata-jvm` (`kotlin.metadata.*`). Those are the jars the `kotlin` module compiles against, so the control of every
  `component = "kotlin"` entry is a harness stop ("the unpatched module kotlin does not build").
- Every other check passes on the branch.
- The plants:
  - `prefix` is red at N2, N4, N5 and L1 (`KotlinFlags7.java:4: package achates.kotlin does not exist`).
  - `own-kept` is red at N1.
  - `repair` passes L1, L2, K0, K1, K2 and N1-N4. Its N5 is red, because the self-test pins `kotlin-stdlib` as left out; the repair
    changes that check.

**Round 2 (2026-10-22, on `189365221`):** all ok on the branch (N1-N6, L1, L2, K0-K2, C1). F1's repair (`19c857c5d`) turned K1 and K2
green.
- The plants:
  - `prefix` is red at N2, N4, N5 and L1, as before.
  - `own-kept` is red at N1.
  - `repair` (now the review's first option) passes L1, L2, K0-K2, N1-N4 and N6 for `kotlin`. It is red at N5 and at N6 for `lift`,
    `own` and `ir`, because the text keeps the two libraries for `kotlin` alone.
  - `no-declared` empties `DECLARED_KOTLIN_LIBRARIES`, which is round 1's F1 again. It is red at K1 (`MetadataAnnotation.java:6:
    package kotlin does not exist`), K2, N5 and N6 for `kotlin`; K0, L1, N4 and N6 for `lift` pass.
- `bash scripts/gate.sh --prove-reads M6-flake7`: "passes with only what it declares", with the same lines as in the checkout.
