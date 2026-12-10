# C2-T1zd: C2-T1n's long-loop proof at the real-code boundary (measurements for decision "C2-T1zd")

Read on `01b62cb37` (`Merge C2-T1zb`) and on branch `C2-T1n` at `d16f40315` (its note, "C2-T1zb resumption: the long
loop at the real-code boundary", and its `STATUS.md` line). Measured on the machine `achates`, lane L (cores 8 to 11),
this container 16 GB, 2026-11-22. No gate and no timed run; every probe ran in the foreground under `taskset -c 8-11`.

## 1. The setup

- **C2-T1n's library at `d16f40315`**, copied into this worktree: `git archive d16f40315 lean` into `build/t1n/`, and
  its built tree copied read only from `wt/C2-T1n/lean` (761 MB). `scripts/lake.sh --root build/t1n -C build/t1n/lean
  build --no-build AchatesProof.Tv.Tactic AchatesProof.Tv.Walk`: all 251 targets up to date, so nothing was rebuilt and
  nothing was written in `wt/C2-T1n`.
- **The emitter** is this worktree's (`main`'s). C2-T1n's branch changes only `TvEmitter`'s metadata lists above 256
  rows, so the model files of a one-method package are the same: for `qloop` at 737, `Types`, `Consts`, `Funs`, `Ir`
  and `Tv` are byte-equal to C2-T1n's package (`cmp`).
- **The shapes**: `tests/fixtures/review/C2-T1w/tools/gen_end.py qloop` (read only), and
  `docs/notes/c2-t1zd/gen_var.py` for `floop` (each step `x = y + i;`, no chain through `x`), `split` (half the steps
  before the if/else, half after it, in the join's function), `sloop` (no if/else: one function, no join, C2-T1n's
  `linear-loop.py` shape), `cloop` (each step `x = y;`, the fewest tokens a step), `csloop` (`cloop`'s steps in one
  function) and `pchain` (`qloop`'s steps and if/else with no loop: no block).
- **Each probe**: `javac -g`, `bin/achates extract`, `check` (every method `ACCEPTED`), `lean`, the package's
  `lakefile.toml` pointed at `build/t1n/lean`, its `Types Consts Funs Ir` built through `scripts/lake.sh --root
  build/t1n -C <pkg>`. A loop's proof is C2-T1n's `PreparedLoopProof.lean` for `qloop` at 737 with the class renamed and
  the emitted theorem in place (for one function, C2-T1n's `linear-loop.py` edits of its stage lines); `pchain` builds
  the emitted `Tv`. The counts are `withHeartbeats` with `Elab.async` off, as C2-T1n's `measure_tv`; "count" below is the
  displayed thousands. The lazy equation alone: one command, `realizeGlobalConstNoOverloadCore` of
  `<class>.run.join1.eq_def`, at the emitted `maxRecDepth 16384`. The prepared equations: the template's stages to
  `projection/1`, then `achates_tv_fixed_point_equation` for `loop0` and for `join1`.

## 2. What the failing depth grows with

**The error is the join's lazy equation.** At the IR's `then/0` the model's next step is `join1 n y x i`. Forward,
`ReferenceWalk` realizes `join1.eq_def` (`realizeGlobalConstNoOverloadCore (name ++ \`eq_def)`), and an error there is
reported at the statement before it, since the empty list after `then/0` has no catch of its own. Lean derives a
`partial_fixpoint` member's `eq_def` through the block's joint fixed point, and normalizes the whole functional, every
member's body, with `refl` (C2-T1n's note, "Unfolding long loop functions"). `join1` itself has two lines.

| `qloop` steps | `join1.eq_def` alone | prepared `loop0` / `join1` (raw) | the whole proof |
|---:|---|---|---|
| 368 | builds | — | passes, 49,405 |
| 460, 483, 489, 494 | builds | 39,246 to 41,476 / 18,839 to 19,584 | 494: passes, 67,948 |
| 495 | maximum recursion depth | — | fails at `/body/3/body/496/then/0 (assign)`, forward, maximum recursion depth (27,776 at the stop) |
| 496, 498, 499, 500, 506, 529, 552, 644 | maximum recursion depth | 41,595 to 51,266 / 19,632 to 22,875 | — |
| 737 | maximum recursion depth (`loop0.eq_def` too) | 57,345 / 24,928 | C2-T1n's record: fails at `/body/3/body/738/then/0`, 41,837 at the stop |

The lazy equation and the whole proof turn at the same step (494 passes, 495 fails). The prepared, checked equation of
each member holds at every size measured: 57 displayed at most, about 65 raw a step.

**It grows with the nesting of the block's deepest function**, not with values, not with the block's sum:

| Shape | Steps | Result |
|---|---:|---|
| `floop`: the same loop, each step `x = y + i;` (no chain through `x`) | 737 | the same failure at `/body/3/body/738/then/0`, maximum recursion depth (37,356 at the stop) |
| `split`: two functions of 300 (before and after the if/else) | 600 | `join1.eq_def` builds |
| `pchain`: 737 chained steps and the if/else, no loop (no block) | 737 | the proof passes |

So the quantity is one function's depth: its statements in sequence on one path, each a nested `let`, bind or branch
of the model's text. About 33 levels of Lean's recursion a nested `let` (16,384 / 495).

**An error of mine:** one `split` probe was built at 900 steps (450 and 450: the lazy equation builds), above the
envelope's 800 statements. Its result is not used; the 600 probe decides the row above.

## 3. What the theorem's count grows with

The family's rule (decisions "C2-T1v", items 1 and 3, and "C2-T1zb", item 2) counts every declaration, per command and
per theorem, at most 100,000 (half the default count).

| Shape | 184 | 256 | 276 | 368 | 384 | 430 | 494 | 622 | 736 / 737 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `qloop` (two functions, the lazy join) | 28,426 | 35,799 | 37,664 | 49,405 | 51,557 | 58,158 | 67,948 | | |
| `sloop` (one function, no join: no lazy equation) | | | | 53,961 | | | 76,798 | | **133,168** (737, passes) |
| `split` (two functions of 368) | | | | | | | | | **129,004** (736, passes) |
| `pchain` (no block) | | | | 52,149 | | | | | 114,127 (737) |
| `cloop` / `csloop` (`x = y;`) | | | | | | | 45,416 (`cloop`) | 67,593 (`csloop`) | |

The count grows with the statements the theorem walks, and mildly faster than linearly, whether they sit in one
function or two, and even without a block. At 737 it is above 100,000 in every arrangement. `qloop` at 257 counts 35,495
(the walk's counts are not exactly monotone at one step).

The lazy equation's own derivation is not counted in any command's count: realized alone, synchronously, it counts 245
raw at 184, 368 and 494 alike (Lean realizes it outside the command's counter). So converting the consumer leaves the
counts above as they are.

## 4. The validation's bound at N_TV 2,048

In integers `512 J + 4,096 N + Q + 8 P + 64 A <= 8,388,608` (the other four constants the checker's).

| Shape | Face at N_TV 4,096 | Face at N_TV 2,048 | Count at the 2,048 face |
|---|---|---|---|
| `qloop` (J 6, N 5s + 65, Q (s + 7)^2 + 4, P 25s + 241, A 32) | 737 (8,387,988), 738 above | **384** (8,367,293), 385 above (8,388,756) | 51,557 |
| `cloop` (N 3s + 65, P 15s + 241, the rest as `qloop`) | 1,115 (above the envelope) | **622** (8,386,709), 623 above | 67,593 in one function (`csloop`) |
| the ring (J n^2, N 20n, Q 16n, P 80n, A n) | 93 members | 70 members (0.989), 71 above | — |

`cloop` at 622 is deeper than the 494 at which the lazy equation fails: within the bound at 2,048 a block still needs
the prepared equation.

**The census by the families' maxima** (decision "C2-T1zb"'s reading: J, N of the whole text at most 1.84 times
C2-T1y's counting, Q, P at most S times N, A at most 1,411; `docs/notes/c2-t1w.md`, "Census at its end after C2-T1y"):

| Family | N_TV 4,096 | N_TV 2,048 | N_TV 1,024 |
|---|---:|---:|---:|
| the seven libraries (J 8, N 607, Q 2,554, S 68) | 0.199 | 0.347 | 0.644 |
| the goldens and proof regression (J 325, N 824, Q 9,029, S about 97) | 0.309 | 0.510 | 0.913 |
| the six generator units (J 988, N 1,308, Q 4,314, S 144) | 0.571 | 0.890 | 1.529 |
| `review/M12-T5b`'s thirty | 0.204 | 0.350 | — |
| the envelope's 32-member ring | 0.221 | 0.378 | — |

At 2,048 every family the stops name lies within. At 1,024 the six units' maxima pass 1. The census's per-block text
(`build/c2t1w/resumed/census.json`, C2-T1za's `saved-sig.jsonl` and `flow-sig.jsonl`) is no longer on disk: the
worktrees `wt/C2-T1w` and `wt/C2-T1za` are removed and their files were kept out of git. So the blocks above the bound
are known by name only where a record names them (`flow:633:9:true`, `a.m5`; `review.T7k.mixed.loop0`).

## 5. The real size of the shape: a scan of the four libraries

M12-T5ca's method: an upper-bound reading of bytecode counts over the same four libraries (241,111 methods, the size
rule's count). The jars are this worktree's install copies (`frontend/cli/build/install/achates/lib/`), the versions
M12-T5ca named: `kotlinx-coroutines-core-jvm-1.8.0.jar` (`9860906a…`), `ecj-3.46.100.jar` (`74c93172…`),
`kotlin-stdlib-2.4.20.jar` (`2226de46…`), `kotlin-compiler-embeddable-2.4.20.jar` (`cf971614…`). The scanner extends
M12-T5ca's class parser; it ran in about 4 s:

```sh
L=frontend/cli/build/install/achates/lib
python3 -I docs/notes/c2-t1zd/scan-block-bodies.py $L/kotlinx-coroutines-core-jvm-1.8.0.jar $L/ecj-3.46.100.jar \
  $L/kotlin-stdlib-2.4.20.jar $L/kotlin-compiler-embeddable-2.4.20.jar > docs/notes/c2-t1zd/scan-output.txt
```

Its whole output is `docs/notes/c2-t1zd/scan-output.txt` (10,725 bytes, `95c1a7f8a5179d8c6eb90b201c4c966202399e18ee1c03b041ec080811ffb5ad`).
35,438 backward branches in 19,767 methods; 1,529 methods that call themselves. A loop region is a backward branch's
range, the largest a method; a recursive method is read whole.

| Reading | Loop regions | Recursive methods |
|---|---|---|
| one function's depth: the longest run of counted instructions on one path that passes no merge (`seg`) | max **170**, p99.99 141, p99.9 73; 5 at 100 or more | max **135**, p99.99 135; 1 at 100 or more |
| a block's statements: instructions that can make a statement (`st`) | max 706, p99.9 202, p99 69; 21 at 200 or more, 3 at 494 or more | max 903, p99.9 685, p99 187; 13 at 200 or more |
| a block's tokens, by its instructions (`ins`, a proxy of N) | max 2,713, p99.9 683; 9 at 1,024 or more, 2 at 2,048 or more, none at 4,096 | max 2,516; 4 at 1,024 or more, 2 at 2,048 or more, none at 4,096 |

The largest are compilers' own methods: ecj's `ClassFile.traverse` (a loop over a switch of the instruction set),
`batch/Main.configure`, Kotlin's protobuf readers, its Wasm and JavaScript readers and deserializers.

Reading the counts:
- **Upper readings.** `st` and `ins` count every instruction of the region, every arm of a switch and every inner loop
  among them. `seg` counts the instructions that can make a statement, a bind, a check or a branch, on one path, and
  assumes that every merge of the bytecode is a join of the model, so it reads one function's depth only where that
  holds. No dataflow, no checker: these are counts, not the methods the checker accepts (C2-T1w's census: the seven
  libraries' 812 accepted methods hold 8 blocks, at most 68 statements and N 607).
- **N against `ins`.** In the probes N is 1.25 instructions a step for `qloop` (4 instructions, N 5) and 1.5 for
  `cloop` (2, N 3). So about 1,365 instructions or more reach N 2,048: 5 loop regions (2,713, 2,483, 1,583, 1,424 and
  1,411) and 3 recursive methods (2,516, 2,195 and 1,935) of 241,111 methods, none in the census. None reaches N 4,096
  by this reading.
- **Recursion** is read only where a method names itself. A cycle through other methods is not followed.

## 6. Every probe, against the envelope

All within the envelope (at most 800 statements, 4 locals, no division, N at most 3,750) but the one in section 2:
- emitted only: `qloop` 737 (the byte check), `cloop` 100 and 200 (its slope);
- the lazy equation alone, with the prepared ones from 460: `qloop` 368, 460, 483, 489, 494, 495, 496, 498, 499, 500,
  506, 529, 552, 644, 737; `split` 600 (and 900, the error); realized synchronously at 184, 368 and 494;
- the whole proof: `qloop` 184, 256, 257, 276, 368, 384, 430, 494, 495; `floop` 737; `cloop` 494; `sloop` 368, 494,
  737; `csloop` 622; `split` 736; `pchain` 368 and 737.

Each proof took 7 to 28 s of wall. The probes' tree is `build/probes/` and `build/t1n/` of this worktree (103 MB and
761 MB, kept out of git); `docs/notes/c2-t1zd/gen_var.py` (`1a797fa0…`) writes the variant shapes.
