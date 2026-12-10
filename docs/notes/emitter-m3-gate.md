# The gate of M3-T4b (builder-trusted, 2026-10-04)

Branch `M3-T4b` at `7ce4922` (the emitter in `2699f81`, the fuel variant of one test in `7ce4922`; `main` merged at `473959a` by the merge commit `8a1d929`). Written in `docs/notes/` because `docs/runs/**` is triage's path. The Done lines of M3-T1c and M3-T4b are **withheld**; see `STATUS.md`, "Needs a human", and `docs/reviews/M3-T4b.md`.

## 1. `make gate` in the worktree: FAILED at `review fixtures: M3-T11`, the first red set

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  1.1        -        -
install the achates command                  ok                  2.1    597.8      0.3
achates fixtures lint                        ok                  3.9    593.1      0.8
achates fixtures build                       ok                  5.3    589.1      1.8
achates fixtures list                        ok                  5.8    583.7      0.9
no forbidden keyword in AchatesExec          ok                  0.0    577.4      0.0
mutation runner self-test                    ok                  7.5    577.3      3.0
make check-promise                           ok                  0.0    569.7      0.0
lake build AchatesExec AchatesProof conformance ok                 32.8    598.8     35.5
review fixtures: M3-T11                      FAILED (1)         10.7    523.3      2.3
gradle build                                 ok                 17.1    593.1      0.8
review fixtures: M1-S1                       cancelled             -        -        -
review fixtures: M2-T1a                      cancelled             -        -        -
review fixtures: M2-T3b                      cancelled             -        -        -
build of generated code                      cancelled             -        -        -
coverage rule (achates coverage)             ok                  6.2    577.7      1.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     76.0  took   5.8  cpu   1.9  factor 1.00
total                                        FAILED             91.8    600.0
```

`review fixtures: M3-T11` fails with `NoClassDefFoundError: achates/own/OwnException`: the set builds its class path by hand from the jars of `emit`, `ir` and `value`, and `frontend/emit` now depends on `frontend/own` (the emitter runs the checker). The gate stops at the first failed step, so the rest was cancelled. To see the other sets, each `run.sh` was run alone on this tree (not the gate; `build/t4b/allsets.sh`, 36 sets, 2 to 40 s each):

| set | result | why |
|---|---|---|
| `M1-S1` | red | `Deferred`: the re-emitter writes the "lifted, not yet modeled" line (plan: allowed) |
| `M2-T6a` | red | `Deferred`: the second emitter, 446 goldens missing, 19 failures (plan: allowed) |
| `M3-T1c` | red | `Deferred`: `tools/Judge.java:294` calls `NotEmitted.isDeferred()`, which is gone (plan: allowed) |
| `M3-T4a` | red | `Deferred`: `Reemit3` reads 525 same, 7 different (plan: allowed) |
| `M3-T3c` | red | check 3, the four headers: `Refuse#arrays`, `Refuse#v`, `NopCallee#voidCallee`, `NopDead#nopBesideRefused` say REJECT, the manifest ACCEPTED (plan: allowed; the reviewer derives them again) |
| `M3-T6` | red | the same three evidence results (`NopCallee`, `NopDead`, `Refuse`: "manifest REJECTED, the golden says ACCEPTED" in the set's own expectation of the goldens), and 4 of its 102 expected lines: `tryCatch`, `tryCatch2` and the two probes report `EXCEPTION_HANDLER` where the set's header lists `UNSUPPORTED_INSN`, which M3-T1c's lifter changed, not this branch (not in the plan's list; a finding for the reviewer) |
| `M3-T11` | red | `own` is not on its class path (above) |
| `M2-T3b` | red | the same: `NoClassDefFoundError: achates/own/OwnException` |

The other 28 sets are ok, `M3-T12` among them (the build file's pinned lines are those of the tasks, not of `dependencies`).

## 2. The same tree with those eight sets switched off, in a scratch copy (not the gate)

`git archive HEAD` into `build/t4b/copy1`, `mv run.sh run.sh.off` in `M1-S1`, `M2-T6a`, `M3-T1c`, `M3-T3c`, `M3-T4a`, `M3-T6`, `M2-T3b` and `M3-T11` (their `tools/` kept), `git init`, `./gradlew -q :frontend:cli:installDist`, `make gate`:

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  1.1        -        -
install the achates command                  ok                  0.5    597.9      0.4
achates fixtures lint                        ok                  3.2    595.6      0.9
achates fixtures build                       ok                  2.6    592.3      1.6
achates fixtures list                        ok                  1.4    589.7      0.9
no forbidden keyword in AchatesExec          ok                  0.0    588.2      0.0
mutation runner self-test                    ok                 10.9    588.2      3.0
make check-promise                           ok                  0.4    577.0      0.0
lake build AchatesExec AchatesProof conformance ok                 58.1    598.8     52.9
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                 34.9    226.9      6.9
make check-roles                             ok                  0.0    212.7      0.0
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 60.6    429.8     22.3     1.00     22.3
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok                 27.2    351.1     13.7     1.00     13.7
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 50.1    369.0     20.2     1.00     20.2
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 86.6    516.8     35.3     1.00     35.3
review fixtures: M2-S1                       ok                 34.8    232.5     17.1     1.00     17.1
review fixtures: M2-T1a                      ok                 74.7    517.3     30.2     1.00     30.2
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 48.6    446.5     30.5     1.00     30.5
review fixtures: M2-T1e                      ok                 56.5    516.5     24.7     1.00     24.7
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok                 83.8    316.7     31.4     1.00     31.4
review fixtures: M3-R2                       ok                 80.8    397.6     26.7     1.00     26.7
review fixtures: M3-S1                       ok                 48.9    250.0     18.8     1.00     18.8
review fixtures: M3-T12                      ok                 91.0    442.4     16.2     1.00     16.2
review fixtures: M3-T13a                     ok                 68.2    318.6     18.6     1.00     18.6
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok                 59.5    305.8     34.1     1.00     34.1
review fixtures: M3-T3a                      ok                 33.1    246.1     23.5     1.00     23.5
review fixtures: M3-T3b                      ok                 65.1    371.2     32.9     1.00     32.9
build of generated code                      ok                 55.2    517.9     12.2
conformance --profile quick                  ok                 12.9    459.7      6.4
determinism check (extract, lean twice, cmp) ok                 96.6    323.6     46.5
diff --profile quick, fixtures + generated   ok                 90.6    462.3     33.8
evidence --all                               FAILED (1)         39.0    212.4     16.4
coverage rule (achates coverage)             ok                  7.3    588.2      1.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     82.7  took   7.5  cpu   2.0  factor 1.01
  at    110.3  took   7.5  cpu   2.0  factor 1.02
  at    137.8  took   4.7  cpu   1.9  factor 1.00
  at    162.6  took   4.4  cpu   2.1  factor 1.05
  at    186.9  took   5.1  cpu   1.9  factor 1.00
  at    212.0  took   5.9  cpu   1.9  factor 1.00
  at    237.9  took   4.4  cpu   1.9  factor 1.00
  at    262.3  took   5.1  cpu   1.9  factor 1.00
  at    287.5  took   4.3  cpu   2.0  factor 1.00
  at    311.8  took   8.2  cpu   1.9  factor 1.00
  at    340.0  took   5.2  cpu   2.0  factor 1.00
  at    365.2  took   7.1  cpu   2.0  factor 1.00
  at    392.3  took   7.3  cpu   1.9  factor 1.00
  at    419.7  took   4.8  cpu   1.9  factor 1.00
total                                        FAILED            428.5    600.0
```

Every step is ok except `evidence --all`, whose failure is the one the plan allows: the four headers' methods and the three stale results, and nothing else.

```
review/M1-T1a/Refuse.java [javac] review.Refuse#arrays([I[I)I: the header says REJECT ([UNSUPPORTED_TYPE:[I]), the manifest says ACCEPTED
review/M1-T1a/Refuse.java [javac] review.Refuse#v()V: the header says REJECT ([UNSUPPORTED_TYPE:V, UNSUPPORTED_INSN:return]), the manifest says ACCEPTED
review/M2-T2b/NopCallee.asm [assembler] review.NopCallee#voidCallee(I)V: the header says REJECT ([UNSUPPORTED_TYPE, UNSUPPORTED_INSN]), the manifest says ACCEPTED
review/M2-T2b/NopDead.asm [assembler] review.NopDead#nopBesideRefused(I)I: the header says REJECT ([UNSUPPORTED_INSN:i2b]), the manifest says ACCEPTED
STALE evidence result: assembler/review/M2-T2b/NopCallee.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: assembler/review/M2-T2b/NopDead.evidence.json (no active fixture and wired compiler produces it)
STALE evidence result: javac/review/M1-T1a/Refuse.evidence.json (no active fixture and wired compiler produces it)
evidence: 4078 method(s) judged, 4074 pass, 0 pending, 4 fail, milestone M3, 3846 differential result(s) read
```

The steps after `evidence --all` ran (`coverage rule`: ok). `AFFECTED=1 make deep` ran in a second scratch copy (section 4).

## 3. What the gate cannot show yet: the waiting fixtures

The M3 fixtures wait for the seven tasks; the gate above does not run them. They were run by hand with `--with-waiting`: the differential (`docs/notes/emitter-m3.md`, section 3), the build of generated code over all 55 packages of the waiting fixtures (`bin/achates fixtures lean --with-waiting --out build/t4b/genw tests/fixtures/java tests/fixtures/kotlin`, then `scripts/build-generated.sh build/t4b/genw`: "55 package(s), 43 with a recorded pass, 12 built with no warning, each executable lists its registry"; the fixpoint check ran on every package), and `fixtures golden --with-waiting` (missing goldens are listed, not failing). What would be red with the Done lines in: `docs/notes/emitter-m3.md`, section 5.

## 3b. The same copy with the Done lines written (simulation, not the gate)

In `build/t4b/copy1` (STATUS.md edited there only): with the lines of M3-T1c and M3-T4b under "Done this milestone", the gate is as in section 2 (the fixtures still wait: **M3-T3c has no Done line on `main`**, the fifth of the seven that nobody has written). With a line for M3-T3c as well, `make gate` stops at its fifth step, `achates fixtures build`: FAILED (59 errors, all `bound-target`, in `tests/fixtures/review/M3-T1c/{Depth.java, Kt.kt, NullIf.java}`, 32 + 13 + 14: `bound: n` on methods that have no parameter `n`), 24.6 s. So the Done lines cannot be written before the reviewer's files are right, and then the first red step after that is `diff` (item 1 of `docs/notes/emitter-m3.md` section 5).

## 4. `AFFECTED=1 make deep`

A second scratch copy, `build/t4b/copy2`: a commit of `git archive main` (branch `base`), then a commit of the branch tree (`Role: builder-trusted`), then the same eight sets switched off in the working tree only (so the commits stay legal for `make check-roles`). `bin/achates affected --since base`: modules `:frontend:cli :emit :lift :structure`; 0 of 81 conformance operations (the runtime is unchanged); 868 methods.

- The tier's fresh gate (`GATE_FRESH=1`): every step ok except `evidence --all` (the allowed red), and the tier stops there. Its table is in `build/t4b/copy2/build/deep-logs/d1.txt` (git-ignored); the steps before `evidence --all` are those of section 2, fresh.
- By hand, once each, as `tier_deep` would run them after the gate (`build/t4b/copy2/build/deep-logs/rest.sh`, `rest2.sh`):

| step | result |
|---|---|
| `./gradlew -q :frontend:cli:deepTest :frontend:emit:deepTest :frontend:lift:deepTest :frontend:structure:deepTest` | ok, 3,465 s. `emit`: `RandomFlowRunTest` 488.6 s, `ScaleFlowTest` 393.1 s, `GeneratedCodeTest` 147.4 s, `ScaleTest` 31.0 s; `cli`: `GeneratedKotlinTest` 440.5 s; `lift`: `RandomProgramTest` 326.7 s, `RandomBranchTest` 49.6 s; `structure`: the rest of the 3,465 s; 0 failed |
| `bin/achates conformance --ops all --affected --since base --profile deep` | 0 of 81 operations affected: nothing to run |
| `bin/achates diff --method all --affected --since base --profile deep` | **868 methods in 24 units pass, 4,394,375 rows, 0 mismatches**, 339 s |
| `generator at scale (9999 programs, fresh seed)` | **not run**: about 16 hours on this host (STATUS.md, "Needs a human", the M3-genheap entry); the tier adds it because every generated unit is affected. The count and the chunk are not changed |

(The first by-hand run of the last two used `--since main`, which in this copy names the branch itself and so found nothing affected: 0 of 0; the table is the run with `--since base`.)
