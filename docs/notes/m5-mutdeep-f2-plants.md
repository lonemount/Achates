# M5-mutdeep-f2: every plant on the branch's bytes (architect, 2026-10-14)

The evidence for the note to the fourth amendment in `plan/M5-tasks.md` (decision "M5-mutdeep-f2, step 1, the plants
on the branch's bytes"). The builder stopped at I5's row S1 (`8a88acd6`, `STATUS.md` "Needs a human"): its plant, "the
unused parameter removed" from `mutation/NativeDomain.java`, was already committed at `ca3d3146`. Read on the head
`8a88acd6`; merge base `e9e38f2b`; `main` not merged. Probes of seconds beneath `build/`; no Gradle run in the checkout.

## 1. The probe: what the pinned Gradle and javac print for each kind of plant

`docs/notes/m5-mutdeep-f2-plants/probe.sh <new directory beneath build/>` builds a private project with Gradle 8.10 (the
wrapper's distribution, a private Gradle home, `org.gradle.caching=true`, the local build cache only). It has a
`java-library` jar, an `installDist` (a `Sync` of the jar) and a cacheable task, `consume`, that stands for a `Test` task
with R1's three kinds of input: a directory declared whole, the install by its task, and the class path (the test
runtime class path, with Gradle's class-path normalizer). Output: `probe.out` beside it. Run 2026-10-14 03:15 UTC, load
0.25, from a cold Gradle home: 13.2 s wall, exit 0. A scratch outside `build/`, or one that exists, is refused (exit 2).

| kind of plant (the row it stands for) | what the probe printed | so |
|---|---|---|
| javac alone: a comment's byte changed in place | the class bytes equal | S7 as written moves no class byte |
| javac alone: a comment line inserted above the code | the class bytes differ (the line table) | S7's plant on the head |
| a line added to a file of a directory declared whole (S1, S2, S4, S5, S9) | `consume` executed | step 3 |
| the same, restored | `consume FROM-CACHE` | step 4 |
| the install removed (S6 (a)) | `installDist` executed, `consume UP-TO-DATE`, the jar equal to the baseline's | S6's lines |
| a byte of the installed jar changed (S6 (b)) | `installDist` executed, `consume UP-TO-DATE`, the jar restored | S6's lines |
| a comment's byte in a main source in place (S7 as written) | `compileJava` executed; `jar`, `installDist`, `consume` `UP-TO-DATE` | S7 as written cannot show the test executing |
| a comment line inserted in a main source (S7 on the head) | `compileJava`, `jar`, `installDist`, `consume` executed | step 3 |
| the same, restored | `compileJava FROM-CACHE`; `jar`, `installDist`, `consume` executed; the jar differs from the baseline's | Gradle 8.10 writes each file's time into the jar; step 4 executes |
| a byte of a test resource in place (S8) | `processTestResources` and `consume` executed | step 3 |
| the same, restored | `processTestResources` executed, `consume FROM-CACHE` | step 4 |

The same reuse of a restored input is on record for this checkout's own build: `docs/runs/M5.md`, the row "Restore
identical ScalarType.java, same command" (`FROM-CACHE` under the original key).

## 2. Readings of the head

- `mutation/NativeDomain.java` (SHA-256 `a62cf740…a487`): `descriptors(Path scratch, boolean tmp)` (line 88) and its call
  (line 155) use both parameters. No unused parameter exists to remove. The file ends `}\n`.
- `frontend/cli/build.gradle.kts`: R1 in place of R0 (`git diff e9e38f2b..HEAD`), as approved.
- `build-logic/src/main/java/achates/convention/JavaModulePlugin.java`, lines 58 to 63: unless `-Pachates.t0=true`, `test`
  depends on `gateTest`. So `./gradlew :frontend:cli:test --tests <class>` also runs `gateTest` unfiltered and prints its
  line. No setting of the build changes Gradle 8.10's jar timestamps (no `preserveFileTimestamps` anywhere).
- `mutation/brackets.tsv` (`fc46af72…142d`): its first line is a comment, and `References.declaration` skips a line that
  starts with `#` (line 37). `MutationReferencesTest` and `MutationKeepShapeTest` read the file; no gate-tagged test does.
- `MutationDomainTest` (fast) compiles `mutation/NativeDomain.java`, `DomainProbe.java`, `DomainLines.java` and
  `DomainPlatform.java` from the checkout.
- `MutationHitsTest`'s gate-tagged case reads `conformance/cases/` through the harness by operation name (`iadd`); the
  self-test takes only `*.case` (`RunCatalog.java`, its structural checks). 124 case files.
- The recorded Lake reports (`frontend/cli/src/test/resources/achates/cli/`, one directory): `cases.tsv` names each
  report with its exit and kind. `unknown.log` is `an unrecognized Lake report` (exit 1, L2), read by
  `LeanBuildFailureTest` through the class path and by the self-test at its source path.
- The patches: no test of the module opened the checkout's `mutation/patches/` in T1 (`stage14-T1-opens.tsv.gz`: 34 opens
  of patches, all of a stand-in checkout beneath `/tmp`). The first by name is `emit-call-no-writeback-this.patch`.
- `frontend/cli/src/main/java/achates/cli/MutateCommand.java` (`676c61db…01eb`): f2's class, outside every nest of
  `mutation/nests.txt` and outside M (`EvidenceJudge`'s `run`, `read`, `write`). Line 1 is its `package` line.
- T's store: `mutation/test-reads.sh` passes `--store` from its own `ACHATES_CACHE` (and `ACHATES_CACHE_BELOW` when set),
  never the test JVM's; `TestReads.kind` judges a row by its real path. A refused open has a real path in T's rows (T1:
  7,812 refused rows, each with one).
- T has no module cases yet (I6 owes them): no test of the module names `TestReads`.
- Item 7: `References.java`:141 stops on a declared bracketing method absent from the CLI jar ("missing bracket
  methods"); `MutationReferencesTest`'s `declarationApiOrderIdentityAndTargetOwnerShapesFailClosed` holds the class (a
  declaration naming `other/MutationCalls.operation`). The builder's item 7 record: four caller invokes allowed, none
  refused. P40's "3 and 7" and "3 and 6" are `refs15.py`'s output at round 15 (`m5-mutdeep-f2-r15/probes15.out`, lines
  18 and 19), before items 4 and 5 and without a declaration.
- Item 12's B8 plant changes `"did not finish"` to `"did not finish!"` in `EvidenceJudge`; the string is at
  `EvidenceJudge.java`:410. No case of the module or the self-test holds B8 yet (no `did not finish!` in either).
- K5: the catalogue's first `replace-def` entry caught by conformance is `rt-ishl-mask6`; its target is in
  `lean/AchatesExec/Java/Prim.lean` (`ishl`, line 86). `mutation/catalog.toml` equals the merge base's, and has not
  changed since `dd54dd5c` (round 11), so P28's first entry of each form stands.
- Item 15, `scripts/gate.sh` sourced with a private `ACHATES_CACHE` (P37's own rule from
  `m5-mutdeep-f2-r14/probes14.sh`, `memo`): the functions naming a path of the gate's store are `bg_begin cost_file
  cost_record install_cli memo_entry memo_path memo_step reads_loaded_state self_test step_cost`, the approved ten; the
  functions whose body names `/usr/bin/timeout` are `bg_begin step`, the approved two. `scripts/gate.sh` changed since
  round 14 (`7039a359` to `143a3850`, `main`'s), so P37's and P44's line counts are records.
- `mutation/gate-suite-lines.tsv`: eight lines (C6's "today there are eight").
- `docs/testing.md`, `docs/`, `bin/` and the real store's root `/cache/achates` exist (T1, T7, T8, S10, T3).
