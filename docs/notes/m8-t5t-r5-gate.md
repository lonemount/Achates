# M8-T5t round 5: single gate and follow-up evidence

One foreground invocation on lane T, cores 0,2,4,6. No budget, share,
limit, probe setting, comparison or input count changed.

Command:
`LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 make gate > build/m8-t5t-r5-gate.log 2>&1`.

Started 2026-10-28T01:02:02Z; completion observed 2026-10-28T01:09:04Z.
Exit 2 (`make` reports child exit 1). This is a **failed gate**: its only
failed row is M3-T11, and it cancelled `gradle build` and M4-F4. Wall
417.0 s, judged CPU 1626.0 s of the 2400 s share, no wall-limit stop.

The repair had moved the existing real-directory-name check before
`attempt()`'s caught route call, changing the failure result M3-T11 tests.
The final code restores the name check to `lake()` and keeps only the new
ASCII character check before writing the package. M3-T11 then passes
unchanged: the row assertion, 72 failure rows and all 72 retained packages.
The final full M8-T5t set (84 cases/source pins) and declared-input check
pass. M4-F4, completed separately, also passes (49 emit probe rows).

The gate was not rerun, as the person directed one invocation. The cancelled
Gradle step was attempted separately with the same build and its two
post-checks; the known M6-flake3 stop prevented completion, as recorded
below. The table is the original
failed run, not a table reconstructed from the follow-up checks.

One Gradle stall diagnostic (`under 1 CPU second in 120 seconds`) was
printed with the cancelled step. It did not cause the gate failure.
The diagnostic does not name MutationNativeTraceTest; no M6-flake3
occurrence is claimed from it.

## Load observations

Start load, timestamped sample, and completion load from `/proc/loadavg`:

```text
0.78 0.95 0.65 1/1154 3616
2026-10-28T01:07:30.095501+00:00 14.29 8.31 3.85 23/1568 235569
9.81 8.47 4.35 5/1204 318976
```

## Original table and probe readings

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.1   1799.4      0.1
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  1.9   1798.0      2.0
achates fixtures lint                        ok                  0.3   1796.0      0.5
achates fixtures build                       ok                  1.1   1795.6      2.1
achates fixtures list                        ok                  0.9   1794.5      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1793.5      0.0
mutation runner self-test                    ok                 46.7   1793.4     53.2
deep verdict judge self-test                 ok                  1.1   1746.6      1.2
make check-promise                           ok                  0.0   1745.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.4      0.0
review fixtures: M3-T11                      FAILED (1)          8.8   1396.1      6.7
gradle build                                 cancelled             -        -        -
make check-roles                             ok                  0.7   1400.2      0.2
review fixtures: C1-S5-f1                    ok                 17.4   1450.7     19.4     1.06     18.1        12/9ms
review fixtures: M1-S1                       ok                 18.8   1469.7     14.3     1.10     13.0       27/28ms
review fixtures: M1-T1d                      ok                  0.2   1510.6      0.1
review fixtures: M2-S1                       ok                 16.4   1412.7     18.8
review fixtures: M2-T1d                      ok                  0.2   1639.4      0.1
review fixtures: M2-T1e                      ok                  0.2   1644.4      0.1
review fixtures: M2-T6a                      ok                 16.6   1413.1     16.7     1.08     15.4       16/13ms
review fixtures: M3-D2spike                  ok                 46.6   1510.1     24.7     1.10     22.4      116/99ms
review fixtures: M3-T13a                     ok                 73.2   1644.4     32.0     1.10     28.8     122/111ms
review fixtures: M3-T3c                      ok                 46.0   1639.0     25.7
review fixtures: M3-T6                       ok                 46.6   1534.6     24.2     1.11     21.6     143/123ms
review fixtures: M4-F4                       cancelled             -        -        -
review fixtures: M4-T3a                      ok                 13.8   1440.9     13.3     none     13.3         9/5ms
review fixtures: M4-T4b                      ok                 41.2   1487.8     24.0     1.06     22.5       71/64ms
review fixtures: M5-F3a                      ok                 13.4   1426.8     13.4     1.07     12.4         8/4ms
review fixtures: M6-T2a                      ok                 58.0   1592.7     26.8     1.12     23.7     185/166ms
review fixtures: M6-T2g                      ok                 12.5   1399.4     10.6     none     10.6        11/9ms
review fixtures: M6-T3a                      ok                 15.5   1416.0     14.8     1.08     13.6        10/7ms
review fixtures: M6-T4c                      ok                 16.2   1429.1     13.7     1.07     12.8         9/5ms
review fixtures: M6-T4e                      ok                 17.2   1446.4     15.8     1.06     14.8       14/10ms
review fixtures: M6-T6-act                   ok                 16.9   1433.1     17.1     1.07     15.9        12/6ms
review fixtures: M6-T6                       ok                 60.2   1570.9     29.0     1.12     25.7     197/170ms
build of generated code                      ok                 53.6   1644.4     45.6
conformance --profile quick                  ok                  4.4   1643.9      3.9
determinism check (extract, lean twice, cmp) ok                 22.3   1463.4     19.6
diff --profile quick, fixtures + generated   ok                 67.4   1590.6    103.4
evidence --all                               ok                 53.1   1523.1     83.5
coverage rule (achates coverage)             ok                  2.1   1793.5      0.9
licenses of the public fixtures (achates licenses check) ok                  5.5   1793.5      2.4
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    943.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    155.5  took   1.4  cpu   0.9  factor 1.12
  at    176.9  took   2.0  cpu   0.9  factor 1.10
  at    199.0  took   1.6  cpu   0.9  factor 1.12
  at    220.7  took   2.1  cpu   0.9  factor 1.12
  at    242.9  took   2.3  cpu   0.9  factor 1.12
  at    265.2  took   2.4  cpu   0.9  factor 1.17
  at    287.7  took   2.0  cpu   0.9  factor 1.14
  at    309.7  took   2.1  cpu   0.9  factor 1.11
  at    331.9  took   1.4  cpu   0.9  factor 1.10
  at    353.3  took   1.0  cpu   0.9  factor 1.06
  at    374.4  took   1.1  cpu   0.9  factor 1.07
  at    395.6  took   1.1  cpu   0.9  factor 1.08
total FAILED wall=417.0 budget=600 limit=1800.0 C=1626.0 f=1.00 judged=1626.0 Q=4/1 S=2400.0
make: *** [Makefile:22: gate] Error 1
```

## Reproduction and raw evidence

Raw logs remain under `build/`. The Lean probes only log an error; no
file or process IO was introduced in a probe. Commands for the reviewer
set, declared inputs, real Lake and root warm-up are in `m8-t5t-r5.md`.

Cancelled work completed with:

```sh
bash tests/fixtures/review/M3-T11/run.sh > build/m8-t5t-r5-m3-t11.log 2>&1
bash tests/fixtures/review/M4-F4/run.sh > build/m8-t5t-r5-m4-f4.log 2>&1
LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 ./gradlew -q --no-configuration-cache \
  --init-script scripts/gradle-gate.init.gradle build -x :frontend:cli:installDist \
  > build/m8-t5t-r5-gradle-completion.log 2>&1
bash scripts/gate.sh --check-gradle-reads >> build/m8-t5t-r5-gradle-completion.log 2>&1
bash scripts/gate.sh --check-test-outcomes >> build/m8-t5t-r5-gradle-completion.log 2>&1
```

The last two commands run only after the build succeeds.

- `build/m8-t5t-r5-baseline.log`: 1533 bytes; SHA-256 `787592f6fd75bd6cbf98a5718f3730324228ec6ad1a0975a4f9f146e96a8efda`.
- `build/m8-t5t-r5-review.log`: 457 bytes; SHA-256 `9d946260515a17a8b9737e65e075e0ea2143bdb39e777c9aa282ef3dc6d1552f`.
- `build/m8-t5t-r5-reads.log`: 523 bytes; SHA-256 `ba62addd903163a9e80cd81bd82727fc6bcae774120f1590f25fc0e173a8da42`.
- `build/m8-t5t-r5-real-lake.log`: 3884 bytes; SHA-256 `efe223d4c0546f7fe7111e7668f17f877557eb0849529e5c85fb203a6134c26a`.
- `build/m8-t5t-r5-warmup.log`: 0 bytes; SHA-256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`.
- `build/m8-t5t-r5-gate.log`: 558330 bytes; SHA-256 `49837b67295d4683f2cea37f78c224bc0b7c859be9b39a2cb44629fbc2229d1a`.
- `build/m8-t5t-r5-m3-t11.log`: 1243 bytes; SHA-256 `71aedf37b995866a583e870a96c5c195560b71aeedf70e4a47236da719155300`.
- `build/m8-t5t-r5-m4-f4.log`: 1325 bytes; SHA-256 `1acac82362c6b938fe5df450f7d90d98d0fa77492b81659e6b6286ebd455ec6b`.
- `build/m8-t5t-r5-review-final.log`: 457 bytes; SHA-256 `9d946260515a17a8b9737e65e075e0ea2143bdb39e777c9aa282ef3dc6d1552f`.
- `build/m8-t5t-r5-reads-final.log`: 523 bytes; SHA-256 `ba62addd903163a9e80cd81bd82727fc6bcae774120f1590f25fc0e173a8da42`.

## Follow-up Gradle stop: one M6-flake3 occurrence

The separate Gradle build stopped in
`MutationNativeTraceTest.heldProtocolNamesTheMissingReadyEventAtTheUnchangedGuard`,
with the test worker waiting in `ProcessImpl.waitFor` (thread dump under
`build/m8-t5t-r5-worker-321187.log`, lines 14 and 20-27). At inspection the
worker had elapsed 4:25 with 21 CPU seconds. Forty-two of 44 Test tasks
had reported outcomes; `:frontend:cli:gateTest` and `:frontend:cli:test`
remained. The person explicitly allowed continuing after this known stop.
The stopped worker and its single child were terminated with SIGTERM;
Gradle exited 1 (`BUILD FAILED in 4m 55s`). Its two post-checks did not run.
This is one further M6-flake3 occurrence, recorded under M8-T5t in STATUS.
There was no second gate and no bypass of the commit hook.

- `build/m8-t5t-r5-gradle-completion.log`: 8543 bytes; SHA-256 `8866fae1ef205a40621ea2bafb70719edfe603c9c686eefa2a880455c2c61b41`.
- `build/m8-t5t-r5-worker-321187.log`: 29424 bytes; SHA-256 `f198e6f367ad43b80f64326aa56f7a4d1119e8ca5ba4ffad2594ced840b2de8a`.
- `build/m8-t5t-r5-native-stop.txt`: 210 bytes; SHA-256 `2ac77ee55b4d45e8b6709f0fa81626a31d70775a989d029cadd9e3943d55894b`.

## Explicit t0: budget-only first run

`LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 make t0 > build/m8-t5t-r5-t0.log 2>&1`
exited 2, **only over budget**: every step finished and passed, wall 177.3 s,
judged CPU 280.8 s of the 240 s share, limit 180 s. No M6-flake3 stop.
CLAUDE.md requires a low-load retry for this t0 result, so it was retried
without changing any budget or limit. Load before retry is in
`build/m8-t5t-r5-t0-retry-load.txt`.

Raw log: 2641 bytes; SHA-256 `34c888f0717368d6f1b1110165eff42d1fd0ab0c1a08285b85d1d4ee1a7be28e`.

## Explicit t0: low-load retry passed

`LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 make t0 > build/m8-t5t-r5-t0-retry.log 2>&1`
exit 0: every step passed, wall 5.8 s, judged CPU 7.0 s of 240 s, no
M6-flake3 stop. The commit hook enforces t0 again; no bypass is used.

- `build/m8-t5t-r5-t0-retry.log`: 2548 bytes; SHA-256 `ca6d420b2104387613cce0837a9725b00bfe7ddf40db2584f66241943a6f8e4d`.
- `build/m8-t5t-r5-t0-retry-load.txt`: 29 bytes; SHA-256 `4a875a81dd189d3d28348374ab8dc044a076da56dab8c74b7c0664a048a3f142`.
