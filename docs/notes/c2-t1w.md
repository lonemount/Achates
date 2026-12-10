# C2-T1w: measurement stops at an existing review input

2026-11-20; builder-trusted; `C2-T1w` from `3cc35a079` (`Merge C2-T1v`),
claim `f87870159`. Lane L, cores 8 to 11, container 16 GB, pinned Lean
4.34.1. No gate or deep tier ran. All probes and generated evidence are
under `build/c2t1w/`; no product, fixture, golden, proof, configuration,
limit or option was changed.

## Stop required by entry item 1

`review/M3-T4a`'s **existing deep inputs**, not a new stress input, contain
a block above the measured bound. Its `run.sh` queues
`random 0 1500 9` in deep mode; `Flow.random` constructs both `false` and
`true` variants with `new RandomFlow(seed).document(methods, tricky)`.
The census reaches this input at seed **152**, **nine methods**, **tricky
names true**. The emitter writes a `mutual` block beginning with
`Java.m3`, at lines 363 to 1049 of the unchanged `Funs.lean`:

| n | R | J = n R | S | J / 16,384 + S / 512 |
|---:|---:|---:|---:|---:|
| 40 | 119 | 4,760 | 472 | **1.21240234375** |

The integer left side is **10,170,368**, above **8,388,608**. There are
54 `if` lines, 255 `let` lines, 16 `.ok` lines and 147 other statement
lines in this block. Blank lines, comments, definition signatures,
`partial_fixpoint`, `else` and the enclosing `mutual`/`end` are excluded.
References are occurrences of the block's names in these bodies, excluding
signatures and comments, with identifier boundaries (a function's prefix
does not match its loop or join).

The conclusion does not need the unfinished family's final choice:
even **J_MAX = 32,768**, S_MAX = 512 gives **1.067138671875**.
J_MAX = 65,536 is ruled out by the cycle builder at 256 (the command
exceeds the default 200,000, and hence the required 100,000).
S_MAX = 1,024 is ruled out by the division end's compiler count 147,653.
The measured candidates are 16,384 and 512; further family measurements
could only step them down. They cannot fix this census failure.

Direct confirmation through the unchanged CLI:

```text
check: 9 method(s), 9 accepted, 0 rejected
lean:  9 method(s) modeled, 0 not emitted
ir_sha256 d4108a875cbb5c07a9a93ac88791a7be196d8434219dc90e9c6dc4bdeba6bb40
cmp census Funs.lean / CLI Funs.lean: exit 0
```

The task entry says to stop if a measured block lies above the bound.
**Stopped before code.** No final checker constants were installed, no
verdict was changed, and no review-set expectation was edited. This is
an architect stop, not a review set made red by an implementation.
The census and family were not continued after confirmation; item 2's
design, item 3, the remaining acceptance, gate and review remain undone.

## Package-build counter and inspected Lean API

The pinned sources inspected were:

- `Lean/Elab/Command.lean`, `runCore` (259 onward): its Core context's
  `initHeartbeats` is the current counter and its limit is the scope's
  options. `elabCommandTopLevel` dispatches the command.
- `Lean/CoreM.lean`, `compileDecls` (730 onward) and `wrapAsync` (562
  onward): compilation is asynchronous under the frontend's usual
  `Elab.async`; the fork inherits heartbeats already spent by elaboration.
  `wrapAsync` adds them with `IO.addHeartbeats` under `withCurrHeartbeats`.
- `Lean/Util/Heartbeats.lean`, `withHeartbeats`: it subtracts two
  `IO.getNumHeartbeats` readings. The displayed unit is 1,000 raw counts.
- `Lean/Elab/PreDefinition/PartialFixpoint/Main.lean` and
  `PreDefinition/Basic.lean`: the command builds the packed fixed point
  and sends the recursive implementation to `compileDecls`.

A wrapper around `elabCommand` alone misses the asynchronous compiler.
The probe additionally wraps **`Lean.compileDeclsRef`**, calling its
original action unchanged, then reading the compiler task's counter minus
its inherited `Core.Context.initHeartbeats`, in `finally`. Thus a compiler
timeout is also counted. It reports the elaboration branch and every
compiler branch; the maximum is used below, never their sum. No heartbeat
option is set. Other asynchronous work could only require a tighter
constant; these observations already force the census stop.

The extra import is `Lean`; the generated package's existing options are
kept, including `maxRecDepth 16384`, `autoImplicit false` and
`compiler.reuse false`. The instrumented block is still built with
`bash scripts/lake.sh -C <package> build Types Consts Funs`.

Calibration used the read-only member constructor of
`tests/fixtures/review/M12-T5b/tools/gen.py`, with its cycle changed only
in the probe, not in the fixture. Each member tests `p0 <= 0`, calls the
next with `p0 - 1`, then returns the result plus one. The IR is sorted by
method id before `achates check` and `achates lean`.

| Members | Uninstrumented build | Instrumented elaboration | Compiler / result |
|---:|---|---:|---|
| 128 | pass | 70,409 | **76,468**, pass |
| 192 | fails in LCNF compiler at 200,000 | below limit | **200,001**, same failure |

The probe agrees with both package builds, unlike the earlier
elaboration-only counter in decision C2-T1v. `plain128/{build,probe}.log`
and `plain192/{build,probe}.log` hold the four runs.

## End and family measurements completed before the stop

Counts are displayed heartbeats, rounded up. Every row is a fresh Funs
command built in a generated package at the default count. Long bodies
are in one member of a two-function block, the other a short cycle member.
Plain steps use `Java.iadd`; division steps use `Java.idiv`.

| Shape | Elaboration | Peak including compiler | Result |
|---|---:|---:|---|
| Cycle 181 (J = 32,761, immediately below the next power of two) | 169,929 | 179,739 | builds, above half |
| Cycle 256 (J = 65,536) | 200,239 at timeout | at least 200,239 | fails |
| S = 4,096, plain | 97,534 | 102,891 | builds, above half |
| S = 4,096, division | 200,872 at timeout | at least 200,872 | fails |
| S = 2,048, plain | 29,928 | 32,621 | pass |
| S = 2,048, division | 167,333 | 200,002 at timeout | fails |
| S = 1,024, plain | 10,289 | 11,654 | pass |
| S = 1,024, division | 50,033 | **147,653** | builds, above half |
| S = 512, plain | 4,012 | 4,717 | pass |
| S = 512, division | 16,617 | **41,440** | pass |

These give the **candidate** end constants J_MAX = 16,384 and S_MAX = 512.
They are not a completed acceptance of item 1: the mandatory census stop
prevents adopting them.

| Family shape | n | R | S | Peak count |
|---|---:|---:|---:|---:|
| J end, eight scalar parameters | 128 | 128 | 512 | 79,617 |
| J end, array heap state returned by each member | 128 | 128 | 512 | 86,584 |
| S end, eight scalar parameters, division | 2 | 2 | 512 | 41,544 |
| S end, array heap state, division | 2 | 2 | 512 | 74,611 |
| Middle, second calls to first member | 64 | 128 | 256 | 16,801 |
| Middle, second calls to last member | 64 | 128 | 256 | 16,948 |
| Middle, calls spread among members | 64 | 128 | 256 | 25,016 |
| J end, two calls per member (rounded member count) | 90 | 180 | 450 | 58,550 |
| S end, two calls per member, division | 2 | 4 | 511 | 41,199 |
| Largest cycle within candidate bound, eight parameters | 79 | 79 | 316 | 27,887 |
| Largest cycle within candidate bound, heap state | 79 | 79 | 316 | 31,125 |
| J quarter, remaining statements division | 64 | 64 | 384 | 22,480 |
| Join functions in a method-call cycle, emitted from IR | 66 | 99 | 297 | 22,091 |
| Loops in a method-call cycle, emitted from IR | 70 | 105 | 280 | 24,381 |
| Block inside one method, emitted from IR | 59 | 117 | 294 | 21,396 |
| Required cycle of 32 | 32 | 32 | 128 | **5,176** |
| Largest simple cycle within candidate bound | 79 | 79 | 316 | 26,026 |

J-axis end probes necessarily include the builder member's own nonzero
statements; they test that end conservatively. The middle row is exactly
on the line. The emitted join, loop and internal-block rows have scores
0.9788818359375, 0.9954833984375 and 0.99554443359375. A larger exploratory
join probe, outside the candidate line, was not used as a census input.

The combined eight-parameter heap shape was also emitted from validated
IR: one scalar plus seven written `int[]` parameters, with nonnull/index
checks and stores, a mutually recursive call with all write-backs, and a
division chain in one member. At S = 511 its peak is 23,087. Division
assignments in this IR have a separate temporary and assignment; they
are both counted, unlike the direct division-step end probe above.

## Census completed up to the stop

The counter enumerates `mutual ... end` only. Ordinary definitions and a
single `def ... partial_fixpoint` are not subject to this proposed rule.
It counts n, R and S in the emitted text, before any checker approximation
has been designed. Max J and max S below may belong to different blocks.

| Inputs | Blocks | Max J | Max S | Max score at 16,384 / 512 |
|---|---:|---:|---:|---:|
| All golden Lean and `lean/ProofRegression` | 387 | 325 | 97 | 0.193359375 |
| Generator's six units, 50 programs, seed 20261116 | 525 | 988 | 144 | 0.341552734375 |
| All seven C2-T4 libraries, accepted methods with closure | 8 | 8 | 68 | 0.1331787109375 |
| Review literal IR plus M12 generators and M2-T3b IR generator | 84 | 100 | 97 | 0.193359375 |
| M2-T3b's random Java and bytecode inputs | 124 | 205 | 150 | 0.30157470703125 |
| M3-T4a's nine-method random documents, until seed 152 true | 995 | at least 4,760 | at least 472 | **1.21240234375** |

The review literal/generator pass emitted 269 documents; 37 intentionally
invalid or otherwise unanalysable inputs were not models. The 84 blocks
include gate, deep and (where present) mutant documents of M12-T5a to
M12-T5d and M12-S7, and the hand-written IR generated by M2-T3b.
M2-T3b's deep random counts, seeds and chunks were kept: 160 Java programs
at seed 10 in chunks of eight; 48 bytecode programs at seed 7 in chunks
of twelve. Only their model preparation was needed for this census.

The generator command completed, exit 0:
`bash scripts/gen-step.sh --count 50 --seed 20261116`.
It reports 8,639 passing methods in six units, 1,734,978 rows, zero
mismatches, errors or timeouts, all memoized. The census reads all six
`build/gen/s20261116-n50/lean/*/c000{0,1}/Funs.lean` files. Source bounds
inspected: `FlowGenerator.LIMIT = 1500`, `MAX_DEPTH = 3`;
`M2Programs.HELPER_LIMIT = 300`, mutual helpers in pairs; and
`MethodSize`'s existing Kotlin frame-weight bound. These are source/work
bounds, not a proof of a bound on emitted mutual blocks.

Library preparation ran `bash scripts/fetch-corpus-jars.sh`, then for
each `realworld/libs.toml` entry: `achates scan --all` on its jar, its
dependencies and, for Kotlin, the installed pinned stdlib; `extract
--closure` with every accepted id; `check`; `lean`. Compiler labels were
`javac` or `kotlinc` according to that entry. Scan accepted counts, in
file order: **121, 215, 32, 9, 10, 186, 239**; every scan reported zero
failures. `libraries.py` records the exact arguments. The maximum block
is `Blake3$ChunkState.update.loop0`, n = 2, R = 3, S = 68.

The specified impact grep was recorded in `impact-files.txt` and
`impact-sets.txt`: 149 files in 71 review sets. Full normal/deep set runs
were not started: the census stop precedes implementation and its impact
acceptance. The census is explicitly **incomplete**, not an assertion
that every remaining review input fits.

## Reproduce the stopping input alone

After the unchanged CLI install, write this as
`build/c2t1w/reproduce/Stop152.java` (create that directory first):

```java
package achates.emit;
import achates.ir.IrWriter;
import java.nio.file.*;
public final class Stop152 {
  public static void main(String[] args) throws Exception {
    Path out = Path.of(args[0]);
    Files.createDirectories(out);
    var doc = new RandomFlow(152).document(9, true);
    Files.write(out.resolve("ir.json"), IrWriter.write(doc));
    Files.writeString(out.resolve("Funs.lean"),
        LeanEmitter.emit(doc).files().get("Funs.lean"));
  }
}
```

```bash
javac -cp 'frontend/cli/build/install/achates/lib/*' \
  -d build/c2t1w/reproduce/classes \
  frontend/emit/src/test/java/achates/emit/{Samples,Rng,RandomFlow}.java \
  build/c2t1w/reproduce/Stop152.java
java -Xss64m \
  -cp 'build/c2t1w/reproduce/classes:frontend/cli/build/install/achates/lib/*' \
  achates.emit.Stop152 build/c2t1w/reproduce/input
bin/achates check build/c2t1w/reproduce/input/ir.json \
  --out build/c2t1w/reproduce/input/manifest.json
bin/achates lean build/c2t1w/reproduce/input/ir.json \
  --manifest build/c2t1w/reproduce/input/manifest.json \
  --out build/c2t1w/reproduce/input/pkg
cmp build/c2t1w/reproduce/input/Funs.lean \
  build/c2t1w/reproduce/input/pkg/Funs.lean
```

Read the block starting `def Java.m3`, not every function in the document.
This reproduces an existing set input without running the remaining seeds
or increasing any count. It produces the IR and Funs hashes below.

## Evidence kept out of git

The commands were run in the foreground. All subprocesses ended before
the session's stop was recorded. The paths below are under `build/c2t1w`.
The note commits conclusions and reproduction, not raw generated models,
IR, scans or build outputs, including the ten files larger than 1 MB.

| File | Bytes | SHA-256 |
|---|---:|---|
| `review-flow/max.ir.json` | 136725 | `d4108a875cbb5c07a9a93ac88791a7be196d8434219dc90e9c6dc4bdeba6bb40` |
| `review-flow/max-Funs.lean` | 52347 | `a6ae241ae93b04c41b52add690af1ea99e172e2898fd4ce64c940d02867d636c` |
| `review-flow/blocks.tsv` | 49021 | `198b98d4dd22b9fa20165a1f3b6522001bf2005d6516e2216ab0230e7bf70daf` |
| `review-flow.log` | 167 | `41d0c240f86bc87ec3af5fa4fa9588183f26ac9d334dffc3bf176b713b0a4c94` |
| `CensusFlow.java` | 2275 | `b36bf13da76fd846f9f3aba8c378e144b4b950576c1dda53bac71fad7e30749e` |
| `probe-header.lean` | 627 | `0fac16249a0f6665497a0a3d547892c9ce19b27299f7e6af046ae87992d31275` |
| `census.py` | 1237 | `19393fe34c6809382192e46dbbfdf0e87c688e408a32d48baa0f7e3b8793542c` |
| `libs/lets-plot-datamodel/scan.json` | 5566664 | `03bc0153968242aabaec86198d2d2ee54a17f058bb9585015b3343ea91ad492c` |

`CensusFlow` was compiled with the three module-test helper sources in
the reproduction above. The full census command was:
`java -Xss64m -Xmx8g -cp 'build/c2t1w/flowclasses:frontend/cli/build/install/achates/lib/*' achates.emit.CensusFlow build/c2t1w/review-flow`.
It stopped after 995 blocks, with zero refused documents. Its deciding
line is `STOP 152\t9\ttrue\tJava.m3\t40\t119\t4760\t472\t1.21240234375`.

Verification before the stop commit: `make t0` exit 0, wall 6.3 s,
C = 8.6 CPU s, factor 1.00, judged 8.6 of the 240 CPU s share; no step
ended at its limit. `git diff --check` is clean. The standalone Stop152
reproducer was compiled and run and matches both recorded hashes.

**Next owner: the architect**, by decision C2-T1v and C2-T1w item 1's
explicit stop. Resuming implementation needs that decision's resolution;
the builder must not raise the constants, edit this set, choose another
margin, or install a rule that silently narrows these measured inputs.

## Resumed by decision C2-T1y

2026-11-20; builder-trusted; same worktree and lane. Merged `main`, whose
first-parent history contains `Merge C2-T1y`. The earlier stop and its
evidence stay above. Decision C2-T1y replaces S with N (steps and expression
nodes) and Q (sum of each function's squared step count). Its item 2
requires the census to run to its end over every named input before a
stop. No product change precedes that measurement and the design.

Resumption claim: `5c86efce3`, after merge `19bf0bd81` of `main` at
`1fae62f64` (`Merge C2-T1y`). The census below finished before the amended
stop was taken. No product code or final constant was installed.


## Resumed stop: the full census contains M12-T7k's mixed block

Decision C2-T1y, item 2's census ran to its end: **19,845 block occurrences**,
including the four complete RandomFlow ranges, every other input family
listed below, and C2-T4's seven libraries. Exactly **one** lies above the
end candidates J_MAX = 16,384, N_MAX = 32,768, Q_MAX = 262,144:
`review/M12-T7k/run.sh` line 141, `honest mixed mixed`, generated unchanged by
`tools/gen_ir.py mixed`. It is a deep input already in the review set.

The unchanged checker accepts both methods and the emitter models both.
The block starts at `review.T7k.mixed.loop0`. Independent per-function
step counting gives:

| Function | Steps s | s² |
|---|---:|---:|
| `review.T7k.mixed.loop0` | 427 | 182,329 |
| `review.T7k.mixed.join1` | 285 | 81,225 |
| `review.T7k.mixed.join2` | 5 | 25 |
| Total | 717 | **263,579** |

n = 3, R = 13, J = 39, N = 2,750. The score is
**1.0917778015136719**. More decisively, **Q / 262,144 =
1.005474090576171875**, so even removing both other shares would not admit
it. The next Q power is unavailable under the end rule: the two-function
end with 724 steps in its long function, all divisor checks, counts
**116,234**, over the required 100,000. At 512 steps it counts 60,659.
These are the prescribed floor-square-root sizes of 524,288 and 262,144;
the other function's four steps remain in each conservative end probe.
Further family measurements or a step down can only preserve this stop.

The block's **own** package build passes: elaboration **7,377**, compiler
**13,519** (peak), **not over 100,000**. The uninstrumented package also
builds. The fresh CLI's plain `Funs.lean` is byte-equal to the measured
plain source (`cmp`, exit 0). No verdict fixture, set, constant, margin,
comparison, option, timeout, build configuration or model form was changed.
This is the amended census stop, **not a review set made red by a change**.

**Stopped before item 2's design and before code**, by decision C2-T1y,
item 2. Next owner: **the architect**. No bound is installed pending that
resolution. The remaining family shapes (including the new placements of
joins, loops and an internal block), checker approximation/design,
implementation, module tests, coverage/patch/impact acceptance, builder's
fixture-format row, gate on T and review are not done.

## Revised end and family measurements

The calibrated package-build counter above is unchanged. I re-read the
pinned Lean 4.34.1 sources: `Lean/Elab/Command.lean` `runCore` (259 onward)
sets the initial count at the command's start; `Lean/CoreM.lean`
`wrapAsync` (562 onward) inherits the elaboration already spent, and
`compileDecls` (730 onward) uses that wrapper. Its compiler task therefore
must be included. The original action is called unchanged, the wrapper
only observes its counter in `finally`; the largest elaboration/compiler
branch is recorded. No heartbeat option, reset or compiler mode is used.
The earlier calibration (128 builds, 192 fails at the default limit) still
applies: the merge changed only planning/notes/status, with no trusted
code change.

The J end is the existing measurement: 128 members (J = 16,384), peak
76,468; 181 members (J = 32,761, the floor-square-root size of 32,768),
179,739. The required cycle of 32 builds at 5,176 and fits the candidates
(score 0.0791015625). The largest ordinary cycle within these candidates
has 123 members; 124 has score 1.0028076171875. No final largest-size rule
is installed.

For N, a cycle of sixteen guarded members retains its baseline nodes and
references. Its added statements are distributed evenly. The table counts
8, 32 or 63 repetitions of the named expression pattern; a shorter final
chain fills the exact node count. Kinds: `int` addition; a `long` round of
`i2l`, addition and `l2i`; alternating shifts/xor/and; an `i2l`/`lcmp` round.
The conversion patterns therefore contain more operations than their
repetition count, and the longest exceed the IR expression-depth bound.
Those are exploratory Lean probes, not completion of the prescribed
8/32/63-operation conversion ends. Every table entry builds; the number is
its peak. The exact conversion ends remain unfinished at this stop, which
depends on Q alone and cannot be removed by any N choice.

| Kind | Pattern repetitions per statement | N = 16,384 | N = 32,768 |
|---|---:|---:|---:|
| int | 8 | 44,465 | 88,128 |
| int | 32 | 47,096 | 92,975 |
| int | 63 | 47,652 | 94,010 |
| long | 8 | 39,696 | 78,088 |
| long | 32 | 40,938 | 80,373 |
| long | 63 | 41,377 | 80,978 |
| bits | 8 | 45,434 | 90,064 |
| bits | 32 | 48,147 | 95,077 |
| bits | 63 | 48,697 | 96,101 |
| cmp | 8 | 41,289 | 81,394 |
| cmp | 32 | 42,966 | 84,509 |
| cmp | 63 | 43,346 | 85,200 |

At N = 65,536, the shift/bit chain of 63 counts **191,195** (builds,
but over 100,000). The exploratory N end candidate is 32,768. These measurements hold
all three other properties of the source (references, steps and per-function
step distribution) explicitly; no statement-kind weight is used.

For Q the long function has 512 or 724 steps, including its guard,
terminal and call; its partner has four. The caller of an external helper
uses a separate plain function outside the block. Mixed repeats plain,
division, call and divisor-check bindings. The nested-if probe has distinct
terminal constants; it has repeated conditions, and is not a claim about
the worst nested conditional shape. The end is set by the costliest
measured kind, divisor checks, independently of that limitation.

| Kind | Long function: 512 steps | Long function: 724 steps |
|---|---:|---:|
| plain | 4,762 | 7,356 |
| div | 42,013 | 78,266 |
| call | 15,866 | 27,305 |
| check | 60,659 | 116,234 |
| if-distinct | 7,064 | 10,886 |
| mixed | 29,741 | 54,992 |

Family probes completed before the full-census stop follow. Positions on
the face are rounded inward to realizable integer text counts; the table
gives the actual counts and score. The basic J end itself includes its
nonzero N and Q conservatively, as the decision specifies. Expressions of
63 additions fill the remaining node share; Q chains are divisor checks.
No row exceeded 100,000. This is **partial family work**, not satisfaction
of the family's acceptance or final adoption of constants.

| Shape | n | R | N | Q | Score | Peak |
|---|---:|---:|---:|---:|---:|---:|
| face-J | 123 | 123 | 1845 | 1968 | 0.987213 | 69,541 |
| face-N | 16 | 16 | 31498 | 6057 | 0.999973 | 90,389 |
| face-Q-refined | 2 | 2 | 1515 | 249017 | 0.996403 | 57,836 |
| edge-JN | 90 | 90 | 16242 | 2592 | 0.999939 | 87,348 |
| edge-JQ-refined | 90 | 90 | 2343 | 113649 | 0.999424 | 63,836 |
| edge-NQ | 16 | 16 | 15504 | 133563 | 0.998272 | 87,111 |
| centroid | 73 | 73 | 11172 | 87055 | 0.998287 | 81,277 |
| two-calls-first | 87 | 174 | 2210 | 2253 | 0.999989 | 37,126 |
| two-calls-last | 87 | 174 | 2210 | 2253 | 0.999989 | 37,329 |
| two-calls-spread | 87 | 174 | 2210 | 2253 | 0.999989 | 55,756 |
| J-8params | 122 | 122 | 2752 | 1972 | 0.999954 | 71,551 |
| N-8params | 16 | 16 | 31498 | 6063 | 0.999996 | 90,451 |
| Q-8params | 2 | 2 | 1836 | 247025 | 0.998600 | 64,379 |
| J-heap | 123 | 123 | 2258 | 2008 | 0.999969 | 79,478 |
| N-heap | 16 | 16 | 31498 | 6063 | 0.999996 | 91,636 |
| Q-heap | 2 | 2 | 1828 | 247025 | 0.998356 | 64,672 |

Two earlier exploratory Q/edge shapes rounded above the face (scores
1.015991 and 1.056702, counts 58,914 and 67,102). They remain in the raw
measurement log; the inward rows above are separate measurements, not
changed results. The stop requires no choice of a different constant.

Probe commands: `python3 build/c2t1w/resumed/ends.py N`, then `... Q`;
`N-next.log` holds N = 65,536; `family.log` and `family-refined.log` hold
the family rows. Each writes the saved source to `probe/pkg/Funs.lean`
and runs `bash scripts/lake.sh -C build/c2t1w/resumed/probe/pkg build Funs`.
The source is rebuilt after each change, with no prior result for that
source. Types/Consts are the original cycle package's. All sources and
logs remain under `build/`, as item 1 requires.

## Census at its end after C2-T1y

The text counter enumerates only `mutual ... end`. A single recursive
`def` is outside this rule. Per function, s counts every nonblank body
line except comments, `else` and `partial_fixpoint`; signatures do not
count. Inline source comments and statement heads are removed before N's
tokens are counted (qualified/escaped identifiers, numeric/bitvector
constants, and logical operations); each remaining occurrence counts
once, in addition to its step. `else if` has one step. R matches the
block's names with identifier boundaries, excluding signatures and
comments. Q = sum s², including steps of different branch arms. In
particular the mixed block's Q is confirmed by a second simple line
counter, independently of expression-node tokenization.

The summary uses the end candidates **16,384 / 32,768 / 262,144**.
Maxima in different columns can belong to different blocks. A repeated
input used by two sets is retained in both families; these are occurrences,
not distinct shapes. All 19,845 occurrences are retained in
`build/c2t1w/resumed/census.json`; none was discarded at the first over-bound
block. Exactly the one listed in "Resumed stop" is over 1.

| Input family | Blocks | Max n | Max R | Max J | Max N | Max Q | Max score |
|---|---:|---:|---:|---:|---:|---:|---:|
| Goldens and proof regression | 387 | 13 | 33 | 325 | 448 | 9029 | 0.050632 |
| Generator seed 20261116, 50, six units | 525 | 19 | 52 | 988 | 711 | 4314 | 0.091255 |
| Seven libraries | 8 | 2 | 4 | 8 | 330 | 2554 | 0.020180 |
| Review literal IR and main M12 generators | 84 | 10 | 32 | 100 | 356 | 9029 | 0.049213 |
| M2-T3b Java and bytecode random inputs | 124 | 8 | 46 | 368 | 752 | 12421 | 0.070076 |
| Review source collections | 70 | 13 | 32 | 325 | 448 | 8665 | 0.050632 |
| M3-T4a generated 30, seed 7 | 70 | 9 | 19 | 153 | 255 | 1338 | 0.019180 |
| M3-T11 merged and scale documents | 309 | 30 | 94 | 2730 | 2358 | 15391 | 0.278439 |
| M5-F3b-f1 constants, every rewrite | 36 | 2 | 4 | 8 | 87 | 533 | 0.005177 |
| M12 extra generators, including T7k mixed | 4 | 30 | 30 | 900 | 2750 | 263579 | 1.091778 |
| M12-T5d padding/names and T4 long lists | 0 | 0 | 0 | 0 | 0 | 0 | 0.000000 |
| C2-T1s g257/p600/q300 | 0 | 0 | 0 | 0 | 0 | 0 | 0.000000 |
| M6-T2c javac/ECJ/assembler | 2 | 2 | 3 | 6 | 66 | 229 | 0.003254 |
| M6-T6-act 50, seed 1, chunks 10 | 444 | 10 | 27 | 243 | 448 | 7094 | 0.044334 |
| M6-T6-act 2, seed 1, chunks 2 | 12 | 3 | 5 | 15 | 114 | 281 | 0.005329 |
| M3-T4a four RandomFlow ranges | 17770 | 41 | 129 | 5289 | 2925 | 26761 | 0.456032 |

The earlier note's runs remain evidence: the product tree is unchanged.
Goldens/regression, the six generator packages, seven libraries, 269 emitted
literal/generated review documents (37 invalid or unanalysable inputs have
no model), and M2-T3b's 160 Java programs at seed 10 in chunks of eight and
48 bytecode programs at seed 7 in chunks of twelve were counted again from
their saved source. The older M2 random summary's max J = 205 was inaccurate:
the completed text pass finds J = 368; it still fits comfortably. No input
or expected result was changed to reconcile a count.

The required generator command ran again, unchanged:
`bash scripts/gen-step.sh --count 50 --seed 20261116`, exit 0: **8,639
methods, six units, 1,734,978 rows, zero mismatches/errors/timeouts**, all
memoized. The source bounds re-read are `FlowGenerator.LIMIT = 1500`,
`MAX_DEPTH = 3`, `M2Programs.HELPER_LIMIT = 300`, and `MethodSize`'s existing
Kotlin weight bound. They do not replace the emitted-block census.

Library inputs, extraction/check/emission commands and accepted counts
are the earlier note's seven-library record (`libraries.py`); no library,
dependency, entry list or product byte changed at the merge. All eight
of their blocks were counted under N/Q, not under withdrawn S.

The four RandomFlow ranges all ended: 12,200 documents, 17,770 blocks,
zero refused documents. The largest at N_MAX = 32,768 scores 0.456032;
at the architect note's estimated N_MAX = 16,384 it scores 0.537666.
Its n/R/S agree with the earlier counter; the new N uses the explicit
token convention above. All family and stop conclusions here use the
actual table, rather than copying the architect's rounded estimates.
Command:
`java -Xss64m -Xmx8g -cp 'build/c2t1w/resumed/classes:build/c2t1w/flowclasses:frontend/cli/build/install/achates/lib/*' achates.emit.CensusY build/c2t1w/resumed/flow`.
The Java helper includes all four ranges and never exits on a high score.
The final log says `complete docs=12200 blocks=17770 refused=0`.

Additional review input preparation completed:

- The broad grep `rg -l 'LeanEmitter|Funs\.lean|achates[^\n]*(lean|diff|gen|fixtures)|\bemit\b' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools/*`
  gives 307 files in 126 candidate sets (`census-search.txt`,
  `census-sets.txt`). The narrower call-site grep
  `rg -n 'LeanEmitter\.emit|--out.*lean|\[.*["\x27]lean["\x27]|\bachates lean\b' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools/*`
  is `model-writes.txt`. Comments/readers/launcher probes are inspected
  separately from programs the product models. `M6-T6-act` is included
  through its `DiffUnits`/`GeneratedDump` writer even without a direct
  `lean` call. The inventory below lists the direct writer candidates.
- `source-census.py`, `tool-inputs.py`, `source-repair.py`: 86 source
  collections inspected, 81 emitted, two with no accepted method. Three
  broad-search collections are not model inputs: M2-T3a's RandCmp is an
  internal-ASM driver; M4-T4a's CheckThrow is a JVM result printer depending
  on its separate case classes; M6-T2a's combined Kotlin overload probes
  belong to its lifter/checker tests. Actual case sources and fixed IR
  for their downstream model writers are counted separately. Their
  diagnostic compilation logs are retained, not treated as test results.
  Sources under `tools/probes`, the row/unsigned cases, M12-S4's switch,
  M4-F4's emission cases and M4-T6's object inputs are included.
  Intentionally failing scan entries are retained in scan reports; all
  accepted entries are extracted with closure, checked and emitted.
- The initial preparation erroneously gave `scan` a shell wildcard classpath
  element, which it correctly refused. The repaired preparation uses class
  directories plus the pinned stdlib, preserving the failed attempt's log.
  `ClassPath.of`'s documentation was inspected: it validates each path and
  identifies the byte-pinned Kotlin stdlib as a platform element. This is
  a preparation correction, with no tool comparison or rule changed.
- M3-T4a's generated 30 programs, seed 7, were generated, compiled and
  extracted with the script's 174 entries, then checked/emitted as one
  document (`m3-generated.py`). Its fixed hand-written and lifted forms
  are the literal/source collections. Every RandomFlow range above is
  also counted.
- M3-T11: both merged runs (seed 0xF10, six nine-method documents; 0xF11,
  sixty), preserving first id on a duplicate exactly as `Review.merged`
  does; all 24 small and 12 wide scale documents, seeds 0x5700+d, nine
  methods, alternating tricky names (`ReviewExtras`).
- M5-F3b-f1: every constant-bearing golden through each of
  `IrRewrites.NAMES` (552 emitted documents, zero refused), via its
  package-private `IrRewrites.apply` API in a build-only helper. The
  inspected `Applied` record contains the rewritten document and its
  counts; no rewrite or judgement is changed. Straight-line merge/error
  probes have no mutual block.
- M12-T5a/b/c: every gate/deep/mutants main document; M12-T5b's original
  thirty-member cycle is also emitted unchanged from its read-only
  constructor, as the decision requires. M12-T5d: gate/deep, recursive
  default helpers, pad30/padr30/padc30, padv struct/value at two groups and
  one-value at five groups, and prefix/Unicode class names. M12-T4's
  long4 at 1,200 statements and 1,700 cases, M12-T7k's eight prescribed
  honest shapes, C2-T1s's g257/p600/q300 all finish (`supplement.py`,
  `supplement2.py`, and `c2-t1s/`). Preparations that precede unrelated
  theorem/plant tests execute the original generator prefix unchanged;
  their IR is then checked and emitted by the CLI.
- M6-T2c's exact javac/ECJ grouped sources and original assembler driver
  were also run (`variants.py`), rather than relying on the broad source
  grouping. M6-T6-act's original `Units6a dump` helper ran to completion
  at seed 1/count 50/chunk 10 (15 units) and seed 1/count 2/chunk 2 (three
  units). Its dump packages supply the census. No differential input-row
  count or test assertion was altered. The commands and their full output
  are `m6-units/units.log` and `m6-small/units.log`.

### Review-set input inventory

L = fixed IR/main generated documents; S = directly compiled source
collections; E = the additional generators just listed. Counts are mutual
blocks, with zero meaning none, not an omitted set. **G** means fixture
or golden replay, already covered by the complete 387-block golden and
regression census; a set's subset needs no new model generation. Plants
made after honest emission are not another input model. Constant-return,
launcher/error and manifest-only probes add no mutual block.

| Set | Fixed IR documents | Blocks L / S / E | Other inputs already counted |
|---|---:|---:|---|
| C1-S4 | 0 | 0 / 0 / 0 | G |
| C2-T1k | 1 | 0 / 0 / 0 | — |
| C2-T1s | 0 | 0 / 0 / 0 | g257, p600, q300 (no mutual block) |
| C2-T2c | 1 | 0 / 0 / 0 | — |
| M1-S1 | 0 | 0 / 0 / 0 | G and source collection |
| M1-T6 | 9 | 0 / 0 / 0 | case doc.ir.json (L) |
| M12-S4 | 0 | 0 / 0 / 0 | — and source collection |
| M12-S7 | 2 | 0 / 2 / 0 | G and source collection |
| M12-T4 | 0 | 0 / 0 / 0 | fixed IR; long4 1200 and cases1700; G |
| M12-T4c | 0 | 0 / 0 / 0 | G |
| M12-T5a | 3 | 0 / 0 / 0 | — |
| M12-T5b | 3 | 41 / 0 / 1 | gate/deep/mutants and required original cycle30 |
| M12-T5c | 3 | 0 / 0 / 0 | G |
| M12-T5d | 2 | 0 / 0 / 2 | gate/deep; rec; pad30/padr30/padc30; three padv modes; names |
| M12-T6a | 0 | 0 / 0 / 0 | G and source collection |
| M12-T7a | 0 | 0 / 0 / 0 | G and source collection |
| M12-T7b | 1 | 0 / 0 / 0 | — |
| M12-T7c | 1 | 0 / 0 / 0 | — |
| M12-T7e | 1 | 0 / 0 / 0 | G and source collection |
| M12-T7f | 1 | 0 / 0 / 0 | — |
| M12-T7k | 0 | 0 / 0 / 1 | flat800, nest6, dims255, depth64, nesting32, methods300/600, mixed |
| M2-S1 | 0 | 0 / 0 / 0 | G and source collection |
| M2-T3b | 10 | 6 / 32 / 124 | 160 Java/10, 48 bytecode/7; Java and fixed IR; G |
| M2-T6a | 0 | 0 / 3 / 0 | G and source collection |
| M3-D2spike | 0 | 0 / 3 / 0 | G and source collection |
| M3-T11 | 0 | 0 / 0 / 309 | merged 0xF10/0xF11; 24 small + 12 wide |
| M3-T18 | 0 | 0 / 0 / 0 | — |
| M3-T1c | 13 | 3 / 2 / 0 | G and source collection |
| M3-T3c | 0 | 0 / 0 / 0 | G |
| M3-T4a | 16 | 4 / 4 / 17840 | four RandomFlow ranges; generated 30/7; fixed forms; G |
| M4-F4 | 0 | 0 / 2 / 0 | — and source collection |
| M4-T1a | 0 | 0 / 0 / 0 | — |
| M4-T1d | 0 | 0 / 0 / 0 | — |
| M4-T2b | 0 | 0 / 0 / 0 | — |
| M4-T4a | 17 | 0 / 0 / 0 | — and source collection |
| M5-F3a | 0 | 0 / 0 / 0 | — |
| M5-F3b | 0 | 0 / 0 / 0 | G |
| M5-F3b-f1 | 0 | 0 / 2 / 36 | all constants goldens × six rewrites; merge probes |
| M5-F3b-f3 | 0 | 0 / 0 / 0 | straight constant-return probe; injected errors emit no model |
| M5-F4 | 0 | 0 / 0 / 0 | G |
| M5-T1b | 0 | 0 / 0 / 0 | OK_DOC constant read (no block); G |
| M5-T1c | 0 | 0 / 0 / 0 | — |
| M5-T2c | 7 | 0 / 0 / 0 | G and source collection |
| M6-F1 | 0 | 0 / 0 / 0 | G and source collection |
| M6-F1b | 0 | 0 / 0 / 0 | G and source collection |
| M6-F2 | 0 | 0 / 0 / 0 | G and source collection |
| M6-F4 | 0 | 0 / 0 / 0 | G and source collection |
| M6-F5 | 0 | 0 / 0 / 0 | G and source collection |
| M6-F7 | 0 | 0 / 0 / 0 | G |
| M6-P1-f1-p7 | 0 | 0 / 0 / 0 | runner stand-ins; fixture replay |
| M6-T1c | 0 | 0 / 0 / 0 | G and source collection |
| M6-T1d | 0 | 0 / 0 / 0 | — and source collection |
| M6-T1e | 0 | 0 / 6 / 0 | — and source collection |
| M6-T2c | 0 | 0 / 1 / 2 | javac/ECJ/Kotlin/assembler, clash/look variants |
| M6-T2f | 0 | 0 / 0 / 0 | — and source collection |
| M6-T3a | 0 | 0 / 0 / 0 | — and source collection |
| M6-T3b | 0 | 0 / 0 / 0 | — and source collection |
| M6-T4b | 0 | 0 / 0 / 0 | — |
| M6-T4b-f1 | 0 | 0 / 0 / 0 | — |
| M6-T6-act | 0 | 0 / 0 / 456 | 50/1/chunk10 (15 units), 2/1/chunk2 (3 units) |
| M8-T5t | 0 | 0 / 0 / 0 | launcher/path probes, no additional Funs block |


The review impact grep from the task still names 71 sets, but no product
change has been made and no normal/deep impact judgement was requested or
run for a proposed implementation. The census above is preparation and
counting, not a claim that those review sets passed.

## Standalone reproduction of the resumed stop

These commands use only checked-in input generation and the unchanged
product; none of the build-only census helpers is needed:

```bash
c2w=build/c2t1w-reproduce-mixed
mkdir -p "$c2w"
python3 -I tests/fixtures/review/M12-T7k/tools/gen_ir.py mixed > "$c2w/ir.json"
bin/achates check "$c2w/ir.json" --out "$c2w/manifest.json"
bin/achates lean "$c2w/ir.json" --manifest "$c2w/manifest.json" --out "$c2w/pkg"
bash scripts/lake.sh -C "$c2w/pkg" build Types Consts Funs
python3 - "$c2w/pkg/Funs.lean" <<'COUNT'
from pathlib import Path
import sys
steps = {}
inside = False
for line in Path(sys.argv[1]).read_text().splitlines():
    if line == 'mutual':
        inside = True
        continue
    if inside and line == 'end':
        break
    if not inside:
        continue
    t = line.strip()
    if t.startswith('def '):
        name = t.split()[1]
        steps[name] = 0
    elif t and not t.startswith('--') and t not in ('else', 'partial_fixpoint'):
        steps[name] += 1
print(steps)
print('Q', sum(s*s for s in steps.values()))
COUNT
```

Expected: two accepted, two modeled, package build passes;
steps **427, 285, 5**, Q **263579**. The independent counter above was run
and agrees with the full census. The peak-count run is
`bash scripts/lake.sh -C build/c2t1w/resumed/supplement/T7k-mixed/pkg build Types Consts Funs`,
whose instrumented source contains exactly the original block and the
unchanged counter wrapper from the first section. `mixed-probe.log` gives
`C2T1W elab: 7376842 raw, 7377 displayed` and compiler
`13518926 raw, 13519 displayed`. The fresh uninstrumented rebuild is
`mixed-plain-build.log`.

## Resumed evidence retained under build

No raw source model, IR, log, trace or build product is committed. The
small decisive files and counters have these digests:

| File under `build/c2t1w/resumed/` | Bytes | SHA-256 |
|---|---:|---|
| `supplement/T7k-mixed/ir.json` | 311398 | `d62e7c5fe0f384d0442954b33b0cdc0508d7228921634676b4587719263e0f2d` |
| `supplement/T7k-mixed/pkg/Funs.plain` | 46173 | `c67831a907db5763b9e5df958e73ff93398eec5e134097229cc4043bca073410` |
| `mixed-probe.log` | 938 | `1dca7bc13897d77d57e7e2b90d8fea6e82520d401097e3ae664b1f45c6df843d` |
| `mixed-plain-build.log` | 243 | `192ae4e60ded9b6997b45e78ab571d8579e8193c514128026b206f935524690c` |
| `Q524288-check.lean` | 31461 | `9ff33641e51690844b5ad42915cc79a5563fd72f664e78254deaa2b0e7aaafcf` |
| `Q524288-check.log` | 451 | `2874034482155954bf41d9ce9c04a3cf33627ca049b617b0d4d595d7fcbc30e9` |
| `count.py` | 1359 | `38b2c3cc5237fdc677fa5309e80e897635005a963c10e301a0ab12eac2663a77` |
| `CensusY.java` | 2729 | `9a389b30fe6b6a8f5988c8203dc68b0114153f9b44dce7efa5d3508c52516f86` |
| `ReviewExtras.java` | 1152 | `3e37fd12d2804ce62c7d9f48e162806621e4a1d75eb106f7ac01be875121daf1` |
| `RewrittenCensus.java` | 1094 | `6f2fd2fc18b5820f801b1711ac15d245454a7da97e9b2a16aca9da93b452e327` |
| `source-census.py` | 3333 | `ed43fee4d7cec906d57e6d1090dc486c2f21e48785b17f2b85a35c1b8a4b290a` |
| `supplement.py` | 1549 | `8d730f91a680d19a8106f5335bd9abfbb7c78821cfa8fd6bc227da874c8760c2` |
| `supplement2.py` | 1789 | `7ac2a5207576c2a2cda3f45a5b01f9e43fa01ec44a1df5c5a28f2c3852423e85` |
| `summarize.py` | 2830 | `de366508d586365c21a103f747dba300989b2c4634116549ef0fc044f409737d` |
| `inventory.py` | 3759 | `207b9881307242a616fdf10e26bee347ca4c8123881b0fb0d98b1fb2a6490ec7` |
| `measurements.jsonl` | 9172 | `aee7e1f5cfad0ed917a6676b6f5d6312425d38c6419c03a4afe4ed70caf4c81e` |
| `summary.json` | 2390 | `5f79a9494dff70d6ab7a2aa8a9a9fe3a36dc8ef70807cedceed60c9cca7bd74d` |
| `sources/index.jsonl` | 15962 | `d174b6aa8bb8dffd5806e4a5f41d6b76511104df9afbf298234fb4f1e14bff96` |

All raw text evidence over 1 MiB used or generated by the resumed census
(excluding binary/cache build products) is listed below. The manifest is
`build/c2t1w/resumed/large-evidence.tsv`. Commands are the corresponding
preparation commands above; repeated `Ir.lean`/IR copies are the generator
and dump outputs of `Units6a`, not extra stress inputs.

| Path under `build/c2t1w/resumed/` | Bytes | SHA-256 |
|---|---:|---|
| `c2-t1s/q300.Ir.lean` | 2908543 | `42796844efb3ade5ed01dc76c8dd0a23d4c09973e04a15d50b79a13d3800565f` |
| `c2-t1s/q300.ir.json` | 5688967 | `1b6b67a9bd2940528d3423c64f539da20b1b82b041cb8f90163147a63354de9f` |
| `c2-t1s/q300/Ir.lean` | 2908746 | `21f24ca224cc91a0d98d95b89913a5706dce84d4b3a735d94f385d944ce541f9` |
| `census.json` | 4367756 | `27a455b020e14b13a73d0ca10b9ef113461b90e7398e66dea1b885e22de5015c` |
| `flow/blocks.tsv` | 1176514 | `00ceaf0d7e95de807d1ceb2ac5ecdd9a4ba41088833cb74661dbe90a3c1844c4` |
| `m3-generated/ir.json` | 1504176 | `79969d4c37c769f6541f0572b54a4bedfa69fe217ef5fe7fc21f41e55ec189e7` |
| `m6-units/dump/gen/ecj/s1/c0000.ir.json` | 1156657 | `84641c4747a380f76e7d52ef13bb41aecb50d413cf94f6f079ddbc229e0cbb1d` |
| `m6-units/dump/gen/ecj/s1/c0001.ir.json` | 1164579 | `f62d592687c0751fddbc013a41d6df6cf6b459f9821eb1404084d8c41993b1b7` |
| `m6-units/dump/gen/ecj/s1/c0002.ir.json` | 1390145 | `984defd8719d9f0298f39695a744f6f22b9e0eeec0868e34e746b73815bc6712` |
| `m6-units/dump/gen/ecj/s1/c0003.ir.json` | 1184762 | `ba2a32a2c900b41f7549a6865df9f1e247f98e4a15575006c5c515a79db9815f` |
| `m6-units/dump/gen/ecj/s1/c0004.ir.json` | 1113645 | `96b3e34d72ef5f68354ff9ef5aef179a31bf51bb237f3bb4de4572d38bd523ff` |
| `m6-units/dump/gen/javac/s1/c0000.ir.json` | 1192369 | `6b9e824bed1bc4fea2573381fba7723f3fe2cd49055512689bb83fb4b0fd6e32` |
| `m6-units/dump/gen/javac/s1/c0001.ir.json` | 1202669 | `ad920eb1b2f9428bc54501841afe5f9d4f7d8d0f3e9d3036b82356c17e455c0f` |
| `m6-units/dump/gen/javac/s1/c0002.ir.json` | 1452751 | `4ae71de3546dab55f8d6ea79ae0eb5492da28939c8d216746811d605104ed437` |
| `m6-units/dump/gen/javac/s1/c0003.ir.json` | 1211630 | `725282c27d922ff5bf624765cc9e8e40058aeba8f44580fa215b030e5de2a701` |
| `m6-units/dump/gen/javac/s1/c0004.ir.json` | 1143533 | `a4875b118d2b3080e6f9f8640b599e24de5c67625bbb687cbc2e28ceda9c7335` |
| `m6-units/dump/gen/kotlinc/s1/c0000.ir.json` | 1411589 | `352c16b8e1d6bf61327b17673117e7bdca0b0b7afa643bbff9b5865dc101b416` |
| `m6-units/dump/gen/kotlinc/s1/c0001.ir.json` | 1362007 | `7fc16d6316ff639805f477bc590bdf5c60b8240c569c6baf3f3f4f1424390bca` |
| `m6-units/dump/gen/kotlinc/s1/c0002.ir.json` | 1645704 | `6cc81f877fb18a273d2680255623c83fe315c0dba529ec89cf0999f9b4c31224` |
| `m6-units/dump/gen/kotlinc/s1/c0003.ir.json` | 1410529 | `ac3dae1142691efcb8278904b200338ac0eb45d29909563f81e8fa3c3455a40a` |
| `m6-units/dump/gen/kotlinc/s1/c0004.ir.json` | 1331202 | `b03343461b8a775a7250c6edb854a9187d20a59a55fec53a175c2107d44ceb0f` |
| `m6-units/root/build/gen/s1-n50/lean/ecj/c0000/.achates-ir.json` | 1156657 | `84641c4747a380f76e7d52ef13bb41aecb50d413cf94f6f079ddbc229e0cbb1d` |
| `m6-units/root/build/gen/s1-n50/lean/ecj/c0001/.achates-ir.json` | 1164579 | `f62d592687c0751fddbc013a41d6df6cf6b459f9821eb1404084d8c41993b1b7` |
| `m6-units/root/build/gen/s1-n50/lean/ecj/c0002/.achates-ir.json` | 1390145 | `984defd8719d9f0298f39695a744f6f22b9e0eeec0868e34e746b73815bc6712` |
| `m6-units/root/build/gen/s1-n50/lean/ecj/c0003/.achates-ir.json` | 1184762 | `ba2a32a2c900b41f7549a6865df9f1e247f98e4a15575006c5c515a79db9815f` |
| `m6-units/root/build/gen/s1-n50/lean/ecj/c0004/.achates-ir.json` | 1113645 | `96b3e34d72ef5f68354ff9ef5aef179a31bf51bb237f3bb4de4572d38bd523ff` |
| `m6-units/root/build/gen/s1-n50/lean/javac/c0000/.achates-ir.json` | 1192369 | `6b9e824bed1bc4fea2573381fba7723f3fe2cd49055512689bb83fb4b0fd6e32` |
| `m6-units/root/build/gen/s1-n50/lean/javac/c0001/.achates-ir.json` | 1202669 | `ad920eb1b2f9428bc54501841afe5f9d4f7d8d0f3e9d3036b82356c17e455c0f` |
| `m6-units/root/build/gen/s1-n50/lean/javac/c0002/.achates-ir.json` | 1452751 | `4ae71de3546dab55f8d6ea79ae0eb5492da28939c8d216746811d605104ed437` |
| `m6-units/root/build/gen/s1-n50/lean/javac/c0003/.achates-ir.json` | 1211630 | `725282c27d922ff5bf624765cc9e8e40058aeba8f44580fa215b030e5de2a701` |
| `m6-units/root/build/gen/s1-n50/lean/javac/c0004/.achates-ir.json` | 1143533 | `a4875b118d2b3080e6f9f8640b599e24de5c67625bbb687cbc2e28ceda9c7335` |
| `m6-units/root/build/gen/s1-n50/lean/kotlinc/c0000/.achates-ir.json` | 1411589 | `352c16b8e1d6bf61327b17673117e7bdca0b0b7afa643bbff9b5865dc101b416` |
| `m6-units/root/build/gen/s1-n50/lean/kotlinc/c0001/.achates-ir.json` | 1362007 | `7fc16d6316ff639805f477bc590bdf5c60b8240c569c6baf3f3f4f1424390bca` |
| `m6-units/root/build/gen/s1-n50/lean/kotlinc/c0002/.achates-ir.json` | 1645704 | `6cc81f877fb18a273d2680255623c83fe315c0dba529ec89cf0999f9b4c31224` |
| `m6-units/root/build/gen/s1-n50/lean/kotlinc/c0003/.achates-ir.json` | 1410529 | `ac3dae1142691efcb8278904b200338ac0eb45d29909563f81e8fa3c3455a40a` |
| `m6-units/root/build/gen/s1-n50/lean/kotlinc/c0004/.achates-ir.json` | 1331202 | `b03343461b8a775a7250c6edb854a9187d20a59a55fec53a175c2107d44ceb0f` |
| `m6-units/units.log` | 1571792 | `c1fce9a7e810f7881ada6422b36c28b8c3b7d9f352ccac52ff44df2ad4af0ab3` |
| `review-extras/merged-3857/Funs.lean` | 1951500 | `508d91fd7561d1c2ede858acba0a933aee510e49176f352ac751525cd95909fe` |
| `review-extras/merged-3857/ir.json` | 5297866 | `09dbb1b3482524243a8904d81497461473a5b5c0fd09216d5d55d0edd5913430` |

Verification before the resumed-stop commit: `make t0` exit 0, wall
6.4 s, C = 8.6 CPU s, factor 1.00, judged 8.6 of the 240 CPU s share;
`build/c2t1w/resumed/final-t0.log`. `git diff --check` passes. The 57
recorded resumed-evidence sizes/digests were checked again, all equal.
The normal commit hook enforces its own t0; it is not bypassed.

The original generated-unit helper is reproducible without the local
census harness (run from this worktree):

```bash
mkdir -p build/c2t1w-units/tools build/c2t1w-units/root/lean
cp lean/lean-toolchain build/c2t1w-units/root/lean/
javac -cp 'frontend/cli/build/install/achates/lib/*' \
  -d build/c2t1w-units/tools tests/fixtures/review/M6-T6-act/tools/Units6a.java
java -Xmx4g -cp 'build/c2t1w-units/tools:frontend/cli/build/install/achates/lib/*' \
  achates.cli.Units6a dump build/c2t1w-units/root 1 50 10 \
  build/c2t1w-units/dump build/c2t1w-units/store > build/c2t1w-units/units.log 2>&1
```

The other required input uses a separate scratch directory and `1 2 2`
in place of `1 50 10`. Both original runs exit 0 with generated-unit exit
0 (15 and three units, respectively). No input count was raised.

No long command remains running. No `tests/fixtures/expected` or
`lean/ProofRegression` bytes differ from `main`. Only this note and
`STATUS.md` change for the resumed stop. No gate is run for this
records-only architect stop.


## Resumed by decision C2-T1z

2026-11-20; builder-trusted; same worktree, lane L (cores 8 to 11),
container 16 GB. Merge `5161e66a4` brings `main`'s `Merge C2-T1z`. The
historical stop records stay above. Decision C2-T1z resolves the second
stop with P = Σ b_f × N_f, where b excludes pure `let` steps, and
constants J_MAX 16,384, N_MAX 16,384, Q_MAX 8,388,608, P_MAX 1,048,576.

The four ends and the family rows at or above the new face stand by
reference to `docs/notes/c2-t1z.md`, sections 2 to 5, and this note's
"Revised end and family measurements". They will not be measured again.
The completed census is read from `build/c2t1w/resumed/census.json`,
not run again: P ≤ longest × N, with exact text counting when that bound
puts a block above 1 (the mixed block has exact P 207,827).

Next: the remaining family shapes of `plan/C2-tasks.md`, C2-T1w item 1;
then the design of item 2, before any product-code commit. No constant,
margin, option, fixture, golden, proof or model form changed at resumption.

### Remaining family at the four-measure face

Command: `python3 build/c2t1w/z-family.py > build/c2t1w/z-family.log 2>&1`.
Every probe runs `bash scripts/lake.sh -C build/c2t1w/z-family/pkg build Funs`
in the foreground, sequentially, with the original counter and package
configuration. All 16 build; every count is below 100,000. No constant
steps down. The face is discrete: each row is the first realizable
integer at or above 1, conservatively testing the adjacent point within.
Q placements add live pure long-arithmetic steps; P placements add divisor
checks. The J–P edge uses 90 members and a long checked function. The two
C2-T1y shapes retain 90 members with two equal arithmetic expressions per
member, and 73 members with 33-addition expressions and checks in one
member. Their free size is scaled onto the new face.

The join placement has a two-arm branch jumping to a common join that
calls the next method. The loop placement passes and returns loop state,
calls the next method in its body, then repeats. The internal block has
one loop and a chain of joins from that one method, each of whose two
arms jumps to the next join, with the last repeating the loop. These are
the emitter's tail forms (`Translator.compound`, `region`, `liftJoins`);
all functions of each measured block are mutually reachable. No option,
recursion form, margin or measured input was changed.

| Shape | n | R | N | Q | P | Score | Peak |
|---|---:|---:|---:|---:|---:|---:|---:|
| join-J | 119 | 120 | 1980 | 4421 | 7542 | 1.000151 | 64799 |
| join-Q | 3 | 4 | 10320 | 2937861 | 20742 | 1.000617 | 30989 |
| join-P | 3 | 4 | 1686 | 300369 | 902736 | 1.000361 | 68553 |
| loop-J | 119 | 120 | 1973 | 4580 | 7880 | 1.000065 | 66562 |
| loop-Q | 3 | 4 | 10163 | 2859501 | 40640 | 1.000669 | 19586 |
| loop-P | 3 | 4 | 1673 | 300324 | 905368 | 1.002072 | 64217 |
| internal-J | 85 | 170 | 1832 | 8365 | 5544 | 1.000059 | 46897 |
| internal-Q | 2 | 4 | 10236 | 2903665 | 30756 | 1.000719 | 32158 |
| internal-P | 2 | 4 | 1677 | 302549 | 905964 | 1.002905 | 69002 |
| 8params-Q | 2 | 2 | 10166 | 2859497 | 40664 | 1.000386 | 30717 |
| 8params-P | 2 | 2 | 1676 | 300320 | 906480 | 1.002827 | 68947 |
| heap-Q | 2 | 2 | 10164 | 2862880 | 40656 | 1.000660 | 30941 |
| heap-P | 2 | 2 | 1668 | 300320 | 904272 | 1.000233 | 69242 |
| edge-JP | 90 | 90 | 2373 | 120449 | 363450 | 1.000193 | 65374 |
| y-JN | 90 | 90 | 7830 | 3240 | 31320 | 1.002545 | 57064 |
| y-JNQP | 73 | 73 | 6854 | 74700 | 260086 | 1.000534 | 60768 |

The census reading (no new extraction, generator or census run) reads all
19,845 saved occurrences at the final constants. None lies above 1.
The maximum is 0.668866276741 (RandomFlow `p.A.m3`: J 3,808, N 2,596,
Q 26,761, conservative P 111 × 2,596 = 288,156). The previously stopping
mixed block uses its exact P 207,827 and scores 0.399847388268. The
32-member cycle fits by the recorded J 1,024, N 480, Q 512, P 1,920
(score 0.093688964844); its previously recorded build is 5,176.

I inspected the pinned Lean 4.34.1 source again: `Lean/Elab/Command.lean`
259 (`runCore`) starts the command's heartbeat context; `Lean/CoreM.lean`
562 (`wrapAsync`) carries the spent elaboration heartbeats into a child.
The unchanged wrapper calls the original compiler, never resets a counter
or changes an option, and observes both elaboration and compiler branches.

Evidence under `build/c2t1w/`, not committed:

| File | Bytes | SHA-256 |
|---|---:|---|
| `z-family.py` | 6139 | `09a83dc7d15a407202006736c63f517489967ade055b1f1090b85a89ac92ebfa` |
| `z-family.log` | 21566 | `f25e4fa1ea09b35b5e28976afd7e5cde109c817b68fb770ad13422984529dfc0` |
| `z-family/results.jsonl` | 21566 | `f25e4fa1ea09b35b5e28976afd7e5cde109c817b68fb770ad13422984529dfc0` |
| `z-census-reading.json` | 1801 | `c5c990599a6102ef69b2800f1bce09e31f449d64ff1786fc1e0255db3cecdf2d` |
| `z-family/join-J.lean` | 30173 | `8e9749e65508e750a69517401a0c3a05b2584696dd0ebac154eb71475ee823c5` |
| `z-family/join-Q.lean` | 129875 | `362a0efff084a77cc0ceb32a9d850a847a1cf0eb77afa353f205a60200969f78` |
| `z-family/join-P.lean` | 23315 | `2874df5f181e59b39759c4da7f3d80062b066f7ed273a943b9db811522cf9d37` |
| `z-family/loop-J.lean` | 30231 | `719c8ab9d795a4b92404452f6b1c7f3399341faf1d32c35748c59eda8fe3da02` |
| `z-family/loop-Q.lean` | 131336 | `56e8fd88c25f58e718a1d563e4dc1180a9a8d17e552856971465e830638ea10d` |
| `z-family/loop-P.lean` | 24285 | `46e96e3963c29edc8a092f9ddbc86395eaaef5cdfaed96a97d9005e7ef24e2f6` |
| `z-family/internal-J.lean` | 26298 | `203b5409047d5be4efc42533b9769969926657b798ddb5b788718eca6b426783` |
| `z-family/internal-Q.lean` | 128783 | `a9943d1928f6801f8775026c6cc898b29407107c07fee4ed39a3bcfbe5683819` |
| `z-family/internal-P.lean` | 23158 | `e94efedfa85ca8c847723b76ccad1dfa6ccf5782d5d6d3ebd8a5b8d9897ca7bb` |
| `z-family/8params-Q.lean` | 131428 | `21bbf957de73304af6dd547a7cb476813bb1f466ff9e429e175318d7c696ea8d` |
| `z-family/8params-P.lean` | 24377 | `80b49cbd5619834c43db4f4ba2fc6d4d567a3aa4f14295d7ae415b9a2770ecca` |
| `z-family/heap-Q.lean` | 131353 | `eaca2b85ac22fce071b9755ad37c6a667cfdf5756f96c23ce2fd58de72de74c9` |
| `z-family/heap-P.lean` | 24225 | `8ef3c956cfe924da4ed466262a6d1c561e36caf6ec690610f3741ed0cb657039` |
| `z-family/edge-JP.lean` | 35847 | `46f8606d7d8b913bb4ff60f3b84f82be0a644062f25b2f407c515feb79b9f8c8` |
| `z-family/y-JN.lean` | 98025 | `f971ad1d9d934eb96b0f752be9aded3fe96933c693a9891457af03ec4cb9153d` |
| `z-family/y-JNQP.lean` | 87785 | `2ba3e68d5232e7d6bc3febd792134b9387db48de4524a74e201be47949237ac5` |

### Design before the first code commit

The rule for section 7 of `docs/ownership.md`: form the emitter's function
call graph over S*, including callable marker helpers, loops, outlines and
lifted joins. Judge only strongly connected blocks of at least two
functions. A method with a function in a block whose
J/16,384 + N/16,384 + Q/8,388,608 + P/1,048,576 exceeds one is rejected with
`FIXPOINT_BLOCK`; remove it from the callable set and compute S* again.
Other callers leave by the existing `UNKNOWN_EXTERNAL` rule. Lone
self-recursive definitions are outside this rule. No `assumes` word,
same-behavior rule or recursion form changes.

The checker will use an independent lowering interpreter under
`frontend/own`, with no dependency on `frontend/emit` or Lean. Its inputs
are the validated IR, the checker's resolutions, type classes and callable
summaries. Its result is counts, not a package. This deliberately favors
exact layout over a coarser method-level estimate: joins and loop/outline
exits determine function boundaries, and P requires classifying pure
steps correctly (the mixed census block would otherwise be falsely
refused). The interpreter mirrors the existing tail-form construction:

- Method entries, loops and outlines become functions, in document order.
  Liveness determines their arguments and returned state; the resolution
  determines roots, path descent, writeback and snapshot steps.
- The continuation of a compound statement is substituted at its only
  jump, or is a join when reached more than once. Joins of recursive
  functions are lifted and the function SCCs are recomputed, as in
  `LeanEmitter.program`/`liftJoins`. Name reservation is applied before
  the final lowering. No loop is unrolled and no branch is duplicated.
- Scalar expressions contribute their operations and operands. Fallible
  expressions contribute their separate bind before the enclosing pure
  assignment. Heap paths, calls and region exits contribute their actual
  argument, tag and state terms. This covers every accepted IR construct,
  including the compiler helpers whose manifest entry itself is rejected.
- In each resulting function, s counts its do-steps, including terminal
  and conditional heads, excluding signatures, comments, `else` and
  `partial_fixpoint`; b excludes precisely pure `let ... := ...` steps.
  N_f is s plus expression-token occurrences after removing the statement
  head and binding pattern, following the recorded census counter. Tokens
  are numeric literals, qualified/quoted identifiers and logical
  operators. Internal references are counted by occurrence. Then
  n = number of functions, R = internal occurrences, J = nR,
  N = sum N_f, Q = sum s², P = sum bN_f.

The lowering is independent of the emitter, retaining the emitter's
existing code and mutation sites. Its correspondence is structural:
each source statement selects the same case, appends the same primitive
steps, and chooses the same continuation; the liveness and resolution
walks yield the same call arguments and state. The ordered SCC and join
rules therefore give the same functions and bodies. This correspondence
will be checked on all recorded census inputs rather than assumed from
code similarity. The duplicate interpreter is a maintenance obligation:
a future emitter expansion must update the checker's interpretation or
fail its independent output check.

Store immutable counts in `Checked` only, outside the serialized manifest.
Preserve existing constructors for clients; a missing block count cannot
authorize emission. Compare the weighted sum exactly with arbitrary
precision integers (equivalently 512J + 512N + Q + 8P <= 8,388,608 at these
constants). This avoids overflowing the four-constant product, 2^71.
Equality is accepted. Count overflow must refuse, never wrap into range.

Removing methods removes functions and references. The surviving methods
keep the same resolutions, liveness and summaries; no surviving body gains
a step, argument, node or bind. An SCC can only split. Functions no longer
recursive retain local joins instead of lifted joins and cease to be
judged in a mutual block; they cannot form a new larger block. Thus one
refusal pass followed by the existing closure suffices. Compute the
surviving blocks' counts for `Checked` after filtering, and assert that
none exceeds the bound; do not introduce a new acceptance round.

The emitter independently counts each complete mutual block immediately
before writing it. Match functions by their fully qualified names and
check n, R, N, Q and P (also per-function s, b and N_f) against `Checked`.
The actual body counter must not trust the checker's layout/counting
implementation. A missing or smaller allowance, or an actual block above
the bound, is an `EmitException` naming the first function. The emitter
returns no package on that path. Its output for every existing accepted
census input must stay byte-equal. The unit test will lower a stored count
to prove that this boundary catches the disagreement.

### Implementation and first module verification

The independent interpreter is `achates.own.fixpoint`: tail-form
construction, liveness, heap-resolution expansion, names and function
ordering, without a dependency on `frontend/emit` or a package writer.
`FixpointCheck` exposes immutable body/block counts and uses `BigInteger`
for the exact comparison. `Checked` holds counts outside its serialized
manifest; existing constructors remain. `OwnChecker` refuses contributing
methods in one pass, applies the existing callable closure and counts the
survivors. The emitter counts its actual rendered bodies independently;
its lowered-count test fails with an internal error naming the block.

One implementation refinement keeps acyclic ownership checks independent
of existing emitter limitations. Method-call SCCs and the presence of a
loop select the methods that can contribute recursive functions. Other
methods provide call targets/signatures only. Without a loop or a method
call cycle, outlines (IR spec 3.5, V-OUT-1's reachable unshared forest) and
joins cannot make a cycle. Thus skipping those bodies loses no mutual
block. The first module run exposed the need: the existing
`TypeRulesTest.sameClassFlowsAndNullFlowsAnywhere` accepts a cross-class
null assignment that the current emitter's class conversion cannot lower.
The candidate filter preserves that ownership verdict, including when
other methods in the document contain recursive blocks. No existing test
or verdict expectation was changed.

The dormant fuel option is not offered by `achates lean` (naming, "Fuel").
It has no `partial_fixpoint` obligation, so its commands are not judged by
this measured refusal bound. Its actual mutual commands are nevertheless
compared with an independent fuel-mode layout count from `frontend/own`.
This retains its existing form while checking every mutual command the
emitter writes. Catch-census additions classify the new typed boundary
and required-resource catches; the existing catch expectations stay.

`./gradlew -Pachates.t0=true :frontend:own:test :frontend:emit:test :frontend:cli:installDist`
passes (`build/c2t1w/z-fast6.log`, 48 s). New module tests cover each of the
four ends at equality and one past, integer overflow, the largest simple
cycle and its next size with a caller, pure steps versus binds, a block
inside one method, a lone long definition, and a missing/lowered allowance.
Earlier failed development runs are retained under `build/`: the first
run had the acyclic null-flow issue and unclassified new catches; the
first new cycle test needed IR method ordering corrected. One concurrent
Gradle attempt timed out on the existing checkout lock (exit 75), so all
subsequent Gradle commands wait for the prior foreground call to finish.
The unavailable `fastTest` task was replaced with the existing
`-Pachates.t0=true` module-test route, without changing any task or limit.

Next: complete census-input validation against the recorded counts and
unchanged source bytes, fixture build/coverage, mutation-patch judgement,
and every normal/deep set selected by the stated impact grep. Fixtures
remain C2-T1x's and the reviewer's; fixture-format's row is the builder's.

### Census-input validation and the first passing t0

This is validation of the implementation against the retained census,
not another measurement census. The old census and counter are unchanged.
No extraction, compiler input preparation, generator step or package
heartbeat probe is rerun. `z-replay-inventory.py` locates 1,211 saved model
paths, including every saved zero-block model of the named families; all
have retained IR or the recorded deterministic rewrite of retained IR.
The four RandomFlow ranges are reconstructed from their recorded seeds.

Commands (tools compiled only under `build/`):

```bash
python3 build/c2t1w/z-replay-inventory.py
javac -cp 'build/c2t1w/flowclasses:frontend/cli/build/install/achates/lib/*' -d build/c2t1w/z-replay-classes build/c2t1w/ReplayRewrite.java build/c2t1w/Replay.java
java -Xss64m -Xmx4g -cp 'build/c2t1w/z-replay-classes:build/c2t1w/flowclasses:frontend/cli/build/install/achates/lib/*' achates.emit.Replay saved
java -Xss64m -Xmx4g -cp 'build/c2t1w/z-replay-classes:build/c2t1w/flowclasses:frontend/cli/build/install/achates/lib/*' achates.emit.Replay flow
```

Both pass: saved models **1,211 documents, 2,075 blocks**; RandomFlow
**12,200 documents, 17,770 blocks**. Every block's checker n, R, N and Q
is at least the recorded count and every checker block is within the
four-measure bound. Every actual emitted block/function passes the
independent s, b, N_f, R and aggregate comparison. All saved Funs bytes
match (only the proof-regression models' import prefixes are normalized
back to Types/Consts); RandomFlow is compared with its recorded counts,
without saving another collection of source models. No census verdict
moves. The scalar, heap and IR-rewrite families, seven libraries and six
generator units are included in the saved models.

The normal impact set `bash tests/fixtures/review/M3-T18/run.sh .` passes:
116 Java-patch entries, 116 patches parsed, zero failures; its judge's
self-test catches all 44 plants with its six existing pins unchanged.
The exact specified impact grep selects 149 files in 71 sets. Its exit 2
is solely directory diagnostics for `tools/*`; the full file matches and
diagnostics are retained. Full normal/deep impact acceptance is pending.

`t0` had three Gradle-only wall-limit occurrences (180.2 / 180.3 / 180.1 s;
C 322.7 / 415.4 / 320.5; factors 1.13 / 1.00 / 1.00), with no test failure
reported. The prescribed unchanged Gradle test/install command completed
successfully twice outside the tier. A diagnostic invocation of the same
tasks with `--info` then passed in 3m30s (one CLI Test task executed, 169
tasks up to date); it reported incomplete binary CLI test outputs from
the preceding wall-limited run. No test output was edited, hidden, moved
or removed manually. After that uninterrupted completion, `make t0`
passes: **wall 42.9 s, C 93.1 CPU s, factor 1.00**. The CLI test-output
digests remain unchanged through the passing tier. No budget, option of
the model, timeout or comparison was raised.

The passing tier builds 2,280 fixture variants with zero errors. All
2,193 affected IR documents and manifests and all 15,642 Lean modules
are equal to their goldens. Both fast module suites pass: 483 ownership
tests and 166 emitter tests. `git diff --check` passes and the diff of
`tests/fixtures/expected` and `lean/ProofRegression` against main is empty.

Evidence under `build/c2t1w/`:

| File | Bytes | SHA-256 |
|---|---:|---|
| `Replay.java` | 3634 | `d41d5f5e1574f856c351748d9326ca0d8250138f0f672097e473b1a828972a77` |
| `ReplayRewrite.java` | 191 | `35e3d520ebe8e70201d973a3d0cb5185ee02f0d211da46560c8a2c62a47274a3` |
| `z-replay-inventory.py` | 2552 | `e6d823ce6b237ccdda31067a8fddba2c00440457a382d82ee2bba19fc1e843c9` |
| `z-replay-jobs.json` | 205652 | `f45012625eab4e6ea1a6ef5de14fc58328d42641416828922a2f091d7a382f79` |
| `z-replay-saved.log` | 1740 | `ceb2dd01cfcbd19cb27d18ee86ebc38c23092119b879c59ec8e19b8660f97c68` |
| `z-replay-flow.log` | 335 | `275c68325092f9877e92e982689307fbee4e8ab2a980f028d18c322e6ca60021` |
| `z-impact-files.txt` | 6460 | `173ace06f42d9cc432328fa1427ac32cf004a739f1a8d996d115dc69c472a460` |
| `z-impact-sets.txt` | 505 | `8c1a37460b85f24b9b56863cff749996177a2de96a53615e3d9146ada6b89fe0` |
| `z-impact-grep.stderr` | 2557 | `ef578c26a1a4cde8d3198f4090b3b892e443a630360c14e94ef9a1a6a6b66fd5` |
| `z-impact-M3-T18.log` | 394 | `3c6126aab18279b0ecea2c8b4251344cc5c7ff291684160da9e431505de0c29b` |
| `z-code-t0.log` | 1324 | `25cf4832417416d1b7ef8b7b1139b8681d865927b61233c4a5845ddd782694c9` |
| `z-code-t0-warm.log` | 1324 | `5d451f7d0dfafe434d8643975a25b58f01cac16f7bac12eba84ef6d9e18b0cdc` |
| `z-code-t0-final.log` | 1324 | `bc67d5e6ed529c3ea0c10c9fceee9eda15fb4b75f11e7c4a46f1f1c9e3bdb8e0` |
| `z-cold-gradle.log` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `z-cold-gradle-final.log` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `z-gradle-cache-diagnostic.log` | 217026 | `7d0a4d8de5abb59f85ac634384c2c2effeedab5df05b80a2aa4c97e8917f9cf2` |
| `z-code-t0-after-diagnostic.log` | 200431 | `1d6a87b8e572f20fe35057d526a95d53c2b04a786e7ea9f389b885da3a08d382` |
| `z-gradle-output-digests.txt` | 368 | `e0192043f6a2dc963bfbe1f585e250b35200839b51ac221681407a1946b5341a` |

### Full module checks, prerequisite recovery and boundary follow-up

Implementation commit: `8edbbd301` (normal hook t0 passes, wall 19.3 s,
C 39.2, factor 1.00). Full fixture build: 2,280 variants, zero errors;
`bin/achates coverage --milestone M12`: 802 of 802 met, 6,922 active
judged parts. Logs: `z-fixtures.log`, `z-coverage.log`.

The first normal impact batch passes C1-N1, C1-S2-f2 and C1-S4, then
C2-T1k is not runnable: its reader and planted readers need compiled
`AchatesProof.TvCheck.Json` and `SelfTest` imports. The command
`bash tests/fixtures/review/C2-T1k/run.sh .` reports six failed lines
(`z-impact/C2-T1k.normal.log`), including:

```text
FAIL reader: the probe did not run
FAIL plant honest: the planted reader does not compile
FAIL plant old-order: the planted reader does not compile
FAIL plant no-guard: the planted reader does not compile
... object file .../AchatesProof/TvCheck/SelfTest.olean ... does not exist
C2-T1k review: 6 FAILED
```

No assertion of the reader ran, and no product/fixture source repair was
made. `bash scripts/lake.sh build AchatesProof AchatesProof.TvCheck.Main`
completes successfully (286 jobs). The unchanged set is repeated with
its own distinct retry log: 218 reader cases (64 read, 154 refused),
zero differences; old-order and no-guard plants caught; honest validated
and accepted-as-rejected refused at theorem.extra. The first occurrence
and the passing retry are both retained in `z-impact/results.jsonl`,
with `z-impact/prerequisite-recovery.json` linking the evidence. This is
a cold dependency preparation issue, not a set made red by this change.

The boundary tests now exercise actual validated IR at the three body
faces as well as the numerical ends and cycle-size boundary. Two guarded
scalar functions have baseline J=4, N=26, Q=32, P=104. The following are
the last sizes inside their respective families; one additional statement
rejects both members with FIXPOINT_BLOCK:

| Family | Statements added in one function | N | Q | P |
|---|---:|---:|---:|---:|
| N: 63 additions per pure step | 120 | 15,386 | 15,392 | 61,544 |
| Q: one addition per pure step | 2,000 | 8,026 | 4,016,032 | 32,104 |
| P: divisor checks | 544 | 1,658 | 300,320 | 901,512 |

The two text counters also enforce C2-T1z's literal definition: a pure
`let ... := ...` contains no `←` in its text. Binding-delimiter parsing
still respects quoted identifiers, and expression tokens exclude the
binding pattern independently of that pure/bind classification. Dedicated
text-counter tests cover a quoted arrow without changing the IR validator
(V-NAME-1 requires ASCII parameter/local identifiers). The rule and its
documentation now say the same thing explicitly.

Inspected CLI failure API: `PipelineFailures.isInternal` reads the
component's typed `internal()` flag, not its message prefix;
`PipelineFailures.internal` prints the innermost cause. Consequently a
missing or smaller count uses `EmitException.internal`, and both outer
and root-cause messages name the first function. The plant test pins the
flag and the missing-count root diagnostic. This changes only the tool
error path; the all-passing validation replays never execute that path.

Latest verification:
- Both validation replays pass again after the literal-purity adjustment:
  1,211 saved model paths / 2,075 blocks, and 12,200 RandomFlow documents /
  17,770 blocks. All saved Funs bytes remain equal; all recorded n/R/N/Q
  counts and actual-body s/b/N_f/R comparisons hold, with no refusal.
- `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist :frontend:own:gateTest :frontend:emit:gateTest --info`
  passes on the final error-path implementation (4m04s, 172 tasks,
  13 executed, 159 up to date). Ownership fast: 485 tests, zero failures;
  emitter fast: 167 tests, zero failures; emitter gate: 17 tests, zero
  failures; ownership has no gate tests. Earlier full module command
  `./gradlew :frontend:own:test :frontend:emit:test` also passes (1m23s).
- `make t0`: **wall 43.2 s, C 93.7 CPU s, factor 1.00**, pass. All 2,193
  affected IR documents and manifests and 15,642 Lean modules equal their
  goldens; smoke has zero timeouts/crashes/failures. No fixture/golden,
  comparison, constant, model option, limit or promise file changed.

Next: restart the selected impact runs against this final implementation;
then the patch check and its pinned judgement, and the remaining normal/
deep sets before the builder's row, T-lane gate and review. The previous
impact results are retained, not overwritten.

Evidence under `build/c2t1w/`:

| File | Bytes | SHA-256 |
|---|---:|---|
| `z-code-commit.log` | 201972 | `650d2564cfc3d8b6593a75dd88f81d393a5a6ed616ff4f3d8a852994b3eb45e5` |
| `z-fixtures.log` | 195725 | `c4c79e3fe126d4371fd34714834efe0cc8c471a670995a0daa9012e6e2fbecb9` |
| `z-coverage.log` | 2693 | `4092d0efab751243cda77b715940ee273a33258c007f62a159579c0ca9a81950` |
| `z-body-boundaries.log` | 1076 | `b2e8c7096b0b540435a35765792125321d60c81f5efdfac721cd64d62b582d26` |
| `z-modules-full.log` | 6896 | `f6da9bbf94289647c3ddffd59985c589ec4c7c51b12672543e891bba219b5199` |
| `z-count-conformance2.log` | 6499 | `6934bc8d490bd2bfee7b6c0d2a1dbe9d4fed43c85d4cbfd340556c33c9081b52` |
| `z-invariant-kind.log` | 6467 | `0fa83bf96d961edeefcc3dae4068165fc2221335a95cc03d7d9ff3b15a01d58c` |
| `z-final-replay-saved.log` | 1740 | `ceb2dd01cfcbd19cb27d18ee86ebc38c23092119b879c59ec8e19b8660f97c68` |
| `z-final-replay-flow.log` | 335 | `275c68325092f9877e92e982689307fbee4e8ab2a980f028d18c322e6ca60021` |
| `z-final-verification.log` | 233715 | `7590953107e3210ac30501b8901fcaf18686326d2dddc843374db68dcbe5fb38` |
| `z-proof-prerequisites.log` | 93496 | `2e311e5c39a0e66d803630783d75b5bf04f304e2675616130913d869604e9bdd` |
| `z-impact/C2-T1k.normal.log` | 1659 | `1c05ee8ee3844636cd889f97f5ac434854d13b814d5d81d7081457c8de217002` |
| `z-impact/C2-T1k.normal.retry.log` | 531 | `8d93ab41bb9b5afa6a19397a0cc589f41b1318f849414d943374afa3cb520b8b` |
| `z-impact/prerequisite-recovery.json` | 954 | `89ff866dc860c7204f02d8ff5fda60c64b3d5587f505e6aeaf3322f6b7bad934` |
| `z-followup-t0.log` | 200456 | `816d6cfe10426dd21800b173f5aba3540c4793229cc9e8a7981181e57079a6a3` |

## Stop for the reviewer: M4-T1d's plant compiler assumes flat sources

2026-11-20; final code head `5d59677edf93eee33ee54c9bc37f8bd399bdece6`
(after `8edbbd301`); lane L, cores 8 to 11, container 16 GB. The follow-up
commit's normal hook passes (wall 19.6 s, C 39.5, factor 1.00). Full
fixture build/coverage pass again on that head: 2,280 variants, zero
errors; M12 802/802 requirements met.

**Stopped by the task's impact-set rule.** The final normal batch passes
39 sets, then this unchanged command exits 1:

```bash
bash tests/fixtures/review/M4-T1d/run.sh .
```

The failure is the fixture's plant compiler, not its product comparisons.
The set reports:

```text
compare1d: 216 expectations, 0 failures
ok   the product's 1098 lines are expected/probes.txt byte for byte
M4-T1d judge: 203 documents, 216 expectations, 2 notes (prototype differences), 0 failures
FAIL plant fieldsMayEqual does not compile: error: invalid flag: /tmp/tmp.v5I0ZSW0Yn/plant-fieldsMayEqual/src/fixpoint
FAIL plant daAnyBase does not compile: error: invalid flag: /tmp/tmp.v5I0ZSW0Yn/plant-daAnyBase/src/fixpoint
FAIL plant rule5Off does not compile: error: invalid flag: /tmp/tmp.v5I0ZSW0Yn/plant-rule5Off/src/fixpoint
FAIL plant shapeDropsFields does not compile: error: invalid flag: /tmp/tmp.v5I0ZSW0Yn/plant-shapeDropsFields/src/fixpoint
FAIL plant receiverListed does not compile: error: invalid flag: /tmp/tmp.v5I0ZSW0Yn/plant-receiverListed/src/fixpoint
FAIL plant copyNoKill does not compile: error: invalid flag: /tmp/tmp.v5I0ZSW0Yn/plant-copyNoKill/src/fixpoint
plants1d: 6 failures
M4-T1d review fixtures: FAILED (1)
```

Inspected `tests/fixtures/review/M4-T1d/tools/plants1d.py`: line 53
recursively copies the ownership source tree; line 59 constructs javac's
arguments from **every immediate entry** of the copied `src` directory
(`os.listdir(src)`). The newly added `achates.own.fixpoint` subpackage is
therefore passed as a directory argument. No plant compiles, so none of
its six assertions is evaluated. The product's pinned output and its two
standing prototype differences remain unchanged; the JVM/model comparison
also passes for the 97 methods the prototype can run (12 inputs each).

**Owner: the reviewer, on this branch.** Make the plant compiler handle
the new source subpackage without changing its cases, expectations, pins
or comparisons, then run its normal/deep set. The builder-trusted role
has not edited `tests/fixtures/review/**`. After that repair, the builder
resumes the remaining impact acceptance under the task's rules.

The batch stops at its first failure; there is no long command still
running. **Not done:** 31 remaining normal sets, all 57 selected deep
sets, the full `--targets all --check-patches --with-waiting` check and
its M3-T18 pinned judgement, the builder's fixture-format row, the single
T-lane gate and the full review. The earlier M3-T18 normal pin/shape check
passes, but it is not that full mutation check. No gate or review has been
requested on an incomplete acceptance record.

The final impact inventory is the specified grep, 149 files in 71 sets;
57 scripts offer `--deep`. The commands below are all
`bash tests/fixtures/review/<set>/run.sh .`, on head `5d59677ed`. The
normal/deep runner and each child PID are saved under `build/`; the
foreground runner exits at this failure. Previous prerequisite-failure
and retry records remain in the earlier `z-impact/` directory.

| Normal set | Exit | Wall seconds |
|---|---:|---:|
| C1-N1 | 0 | 22.243 |
| C1-S2-f2 | 0 | 3.905 |
| C1-S4 | 0 | 5.404 |
| C2-T1k | 0 | 14.893 |
| C2-T2c | 0 | 0.036 |
| M1-S1 | 0 | 11.414 |
| M1-S2 | 0 | 3.345 |
| M1-T6 | 0 | 13.606 |
| M12-S4 | 0 | 1.434 |
| M12-S7 | 0 | 15.544 |
| M12-T10b | 0 | 4.368 |
| M12-T3 | 0 | 5.353 |
| M12-T4 | 0 | 24.523 |
| M12-T5a | 0 | 18.009 |
| M12-T5b | 0 | 13.871 |
| M12-T5c | 0 | 16.507 |
| M12-T5d | 0 | 18.052 |
| M12-T6a | 0 | 27.771 |
| M12-T7b | 0 | 5.537 |
| M12-T7c | 0 | 29.775 |
| M12-T7d | 0 | 15.168 |
| M12-T7h | 0 | 7.636 |
| M12-T7i | 0 | 19.339 |
| M12-T7j | 0 | 13.227 |
| M2-S1 | 0 | 4.724 |
| M2-T3a | 0 | 6.603 |
| M2-T3b | 0 | 13.575 |
| M2-T6a | 0 | 11.733 |
| M3-D2spike | 0 | 17.437 |
| M3-S1 | 0 | 6.836 |
| M3-T11 | 0 | 12.504 |
| M3-T13a | 0 | 30.160 |
| M3-T1c | 0 | 6.766 |
| M3-T3b | 0 | 24.777 |
| M3-T3c | 0 | 10.887 |
| M3-T4a | 0 | 29.148 |
| M3-T6 | 0 | 16.231 |
| M4-F4 | 0 | 5.591 |
| M4-T16c | 0 | 6.461 |
| M4-T1d | 1 | 1.924 |

Raw evidence stays under `build/c2t1w/`, out of git. The results JSON
contains each command, head, log size and SHA-256, including every passing
set's raw log. Reproduce the deciding output with the command above.

| Evidence | Bytes | SHA-256 |
|---|---:|---|
| `z-followup-commit.log` | 200714 | `b4ae6bdb028391ebe523e73e3df8103d5d7156875a9e3f85c8742382b1b06e4b` |
| `z-final-fixtures.log` | 195725 | `c4c79e3fe126d4371fd34714834efe0cc8c471a670995a0daa9012e6e2fbecb9` |
| `z-final-coverage.log` | 2693 | `4092d0efab751243cda77b715940ee273a33258c007f62a159579c0ca9a81950` |
| `z-impact-plan.json` | 3362 | `844c8be583f091bfbe424a90438425311f2eb26c301889072d5734002aecf78f` |
| `z-impact-final-run.py` | 1480 | `ae2e089f51eaccaa2ad31cd9f8d5562dc03accce332445b1330b4874548bba3b` |
| `z-impact-final-run.log` | 3756 | `0ead550cba3644c0a13c37488288919e5a1416467291efec7c02b4bb1f504854` |
| `z-impact-final/head.txt` | 41 | `dec00fb2ad5c0b32ebeb234e5046eafaf8188e90139a0682ebe7a4892dcfbd35` |
| `z-impact-final/results.jsonl` | 13558 | `1adaa011727d2372a50992bd9624a28ea363f459ceacb758b6b671da6c6ed76a` |
| `z-impact-final/stop.json` | 375 | `db711fcaba4e9dfa6aad207cf88f11dabb3c110c363c99014b19f4e90ccc3a43` |
| `z-impact-final/M4-T1d.normal.log` | 3618 | `bc98a66108a4e3334742bf54575ba7f245f2a9d47c345c171e8ccf110b7f2ece` |

Stop-record verification: `make t0` passes (wall 6.8 s, C 9.2 CPU s,
factor 1.00); `git diff --check` passes; fixture/review/proof-regression
diffs are empty. `build/c2t1w/z-stop-t0.log`: 2575 bytes,
SHA-256 `42189ae9a42502203828184c3339a65f9463170f372ef27dd1284c4fa91a1129`. The normal commit
hook is still required. Next session: the reviewer's fixture repair, then
builder acceptance resumes; do not take this as a full review request.

## Lane T: acceptance resumption after the set repairs

2026-11-20, builder-trusted, lane T (cores 0,2,4,6), 16 GB.
Clean start at `b6756d4ec`. `git status --short` was empty, and
`git log --oneline C2-T1w..main` was empty: no merge or merge-touched
acceptance rerun was needed. No review request existed.

The gate-session brief described earlier work as complete, but the
checked-in handoff above and STATUS still left 31 normal sets, 57 deep
sets, the pinned full patch check and the builder's fixture-format row
pending. The reviewer at `b6756d4ec` had already run repaired M4-T1d
and M4-T16d normal/deep successfully; the former supplies one of the
57 selected deep runs. No product source changed after `5d59677ed`.

Resume command, foreground, no terminal:

```bash
setsid -w python3 build/c2t1w/t-impact-resume.py </dev/null >build/c2t1w/t-impact-resume.log 2>&1
```

The runner uses the unchanged `z-impact-plan.json` inventory and runs
each pending `bash tests/fixtures/review/<set>/run.sh [--deep] .`
serially at the script's existing counts and limits. It retains the
39 original passing normal runs and the reviewer's M4-T1d normal/deep
results, then runs the 31 remaining normal and 56 remaining deep runs.
It saves its PID, current child PID, exact command, head, exit, wall
time and each log's byte count and SHA-256; it stops at the first
nonzero exit. It changes no input, fixture, patch, comparison or option.

All 31 resumed normal runs pass. Together with the prior final-code
results and the reviewer's M4-T1d repair, all 71 selected normal sets
now pass. Deep acceptance, patch judgement, the fixture-format row,
gate and review request are still pending at this intermediate record.
The row belongs to the builder under the plan and is outside this
role's allowlist; the person has been asked whether to authorize that
one row here or leave it to the separate builder session.

| Resumed normal set | Exit | Wall seconds | Log bytes | SHA-256 |
|---|---:|---:|---:|---|
| M4-T2a | 0 | 9.053 | 30988 | `ec21d74aad802f7c698188c1495b348f6eec1e114bbc40232001af7186d84908` |
| M4-T2b | 0 | 28.591 | 2046 | `8e328fcd22a9a03d67ad444888ce0fe7e164cf5a4c69de2026e56775361b6e91` |
| M4-T3a | 0 | 10.593 | 7259 | `67a0162848b32ded425b38a9d835f44fe21ceae1fd1add1cc7d67349c6141e4d` |
| M4-T3b | 0 | 2.990 | 2567 | `ac4457e2ced4b33d4bf6580853f266fc8451d08a207a8d2e07ad4767cd19a23e` |
| M4-T4a | 0 | 12.999 | 4526 | `9910000bbbdfe880072476703d703e4137b4515469476b2ec1c83f0325f9b09c` |
| M5-F3a | 0 | 8.534 | 6595 | `a45478d612fd66e7afa39b865dd25235dc8618928f8eb135feae9b27238534c6` |
| M5-F4 | 0 | 4.337 | 2324 | `af443e45385af748b3dcc31fd8d9742475162fdb72652729006e5e15dfd41085` |
| M5-T1b | 0 | 2.071 | 1093 | `31b230c1ebef75de2be641ec5e49cbe98ae4162d1f2bab91579029cb2fa5a81d` |
| M5-T1c | 0 | 9.939 | 1600 | `9fd7a3853fc649a1738e2942642d0804b65b27232227fbece1581165c81f5f10` |
| M5-T2a | 0 | 14.124 | 9688 | `4b11ef48f8f449ea52b51979b81ee989cc56a96695774c04dd5e6721e91845d9` |
| M5-T2c | 0 | 17.294 | 11416 | `72925ab1d3e63f8566e892f095016903dce4b40f2b3893c3b2cfc0c94c3ef370` |
| M6-F1 | 0 | 6.112 | 1476 | `b328810fe1d4719363a82e386739bb90db280a9b59e3df344ecdd763015a01dd` |
| M6-F1b | 0 | 9.850 | 982 | `358fd02b0de67868c253bbe36bfd7bf84848d1fe7dff5ca95d6d91dee2ba34a1` |
| M6-F2 | 0 | 10.276 | 1652 | `a9c6e3250a6627a34dce1b3ce699f6aafff7436fca5b15b9bc76e122d1e957b9` |
| M6-F4 | 0 | 11.435 | 1014 | `c21776952d73b94dba945845ad1d05ad235601e72c6bdc1751c7e31d911d4c58` |
| M6-F5 | 0 | 13.176 | 1786 | `00e93fc2b4180ef3fef609e82d90631b4c6d9a6b6816390801d906bd7233db6c` |
| M6-F6 | 0 | 11.725 | 8006 | `7c4ecdb5fd1f8e2309d9291dee472e603a5433ee81db746757fce4b96a36e59d` |
| M6-F6b | 0 | 14.361 | 766 | `22b6ef64dbe0b02ef2f1f9c833b1c249d97be721e87593adbe651193ba359a37` |
| M6-F7 | 0 | 7.977 | 985 | `b25a20b629b020aa6b0233f26f16d90b77bc546942d0a3329679a386f03b96c3` |
| M6-T1a | 0 | 10.874 | 15392 | `d3862c6e3367c43fbedeeba57819846ea2d83db5f7b1053c8b37e647ac17d7c6` |
| M6-T1b | 0 | 9.920 | 26144 | `7dade7de81add39365619e0d77bb32df33324414e631f870850a3ec6292d19bd` |
| M6-T1c | 0 | 13.407 | 7819 | `bbe91a6eb9a20ab0f1458eda86a7f74bf3cd6d92ff808cf42c84e64e35e301b6` |
| M6-T1e | 0 | 5.632 | 7411 | `1f59de4f1d8e231fb904c42e6497fd1ea56b544c4510193d74eba5b1b624da6c` |
| M6-T2c | 0 | 10.475 | 8609 | `4ab5043c4fd977b930ddfc962dc958c954f2b10078faa697ff19b0cfaadbd480` |
| M6-T2f | 0 | 12.541 | 7462 | `c340234ea71e1e4132be026d8ab4370db551a2fbda33dc272742a230ffe76d74` |
| M6-T2h | 0 | 1.648 | 9033 | `e7d33352774e6ef915d50ad2ddce1e19bd6da0f0813c06c464c3488e82befaf2` |
| M6-T3a | 0 | 7.150 | 1088 | `5600c798d52d63043a98185c9ca0f2ef937ee42ffa37faa5fcf95bf60e0f0546` |
| M6-T3b | 0 | 4.680 | 706 | `4973aee47acf706ad0b7f83fc1651ff4560bcd9f3f16e1bcad1dfe11fb54c1f3` |
| M6-T6-act | 0 | 13.903 | 4564 | `1da89bc29100cdbd30dcfabae682bbe7e9cabc5d2d830b69d9769d8c9d6452a2` |
| M8-T5e | 0 | 5.493 | 18 | `024525d5c5453988e0d9f477f167d8638b9e2bcf4bcd4dfcb3e3db41ad98272d` |
| M8-T5u | 0 | 4.975 | 18 | `0b467f0c5eb7423c6d81b7177db3c32001738af2ec7c53d87b219a47b9f229f0` |

Logs are under `build/c2t1w/t-impact-resume/` and remain out of git.
The runner and inventory are retained under `build/`:

| File | Bytes | SHA-256 |
|---|---:|---|
| `t-impact-resume.py` | 1811 | `92ea4fb03ab5e0e520fc63f83b02283522458f46a5524e04dead1d2007395f2f` |
| `z-impact-plan.json` | 3362 | `844c8be583f091bfbe424a90438425311f2eb26c301889072d5734002aecf78f` |

## Lane T: impact acceptance complete; stop at two unpinned M3-T18 F3 errors

2026-11-20, builder-trusted, lane T (cores 0,2,4,6), 16 GB. No product
source changed. The clean-start/current head is `b6756d4ec` (final product
`5d59677ed`); `git log --oneline C2-T1w..main` remains empty, no merge.

The foreground impact runner exits **0**: **87/87 resumed runs pass**,
31 normal and 56 deep, summed wall **14,328.457 s**. Combined with the
39 earlier final-code normal passes and the reviewer's repaired M4-T1d
normal/deep results, **all 71 selected normal / 57 selected deep sets
pass**. The reviewer also passed M4-T16d normal/deep as recorded in STATUS.
No fixture, pin, comparison, input count, limit, model option, promise or
product code changed. These are impact runs, not a new measurement census.

The exact acceptance grep still selects **149 files / 71 sets**, 57 with
--deep; files, set inventory and directory diagnostics are byte-equal to
the original. Exit 2 is those same directory diagnostics. The byte check
`git diff --stat main...C2-T1w -- tests/fixtures/expected lean/ProofRegression`
exits 0 with empty output. M3-T3c --deep directly confirms:

```text
ok   achates check on 2193 IR golden(s) gives the manifest golden byte for byte (the --out directory is made)
ok   achates lean with the manifest golden on 2193 IR golden(s): 2185 give the Lean golden byte for byte (every accepted entry's lean name is the emitter's); 8 document golden(s), which have no Lean golden, give a module whose defs are the manifest's ACCEPTED entries
M3-T3c review: 0 failed (--deep: every golden through achates check and achates lean, the JVM defaults)
M3-T3c review fixtures: all ok
```

M12-T7c --deep passes the copied suite's real `make proofs`: nine models,
54 validated, `proofs: ok`, including kernel replay, then all its negative
declaration/model cases. The 11 failure-looking impact-log lines were
inspected: expected planted-reading failures in M1-S1, M2-T6a and M5-F4,
not failures of their sets. The intermediate normal table above stands.
Each following command is `bash tests/fixtures/review/<set>/run.sh --deep .`;
logs are `build/c2t1w/t-impact-resume/<set>.deep.log`.

| Resumed deep set | Exit | Wall seconds | Log bytes | SHA-256 |
|---|---:|---:|---:|---|
| C1-S4 | 0 | 22.763 | 2415 | `40829da8c8ece32ae7b68480fde1c47cbadd7a6476df445b65bacab0b96149ae` |
| C2-T1k | 0 | 107.757 | 4816 | `6af4734c73b5d287acc181bcf9b1d96837dbaff18f8a1528dc2521be2ca808c6` |
| C2-T2c | 0 | 2579.870 | 2712 | `263b8d0a8cc22752560943c83fe8e8555dcf83eae7835d6d2916aee09e56f997` |
| M1-S1 | 0 | 18.188 | 1205 | `ece51a53c1a82b3d39e134c14adc294f3c23d49e37a1b95fddfbdf8f4dab9859` |
| M12-S4 | 0 | 205.870 | 1624 | `ff4e250faf576f7b78b7f3f3f7ab0e898d5cd290940360396aeac6c4728de225` |
| M12-S7 | 0 | 347.986 | 5192 | `f4aef58b6fa6e79b9f8da2410250d8974c79e5b5c200a2344520a6c51971fb87` |
| M12-T5a | 0 | 165.790 | 5931 | `b98e0179615660815ba1637504a536b11078653a94bd79d392a2223a404a5fa5` |
| M12-T5b | 0 | 593.814 | 14627 | `201c208e76586dca8ebd4721ddfe69eda6679cbde909754f6f27f56f0e57b20e` |
| M12-T5c | 0 | 292.860 | 12550 | `339569b492ecba2225ad0e9741d54bd118b9b0c4e96f2fe7d863bc2cc341cd05` |
| M12-T5d | 0 | 1156.931 | 19954 | `7d1c2effd60b5fcd944250f34aafb223db3dd362995312d1b72322b6341727df` |
| M12-T7b | 0 | 227.637 | 2566 | `a6be6e369fe3ca0b113fb6430953d6b02ffe04aa0d1e9e3d197f8c4884ea3849` |
| M12-T7c | 0 | 1969.268 | 3836 | `a1666190489ad5527cd28f2c9af84feab6f102e0c50e0e936026ce237d4b8cdf` |
| M12-T7d | 0 | 160.591 | 1563 | `8de1582fd10ad36e6b12105a6b1ca17f049ba7d4fdf44e7bb76b04db5d74e237` |
| M12-T7h | 0 | 67.658 | 2989 | `0a624722d0b09584d7edcd49aa7ab8d6756d1a35b5bf4daf07d1b69b55d1c768` |
| M12-T7i | 0 | 32.358 | 3240 | `b432609543623d8fb8f7937c880f5c1cd692c29b73044d6094dd7f451e9c8ae6` |
| M12-T7j | 0 | 39.641 | 962 | `6c45cfd8639d46e82727324c3f84e74ddeaf4f1dcba9e9bb43051f068280a7d5` |
| M2-S1 | 0 | 5.375 | 841 | `3b3d904340dc4fb86496402f972fb6486f95c2b8bc7cabff926b8897f3350395` |
| M2-T3b | 0 | 135.003 | 1696 | `2eb874eb4f4421f394d3a6a5aedf0940a265c7d25d68fb35447631b6dc264561` |
| M2-T6a | 0 | 83.559 | 8525 | `3a2244b7f097e2e375819f2c12e0e6e1cda11f720348e4a90e5e45fe16e1a6c3` |
| M3-D2spike | 0 | 227.071 | 8722 | `62615c2173f25e2e99f8503792807f493d6fa5cb0de1b84a1acdd6982f8add4b` |
| M3-S1 | 0 | 10.394 | 2696 | `fbae1e0d0f4250e6a67edac12d485409aa573ecc981e960e04080102414f8f80` |
| M3-T11 | 0 | 229.093 | 2320 | `aa59bb20b29f6cd82b9187d55a270658b5859acc626f1373079d99a950743717` |
| M3-T13a | 0 | 174.392 | 11694 | `f46c2f78631569f90307268a05df81cbf225f52d75c0cb7346105714327b5851` |
| M3-T1c | 0 | 22.606 | 7422 | `b16fd66859ba3495a61ae9b248eb2e6b6777e9475bedb1804071c02c234596fb` |
| M3-T3b | 0 | 282.979 | 20084 | `3fe8604bdfe09caeeda4e591994c7607d23d99d5baa37faea7531a93ddd67781` |
| M3-T3c | 0 | 1350.995 | 8094 | `2534565c4081b495c19e1d560106ababdba2b1cec20efa4afc2cbd3461332c6d` |
| M3-T4a | 0 | 143.003 | 22678 | `e6e78f8faf4daaf2f300b2293f136f353b809fcbbc28c93efe8947fd523aae3a` |
| M3-T6 | 0 | 46.924 | 3265 | `5e2d299ee7c7f0d2cd51771e0eea70a1176c5311fc6fad42f8d996b2b6286c35` |
| M4-F4 | 0 | 719.799 | 6106 | `96b86e36da6db0c2864d797ba607032bca1b6c83be3b55052c5b8f4a958c4f96` |
| M4-T16c | 0 | 34.512 | 4127 | `3d9f8d4cae339036056649b9c27c0c69fd824a4ca87b481b299a985f01e78031` |
| M4-T2a | 0 | 18.059 | 31997 | `dd5cfb48b1aec704569faa715f42fce53b70535385a29eea311ba30f87189580` |
| M4-T2b | 0 | 197.280 | 4381 | `3a379ef9f6020438fab420b03668758222c5089d744ecdd0f954ca5ba63e3f38` |
| M4-T3a | 0 | 20.316 | 7809 | `a2e0f8826ee51491e6b55027aa01ceffa4351bcea0dd4029a8296141fdc28022` |
| M4-T3b | 0 | 62.780 | 3234 | `e0d35aa399fe3fdf9b1cdd0dc0460a581dc6496deae36ad1c7fcbcb2f2d14a39` |
| M4-T4a | 0 | 36.878 | 5706 | `c93e6d887a241ee89d3913db51a588895610d1ceaf5ce59a50f7862157d25628` |
| M5-F3a | 0 | 953.157 | 22206 | `c0a35c6c737d471a824bb9df7f2e16e62403889d641f18fb6e93b9e37a844206` |
| M5-F4 | 0 | 122.659 | 3104 | `e86587e982c5420b181461042541f6bcd1ec0b29fba74ba3fd8da2933317ffd0` |
| M5-T1b | 0 | 9.973 | 6377 | `187c5cfdabe094e9d46eba9db0db60ab79f5bd1b52303eec11811051fc4ab199` |
| M5-T1c | 0 | 114.831 | 4885 | `535011b9e92b09736ca7c50fc34afd5f420e2d94e0870a143a3556ad97342b1e` |
| M5-T2a | 0 | 19.401 | 12194 | `85e3127be8b22efb68adcbec7a0799601165bf86b083f70de317910367d1cabe` |
| M5-T2c | 0 | 29.155 | 12004 | `887355a4533808057597aa044d1173bb6c31f6a9470c14fa203bf0d7b4478ddb` |
| M6-F1 | 0 | 16.423 | 2340 | `6d1cd5f02e88ff3f5eacb0fc62ae9cb51d55e665820edfda15998ffc4d8df98f` |
| M6-F2 | 0 | 14.156 | 2519 | `1d520b637c31553e5123c6799e85312b83dc6b7b7fbc63cf7eab9ef845f3cade` |
| M6-F4 | 0 | 30.991 | 1885 | `67849353ecb744d4630b1fd4688c5264ab4785053effb5c86a1f5ac645565f2c` |
| M6-F5 | 0 | 51.209 | 3049 | `ccef48ea3e0f6b5f6f27950e9ddc835f022e002f1b354f5424b03b978a7992d9` |
| M6-F6 | 0 | 21.238 | 8101 | `2a2561f87a766b00f57fe51760009f34d32fd97c0c2793564ec5ec4d31b83fc5` |
| M6-F6b | 0 | 287.767 | 2689 | `ef5a37d98a023e906ec5c8bac5b61e503d07a36d36f92d27c4a2c93119c5e044` |
| M6-F7 | 0 | 20.712 | 1879 | `94fa2b975128bb38b572b70b7554861f0a0c31c7ee5b6defaebc85bf6626fb02` |
| M6-T1a | 0 | 10.959 | 15392 | `d3862c6e3367c43fbedeeba57819846ea2d83db5f7b1053c8b37e647ac17d7c6` |
| M6-T1b | 0 | 9.942 | 26144 | `7dade7de81add39365619e0d77bb32df33324414e631f870850a3ec6292d19bd` |
| M6-T1c | 0 | 156.694 | 11829 | `f50b6dfd3475c2d100e638a1b5ae354aae099b178d4a76638486e3201d1877e5` |
| M6-T1e | 0 | 33.203 | 9570 | `9ac46b872918afd2479d68de95850b025eb485cdbf353401152ecd332f26672f` |
| M6-T2c | 0 | 187.108 | 10718 | `0bdba53de62351194dc20af032d43dea479262148a988869f03491e2c4228bd7` |
| M6-T2f | 0 | 74.835 | 8461 | `46e3bf3237054bbb97b63f0e0a5e08280949dc19ef6156bae184d4e6be3c3689` |
| M6-T3a | 0 | 7.036 | 1088 | `5600c798d52d63043a98185c9ca0f2ef937ee42ffa37faa5fcf95bf60e0f0546` |
| M6-T6-act | 0 | 60.877 | 4942 | `7e0d744a85a481082d41628c8416941a31eee4aa2b299d82792afb16a35a6aa1` |

**The patch-check stop.** Foreground, no terminal, exact PID saved:

```bash
setsid -w bash -c 'echo $$ >build/c2t1w/t-patches.pid; exec bash tests/fixtures/review/M3-T18/run.sh --deep .' </dev/null >build/c2t1w/t-patches.log 2>&1; echo rc=$?
```

Deep step 1 launches `bin/achates mutate --check-patches --with-waiting
--keep --scratch <tmp>/scratch --root <root>` with a fresh store. Default
`--targets all` includes 116 Java-patch and 19 Lean-patch entries (C2-T2e
and this set's rule). Initial checks pass: `patches: 116 java-patch
entries, 116 patches parsed, 0 failure(s)`; the judge self-test catches
44/44 plants, accepts the six pins and checks the 19 Lean-patch line forms.
The runner then reports **two unpinned F3 internal errors**:

```text
own-statics-array-write-allowed          F3: document/java/document/DocStaticTwoStores.error:1: internal-error: document: java.lang.IllegalStateException at achates.own.fixpoint.ShapeFlow.refuseFrozenWrite: internal: the checker accepted a write to a static constant (33 s)
own-statics-array-write-local-alias-missed F3: document/java/document/DocStaticTwoStores.error:1: internal-error: document: java.lang.IllegalStateException at achates.own.fixpoint.ShapeFlow.refuseFrozenWrite: internal: the checker accepted a write to a static constant (33 s)
```


Both saved `document/java/document/DocStaticTwoStores.error` files hold
this exact first line (171 bytes each):

```text
internal-error: document: java.lang.IllegalStateException at achates.own.fixpoint.ShapeFlow.refuseFrozenWrite: internal: the checker accepted a write to a static constant
```

Neither entry is in `review/M3-T18/expected/check-patches.tsv`. The
judge's documented rule (`tools/checkpatches.py:13-41`) fails unpinned
F3/internal-failure lines; it requires positive `applies, compiles,
changed <n>` for these entries. The six standing pins are five non-applicable
entries and `lift-cf2-name-only`'s CF2 dump stop; that separate standing
stop appeared earlier. These new errors are not additional accepted pins.

**Owner / next:** M3-T18's reviewer, classify and route on this branch
under the task's reviewer-owned-set stop rule. The throw is trusted
`frontend/own/src/main/java/achates/own/fixpoint/ShapeFlow.java:391-393`;
a routed code repair belongs to builder-trusted. This does not claim a
fixture or comparison is wrong. No fixture, patch, pin, F3 rule or product
code was changed to make the check pass.

After preserving both deciding errors, the exact run PIDs were saved
and TERM sent only to those numeric PIDs. Command exit **143**, deliberate
termination after **71 entry lines**; the remaining 64 entries and the
final full-catalog judge/dump/attribution steps are **unrun**. This is an
incomplete failing attempt, not a completed patch verdict or an accepted
exit 1 on six pins. The exit trap reported a nonempty scratch directory;
a subsequent scan by saved session and exact scratch-argument prefix
found **no remaining run-owned process**. No long command was left running.

**Not run / not written:** gate, full review request, builder-only
`docs/fixture-format.md` FIXPOINT_BLOCK row. The draft under build/ is not
a review request. The task stays under Tasks in progress for the owner
above; the subject has no continuation marker. Prior module tests,
coverage, census validation and measurements stand on unchanged product
source. T0 and the normal commit hook remain required for this record.

Evidence under `build/c2t1w/`, out of git:

| File | Bytes | SHA-256 |
|---|---:|---|
| `t-impact-resume.py` | 1811 | `92ea4fb03ab5e0e520fc63f83b02283522458f46a5524e04dead1d2007395f2f` |
| `t-impact-resume.log` | 7848 | `93f6d545712b125e7a8e6f97bb4ff6bb53411b75a337d6f62daff9bec3f2d7d4` |
| `t-impact-resume/results.jsonl` | 29877 | `9da06683c312109c7062e76e11c8db2adb89c14a74fff120c57ab8697cd2ab86` |
| `t-impact-suspect-lines.txt` | 1179 | `fec99dae3a5e8c5b7d03775a86e9c8a16a1083abc4f491a347dab49c01296931` |
| `t-byte-diff.txt` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `t-impact-files.txt` | 6460 | `173ace06f42d9cc432328fa1427ac32cf004a739f1a8d996d115dc69c472a460` |
| `t-impact-sets.txt` | 505 | `8c1a37460b85f24b9b56863cff749996177a2de96a53615e3d9146ada6b89fe0` |
| `t-impact-grep.stderr` | 2557 | `ef578c26a1a4cde8d3198f4090b3b892e443a630360c14e94ef9a1a6a6b66fd5` |
| `t-patches.log` | 6769 | `27865ad9066ec2cabf162b86765cfb06c4aaa4df4786322a7ef60fd36a468538` |
| `t-patch-stop/errors.json` | 768 | `af1a9c72605c66d8dcee56d2ecfac1f21b170df6ba1a70430609b8a0b00003eb` |
| `t-patch-stop/own-statics-array-write-allowed.error` | 171 | `63bd1ce9014b421230bcf7e7f3d23940c274c5f60effba60ebc82c3131135a7e` |
| `t-patch-stop/own-statics-array-write-local-alias-missed.error` | 171 | `63bd1ce9014b421230bcf7e7f3d23940c274c5f60effba60ebc82c3131135a7e` |
| `t-patch-stop/stopped-pids.json` | 316 | `1647a71701407095a86d00bf5aa1a5be8ec6b17746300da94cc31c6b54813bd8` |
| `t-patch-stop/leftover-pids.json` | 3 | `37517e5f3dc66819f61f5a7bb8ace1921282415f10551d2defa5c3eb0985b570` |

Exact heads: C2-T1w `b6756d4ec2eb7a033921690468574b6b2b7cf5e3`, main `bc034c94d892cbbfc7965ce212eea250ae693bb0`.

## Lane T: stop-record validation

`setsid -w make t0 </dev/null >build/c2t1w/t-stop-t0.log 2>&1; echo rc=$?`
returns **0**, every row ok, with no cold-build limit or known flake stop:

```text
total ok wall=8.5 budget=60 limit=180.0 C=10.7 f=1.00 judged=10.7 Q=4/1 S=240.0
```

Raw log: 2577 bytes, SHA-256 `d3b637b8432182fd64de7d063cdf7e5fb5c594e459fbff4c406d94f05d8d7f24`.
`git diff --check` passes. Only STATUS and this note are staged; the
commit uses the normal hook, with no bypass. No gate or review request.

## F1 repair: preserve the emitter’s checks of checker output

2026-11-21, clean start `a505572f8`, lane L (8–11), 16 GB. Read
`docs/reviews/C2-T1w.md`, “Before the gate”, whole; decisions C2-T1v
item 2, C2-T1y and C2-T1z; `docs/mutation.md` lines 21 and 69. F3/F4
remain harness errors. The copied layout must not convert the emitter’s
check of the checker into a root exception of own before a manifest exists.
F1 defers an explicit checker-output refusal by discarding the entire
document’s tentative counts. Round 1 finding F2 extends this to the
copy’s ShapeException for spelling refusals. Layout assertions still
fail.
The emitter still checks every mutual block for missing/lower counts and
the same bound before returning Funs. No bound, count, comparison, pin,
fixture, same-behavior rule or assumption word changes.

### Classification of copied guards

Read every `throw` and `orElseThrow` in `achates.own.fixpoint` and its
emitter twin. Deferred with ShapeVerdict (the emitter twin is unchanged):

| Class | Sites | Why / test |
|---|---|---|
| Frozen write | ShapeFlow.refuseFrozenWrite, both defs/store and callDefs | Checked root and write summary; static store and Arrays.fill tests, emitter Flow stops both |
| Manifest writes | ShapeHeap constructor, non-reference parameter | Manifest output; invalid scalar writes test, emitter Heap stop |
| Missing allocation | ShapeHeap constructor, reached A without allocation | Resolution output; forged A(3) test, emitter Heap stop |
| Missing root variable | ShapeHeap.access | Resolution output; forged check binding test |
| Accepted closure | ShapeTranslator.callee | Checked accepted/callable set; absent callee test, emitter Translator stop |
| Exception chain | ShapeObjects.exception | Accepted throw without modeled chain; java.lang.Error test, emitter ObjectTypes reason refusal |
| Class flow | ShapeObjects.convert | Accepted conversion without checked tree flow; unrelated types test, emitter ObjectTypes reason refusal |
| Field/class lookup (additional sites) | ShapeObjects.fieldType and findFieldType | Also read checked field paths; missing field and class tests; emitter ObjectTypes retains the same guards |

All other throws stay internal: ShapeFlow variable membership, V-HEAP-1,
liveness and statement-kind assertions; ShapeHeap duplicate IR-node
identity, place/local/type assertions; ShapeTranslator control destinations,
region construction, V-HEAP-1/V-ELEM-1 and impossible types; ShapeLayout
scope lookup; ShapeObjects tree-wrap variant and field-V assertions;
ShapeConstants void type; ShapeNames resource I/O, name construction and
method-id assertions. These depend on validated IR, resources, or layout’s
own derivation. ShapeNames and ShapeObjects spelling refusals follow F2
below. The corresponding tests cover deferred spelling refusals and a
duplicate-node assertion. The catches are classified in own’s
catch-census resource.

Integration tests place a valid two-function cycle beside each bad output
class they can reach through the public count API, assert the whole
document has no counts and its manifest bytes are unchanged, and assert
the original emitter guard/frame (including reason-coded ObjectTypes
refusals). Existing BlockCountsTest keeps testing absent and lower counts.
Initial full module run exposed only the new catch missing its census
entry; that task-local omission was corrected before rerunning.

### F1 acceptance in progress

Final product code is frozen for these runs (base `a505572f8`, modified
sources and tests; hashes in `build/c2t1w/f1/source-hashes.json`). All
commands run sequentially in the foreground through
`python3 build/c2t1w/f1/accept.py`; its runner and each child PID are saved
there. The impact grep is exactly the task’s, still 149 files / 71 sets,
57 deep variants; its exit 2 consists solely of the same directory
diagnostics for tools/* (full matches and stderr retained).

- Full own/emit module command and installDist pass: 494 ownership tests,
  169 emitter tests, 17 emitter gate tests; no failures or skips. Nine
  ownership guard tests and two emitter deferral/guard tests are included.
- Retained census validation, without a new census or end measurement:
  Replay saved passes on 1,211 saved models / 2,075 blocks; Replay flow
  passes on 12,200 recorded-seed documents / 17,770 blocks. Checker counts
  are at least the retained n/R/N/Q, P is within the unchanged bound, and
  actual emitter s/b/N_f/R counts remain within the allowances. All saved
  Funs bytes match. The total is the same 19,845 blocks.
- Fixture build passes: 2,280 built, zero errors. Coverage M12 passes:
  6,922 active judged parts, 802/802 requirements. Golden/ProofRegression
  diff against main is empty. M3-T18 normal passes.
- The whole M3-T18 deep is running. Its three F1 entries already read:
  `own-statics-array-write-allowed: applies, compiles, changed 6`;
  `own-statics-array-write-local-alias-missed: ... changed 2`;
  `own-statics-read-anchored-as-allocation: ... changed 98`, including
  92 errors stopped by the unchanged emitter (F2). Final judge, dump and
  attribution results are pending; no pin or rule has changed.

The runner then executes every other selected normal/deep impact set. It
stops at the first red set for classification. The remaining builder’s
fixture-format row, lane-T gate and full review stay with their owners.

### Whole M3-T18 deep after F1

Exit **0**, wall **7458.021 s**, on the frozen F1 product above.
All 135 entries printed (116 Java, 19 Lean). The original six pins stand;
the final judge reports zero failures. Dumps and attribution pass, and
`M3-T18 review set: all ok`. The log is `build/c2t1w/f1/M3-T18.deep.accept.log` (14817 bytes,
SHA-256 `701169739c3d6969792d5f5830383b2026044706f1a38a6eb4f158303374db8b`). The first Lean control build accounts for the
long gap after the Java entries; its Tv/Tests process was actively using
CPU. No command or entry was stopped or reduced. The runner has moved
to the other 71 normal / 57 deep selected sets.

Inventory clarification: the exact grep’s 71 sets exclude M3-T18. Its
required separate normal/deep patch checks bring the batch to 72 normal
and 58 deep runs, plus seven module/replay/fixture/coverage/byte commands
(137 commands total). All 71 selected normal sets and M3-T18 normal pass.
The early progress display used 135 as its denominator; no command or
entry was omitted, and the recorded command inventory has all 137.

### F1 acceptance complete; lane-T gate next

All **137 commands pass** on the F1 repair, sequentially in the foreground:
72 normal and 58 deep sets (the exact grep’s 71/57 plus separate M3-T18),
and the seven base checks below. No set was stopped, retried, reduced or
repaired by this session. No architectural stop was reached. All 19,845
retained census blocks validate, with saved Funs bytes equal; all 2,280
fixture variants build, coverage is 802/802, and golden/ProofRegression
bytes against main are unchanged. No fixture, pin, bound, count, result
rule, promise word or reviewer file changed.

The unchanged M3-T18 judge accepts all 116 Java / 19 Lean entries under
its six pins: zero new stale patches, zero judge failures, dumps and
attribution pass. The three F1 entries change 6 / 2 / 98 parts; the read
plant’s 92 errors are all stopped in emit. Missing/lower-count tests still
refuse emission and name the block.

Commands for every set row: `bash tests/fixtures/review/<set>/run.sh .`
and, where offered, `bash tests/fixtures/review/<set>/run.sh --deep .`.
The exact impact grep is the task’s and is retained in impact-files.txt
and impact-grep.stderr; no input family was removed.

Base commands (all exit 0):

| Check | Wall seconds | Command |
|---|---:|---|
| modules | 131.894 | `./gradlew :frontend:own:test :frontend:emit:test :frontend:cli:installDist` |
| replay-compile | 0.537 | `javac -cp 'build/c2t1w/flowclasses:frontend/cli/build/install/achates/lib/*' -d build/c2t1w/f1/replay-classes build/c2t1w/ReplayRewrite.java build/c2t1w/Replay.java` |
| replay-saved | 19.524 | `java -Xss64m -Xmx4g -cp 'build/c2t1w/f1/replay-classes:build/c2t1w/flowclasses:frontend/cli/build/install/achates/lib/*' achates.emit.Replay saved` |
| replay-flow | 68.408 | `java -Xss64m -Xmx4g -cp 'build/c2t1w/f1/replay-classes:build/c2t1w/flowclasses:frontend/cli/build/install/achates/lib/*' achates.emit.Replay flow` |
| fixtures | 2.594 | `bin/achates fixtures build --out build/fixtures` |
| coverage | 1.212 | `bin/achates coverage --milestone M12` |
| bytes | 0.020 | `git diff --exit-code main -- tests/fixtures/expected lean/ProofRegression` |

Each log is under `build/c2t1w/f1/<name>.accept.log`; the following table
records every exit, wall time, byte size and full SHA-256. Raw evidence
stays out of git. The runner, command inventory and JSONL results are
retained under build/c2t1w/f1.

| Name | Exit | Wall seconds | Bytes | SHA-256 |
|---|---:|---:|---:|---|
| modules | 0 | 131.894 | 6641 | `6d8e8ac4e46fd6e4d3083a3e383aad6700e2f8b3e9601454915e69e182f37d56` |
| replay-compile | 0 | 0.537 | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| replay-saved | 0 | 19.524 | 1740 | `ceb2dd01cfcbd19cb27d18ee86ebc38c23092119b879c59ec8e19b8660f97c68` |
| replay-flow | 0 | 68.408 | 335 | `275c68325092f9877e92e982689307fbee4e8ab2a980f028d18c322e6ca60021` |
| fixtures | 0 | 2.594 | 195725 | `c4c79e3fe126d4371fd34714834efe0cc8c471a670995a0daa9012e6e2fbecb9` |
| coverage | 0 | 1.212 | 2693 | `4092d0efab751243cda77b715940ee273a33258c007f62a159579c0ca9a81950` |
| bytes | 0 | 0.020 | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| M3-T18.normal | 0 | 0.193 | 394 | `3c6126aab18279b0ecea2c8b4251344cc5c7ff291684160da9e431505de0c29b` |
| M3-T18.deep | 0 | 7458.021 | 14817 | `701169739c3d6969792d5f5830383b2026044706f1a38a6eb4f158303374db8b` |
| C1-N1.normal | 0 | 22.443 | 4198 | `b171c9dde61cee9524d87a94a25c84bfa80a592dfb512c7f309e6f687a32fc88` |
| C1-S2-f2.normal | 0 | 3.903 | 8729 | `ed859c5796be15ffc942bb47a2aa7b60dff7b5ff3a7dd85a98eeafab66ac2d4a` |
| C1-S4.normal | 0 | 5.384 | 1543 | `79605dfb9e1a58ab03e47897296b1d9cf245802da9d65ebf6fbd830c5feeb206` |
| C2-T1k.normal | 0 | 14.989 | 531 | `2469b49c7222e2d99af873175f4359e7e93824552338f1797b946be5a9c425e2` |
| C2-T2c.normal | 0 | 0.036 | 179 | `69ccf2d6191c7102e860ec92f7a2e717d57c2d7c284fc7d2d82789ae30158e66` |
| M1-S1.normal | 0 | 11.353 | 1254 | `4573f909bb716b85e34bc5e2d685173fb1a082fe764fd55641a03202e7355823` |
| M1-S2.normal | 0 | 3.399 | 384 | `cdeb70100cdb33127ce12c49f3a8444cfe08000457b1176d9cab5135acdd5491` |
| M1-T6.normal | 0 | 18.304 | 590 | `31a6931dea0eae17f79f19657f8896960bdf657ff805159ae9e05eb05f6efc38` |
| M12-S4.normal | 0 | 1.464 | 1241 | `cc4b65868b6943dc512d518329dd643ab10591f21ec35a1c035e0fdc1c6445ff` |
| M12-S7.normal | 0 | 15.624 | 2017 | `cb9504d197b7fa4148e00f68784eb4011ebd286c9d8eddc081c6e547d8de5667` |
| M12-T10b.normal | 0 | 4.342 | 923 | `d815e9eb90d56234aa0063c92c2c8353458528182e6a74df5ac11339340258cc` |
| M12-T3.normal | 0 | 5.242 | 288 | `fb15db5ddb038eee6de66ede552216df871202a002000b8f4651b9715fe450ef` |
| M12-T4.normal | 0 | 23.478 | 1608 | `fb1004276f59de7c7f243546e7126bb8fc20b4048c49bbcbfe7b34e4693c4b9a` |
| M12-T5a.normal | 0 | 17.904 | 2731 | `c0a8cd797df520ab4c252640eda764de473ec8001e9ffc95730c68d87f2c3d00` |
| M12-T5b.normal | 0 | 13.748 | 2651 | `1fcb812ddd8b36a5de5e498a9585503914c83c2e7c37c310fc377021add46e4f` |
| M12-T5c.normal | 0 | 16.468 | 3743 | `76dbc90f83cfed5e29a99a6109b453547d4ab7fec95ccd0a22240cee673b6421` |
| M12-T5d.normal | 0 | 18.117 | 3789 | `a4b8ef5d81ac39eac87e12cd715eb417d27de6d14eceb2e7ce0955c8995efd77` |
| M12-T6a.normal | 0 | 27.481 | 909 | `cfc07727502f91fe30aad83f4e7e68d6ce14f01e249586a0f8c3d0837186ff44` |
| M12-T7b.normal | 0 | 5.522 | 263 | `055b31c32279cabe30915d490029509402dcf4d400f9f03a39e5d035cd724c47` |
| M12-T7c.normal | 0 | 29.616 | 776 | `605cc549ab5f997662b060c36cbb29a462c646daeb96ec8bea11fd59070c7429` |
| M12-T7d.normal | 0 | 15.060 | 624 | `0ec7070531e59db9f48dd3ac77ffc164459945a5affabbae667f8d9fac894db8` |
| M12-T7h.normal | 0 | 7.646 | 949 | `b9786504290daffa79f479b05e4ad45aa4227a6c3e7b897a54d9a29c2a3aa59b` |
| M12-T7i.normal | 0 | 19.286 | 1442 | `195627b49c1c311c69feb9e610d1df75ee4c008e9f16ddfb474dae5a99aa66a3` |
| M12-T7j.normal | 0 | 13.184 | 376 | `0da9bfd74c3b2c94a7e2e5af840ccd7b7879de3762d2eb4e211782e62ac94c2f` |
| M2-S1.normal | 0 | 4.712 | 839 | `356fe598ec9c29e4a2eaa9f57fabe506b5bf256ba0cff9eb9070d2565d8fc027` |
| M2-T3a.normal | 0 | 6.562 | 529 | `1f920bc4e341424ada293fee66d35e258dce87b5b205ec18fcc2d0519b4d4ece` |
| M2-T3b.normal | 0 | 13.616 | 960 | `09f1fdb6dc724df8485b24aa750e0e5ec92621f8e91e9af1c00dad22e4b70fc6` |
| M2-T6a.normal | 0 | 12.279 | 8642 | `d8a8186ee8adfe4210e99db5c03911c2123cd60c374db8fe29fb2964a447a8a9` |
| M3-D2spike.normal | 0 | 17.493 | 5800 | `b243e2d4907794f45a9fc1e7124fa2c62b2c09e2fa2efb659a533c2b66d50d2a` |
| M3-S1.normal | 0 | 6.811 | 2696 | `fbae1e0d0f4250e6a67edac12d485409aa573ecc981e960e04080102414f8f80` |
| M3-T11.normal | 0 | 12.517 | 1243 | `71aedf37b995866a583e870a96c5c195560b71aeedf70e4a47236da719155300` |
| M3-T13a.normal | 0 | 30.125 | 9547 | `54658f31a598ef35e76db58f2b5509068e0c1f4bf1cc7554df85cd1b07b8d9f6` |
| M3-T1c.normal | 0 | 6.804 | 7272 | `b966c53033148fec8c3e5af48d435e356030771e3853ef05af4a69953b5cc290` |
| M3-T3b.normal | 0 | 24.093 | 9043 | `ec12cbaf445cf18dc0f6ce3c5adb771e4ef9d3ff34ecd19756ec1e139fb06ba0` |
| M3-T3c.normal | 0 | 10.958 | 8174 | `a56c38afc8d06da11a4f1acc06ed90cc7413910608e4c07a49426961ba97afe6` |
| M3-T4a.normal | 0 | 29.020 | 22009 | `6511c1780516e0c80a011849ef1c90737a27be63e8dbfce1d9e0e537a4eebea9` |
| M3-T6.normal | 0 | 16.318 | 2406 | `e5622188413a0f1a14cc7ec70f9f1f948bc1fc87b3b1969d94f1b90966410c76` |
| M4-F4.normal | 0 | 5.557 | 1325 | `1acac82362c6b938fe5df450f7d90d98d0fa77492b81659e6b6286ebd455ec6b` |
| M4-T16c.normal | 0 | 6.452 | 3257 | `e545322e076f8947846815ac863c188b824f15d0c413b6d1029d7bfdb33bda7b` |
| M4-T1d.normal | 0 | 7.965 | 3031 | `71746064ee27b6c1ad32c1f1f158205de5eb7acd0d87710bdfc9d229215e160f` |
| M4-T2a.normal | 0 | 9.130 | 30988 | `ec21d74aad802f7c698188c1495b348f6eec1e114bbc40232001af7186d84908` |
| M4-T2b.normal | 0 | 28.912 | 2046 | `8e328fcd22a9a03d67ad444888ce0fe7e164cf5a4c69de2026e56775361b6e91` |
| M4-T3a.normal | 0 | 10.711 | 7259 | `67a0162848b32ded425b38a9d835f44fe21ceae1fd1add1cc7d67349c6141e4d` |
| M4-T3b.normal | 0 | 3.330 | 2567 | `ac4457e2ced4b33d4bf6580853f266fc8451d08a207a8d2e07ad4767cd19a23e` |
| M4-T4a.normal | 0 | 14.932 | 4526 | `9910000bbbdfe880072476703d703e4137b4515469476b2ec1c83f0325f9b09c` |
| M5-F3a.normal | 0 | 9.106 | 6595 | `7f40783e118eef4af778c92d8dea8990c3f049586ad614d894398e38c57a78a5` |
| M5-F4.normal | 0 | 4.698 | 2324 | `af443e45385af748b3dcc31fd8d9742475162fdb72652729006e5e15dfd41085` |
| M5-T1b.normal | 0 | 2.441 | 1093 | `31b230c1ebef75de2be641ec5e49cbe98ae4162d1f2bab91579029cb2fa5a81d` |
| M5-T1c.normal | 0 | 10.222 | 1600 | `9fd7a3853fc649a1738e2942642d0804b65b27232227fbece1581165c81f5f10` |
| M5-T2a.normal | 0 | 15.911 | 9688 | `4b11ef48f8f449ea52b51979b81ee989cc56a96695774c04dd5e6721e91845d9` |
| M5-T2c.normal | 0 | 18.998 | 11416 | `2d967a98c65c0a225cf898130b3bedd74f5e54d3aeb46a6241123d1d61bc59e4` |
| M6-F1.normal | 0 | 7.203 | 1476 | `b328810fe1d4719363a82e386739bb90db280a9b59e3df344ecdd763015a01dd` |
| M6-F1b.normal | 0 | 10.474 | 982 | `358fd02b0de67868c253bbe36bfd7bf84848d1fe7dff5ca95d6d91dee2ba34a1` |
| M6-F2.normal | 0 | 10.834 | 1652 | `a9c6e3250a6627a34dce1b3ce699f6aafff7436fca5b15b9bc76e122d1e957b9` |
| M6-F4.normal | 0 | 11.990 | 1014 | `c21776952d73b94dba945845ad1d05ad235601e72c6bdc1751c7e31d911d4c58` |
| M6-F5.normal | 0 | 14.028 | 1786 | `00e93fc2b4180ef3fef609e82d90631b4c6d9a6b6816390801d906bd7233db6c` |
| M6-F6.normal | 0 | 13.642 | 8006 | `7c4ecdb5fd1f8e2309d9291dee472e603a5433ee81db746757fce4b96a36e59d` |
| M6-F6b.normal | 0 | 18.291 | 766 | `22b6ef64dbe0b02ef2f1f9c833b1c249d97be721e87593adbe651193ba359a37` |
| M6-F7.normal | 0 | 8.968 | 985 | `b25a20b629b020aa6b0233f26f16d90b77bc546942d0a3329679a386f03b96c3` |
| M6-T1a.normal | 0 | 13.047 | 15392 | `d3862c6e3367c43fbedeeba57819846ea2d83db5f7b1053c8b37e647ac17d7c6` |
| M6-T1b.normal | 0 | 10.912 | 26144 | `7dade7de81add39365619e0d77bb32df33324414e631f870850a3ec6292d19bd` |
| M6-T1c.normal | 0 | 15.045 | 7819 | `bbe91a6eb9a20ab0f1458eda86a7f74bf3cd6d92ff808cf42c84e64e35e301b6` |
| M6-T1e.normal | 0 | 6.602 | 7411 | `1f59de4f1d8e231fb904c42e6497fd1ea56b544c4510193d74eba5b1b624da6c` |
| M6-T2c.normal | 0 | 12.474 | 8609 | `4ab5043c4fd977b930ddfc962dc958c954f2b10078faa697ff19b0cfaadbd480` |
| M6-T2f.normal | 0 | 15.167 | 7462 | `c340234ea71e1e4132be026d8ab4370db551a2fbda33dc272742a230ffe76d74` |
| M6-T2h.normal | 0 | 1.793 | 9033 | `e7d33352774e6ef915d50ad2ddce1e19bd6da0f0813c06c464c3488e82befaf2` |
| M6-T3a.normal | 0 | 8.383 | 1088 | `5600c798d52d63043a98185c9ca0f2ef937ee42ffa37faa5fcf95bf60e0f0546` |
| M6-T3b.normal | 0 | 5.583 | 706 | `4973aee47acf706ad0b7f83fc1651ff4560bcd9f3f16e1bcad1dfe11fb54c1f3` |
| M6-T6-act.normal | 0 | 14.443 | 4564 | `0f93ceb899d0f4b79ccf1db3f2fb3573b3c8bbbd46d60ba02f82f34c3787ed4e` |
| M8-T5e.normal | 0 | 5.490 | 18 | `024525d5c5453988e0d9f477f167d8638b9e2bcf4bcd4dfcb3e3db41ad98272d` |
| M8-T5u.normal | 0 | 4.971 | 18 | `0b467f0c5eb7423c6d81b7177db3c32001738af2ec7c53d87b219a47b9f229f0` |
| C1-S4.deep | 0 | 16.333 | 2415 | `40829da8c8ece32ae7b68480fde1c47cbadd7a6476df445b65bacab0b96149ae` |
| C2-T1k.deep | 0 | 109.580 | 4816 | `73a679842b9147cfce51035c5d7021bf0d405f76a71eb6a2d1efdb418192b4bd` |
| C2-T2c.deep | 0 | 2607.212 | 2712 | `6acb1d5b65af4341aadac0445dc7d3e5ae3e5f950ca5d78038685b49fdff05f9` |
| M1-S1.deep | 0 | 20.711 | 1205 | `ece51a53c1a82b3d39e134c14adc294f3c23d49e37a1b95fddfbdf8f4dab9859` |
| M12-S4.deep | 0 | 188.443 | 1624 | `a2d9c871609dfa42922a24aaae04b43a3f236d8a8a4e1d7ede947ffe20995bba` |
| M12-S7.deep | 0 | 412.068 | 5192 | `f4aef58b6fa6e79b9f8da2410250d8974c79e5b5c200a2344520a6c51971fb87` |
| M12-T5a.deep | 0 | 184.006 | 5931 | `b98e0179615660815ba1637504a536b11078653a94bd79d392a2223a404a5fa5` |
| M12-T5b.deep | 0 | 608.403 | 14627 | `201c208e76586dca8ebd4721ddfe69eda6679cbde909754f6f27f56f0e57b20e` |
| M12-T5c.deep | 0 | 299.592 | 12550 | `339569b492ecba2225ad0e9741d54bd118b9b0c4e96f2fe7d863bc2cc341cd05` |
| M12-T5d.deep | 0 | 1178.575 | 19954 | `7d1c2effd60b5fcd944250f34aafb223db3dd362995312d1b72322b6341727df` |
| M12-T7b.deep | 0 | 231.996 | 2566 | `f809135256b3e68276d46106f12c99ce6c0bcdba76d80837c25eee093a35fdc6` |
| M12-T7c.deep | 0 | 2006.957 | 3836 | `44f0acb330774fef5119f212eb8ce2502729fcfafcde039b6612ff7bb94bbbce` |
| M12-T7d.deep | 0 | 193.612 | 1563 | `d998aa98130d29ac339a2b09cc831017f5ee2329ae5a96fb6cefc1e5c273b6ac` |
| M12-T7h.deep | 0 | 71.861 | 2989 | `0a624722d0b09584d7edcd49aa7ab8d6756d1a35b5bf4daf07d1b69b55d1c768` |
| M12-T7i.deep | 0 | 33.776 | 3240 | `8f7a8af9a7c7fc2ca4b9eaaa815ab1148f1bb54f7fb3bbf70a362f3c64b4be52` |
| M12-T7j.deep | 0 | 41.280 | 962 | `7b17bcfa92cf7b3e264e9c37bba39cb5731e653ab4eb2387c198732ee1807511` |
| M2-S1.deep | 0 | 7.127 | 841 | `3b3d904340dc4fb86496402f972fb6486f95c2b8bc7cabff926b8897f3350395` |
| M2-T3b.deep | 0 | 208.653 | 1696 | `2eb874eb4f4421f394d3a6a5aedf0940a265c7d25d68fb35447631b6dc264561` |
| M2-T6a.deep | 0 | 93.256 | 8525 | `3a2244b7f097e2e375819f2c12e0e6e1cda11f720348e4a90e5e45fe16e1a6c3` |
| M3-D2spike.deep | 0 | 284.456 | 8722 | `8858ce1c6d74b663ae6b342ba2ddb6bc82a1b9164ba3cd767ac06f2c99adbbda` |
| M3-S1.deep | 0 | 8.747 | 2696 | `fbae1e0d0f4250e6a67edac12d485409aa573ecc981e960e04080102414f8f80` |
| M3-T11.deep | 0 | 267.965 | 2321 | `7fa3f4491add3d3742276f1ab7837bd9cec2901f1ab7f248c1543f03c86b95c7` |
| M3-T13a.deep | 0 | 258.844 | 11694 | `c1178291615c23b3fb02b07777424e7b5c1b074131b440d9405a9ea2e87a2a3c` |
| M3-T1c.deep | 0 | 37.076 | 7422 | `b16fd66859ba3495a61ae9b248eb2e6b6777e9475bedb1804071c02c234596fb` |
| M3-T3b.deep | 0 | 270.904 | 20084 | `3fe8604bdfe09caeeda4e591994c7607d23d99d5baa37faea7531a93ddd67781` |
| M3-T3c.deep | 0 | 1805.048 | 8094 | `2534565c4081b495c19e1d560106ababdba2b1cec20efa4afc2cbd3461332c6d` |
| M3-T4a.deep | 0 | 148.969 | 22678 | `e6e78f8faf4daaf2f300b2293f136f353b809fcbbc28c93efe8947fd523aae3a` |
| M3-T6.deep | 0 | 56.703 | 3265 | `3f3a2d964ff52054fa796cc67133f249d4032cc1376ba0a884900e1755fffad0` |
| M4-F4.deep | 0 | 827.748 | 6106 | `983a2202f3ee056521a6074a73b193e16453c0ca615b051088c4da792076977d` |
| M4-T16c.deep | 0 | 34.859 | 4127 | `3d9f8d4cae339036056649b9c27c0c69fd824a4ca87b481b299a985f01e78031` |
| M4-T1d.deep | 0 | 28.164 | 5752 | `7a06e4aee363defd970e2f23c8f27cdb0759fc141c01b761e6853716587c4924` |
| M4-T2a.deep | 0 | 18.581 | 31997 | `dd5cfb48b1aec704569faa715f42fce53b70535385a29eea311ba30f87189580` |
| M4-T2b.deep | 0 | 199.867 | 4381 | `3a379ef9f6020438fab420b03668758222c5089d744ecdd0f954ca5ba63e3f38` |
| M4-T3a.deep | 0 | 20.658 | 7809 | `a2e0f8826ee51491e6b55027aa01ceffa4351bcea0dd4029a8296141fdc28022` |
| M4-T3b.deep | 0 | 32.661 | 3234 | `e0d35aa399fe3fdf9b1cdd0dc0460a581dc6496deae36ad1c7fcbcb2f2d14a39` |
| M4-T4a.deep | 0 | 43.653 | 5706 | `c93e6d887a241ee89d3913db51a588895610d1ceaf5ce59a50f7862157d25628` |
| M5-F3a.deep | 0 | 1180.458 | 22206 | `2a56a471ad8670f61d0580f51ddc1183302063642327876dd918b24a245c38fb` |
| M5-F4.deep | 0 | 81.992 | 3104 | `e86587e982c5420b181461042541f6bcd1ec0b29fba74ba3fd8da2933317ffd0` |
| M5-T1b.deep | 0 | 10.859 | 6377 | `187c5cfdabe094e9d46eba9db0db60ab79f5bd1b52303eec11811051fc4ab199` |
| M5-T1c.deep | 0 | 123.761 | 4885 | `535011b9e92b09736ca7c50fc34afd5f420e2d94e0870a143a3556ad97342b1e` |
| M5-T2a.deep | 0 | 22.340 | 12194 | `85e3127be8b22efb68adcbec7a0799601165bf86b083f70de317910367d1cabe` |
| M5-T2c.deep | 0 | 28.717 | 12004 | `7dfa71cfbd2f691dc78508d34474903bb6d25413a3b8fec66caea91c779079b7` |
| M6-F1.deep | 0 | 16.606 | 2340 | `6d1cd5f02e88ff3f5eacb0fc62ae9cb51d55e665820edfda15998ffc4d8df98f` |
| M6-F2.deep | 0 | 14.946 | 2519 | `1d520b637c31553e5123c6799e85312b83dc6b7b7fbc63cf7eab9ef845f3cade` |
| M6-F4.deep | 0 | 24.470 | 1885 | `67849353ecb744d4630b1fd4688c5264ab4785053effb5c86a1f5ac645565f2c` |
| M6-F5.deep | 0 | 39.272 | 3049 | `ccef48ea3e0f6b5f6f27950e9ddc835f022e002f1b354f5424b03b978a7992d9` |
| M6-F6.deep | 0 | 24.100 | 8101 | `2a2561f87a766b00f57fe51760009f34d32fd97c0c2793564ec5ec4d31b83fc5` |
| M6-F6b.deep | 0 | 288.709 | 2689 | `138b61b6db7d0d559662f9efb425704e38c74c9c6772d75981867bc196c0944a` |
| M6-F7.deep | 0 | 20.365 | 1879 | `94fa2b975128bb38b572b70b7554861f0a0c31c7ee5b6defaebc85bf6626fb02` |
| M6-T1a.deep | 0 | 12.853 | 15392 | `d3862c6e3367c43fbedeeba57819846ea2d83db5f7b1053c8b37e647ac17d7c6` |
| M6-T1b.deep | 0 | 10.942 | 26144 | `7dade7de81add39365619e0d77bb32df33324414e631f870850a3ec6292d19bd` |
| M6-T1c.deep | 0 | 180.808 | 11829 | `f50b6dfd3475c2d100e638a1b5ae354aae099b178d4a76638486e3201d1877e5` |
| M6-T1e.deep | 0 | 40.938 | 9570 | `9ac46b872918afd2479d68de95850b025eb485cdbf353401152ecd332f26672f` |
| M6-T2c.deep | 0 | 229.017 | 10718 | `0bdba53de62351194dc20af032d43dea479262148a988869f03491e2c4228bd7` |
| M6-T2f.deep | 0 | 89.848 | 8461 | `46e3bf3237054bbb97b63f0e0a5e08280949dc19ef6156bae184d4e6be3c3689` |
| M6-T3a.deep | 0 | 8.329 | 1088 | `5600c798d52d63043a98185c9ca0f2ef937ee42ffa37faa5fcf95bf60e0f0546` |
| M6-T6-act.deep | 0 | 57.200 | 4942 | `5150d77a26ba63aa5567707acbe4939afe921b6ab3e212731d431cdda4cd0b2e` |

The gate is not run on lane L. Next: the single lane-T gate and reviewer
handoff; the builder-only fixture-format row remains with its owner.
The existing M3-T18 fixture reproduces F1; the other guard classes use
forged Checked data in module tests, so no verdict fixture is missing.

### F1 commit checks and cold Gradle recovery

The first `make t0` exits 2 at the tier’s unchanged 180 s limit in Gradle,
with no test failure reported: wall 180.3 s, C 319.1 CPU s, factor 1.07,
judged 295.8 of 240 CPU s, host load 1.83. This is the cold Gradle case
the task explicitly routes to an uninterrupted warmup, not an outside
failure or an architectural stop. No MutationNativeTraceTest stop was
reported. The entire failed occurrence is retained in t0.log.

The exact command from scripts/gate.sh line 831, unchanged, then exits 0
in the foreground (empty -q output; log opened at 09:21:32.367 UTC and
completion observed by 09:25:09 UTC, an observed upper bound of 217 s):

```sh
bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built' test
```

Then `make t0` **passes**, exit 0: **wall 44.6 s, C 92.0 CPU s, factor
1.06, judged 86.6 of 240 CPU s**. Every step is ok; affected goldens match.
Smoke: 8,621 methods / 431,369 rows, zero mismatches, timeouts or crashes
(all 8,621 memoized). No budget, limit, probe, input count, test result
comparison or source was changed during recovery.

The passing table (seconds, with the tier’s remaining limit as printed):

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    179.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.8    179.3      1.1
content hash of the checkout                 ok                  1.0        -        -
gradle test (excluding deep, gate)           ok                  0.4    176.8      0.4
install the achates command                  ok                  1.6    175.7      1.7
achates fixtures lint                        ok                  0.3    174.1      0.6
achates fixtures build (--affected)          ok                  1.3    173.7      3.0
achates fixtures list                        ok                  0.5    172.4      0.8
golden IR and Lean of the fixtures (--affected) ok                  8.3    171.8     25.4
lake build AchatesExec                       ok (memoized)       0.0        -        -
achates diff --affected --profile smoke      ok                 25.5    163.5     50.9
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      7.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.9  factor 1.06
total ok wall=44.6 budget=60 limit=180.0 C=92.0 f=1.06 judged=86.6 Q=4/1 S=240.0
```

Evidence under build/c2t1w/f1 (raw files out of git):

| File | Bytes | SHA-256 |
|---|---:|---|
| t0.log | 27759 | `f6cf7147f9287eab2994a71bc78e2eaf0797bcf5ab202e9fbb52c07e8a883311` |
| t0-gradle-warm.log | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| t0-final.log | 200431 | `806ad8388e65178c4a72821fbd3bd178143f8bce5f23eddb7b3f9a1be0078dac` |
| accept.py | 2994 | `f6489d25b2a57e8ef748f9c569ab7b4e2479cd405286e9440b6024bd1823ee11` |
| commands.json | 16589 | `e0cf7a1f4d4edb1cfa905ebbaaef341a10642f75c626ced765cb0cf6f7dcbacc` |
| results.jsonl | 56986 | `6ccf4865194bc3ee117eb7ea27aafbf6127c0ef68e8a329b86e66b36caaf37b8` |
| impact-files.txt | 6460 | `173ace06f42d9cc432328fa1427ac32cf004a739f1a8d996d115dc69c472a460` |
| impact-grep.stderr | 2557 | `ef578c26a1a4cde8d3198f4090b3b892e443a630360c14e94ef9a1a6a6b66fd5` |
| source-hashes.json | 1981 | `59b895398092cb57068920786615cb46ac8aa4972f82dc397a18881c368a34dc` |

All nine frontend source/test/resource hashes match the frozen files
used by acceptance. Reviewer file and the bound/count-verification
sources FixpointCheck.java and BlockCounts.java are unchanged by F1.
Golden/ProofRegression diff is empty. Commit uses the ordinary hook;
no gate is run on L and no review request is written into the reviewer’s
file. The builder-owned fixture-format row remains for that role, then
the single lane-T gate and reviewer handoff.

## Lane-T gate stop: M3-T12 property literal inventory

The 2026-11-21 session started clean at `07e369ee9` on lane T (cores 0,
2, 4, 6, 16 GB). All 137 F1 acceptance commands were accounted for in
`build/c2t1w/f1/results.jsonl`, including the full M3-T18 patch run
recorded above. Pre-merge `make t0` passed in 16.1 s, with 18.6 judged
CPU s of 240. Its log is `build/t0-c2-t1w-pre-merge.log`, 2,553 bytes,
SHA-256 `54d37ae087c0eb328e697be83723dbc0aa29cce1f2388e4e21e360ce94bc13ce`.

`git merge main` completed without conflicts in `8ba3becf7`. It brought
only `agents/models.toml`, `docs/achates-design.md` and the container
recipe `ops/image/Dockerfile`. Acceptance ran against the same product,
fixtures and tools. The repeated `git diff --stat main...C2-T1w -- tests/fixtures/expected lean/ProofRegression`
and `git diff --exit-code main -- tests/fixtures/expected lean/ProofRegression`
both returned 0 with empty output. The task's exact impact grep again
listed 149 files in 71 sets and exited 2 on the literal glob's directory
arguments. Its matches and directory diagnostics are byte-identical to
the acceptance records. M3-T12 is outside that grep's selection.

The gate ran once on `8ba3becf7`, without a terminal, as
`setsid -w make gate </dev/null >build/gate-1.log 2>&1`. It exited 2.
The log is 3,498,580 bytes, SHA-256
`52916501629e28f846a5253c2f470545750d1a9517f605b665a29fb0329205fa`.
Sampled one-minute host load rose from 0.92 just before the run to 9.85
during the run, and was 7.77 after completion.

**Deciding command and owner.** The gate ran
`bash tests/fixtures/review/M3-T12/run.sh .`, exit 1. Its only failure is
owned by the M3-T12 reviewer. The set compares every test string matching
its `achates.*` regex with the pinned Gradle property names. In
`frontend/emit/src/test/java/achates/emit/ShapeDeferralTest.java:88`,
`"achates.emit."` constructs the expected fully qualified stack frame
class for an exact exception-origin assertion. The key probes in the
checkout, the relocated copy and the declared-root edits all pass.

Deciding lines from the gate log (the added line contains a tab):

```text
FAIL the "achates.*" literals of the tests are not the pinned ones (expected/test-literals.txt):
+emit	"achates.emit."
M3-T12 review: 1 FAILURE(S)
```

The gate reports 38 passing rows and three cancellations (`proofs`,
`M3-T3b` and `M6-S1-f4`). Gradle reports 42 executed test tasks and two
no-source tasks. No set reached its cap or the wall-clock limit. The set
failure prevents this run from counting under the budget rule. The
review request waits for the review-set disposition and a counting gate.

**Gate table and readings:**

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.4      1.1
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1797.0      0.2
achates fixtures lint                        ok                  0.3   1796.4      0.5
achates fixtures build                       ok                  1.1   1796.0      2.2
achates fixtures list                        ok                  0.5   1794.8      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.6   1794.3      0.6
semantics sentence citations                 ok                  0.1   1793.6      0.1
deep verdict judge self-test                 ok                  0.8   1793.4      1.1
make check-promise                           ok                  0.0   1792.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.1
mutation runner self-test                    ok                 49.7   1793.4     56.1
review fixtures: M3-T12                      FAILED (1)         64.7   1165.9     14.3
gradle build                                 ok                630.0   1796.4      3.3
proofs                                       cancelled             -        -        -
review fixtures: C2-T1s                      ok                 39.7   1240.4     38.6     1.01     38.0       50/14ms
review fixtures: M12-T7c                     ok                 69.9   1423.0     34.6     1.10     31.3      246/97ms
review fixtures: M12-T7l                     ok                 37.7   1175.0     37.9     1.09     34.6       49/16ms
review fixtures: M12-T7m                     ok                 53.3   1344.2     24.1     1.03     23.3       33/10ms
review fixtures: M12-T9                      ok                129.9   1584.3     50.1     1.09     45.8      285/86ms
review fixtures: M1-S1                       ok                 16.2   1225.3     14.7     1.09     13.5        20/5ms
review fixtures: M1-T1d                      ok                 13.9   1290.8     15.4     none     15.4        21/5ms
review fixtures: M1-T6                       ok                 26.0   1164.6     25.3     1.17     21.6        24/8ms
review fixtures: M2-T1a                      ok                  0.1   1166.2      0.1
review fixtures: M2-T1d                      ok                  0.3   1347.8      0.1
review fixtures: M2-T1e                      ok                  0.2   1423.5      0.1
review fixtures: M2-T3b                      ok                 30.6   1454.2     24.9     1.07     23.0       72/22ms
review fixtures: M3-T13a                     ok                 37.3   1262.9     29.6     1.01     29.1       36/17ms
review fixtures: M3-T3b                      cancelled             -        -        -
review fixtures: M3-T4a                      ok                 36.1   1276.7     34.2     1.07     31.9       37/16ms
review fixtures: M6-S1-f4                    cancelled             -        -        -
review fixtures: M6-T2d-f1                   ok                 35.6   1200.4     41.7     1.05     39.7       64/19ms
review fixtures: M6-T6                       ok                 33.9   1209.0     33.6     1.05     31.9       52/12ms
review fixtures: M8-T7-r5                    ok                 42.8   1306.0     40.4     1.04     38.5       51/16ms
review fixtures: M8-T7-r9                    ok                 41.2   1347.4     39.4     1.03     38.1        29/9ms
build of generated code                      ok                127.0   1584.4     99.2
conformance --profile quick                  ok                  4.5   1352.8      3.6
diff --profile quick, fixtures + generated   ok                 69.4   1457.2    104.3
evidence --all                               ok                 43.0   1387.5     84.2
coverage rule (achates coverage)             ok                  1.0   1794.3      0.9
licenses of the public fixtures (achates licenses check) ok                  3.1   1794.3      2.3
gradle daemons                               accounting            -        -   1087.4
the gate's own shell                         accounting            -        -    717.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    215.6  took   1.4  cpu   0.9  factor 1.10
  at    237.1  took   2.0  cpu   0.9  factor 1.16
  at    259.2  took   4.2  cpu   1.1  factor 1.29
  at    283.4  took   3.3  cpu   1.0  factor 1.19
  at    306.8  took   1.9  cpu   1.0  factor 1.22
  at    328.7  took   1.6  cpu   0.9  factor 1.09
  at    350.3  took   1.5  cpu   0.9  factor 1.09
  at    371.9  took   1.8  cpu   0.9  factor 1.07
  at    393.8  took   1.9  cpu   0.9  factor 1.11
  at    415.7  took   2.1  cpu   0.9  factor 1.10
  at    437.8  took   1.8  cpu   0.9  factor 1.10
  at    459.7  took   1.4  cpu   0.9  factor 1.07
  at    481.1  took   1.0  cpu   0.8  factor 1.03
  at    502.1  took   1.0  cpu   0.8  factor 1.04
  at    523.2  took   1.0  cpu   0.9  factor 1.07
  at    544.3  took   1.1  cpu   0.9  factor 1.08
  at    565.4  took   0.9  cpu   0.8  factor 1.01
  at    586.3  took   1.2  cpu   0.9  factor 1.09
  at    607.5  took   1.1  cpu   0.8  factor 1.05
  at    628.7  took   1.2  cpu   0.9  factor 1.09
  at    650.0  took   1.4  cpu   0.9  factor 1.17
  at    671.5  took   2.0  cpu   0.8  factor 1.00
  at    693.5  took   1.8  cpu   0.9  factor 1.08
  at    708.4  took   0.6  cpu   0.8  factor 1.03
total FAILED wall=708.4 budget=600 limit=1800.0 C=2665.8 f=1.00 judged=2665.8 Q=4/1 S=2400.0 (wall over the budget)
```

The first post-gate `make t0` reached the 180 s tier limit after its cold
Gradle step finished in 173.9 s. Every reported step is `ok`. Its total
was wall 180.4 s with 289.0 judged CPU s of 240 at factor 1.00 and
one-minute host load 1.33. Log `build/t0-c2-t1w-gate-stop.log`, 2,437
bytes, SHA-256 `46ff77527f2f261cd260b2a2d5ce71516a46171e900ac214c6a7bd2ff8b5629c`.
The retry uses the finished Gradle outputs.
The retry passed with exit 0, wall 15.4 s and 17.5 judged CPU s of 240,
factor 1.00. Every row is `ok`. Log `build/t0-c2-t1w-gate-stop-retry.log`,
2,578 bytes, SHA-256 `f2fe8f35940024d67507fafe6a04af6306169f7b88f97efe583af9fbf9c759fb`.


## Lane-T gate after the M3-T12 repair

2026-11-21, builder-trusted, branch `C2-T1w` at `3e11ec2e7`, cores
0, 2, 4, 6, container 16 GB. The tree was clean and `main` was already
an ancestor. The current frontend sources match the frozen acceptance
hashes. All 137 recorded commands have exit 0 and matching log sizes
and hashes, including the whole M3-T18 deep patch check. The two golden
diffs against main are empty. The exact impact grep returns the same 149
files in 71 sets and the same exit-2 directory diagnostics. The reviewer
ran the intervening M3-T12 repair in normal and deep modes.

`setsid -w make gate </dev/null >build/gate-2.log 2>&1` exits 2 solely
from the budget verdict. The gate records 171 executed and 53 memoized
passing rows, no set over cap, and no step ended by the wall-clock limit.
The tier took 1,411.0 s with 4,875.6 judged CPU s against 2,400 at factor
1.00 and a limit of 1,800 s. It counts under CLAUDE.md. M3-T12 reports
all checks pass (9 tasks, 17 roots, 20 Gradle runs). The raw log is
4,927,667 bytes, SHA-256
`e2603e5e77d016417c463f30a1f2113bc797a052d12ea48238f29a86d9f3a912`.
The full table is in [the review request](../reviews/C2-T1w.md#lane-t-gate).


## Resumed by decision C2-T1za

The branch started clean on lane L (cores 8–11, 16 GB) and merged main
including `6cb6e2370` (Merge C2-T1za). F3 and its before-repair table
are in `docs/reviews/C2-T1w.md`, Round 1. The form is the sum of the
five normalized measures, with J_MAX and N_MAX 16,384, Q_MAX 8,388,608,
P_MAX 1,048,576 and A_MAX 131,072. The architect measured the four
ends under whole-text N and A's end, the family at the five-measure
face and the retained census in `docs/notes/c2-t1za.md` sections 4–7.
The census maximum by text is 0.601. This session replays acceptance
inputs and uses the architect's measurements.

The pinned Lean v4.34.1 source
`Lean/Elab/PreDefinition/PartialFixpoint/Main.lean` computes
`getFixedParamPerms`, instantiates the fixed arguments, packs the
remaining function types with `PProdN.pack`, and applies recursive
calls with `pickVarying`. The checker counts all emitted parameters,
because passing a variable unchanged at a single call does not establish
that Lean will remove it from the block's fixed-point type.

The checker counts actual lowered binders, including an injected
Unit binder and, in the dormant fuel mode, the fuel binder that
replaces Unit. For methods, result components are the value (including
a constructed object) and returned written roots. For loops and
outlines, they are the live/write-back components, any returned value
and an exit tag when present. Empty component lists yield Unit and
count as one. A lifted join returns the enclosing function's result
and inherits its width. A is the sum of a_f × max(a_f, w_f).
The checker counts the tokenized binder names/types and result type in
its rendered header and adds let-pattern tokens (including underscores
and tuple components) to the previous body count. This uses the
architect's token convention, as in `docs/notes/c2-t1za.md` (“The text
counter”). Steps, non-pure steps and body references keep their
definitions. P uses the complete N_f. All weighted arithmetic is exact.

The emitter independently scans its emitted header for outer binders
and the outer result product, skipping punctuation inside quoted
identifiers. It counts the emitted signature and pattern tokens and
checks each function's s, b, N_f, a, w and references, then the block's
n, R, N, Q, P and A. A higher actual count or a block above the bound
raises an internal error naming the first function before returning
Funs. The pruning argument in “Design before the first code commit”
still holds: the surviving functions have the same parameters, result
components and number of signature and pattern tokens, and removing
methods does not add body steps, binds or references.


### Review findings and regression tests

| Finding | Sites and disposition | Checks |
|---|---|---|
| F2, class collision | ShapeObjects' class-spelling preflight defers the document's counts. The emitter's ObjectTypes reports the collision. | ShapeVerdictTest and review TwoCls |
| F2, field collision | The same preflight checks the fields of each emitted class. | ShapeVerdictTest and review Fld and FldK |
| F2, spelling refusal | ShapeNames.component uses ShapeException for empty names, unwritable characters and the guillemet guard. The same catch covers class, field and local callers. V-NAME-1 excludes the malformed local used by the test. Writability already excludes guillemets. The leading-underscore function-name rule belongs to FunctionNames in the checker and is reached before layout. ShapeObjects.typeName wraps a checked exception for a class type, but a supported class type has a value or owned class record and its spelling has already passed the preflight. A duplicate layout node still gives its own error. | ShapeVerdictTest with unwritable class, field and local names, and a duplicate node |
| F3, text and arity | ShapeCounts includes signature and binder tokens. ShapeLayout supplies the lowered arity and width. FixpointCheck uses all five measures. BlockCounts reads the text separately and refuses larger counts. | Five arithmetic ends and next integers, body boundaries, varying locals, a wider region result, and emitter plants for N_f, parameter count and result width |
| F4, marker with a body reason | The refusal pass revisits lifted markers outside S and adds the closure reasons against final S*. A marker with an otherwise callable body and a non-marker still use their existing paths. Lifter refusals and non-markers with their own reasons retain their previous rules. | FixpointBlockTest checks an alias-return marker against both a surviving and a refused callee. The review's Blk checks the ambiguous-path marker. |


### Module verification and checkpoint

`./gradlew :frontend:own:test :frontend:emit:test :frontend:cli:installDist`
passed in 49.548 s on lane L. Own ran 499 tests, emit ran 170 module
tests and 17 gate tests. All completed without failures or skips.
The first test run exposed an invalid marker flag and an incorrect
expected divisor boundary in the new test code. A check emitted as a
direct call has no binding pattern. The succeeding run uses the valid
marker flags and verifies the last realizable body size and its successor.

The initial `make t0` reached its unchanged 180 s wall limit in Gradle
with no test failure (wall 180.3 s, 320.6 CPU s, factor 1.00, load 2.17).
Following the task's cold Gradle instruction, the next command is the
exact t0 Gradle test/install step in the foreground.
The foreground warmup passed in 186.804 s. The t0 retry passed.


### Acceptance on the repaired tree

The recorded runs use `7f72a9bbe` on lane L
(cores 8–11, 16 GB). The normal pre-commit hook passed t0 (21.5 s,
41.6 CPU s at factor 1.00). The t0 retry before the hook passed in
46.1 s, 97.2 CPU s at factor 1.00.

| Check | Command | Exit / wall s | Result |
|---|---|---:|---|
| bytes | `git diff --exit-code main -- tests/fixtures/expected lean/ProofRegression` | 0 / 0.019 | Empty goldens and ProofRegression diff |
| cycle32 | `bin/achates check --out build/c2t1w/round1/cycle32/mf.json build/c2t1w/round1/cycle32/cycle.ir.json` | 0 / 0.405 | 32 of 32 methods accepted |
| replay-compile | `javac -cp 'build/c2t1w/flowclasses:frontend/cli/build/install/achates/lib/*' -d build/c2t1w/round1/replay-classes build/c2t1w/ReplayRewrite.java build/c2t1w/Replay.java` | 0 / 0.515 | Retained replay helpers compile |
| replay-saved | `java -Xss64m -Xmx4g -cp 'build/c2t1w/round1/replay-classes:build/c2t1w/flowclasses:frontend/cli/build/install/achates/lib/*' achates.emit.Replay saved` | 0 / 20.203 | 1,211 retained inputs, 2,075 blocks; Funs bytes equal |
| replay-flow | `java -Xss64m -Xmx4g -cp 'build/c2t1w/round1/replay-classes:build/c2t1w/flowclasses:frontend/cli/build/install/achates/lib/*' achates.emit.Replay flow` | 0 / 68.741 | 12,200 recorded RandomFlow inputs, 17,770 blocks |
| fixtures | `bin/achates fixtures build --out build/fixtures` | 0 / 1.818 | 2,280 built, zero errors or skipped compilers |
| coverage | `bin/achates coverage --milestone M12` | 0 / 1.186 | 802 of 802 requirements met |

The replay checked every one of the 19,845 census blocks against its
recorded n, R, N and Q and the new bound. The emitter checked actual
s, b, N_f, a and w and the block totals through its usual entry point.
The saved Funs match byte for byte. This is acceptance replay, as
directed by C2-T1za. The retained measurements supply the ends, family
and census maximum.

The C2-T1w review's five nonzero checks use the superseded four-measure
counter or its exact details. Part 1 invokes the old comparison
signature. Part 2's former face rows and Refuse projection and part
3's Blk projection and detail checker still pin the four-measure
results. The Blk projection differs on just the two FIXPOINT_BLOCK
details. The two marker lines match exactly, and `aliasBig$default`
includes `UNKNOWN_EXTERNAL[BlkKt#aliasBig([II[I)I]`. The deep run's
three naming probes and seven plants pass. Part 6 rejects each of
Live138x28, Live100x42 and LiveK138x28 with FIXPOINT_BLOCK alone.
The scratch text comparison checked all 537 refusal details in the
Java and Kotlin documents under the five-measure rule and matched the
21 above-bound blocks of 26. No reviewer files were edited.

normal exit 1, 19.267 s, 4 PASS, C2-T1w review set: 5 failure(s). deep exit 1, 32.948 s, 15 PASS, C2-T1w review set: 5 failure(s).

M3-T18 normal and deep passed. The full deep check reported all
116 Java entries and 19 Lean entries. The same six pins were
recognized, and the final judge, dumps and attribution each passed.
Nothing was newly stale.

The task's exact impact grep found 154 files in 72 sets. Its 2 exit
is from directory operands, each identified in the saved stderr.
The table includes M3-T18 separately. Each review command was
`bash tests/fixtures/review/<set>/run.sh .` or the same with `--deep`
before `.`. The logs and ordered commands are under
`build/c2t1w/round1/` (results.jsonl and commands.json).

| Set | Normal exit / wall s | Deep exit / wall s |
|---|---:|---:|
| C1-N1 | 0 / 38.109 | not offered |
| C1-S2-f2 | 0 / 63.053 | not offered |
| C1-S4 | 0 / 5.655 | 0 / 16.253 |
| C2-T1k | 0 / 15.186 | 0 / 109.491 |
| C2-T1w | 1 / 19.267 | 1 / 32.948 |
| C2-T2c | 0 / 0.036 | 0 / 2599.995 |
| M1-S1 | 0 / 11.346 | 0 / 20.741 |
| M1-S2 | 0 / 3.497 | not offered |
| M1-T6 | 0 / 15.639 | not offered |
| M12-S4 | 0 / 1.478 | 0 / 171.560 |
| M12-S7 | 0 / 15.515 | 0 / 422.008 |
| M12-T10b | 0 / 4.327 | not offered |
| M12-T3 | 0 / 5.268 | not offered |
| M12-T4 | 0 / 23.498 | not offered |
| M12-T5a | 0 / 18.103 | 0 / 186.866 |
| M12-T5b | 0 / 13.724 | 0 / 670.773 |
| M12-T5c | 0 / 16.507 | 0 / 337.072 |
| M12-T5d | 0 / 18.021 | 0 / 1351.997 |
| M12-T6a | 0 / 27.543 | not offered |
| M12-T7b | 0 / 5.518 | 0 / 236.046 |
| M12-T7c | 0 / 29.761 | 0 / 1984.607 |
| M12-T7d | 0 / 15.150 | 0 / 166.377 |
| M12-T7h | 0 / 7.602 | 0 / 76.997 |
| M12-T7i | 0 / 19.234 | 0 / 34.943 |
| M12-T7j | 0 / 13.258 | 0 / 40.215 |
| M2-S1 | 0 / 4.750 | 0 / 6.948 |
| M2-T3a | 0 / 6.593 | not offered |
| M2-T3b | 0 / 13.575 | 0 / 176.602 |
| M2-T6a | 0 / 12.275 | 0 / 89.455 |
| M3-D2spike | 0 / 17.356 | 0 / 286.792 |
| M3-S1 | 0 / 6.888 | 0 / 8.789 |
| M3-T11 | 0 / 12.424 | 0 / 272.846 |
| M3-T13a | 0 / 30.237 | 0 / 148.968 |
| M3-T18 | 0 / 0.194 | 0 / 7926.620 |
| M3-T1c | 0 / 6.785 | 0 / 32.862 |
| M3-T3b | 0 / 24.591 | 0 / 302.267 |
| M3-T3c | 0 / 10.958 | 0 / 1781.788 |
| M3-T4a | 0 / 29.148 | 0 / 147.927 |
| M3-T6 | 0 / 16.676 | 0 / 52.996 |
| M4-F4 | 0 / 5.556 | 0 / 796.409 |
| M4-T16c | 0 / 6.438 | 0 / 35.075 |
| M4-T1d | 0 / 8.005 | 0 / 27.731 |
| M4-T2a | 0 / 9.081 | 0 / 18.468 |
| M4-T2b | 0 / 28.830 | 0 / 199.590 |
| M4-T3a | 0 / 10.713 | 0 / 20.689 |
| M4-T3b | 0 / 3.301 | 0 / 32.393 |
| M4-T4a | 0 / 15.036 | 0 / 43.883 |
| M5-F3a | 0 / 9.126 | 0 / 1118.360 |
| M5-F4 | 0 / 4.697 | 0 / 119.249 |
| M5-T1b | 0 / 2.448 | 0 / 10.939 |
| M5-T1c | 0 / 10.210 | 0 / 119.862 |
| M5-T2a | 0 / 15.962 | 0 / 21.542 |
| M5-T2c | 0 / 18.966 | 0 / 26.648 |
| M6-F1 | 0 / 7.157 | 0 / 16.264 |
| M6-F1b | 0 / 10.427 | not offered |
| M6-F2 | 0 / 10.817 | 0 / 14.937 |
| M6-F4 | 0 / 12.017 | 0 / 24.222 |
| M6-F5 | 0 / 13.989 | 0 / 38.971 |
| M6-F6 | 0 / 13.168 | 0 / 24.301 |
| M6-F6b | 0 / 18.232 | 0 / 327.687 |
| M6-F7 | 0 / 8.968 | 0 / 20.239 |
| M6-T1a | 0 / 12.655 | 0 / 12.877 |
| M6-T1b | 0 / 10.790 | 0 / 11.019 |
| M6-T1c | 0 / 14.901 | 0 / 181.802 |
| M6-T1e | 0 / 6.626 | 0 / 40.190 |
| M6-T2c | 0 / 12.466 | 0 / 229.062 |
| M6-T2f | 0 / 15.099 | 0 / 89.591 |
| M6-T2h | 0 / 1.781 | not offered |
| M6-T3a | 0 / 8.411 | 0 / 8.424 |
| M6-T3b | 0 / 5.590 | not offered |
| M6-T6-act | 0 / 14.449 | 0 / 57.196 |
| M8-T5e | 0 / 5.504 | not offered |
| M8-T5u | 0 / 4.966 | not offered |

| Log | Bytes | SHA-256 |
|---|---:|---|
| `C2-T1w.normal.log` | 172030 | `edb03c032bb6e4f9378c8c3f5a2dd8c246b2ee2d95a14d1f32a1f0d37521ec06` |
| `C2-T1w.deep.log` | 173363 | `23bc50394d3a9161b37c9ec541ae4bfc046b65d03eb5f20b676cec3eb5ef17a1` |
| `M3-T18.deep.log` | 14819 | `b3fce2e123868ae5256c520a466e368008b1e09ebdf6c5301045a32c0721dd01` |

All 139 replay, fixture, coverage, byte and review commands ended.
The two C2-T1w runs are the only nonzero results, from the
four-measure pins covered by C2-T1za. The acceptance replay contains
no architectural stop. Lane T owns the next gate. The round-two
review owns the five-measure updates to its set.

## Lane-T gate stop after round-one repair

The 2026-11-21 worktree started clean at `b697e9c2a`. `main` was
already an ancestor. The round-one acceptance above includes the full
M3-T18 deep patch check. Its judge saw all 116 Java and 19 Lean entries,
recognized the six pinned results and found zero new failures. The
gate ran on cores 0, 2, 4, 6 with 16 GB.

```sh
setsid -w make gate </dev/null >build/gate-3.log 2>&1
```

`make gate` exited 2. The gate table has 54 passing rows, one failed
row and three cancelled rows. It reports 749.8 s wall and 2,784.7
judged CPU s at factor 1.00, with a 2,400 CPU s share and a 1,800 s
wall-clock limit. The C2-T1w review set exited 1. The table records
M3-T12, M5-T2c and the determinism check as cancelled after the failure.

```text
review fixtures: C2-T1w                      FAILED (1)         31.9   1093.2     29.0
total FAILED wall=749.8 budget=600 limit=1800.0 C=2784.7 f=1.00 judged=2784.7 Q=4/1 S=2400.0 (wall over the budget)
```

The failed set runs `bash tests/fixtures/review/C2-T1w/run.sh .`.
Its comparison, end checks, manifest projections and detail checker
still use the four-measure form. Representative lines from the five
failed checks follow.

```text
FAIL the comparison:
FAIL the block E_aloop_147.run.loop0 is within the bound by my count and a method is refused for it
FAIL Refuse: verdicts or reasons differ from expected/refuse.txt:
FAIL Blk: verdicts or reasons differ from expected/blk.txt:
FAIL BlkKt#big(II)I: the detail is `BlkKt.big.loop0: n=101, R=201, N=6959, Q=2528, P=20949, A=10100`, my count of the text is `BlkKt.big.loop0: n=101, R=201, N=3829, Q=2528, P=11557`
C2-T1w review set: 5 failure(s)
```

The comparison's `within.err` reports `Within.java:22: error: method
within in class FixpointCheck cannot be applied to given types;` and
lists five required `BigInteger` arguments and four supplied. It also
reports the old `Function` constructor arity. The naming refusal for
`Fld`, the plant of a lowered node count and the `Live138x28`
`FIXPOINT_BLOCK` refusal pass.

The C2-T1w reviewer owns the set changes for decision C2-T1za. The
gate failed on the set and the review remains in round 1. The raw
`build/gate-3.log` is 4,633,067 bytes, SHA-256
`226fbc1999a585d2c7d2c9b41343db86f96d373db12fcb5394452d463459c9ae`.
The compiler diagnostic is in `build/c2-t1w-review.J0lO5R/within.err`
(2,308 bytes, SHA-256
`63b48b3b87e5feff620dbce358415d0550bee8763cde6be6c84fd96e0c899df0`).

## Lane-T gate stop at M5-T1a

The worktree started clean at `2772d7c98` on 2026-11-21. The branch
already contained `main`. The repair acceptance, including the whole
M3-T18 patch check, stands on unchanged product code. The impact grep
returned the same 72 sets and 155 files, adding the reviewer's
`C2-T1w/tools/bisect.sh`. Its exit 2 came from the same directory
operands. The two previously nonzero C2-T1w acceptance invocations
passed after the reviewer's updates (19 PASS in normal mode, 34 PASS
in deep mode). See the review's “Before the round 2 gate” section.

On lane T (cores 0, 2, 4, 6, 16 GB), the command was

```sh
setsid -w make gate </dev/null >build/gate-4.log 2>&1
```

`make gate` exited 2. There were 110 passing rows, one failed row and
three cancellations. The Gradle pool reports 42 executed Test tasks
and two no-source tasks. The updated C2-T1w set reports all ok. The
tier was also over its CPU share, with one-minute load reaching 18.07
in the samples. The M5-T1a failure makes this an unqualified gate.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
review fixtures: M5-T1a                      FAILED (1)          9.8    897.3      8.4
gradle build                                 ok                633.3   1795.0      3.4
review fixtures: C2-T1w                      ok                 57.8   1444.9     33.1     1.17     28.2      115/59ms
review fixtures: M3-S1                       cancelled             -        -        -
review fixtures: M4-F4                       cancelled             -        -        -
review fixtures: M5-deeprow-f1               cancelled             -        -        -
total FAILED wall=924.8 budget=600 limit=1800.0 C=3534.8 f=1.00 judged=3534.8 Q=4/1 S=2400.0 (wall over the budget)
```

The failed step runs `bash tests/fixtures/review/M5-T1a/run.sh .` and
is owned by the reviewer. The text check compares the count of all
fixture-format §6.1 rows with a pin. The added `FIXPOINT_BLOCK` row
takes the total from 22 to 23. All of the M5 codes still have rows.

```text
91c91
< text: fixture-format.md 6.1 rows: 22; of those codes without a row: []
---
> text: fixture-format.md 6.1 rows: 23; of those codes without a row: []
FAIL the text: tools/Text1.java's output differs from expected/text1.txt (above: < pin, > now)
M5-T1a review: FAILED (1 FAIL, 164 ok of 165)
```

The M5-T1a pin is outside the builder-trusted paths. The review stays
at `rejected (round 1)`. The raw `build/gate-4.log` is 3,905,747 bytes,
SHA-256 `aae0811acaf95dff95da48469eae4e03867e068f3720a49d3c6bcec71687aefe`.

## Lane-T gate for round 2

The worktree started clean at `b9c02c4e7` on 2026-11-21, with
`main` at `6cb6e2370` already an ancestor. The gate used lane T
(cores 0, 2, 4 and 6, 16 GB). The product code, mutation inputs and
M3-T18 set match the repair acceptance checkpoint. The golden and
ProofRegression stat is empty. The impact grep selected 155 files in
the same 72 sets and exited 2 for directory operands. The reviewer
verified the C2-T1w and M5-T1a repairs and the five sets whose reason
tables changed in all offered modes.

```sh
setsid -w make gate </dev/null >build/gate-5.log 2>&1
```

The gate exited 2 with `total FAILED, over budget` at 916.1 s. All
225 steps passed, including 113 memoized results. Both repaired
review sets passed, as did the Gradle pool and the 136 child-JVM
tests run alone. The judged CPU time was 2,883.0 s against 2,400.0 s.
Every step ended normally and no set was over its cap, so the gate
qualifies under `CLAUDE.md`. The [review request](../reviews/C2-T1w.md#round-2-lane-t-gate)
holds the complete table. The raw log is 3,746,431 bytes, SHA-256
`439f685abb71c019e8ac94da4b5a14edeff650980ac046bdd397c5304b7966af`.
