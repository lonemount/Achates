# C2-T1y: what the count of a `mutual` block grows with (measurements for decision "C2-T1y")

2026-11-20; architect; branch `C2-T1y` from `3cc35a079` (`Merge C2-T1v`). Lane L, cores 8 to 11 (the container's
cpuset), container 16 GB, pinned Lean 4.34.1. No gate, deep run or timed run beside. Read on branch `C2-T1w` at
`1d1b06b40` (its stop) and its raw files under `wt/C2-T1w/build/c2t1w/`, read only. Every probe and output is under
`build/c2t1y/` of this worktree, not committed ("Evidence kept out of git", below).

**The counter is C2-T1w's** (`docs/notes/c2-t1w.md` on branch `C2-T1w`, "Package-build counter and inspected Lean API"):
the same `probe-header.lean` (627 bytes, SHA-256 `0fac1624…`, byte-equal), which wraps the block's command and
`Lean.compileDeclsRef`, and reports elaboration and every compiler branch of the command; the peak is the largest, never
a sum. It agrees with the package build at 128 members (76,468, builds) and 192 (200,001, fails). The packages are
built cold with `bash scripts/lake.sh -C <pkg> build Types Consts Funs` (or `build Funs`), no option changed. Counts
are displayed heartbeats; the default count is 200,000, the constants' target 100,000.

**The text counter** (`build/c2t1y/tools/CensusY.java` and `combo.py`) reads each `mutual ... end` of `Funs.lean` as
C2-T1w's census did, and adds, per function: s, its steps (every line but a blank, a comment, `def`, `else` and
`partial_fixpoint`); its nodes, every name, operation, constant (`7#64`), `||` and `&&` of a step once the step's head
(`let x :=`, `let x ←`, `if`, `then`, `.ok`) is removed. So N = Σ (s + nodes) and Q = Σ s². References (R) and n are
C2-T1w's, and its 995 rows agree with this counter's exactly (301 documents, n, R and S each).

## 1. The stopping block's own count

C2-T1w's stopping input (`RandomFlow(152).document(9, true)`, the block beginning `Java.m3`, n 40, R 119, S 472; its
`Funs.lean` byte-equal to C2-T1w's `review-flow/max-Funs.lean`, `a6ae241a…`), built with the counter: **elaboration
14,727, peak 18,451**; the package builds. 18.5 % of the 100,000 the constants are set at, at a score of 1.212.

## 2. M3-T4a's RandomFlow inputs, whole

The four ranges `review/M3-T4a/run.sh` queues at `--deep` (`random 0 1500 9`, `0 3000 1`, `3000 4500 5`, `200 300 3`,
each seed with tricky names false and true; its gate and second-reading lines read subsets of these seeds):
12,200 documents, **17,770 blocks**, none refused by the emitter; 1 min 9 s on lane L.
`java -Xss64m -Xmx8g -cp 'build/c2t1y/flowclasses:frontend/cli/build/install/achates/lib/*' achates.emit.CensusY build/c2t1y/census2`
(the classes compiled as C2-T1w's note compiles `CensusFlow`, from `frontend/emit/src/test/java/achates/emit/{Samples,Rng,RandomFlow}.java`).

| Methods a document | Blocks | Max J | Max N | Max Q | Max score, C2-T1v's candidates (16,384 / 512) | Above 1 | Max score, the amended candidates (16,384 / 16,384 / 262,144) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,840 | 216 | 640 | 5,294 | 0.248 | 0 | 0.062 |
| 3 | 223 | 2,407 | 1,633 | 11,105 | 0.786 | 0 | 0.289 |
| 5 | 5,945 | 1,608 | 1,580 | 15,475 | 0.676 | 0 | 0.217 |
| 9 | 9,762 | 5,289 | 2,897 | 26,761 | **1.374** | **27** | **0.537** |

Over all: max n 41, R 129, S 549, longest function 122 steps.

The ten highest blocks by C2-T1v's score, each document built with the counter (`build/c2t1y/tools/measure.sh <m> <seed>
<tricky>`: the IR by `RandomFlow`, then `bin/achates check`, `bin/achates lean`, `cmp` of the CLI's `Funs.lean` with the
emitter's (equal in all ten), the counter, the build; every build ok):

| Seed, tricky | First function | n | R | J | S | N | Q | Longest | C2-T1v's score | Amended score | Peak count |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 592, false | `a.m3` | 41 | 129 | 5,289 | 538 | 2,669 | 13,522 | 57 | 1.374 | 0.537 | 20,596 |
| 633, true | `a.m5` | 41 | 120 | 4,920 | 542 | 2,888 | 13,666 | 59 | 1.359 | 0.529 | 23,325 |
| 1241, false | `Java.m4` | 35 | 118 | 4,130 | 546 | 2,897 | 13,436 | 46 | 1.318 | 0.480 | 20,493 |
| 1015, true | `Java.m3` | 36 | 119 | 4,284 | 536 | 2,658 | 16,984 | 65 | 1.308 | 0.488 | 18,636 |
| 317, true | `p.A.m3` | 32 | 119 | 3,808 | 549 | 2,596 | 26,761 | 111 | 1.305 | 0.493 | 16,825 |
| 1080, true | `a.m5` | 39 | 111 | 4,329 | 532 | 2,415 | 14,268 | 57 | 1.303 | 0.466 | 17,717 |
| 999, false | `«end».K.m3` | 34 | 124 | 4,216 | 533 | 2,717 | 14,553 | 56 | 1.298 | 0.479 | 19,096 |
| 713, false | `Java.m4` | 36 | 104 | 3,744 | 511 | 2,585 | 15,543 | 79 | 1.227 | 0.446 | 18,232 |
| 152, true | `Java.m3` | 40 | 119 | 4,760 | 472 | 2,440 | 9,874 | 41 | 1.212 | 0.477 | 18,451 |
| 163, false | `Java.m5` | 34 | 101 | 3,434 | 442 | 2,106 | 14,356 | 82 | 1.073 | 0.393 | 15,393 |

All nine-method documents. The stopping block's kinds of step: 133 `let :=`, 122 `let ←`, 66 `if`, 45 divisor checks,
16 `.ok`, the rest jumps to join and loop functions.

## 3. C2-T1v's S end is one function's own length

`build/c2t1y/tools/fam.py <name> <kind,steps,form>`: the shapes of C2-T1w's `family.py` (members `if p0 <= 0 then .ok
else …; let x ← next (p0 - 1); .ok (x + 1)`), the long chain in the first member.

| 1,024 division steps (`let p0 ← Java.idiv p0 3#32`) | Elaboration | Peak |
|---|---:|---:|
| a lone `def`, not recursive | 23,953 | 122,660 |
| one self-recursive `def … partial_fixpoint` (no block; the rule does not judge it) | 50,529 | 149,656 |
| C2-T1v's S end: a block of two functions, the chain in one | 50,688 | 149,835 |
| spread over a cycle of 16 functions (64 each) | 21,041 | 32,110 |
| spread over a cycle of 64 functions (16 each) | 34,461 | 44,880 |

The block adds nothing at that end over the same function alone; spread over functions, the same steps cost a fifth.
Within one function the count grows faster than its steps (C2-T1w's table: plain 4,717 at 512, 102,891 at 4,096;
division 41,440 at 512, 147,653 at 1,024; a·s + b·s² fits the four plain rows within 2 %); across functions the steps add
linearly (decision "C2-T1v"'s facts: about 7.2 a statement at 128 members).

## 4. Kinds of step in one function

A block of two functions, the long one holding a chain of one kind:

| Kind | Steps | Elaboration | Peak |
|---|---:|---:|---:|
| plain, `let p0 := Java.iadd p0 1#32` | 512 | 4,108 | 4,819 |
| a call of a function outside the block, `let p0 ← f p0` | 512 | 15,225 | 39,104 |
| division (C2-T1w's row) | 512 | 16,617 | 41,440 |
| a divisor check, `Java.checkDivisor p0` | 512 | 14,732 | **58,920** |
| nested `if … then .ok … else` | 256 | 9,381 | 26,947 |
| plain, each with a chain of 32 additions | 512 | 71,544 | fails: `maximum recursion depth reached in the code generator` |

The last fails the same way as a lone `def` (elaboration 70,461): one function's own length ("Deferred", row 12).

## 5. Expression nodes

A cycle of 16 functions, the statements spread evenly, each a plain `let` of one expression:

| Statements, each | Statements | N | Peak | Peak / N |
|---|---:|---:|---:|---:|
| a chain of 32 additions | 512 | 34,032 | 96,910 | 2.85 |
| a chain of 8 additions | 2,048 | 37,104 | 100,070 | 2.70 |
| a chain of 63 additions | 256 | 33,008 | 95,093 | 2.88 |
| one addition | 2,048 | 8,432 | 17,637 | 2.09 |
| five rounds of shift, xor, `i2l`, long multiply, `l2i` | 512 | 21,744 | 58,332 | 2.68 |
| eight rounds of `i2l`, `lcmp`, addition | 512 | 21,744 | 58,036 | 2.67 |

The count follows the nodes, not the statements, and the kinds of operation differ little. Under C2-T1v's form the
256-statement row scores 0.64 (S 320 of 512, J 256) and counts 95,093.

## 6. Two shapes just above the amended candidate line

`build/c2t1y/tools/combo.py <name> <n> <statements a member> <additions a statement> <divisor checks in the first member>`:

| Shape | n | R | J | N | Q | Score at 16,384 / 16,384 / 262,144 | Elaboration | Peak |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| J and N: a cycle of 90, two statements of 21 additions a member | 90 | 90 | 8,100 | 9,270 | 3,240 | 1.073 | 50,793 | 61,812 |
| J, N and Q: a cycle of 73, one statement of 33 additions a member, 290 divisor checks in the first | 73 | 73 | 5,329 | 6,929 | 88,825 | 1.087 | 38,528 | 62,617 |

## Evidence kept out of git

Under `build/c2t1y/`; regenerate by the commands above (the packages' `lakefile.toml` names this worktree's `lean/`).

| File | Bytes | SHA-256 |
|---|---:|---|
| `tools/CensusY.java` | 3,115 | `100d1baf232340cc004866797a624fa5ca0c42c5a1846b3cb617bf9fdc704f74` |
| `tools/DumpY.java` | 522 | `75c98d2320dd34f90c526e0b1d1b84d4c73d51592894eeb238813d927d48b372` |
| `tools/fam.py` | 4,689 | `7ad959cc8bb733b8fd2aa98dbf09d1666f1c54fdbd688a9d2bcd4ba779588621` |
| `tools/combo.py` | 2,296 | `e7faf3a9bf15d965ea54bb9df1ba18c21ac4db0934231c1a03b95062eaa7ff03` |
| `tools/measure.sh` | 907 | `168dc20aa3fcbd9e4a1841b58a407cfcc7fd604fd55eb0b6adb2f14d527281f5` |
| `tools/peaks.py` | 605 | `a8357064dac0a0563710e8faa01238fc069eb4f643f3a2e5cacf16de60943148` |
| `tools/an2.py` | 890 | `adfc3d37172c78f357f9676c64851ba285889e2f4d1e7f586db21c183d56a680` |
| `instrument.py` (C2-T1w's, its header path changed) | 444 | `3ef28895ce9ceea8f9704771ef7d16093f84cbdc271b936d9b9078f97134b2ea` |
| `census2/blocks.tsv` (one row a block: methods, seed, tricky, first function, n, R, S, then s:binds:ifs:refs:nodes a function) | 1,395,129 | `c5dcd7f5acbcf2e7aa79e2590f51d2facbcaeb71558272ba343a38190b3499d4` |
| `stop152-probe.log` | 4,341 | `85926c656d3dc9c1658d8e160b79b94e77c480d8d4eeedf44866540b8382e522` |

The probes' sources and logs are `fam/<name>.lean` and `.log` (`q1` to `q17`, `b-mid-JN`, `d-centroid`; each source 16 KB
to 429 KB) and `flow/m9-s<seed>-<tricky>/` (the IR, manifest, package and `probe.log` of each built document).
