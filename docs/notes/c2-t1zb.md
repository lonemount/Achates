# C2-T1zb: the size envelope and the validation's long-loop proof (counts for decision "C2-T1zb")

Architect, 2026-11-22, branch `C2-T1zb` from `5218e9c4e` (`Merge C2-T1w`), lane L (cores 8 to 11), this container 16 GB.
Nothing was measured: no probe, package build, census or generator ran. Every number below is read from a record
(the file and section named beside it) or computed from those numbers by the arithmetic shown. The person's words and
the operator's answer are decision "C2-T1zb"'s facts.

## 1. The envelope's sources

**Per method: the operator's count** over 241,111 methods of four libraries (kotlinx-coroutines-core-jvm 1.8.0, ecj
3.46.100, kotlin-stdlib 2.4.20, kotlin-compiler-embeddable 2.4.20; the same libraries as `docs/notes/m12-t5ca.md`'s
scan): at most 138 local slots in one method, 99.99 % of methods at most about 730 statements, at most 64 divisions
(decision "C2-T1za", the facts; `docs/notes/m12-t5b.md`, lines 13 to 15: "about 800 statements, 140 locals, 64
divisions").

**Per block: C2-T1w's recorded census** (`docs/notes/c2-t1w.md`, "Census at its end after C2-T1y", its table; counts
under decision "C2-T1y"'s token rule; `docs/notes/c2-t1za.md`, section 7, for the whole-text counting):

| Family | Blocks | max n | max R | max J | max N | max Q | max S | R / n at the max |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Seven libraries (812 accepted methods: 121, 215, 32, 9, 10, 186, 239) | 8 | 2 | 4 | 8 | 330 | 2,554 | 68 | 2.0 |
| Goldens and proof regression | 387 | 13 | 33 | 325 | 448 | 9,029 | 97 | 2.5 |
| Generator seed 20261116, 50, six units | 525 | 19 | 52 | 988 | 711 | 4,314 | 144 | 2.7 |
| M3-T11 merged and scale documents | 309 | 30 | 94 | 2,730 | 2,358 | 15,391 | — | 3.1 |
| M3-T4a four RandomFlow ranges | 17,770 | 41 | 129 | 5,289 | 2,925 | 26,761 | — | 3.1 |

(max S from the census's first table, "Census completed up to the stop", for the first three rows.) The whole-text
counting of decision "C2-T1za" grows a block's N at most 1.84 times (`docs/notes/c2-t1za.md`, section 7), so the
libraries' N is at most 607 and the goldens' 824. The census's functions carry at most 15 parameters and 11 result
components, and its A is at most 1,411. The libraries' density is 330 / 68 = 4.9 tokens a statement under the old rule,
at most 9.0 under the whole text; the goldens' 448 / 97 = 4.6 (8.5), the six units' 711 / 144 = 4.9 (9.1).

## 2. The envelope in the five measures

A block within the envelope (at most 32 functions, at most about 4 references a function, about 800 statements and
8,000 tokens in all, 140 parameters a function, 64 divisions) reaches at most: J = 32 x 128 = 4,096; N about 8,000;
Q = 800^2 = 640,000 (all its statements in one function); P up to 800 binds x 8,000 tokens; A up to 32 x 140^2 =
627,200. At decision "C2-T1za"'s constants (`J/16,384 + N/16,384 + Q/8,388,608 + P/1,048,576 + A/131,072`):

| The envelope's corner, J, N and Q only | Score |
|---|---:|
| at C2-T1za's constants | 0.815 |
| J at 8,192 (one step) | 1.065 |
| N at 8,192 (one step) | 1.303 |

P and A alone carry the corner past 1 at any constants of this form (P up to 6.1 x P_MAX, A up to 4.8 x A_MAX): the
face already passes through the envelope there. Measured shapes on the face that lie within the envelope
(`tests/fixtures/review/C2-T1w/expected/ends.tsv`; `docs/reviews/C2-T1w.md`, F3's table): `aloop` at 136 array loads,
`mix` at 223 statements (about 37 divisions); F3's loop over 138 locals from 4 branches (`rw`, `rwn`), over 100 from 8,
over 64 from 16.

The ten ends of the checker's bound (`ends.tsv`, the largest size accepted, then one past), against the envelope:

| Kind | Size | Within the envelope? |
|---|---|---|
| `jcycle` | a cycle of 117 / 118 methods | no: more than 32 functions |
| `ncycle` | 16 methods, each a chain of 451 additions | no: about 15,000 tokens in the block |
| `qloop` | 1,817 / 1,818 pure steps in one loop | no: more than 800 statements |
| `ploop` | 194 / 195 divisions | no: more than 64 divisions |
| `aloop` | 136 / 137 array loads | yes |
| `mix` | 223 / 224 mixed statements | yes |
| `bigexpr` | 101 / 102 divisions of 12-operation dividends | no: more than 64 divisions |
| `jedge` | 60 methods, 11 / 12 divisions each | no: more than 32 functions |
| `acycle` | 2 methods of 243 / 244 parameters | no: more than 140 parameters |
| `wloop` | 40 + 135 / 136 locals | no: more than 140 locals |

## 3. The validation's bound at N_TV = 4,096

The other four constants are the checker's. In integers: `512 J + 2,048 N + Q + 8 P + 64 A <= 8,388,608`.

- **The long loop** (`gen_end.py qloop`, its counts J = 6, N = 5s + 65, Q = (s + 7)^2 + 4, P = 25s + 241, A = 32:
  `docs/notes/c2-t1n.md` on branch `C2-T1n`, "Architect stop"): within at s = 737 (0.99993), above at 738 (1.00135); at
  730, 0.990. The two failing proofs, 1,260 (1.776 here) and 1,817, lie above it.
- **The ring** (the note's cycle builder: N = 20n, Q = 16n, P = 80n, A = n, J = n^2; C2-T1n's `rings.log`): within at 93
  members (0.990), above at 94 (1.006). The thirty scores 0.204, the builder at 32, 0.221.
- **The census, upper bounds by the family maxima** (J, N whole-text, Q, P <= S x N, A <= 1,411): the libraries 0.199,
  the goldens and proof regression 0.309, the six units 0.571. Each family lies within.
- **The census blocks above it, by their exact counts:** RandomFlow `flow:633:9:true`, `a.m5`, 1.278 (C2-T1n's note);
  the mixed block `review.T7k.mixed.loop0`, 0.491 + 3 x 3,434 / 16,384 = 1.120 (`docs/notes/c2-t1za.md`, section 7). The
  rest are read by C2-T1n from the census's text as decision "C2-T1za", item 2 reads it.

## 4. C2-T1x's fixtures at `3bce5055f` against the envelope

From `tests/fixtures/CATALOG.md` section 3.17 on that commit and `grep -o ' / '` over the Java files:

| Stem | Size | Within? |
|---|---|---|
| Ring | 117 / 118 methods | no (functions) |
| Through | 117 / 118 members, two callers | no (functions) |
| Between | 90 methods of 10 / 11 statements | no (functions) |
| Plain | 1,733 / 1,734 assignments | no (statements) |
| LoopJoins | a loop of 81 / 82 two-armed branches | no (functions: 82 joins) |
| Exprs | 3 methods, call arguments of 1,279 / 1,280 terms | no (tokens in the block) |
| ExprsOne | one argument of 3,834 / 3,835 terms | no (tokens) |
| CheckedDiv | 179 / 180 divisions | no (divisions) |
| CheckedLong | 5 / 6 statements of 40 terms, 70 / 84 divisions | no (divisions) |
| Outputs | a loop of 54 / 55 branches handing back 100 values | no (functions) |
| WideParams (Past only) | 4 methods of 169 parameters | no (parameters) |
| CheckedArr | 110 / 111 array reads (Kotlin 109 / 110) | yes |
| LocalsChg | 60 locals changed, 17 / 18 branches | yes |
| LocalsRo | 60 locals read, 18 / 19 branches | yes |
| Wide | 23 / 24 methods of 61 parameters | yes |

44 of the 58 files lie above the envelope, 14 within.

## 5. The review sets and the open tasks against the envelope

Read on `5218e9c4e` by four read-only searches (one per range of set names: C1 to M3, M4 and M5, M6 to M8, M12), each
told the envelope and asked for each input above it with its file and line; nothing ran. 203 sets: 179 lie wholly
within the envelope. Sizes count IR statements (checks included) or, for class files, instructions. "Gate" is
`run.sh .`; "deep" is `run.sh --deep .` only. Routes: **T**, trimmed to the envelope by the set's reviewer (C2-T1zc);
**B**, a boundary or guard that no input within the envelope reaches, kept at the smallest shape past it that reaches
it (decision "C2-T1zb", item 1); **B?**, the same, but the reviewer cuts it to that smallest shape where the set's
shape is larger.

| Set | Where | Input (evidence) | Above by | Purpose | Route |
|---|---|---|---|---|---|
| C2-T1w | gate, built at deep | part 2: `jcycle` 117 / 118, `qloop` 1,817 / 1,818, `ploop` 194 / 195, `bigexpr` 101 / 102, `jedge` 11 / 12 (60 methods), `acycle` 243 / 244, `wloop` 135 / 136 (176 locals), `ncycle` 450 / 451 (`tools/gen_end.py`, `expected/ends.tsv`) | functions, statements, divisions, parameters, locals, tokens | the checker's ten ends | T |
| C2-T1w | gate | `Refuse.java`: `big` (a loop of 100 `if`/`else`), `twoLoops` (100), `self` (230 divisions), `c0`..`c129` (a cycle of 130); `Blk.kt`: `big`, `heavy` (100 each) (`tools/gen_refuse.py`) | functions, divisions | refusals past the bound, callers, a lone definition | T |
| C2-T1w | deep | part 6: `Live100x42` (43 functions; `run.sh` 123); part 7: `lrem` 194 / 195, `jdivu` 316 / 317 (JDK unsigned divisions), `sw` 53 / 54, `tern` 78 / 79, `vrot` 55 / 56 (a cycle of 30-parameter methods), `kwhen` 53 / 54 (`tools/gen_kind.py`, `expected/kinds*.tsv`) | functions, divisions | F3's build; other kinds at the bound | T |
| M12-T4 | gate | F3 `straight` 1,202 and `nested` 1,214 statements (`run.sh` 130, `tools/long4.py`); F4 `cases1700`, 1,704 statements (`run.sh` 145) | statements | `.ilean` cost on a long list; a long switch elaborates | T |
| M12-T5a | deep | `rv.Gap#fresh400` (401 locals), `#divs400` (400 divisions), `#live150` (150 locals) (`tools/gen.py` 124 to 129) | locals, divisions | the validation's lookups and scans at length | T |
| M2-T2a | gate | `d/Loops`: 400 nested loops, at least 1,200 statements (`tools/Structure.java` 591 to 615) | statements | the structurer's outlining of deep nests (nesting 32) | T |
| C2-T1s | deep | method lists of 65,536 / 65,537 entries: statements `k`, `s`, `e`, locals `l65537`, outlines `o65536`, `q300`'s 65,537-statement method (`tools/Docs.java`) | statements, locals (past what a class file holds) | the writer's second level of parts | T (part 2's cut, no document, keeps the second level) |
| C2-T1s | gate | `c255`..`c600` (255 parameters), `l255`, `l257` (`tools/Docs.java` 70 to 73) | parameters, locals | the writer's bound of 256 on those lists | B |
| M3-R2 | gate (300,31), (3000,1), (32768,31); deep (65536,31) | `chainDoc`, up to 2,097,152 statements (`tools/Review.java` 452, 481) | statements | the validator's walk of the longest outline chain (V-DIV-1) | B? |
| M2-T1a | gate, validated at deep | `chain-3000`, `chain-65536`: one-statement outlines (`tools/Deep.java` 84 to 90) | statements | the longest outline chain the id allows | B |
| M2-T1d | gate | `r/W#f(II)I`: 20,000 `iconst_1`/`iadd` pairs (`tools/Blocks.java` 1055 to 1068) | tokens, instructions | `goto_w` and offsets past 32,767 | B |
| C1-N1 | gate | constructors of 32,767 to 65,527 `dup2` (`tools/Probes1.java` 62 to 77) | instructions | more than 65,536 stack values (the JVM's `max_stack`) | B |
| C1-codecache-f1 | gate | `ManyErrors.kt`: 1,500 `val`s, which `kotlinc` refuses (`tools/SameReply.java` 133 to 137) | statements, locals | a compile server's reply of about 240 KB | B |
| M5-T1a | gate | `BigFrame`, `MaxFrame` (`max_locals` 60,000, 65,535); `GotoW` (32,800 dead instructions); `WideLocal` (slot 300) | locals, instructions | the class file's frames, `goto_w`, `wide` | B |
| M5-T1c | gate | `c6.Big`: an array initializer of 1,024 terms (`tools/gen5c.py` 524) | statements, tokens | the IR's element bound of 1,024 (L38.3, V-CST-4) | B |
| M5-T1d-d3 | gate | `Fat#fat(I)I`: an initializer of 4,200 terms (`run.sh` 73 to 84); `Offsets*.asm` (slot 300) | statements, locals | an offset past 32,767; `wide` | B |
| M5-T2a, M5-T2d | gate | `Wide#row`, `Root#run`, `Ord#run` (slots 300 to 402); `Ord#far` (34,002 instructions) | locals, instructions | `wide`; ordinals across `goto_w` | B |
| M5-T2c | gate | `DeepDefaults` (5,400 and 3,000 switch levels), `WideLocals` (`max_locals` 65,535), `JsrCopy`, `JsrPlain` (8,000 `jsr`) (`tools/Resources2c.java`) | instructions, locals | a record that does not depend on the JVM's stack or heap | B? |
| M5-T2-f1 | gate | `s/DeepDefaults` (10,922 instructions), `Slots` (2,000 to 4,000 `nop`s, `max_locals` up to 8,000), `Bound2f1 --chain 256`, `Dims2f1` (2,048 `aaload`s, 2,048 casts) (`tools/Probe2f1.java`, `Bound2f1.java`, `Dims2f1.java`) | instructions, locals | the lifter's thread, frames and work bounds | B? |
| M6-F6, M6-F6b, M12-T4 | deep, gate | the fixture `java/spec/LocalsWide` (258 to 261 locals) in the corpus or a sample | locals | the JVM's `wide` slots above 255 | B |

At the envelope's numbers, so within (decision "C2-T1zb", item 1): M12-T7k's `flat800` (800 assignments, 64 checks,
140 locals) and `mixed` (841 statements, 141 locals, 59 divisions); M12-T5a's `rot800` (801 statements, 140 locals);
C2-T1w's `Live138x28` and its Kotlin twin (141 locals, 29 functions) and `swj` 18 / 19 (378 to 798 statements);
M1-T2's `sum1000` (1,000 terms, about 2,000 tokens); M5-T2-f1's work shape (802 instructions, 128 parameters).

**The random generators** (M3-T4a, M3-T11; `frontend/emit/src/test/java/achates/emit/RandomFlow.java`): a body of 3
to 8 top-level statements, compound statements only above depth 4, arrays of 1 to 4 statements, all within the
envelope. Their draws past it are a tail: in the census's 17,770 RandomFlow blocks at most 41 functions, 129
references and J 5,289 (and M3-T11's at most 30 functions). The product generator (`achates gen`, the deep tier's
generator at scale and C2-T1c's units): a template and at most two statements before and after it a method
(`FlowGenerator.flowMethod`); its `LIMIT` of 1,500 bounds work, not text; the six units' blocks hold at most 19
functions and 144 statements.

**The open tasks.** C2-T1n: section 3 and decision "C2-T1zb", item 2. C2-T1x: section 4. C2-T1l runs the tier on the
merged tree: the sets and fixtures above, the product generator and the near-miss suite (both within), no input of
its own. C2-T2d: mutants (a count) over the fixtures and `review/M3-T18`; no input of its own. C2-T3: the suite's 54
methods (the census's "goldens and proof regression" family: at most 13 functions and 97 statements a block). C2-T4:
real code, not generated. C2-T5, C2-T6, C2-T7b, C2-S1: no generated input.
