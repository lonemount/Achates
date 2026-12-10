# M3-S2: the evidence of the checkpoint (architect, 2026-10-04)

What decision "M3-S2" rests on. Everything ran in the agent container on branch `M3-S2` (`main` at `18700a0`, `Merge M3-T5`), with the tools on `main`. Scratch output went to `/tmp`; nothing of it is committed.

## 1. The coverage table against the fixtures

**Builds.** `bin/achates fixtures build --with-waiting --out /tmp/s2-built` built 963 fixtures (every waiting one included) with 12 errors, all in one reviewer's file (section 4). `bin/achates fixtures build --out /tmp/s2-active` built the 532 active fixtures, with 1,059 waiting parts and 0 errors.

**A scratch table first.** I appended two sub-tables to a copy of `plan/coverage.toml`. They asked, under javac and ecj and under kotlinc, for every M3 opcode and every stack form, the 14 `rule:<name>@<verdict>` items and every reason code the M3 pipeline reports. I ran `bin/achates coverage --with-waiting --built /tmp/s2-built --milestone M3 --table <copy>`:
- 2,157 active judged parts were counted, since the waiting ones count under `--with-waiting`.
- **Met under javac and ecj:** `ANEWARRAY`, `DUP_X2` and `DUP2_X2`; all 14 rule items; the codes `ALIAS_STORE`, `ALIAS_RETURN`, `AMBIGUOUS_PATH`, `NULL_ELEMENTS`, `UNKNOWN_EXTERNAL`, `UNSUPPORTED_INSN`, `FLOAT`, `INVOKEDYNAMIC` and `EXCEPTION_HANDLER`.
- **Missing under every compiler:** `UNSUPPORTED_TYPE`, `MONITOR` and `IRREDUCIBLE_CFG`. Only reviewers' sets trigger the first two, and those sets do not count (`docs/testing.md` section 9). The catalog plans the test writer's entries for them for M4: §2 `UnsupSynchronizedBlock`, `UnsupSynchronizedMethod`, `UnsupStringOps`, `UnsupStringParam`, `UnsupStringSwitch`; §3.7 `OwnMonitorBlock`, `OwnMonitorMethod`.
- **`IRREDUCIBLE_CFG` is met under `assembler`.** The fixture is `java/spec/UnsupIrreducible.asm` (M2). The tool accepts `assembler` as the compiler of a sub-table: the second scratch table had `[M3.asm]` with `compilers = ["assembler"]`.
- **Under kotlinc,** everything in the M3 list was met except `MULTIANEWARRAY`, `DUP_X2`, `DUP2_X2`, `DUP2`, `DUP_X1`, `DUP2_X1` and `SWAP`. `ANEWARRAY`, every descriptor, `tricky:narrow-compound`, the pitfall and corner tokens and all 14 rule items were met.

**The kotlinc probe** follows M2-S2's trial 4. It is one file, `tests/fixtures/kotlin/tricky/ProbeDup.kt`, in a scratch root (`/tmp/s2-scratch2`: `versions.toml`, `gradle/libs.versions.toml`, a `STATUS.md` with the milestone line, and a git repository). I built it with `bin/achates fixtures build --root /tmp/s2-scratch2` and ran `javap -c -p` on the class. It has twelve static methods:
- `a[i]++` and `++a[i]` used as values, on `IntArray`, `LongArray` and `ByteArray`;
- `a[i] += 5` on `IntArray` and `LongArray`;
- `m[i][j]++` on `Array<IntArray>`;
- `Array(n) { IntArray(n) }` and `arrayOfNulls<IntArray>(n)`;
- a swap through a local;
- `b[i] = a[i].also { a[i] = 7 }`.

kotlinc wrote `dup` once and **no** `dup_x1`, `dup_x2`, `dup2`, `dup2_x1`, `dup2_x2` or `swap`: it keeps every such value in a local (`istore`, `lstore`). Its two-dimensional arrays are `anewarray` with a loop, and `checkcast` on the rows. It never wrote `multianewarray`.

**The table as committed** (`plan/coverage.toml`: `[M3]`, `[M3.kotlin]`, `[M3.assembler]`):
- `bin/achates coverage --built /tmp/s2-active` (the gate's call) exits 0, with 229 of M3's own requirements listed as pending (all from waiting fixtures and missing case files).
- `bin/achates coverage --with-waiting --built /tmp/s2-built --milestone M3` exits 1. 550 of 594 requirements are met. The 44 missing ones are exactly the case files of the 44 new operations, which M3-F7 writes. Every requirement of `[M3.kotlin]` is met by the waiting Kotlin files.

## 2. The waiting lines

None of the 152 lines can go.
- Every line names the seven pipeline tasks, and four of them have no Done line: M3-T1c, M3-T3c, M3-T4b and M3-T16b.
- 129 of the files on a line are `ACCEPT` only and 7 mix `ACCEPT` and `REJECT`. An accepted array, narrow-type, null-test or `void` method needs the lifter (T1c), the verdict in the pipeline (T3c), the emitter (T4b) and the bridge (T16b).
- 6 files are `REJECT` only: `java/spec/` and `kotlin/spec/` `UnsupDoubleArray`, `UnsupObjectArray` and `UnsupPartialMulti`. Their headers give `FLOAT` and `NULL_ELEMENTS`. Today's lifter refuses them otherwise, as `bin/achates fixtures ir --with-waiting --built /tmp/s2-built --out /tmp/s2-ir <the six>` shows:
  - javac and ecj: `UNSUPPORTED_INSN:anewarray`, `UNSUPPORTED_INSN:newarray`, `UNSUPPORTED_INSN:multianewarray`, `UNSUPPORTED_INSN:arraylength`, `UNSUPPORTED_INSN:aload`, `UNSUPPORTED_INSN:areturn`, `UNSUPPORTED_TYPE:[[D`, `UNSUPPORTED_TYPE:[[I`;
  - kotlinc, in `UnsupDoubleArray.kt`: `UNKNOWN_EXTERNAL` for the intrinsics.

  So each of the six still needs M3-T1c.
- The directory lines (`java/ownership/`, `kotlin/ownership/`, the review sets) hold array programs only.

## 3. Reducer numbers

**Merge gates since M3-T13d.** `ops/merge` takes its lock, merges `main` into the branch (a merge commit with no trailer when the branch lacks `main`), runs `make gate` with its 600 s budget, then merges into `main`. The time from that merge commit to `Merge <task>` is therefore the gate's wall time plus a few seconds of role and promise checks. When the branch already held `main`, there is no such commit, and the time from the branch's last commit is only an upper bound.

| Merge into `main` (UTC) | Gate wall time | How read |
|---|---|---|
| M3-T13d, 2026-10-03 23:30 | more than one run (1,143 s) | merge commit `f23bb50` |
| M3-T16a, 2026-10-04 01:32 | ≤ 1,791 s, more than one run (the M1-T4b set was fixed after a red merge gate) | branch's last commit |
| M3-T13b, 01:40 | **≈ 455 s** | `83decbc` |
| M3-R2, 01:58 | more than one run (1,084 s) | `7f670ec` |
| M3-T3a, 02:38 | ≈ 409 s | `a48358f` |
| M3-F5, 06:13 | ≤ 115 s | branch's last commit |
| M3-R1, 06:38 | ≈ 335 s | `3443db3` |
| M3-F2, 06:44 | ≈ 101 s | `20e411e` |
| M3-F1, 06:59 | ≤ 98 s | branch's last commit |
| M3-F6, 07:16 | ≤ 99 s | branch's last commit |
| M3-F3, 07:26 | ≤ 88 s | branch's last commit |
| M3-T4a, 08:02 | ≈ 173 s | `5ee6ca2` |
| M3-T3b, 08:15 | ≈ 275 s | `7d193fa` |
| M3-T7, 08:26 | **≈ 534 s** | `87a9666` |
| M3-T5, 09:06 | **≈ 551 s** | `46dfb72` |

**The load of these runs is on record nowhere.**
- `scripts/gate.sh` prints no load average, only the probe's factors next to the review sets.
- `ops/gate` keeps the log on the host (`$HOME/.achates-logs/<task>/`), which a container cannot read, and it adds no load either.
- The branch gates of the same hours report host loads of 8 to 35.

**What M3-T5's merge gate spent.** The shared memo store keeps each step's wall seconds from its last pass (`$ACHATES_CACHE/gate/cost/`, `cost_record` in `scripts/gate.sh`). The gate writes them when it collects its steps at the end. The entries written at 09:05 to 09:06 UTC belong to M3-T5's merge gate, which merged at 09:06:16:

| Step | s |
|---|---|
| `diff --profile quick, fixtures + generated` | 223 |
| `conformance --profile quick` | 89 |
| determinism check | 88 |
| `gradle build` | 72 |
| build of generated code | 35 |
| golden IR and Lean | 19 |
| **17 review sets** that ran again | 1,232 in all |

The 17 sets and their times:
- `M3-D2spike` 110, `M3-R2` 106, `M2-T1a` 97, `M3-T3b` 92, `M3-T13a` 91, `M3-T12` 87;
- `M1-T6` 77, `M3-T1a` 77, `M1-T1d` 74, `M2-T1d` 74;
- `M2-T3b` 67, `M2-T1e` 66, `M3-T4a` 59, `M3-S1` 55;
- `M2-S1` 46, `M2-T6a` 32, `M3-T3a` 23.

Fifteen of the 17 declare `cli` in their `reads`, so any change to the CLI's build runs them again. `M3-T12` names the Gradle build files instead. `M3-T3b` has no declaration, so it keeps the whole-tree key. The steps ran side by side on four cores.

**One regeneration of IR and Lean** (`docs/notes/budget5.md` section 5): two extra regenerations cost about 10 CPU s in a gate of 1,000 CPU s or more. The golden step took 19 s of wall time in M3-T5's merge gate.

## 4. A reviewer's fixture that fails its build when its line goes

`tests/fixtures/review/M3-T1a/Nulls.java` (`7b6817f`, the M3-T1a review, round 1):
- It has a file-level `// bound: n in -3..40`. A bound in the file part applies to every method part.
- Six of its methods have no parameter `n`: `switchNull(I[I[I)I`, `objNull()I`, `lenNull()I`, `storeNull(I)V`, `paramNull([I)I` and `nullIndex([[II)I`.
- `achates fixtures build --with-waiting` reports `bound-target: bound 'n': no such parameter in review.Nulls#...` for each, under javac and ecj: 12 errors.

The file waits under `tests/fixtures/review/M3-T1a/`, so no gate sees it today. The day the last of the seven pipeline tasks writes its Done line, the fixture build of that task's branch fails here.

## 5. The gate of this branch

`make gate`, run once in the foreground on `ba2118d` (`main` at `18700a0`) in the agent container. From 09:28:10 to 09:31:50 UTC, `/proc/loadavg` went from 8.22 6.67 9.79 to 15.64 10.73 10.72. **ok, 219.5 s of 600**: every step was ok or memoized, none failed, none `OVER CAP`, and the probe factors were 1.00 to 1.05. Not rerun.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  1.0    598.4      0.4
achates fixtures lint                        ok                  1.6    595.9      0.8
achates fixtures build                       ok                  5.1    594.2      1.8
achates fixtures list                        ok                  3.2    589.0      0.9
no forbidden keyword in AchatesExec          ok                  0.0    585.7      0.0
mutation runner self-test                    ok                  8.9    585.5      3.2
make check-promise                           ok                  0.2    576.5      0.0
lake build AchatesExec AchatesProof conformance ok                 36.4    599.0     40.8
gradle build                                 ok                 16.2    595.9      0.8
golden IR and Lean of the fixtures           ok                 24.3    407.0      4.8
make check-roles                             ok                  0.2    385.2      0.0
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 64.4    471.7     22.4     1.00     22.4
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 82.3    465.7     40.0     1.00     40.0
review fixtures: M2-T6a                      ok                 32.8    417.7     12.3     1.00     12.3
review fixtures: M3-D2spike                  ok                 67.1    533.0     30.5     1.00     30.5
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 33.1    451.0     17.5     1.00     17.5
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 76.9    532.7     15.1     1.00     15.1
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 61.0    532.9     33.2     1.00     33.2
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
build of generated code                      ok                 28.6    533.0      8.6
conformance --profile quick                  ok                  9.9    455.6      4.8
determinism check (extract, lean twice, cmp) ok                 60.0    445.4     11.2
diff --profile quick, fixtures + generated   ok                 52.9    504.2     16.9
coverage rule (achates coverage)             ok                  4.2    585.7      1.1
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
evidence --all                               skipped (M3)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     67.0  took   4.4  cpu   2.1  factor 1.05
  at     91.4  took   5.4  cpu   2.0  factor 1.00
  at    116.8  took   8.2  cpu   1.9  factor 1.00
  at    145.0  took   4.6  cpu   1.9  factor 1.00
  at    169.7  took   9.0  cpu   1.9  factor 1.00
  at    198.7  took   7.2  cpu   2.0  factor 1.00
total                                        ok                219.5    600.0
```
