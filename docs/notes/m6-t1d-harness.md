# M6-T1d: harness boundaries from KN4 and KU4

2026-10-20, builder, lane L1 (cpuset 8,10; CPU quota 2).
Base: `73f28f544`. Main's first-parent history contains both prerequisite
text merges: `201d7831e` and `73f28f544`. Claim: `b5d34df4d`.

## Reading the existing APIs

- `HarnessShapes.of` is the common document-to-worker shape function used by
  `DiffUnits` (and hence evidence's `diff+monitor`) and `jvm-run --ir`.
  Input positions include an ordinary receiver and omit a constructor's
  allocated receiver. Primitive-only unsigned methods also need a shape.
- `ClassTable` previously retained only field names and descriptors. Its field
  declarations and resolved fields now retain both flags; old two-argument
  constructors set both false. Codable types and codec range checks do not
  change. `RunShape` transports those field flags and parameter flag positions
  in an optional versioned suffix. Without flags the old wire is unchanged.
  The wire already enters the differential and worker result keys, and actual
  generated object lines are hashed before differential cache lookup.
- `ArrayInputs`' older `nullable` option permits null roots AND null rows when
  no nonnull assumption is required. It cannot implement KN4's IR flag, which
  excepts only the root. A separate root flag affects the curated root candidate
  and random root draw; recursion still produces non-null rows. The old API's
  behaviour remains available to its existing callers.
- `ObjectInputs` visits every non-null field even after finding an invalid
  earlier field. Nullable fields waive only the null-field refusal. Non-null
  descendants still undergo exact-class, no-null-row, freshness and ownership
  checks. Default fields alternate null/present by field-seed parity; unsigned
  primitive fields draw the unsigned edge list. Existing unflagged seeds and
  construction remain unchanged.
- `ValueCodec`, `ObjectValues.from`, worker write-back and `Verdict.of` already
  encode a null reference as JSON `null` and compare it by value, including in
  `post`. That is Lean `none`; a populated value is `some`, with no new wire
  tags. No comparator relaxation is necessary. `jvm-run` reads explicit input
  lines and does not generate a set; manually supplied lines can be outside A.
- KU4 and `docs/naming.md`, "Unsigned boundaries and external rows (M6)", keep signed descriptor carriers.
  `ScalarType.unsignedEdges` prioritizes unsigned boundary bits and neighbours,
  then retains ordinary edges. The codec still refuses unsigned decimal values
  outside a signed carrier's range. No flag exists on array elements.
- `Hashes.code` hashes the complete code-origin jar (or class directory) of
  each named class. The differential's tool identity already includes the
  diff, value, jvmrun and verify origins, so the generator changes are covered
  in addition to the recipe's flags and bounds.

These are repository API observations; no new external API or spec was needed.
The governing readings are `docs/promise/assumptions.md` 2 (`nonnull`), 3 and 5;
`same-behavior.md` 2 and 3.1 item 2; `docs/naming.md`'s KU4 boundary text;
`plan/M6-tasks.md`, KN4, KU4 and the task's four rows; PLAN 9.2 and 10.3.

## Checks and content pins

Before editing production code, a Java source launcher against the installed
base jars measured `Hashes.lines` for the named methods below, seed 71, no
pins/bounds/flags. `FlagInputsTest` pins all six complete line lists by hash,
not their sizes. Object choices are exactly `{x:7}` and `{x:-1}`. The source
launcher remains ignored under `build/M6InputBaseline.java`.

| Method | smoke hash (60 rows) | quick hash (160 rows) |
|---|---|---|
| `p.Stable#scalar(BSIJ)I` | `15d690dbb392504696c8e7a298bd55530225a20ba5d106480ae401ea5595a746` | `67aeaa273ab501182978f63cf2bf20d05e4212ee3fada9c311fd94a7a95e80dd` |
| `p.Stable#array([[II)I` | `96574f084b7bb64fab18958cdae87d43851dfd4a91b3842fc4120e7a7722287d` | `c4de2ff361d52e07815f7e20d18e02ee85c01f9660705cef5b52b31d5f9ca6fa` |
| `p.Stable#object(Lp/Box;J)I` | `34530ad4d8fb2bee18ea8b43898aaf52ffc8e6f51a8a484a0603babb7b1d89ff` | `60fca6e6bfe0c0e9199216356920343dea0dc6e30c6976200047ef98358e66e5` |

`FlagShapeTest` pins the old static wire and an owned class's old wire, checks
both field flags and parameter flags round-trip, and checks changing flags
changes the identity. `HarnessFlagsTest` checks static/instance/constructor
positions, class flags, primitive-only unsigned methods, and the shared recipe
that evidence reads. `FlagObjectInputsTest` checks null/present fields, required
fields, hook nulls versus null array rows, and all unsigned carrier boundaries.
`FlagInputsTest` checks the root-only null domain under smoke and quick, object
null before the curated cap, all four unsigned widths in scalar-only and mixed
methods, bounds, and none/some post mismatches. `FlagDiffTest` exercises the
real worker and heap monitor with nullable object roots and fields, whole-object
write-back, memo reuse, flag invalidation, and a deliberately wrong model that
writes some for an entry-null reference (one mismatch).

Validation records follow below. This lane runs no gate and no affected deep;
no trusted source, fixture, golden, promise, budget or input-count setting is
changed. The reviewer step and lane-T gate are still required.

## Validation on L1

- Required first root command `./gradlew -q -Pachates.t0=true test
  :frontend:cli:installDist`: exit 0. No native-trace stop. Claim commit's hook
  T0: `total ok`, W9.7 s, C10.1, f1.46, judged6.9, Q2/1, S120.0.
- Initial changed-module check: one task-local test failure, in the new unsigned
  field test (59 s). Its seed list overlooked the declaration-index offset;
  the test now addresses the nine boundary cells for each field explicitly.
  No production rule, expected boundary value or comparison was relaxed.
- Focused flag tests (`:frontend:jvmrun:test :frontend:diff:test
  :frontend:cli:test --tests '*Flag*'`, with `-Pachates.t0=true`): exit 0;
  all 14 new tests pass.
- Module acceptance, foreground:
  `./gradlew -q -Pachates.t0=true :frontend:value:test :frontend:verify:test
  :frontend:jvmrun:test :frontend:diff:test :frontend:cli:test`: exit 0.
  The XML suite totals are below; every failure/error count is zero.

  | Module | Tests |
  |---|---:|
  | value | 48 |
  | verify | 105 |
  | jvmrun | 185 |
  | diff | 65 |
  | cli | 535 |
  | Total | 938 |

- Required root command again after the STATUS edit, foreground, timed by
  Bash: exit 0, W450.148 s. Host load rose to about 20 during it and was about
  17 near its end. No native-trace stop. The shell's user/system times count
  the launcher, not the Gradle daemon, so they are not a tier CPU judgment.
- `git diff --check`: pass. The implementation commit is subject to the hook's
  ordinary `make t0`; no bypass or altered limit. Lane T's gate remains pending.

The first implementation commit attempt was refused by the hook at T0's limit:
W180.4/180 s, C315.8, f1.00, judged315.8, Q2/1, S120.0; host load 10.43.
All earlier steps passed (content hash 9.1 s; Gradle 0.4 s; install 0.2 s;
lint 0.3 s; fixture build 1.3 s; list 0.5 s; goldens 0.4 s; runtime 0.1 s).
The differential was ended at its remaining 165.0 s, C304.1: all 14,227 methods
were affected by the changed harness origins. Its final output completed two
more model packages successfully; it was making progress, not stalled. No
native-trace stop. This is the lane's instructed retry case, not an outside-task
test failure. Successful individual results remain in the ordinary memo store.

After recording that stop in STATUS, the required root command ran again in the
foreground: exit 0, W245.317 s, no native-trace stop. The host's one-minute load
fell below 7 while it ran; the next commit attempt uses the same code and the
ordinary memoized results, with every tier limit unchanged.

Implementation commit attempt 2 also ended at T0's limit, while still making
progress: 154 successful package-build completions in its log (including the
runtime build), ending with another completed model package. No test failure or
native-trace stop was reported. The table is retained below. The next retry
changes only this record; STATUS and all code/build files stay as in attempt 2.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    175.9      0.2
achates fixtures lint                        ok                  0.3    175.7      0.4
achates fixtures build (--affected)          ok                  1.2    175.3      2.0
achates fixtures list                        ok                  0.5    174.0      0.6
golden IR and Lean of the fixtures (--affected) ok                  0.4    173.5      0.6
lake build AchatesExec                       ok                  0.1    177.5      0.0
achates diff --affected --profile smoke      OVER LIMIT        173.0    173.0    325.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.8  factor 1.00
total FAILED, wall-clock limit wall=180.0 limit=180 C=335.9 f=1.00 judged=335.9 Q=2/1 S=120.0 tier=t0 host-load=7.32
make: *** [Makefile:20: t0] Error 1
```

Implementation commit attempt 3: the same limit stop while making progress,
109 successful build completions in its log, with more compilation still active
at the end. Host load rose to 14.42; waiting for it to fall before the next
instructed retry. No native-trace stop or other test failure was reported.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.2        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.3    174.0      0.4
achates fixtures lint                        ok                  0.5    173.7      0.7
achates fixtures build (--affected)          ok                  2.1    173.2      3.1
achates fixtures list                        ok                  0.7    171.0      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.7    170.2      0.9
lake build AchatesExec                       ok                  0.1    176.5      0.0
achates diff --affected --profile smoke      OVER LIMIT        169.5    169.5    303.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.8  cpu   1.1  factor 1.40
total FAILED, wall-clock limit wall=180.1 limit=180 C=318.9 f=1.40 judged=227.6 Q=2/1 S=120.0 tier=t0 host-load=14.42
make: *** [Makefile:20: t0] Error 1
```

The one-minute host load fell from 14.42 to 7.61 before commit attempt 4.
Only this validation record changes between the retries; no STATUS/build/code
edit requires another root Gradle run after attempt 2's preparation.

The cache-refresh progress is also visible as distinct model package directories
under `build/fixtures-lean` (454 during attempt 4). `Diff.compute` prepares the
unit before reading its registry; `PackagePlan` shares a build among up to 16
fixtures with disjoint declared classes in one compiler/directory group. Build
completion counts below are package/runtime completions, not method counts.

Implementation commit attempt 4 again reached the unchanged limit with model
compilation still progressing; no native-trace stop or other test failure was
reported. Its table follows. Waiting for host load to fall before retrying.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    176.1      0.2
achates fixtures lint                        ok                  0.3    175.9      0.5
achates fixtures build (--affected)          ok                  1.3    175.5      2.0
achates fixtures list                        ok                  0.5    174.2      0.6
golden IR and Lean of the fixtures (--affected) ok                  0.4    173.7      0.6
lake build AchatesExec                       ok                  0.1    177.7      0.0
achates diff --affected --profile smoke      OVER LIMIT        173.2    173.2    294.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.7  factor 1.00
total FAILED, wall-clock limit wall=180.1 limit=180 C=305.1 f=1.00 judged=305.1 Q=2/1 S=120.0 tier=t0 host-load=12.24
make: *** [Makefile:20: t0] Error 1
```

Attempt 5 starts after the one-minute load fell to 7.68. Code, STATUS and build
files are unchanged; the required root check remains the passing preparation
recorded above.

Implementation commit attempt 5: 179 successful build completions; compilation
was still progressing at the same wall limit. Host load was 4.49 at the end,
so attempt 6 follows at low load. No native-trace stop or other test failure
was reported. No code, STATUS, build file, budget or input setting changed.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.1    176.1      0.2
achates fixtures lint                        ok                  0.3    175.9      0.4
achates fixtures build (--affected)          ok                  1.2    175.5      2.0
achates fixtures list                        ok                  0.5    174.2      0.6
golden IR and Lean of the fixtures (--affected) ok                  0.4    173.7      0.6
lake build AchatesExec                       ok                  0.1    177.7      0.0
achates diff --affected --profile smoke      OVER LIMIT        173.2    173.2    329.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.8  factor 1.02
total FAILED, wall-clock limit wall=180.1 limit=180 C=339.2 f=1.02 judged=331.9 Q=2/1 S=120.0 tier=t0 host-load=4.49
make: *** [Makefile:20: t0] Error 1
```

Implementation commit attempt 6: 169 successful build completions, 886 distinct
model package directories present by its end. More Lean compilation was still
progressing at the limit. No native-trace stop or other test failure was reported.
Host load fell to 3.47 after the attempt; attempt 7 starts there. No code, STATUS,
build file, budget or input setting changed between these retries.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.7        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    175.8      0.2
achates fixtures lint                        ok                  0.3    175.6      0.5
achates fixtures build (--affected)          ok                  1.2    175.2      2.0
achates fixtures list                        ok                  0.5    173.9      0.6
golden IR and Lean of the fixtures (--affected) ok                  0.4    173.4      0.6
lake build AchatesExec                       ok                  0.1    177.5      0.0
achates diff --affected --profile smoke      OVER LIMIT        172.9    172.9    314.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.8  factor 1.01
total FAILED, wall-clock limit wall=180.2 limit=180 C=324.8 f=1.01 judged=321.6 Q=2/1 S=120.0 tier=t0 host-load=3.77
make: *** [Makefile:20: t0] Error 1
```

Implementation commit attempt 7: 84 build completions, 957 distinct package
directories by the end. Larger Funs compilations completed (the final log also
completed another executable) while more compilation remained active at the
limit. No native-trace stop or other test failure was reported. Attempt 8 starts
after the host load fell to 5.24; code, STATUS and build files remain unchanged.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.1    176.1      0.2
achates fixtures lint                        ok                  0.3    175.9      0.5
achates fixtures build (--affected)          ok                  1.3    175.5      2.0
achates fixtures list                        ok                  0.5    174.2      0.6
golden IR and Lean of the fixtures (--affected) ok                  0.4    173.7      0.6
lake build AchatesExec                       ok                  0.1    177.7      0.0
achates diff --affected --profile smoke      OVER LIMIT        173.2    173.2    330.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.8  factor 1.02
total FAILED, wall-clock limit wall=180.0 limit=180 C=340.4 f=1.02 judged=332.8 Q=2/1 S=120.0 tier=t0 host-load=5.52
make: *** [Makefile:20: t0] Error 1
```

Implementation commit attempt 8 completed every step successfully. The entire
smoke differential passed: 14,227 methods in 1,363 units, 681,605 rows, zero
mismatches/failures/not-modeled/errors/timeouts/crashes/unrun rows; 12,258 methods
were memoized. Nine build completions were logged. The hook still refused the
commit on the CPU budget alone (table below), so this is another instructed T0
retry, not a gate-budget acceptance. All results are now memoized. Waiting for
the host's one-minute load (18.63 just after the run) to fall before attempt 9.
Code, STATUS, build files and all limits remain unchanged.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    175.5      0.2
achates fixtures lint                        ok                  0.3    175.3      0.5
achates fixtures build (--affected)          ok                  1.3    174.9      2.1
achates fixtures list                        ok                  0.5    173.5      0.7
golden IR and Lean of the fixtures (--affected) ok                  0.5    173.0      0.6
lake build AchatesExec                       ok                  0.1    177.2      0.0
achates diff --affected --profile smoke      ok                106.1    172.5    168.0
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.7  cpu   0.9  factor 1.10
  at    114.2  took   0.9  cpu   1.2  factor 1.46
total FAILED, over budget wall=114.2 budget=60 limit=180.0 C=178.4 f=1.10 judged=161.3 Q=2/1 S=120.0 (wall over the budget)
make: *** [Makefile:20: t0] Error 1
```

The one-minute host load fell to 7.66 before attempt 9, which reuses the completed
smoke results without changing code, STATUS, build files, limits or inputs.

## Builder hand-off: T0 passed and implementation committed

Attempt 9 passed the hook's ordinary T0, with no bypass: W48.6/180 s, C87.3,
f1.00, judged87.3, Q2/1, S120.0. All 14,227 methods passed, 681,605 rows, all
14,227 results memoized, no mismatch, timeout, crash, not-modeled or error.
Implementation commit: `23b7518d5` (`Role: builder`). Worktree was clean after
that commit. The STATUS line beginning `M6-T1d · ready for its gate on lane T`
and the review request are committed there; the earlier limit entries above
are the history of the instructed retries, now resolved. No gate ran on L1.
The next step is the lane-T gate and the requested reviewer step.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.0        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    175.1      0.3
achates fixtures lint                        ok                  0.4    174.8      0.6
achates fixtures build (--affected)          ok                  1.7    174.4      2.7
achates fixtures list                        ok                  0.6    172.6      0.8
golden IR and Lean of the fixtures (--affected) ok                  0.6    171.9      0.8
lake build AchatesExec                       ok                  0.1    177.2      0.0
achates diff --affected --profile smoke      ok                 39.6    171.3     75.6
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.8  factor 1.00
total ok wall=48.6 budget=60 limit=180.0 C=87.3 f=1.00 judged=87.3 Q=2/1 S=120.0
```
