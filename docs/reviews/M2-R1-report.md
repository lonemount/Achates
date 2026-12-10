# M2-R1: the review sets under the gate's cap

Reviewer, 2026-10-02, branch `M2-R1`. Not the review of a branch: decision "M2-S2" item 6 gives each review set 60
CPU-seconds in the gate (two cores' worth of the 30 s of decision "M2-plan" item 9), and M2-T13 (builder) will make the
gate fail a set over it. This task measured every set and moved, in the four over the cap, part of each check behind
`run.sh --deep` (`make deep`). **A check moves; none is dropped**: the deep part of each changed set runs every check at
its former size; the gate part runs each kind of check on fewer inputs, so that a change that breaks a check still fails
the gate. No trusted path changed; the four sets' `README`s say what runs where.

## Every set alone, cold, before the change

`bash tests/fixtures/review/<set>/run.sh .` from the root (the gate's call), one after the other, in the agent container
(4 cores with a quota of two, `cpu.max 200000 100000`; the host at load 8 to 29 on its 4 cores and CPU pressure 50 to 94 %
all day, so the wall is the host's and **the CPU is the number to read**). CPU: user + system seconds of the processes the
set started and waited for (bash `time`), as the gate's `cpu` column counts them; "daemon": what the Gradle daemon's
processes spent meanwhile, read from `/proc/<pid>/stat` before and after (sets that run `./gradlew`; the jars were built).
`/usr/bin/time` is not in the image. Script: `build/m2r1/measure.sh` (scratch, not committed).

| Set | wall s | CPU s | daemon s | host load | over the cap |
|---|---|---|---|---|---|
| M0-T3b | 5.2 | 3.7 | | 17 | |
| M0-T4 | 11.0 | 9.9 | | 17 | |
| M0-T5 | 27.4 | 22.3 | | 18 | |
| M0-T6 | 39.4 | 28.5 | | 20 | |
| M1-S1 | 20.2 | 21.2 | | 22 | |
| M1-S2 | 14.1 | 14.3 | | 29 | |
| M1-T1a | 28.0 | 22.9 | | 28 | |
| M1-T1d | 30.8 | 26.0 | | 25 | |
| M1-T2 | 25.4 | 19.3 | 1.0 | 19 | |
| M1-T3 | 19.1 | 13.5 | | 21 | |
| M1-T4b (timed) | 30.8 | 27.0 | | 20 | |
| M1-T6 | 37.7 | 35.9 | 1.3 | 16 | |
| M2-S1 | 14.6 | 24.7 | | 12 | |
| M2-T1a | 39.7 | 62.8 | | 12 | **yes** |
| M2-T1c | 8.8 | 11.3 | 0.2 | 9 | |
| M2-T1d | 39.3 | 60.6 | 0.2 | 9 | **yes** |
| M2-T2a | 62.0 | 79.7 | 0.8 | 10 | **yes** |
| M2-T3a | 19.5 | 16.9 | | 8 | |
| M2-T3b | 217.6 | 197.1 | 0.6 | 9 | **yes** |

Sum: 698 CPU s in the 19 sets, 400 of them in the four over the cap. No M0 or M1 set is over it. Three sets are over 30 CPU s
(M1-T6 36, M0-T6 28.5 and M1-T4b 27 are near): on a quiet machine with two cores each is under 30 s of wall only if its work
runs on both cores, which M1-T6's does (its wall was its CPU at load 16); none was changed, since the cap is in CPU.

## Where the CPU went, and what moved

The four sets share a shape: many short JVMs (each a judge run on one fixture, 0.5 to 2 CPU s, most of it class loading and
JIT), Lean builds of the emitted packages (M2-T3b: about 10 CPU s for the ten Java fixtures in each mode, 2 to 5 for a small
package), and the interpreter of section 4 (`Spec2.Interp`), whose cost is dominated by the inputs it cannot finish: each
costs the full step budget of 500,000 and is then skipped on both sides.

| Set | before | gate part now | what runs in the gate | what `--deep` adds back |
|---|---|---|---|---|
| M2-T1a | 62.8 | 34.3 (load 16), 36.2 (load 2) | every check: 60 inputs a method (300), 100,000 steps (500,000), 3 of 6 deep documents, 2 of 5 plants plus the meaning plant; C1-only JVMs | 300 inputs, 500,000 steps, 6 deep documents, 5 plants; the JVM's defaults |
| M2-T1d | 60.6 | 41.5 (load 14), 34.9 (load 4) | every check: 100 inputs (400/300), 100,000 steps, 300 + 100 random programs (1,500 + 500); C1-only JVMs | 400/300 inputs, 500,000 steps, 1,500 + 500 random programs |
| M2-T2a | 80.5 | 25.9 (load 14), 28.6 (load 5) | every check: 60 inputs (300), 100,000 steps, 100 random programs (400), 150 + 40 random graphs (600 + 150); C1-only JVMs | 300 inputs, 500,000 steps, 400 programs, 600 + 150 graphs |
| M2-T3b | 197.7 | 52.3 (load 13) | the Java fixtures in fixpoint mode with the fixpoint check; the five `ir/` documents as one package in fuel mode (`Emit irpack`); 3 RandJava + 4 Gen programs in fuel mode; 16 inputs (60/300/60/40), 100,000 steps; two plants in `ir/ContOuter.json`, one a mode; the rest in one JVM (`Emit multi`) | the fixtures in fuel mode too, the `ir/` documents one package each in both modes, `Long.java`, 160 RandJava + 48 Gen programs in both modes, the six plants in `Exits.java` |

Tool changes (reviewer's files only): `-Dinputs=N` in `Judge`, `Shapes`, `Blocks`, `Structure` and `Emit` (the inputs of a
method in the comparison with the JVM); `-Dsteps=N` in `Spec2.Interp` (the step budget); `Emit irpack`, `plants`, `multi`
and timing notes (`compiled, lifted and validated in`, `built in`, `fixpoint check in`, `the rows run in`). The C1-only JVM
(`-XX:TieredStopAtLevel=1 -XX:+UseSerialGC`, as the gate runs the CLI) is used for the judges of M2-T1a, M2-T1d and M2-T2a
(a third to a half less CPU on their short runs) and not for `Emit`, whose time goes to the interpreter (17 CPU s on C1
against 10 on C2 for one run). The CLI starts of M2-T1a and M2-T1d (`validate-ir`, one document each; 33 and 8 of them)
stay: `validate-ir` takes one file, and the alternative (a driver on the product's validator class) would check something
else than the command.

## For M2-T13 and the architect

- The CPU of a set grows with the host's load: M2-T3b's gate part measured 50.3 CPU s at load 9 and 61.7 at load 21 in two
  runs of one form, and the four sets 26 to 52 at load 13 to 16 against 29 to 36 at load 2 to 5. So a set measured at 50
  alone can read over 60 in a loaded gate. M2-T13's step 1 measures each set cold; if the cap is checked at 60 against the
  gate's own `cpu` column, the gate's load (its pool of four steps on two cores, plus the host) is in the number.
- M2-T3b has the least margin (52 at load 13). What could still go to the deep tier without touching a fixture: the fuel-mode
  plant (2.5 CPU s), the Gen programs (3 CPU s), the fixpoint check (1.5 CPU s).
- `review_deep` in `scripts/gate.sh` runs `run.sh --deep` for every set whose `run.sh` holds `--deep`: the four changed
  sets now, M2-T3b as before. Run here after the gate, alone, all ok: M2-T1a 64 CPU s (68 s of wall at load 17), M2-T1d
  62 CPU s (50 s at load 21), M2-T2a 77 CPU s (63 s at load 18), M2-T3b 822 CPU s (650 s at load 14: 40 RandJava packages
  and 8 Gen packages in both modes, `Long.java`, the ten fixtures in both modes, the `ir/` documents one package each, 8 plants).

## The gate on the committed tree

`make gate` on `0cd0ffc`, in the foreground, host CPU pressure 57 to 92 %: **every step ok, 547.2 s** (over the 450 s of
decision "M2-plan" item 9, inside the 600 s budget; M2-budget3 says why: two cores). The `cpu` column of the review sets:
M1-T4b 33.3, M0-T4 10.1, M0-T5 23.4, M0-T6 30.1, M1-S1 21.7, M1-S2 16.5, M1-T1a 26.0, M1-T1d 26.1, M1-T2 19.4, M1-T3 17.3,
M2-S1 30.3, **M2-T1a 33.8, M2-T1d 38.3, M2-T2a 22.6, M2-T3b 47.8**, M2-T1c 12.1, M2-T3a 22.6 (M0-T3b and M1-T6 memoized from
an earlier run on the same key). Every set is under 60; the gate's own load is in these numbers, as the previous section says.
