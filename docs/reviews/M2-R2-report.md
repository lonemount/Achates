# M2-R2: the M1-S1 judge in line with the M2 goldens, and the M0-T6 and M2-S1 sets under the cap with margin

Reviewer, 2026-10-02, branch `M2-R2` from M2-T6a's goldens commit (`d96a69e`). Not the review of a branch. M2-T6a (triage)
wrote the goldens of the M2 fixtures under `javac`, `ecj`, `kotlinc` and the assembler, and with them `make gate` failed at
`review fixtures: M1-S1`: the M1 judge (`tests/fixtures/review/M1-S1/tools/Goldens.java`, scoped at M2-T2c's reviewer
step) skipped every method of 71 M2 fixtures, validated a document with no methods, and failed with `V-DOC-2 /methods: empty`.
`plan/M2-tasks.md` M2-T6a: that is the reviewer's to bring in line, never a golden to change. Also, the M0-T6 set read 62.7
CPU seconds in that loaded gate against the cap of 60, and the M2-S1 set 60.8 and 59.3 in its two gates. **No golden, fixture
verdict or trusted path changed**; the files changed are the reviewer's:
`tests/fixtures/review/M1-S1/{tools/Goldens.java,tools/Reemit.java,tools/Relift.java,run.sh,README.md}`,
`tests/fixtures/review/{M1-S2,M2-S1}/run.sh` (the summary they pin), `tests/fixtures/review/M0-T6/{run.sh,README.md}`,
`tests/fixtures/review/M2-S1/{run.sh,README.md}` (the second commit), this report and `STATUS.md`.

## The property

Every committed golden is what the specification gives for its fixture: for each record of a golden that the M1 subset can
read (a method `Relift` lifts, or refuses for M1 reasons alone), the record is the spec's byte for byte, section 4 agrees with
the JVM on the edge values, and its Lean definition is naming's text; for every record, lifted or refused, the head of each
module (the refusal comments included) is what `docs/naming.md` gives; and a record the M2 lifter owns (a method `Relift`
refuses for M2 instructions alone) holds a body or a refusal with reasons section 7 lets the M2 lifter and structurer give it.
A golden with no record of the M1 kind has nothing for the record, JVM and definition checks: it is skipped and counted, never
validated as an empty document.

## What failed, and what the judge does now

| Failure on M2-T6a's goldens (`javac`) | Cause | Now |
|---|---|---|
| `V-DOC-2 /methods: empty`, 71 fixtures | every record of the golden is the M2 lifter's; Canon validated the restricted document | the fixture is a `skip`, counted (`71 of them without an M1 record (heads only)`); the heads of its five modules are still judged |
| `CallStatic#callPick`, `Calls2#useZ`, `RefJoin#join{Jdk,JdkOnly,Same,Two}`: "M2 must model it or refuse it with [UNKNOWN_EXTERNAL, IRREDUCIBLE_CFG]" | the trusted lifter refuses a call whose callee does not fit L19 with `UNSUPPORTED_INSN:invokestatic` beside `UNKNOWN_EXTERNAL` (section 7, the L19 row of step 1), which the M2-T2c scope had not seen | `Goldens.m2Refusal`: the reasons of such a method are `UNKNOWN_EXTERNAL` (step 4), the L19 row at one of the method's calls (`Relift.callOffsets`), the lowest unreachable instruction alone (step 2, only if step 1 gave nothing: `Relift.unreachable`, a walk over the branches, `goto` and the switches), or `IRREDUCIBLE_CFG` alone (step 3, only if 1 and 2 gave nothing); anything else fails, as does `IRREDUCIBLE_CFG` beside a step 1 or 2 reason |
| `Funs.lean does not start with the text docs/naming.md gives` (`CallStatic`, `Calls2`, `Nestmate`, `RefArgument`, `RefJoin`) | the head was computed over the M1 records alone; the golden's head lists every refused record, the M2 lifter's too | `Reemit.funsHead(goldenMethods)`: the head over every record of the golden, compared exactly (the rendering is naming's; the M2 reasons are the M2 readers') |
| `Funs.lean lacks the text ... for an M1 method` (`Nestmate$Inner#hidden`) | the emitter writes definitions in dependency order (M2-T3b), so an M1 definition can be the last of the file, without the blank line that follows it in Reemit's block | a block is accepted when it is the module's last definition too |

Kept: every check on the records the judge reads (the record byte for byte, Canon's validation and the JVM at the edge
values, the definition verbatim, the overload suffixes over the whole document, the entries of the header in the golden,
`Types` and `Consts` exact). Tightened from the spec: a method refused for M1 reasons cannot carry `IRREDUCIBLE_CFG` (step 3
runs only when steps 1 and 2 found nothing); `UNSUPPORTED_INSN:invokestatic` is the M2 lifter's only at a call. `run.sh`
prints the failures and the summary and counts the `skip` lines instead of listing them (579 methods and 71 fixtures under
`javac` would have filled the gate's log). The summary gained a field, and the two sets that pin it (`M1-S2`, `M2-S1`) say
`0 of them without an M1 record (heads only)`.

## Results

- `javac`: 200 fixtures judged, 71 of them without an M1 record, 0 without goldens, 579 methods of M2 outside this reader,
  0 failures; 3,440 checks ok. 25 s of wall, 38 CPU s alone at load 7 (42 before the change, with the 84 failures).
- `ecj` (`-Dgoldens.compiler=ecj`, every fixture that lists it; the same entry M2-S1 uses): 158 judged, 54 without an M1
  record, 404 methods of M2, 0 failures.
- `M1-S2` and `M2-S1`, which run the judge with a pinned summary: all ok alone (15 and 27 CPU s).

**Planted, on a copy of the tree, each caught by its own message** (scratch `build/r2/plant.sh`, not committed): a changed
`set_option` in the `Funs` head of an all-M2 golden (`IfIcmp`); in `RefJoin#joinJdk`'s record the call row moved to a
non-call offset ("step 1 can give only UNSUPPORTED_INSN:invokestatic at a call (offsets [5, 12, 15])"), `IRREDUCIBLE_CFG`
added beside it, `FLOAT:ldc` added, and a dead-code reason at a reachable offset ("no instruction is unreachable"); a refusal
comment's offset changed (`CallStatic`) and an M1 refusal's comment removed (`Calls2`); `Nestmate`'s last definition removed;
`Nestmate#secret`'s constant changed in the IR (the record differs; the JVM disagrees at every edge value). The unchanged
copies pass before and after. `Relift.unreachable` on assembled methods (ASM, no frame rewriting): dead `iload` after a
`goto` (at 3), dead `iconst_2` after a `lookupswitch`'s arms (at 24), dead `iload` after a return (at 2, M1's own reading), a
dead `goto` to a loop head (at 16), and a method with every instruction reached (none): the instruction and offset are the
spec's in each. No committed golden has a step 2 reason on an M2 method (javac writes no dead code; ECJ does, finding
"M2-T2b: ECJ leaves unreachable code behind", and none of its goldens here has one), so that path is covered by the unit run
alone.

**Not caught here, by design:** a wrong body, a wrong `UNKNOWN_EXTERNAL` callee or a wrong `IRREDUCIBLE_CFG` in an M2 record
(the M2-T1a, M2-T1d, M2-T2a, M2-T1e and M2-T3b sets and the differential judge those), and a wrong M2 definition in a Lean
golden (M2-T3b's set and the build of generated code).

## M0-T6 under the cap

Alone, cold, from the root (CPU = user + sys of the set's processes, as the gate counts them), host at load 7 to 10: 33.5 CPU s
(36 s of wall). Parts: the two spikes 8.2 (`D3` 6.5, `D3mvcgen` 1.7), the four fixture files 5.6 to 6.9, `javac` and two JVM
runs 2.0, the Lean oracle 1.6, the `d3attr` package 12.2 to 14.7 (it compiles `D3.lean` a second time, cut in three and tagged;
`Use.lean`, the product's test module, is 2.6 of it). Under two busy loops: 30.5 CPU s, 64 s of wall. So the set is at half
the cap alone and read 62.7 only under the M2-T6a gate's load (1.9 times; M2-R1 saw 1.3 on the JVM sets). No part is a
sampled check that fewer inputs would shrink. The one cut that drops nothing: the gate builds `attr/Review.lean` with its
import closure (`lake build D3Attr.Review`), `--deep` the whole package as before. Gate form 29.4 CPU s, `--deep` 31.4; a
planted wrong `example` in `Review.lean` fails the gate form. Lean's `-j1` changes nothing and this Lake has no jobs flag.
**For the architect:** if the set reads over the cap again under load, the next cut leaves a kind of check to `--deep`
(the `mvcgen` pin, about 3 CPU s, or the package, about 10), which M2-R1's rule ("a check moves; the gate runs each kind")
does not allow a reviewer to decide alone.

## M2-S1 under the cap

M2-T6a's two gates read the set at 60.8 and 59.3 CPU s (`git show M2-T6a:docs/runs/M2.md`); the M2-R2 gate of the judge change
read it at 23.2, and alone at host load 3 it is 25.7 CPU s (13.3 s of wall; the set runs four JVMs side by side). Its parts
alone, each with the JVM's defaults: the tools' `javac` 4.4, the judge of the 51 ECJ goldens 7.0, the judge of the four planted
copies 2.4, the live runs of `EcjShapes` under `javac` 4.1 and under `ecj` 4.0; the rest is the shell's `cmp` and `grep` of
checks 2 and 3. So, as with M0-T6, the set is well under the cap alone and reads over it only under a gate's load (2.4 times;
M2-T6a's gate was on a host with other containers at load 1.6 to 2.5 against a two-core quota). Nothing in it is sampled: the
51 goldens, the four plants and the one live fixture are each a pinned check, and the judge's JVM inputs are section 4's
edge values, so no input count shrinks it without dropping a check.

The cut that drops nothing: the same five checks, on cheaper JVMs. In the gate every JVM of the set runs with the C1
compiler alone, the serial collector and no perf data (`-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`): the
tools' `javac` through `-J`, the two judge JVMs, the two live JVMs and, through `JAVA_OPTS`, the `achates extract` and
`achates lean` they start. Those are the flags the gate already gives the CLI (`scripts/gate.sh`, `short_jvm`), so under the
gate the live runs' CLI calls were on them before; the judges and `javac` were not. Parts under them: `javac` 1.7, the
51-golden judge 5.3, the four-plant judge 1.3, the live runs 2.4 and 2.3. `run.sh --deep` (`make deep` runs it, as for every
set whose script holds `--deep`) runs the five checks with the JVMs' default flags, the tiered JIT the JVM of section 4 ran
with before: the form the gate ran until this change.

| Form | CPU s alone (load 2 to 5) | wall | under two busy loops |
|---|---|---|---|
| before the change (`run.sh .`) | 25.7 | 13.3 s | |
| gate part (`run.sh .`, C1 JVMs) | 16.0 | 9.7 s | 15.7 CPU s, 15.0 s |
| `run.sh --deep .` (the JVM defaults) | 26.3 | 13.9 s | |

The `ok` lines of the gate part, of `--deep` and of the script before the change are identical (ten checks: 1,326 judge
checks on the 51 goldens, 84 live checks under each compiler); the planted errors of check 4 are reported under the C1 flags
too (that check is part of the gate form, so it stays a self-test of the gate's judge). The gate below read the gate part at
17.0 CPU s at host load up to 12.5. The README of the set records the measurements.

## The gate

`make t0` 29.5 s. `make gate` in the foreground, three runs, the third green:

1. Cold, host at load 12 to 21: every check of every step ok; `review fixtures: M1-S1` ok, 37.4 CPU s (82 s of wall);
   `M0-T6` ok, 30.9 CPU s (104 s of wall); every set under the cap (largest `M2-T3b` 46.3). Over the 600 s budget: the cold
   Gradle build took 377.7 s, and `M1-T6`, `M2-T1a` and `diff --profile quick` were cancelled on their wall budgets
   (`OVER BUDGET`, not failures; the same shape as `docs/notes/gate-budget.md` "Step 3" and STATUS "Needs a human").
2. Memoized rerun: `M1-T6` ok (40.1 CPU s), `M2-T1a` ok (36.7); the diff, cold in this fresh worktree (its Lean packages
   not yet in the memo store), cancelled at 519.7 s of wall, 555 CPU s.
3. Memoized rerun, memo warm: **green, 158.5 s**; `diff --profile quick` 4,663 methods in 502 units, 1,147,967 rows,
   0 mismatches, 115.8 s.

`make deep` was not run in full (hours); the `--deep` form of M0-T6 was run alone (31.4 CPU s, all ok).

**After the M2-S1 split** (the second commit): `make t0` 6.8 s; `make gate` in the foreground, one run, **green, 344.6 s**
(host at load 5 to 12.5): every step ok, `review fixtures: M2-S1` 17.0 CPU s (20.8 s of wall), `M0-T6` 28.1, `M1-S1` 36.7,
every set under the cap (largest `M2-T3b` 48.2); `diff --profile quick` 4,663 methods in 502 units, 1,147,967 rows, 0
mismatches (memoized). The `--deep` form of M2-S1 was run alone (26.3 CPU s, all ok).
