# What makes a generated package expensive to build: the probe of M4-T11a

`plan/M4.md`, "Carried from M3-S4", reducer item 1, "A probe first"; `plan/M4-tasks.md`, M4-T11a. Written 2026-10-05 by the builder-trusted of branch `M4-T11a`. **No product file changed**: every form is a rewrite of a copy of `Funs.lean`, and every other change is a line of a scratch `lakefile.toml`.

## Result

- **No form of the emitted text cuts the build.** Ten forms were measured: the 12 % of `Funs.lean` that is `-- line N` comments, the 17 % that is `_root_.`, explicit binds in place of `do`, types written, dead lets dropped, and all of them together (a text 25 % smaller). Each leaves the Lean step and the C step inside the noise (Lean CPU −5 % at most, with all of them together), and the C file the compiler writes keeps its size or grows. The cost follows the elaborated terms, not the characters. The "45 CPU s per MB of `Funs.lean`" of `docs/notes/gen-step-heap.md` holds when a package has more code; it does not hold when the same code is written in fewer bytes.
- **Two settings of the build do cut it, and neither is in a generated module**: `compiler.reuse = false` in the package's `leanOptions` (−4 % of the build) and `-fno-inline-functions` in its `moreLeancArgs` (−17 %); together −22 %. They change the lines of `lakefile.toml` that `LeanPackage` (`frontend/cli`) writes, so no Lean golden changes and no trusted code. The model they build is 1 % slower in a tight loop. The C flag is the person's decision (M3-genfast, `docs/notes/gen-step-heap.md`).
- **Recommendation for M4-T11b: it has no form to take.** Closing it without a change leaves the Lean goldens as they are, and M4-T4a and M4-T4b go on in the current form (the case "the current form stays" of `plan/M4-tasks.md`, M4-T11b). That is a change of the plan, so it is the architect's: see "What this means for the plan".

## What was measured

- **The chunk.** Chunk `c0000` of M3's run, made again with the command of the plan: `bin/achates diff --method all --profile quick --no-fixtures --generated 25 --gen-seed 20261005 --gen-chunk 25`. Three packages (javac, ecj, kotlinc), 221 methods each, 663 methods and 145,077 rows in all, 0 mismatches. `Funs.lean` is 669,268 bytes (javac), 631,167 (ecj), 710,310 (kotlinc).
- **The host.** Four visible cores and a quota of two (`/sys/fs/cgroup/cpu.max`: `200000 100000`), shared with other agents' sessions: the load was 1.7 to 20 during the runs. **CPU is user + system seconds of the step and its children (`wait4`).** One reading moves by about 10 % with the load, which is more than most forms differ, so the table of forms is the smallest of three readings, taken in turns (form 1, form 2, … then round 2), and the other tables say how many readings they are.
- **The toolchain.** Lean v4.34.1 and its own clang (`versions.toml`). Each step of `lake build` was run by hand with the command that `lake build -v` prints, and with the module setup that Lake writes (`--setup`: the package name `gen` is in the C names, so `Funs.c` has the size of Lake's, 4,051,423 bytes for javac).
- **How a form reaches the differential without a product change.** `diffform.sh` runs the product's `achates diff` unchanged, with two stand-in classes in front of the product's jar (`shadow/achates/cli/Rewrites.java`, which has the product's API and passes `Funs.lean` through `forms.py`; `LeanBuild.java`, which adds `moreLeancArgs`). The package is then written, built and compared as it always is.

## Where a unit's build goes

One chunk, base form, javac (the rows of the other two compilers were measured at other loads; read each column down):

| | javac | ecj | kotlinc |
|---|---|---|---|
| `Funs.lean` bytes | 669,268 | 631,167 | 710,310 |
| `Funs.c` bytes | 4,051,423 | 3,943,323 | 4,194,175 |
| `lean` on `Funs`, CPU s | 17.9 | 16.1 | 18.5 |
| `clang -O3` on `Funs.c`, CPU s | 18.6 | 17.1 | 19.1 |
| `lean` on `Bridge` and `Main`, CPU s | 2.6 | 2.4 | 2.6 |
| `clang -O3` on their C, CPU s | 3.6 | 3.2 | 3.6 |
| sum of the steps | 42.8 | 38.8 | 43.8 |
| the whole `lake build` (two readings for javac) | 47.4, 48.4 | 47.3 | 50.2 |

(`results/stages-run1.tsv`, `results/whole-run1.tsv`. The whole build is 4 to 8 s more than the steps: the other modules, the replay of the 13 modules of `AchatesExec`, the link.)

- **`Funs`: 42 % Lean, 43 % C. `Bridge` and `Main`: 14 to 15 %**, for 12 % of the text of `Funs` (70 KB and 13 KB of Lean become 807 KB and 374 KB of C). That share is the same whatever form `Funs` has, and is for M4-S2's reading of the reducer's item 2: sharing a build across compilers cannot reach it, since a package has its own `Bridge`.
- **Inside the Lean step** (Lean's profiler, `-Dprofiler=true`, cumulative, javac base, 17.3 s wall; `results/profile-base-javac.txt`): the `do` element elaborator 5.1 s, elaboration 1.0 s and typeclass inference 2.7 s (together 36 % of the profile's sum); `partial_fixpoint` pre-definitions 3.5 s and the kernel's check 1.9 s (21 %); the compiler, LCNF base 2.4, mono 1.0, impure 0.4 s, IR and C generation 0.2 s (21 %); parsing 1.0 s, linting 0.7 s, sharing of expressions 1.0 s, serialization 0.7 s, the import 0.3 s and time that Lean does not account for 1.5 s. The sum is more than the wall time, the profiler's own cost.
- **Inside the C step** (`clang -ftime-report`): machine code generation 56 % (instruction selection alone 24 %), the optimizer 40 %, the front end 3 %. The time follows the size of the code after inlining. The C has 125,746 lines, 3,560 functions and 1,466 closed-term cells; a bind's error arm (`throw` and `div`, with the reset and reuse of the cell) is some 35 lines of it in the function read for this (the first loop of the chunk).

## The forms

Javac's chunk, **smallest of three readings taken in turn** (`rounds.py`; `results/rounds-javac.tsv`). The C column is the size of `Funs.c` and the clang column the CPU of `clang -O3` on it; forms with the same C file share one reading (`sha` in the results file).

| form | `Funs.lean` | `Funs.c` | Lean s | clang s | rows equal, 0 mismatches | fixpoint check | D3 spike |
|---|---|---|---|---|---|---|---|
| base | 669,268 | 4,051,423 | 18.3 | 19.5 | (663 pass, 145,077 rows) | 164 / 311 | ok |
| `comments+root`: no `-- line N`, no `_root_.` | 477,232 (−29 %) | 4,051,423 | 18.0 | 19.5 | yes | yes (with `binds`) | ok (comments, `binds`) |
| `binds`: `e >>= fun x =>` and term lets, no `do` | 677,176 | 4,051,423 | 18.6 | 19.6 | yes | yes | ok |
| `typed+binds`: the type of every bound variable that a runtime operation or a function of the file gives | 715,754 | 4,051,423 | 18.9 | 19.6 | yes | yes | see below |
| `deadlets`: pure `let` that nothing reads dropped | 650,167 | 4,051,445 | 18.0 | 20.1 | yes | | |
| all of them (`deadlets+comments+root+typed+binds`) | 498,980 (−25 %) | 4,051,445 | 17.4 | 19.7 | yes | | |
| `consts`: each literal a constant of the module | 757,746 | 4,474,547 | 19.2 | 19.8 | yes | | |
| `noreuse`: `set_option compiler.reuse false` | 669,300 | **3,327,936 (−18 %)** | 18.2 | **18.5 (−5 %)** | yes | yes | |
| `noclosed`: `set_option compiler.extract_closed false` | 669,309 | 3,475,895 | 18.5 | **22.1 (+13 %)** | yes | | |
| `partialdef` (diagnostic, not a form): `partial def` for `def … partial_fixpoint` | 666,551 | 4,162,550 | **14.4 (−21 %)** | 20.5 | | | |

The same forms on ecj and kotlinc, one or two readings each at other loads (`results/stages-run1.tsv`), say the same: the Lean step moves by no more than the spread of base's own readings (ecj 16.1 → 15.7 to 16.3, kotlinc 18.5 → 17.6 to 18.9). The exploring run of javac with one reading per form is `results/stages-explore-javac.tsv`.

What each result says:

- **Comments, `_root_.`, `retok`, `typed`: nothing.** The text is parsed once (1.0 s of 17), and a name is a resolved `Name` after that. `typed` was the reading of "types written where inference runs now": 2,499 binders were given their type, and the profile's typeclass inference did not move (2.21 s and 2.58 s in base, 2.36 s and 2.65 s in `typed+binds`, two readings each, `results/profile-typed-binds.txt`). Which instances it is spent on was not itemized.
- **`binds` is the same program.** The `do` element elaborator disappears from the profile and the ordinary elaborator takes its time (at a load of 20, base has `do` 9.2 s and elaboration 2.0 s, `binds` has elaboration 10.1 s: `results/profile-forms-loaded.txt`). The compiled C has the same size (the file is not byte for byte the same: 1,195 of its 125,746 lines differ, in the numbers of temporaries such as `v___y_697_` against `v___y_696_`), and the clang time is the same. `partial_fixpoint` accepts it (the fixpoint check, below).
- **`bif` (`cond` in place of `if` on a `Bool`) is not valid:** `partial_fixpoint` cannot prove a body monotone through `cond` (`Could not prove 'gen.G0000.a0.loop0' to be monotone in its recursive calls`). It was tried for the `Decidable` instance of each `if`, and it is out.
- **`consts` and `noclosed` are worse.** The literals of generated programs are mostly different random values, so a constant for each is a `def` more and no closed term fewer; and without closed-term cells the C is smaller but `clang` is 13 % slower on it.
- **`noreuse` is the one setting that helps the C.** No reset or reuse code: the C is 18 % smaller and `clang` 5 % faster; the Lean step is unchanged. It is the same C whether it is a `set_option` of `Funs.lean` or a `leanOptions` entry of the lakefile (3,327,936 bytes both ways), so it needs no change of the text.
- **`partialdef`: the cost of D2's `partial_fixpoint` is 21 % of the Lean step** (in the profile at a load of 20: pre-definitions 6.3 s → 1.7 s, kernel 2.8 s → 0.2 s): the monotonicity proofs and the kernel's check of 311 fixpoints in 533 definitions. It is information for the architect only: `partial def` is not a form Achates can take (the model's meaning, D2). The loops are 311 of 533 definitions of the chunk.
- **Lean's own options** (one reading each, `results/stages-explore-javac.tsv`): `-DElab.async=false` 17.8 s (base 18.4), `-Ddebug.skipKernelTC=true` 17.4 s, `-Dlinter.all=false` 18.4 s. None is worth a change; `skipKernelTC` would also drop the kernel's check of the definitions, and `linter.all=false` would drop the linter that rule 4a of `docs/naming.md` relies on (`constructorNameAsVariable`).

### The meaning is kept

- **The differential** (`diffform.sh FORM [FLAGS]`; `results/differential.txt`): for every form of the table, the unit rows are **221, 221 and 221 methods pass, 48,359 rows each, 0 mismatches, 0 timeouts** on javac, ecj and kotlinc, as for the base form; with `-fno-inline-functions` also (`base` and `noreuse`). The rows compared are the same inputs (the seed is fixed), so equal counts with no mismatch are rows equal to the JVM's, as the original's were.
- **The fixpoint check of `scripts/build-generated.sh`** on javac's package in the forms `binds`, `typed+binds`, `noreuse` and `comments+root+binds`, built with `lake build` (no warning, error or `PANIC` line in any log): `jresult fixpoints checked: 164 in Types, Consts, Funs, Bridge, Main; partial_fixpoint functions: 311`, and 311 lines `partial_fixpoint` in `Funs.lean`, as the base form.
- **D3's templates** (`lean/Spikes/D3.lean`: the spec lemmas and `jstep`/`jstep*` over the models in the emitter's shape): `d3check.py` writes its five models in a form and the file is elaborated again. `binds` and `comments+binds` give the five `#print axioms` lines of the original, the proofs unchanged. **`typed+binds` does not elaborate there, and that is the spike, not the form:** the spike has its own `JInt` in `namespace D3`, and `typed` writes `_root_.JInt`. It is no candidate anyway (no gain).

## What does cut the build

The settings go in the package's `lakefile.toml` (`leanOptions = { autoImplicit = false, compiler.reuse = false }`, `moreLeancArgs = ["-fno-inline-functions"]`), which `LeanPackage` writes and which is not a golden (`docs/naming.md`, "The package"). Whole `lake build`, CPU s (`wholebuild.py`; `results/whole-run1.tsv`):

| | javac (2 readings) | ecj | kotlinc |
|---|---|---|---|
| base | 47.4, 48.4 | 47.3 | 50.2 |
| `compiler.reuse=false` | 45.9, 45.9 (−4 %) | 44.9 (−5 %) | 48.2 (−4 %) |
| `-fno-inline-functions` | 39.9, 39.5 (−17 %) | 38.9 (−18 %) | 41.0 (−18 %) |
| both | 37.4, 37.2 (−22 %) | 36.6 (−23 %) | 38.6 (−23 %) |

- **`clang` on javac's `Funs.c`** (smallest of two readings, `results/clangflags-javac-2.tsv`; one reading each in `-javac.tsv`): `-O3` 20.3 s; `-O3 -fno-inline-functions` 14.2 s (−30 %, and `-fno-inline`, which also stops the always-inline functions of `lean.h`, gives the same); with `-O2` 14.5 s and with `-O1` 13.5 s. The levels alone do not help (one reading: `-O2` 21.1, `-O1` 19.1, `-Os` 20.6, `-O3` without vectorization and unrolling 20.3; `-O0` is 2.7 s and the object 70 % larger; M3-genfast measured 1.8 s). So it is the inlining of the generated functions into each other, not the optimization level, that costs.
- **What it costs the model** (`modelspeed.py`, `results/modelspeed-*.txt`): 175 scalar methods of the chunk, 1,000 calls each, 3.28 and 3.31 s (base), 3.27 (`reuse`), 3.40 (`-fno-inline-functions`), 3.40 and 3.42 (both): +3.5 %, most of it the start of the 175 processes. A tight loop (`spin/`, a hand-written method in the emitter's shape: 4 calls of 3,000,000 iterations): 8.84 s (base), 8.90, 8.92, 8.95 s (+1.2 % for both), the same outputs. The differential above ran with the flag: the same rows.
- **The step's CPU.** At 22 % of a build, and a build of about 34 of the 42 CPU s of a unit (`docs/notes/gen-step-heap.md`), 1,200 units use about 2.5 of M3's 18.6 CPU hours less (−13 % of the step). That is a projection from one chunk, not a run.

Two things the settings are not: they are not a change of what is tested (the differential, the conformance runs and the gate's builds all go through `LeanPackage`'s lakefile, so one change reaches all of them, and `AchatesExec` itself is built by `lean/lakefile.toml` as before); and they are not free of the person's say: `-fno-inline-functions` changes the binary that the differential tests (by 1 % in speed on a loop, and a model that times out at the 2 s of D13 does so a little earlier), which is the kind of change that decision "M3-genfast" kept for the person.

## What this means for the plan

1. **M4-T11b** ("smaller emitted Lean": `docs/naming.md`, the emitter, every Lean golden, a reviewer step, the re-emitters of four review sets) **has nothing to take from this probe.** The forms it would rewrite the goldens for cut nothing. Its brief says what happens if the review rejects it: "the current form stays, M4-T4a and M4-T4b go on in it". The probe reaches the same place without the three rejections. M4-T4a waits for M4-T11b in `plan/M4-tasks.md`; the architect (or the operator, by `ops/finish`) decides whether to release it now.
2. **A small builder task for the two settings** would be the lever, in `frontend/cli` (`LeanPackage.lakefile`, a test of its text, the memo keys of the packages that read the lakefile, `docs/testing.md`), with the person's answer on the C flag first. `compiler.reuse = false` alone is −4 % and needs no decision beyond the architect's. M4-T11c ("the step in idle slots") is the nearest task; it could carry this or sit beside it.
3. **For M4-S2 (the reducer's item 2 and the other levers):**
   - the Lean step is fixed at about 18 s per 25 programs by the terms: 21 % of it `partial_fixpoint` (pre-definitions and the kernel's check; the join points of a function in a cycle are functions of the block, `docs/naming.md`, "Control flow (M2)"), 21 % the compiler, 36 % `do` and elaboration and instances, the rest parsing, linting, sharing and serialization (shares of the profile's sum);
   - `Bridge` and `Main` are 14 % of a build and grow with the number of methods (28 ms of CPU a method, against 165 ms for `Funs`): each entry of `Bridge` is an instance of `Bridge.respond` or `respondOn` of its own, and a table of type descriptors read by one generic entry would be a change of the runtime's bridge (trusted), not of the emitter's text;
   - nothing here changes the count (9,999 programs), `--gen-chunk`, the profile or a comparison.
4. **A lead the probe did not follow**: a pass of the emitter that fuses `check.divisor d` with the division that follows (`AchatesProof.Runtime.idiv_eq_check`: `idiv a b` is the check followed by the quotient), or `check.nonnull` and `check.index` with the load, would remove binds, and each bind is an error arm of the C. It is not a form: `docs/naming.md` ("Generated code", after `docs/ir-spec.md` section 5) says statements are never merged or dropped, and the generator's programs have 392 divisions and 200 array checks in 13,705 lines, so the gain is a few percent at most. Not measured.

## Decided at M4-decide (2026-10-05)

Added by the architect, with decision "M4-decide" in `docs/decisions.md` (the person's decisions of 2026-10-05). The sections above are the probe's, unchanged.

- **The settings.** The person said yes to `-fno-inline-functions`. `compiler.reuse = false` was the architect's call, and it is yes. **M4-T11d** (builder) writes both into the lakefile that `LeanPackage` writes, and puts them in the differential's key. A unit's key hashes its modules and manifest today, not its lakefile. `lean/lakefile.toml` does not change.
- **M4-T11b closes with no change.** No form of the text cut the build, so no Lean golden is rewritten, and M4-T4a no longer waits for it.
- **The lever left in the Lean step is D2's `partial_fixpoint` machinery**, for M4-S2 to consider. That is the monotonicity proofs and the kernel's check of the fixpoints, about 21 % of the Lean step (the `partialdef` row of "The forms": 18.3 → 14.4 s; at a load of 20, pre-definitions 6.3 → 1.7 s and the kernel 2.8 → 0.2 s). In this chunk, 311 of 533 definitions are fixpoints.
  - `partial def` is not a way to get it: it changes the model's meaning (D2).
  - A change there is a change of D2's form, for example fewer fixpoints per method or cheaper monotonicity proofs. That is trusted code and a reviewed change (decision "D2 sealed"), not a form of the text.
  - The lever is in the Lean step only. The C step and `Bridge` and `Main` (14 % of a build) are outside it.
- **What "long" is.** The reducer's item 2 is planned at M4-S2 only if the step takes over 2 hours at 4 cores (the person). M4-genrun1 measures it, after M4-T11d, M4-T14 and M4-T11c. M3's step took 6 h 07 min. This note's projection, −13 % of the step's CPU from the settings, is not a run.

## Commands

All from the repository root (a fresh worktree needs `bin/achates` built and `lake build AchatesExec` once; scratch is `build/t11a/`, git-ignored). `export PYTHONDONTWRITEBYTECODE=1 TMPDIR=$PWD/build/t11a/tmp; mkdir -p $TMPDIR` first.

```
# the chunk (writes the three packages to build/gen/s20261005-n25/lean/<compiler>/c0000; 2 minutes)
bin/achates diff --method all --profile quick --no-fixtures --generated 25 --gen-seed 20261005 --gen-chunk 25

# the tables of "Where a unit's build goes", and of the whole builds (the sources copied without .lake; about 40 minutes)
docs/notes/lean-size-probe/table.sh RUN                       # -> build/t11a/RUN/table-stages.tsv, table-whole.tsv
# the table of the forms: smallest of three readings, in turns (about 20 minutes)
python3 docs/notes/lean-size-probe/rounds.py --lean lean --src build/t11a/RUN/src/javac/c0000 --work build/t11a/RUN-rounds --rounds 3 \
    base comments+root binds typed+binds deadlets deadlets+comments+root+typed+binds consts noreuse noclosed partialdef

# one form by hand: the text, the steps of lake with their CPU, and the profile of the Lean step
python3 docs/notes/lean-size-probe/forms.py binds < build/t11a/RUN/src/javac/c0000/Funs.lean > Funs.binds.lean
python3 docs/notes/lean-size-probe/measure.py --lean lean --src build/t11a/RUN/src/javac/c0000 --work build/t11a/m/binds --form binds --reps 2 --rest --profile
python3 docs/notes/lean-size-probe/wholebuild.py --src build/t11a/RUN/src/javac/c0000 --work build/t11a/w/both --leanopts compiler.reuse=false --leancargs=-fno-inline-functions
python3 docs/notes/lean-size-probe/clangflags.py --pkg build/t11a/RUN/src/javac/c0000 build/t11a/m/binds/.lake/build/ir/Funs.c --reps 2 "-O3" "-O3 -fno-inline-functions"
python3 docs/notes/lean-size-probe/modelspeed.py build/t11a/w/base/.lake/build/bin/main build/t11a/w/both/.lake/build/bin/main --calls 1000

# the meaning: the differential on a form (and flags), the fixpoint check, D3's templates
docs/notes/lean-size-probe/diffform.sh noreuse "-fno-inline-functions"
(cd lean && lake build AchatesProof.FixpointCheck)
python3 docs/notes/lean-size-probe/wholebuild.py --src build/t11a/RUN/src/javac/c0000 --work build/t11a/w/fc --form binds
printf 'import Main\nimport AchatesProof.FixpointCheck\n\n#assert_all_jresult_fixpoints_in Types Consts Funs Bridge Main\n' > build/t11a/w/fc/.lake/FixpointCheck.lean
(cd build/t11a/w/fc && lake env lean .lake/FixpointCheck.lean)
python3 docs/notes/lean-size-probe/d3check.py binds lean/Spikes/D3_binds.lean && (cd lean && lake env lean Spikes/D3_binds.lean)   # then remove the copy
```

`forms.py` documents each form in its header. The files of the probe are in `docs/notes/lean-size-probe/`, the raw results in `results/`. `spin/` is the hand-written loop (`Funs.lean`, `Bridge.lean`, `Main.lean`; with the `lakefile.toml` and the two empty modules of a generated package around it).
