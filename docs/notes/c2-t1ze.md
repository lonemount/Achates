# C2-T1ze: C2-T1n's remaining validation family, by real shapes (measurements for decision "C2-T1ze")

C2-T1n stopped for the architect at `8172e4970` (branch `C2-T1n`, not merged; `docs/notes/c2-t1n.md` there, "Architect
stop at the parameter-heavy cycle's face"): a cycle of 16 methods of 31 parameters scores 8,380,672 of 8,388,608 at the
validation's bound and its staged two-direction body counts 100,683. This note reads the real shape of every kind of the
family still open (a scan of the four libraries, M12-T5ca's method), then measures the counts that place the bound.

## 1. The setup

- **C2-T1n at `8172e4970`**, its tree clean: `git archive 8172e4970 lean bin` into `build/t1n/`, its built tree
  (`wt/C2-T1n/lean/.lake`) and its install (`wt/C2-T1n/frontend/cli/build/install`, no source of `frontend`,
  `generator` or `build-logic` newer than its stamp) copied read only, so `build/t1n` has a checkout's shape.
  `scripts/lake.sh --root build/t1n -C build/t1n/lean build --no-build AchatesProof.Tv.Tactic AchatesProof.Tv.Walk`:
  all 251 targets up to date. Nothing was written in `wt/C2-T1n`.
- **A probe** (`docs/notes/c2-t1ze/probe.py make`): the source (`gen_cycle.py`, or `review/C2-T1w`'s
  `tools/gen_live.py` read only), `javac -g`, then `build/t1n/bin/achates` `extract` (every method an entry), `check`
  (every method `ACCEPTED`) and `lean --lean-dir=build/t1n/lean`; the reviewer's counter (`tools/count.py`, read only)
  and the validation's numerator.
- **Production** (`probe.py measure`): C2-T1n's `measure-production.py` (copied as it is, `d2ed6dea…`) wraps each emitted
  `achates_tv_` command and theorem in `measure_tv` (`withHeartbeats`, `Elab.async` off) and checks that no member's
  `eq_def` is in the environment. "Production" is the largest displayed count, in thousands.
- **Staged** (`staged.py`): C2-T1n's `MeasureBoth.lean` for `Params16_31` (read only), regenerated for the probe's
  members: every first-match selection, helper scope and helper order and the block's stages as commands, then
  `Walk.buildTyped` of `m0` and a synchronous `mkAuxLemma` check (its "Reproduction of the parameter-heavy cycle").
  "Staged" is that body's count, which excludes the theorem's signature, assumption words and outer tactic.
- **Calibration**: `ncycle` at 49 (C2-T1n's package): production 99,626 (C2-T1n's 99,745). The 31-parameter ring
  (`gen_cycle.py ring`: C2-T1n's measures, N 1,760, A 15,376, 0.9991): staged 98,376 (C2-T1n's 100,683). `qloop` at 384
  (its package): production 57,897 (C2-T1n's checked 51,440).
- Lane L, cores 8 to 11 (`taskset`), this container 16 GB; no gate, no timed run.

## 2. The kinds still open, and their real shapes

C2-T1n's family at its stop: passed at the face `qloop` 384, the loop of copies 622, `aloop` 84, `mix` 120 and
`ncycle`'s 16 methods at 49 additions. Open:
- **the call cycle that its parameters bring to the face** (the stop: 16 methods of 31 parameters);
- **F3's loops** (`rw`, `rwn` and `r`: a loop whose functions carry many locals). C2-T1n's `Live138_rw`, `Live100_rwn` and
  `Live64_r` are the faces at N_TV 4,096; read at 2,048 (their measures) they lie above it (1.49, 1.47, 1.30). A loop
  without a join is one function, not a `mutual` block, and no block bound reads it;
- **the note's cycle builder** at 10, 20, 30 and 32 methods (a ring by its members), inside the bound.

**The scan** (`docs/notes/c2-t1ze/scan-cycles-and-carried.py`, extending C2-T1zd's; the four libraries and checksums of
`docs/notes/c2-t1zd.md`, section 5; 11 s):

```sh
L=frontend/cli/build/install/achates/lib
python3 -I docs/notes/c2-t1ze/scan-cycles-and-carried.py --rows=build/t1ze/rows.tsv $L/kotlinx-coroutines-core-jvm-1.8.0.jar \
  $L/ecj-3.46.100.jar $L/kotlin-stdlib-2.4.20.jar $L/kotlin-compiler-embeddable-2.4.20.jar > docs/notes/c2-t1ze/scan-output.txt
python3 -I docs/notes/c2-t1ze/read-rows.py build/t1ze/rows.tsv > docs/notes/c2-t1ze/readings.txt
```

`scan-output.txt` is 15,185 bytes (`992c0cb1d9e9840f…`); the rows, 6,925,429 bytes (`806eb2b1fc5ead31…`), are kept out of
git. All readings are upper readings: an edge is each call that the lifter's single-target rule gives among the jar's
classes (L19, L33, L34; exact or by class hierarchy), every other refusal is ignored (externals, the checker's rules), a
loop's every function carries every local slot its region names, and its functions are the region's merges.

| Kind | Real shape (241,111 methods) | The family's shape at the stop |
|---|---|---|
| call cycle | 366 cycles of two or more methods; 336 within the bound today: at most **12 methods, 14 parameters a method, 61 in all**, A 504, N~ 1,669; every cycle at most 14 a method, a method calling only itself 11. The highest within reach 0.989 by their bodies (`KotlinLikeDumper`, 8 methods, 39 parameters in all) | 16 methods of 31, 496 in all: 2.2 and 8.1 times |
| carried locals | 35,438 loop regions, 14,847 with two or more functions; at most 59 slots in any region; within the bound today at most **48**, within at A_TV 32,768 or 16,384 at most **41** (`FindVisibleWrites.visitEdge`, 4 functions); the two above 48 (51 and 59 slots) have 18 and 38 functions and score 3.2 and 12.1 | 141, 103 and 67 parameters a function |
| members | within the bound at most 12; 2 cycles of 17 to 32 and 11 of more, all above it | the builder's rings of 10 to 32 (the envelope's 32 holds the census's 13, 19 and 30) |

**The census per block** (`docs/notes/c2-t1ze/census-blocks.py tests/fixtures/expected lean/ProofRegression/Models`):
the goldens' and proof regression's 387 blocks carry at most 10 parameters or result components a function; 57 hold a
method, at most 4 methods and 9 parameters in all; the highest score is 0.335 today, 0.371 at A_TV 16,384 and 0.411 at
8,192. C2-T1za's census (`docs/notes/c2-t1za.md`, section 7): at most 15 parameters and 11 components a function, A at
most 1,411. The product generator's cycles are `r0`, `pa` and `pb` (`FlowGenerator.recursive`: two parameters each).

## 3. Call cycles: what the count grows with

`docs/notes/c2-t1ze/probes.txt` (`table.py`) has every probe's measures and counts. The cycles (`gen_cycle.py <members>
<parameters> <body> <size>`; scores at N_TV 2,048, today's A_TV 131,072 and A_TV 16,384):

| Probe | In all | Score today / at 16,384 | Production | Staged |
|---|---:|---|---:|---:|
| 12 of 5, plain statements, 25 a method | 60 | 0.957 / 0.973 | 94,512 | 37,068 |
| 12 of 5, plain statements, 26 | 60 | 0.987 / 1.003 | 95,032 | — |
| 16 of 4, chain, 47 additions | 64 | 0.986 / 0.9997 | 99,111 | 38,085 |
| 4 of 16, plain statements, 81 | 64 | 0.943 / 0.998 | 135,753 | 33,112 |
| 16 of 8, chain, 38 | 128 | 0.945 / 0.999 | 126,239 | 43,712 |
| 8 of 16, plain statements, 30 | 128 | 0.879 / 0.988 | — | 40,537 |
| 16 of 15, ring | 240 | 0.531 / 0.724 | 179,868 (the `stmts 0` form) | 49,997 |
| 16 of 19, ring | 304 | 0.642 / 0.951 | 200,060, timeout (the `stmts 0` form) | 60,757 |
| 16 of 31, ring (the stop) | 496 | 0.999 / 1.820 | C2-T1n: 200,013, timeout | 98,376 |

- **The production theorem still reads the document by its legacy lookup** (C2-T1n's stop: its full document,
  helper-order and reached-forward schedules are open). For a cycle that lookup costs 57,000 to 103,000 above the staged
  body, more with the methods' parameters: the ring of 16 methods of 15 counts 179,868 within the five-measure bound. For the
  one-method loop `qloop` it costs 6,457.
- **The staged body grows with the parameters the cycle carries**: 49,997, 60,757 and 98,376 for 240, 304 and 496 in all.
  At the face by their bodies, cycles within 16 parameters a method and 128 in all count 33,112 to 43,712.
- **So parameters bring a cycle to 100,000 only near the stop's 496 in all**, eight times what any real cycle carries.

## 4. F3's loops: A's weight

`gen_live.py <L> <K> <mode>` (L locals, so L + 3 parameters a function: the locals, `n`, `i` and `acc`; K if/else
statements, K + 1 functions). Production counts; each face is the largest K within, and K + 1 lies above:

| Parameters a function | Today (A_TV 131,072) | A_TV 32,768 | A_TV 16,384 |
|---:|---|---|---|
| 32 (L 29) | — | `rw` K 6: 80,461 | `rw` K 4: 67,992; `rwn` K 5: 70,448; `r` K 6: 66,754 |
| 48 (L 45) | — | `rw` K 3: **100,665**; `rwn` K 3: 94,602 | `rw` K 2: 87,749; `rwn` K 2: 82,368; `r` K 2: 70,432 |
| 61 (L 58) | — | — | `rw` K 1: **102,413**; `rwn` K 1: 95,620; `r` K 1: 80,093 |
| 64 (L 61) | `rw` K 2: **131,992**; `rwn` K 3: **144,440**; `r` K 4: **135,491** | — | — |

- At today's constants A's share at the face is 0.09 to 0.16, but the faces count 131,992 to 144,440: the validation's
  walk pays for each parameter a function carries several times what A's weight gives it. The weight was the checker's
  (A_MAX, set by the model's build at half the default count, decision "C2-T1za"), not the validation's.
- For a document of two methods production is within about 6,000 of the staged body (`qloop`), so these counts are the
  walk's.

## 5. The validation's bound at A_TV 16,384, and its three limits

In integers `512 J + 4,096 N + Q + 8 P + 512 A <= 8,388,608`; a function of a block at most 48 parameters and 48 result
components; the methods of a block at most 16 parameters each and 128 in all.
- **The closed kinds' faces**: `qloop` 384 (unchanged, 8,381,629), `aloop` 84 (unchanged), the loop of copies 621 (622
  above: 8,401,045), `mix` 119 (120 above: 8,431,389), `ncycle` 48 (49 above: 8,395,008). Each moves at most one step
  down its own kind, whose count grows with its size, so its record at the old face bounds it.
- **The families**: the goldens and proof regression per block at most 0.371; by the families' maxima (C2-T1zd's
  reading, A at most 1,411) the seven libraries 0.422 and the six generator units 0.965; `review/M12-T5b`'s thirty and the
  envelope's 32-member ring add 0.002. Every census function carries at most 15 parameters and 11 components; the census's
  cycles carry at most 4 methods and 9 parameters in all (goldens and proof regression), 30 (`review/M12-T5b`), 32 (the
  envelope's ring), 4 (`pa` and `pb`); the seven libraries' 8 blocks hold at most 2 functions of at most 15. All within.
- **Real code** (the scan's upper readings): of the 14,847 loop blocks, 14,643 lie within today and 14,516 at 16,384,
  127 fewer (62 at 32,768, 236 at 8,192); none is cut by the width limit, since none within at 16,384 carries more than
  41. Of the 336 cycles within today, one lies above at 16,384; none is cut by the two cycle limits.
- **At A_TV 8,192** the six units' maxima reach 1.051.

## 6. Every probe, against the envelope and real shapes

Within the envelope (at most 32 functions, 800 statements and 140 locals a method), all of them. **Above real shapes,
by my error against the brief's rule** (every input within real shapes): the parameter rings of 16 methods of 15, 19
and 31 (240 to 496 in all, against 61), the cycle of 2 methods of 32 parameters (`c2p32st100` and `101`, emitted, never
measured), and F3's loops at 61 and 64 parameters a function (`f58*`, `f61*`, against 59 slots in any real region).
Their counts are used only as the record of where the count passes 100,000 (the stop's growth, the width limit). None
is a shape of C2-T1n's family, and C2-T1n builds none of them.

**Evidence kept out of git**: `build/t1n` (668 MB, C2-T1n's library and install), `build/t1ze/probes` (74 MB, every
probe's package and logs), `build/t1ze/rows.tsv`. The note's scripts are under `docs/notes/c2-t1ze/`: `gen_cycle.py`,
`probe.py`, `measure-production.py` (C2-T1n's, as it is), `staged.py`, `face.py`, `table.py`, `census-blocks.py`,
`scan-cycles-and-carried.py`, `read-rows.py`.
