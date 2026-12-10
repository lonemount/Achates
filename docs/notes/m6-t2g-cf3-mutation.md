# M6-T2g builder, step (1): CF3 scope mutant

2026-10-20, lane S1: cpuset 12–15, CPU quota 4 cores. The prerequisite
reviewer handoff `ed9f429fe` was committed at HEAD before this step began.
This is the builder's patch repair, before the ordered reviewer, trusted
merge and reviewer steps. The task remains in progress until those steps
and lane-T validation finish.

## The defect and its current sites

The unchanged catalog entry `lift-cf3-checks-used-classes-only` says CF3's
checks run only on classes an entry uses, allowing an unused bad class
on the analysed class path. The old patch changed `World.index` and
`World.classFile`, but `PathIndex.inspect` now reads every candidate first
through `ClassFiles.reader`. That earlier check made the old patch inert
for directory and jar class paths (reviewer's F1).

The patch now also replaces `PathIndex.inspect`'s shared-reader call and
its decided-failure handler with a raw ASM `ClassReader` header read.
The CP1/CP4/P2k branches and their order stay in the planted source.
The existing `World` hunks remain necessary: `World.index` also reads
every analysed class, including in-memory classes, and must parse with
raw ASM during indexing for this mutant. Outside indexing, a cached
class is checked through `ClassFiles.reader`; a newly requested class
still uses `ClassFiles.parse`. Thus entry and callee classes retain the
checks while an unused class can escape them.

No trusted source, catalog entry, fixture, verdict, budget or cap changed.
Only the mutation patch and handoff records changed.

## Checks

- `git apply --check` for every `mutation/patches/*.patch`: 103 patches,
  zero failures. The rebased patch applies without offsets.
- `bin/achates mutate --check-planting --tier quick --targets lift --only
  lift-cf3-checks-used-classes-only --keep`: exit 0, snapshot
  `2c86be1bdda21ef8c886970b9116e4401b0d665cefbf602a4f8a61001b195382`.
  The entry's apply/compile/dump phase took 21.4 s and reported:

  ```text
  not applicable: step=apply/compile/dump status=not applicable: applies, compiles, changed 0
  ```

  This is the active fixture dump comparison, not a claim that the bug
  is unplantable. The unchanged catalog explicitly says no fixture
  holds the case. After the preflight, only the patch's hunk line
  numbers were refreshed; applying the final patch to copies and `cmp`
  confirmed both resulting Java sources byte-identical to the sources
  compiled by that preflight.
- A focused Java 21/ASM probe generated version-52 `p.Bad` with two
  `public static x:I` fields and `h()I` returning 1. Valid `p.Entry`
  has `h()I` returning 1 and `g()I` calling `p.Bad.h()I`. Each row ran
  with directory and in-memory class paths, closure enabled, through
  `Lifter.liftBlocks`, against the installed control and the preflight's
  retained mutant install. All twelve assertions passed:

  | Entry | Control (both class paths) | Mutant (both class paths) |
  |---|---|---|
  | `p.Entry#h()I` (bad class unused) | stops CF2 duplicate field | runs |
  | `p.Entry#g()I` (bad callee) | stops CF2 duplicate field | stops CF2 duplicate field |
  | `p.Bad#h()I` (bad entry) | stops CF2 duplicate field | stops CF2 duplicate field |

  The probe was compiled with `javac` before execution: source launch
  adds `--add-modules=ALL-DEFAULT`, which this branch's JVM verifier
  rejects. The initial source-launch attempt stopped for that reason;
  compiled execution supplied no extra JVM argument. Probe and logs:
  `build/m6-t2g-step1/Cf3ScopeProbe.java`, `probe-{control,mutant}.log`.
- Required foreground `./gradlew -q -Pachates.t0=true test
  :frontend:cli:installDist`: PASS, exit 0, 283.720 s wall. CLI reports:
  525 tests, zero failures/errors; `MutationNativeTraceTest` 60/60 pass
  (75.893 s). No additional native-trace flake occurrence.
- First explicit `make t0`: exit 2 at its fixed wall-clock limit,
  while the CLI tests were still making progress. Its final table:

  ```text
  content hash of the checkout                 ok                  2.4
  lake build AchatesExec                       ok                  0.1
  gradle test (excluding deep, gate)           OVER LIMIT        174.0 / 174.0
  total FAILED, wall-clock limit wall=180.1 limit=180 C=294.2 f=1.00 judged=294.2 Q=4/1 S=240.0 tier=t0 host-load=2.81
  ```

  The patch's hunk locations were refreshed after the first root build
  began. Mutation patch bytes are declared CLI-test inputs, so that
  earlier pass did not warm the final input. The table's process CPU
  and successive test subprocesses showed progress, with no reported
  assertion failure. The root Gradle command was completed again
  against the final bytes before retrying T0, as the lane instruction
  requires; no budget or hook was bypassed.
- Final-byte foreground root command: PASS, exit 0, 274.671 s wall;
  CLI 525 tests, zero failures/errors, native-trace 60/60 pass
  (74.762 s). No additional native-trace flake occurrence.
- Explicit `make t0` retry: PASS, exit 0; retry-start 1-minute load 2.15.
  The normal commit hook still enforces T0. Final table:

  ```text
  content hash of the checkout                 ok                  2.4
  gradle test (excluding deep, gate)           ok                  0.8
  install the achates command                  ok                  2.4
  achates fixtures lint                        ok                  0.6
  achates fixtures build (--affected)          ok                  0.7
  achates fixtures list                        ok                  0.8
  golden IR and Lean of the fixtures (--affected) ok                  0.7
  lake build AchatesExec                       ok                  0.1
  achates diff --affected --profile smoke      ok                  0.7
  total ok wall=14.2 budget=60 limit=180.0 C=17.4 f=1.00 judged=17.4 Q=4/1 S=240.0
  ```

All commands ran in the foreground. Logs are under
`build/m6-t2g-step1/`; scratch mutant sources and install are under
`/tmp/achates-mutants-12388073250734589528/`.

## Handoff

Step (2) is the reviewer's: set the two conflicting files under
`review/M5-T1-f2` to main's bytes after confirming this commit. Step (3)
is the trusted builder's merge of main after confirming step (2)'s
commit. Step (4) is the reviewer's repair of the three named sets on
the merged branch, including the CF3 patch dumps and pins. A gate or
Done transition here would precede those required steps; neither was
attempted. The existing review request stays `status: requested` and
uses `main...M6-T2g`.
