# M3-T13d gate (builder, 2026-10-03)

Branch `M3-T13d`, `git merge main` right before the run (`a8df0f1`: `main` at `946b110`, M3-T1a and the governance change merged, so `frontend/ir`, `frontend/lift` and what depends on them changed since the last Gradle run in this worktree). `make gate`, once, foreground (polled to its end). Host: load average 5 to 8 on 4 cores during the run (probe factors 1.06 to 1.28).

**Result: FAILED, over budget, 603.1 s of 600.** Every step that finished is ok (none is `OVER CAP`). The cause is the Gradle build: **402.5 s** (`gradle build`), a cold run of the tests of every module that the merge touched, in a worktree whose local build cache had been emptied by the cache generation of `scripts/gradle-env.sh` (`_achates_cache_gen=2`: a home of an earlier generation drops its entries; the seed of generation 2 is empty until a passing tier publishes). Every review set of kind `gradle` waits for it.

**Cut at the budget** (`OVER BUDGET` rows with the time they had run): `review fixtures: M2-T1a` (89.5 s), `M2-T2b` (116.3), `M2-T1d` (50.0), `M3-T11` (2.5), `M2-T1e` (0.0). **Never started:** `golden IR and Lean of the fixtures`, `make check-roles`, and the sets `M0-T3b`, `M0-T4`, `M1-S2`, `M1-T2`, `M1-T3`, `M2-S1`, `M2-T1c`, `M2-T2a`, `M2-T6a`, `M3-T1a`, and the timed `M1-T4b` and `M3-T2` (the last starts when nothing else runs). Not rerun (CLAUDE.md: a run that fails only over its budget counts); the merge gate decides.

What this gate shows about the task's fixes: no step failed with "Could not find or load main class" or "package ... does not exist" (the install step ran first and nothing rebuilt the CLI after it: `gradle build` did not run `installDist`; 17 sets ran side by side with the Gradle build, the ones of kind `gradle` waiting for it and taking the lock after it). Conformance read 37 operations and the vectors, the differential 4,701 methods and the packages 55 (all recorded or built here: the keys of M3-T13d are new, so nothing was kept from the store of `main`: that is the cold cost of a change of keys, paid once).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  1.8    599.0      1.2
achates fixtures lint                        ok                  0.7    596.8      0.7
achates fixtures build                       ok                  2.0    596.1      1.9
achates fixtures list                        ok                  0.9    594.1      0.8
no forbidden keyword in AchatesExec          ok                  0.0    593.1      0.0
mutation runner self-test                    ok                  4.4    593.0      3.5
make check-promise                           ok                  0.0    588.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2    599.1      0.0
review fixtures: M3-T11                      OVER BUDGET         2.5      2.4      0.0
review fixtures: M2-T1a                      OVER BUDGET        89.5     89.5     30.6
review fixtures: M2-T1d                      OVER BUDGET        50.0     50.0     13.0
gradle build                                 ok                402.5    596.8      1.2
review fixtures: M0-T5                       ok                 70.3    384.8     23.9     1.08     22.1
review fixtures: M0-T6                       ok                124.0    573.9     28.9     1.12     25.7
review fixtures: M1-S1                       ok                 80.4    449.6     37.0     1.15     31.9
review fixtures: M1-T1a                      ok                 76.0    461.2     25.5     1.15     22.1
review fixtures: M1-T1d                      ok                 49.4    368.9     22.2     1.08     20.5
review fixtures: M1-T6                       ok                103.9    193.8     36.8     1.08     34.0
review fixtures: M2-T1e                      OVER BUDGET         0.0      0.0      0.0
review fixtures: M2-T2b                      OVER BUDGET       116.3    116.3     20.3
review fixtures: M2-T3a                      ok                 69.5    319.4     18.6     1.12     16.5
review fixtures: M2-T3b                      ok                100.1    103.2     48.3     1.11     43.4
review fixtures: M3-D2spike                  ok                112.6    574.3     35.2     1.12     31.3
review fixtures: M3-S1                       ok                 57.6    314.3     20.1     1.12     17.9
review fixtures: M3-T12                      ok                 90.2    140.7     17.2     1.08     15.9
build of generated code                      ok                171.5    574.5    102.1
conformance --profile quick                  ok                139.6    256.5     95.7
determinism check (extract, lean twice, cmp) ok                108.5    249.5     39.2
diff --profile quick, fixtures + generated   ok                298.8    402.7    104.4
coverage rule (achates coverage)             ok                  2.1    593.1      1.1
evidence --all                               skipped (M3)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     25.7  took   6.1  cpu   2.3  factor 1.17
  at     51.8  took   9.1  cpu   2.5  factor 1.28
  at     80.9  took  10.0  cpu   2.4  factor 1.20
  at    111.0  took   8.5  cpu   2.2  factor 1.12
  at    139.5  took   8.2  cpu   2.3  factor 1.15
  at    167.7  took   9.4  cpu   2.3  factor 1.16
  at    197.1  took   6.4  cpu   2.3  factor 1.15
  at    223.5  took   6.4  cpu   2.3  factor 1.17
  at    249.9  took   5.3  cpu   2.1  factor 1.08
  at    275.2  took   5.2  cpu   2.2  factor 1.10
  at    300.3  took  13.4  cpu   2.2  factor 1.12
  at    333.8  took   7.8  cpu   2.2  factor 1.12
  at    361.6  took   6.6  cpu   2.1  factor 1.06
  at    388.2  took   8.9  cpu   2.2  factor 1.11
  at    417.1  took   9.7  cpu   2.2  factor 1.12
  at    446.8  took   6.7  cpu   2.2  factor 1.10
  at    473.5  took   7.7  cpu   2.1  factor 1.08
  at    501.3  took   3.8  cpu   2.2  factor 1.13
  at    525.1  took  12.9  cpu   2.2  factor 1.11
  at    558.1  took  13.6  cpu   2.4  factor 1.23
  at    591.8  took   6.9  cpu   2.3  factor 1.19
total                                        FAILED, over budget    603.1    600.0
```

## `gate.sh --prove-keys` (once; the acceptance step)

```
keys: scratch copy /home/wenye/projects/codetrans/achates/wt/M3-T13d/.achates-cache/review-scratch.18c12R
keys: the unchanged tree: 80 method(s), 37 operation(s), 4 package(s)
== plant: Java.iadd changed (used by methods; results change)
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 37 result(s), 0 kept from the store, 37 run; 0 kept result(s) differ from the fresh run
  affected: 15 method(s) listed for the change; 0 of them kept a result in the selection run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: Java.lxor changed (no method here uses it, and the keys do not ask)
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 37 result(s), 0 kept from the store, 37 run; 0 kept result(s) differ from the fresh run
  affected: 0 method(s) listed for the change; 0 of them kept a result in the selection run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: Planted.iadd added (no result changes, and every key moves)
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 37 result(s), 0 kept from the store, 37 run; 0 kept result(s) differ from the fresh run
  affected: 15 method(s) listed for the change; 0 of them kept a result in the selection run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: a set_option in Java/Result.lean (every module imports it)
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 37 result(s), 0 kept from the store, 37 run; 0 kept result(s) differ from the fresh run
  affected: 40 method(s) listed for the change; 0 of them kept a result in the selection run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: an instance added to Java/Result.lean
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 37 result(s), 0 kept from the store, 37 run; 0 kept result(s) differ from the fresh run
  affected: 40 method(s) listed for the change; 0 of them kept a result in the selection run
  build: 4 package(s); the selection kept 0 and built 4; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: the line of isub in the conformance runner
  diff: 80 result(s), 80 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
  conf: 37 result(s), 0 kept from the store, 37 run; 0 kept result(s) differ from the fresh run
  affected: 0 method(s) listed for the change; 0 of them kept a result in the selection run
  build: 4 package(s); the selection kept 4 and built 0; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: Java.imul renamed (the packages that use it do not build)
  build: 4 package(s); the selection kept 0 and built 2; 2 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: a fixture's source and class file changed (Arith.add)
  diff: 80 result(s), 72 kept from the store, 8 run; 0 kept result(s) differ from the fresh run
  conf: 37 result(s), 37 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
  affected: 4 method(s) listed for the change; 0 of them kept a result in the selection run
  build: 4 package(s); the selection kept 2 and built 2; 0 failed in the fresh run; 0 kept result(s) differ from the fresh run
== plant: the code of the comparison changed (Diff.java)
  diff: 80 result(s), 0 kept from the store, 80 run; 0 kept result(s) differ from the fresh run
  conf: 37 result(s), 37 kept from the store, 0 run; 0 kept result(s) differ from the fresh run
  affected: 40 method(s) listed for the change; 0 of them kept a result in the selection run
keys: every result a selection kept is the result of a fresh run, for each planted change
exit 0
```

## `gate.sh --prove-gradle-lock` (the proof of the fix to the incident; run once while the self-test was being written)

```
gradle lock: with the lock, 8 rounds of two builds together: 0 round(s) with a failed build, 0 cache entr(ies) with classes missing
gradle lock: without it (for comparison, not judged): 3 round(s) with a failed build, 1 cache entr(ies) with classes missing
```
