# C2-T1z: the cost of a `mutual` block by class of step (measurements for decision "C2-T1z")

2026-11-20; architect; branch `C2-T1z` from `1fae62f64` (`Merge C2-T1y`). Lane L, cores 8 to 11 (the container's
cpuset), container 16 GB, pinned Lean 4.34.1. No gate, deep run or timed run beside. Read on branch `C2-T1w` at
`a117f3996` (its full-census stop) and its raw files under `wt/C2-T1w/build/c2t1w/resumed/`, read only. Every probe
and output is under `build/c2t1z/` of this worktree, not committed ("Evidence kept out of git", below).

**The counter is C2-T1w's**: `probe-header.lean` (627 bytes, SHA-256 `0fac1624…`) and `count.py` (1,359 bytes,
`38b2c3cc…`), both byte-equal to C2-T1w's; n, R, J, N and Q as its census counts them. The probe package takes
`Types.lean`, `Consts.lean` and `lean-toolchain` of C2-T1w's `plain128` package; its `lakefile.toml` names this
worktree's `lean/`. Each probe writes `Funs.lean` anew and builds it with `bash scripts/lake.sh -C build/c2t1z/pkg build
Funs`, no option changed (the emitter's own `maxRecDepth 16384` stands, as in every generated `Funs`). Counts are the
displayed heartbeats of the block's command, the largest of elaboration and every compiler branch; the target is
100,000, half the default count. **Calibration:** C2-T1w's two-function block (`source(2, extras)` of its `ends.py`:
each member guarded, one call a member) with 512 plain steps counts **4,762**, and with 512 divisor checks **60,659**,
both equal to C2-T1w's rows (`Q-ends.log`).

**b and P.** b of a function counts its steps but a pure `let`: a step whose text is `let <name> := <e>` and holds no
`←`. So a bind (`let x ← …`), an action written as a statement (`_root_.Java.checkDivisor 6#32`), an `if` or
`else if` head, a call and a terminal count in b. P = Σ over the block's functions of b_f × N_f, with N_f the
function's nodes as N counts them (`build/c2t1z/p2.py`). The first form measured, Σ s_f × b_f, is withdrawn by
section 4.

## 1. The stopping block

`review.T7k.mixed.loop0` (M12-T7k's `honest mixed mixed`; `Funs.plain` of C2-T1w's `supplement/T7k-mixed`, SHA-256
`c67831a9…`), per function (s, b, N_f):

| Function | s | pure `let` | b | N_f | b × N_f |
|---|---:|---:|---:|---:|---:|
| `loop0` | 427 | 330 (291 additions, 39 copies `let v := q`) | 97 (39 `checkDivisor <constant>`, 39 `let q ← idiv`, 9 tail calls, 7 `else if`, 2 `if`, `.ok`) | 1,635 | 158,595 |
| `join1` | 285 | 240 | 45 | 1,092 | 49,140 |
| `join2` | 5 | 1 | 4 (`checkNonnull`, `checkIndex`, `let ← iaload`, the tail call) | 23 | 92 |
| Block | 717 | 571 | 146 | 2,750 | **P = 207,827** |

80 % of its steps are pure `let`s. It counts 13,519 (C2-T1w).

## 2. A pure step against a bind: the quadratic cost by class

The long function of a two-function block, all of one kind (C2-T1w's `Q-ends.log` and this note's rows):

| Kind, s = 512 | Count | Kind, s = 724 | Count |
|---|---:|---|---:|
| plain `let` | 4,762 | plain `let` | 7,356 |
| nested `if` | 5,761 | nested `if` | 9,039 |
| call (bind) | 15,866 | call | 27,305 |
| the four binding kinds in turn | 29,741 | the four in turn | 54,992 |
| division (bind) | 42,013 | division | 78,266 |
| array load as statements (`checkNonnull`, `checkIndex`, `let ← iaload`) | 60,208 | divisor check | 116,234 |
| divisor check (`let _ ← checkDivisor p0`) | 60,659 | | |
| array load with `let _ ←` | 61,709 | | |

Fitting a·s + c·s² on the two sizes: plain c ≈ 0.0041, divisor check c ≈ 0.199, 49 times more. A chain of pure
`let`s, live (each step rebinds `p0`, which the call reads), one kind a chain:

| Pure kind | s 1,024 | s 2,048 | s 2,896 (Q 2^23) | s 4,096 (Q 2^24) |
|---|---:|---:|---:|---:|
| plain (`iadd p0 1#32`) | 11,718 | 32,722 | 57,267 | — |
| long (`l2i (ladd (i2l p0) 1#64)`) | — | 40,261 | **67,939** | 105,835, and `maximum recursion depth reached in the code generator` |
| bits (`ishl`, `ixor`, `iushr`, `iand` in turn) | — | 32,967 | 57,614 | — |
| cmp (`lcmp (i2l p0) 1#64`) | — | 36,462 | 62,562 | — |
| fresh names (`let v<j+1> := iadd v<j> c`) | — | 32,550 | 56,178 | 100,677 |

The fresh-name chain is dead code (its last name is never read), so it measures elaboration only; it is not a
kind of the end. So the pure end is Q = 2^23 (8,388,608): the costliest live kind counts 67,939; at 2^24 one kind
fails and the next counts 100,677. A pure chain of 2,896 steps counts about what 512 divisor checks count.

## 3. N in one function: the code generator's recursion limit

C2-T1w's N end puts the nodes over a cycle of 16 functions. Here one long function of a two-function block holds
them, in statements of one kind, C2-T1w's `expr` kinds at 8, 32 and 63 operations a statement, and a chain of unary
conversions (`i2l` and `l2i` in turn, 32 a statement: one node an operation):

| Kind | N 16,384 | N 20,480 | N 24,576 | N 32,768 |
|---|---:|---:|---:|---:|
| int, 8 | 44,406 | 56,633 | 69,398 | fails (recursion), 80,641 |
| int, 32 | 43,580 | | | 87,806 |
| int, 63 | 43,753 | | | |
| long, 8 / 32 / 63 | 36,903 / 36,867 / 37,030 | | | |
| bits, 8 / 32 / 63 | 45,264 / 44,509 / 44,674 | | | |
| cmp, 8 / 32 / 63 | 39,259 / 39,044 / 39,167 | | | |
| unary, 32 | 30,161 | fails | fails | fails |

The unary chain builds at N 16,350 (484 statements) and fails at 17,370 (514), 18,390, 19,444, 20,464 and 24,544:
`maximum recursion depth reached in the code generator`, with counts of 16,170 to 23,266. The limit is the
emitter's `maxRecDepth` (16,384), a depth, not a count: a unary chain is about one level a node. A lone `def` of the
same body fails alike (decision "C2-T1y", the facts: one function's own length). So with the nodes in one function,
N_MAX is 16,384: every kind builds there (at most 45,264), and two kinds fail at 32,768. C2-T1y's form held one
function's steps to √262,144 = 512 by its Q, and so its nodes to about 17,400; a larger Q constant needs N to hold
them.

## 4. Binds grow with the nodes of their function, not its steps

Unary chains and divisor checks spread in one function (`np1-<chains>-<checks>`):

| Shape | s | b | N_f | Σ s × b | P = Σ b × N_f | Count |
|---|---:|---:|---:|---:|---:|---:|
| 240 chains, 250 checks | 494 | 254 | 8,925 | 125,492 | 2,267,010 | **169,593** |
| 420 chains, 60 checks | 484 | 64 | 14,475 | 30,992 | 926,460 | 60,949 |
| 215 chains, 215 checks | 434 | 219 | 7,970 | 95,062 | 1,745,490 | 88,755 |
| 512 divisor checks (the bind end) | 512 | 512 | 1,539 | 262,160 | 788,028 | 60,659 |

The first shape scores 1.054 under Σ s × b at 2^18 with the other constants of section 5, and counts 1.7 times the
target: Σ s × b misses it. The third scores 0.963 under decision "C2-T1y"'s form at its candidates (16,384, 32,768,
262,144): within, at 89 % of the target. Per unit of P = Σ b × N_f, the counts of the shapes of this section and of the stopping
block lie in one band, 0.040 to 0.077 displayed heartbeats a unit: 0.077 the divisor-check chain, 0.075 the first
shape, 0.066 the second, 0.051 the third, 0.065 the stopping block (13,519 / 207,827), 0.064 array loads, 0.054 to
0.049 the M12-T7k loop pattern below, 0.040 divisions. So a bind costs by the size of the function it lies in (the compiled code was not inspected for why).

**P's end** (the long function of a two-function block, the largest size of each kind with P ≤ the target P):

| Kind | P 2^20 = 1,048,576 | P 2^21 = 2,097,152 |
|---|---:|---:|
| divisor checks (s 590) | 79,019 | 152,532 (s 835) |
| unary chains and 250 checks (s 352) | **79,410** | 156,879 (s 474) |
| unary chains and 120 checks (s 361, N_f 8,433) | 71,016 | |
| unary chains and 60 checks (s 540, N_f 16,379) | 72,098 | |
| array loads with `let _ ←` (s 534) | 66,884 | |
| divisions (s 512) | 42,013 | |

So P_MAX is 2^20 (1,048,576).

**The M12-T7k loop pattern** (two additions, a divisor check, a division bind, a copy: 2 of 5 steps in b, live),
one function: at s 780, 44,961 with constant divisors as the generator writes them and 42,840 with a variable
divisor; at s 1,024 (variable), 70,273. At the constants of section 5 these score 1.030, 1.030 and 1.707: the
stopping block's own pattern, at the bound, counts 45 % of the target.

## 5. The four measures at J_MAX 16,384, N_MAX 16,384, Q_MAX 8,388,608, P_MAX 1,048,576

**Shapes at or above the face** J / J_MAX + N / N_MAX + Q / Q_MAX + P / P_MAX = 1 (live chains; the checks spread
unless named):

| Shape | J | N | Q | P | Score | Count |
|---|---:|---:|---:|---:|---:|---:|
| J end: cycle of 128, four steps a member | 1.000 | 0.117 | 0.000 | 0.007 | 1.125 | 76,428 |
| N end in one function (section 3, costliest: bits, 8) | 0.000 | 0.999 | 0.099 | 0.062 | 1.161 | 45,264 |
| Q end (section 2, costliest: long) | 0.000 | 1.061 | 1.000 | 0.066 | 2.127 | 67,939 |
| P end (section 4, costliest: unary chains and 250 checks) | 0.000 | 0.251 | 0.015 | 0.992 | 1.258 | 79,410 |
| Q–P edge: 2,048 steps, checks first / last / spread | 0.000 | 0.497 | 0.500 | 0.496 | 1.494 | 45,574 / 38,716 / 42,497 |
| N–P edge in one function: unary chains, 60 checks | 0.000 | 0.500 | 0.011 | 0.500 | 1.011 | 38,048 |
| N–Q edge in one function: 2,048 plain steps | 0.000 | 0.501 | 0.500 | 0.031 | 1.032 | 32,722 |
| J–Q edge: cycle of 90, one member of 2,048 steps | 0.494 | 0.581 | 0.500 | 0.036 | 1.612 | 69,076 |
| Centroid: cycle of 64, one member of 1,448 steps with 45 checks | 0.250 | 0.408 | 0.250 | 0.272 | 1.181 | 43,259 |

**C2-T1w's family rows** (its "Revised end and family measurements"; sources read only, scored here by this note's
counter): face-J 1.043 (69,541); face-N, N-8params and N-heap 2.059 (90,389, 90,451, 91,636); edge-JN 1.548
(87,348); edge-NQ 1.697 (87,111); centroid 1.335 (81,277); the two-calls rows 1.070 (37,126 to 55,756); J-8params
1.087 (71,551); J-heap 1.070 (79,478). Below the face: face-Q-refined 0.836 (57,836), edge-JQ-refined 0.978 (63,836),
Q-8params 0.996 (64,379), Q-heap 0.994 (64,672). Every count of a shape at or above the face is at most 91,636.

## 6. C2-T1w's census under the four measures

`build/c2t1z/rescore2.py` reads C2-T1w's `census.json` (19,845 block occurrences; n, R, J, N, Q and the longest
function's steps of each, recorded; SHA-256 `27a455b0…`). Q's definition is the census's. P is not recorded; it is
bounded by the longest function's steps times N (b_f ≤ s_f ≤ the longest, Σ N_f = N). That bound puts one block
above 1, the stopping block, whose P is counted by text (section 1).

| Constants (J, N, Q, P) | Highest block | Its score |
|---|---|---:|
| 16,384; 16,384; 2^23; 2^20 | M3-T4a RandomFlow `p.A.m3` (J 3,808, N 2,596, Q 26,761, longest 111) | **0.669** |
| the same | the stopping block | **0.400** |
| one step down: J 8,192 / N 8,192 / Q 2^22 / P 2^19 | RandomFlow | 0.956 / 0.827 / 0.672 / 0.944 |
| two steps down: J and J / J and N / J and P / N and N / N and P / P and P | RandomFlow | 1.602 / 1.124 / 1.176 / 1.181 / 1.102 / 1.493 |
| two steps down: J and Q / N and Q / Q and Q / Q and P | RandomFlow | 0.958 / 0.831 / 0.678 / 0.947 |

The highest of each family: RandomFlow 0.669; M3-T11's merged and scale documents 0.438; the M12 generators 0.400
(the stopping block); the generator's six units 0.123; M2-T3b 0.121; every other family at most 0.072. With each
constant stepped alone, the census stays within down to J 8,192, N 8,192, Q 524,288 and P 524,288. The scores of the
RandomFlow blocks are upper bounds: their P is taken as if every step were a bind.

## Evidence kept out of git

Under `build/c2t1z/`; regenerate by the commands above (the package's `lakefile.toml` names this worktree's `lean/`).

| File | Bytes | SHA-256 |
|---|---:|---|
| `probe.py` (the shapes; `python3 build/c2t1z/probe.py <spec> …`) | 13,529 | `474e3bb2d2f29e93a4c5febd5b1bed7f668442df965fa6ae01a7bdab457c98fe` |
| `count.py` (C2-T1w's, byte-equal) | 1,359 | `38b2c3cc5237fdc677fa5309e80e897635005a963c10e301a0ab12eac2663a77` |
| `probe-header.lean` (C2-T1w's, byte-equal) | 627 | `0fac16249a0f6665497a0a3d547892c9ce19b27299f7e6af046ae87992d31275` |
| `p2.py` (b, N_f and P per function) | 1,227 | `6d0be625b7fc4aa761f97fc823bf7825cd57aba977b1ef8896ed543608f4566d` |
| `rescore2.py` (section 6) | 1,723 | `d0fdba65775acf2e322a674caa6c997f64ad33586927ee2e766b7d2f1c1704f9` |
| `refam2.py` (C2-T1w's family rows, section 5) | 609 | `158e55e0ca94d73a22c0b668b3c0f51097ac001102ba220e668750aa52a2338e` |
| `rescore.py` (the census under Σ s × b, withdrawn by section 4) | 1,892 | `c4424e23aedd758a21036633cc9b9e9e40250bb2cc3325a3f0eef1127105d7e2` |
| `refam.py` (C2-T1w's rows under Σ s × b, withdrawn) | 796 | `bf2356cc763c4c75881206878f8b9ce0cca5e4c99e8e4fbff13495e5729a2e99` |
| `rows.jsonl` (one row a probe: n, R, J, N, Q, Σ s × b, peak, exit) | 20,208 | `32c6a2d5529d42ad58402db6ff70675f3ba8a0b5b49fee55d1a8bda28d9fa136` |
| `p2.jsonl` (P of the rows of sections 4 and 5) | 1,529 | `9961a1011af5cfdc9741dd0e17c946073777583143b114ba1e4c280052bbc744` |
| `rescore2.out` (section 6's output) | 2,253 | `f5666e3e7f00c303e751726f9f18371ee97ae6a14db4c5c6b46cf8e03260cb7f` |

Each probe's source and log are `<name>.lean` and `<name>.log` (69 sources, 18 KB to 569 KB;
11.2 MB with the logs); the package's build products are under `pkg/.lake`.
