# C2-T1za: what a `mutual` block's functions carry (measurements for decision "C2-T1za")

2026-11-21; architect; branch `C2-T1za` from `1134ab82e`. Lane L, cores 8 to 11 (the container's cpuset), container
16 GB, pinned Lean 4.34.1. No gate, deep run or timed run beside. Read on branch `C2-T1w` at `a48d4d6e0` (its review,
round 1, finding F3) and its raw files under `wt/C2-T1w/build/`, read only; what this note needed from there is copied
into this worktree's `build/` first (the install's `lib/`, the RandomFlow classes). Every probe and output is under
`build/probe/` and `build/c2t1za/` of this worktree, not committed ("Evidence kept out of git", below).

**The counter is C2-T1w's.** `build/probe/head.lean` is byte-equal to the first 23 lines of C2-T1w's
`build/c2t1w/z-family/join-P.lean` (its elaboration wrapper and its `Lean.compileDeclsRef` reading); the probe
package takes `Types.lean`, `Consts.lean` and `lean-toolchain` of C2-T1w's `z-family/pkg`, and its `lakefile.toml`
names this worktree's `lean/`. Each probe is built by `build/probe/b.sh <file>`: the file becomes the package's
`Funs.lean`, built with `bash scripts/lake.sh -C build/probe/pkg build Funs`, no option changed (the emitter's own
`maxRecDepth 16384` stands). A count is the largest displayed reading of the block's command, elaboration or any
compiler branch; the target is 100,000, half the default count. **Calibration:** C2-T1w's `join-P.lean` counts
19,402 (elaboration) and **68,553**, both equal to its recorded row.

**The text counter.** `build/c2t1za/sigcount.py` takes the review's `tools/count.py` (byte-equal to
`git show C2-T1w:tests/fixtures/review/C2-T1w/tools/count.py`) for n, R, J, N, Q and P as C2-T1w counts them, and adds
for each function of a block: a, its parameters (the binders of its `def` line); w, its result's components (the
top-level `×` of the `JResult` argument, plus one); S, the tokens (count.py's `TOK`) of its signature, the binders'
names and types and the result type; and the tokens of its binding patterns (the left side of `let … ←` and
`let … :=`). The five-measure form of the decision: N counted whole (count.py's N plus S plus the patterns, each
function), P = Σ b_f × N_f with that N_f, and A = Σ_f a_f × max(a_f, w_f); constants J_MAX 16,384, N_MAX 16,384,
Q_MAX 8,388,608, P_MAX 1,048,576 and A_MAX 131,072.

## 1. The reviewer's model, taken apart

`Live138x28` (the review's part 6; its `Funs.lean` from `wt/C2-T1w/build/c2-t1w-review.zKvCxF/live/`, the `mutual`
command behind the counter): 29 functions, each with 142 parameters and a result of 139 components.

| Probe | Count |
|---|---:|
| the model as written | fails at elaboration (200,802; `timeout at whnf`) |
| without loop0's 138 `let vN := iadd vN 1#32` | **102,496** |
| without loop0's `t1`, `t2` and `acc` lines | fails (200,792; `timeout at isDefEq`) |
| without both | 101,389 |
| a ring of 29 functions of the same parameters and width, one let a branch (`gen.py a=141 w=140 n=29 c=2`) | 101,978 |

So the block's cost lies in what its functions carry, and the 138 lets that change carried variables double it.

## 2. Why: the parameters that a block passes changed

Lean's `partial_fixpoint` (pinned source, `Lean/Elab/PreDefinition/PartialFixpoint/Main.lean`, `partialFixpoint`)
takes out the parameters that every call of the block passes unchanged (`getFixedParamPerms`, `instantiateLambda …
fixedArgs`) and packs the rest, the varying ones, into the type of the fixed point (`PProdN.pack` of the functions'
types; each recursive call keeps `pickVarying` of its arguments). A let that changes a variable before a call makes
that parameter varying in the whole block, and every function of the block then carries it.

Probes (`gen3.py`: f0 changes every parameter by a let, the other functions pass them on; `gen4.py`: the same f0 and
f1, the other functions one parameter):

| Shape (141 parameters) | n = 2 | n = 8 | n = 16 | n = 29 |
|---|---:|---:|---:|---:|
| every function carries them, the lets' cost (`gen3.py`, width 140) | 14,142 | 40,356 | | > 115,000 (the build fails) |
| the same at width 1 (`v2`, `v3`, `v8`, `v9`) | | 39,413 | 79,729 | |
| two functions carry them, the others one parameter (`gen4.py`) | | 2,332 | | 2,370 |

The cost follows the functions that carry the varying parameters, not the lets or the number of functions. Lean's
profiler (`set_option profiler true`) on the n = 8 pair puts it in the kernel's type checking (2.17 s against 51.8 ms)
and in the module's serialization (680 ms against 18.3 ms): the checked term itself grows.

## 3. One function: quadratic in its parameters

| Shape | n | a | w | Count | Per function | Per a² |
|---|---:|---:|---:|---:|---:|---:|
| ring, parameters fixed but nine (`gen.py`) | 8 | 8 / 64 / 128 / 256 | 1 | 1,571 / 5,982 / 17,051 / 59,403 | 196 / 748 / 2,131 / 7,425 | – / 0.18 / 0.13 / 0.11 |
| ring, every parameter varying (`gen5.py`, `gen7.py`) | 8 | 65 | 1 | 17,660 | 2,207 | 0.52 |
| the same | 8 | 129 | 1 | 56,249 | 7,031 | 0.42 |
| the same, result of 129 components | 8 | 130 | 129 | 79,607 | 9,951 | 0.59 |
| the same, `JLong` parameters | 8 | 129 | 1 | 56,252 | 7,032 | 0.42 |
| the same, parameters of an 8-deep array type | 8 | 129 | 1 | 65,743 | 8,218 | 0.49 |

So a function costs about 0.42 a² + 0.175 a × w where its parameters are varying, about 0.11 a² where they are fixed; a
parameter's type adds about linearly (an 8-deep array type, 9 tokens, 17 to 25 %). Extra calls add little: four
branches against two, at 128 fixed parameters, 19,529 against 17,051.

**Against the body** (`gen6.py`, two functions, every parameter varying):

| Shape | a = 3 | a = 142 | Extra a unit |
|---|---:|---:|---:|
| 500 divisor checks in one function | 54,317 | 82,496 (17,514 without them) | 0.156 a bind × parameter |
| 1,500 live pure lets in one function | 6,471 (340 without them) | 28,527 (17,514 without them) | 0.023 a let × parameter |

A bind × parameter costs P's own rate once N_f counts the signature (two tokens a parameter, 0.077 a unit of P).

## 4. N and P counted whole: the four ends

Counting the signature and the binding patterns grows N and P of every block and never lowers them.
- **J:** the cycle builder's member gains four tokens (its one parameter, its type, its result type, the bound name);
  J and the end's count (76,468 at 16,384) do not change.
- **N:** a statement gains its pattern (one token), a function its signature. A kind at the new 16,384 is shorter
  than C2-T1z's at the old 16,384, so it builds within 45,264. The unary chain fails at the old 17,370 (about 17,900
  new), between 16,384 and 32,768: the next power fails.
- **Q** counts steps and does not change.
- **P:** divisor checks (`let _ ← _root_.Java.checkDivisor p0` gains `_`, a third of its N_f), measured again
  (`gen6.py a=2 b=510` and `b=722`): P 1,061,982 (1.013) counts **56,324**; P 2,115,622 (2.018) counts **107,376**. The
  unary chains with 250 checks gain a token a statement (about a twelfth of N_f): at the new 2^20 within 79,410, at
  2^21 about 145,000 by C2-T1z's two counts, over the target. So P_MAX stays 2^20.
- The rows of C2-T1z's and C2-T1w's families lie at or above the new face (their N and P grow, A adds) and stand as
  measured.

## 5. A's end

Rings of n functions, every parameter varying (`gen7.py`; a counts every binder, the step counter `i` with them):

| Probe | n | a | w | A share | Score | Count |
|---|---:|---:|---:|---:|---:|---:|
| K2 | 2 | 257 | 1 | 1.008 | 1.166 | 51,831 |
| K3 | 4 | 182 | 1 | 1.011 | 1.194 | 52,339 |
| K1 | 8 | 129 | 1 | 1.016 | 1.252 | 56,249 |
| K8 (`JLong`) | 8 | 129 | 1 | 1.016 | 1.252 | 56,252 |
| K5 (8-deep arrays) | 8 | 129 | 1 | 1.016 | 1.775 | 65,743 |
| K4 | 8 | 130 | 129 | 1.031 | 1.398 | 79,607 |
| K6 | 32 | 65 | 1 | 1.031 | 1.536 | 80,532 |
| L2 | 2 | 363 | 1 | 2.011 | 2.237 | 99,434 |
| L3 | 4 | 257 | 1 | 2.016 | 2.275 | 98,978 |
| L1 | 16 | 129 | 1 | 2.031 | 2.485 | **116,902** |
| L4 | 16 | 130 | 129 | 2.063 | 2.778 | **164,064** |

At 2^17 every kind builds within the target, at most 80,532; at 2^18 two kinds count 116,902 and 164,064. So A_MAX is
2^17 = 131,072. A unit counts 0.392 (K2) to 0.596 (K6) displayed heartbeats on these kinds at 2^17.

## 6. The family on the five-measure face

**F3's family** through the real pipeline (`build/c2t1za/live.sh <L> <K> <mode>`: the review's `tools/gen_live.py`,
javac, then C2-T1w's install, copied, for `extract`, `check` and `lean`), K the first at or above the face:

| Program | Score | Count | Program | Score | Count |
|---|---:|---:|---|---:|---:|
| L 138, K 4, rw | 1.070 | 43,962 | L 100, K 8, rwn | 1.028 | 39,945 |
| L 138, K 3, rw | 0.869 | 36,766 | L 100, K 8, r | 1.014 | 14,090 |
| L 138, K 4, rwn | 1.006 | 39,093 | L 64, K 16, rw | 1.049 | 43,001 |
| L 138, K 5, r | 1.164 | 15,400 | L 64, K 18, rwn | 1.072 | 44,421 |
| L 138, K 4, r | 0.970 | 12,810 | L 64, K 18, r | 1.093 | 20,983 |
| L 100, K 8, rw | 1.107 | 44,097 | | | |

The `r` programs (the locals read, few changed, so most parameters fixed) count a third of the others at the face: a
fixed parameter is counted at a varying one's cost.

**A's edges** (`gen8.py` for J, `gen7.py` with 8-deep arrays for N, `gen6.py` for Q and P; every parameter varying):

| Edge | Shares (J, N, Q, P, A) | Score | Count |
|---|---|---:|---:|
| A–J, 56 functions of 25 parameters, two calls each | 0.379, 0.433, 0, 0.034, 0.267 | 1.113 | 57,417 |
| the same, 64 functions | 0.496, 0.494, 0, 0.038, 0.305 | 1.334 | 70,556 |
| A–J, 48 functions of 41 | 0.278, 0.561, 0.001, 0.043, 0.616 | 1.499 | 80,016 |
| A–N, 5 functions of 129 8-deep arrays | 0.002, 0.459, 0.002, 0.021, 0.635 | 1.119 | 41,090 |
| A–Q, 181 parameters, 1,000 live pure lets | 0, 0.406, 0.167, 0.019, 0.500 | 1.093 | 35,128 |
| the same, 1,400 lets | 0, 0.528, 0.299, 0.025, 0.500 | 1.352 | 38,610 |
| A–P, 181 parameters, 220 divisor checks | 0, 0.155, 0.019, 0.422, 0.500 | 1.097 | 45,603 |
| the same, 300 checks | 0, 0.174, 0.028, 0.666, 0.500 | 1.368 | 56,573 |
| A–P–Q, 129 parameters, 110 checks, 600 lets | 0, 0.282, 0.085, 0.457, 0.254 | 1.078 | 31,763 |
| the same, 200 checks, 900 lets | 0, 0.396, 0.181, 1.179, 0.254 | 2.010 | 54,226 |

Every shape builds and counts at most 80,016; no constant steps down.

**The review's part 6** (its three models, read only): `Live138x28` 5.971 (A 4.461, N 1.340), its Kotlin twin 5.971,
`Live100x42` 5.286 (A 3.548, N 1.444). Each is above the bound.

**Call cycles of many parameters** (`gen9.py`: the cycle builder's member, the first parameter changed, the others
passed on, so fixed): 80 members of 20 parameters score 0.567 under the four measures and **1.034** under the five,
and count 32,532; 60 of 40, 0.430 and **1.485**, 29,052; 30 of 20, 0.296. The cycle builder at 32 members (`gen9.py m=32 a=1`, so
`review/M12-T5b`'s thirty): 0.094 under the four measures (C2-T1w's recorded 0.0937), 0.104 under the five.

## 7. C2-T1w's census, read again

Every occurrence of `build/c2t1w/resumed/census.json` (19,845) is counted again from its text:
- **2,075 saved models**, 361 files read in place under `wt/C2-T1w` (`build/c2t1za/saved-paths.txt`; the mixed block
  from its `Funs.plain`, the text without the counter): `python3 build/c2t1za/sigcount.py files
  build/c2t1za/saved-paths.txt > build/c2t1za/saved-sig.jsonl`;
- **the four RandomFlow ranges**, 12,200 documents, checked and emitted by C2-T1w's install as its `Replay` does
  (`build/c2t1za/SigFlow.java`, compiled with `javac -cp 'build/c2t1za/flowclasses:build/c2t1za/lib/*' -d
  build/c2t1za/classes`): `java -Xss64m -Xmx4g -cp 'build/c2t1za/classes:build/c2t1za/flowclasses:build/c2t1za/lib/*'
  achates.emit.SigFlow | python3 build/c2t1za/sigcount.py stream > build/c2t1za/flow-sig.jsonl` (78 s), 17,770 blocks.
- The n, R, J, N and Q of every occurrence equal the recorded ones (0 missing, 0 different).

`python3 build/c2t1za/census5.py`:

| Reading | Highest block | Score |
|---|---|---:|
| the four measures, P counted exactly | RandomFlow `flow:633:9:true`, `a.m5` | 0.535 |
| **the five measures** | the same (J 4,920, N 3,697, Q 13,666, P 67,680, A 1,211) | **0.601** |
| the stopping block of C2-T1w's census (`review.T7k.mixed.loop0`) | N 3,434, P 257,900, A 162 | 0.491 |
| one step down of J (8,192) | RandomFlow `flow:592:9:false`, `a.m3` | 0.909 |
| one step down of N (8,192) | `flow:633:9:true` | 0.827 |
| one step down of Q (4,194,304) | `flow:633:9:true` | 0.603 |
| one step down of P (524,288) | the mixed block | 0.737 |
| one step down of A (65,536) | `flow:633:9:true` | 0.611 |

The census's functions carry at most 15 parameters and 11 result components; A is at most 1,411 (1.1 % of A_MAX).
The counting of the whole text grows a block's N at most 1.84 times. Ten blocks lie above 0.5. Two steps down put a
block above 1 only on J twice (1.555), J and N (1.127), N twice (1.278) or P twice (1.228).

## Evidence kept out of git

Under this worktree's `build/`; regenerate by the commands above. The probes' sources and logs are
`build/probe/<name>.lean` and `.log` (20 MB with the package); `build/c2t1za/` holds the copied install (`lib/`,
73 MB), the RandomFlow classes and the F3 programs' packages (`live/`).

| File | Bytes | SHA-256 |
|---|---:|---|
| `probe/head.lean` (C2-T1w's counter, byte-equal) | 743 | `474a9dd6ef7ffe91e6df618f055c8afb469841b4049d1e5ea75a5149689b4c3c` |
| `probe/b.sh` (one build, the largest readings) | 683 | `9cc556e83e0c4a8c6fd9f3f15dbcebcf1428851dcb3e4a74801167e0ed22a29a` |
| `probe/gen.py` | 1,699 | `fd0273eaeaf8f87d1c58f82f8d2ddfa58c5fca063fb2d710f91ddf02b0d8b02e` |
| `probe/gen2.py` | 1,796 | `5c7323f4b655be0a8a8421124c13971a64a004c7f3eda8684f54694ba6640533` |
| `probe/gen3.py` | 1,893 | `c63ae248f6261c5f6ef5c73f03790e6247d06628114374c66702e1e0688cafd4` |
| `probe/gen4.py` | 1,654 | `5ad05b62a3a09865293d4bfe32d6cfec91c5e80c8a16f2eec240b2b7ca361b1e` |
| `probe/gen5.py` | 1,492 | `b370c15a8d66d8f8a92462c0ad338ea71800003a9d834e3300dc36899d546acd` |
| `probe/gen6.py` | 1,539 | `65a786caa4f6256ff431351a3aae14332ce396e8a24b494f0c0205fdbdd6e845` |
| `probe/gen7.py` | 1,712 | `490c77f164027b6393e22ee0694d80cdb3050eeeacd1e1038a88fa1970efcb67` |
| `probe/gen8.py` | 1,511 | `350ffabea4dae5a0022a33cccf24464b6399a6592ab4e2f157aa9960ef2ec751` |
| `probe/results.txt` (every build: rc, readings) | 5,456 | `39b94b072616a8b2cfc6965a8765405ebdbd4250d26864d9876fe58172247e0b` |
| `probe/probes-sig.jsonl`, `probe/edge-scores.txt` (sections 5 and 6) | 4,230; 245 | `4d155a8a…`; `36c367ec…` |
| `rs/count.py` (the review's, byte-equal) | 3,239 | `dadc580d9e59862841f8e7c2932c07239a6ce5ba4902e200009fd2793c4efa30` |
| `rs/gen_live.py` (the review's, byte-equal) | 1,489 | `7906811d204fa180e24d05d460134203c2abfb8b2e49aeee8e83335d6122dd20` |
| `c2t1za/sigcount.py` | 3,871 | `3fd9c08dcc803dca102d64f594ea2226457de25864a815a8dbbe1ce4741f23cb` |
| `c2t1za/SigFlow.java` | 1,306 | `e611461a32cc0b87e41d040dd9311ceec472ccef4c6622877553aaba14e60caa` |
| `c2t1za/census5.py` | 1,542 | `e9a8c971e66dd1e3aceae6bae4be58d0666ff8f3badaa99a0425be453999ebdc` |
| `c2t1za/live.sh` | 1,689 | `0ec5825ad331bc49f2e5c121c49d90bcd4382799ff3ad33606594c08f6f37442` |
| `c2t1za/live-scan.txt` (the F3 family's scan of K) | 3,975 | `5c18c6e156a5504659fee8ad51803e72977d904a594367835461b33a0f1ecb74` |
| `c2t1za/saved-paths.txt` | 39,911 | `ff5ed1d1d7cef8cc45aa574030250eb0a378ddb8d86c4c92b57e621d342beae8` |
| `c2t1za/saved-sig.jsonl` (2,075 blocks) | 688,416 | `6d97cb5fac4a8b8278ae7f119521acafc9892566a4bff2fdb44a4dc295bfd996` |
| `c2t1za/flow-sig.jsonl` (17,770 blocks) | 4,242,287 | `4a0337c56a70c18b93cb7900fc325dc190e9b6f64b6a0a9b98f4d6cbf038c815` |
