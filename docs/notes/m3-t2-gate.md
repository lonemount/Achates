# The gates of M3-T2 (builder-trusted, 2026-10-03)

Branch `M3-T2`, commit `075784f` (two commits on `main` at `6ff5dc7`; `git merge main` right before the gate: already up to date).
`make t0` at each commit: ok (4.4 s warm; the first run of each commit was cut over its budget by the Gradle tests in this fresh
worktree, as `docs/notes/m3-switch-trial.md` and the session note on a cold worktree say, and passed after one foreground run of
`./gradlew test`).

## 1. `make gate` in the worktree: FAILED, on the reviewer's set, as the plan says it must

One run, 236.0 s of 600. **`review fixtures: M3-D2spike`: FAILED (1)**, which cancelled `M0-T6`, `M2-T2b` and `build of generated
code` and left the rest unstarted (the tier stops at the first failure). The set is the reviewer's; `plan/M3-tasks.md` (M3-T2,
"Reviewer") says the reviewer of this branch extends it to the new operations. The five lines that failed, all from one cause:

| line of `tests/fixtures/review/M3-D2spike/run.sh` | what it printed |
|---|---|
| check 2, `tools/Library.lean` | `error: no ground argument for the binder type Type`: the probe builds a ground argument from `BitVec`, `Bool` and `Nat` binders and meets the implicit `{α : Type}` of `aaload` (and of `aastore`, `arraylength`, `checkNonnull`, `checkIndex`, `isnull`, `notnull`), and has none for `JArrayRef JInt` either |
| the sealed set it prints | `fewer than 36 sealed operations listed (0)` (the abort above) |
| `Java` names written by the goldens | `not sealed: checkDivisor` (twice: the list is empty) |
| check 3, `tools/Compiled.lean` | `.real calls for 0 operations (29 at the review)` (it reads the same list; it wraps 36 operations and does not know the 41 new ones) |

Run alone, before the gate: `bash tests/fixtures/review/M3-D2spike/run.sh`, 42 s wall, the same five lines; the 14 shapes, the
package of `D2Shapes`, the 12 goldens and the six plants all `ok`.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.6        -        -
install the achates command                  ok                  0.2    599.2      0.3
achates fixtures lint                        ok                  0.6    598.7      0.6
achates fixtures build                       ok                  1.5    598.1      1.7
achates fixtures list                        ok                  0.8    596.5      0.8
no forbidden keyword in AchatesExec          ok                  0.0    595.6      0.0
mutation runner self-test                    ok                  3.6    595.6      3.5
make check-promise                           ok                  0.0    591.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    599.3      0.0
review fixtures: M3-D2spike                  FAILED (1)        218.9    585.6     77.2
gradle build                                 ok                  6.9    598.7      0.8
review fixtures: M0-T6                       cancelled             -        -        -
review fixtures: M1-T6                       ok                152.8    585.7     51.5     1.11     46.2
review fixtures: M2-T2b                      cancelled             -        -        -
build of generated code                      cancelled             -        -        -
coverage rule (achates coverage)             ok                  2.2    595.6      1.0
evidence --all                               skipped (M3)          -        -        -
total                                        FAILED            236.0    600.0
```

## 2. The same gate in a scratch copy without that one set: ok, 593.4 s of 600

So that the steps after the failure are judged, the same commit was run in a scratch copy (`git archive HEAD | tar -x --exclude
'*review/M3-D2spike*'` into `build/m3t2/gatecopy`, a fresh `git init`, as the M2-S3 trial did; the set and its twelve goldens
left out, nothing else). **This is not the gate and does not stand for it**: the real gate is red until the reviewer extends the
set. It shows that nothing else of the gate depends on the new operations being absent. It took three runs because of the copy,
not the change: the first stopped at `review fixtures: M2-T6a` (the copy's `bin/achates` had no install directory: the install
step is memoized and did not make one; fixed by `./gradlew :frontend:cli:installDist` in the copy), the second at `M3-S1` (a crash
of `clang` compiling `Bridge:c.o`, exit 135, in a run with the ECJ package of the same code building fine beside it; not repeated
on the third run, and the steps that had passed were memoized by then).

The third run's table (steps that passed in an earlier run of the copy are `ok (memoized)`):

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.4    598.9      0.3
achates fixtures lint                        ok                  0.9    598.2      0.7
achates fixtures build                       ok                  2.0    597.2      1.8
achates fixtures list                        ok                  0.9    595.2      0.8
no forbidden keyword in AchatesExec          ok                  0.0    594.2      0.0
mutation runner self-test                    ok (memoized)       0.0        -        -
make check-promise                           ok                  0.0    594.2      0.0
lake build AchatesExec AchatesProof conformance ok (memoized)       0.0        -        -
gradle build                                 ok                157.2    598.2      1.0
golden IR and Lean of the fixtures           ok                 26.1    534.1      5.8
make check-roles                             ok                  0.0    507.7      0.0
review fixtures: M0-T3b … M3-S1 (22 sets)    ok (7 memoized)   see the log; 16.4 to 148.4 s each, factor 1.03 to 1.69
build of generated code                      ok                259.1    588.5    241.4
conformance --profile quick                  ok (memoized)       0.0        -        -
determinism check (extract, lean twice, cmp) ok (memoized)       0.0        -        -
diff --profile quick, fixtures + generated   ok                299.4    329.1    360.0
coverage rule (achates coverage)             ok (memoized)       0.0        -        -
review fixtures: M1-T4b                      ok                 22.5     29.4     25.0     none     25.0
evidence --all                               skipped (M3)          -        -        -
total                                        ok                593.4    600.0
```

What the run says about the runtime:
- **The build of generated code:** 53 packages (9 with a recorded pass, 44 built), no warning, the fixpoint check of M2-T3a on each: the new operations do not disturb an M2 package, and `Java.Array` is on the path of every one (they `import AchatesExec`).
- **The differential:** `4685 method(s) in 504 unit(s): 4685 pass, 0 fail, 0 not modeled, 0 error(s); 1149985 row(s), 0 mismatch(es); 0 memoized`, a full run of this tree's key (the runtime changed, so no result was reused).
- **Conformance** (second run of the copy, first column of the second table): `37 operation(s) run, 0 failed`. No case file exists yet for the 41 new names (M3-T7), so the quick profile runs the M1 and M2 ones; it did not run `i2b` and the others. **This is the gap that the conformance cases of M3-T7 close.**
- **Determinism:** `530 IR document(s) and 371 package file(s) identical in two runs`.
- The goldens: `2650 module(s) in 530 package(s), 2650 equal, 0 failure(s)`: no golden of an M2 fixture changed.
- **Coverage:** `coverage M3: ok (89 of M3's own listed … as pending)`.

## 3. `AFFECTED=1 make deep`: ok in a scratch copy, 1,589.0 s

In a second scratch copy with `main` (`6ff5dc7`) as its base commit and the branch's tree in the commit on top, the reviewer's
set and its twelve goldens deleted in the working tree only (so `--since main` names this change; `make check-roles` reads the
commits and wants the author's role in the trailer, which is why the set is not deleted in the commit). In the worktree itself
`make deep` stops at the same set, because `tier_deep` runs the gate first. Three runs: the first stopped at `make check-roles`
(my scratch commit had no `Role:` trailer), the second at `review fixtures: M2-T3b: OVER CAP` (judged 60.8 CPU s against 60, at
a factor of 1.16, with an experiment of mine running beside it; the next run measured the set at 41.8). The third, alone on the
host:

| step | result |
|---|---|
| the gate's steps, run fresh where `make deep` runs them fresh (conformance quick 37 operations; determinism 530 IR documents; the differential 4,685 methods) | ok (the differential 660.0 s and 450 CPU s: it reads no memo) |
| `gradle deepTest (affected since main)` | ok, 749.7 s (the deep tests of `:frontend:cli` and `:frontend:emit`: their build files name `lean`) |
| `conformance --profile deep --affected` | `0 of 37 operation(s)`: no operation is affected (no case file mentions a new definition, and none of the old ones changed) |
| `diff --profile deep --affected` | `93 of 4685 method(s) in 16 unit(s)`: 93 pass, 0 fail, 0 not modeled, 0 errors, **483,973 rows, 0 mismatches**; the 93 are the methods described below |
| `generator at scale`, `review fixtures, left-out paths and --deep` | `skipped (AFFECTED)`: nothing generated is affected; the left-out-paths proof of the review sets is not part of an affected run |
| total | ok, 1,589.0 s |

`bin/achates affected --since main --list operations` for the change: empty. `--list methods`: **93, and they are not about the
change**: they are every method of the nine fixtures whose names hold a word the emitter escapes (`NamesAxiomMethod`,
`NamesSorryMethod`, `NamesUnsafeMethod`, `NamesFourWord{Classes,Repeat,Vars}`, `NamesOverloadKeyword`, `NamesPackageWords`,
`review/M1-S1/LeanNames`). The block of such a method starts at a comment whose id is written with `\x41`-style escapes
(`-- spec.Names\x41xiomMethod#\x41XIOM(I)I (javac)`), `LeanBlocks.split` does not unescape it, so the id of the method
(`spec.NamesAxiomMethod#AXIOM(I)I`) has no block, and `Affected` then takes the method as affected whenever *any* runtime
definition is dirty (`tokens.containsKey(id) ? runtime.touches(...) : !runtime.dirty().isEmpty()`). Checked: `RuntimeChange`'s
dirty set for this change is exactly the 50 new definitions (9 types and plumbing, 41 operations); no token of the package of
`NamesAxiomMethod` touches one (`docs/notes/arrays-m3.md`, section 3, gives the probe). So any edit of the runtime makes t0's
`diff --affected` run these 93 (5,580 rows, 43 s in the first t0 of this branch at a loaded host); it is a finding for M3-T13a,
whose keys use the same reading (`STATUS.md`, "Findings"). `--list modules`: `:frontend:cli`, `:frontend:emit` (their build
files name `lean`).


## 4. Round 2 (builder-trusted, 2026-10-03): the reviewer's finding fixed; `make gate` failed only over its budget

Commit `179664b` (`JArray.allocDims` tests the count before it makes the row; decision "M3-T2" item 9). `make t0`: ok (32.4 s, then
19.0 s in the commit's own run; the first run of the session was cut over its budget by the Gradle tests of the fresh worktree and
passed after one foreground `./gradlew -q test :frontend:cli:installDist`, 71 s).

**The set that failed in round 1, alone** (`bash tests/fixtures/review/M3-T2/run.sh`, 8.6 s of wall at a host load of 15 to 20): ok.
`cases.txt`: the JVM answered 261 cases, the runtime agrees on all 258 that both answer (14 exhaustive sums); `Strict.lean`: the four
lines (`new int[0][MAX]` 0, `new long[3][0][MAX]` 3, `new long[0][MAX][MAX]` 0, `new int[0][-1]` throws), 0.3 s for the file
(round 1: killed within a second at 1.5 GB). `bash tests/fixtures/review/M3-D2spike/run.sh`: ok (the 77 operations, 224 pinned
statements all in the dump, 14 shapes, 12 goldens, plants), 21 s of wall.

**`run.sh --deep` does not run its plants to the end, for a reason of the script**, and the three plants were judged another way
(below). The watchdog `run_bounded` (line 64) sums the resident memory of the command and its children as
`rss=$(( rss + $(awk '/^VmRSS:/ { print $2 }' /proc/$c/status 2>/dev/null || echo 0) ))`; for a child that has exited and not been
reaped (a zombie has no `VmRSS` line) `awk` prints nothing and succeeds, so the `$(( ))` reads `rss + ` and bash stops with
`run.sh: line 64: rss +  : syntax error: operand expected (error token is "+  ")`. That ends the whole `if [ "$deep" = 1 ]` block
(the plants that follow do not run) and the script goes on to print `0 failed` and `all ok`. Two runs of `--deep` in this tree did it
(after the first plant in the first, before it in the second); round 1's reviewer saw all three plants run. A fixture is not mine to
edit (CLAUDE.md), so this is filed in `STATUS.md`, "Findings", for the reviewer. To judge the plants anyway: a copy of `run.sh` under
`build/m3t2-deep/` with that one line made safe (`v="$(awk ...)"; rss=$(( rss + ${v:-0} ))`) and `here` fixed to the fixture's
directory, run as `bash build/m3t2-deep/run-deep.sh --deep <root>`: **all ok, 57.7 s**: the interpreter, C1 and default JVM give the
same 261 answers; the `boolean[]` mask dropped: 8 lines differ from the JVM; `caload` sign-extending: 14 lines; **the counts below
the first of a `multianewarray` unchecked: 6 lines differ** (round 1: a kill by the watchdog; with `allocDims` fixed the plant is seen
as the reviewer's README said it would be, as wrong lines such as `multiBare 0 -1 => 0` against `throws NegativeArraySizeException`).
The copy is a scratch file, not the fixture and not the gate.

**`make gate` in the worktree** (`build/gate-logs/m3-t2-round2-run1.txt`, 11:04 on 2026-10-03, at a host load of 16 to 25 on 4 cores,
`main` at `6ff5dc7` already merged): **FAILED, over budget, 602.1 s of 600, every step that finished ok.** By CLAUDE.md ("a run that
fails only over its budget, with every step that finished ok, counts: record its table and the steps it cancelled, and do not rerun
it") it was not rerun.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.5    598.8      0.4
achates fixtures lint                        ok                  0.9    597.9      0.7
achates fixtures build                       ok                  2.0    597.0      1.9
achates fixtures list                        ok                  0.8    594.9      0.8
no forbidden keyword in AchatesExec          ok                  0.0    594.0      0.0
mutation runner self-test                    ok                  3.5    593.9      3.7
make check-promise                           ok                  0.0    590.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    599.0      0.1
diff --profile quick, fixtures + generated   OVER BUDGET        58.5     58.4     10.8
determinism check (extract, lean twice, cmp) OVER BUDGET         3.0      3.0      0.0
review fixtures: M3-S1                       OVER BUDGET        39.6     39.5     10.5
review fixtures: M1-T3                       OVER BUDGET        39.6     39.5      8.0
gradle build                                 ok                  2.0    597.9      0.9
review fixtures: M0-T5                       ok                116.3    441.4     23.5     1.03     22.8
review fixtures: M0-T6                       ok                135.5    272.8     28.8     1.11     25.7
review fixtures: M1-S1                       ok                 78.8    137.1     35.7     1.09     32.6
review fixtures: M1-T1a                      ok                 69.6    109.3     25.7     1.12     22.9
review fixtures: M1-T1d                      ok                 73.8    113.4     23.0     1.12     20.5
review fixtures: M1-T2                       ok                 50.3     58.1     20.2     1.05     19.1
review fixtures: M1-T6                       ok                161.8    581.8     39.3     1.12     34.8
review fixtures: M2-T1a                      ok                128.0    494.7     38.4     1.11     34.3
review fixtures: M2-T1d                      ok                132.0    324.9     33.8     1.10     30.7
review fixtures: M2-T1e                      ok                 83.8    419.8     27.2     1.03     26.4
review fixtures: M2-T2a                      ok                 84.9    335.9     20.9     1.03     20.3
review fixtures: M2-T2b                      ok                140.1    581.9     34.9     1.12     30.9
review fixtures: M2-T3a                      ok                 78.5    192.7     18.7     1.09     17.1
review fixtures: M2-T3b                      ok                 86.7    581.7     49.0     1.12     43.4
review fixtures: M3-D2spike                  ok                137.9    249.6     34.1     1.09     31.1
build of generated code                      ok                523.6    582.0    329.3
conformance --profile quick                  ok                 93.1    366.2     33.3
coverage rule (achates coverage)             ok                  1.9    594.0      1.2
evidence --all                               skipped (M3)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     18.0  took   6.7  cpu   2.3  factor 1.15
  at     44.7  took  11.5  cpu   2.5  factor 1.26
  at     76.4  took   8.6  cpu   2.3  factor 1.15
  at    105.0  took   7.2  cpu   2.2  factor 1.12
  at    132.3  took  10.6  cpu   2.4  factor 1.21
  at    162.9  took  12.1  cpu   2.2  factor 1.13
  at    195.0  took  12.3  cpu   2.3  factor 1.19
  at    227.8  took   5.8  cpu   2.2  factor 1.11
  at    254.5  took   9.6  cpu   2.0  factor 1.03
  at    284.1  took  10.7  cpu   2.2  factor 1.10
  at    315.0  took   9.1  cpu   2.3  factor 1.14
  at    345.0  took  14.3  cpu   2.3  factor 1.18
  at    379.4  took  10.2  cpu   2.3  factor 1.18
  at    409.6  took   6.5  cpu   2.2  factor 1.11
  at    436.4  took   9.8  cpu   2.2  factor 1.13
  at    466.2  took   8.5  cpu   2.2  factor 1.09
  at    494.8  took   9.6  cpu   2.3  factor 1.18
  at    524.4  took   6.7  cpu   2.2  factor 1.12
  at    551.2  took   4.9  cpu   2.4  factor 1.19
  at    576.8  took  21.8  cpu   2.1  factor 1.05
total                                        FAILED, over budget    602.1    600.0
```

- *Cut by the budget* (`OVER BUDGET`, each at its slice): `diff --profile quick, fixtures + generated` (58.5 s of 58.4), `determinism
  check` (3.0 of 3.0), `review fixtures: M3-S1` and `M1-T3` (39.6 s of 39.5 each, 10.5 and 8.0 CPU s).
- *Not started* (no row, and a memo hit would have one: `ok (memoized)`): `golden IR and Lean of the fixtures` and the `review fixtures` of `M0-T3b`, `M0-T4`, `M1-S2`, `M1-T4b` (the timed set that runs last and alone), `M2-S1`,
  `M2-T1c`, `M2-T6a` and **`M3-T2`** (the set of this review). Nothing in the table is red; `review fixtures: M3-D2spike` (the extended
  set, 137.9 s, 34.1 CPU s, factor 1.09) and `build of generated code` (523.6 s, 53 packages) and `conformance --profile quick` (93.1 s)
  ran and are ok; the 15 review sets that ran are ok.
- *What stands in for the sets the gate did not reach, and what does not.* The M3-T2 set ran alone (above), ok. The differential and the
  determinism check were cut, and no program of the corpus reaches `multianewarray` yet (the emitter is M3-T4b), so the change cannot
  alter either: `bin/achates affected --since main --list operations` is empty and t0's `diff --affected --profile smoke` ran 12.1 s,
  ok. That is a reading, not a run; the merge gate (`ops/merge`) runs every step and decides.
- `waiting entry matches no fixture: tests/fixtures/review/M3-T2/` (and the same for M3-T1a, M3-T1c, M3-T3a/b/c, the two ownership
  directories): the waiting lines of `STATUS.md` name directories that hold no `.java` or `.kt` fixture (the reviewer's sets are
  `run.sh` and tools), printed by `achates fixtures lint` as a note; it was printed before this change and is not an error.
