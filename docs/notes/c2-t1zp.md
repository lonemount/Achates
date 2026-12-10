# C2-T1zp: C2-T1zn's stop on review round 1's F1 and F5

Architect, branch `C2-T1zp` from `main` at `9a30ae3e4` (`Merge C2-T1n`), lane S1 (cores 12 to 15), 2026-11-28. Decision "C2-T1zp" in `docs/decisions.md`. C2-T1zn was read at `35c987004`: its review's round 1 (`docs/reviews/C2-T1zn.md`, F1 to F7 and the round 2 request), its note's "Round 1 repairs and replay", its `STATUS.md` line. Its emitted units were read only, under `wt/C2-T1zn/`: the archived scan of all 6,000 units (`build/C2-T1zn/C2-T1n/build/gen/s20261116-n9999/lean`, made by `docs/notes/c2-t1zo/run-scan.sh` at `06d18f4a9`, the route that measured column R; C2-T1zn's note says it reproduced all six of decision "C2-T1zo"'s plan checksums), the 50-program row (`build/gen/s20261127-n50/lean`, seed 20261127, 30 units, made by C2-T1zn's branch) and the size-first covering package `build/C2-T1zn/sizing-r/packages/kotlinc/d0431`. Scans of emitted files only: no emission, no Lean build, no gate, no timed run.

## 1. F1: what the proof reads of a local identifier

The builder's methods: archived kotlinc `c0000`, `gen.G0001#nullableLet([I)I` and `gen.G0003#nullableLet([I)I` (one R, `810b602b62206bad…`), and on the 50-program row `gen.G0012#nullableLet([I)I` in `c0002` (R `c3b7b86f736e982a…`). Each has one local that kotlinc names after its class, `$i$a$-let-G0001-nullableLet$1`, which the IR holds as `_i_a__let_G0001_nullableLet_1`.

**Where it is written** (archived kotlinc `c0000`, `grep -c '_i_a__let_G0001'` per file):

| File | Lines | As what |
|---|---:|---|
| `Ir.lean` | 1 | A string in the method's term: its `locals` list and `(.assign "_i_a__let_G0001_nullableLet_1" (.const .I "0") false)` |
| `Funs.lean` | 1 | The model's binder: `let «_i_a__let_G0001_nullableLet_1» := 0#32` |
| `Tv.lean`, `.achates-manifest.json`, `Bridge.lean`, `Consts.lean`, `Types.lean`, `Main.lean` | 0 | — |

So no command of `Tv.lean` names it, and the manifest does not hold it. The package digest and the memo key hash the whole files, which differ between programs in every line that names the program; nothing hashes the name alone.

**Who reads it, and how.**

| Reader | What it does with a name |
|---|---|
| `lean/AchatesExec/Sem/State.lean:79`, `:117` (`Locals := List (String × Val)`, `setLocal`) and every `lookup s.locals` | equality of two names |
| `lean/AchatesProof/Tv/Walk.lean:39`–`43`, `:1857` | each IR parameter name is recorded with the model's binder name (`Binding`) |
| `Walk.lean:428`, `:1035`, `:1545` | a binding found by its IR name: equality |
| `Walk.lean:543`, `:1194` | a binding found by the model's binder name: equality of Lean names |
| `Walk.lean:618`–`619` | a helper parameter's binder name, as a string, against the IR name: equality |
| `lean/AchatesProof/Tv/ReferenceWalk.lean:2849`, `BoundaryRows.lean:266`; `:5986`; `:6392`, `:6402`; `:1943` | a binder name's fixed prefix: `#`, `jp`, `join`, `←` |
| `lean/AchatesExec/Sem/Words.lean:20`, `:22`, `Run.lean:17`; `Text.lean:27`; `Abs.lean:100`–`107` | ids split at `#` and `(`; a class name's character classes; the field keyword audit's four words |

So the identifier enters what the proof reads: the IR term the semantics runs, the model's text, and the walk's lookups. It belongs in the shape, and column R already holds it, byte for byte but for the method's program token. Every read above is an equality of two names, or a test against fixed characters that hold no `G` and no digit (the audit's words: `sorry`, `axiom`, `implemented_by`, `unsafe`).

**What is wrong is R's replacement, not what it holds.** R replaces the token `G` and four digits by `G`. That is not invertible: in F1's plant, `vG` and `vG0000` both become `vG`, so two methods that return different parameters get one shape. The decision's form, R1, makes the replacement invertible (`docs/notes/c2-t1zp/shapes1.py`, column 6):

- in every string of every record, its keys too, except a literal payload, each `%` becomes `%25`, then each occurrence of the method's own token becomes `%G`;
- a literal payload stays byte for byte: a `const` node's `value`, a constant record's `value`, its arrays' `elements`. A literal is a value the program computes with, and the semantics reads its characters (`Text.lean:45`, `decimal`);
- `line` members are dropped, and the closure, its references and their resolution are R's (`docs/notes/c2-t1zo/shapes.py`'s own code, loaded unchanged by `shapes1.py`). Nodes are ordered by their replaced text.

Reading `%25` as `%` and `%G` as the token undoes the replacement. So two methods have one R1 exactly when each one's records are the other's with the two programs' tokens exchanged. The exchange is a bijection on names that keeps every string's length and every character but the token's digits, so each read in the table gives the same answer on both methods. Under it, `_i_a__let_G0001_nullableLet_1` and `_i_a__let_G0003_nullableLet_1` are both `_i_a__let_%G_nullableLet_1`; F1's `vG` and `vG0000` are `vG` and `v%G`, so its two methods differ.

## 2. R1 measured on all 6,000 units (`shapes1.py`, `compare1.py`)

| | ecj | javac | kotlinc |
|---|---:|---:|---:|
| Theorems | 601,944 | 601,944 | 591,934 |
| Shapes by R; by R1 | 107,539; 107,539 | 107,813; 107,813 | 107,772; 107,772 |
| R classes R1 splits; R1 classes joining R classes | 0; 0 | 0; 0 | 0; 0 |
| Shapes in the first 200 units, by R1 | 12,706 | 12,712 | 12,681 |
| Literal payloads holding a program token | 0 | 0 | 0 |
| Theorems whose names R's replacement merges | 0 | 0 | 0 |
| Theorems with a parameter or local name holding their own token | 0 | 0 | 26,559 |
| Classes whose theorems have two values of P (by R1; by R) | 0; 0 | 0; 0 | 0; 0 |

- **So R1's partition is R's.** Decision "C2-T1zo"'s counts and the self-test's 12,706, 12,712 and 12,681 stand. R's measured partition held only because no literal holds a token and no method has names that R's replacement merges.
- **The names that hold their own token** are kotlinc's inline-lambda locals. The 9,999 `nullableLet` theorems are all of them and lie in 31 repeated R1 classes. The rest are in drawn methods (`m0` 3,321, `m2` 3,279, `m1` 3,260, `h0` 2,876, `m3` 2,454 and others), 16,591 classes in all. These are the methods a guard that keeps names unreplaced stops on.
- **P, the emitted proof inputs**, is the hash of five parts, all under R1's replacement:
  - the method's `Ir.lean` record line;
  - its `Funs.lean` chunks, each header `-- <id> …` to the next header, `mutual` or `end`, with `-- line N` comments and blank lines dropped;
  - its own `Tv.lean` lines (decision "C2-T1zm"'s O);
  - the `Ir.lean` line and `Funs.lean` chunks of each method it reaches.

  A constant's Lean name `«#constants».f_<hex>_<hex>_<hex>` (`docs/naming.md`, the one hex-encoded name form) is decoded before the replacement. R1 decides P in all 1,795,822 theorems, and on the 50-program row (948, 948 and 922 shapes; 0 classes with two values).
  - *First measured without that decoding:* 2,551 ecj classes differed. In 2,518 of them (`gridSum`, `tableSum`) the only difference was the constant's name, whose class is hex-encoded (`pdiff.py` on ecj `c0000` `gen.G0000#gridSum()J` against `c0140` `gen.G0702#gridSum()J`: 12 `Funs.lean` lines, each differing only in `f_67656e2e4730303030_…` against `f_67656e2e4730373032_…`, hex of `gen.G0000` and `gen.G0702`). In the other 33 (`useDefault`, `touch`) what differed was layout: on a `useDefault` pair (`c0000` `G0000` against `c0065` `G0329`) `pdiff.py` shows one trailing blank line. Both are artifacts of the measurement: with the hex name decoded and blank lines dropped, no class differs.
- **The builder's methods.** `gen.G0001#nullableLet([I)I` and `gen.G0003#nullableLet([I)I` in archived kotlinc `c0000` have one R (`810b602b62206bad`), one R1 (`a2c7bd189b5918da`) and one P (`f8a0e2113fbf71db`). On the 50-program row, `gen.G0012#nullableLet([I)I` (`c0002`) shares R `c3b7b86f736e982a`, R1 `57b2e44b2a5946e3` and P `289d089b4ca88a8a` with `G0005` (`c0001`) and `G0028` (`c0005`). What is left once the tokens are replaced is equal: the records, the term, the model and the commands.
- **A real covering document.** C2-T1zn's size-first package `d0431` (kotlinc, 298 theorems): R, R1 and P of every theorem equal its stock row. 0 differ, 0 missing.

## 3. F5: why the two validations share a document

- **The rule that ran** is decision "C2-T1zo"'s measured form, rule Z of `docs/notes/c2-t1zp/cover1.py` (C2-T1zo's `cover.py` in effect: on R1 it gives C2-T1zo's 165,898, 166,072 and 165,561 theorems and 463 documents a compiler).
  - It counts k in theorems, not in documents.
  - It fills documents program by program in generator order.
  - So a shape's first two chosen theorems usually lie in nearby programs, and one document holds both. Its later occurrences are then omitted, with one package identity behind them. Two theorems of one whole unit count twice the same way.
  - Decision "C2-T1zm", item 3 says "A shape that occurs twice is validated in two documents", and item 4's release sentence says the same. The rule never required it.
- **The 50-program row, 2 whole units** (`--whole 2 --why`): rule Z makes 4 covering documents a compiler.
  - *Narrow* (a shape with an omitted occurrence in fewer than 2 identities, C2-T1zn's preflight): 12, 12 and 10. That is the builder's 12 for ecj and javac; its kotlinc census stopped at F1 first. In every one, both chosen theorems lie in one covering document. For example ecj `gen.G0011#defaultValue(I)I` and `gen.G0014#defaultValue(I)I`, both in document 1, with the shape seen 5 times.
  - *Broad* (a shape seen twice or more, with an occurrence outside the whole units, in fewer than 2 identities): 21, 21 and 18. These are the review's acceptance counts.
- **All 6,000 units, 100 whole units:** narrow 19, 18 and 18; broad 20, 21 and 21. The broad counts sum to 62, C2-T1zn's earlier full-scale count.
  - In 18, 17 and 17 of the narrow ones, both chosen theorems lie in one covering document. For example ecj `gen.G0518#tableSum()J` and `gen.G0524#tableSum()J`, both in document 26.
  - In 1 a compiler, one whole unit holds both theorems: `c0098`'s `gen.G0491#companionValue(I)I` and `gen.G0494#companionValue(I)I`, a shape seen 50 times.

## 4. The packing, decided: rule Q (`cover1.py`)

Rule Q counts in package identities, each whole unit one and each covering document one.

1. In generator order over every program, the whole units' too, a program's methods are chosen when their shape lies in fewer than 2 identities. This is judged before the program's own choices count, and the methods with a theorem they reach come with them, as before.
2. Documents are filled program by program up to 300 theorems.
3. A program that would bring a shape still in fewer than 2 identities into a document already holding it starts the next document.

So each of a shape's first two theorems adds an identity. Every shape seen twice or more lies in at least two identities, and in at least min(2, times seen) theorems.

| Rule | | ecj | javac | kotlinc |
|---|---|---:|---:|---:|
| Z (decision "C2-T1zo") | theorems built; documents | 165,898; 463 | 166,072; 463 | 165,561; 463 |
| | narrow; broad | 19; 20 | 18; 21 | 18; 21 |
| **Q** | theorems built; documents | 165,899; 466 | 166,073; 468 | 165,562; 468 |
| | smallest document; below 250 theorems | 111; 8 | 81; 10 | 81; 10 |
| | largest IR body bytes | 1,339,305 | 1,431,278 | 1,608,011 |
| | narrow; broad; below min(2, seen) | 0; 0; 0 | 0; 0; 0 | 0; 0; 0 |
| | first 200 units: documents; narrow; broad | 53; 0; 0 | 53; 0; 0 | 53; 0; 0 |
| | 50-program row, 2 whole: documents; smallest | 7; 33 | 7; 33 | 7; 33 |
| F (first fit, not chosen) | documents; smallest | 457; 287 | 458; 152 | 458; 152 |

- **Rule Q in all:** 497,534 of 1,795,822 theorems (27.705%) in 1,402 documents and 300 whole units, holding 1,746,627,497 of 2,693,270,298 IR body bytes (64.852%).
  - That is three theorems more than rule Z, one a compiler: the shape that one whole unit holds twice gets one covering theorem.
  - The shares are decision "C2-T1zo"'s to the third digit.
- **The conflict counts only shapes still short of 2 identities.** A first form counted every shape a program brings. It made 7,499 documents a compiler of at most 37 theorems, because a drawn method's reached helpers come with it in every program, and their shapes already lie in 2 identities. A second copy of such a shape in one document takes nothing from its two contexts.
- **Not chosen: rule F.** It puts each program in the first open document with room and none of its short shapes. It makes 9 to 10 fewer documents a compiler, but a document is then no longer a run of programs in generator order, and the rule must search every open document. Rule Q keeps decision "C2-T1zm"'s "filled program by program". The difference is about 0.7% of the documents, which decides nothing about quality or coverage (the person's rule on cost).
- **The cap, the 100 whole units and k = 2 stay.** k is counted in identities, which is what decision "C2-T1zm" gave it as its reason ("validated in two documents"). Theorems are never fewer than identities, so its "min(2, times seen) theorems" check still holds.

## 5. Size first under rule Q

- **The new largest document** is kotlinc's, 1,608,011 IR body bytes, 4.2% above `d0431`'s 1,543,227, at the same cap of 300 theorems.
- **C2-T1zn's size-first record** (its note, "Corrected size-first run under C2-T1zo") measured on this lane:
  - `d0431`: 298 theorems, 1,543,227 bytes; 1,899 s wall; 5,211,439,104 bytes of anonymous memory (4.854 GiB).
  - `c1979`: 297 theorems, 676,845 bytes; 2,046 s; 5,115,990,016 bytes (4.765 GiB).

  At 2.28 times the bytes, `d0431` took 1.9% more anonymous memory and less time. A document's memory and time follow its theorems, which the cap bounds, and not its body bytes.
- **What 4.2% more bytes does.** At that slope it adds about 0.006 GiB. `A` stays 5 (4.86 < 5), the 16 GB lane holds the document, and line 3's units at once stay `min(18, ⌊(52 − 2) / 5⌋) = 10`.
- **No new Lean run:** none could change a decision here. C2-T1zn's acceptance builds the 50-program row's documents with the real worker on the current code.

## 6. Option S's range

- **As decision "C2-T1zo" measured it,** from the share of theorems to the share of IR body bytes: 0.28 to 0.65 (27.7% and 64.9%), unchanged, at or under 0.75.
- **By C2-T1zn's projection:** its measured largest-input times over 1,402 documents and 300 whole units give 910 of 1,614 worker hours, 0.56. Its own count, at 1,389 documents, was 903 hours, also 0.56.

## 7. Commands and raw files

Programs, all in `docs/notes/c2-t1zp/`:

| File | Bytes | SHA-256 |
|---|---:|---|
| `shapes1.py` | 10,324 | `1464a4e4a85346ac22d68ad15f40434b4941d5a1c369c1faa9d608cb9a9f5912` |
| `run-shapes.sh` | 686 | `d302d284202e5dc53b5c26f72e757d25063d42b4fa1960956aabb3033dc8ac96` |
| `compare1.py` | 2,184 | `b22d8045afb428f1d9879b1b9ff0c1e94732c8dd9b37dd3641a2cb8966ccef75` |
| `cover1.py` | 7,299 | `8c47dc448ad2bd1277b2910b693cf89fc841590996c42e4bbb7ad4a241c7078d` |
| `pdiff.py` | 2,066 | `c70e4bd9070d6a0a4722573753feddee26ce8bbe706f652319218d07788b9916` |

`shapes1.py` loads `docs/notes/c2-t1zo/shapes.py` (SHA-256 `9e1101edd73ebbef426813a72d983c2331ecbda02f1c4a2b6a4553a3341c9577`, unchanged since C2-T1zo) and refuses to run if its last line changed.

```bash
A=../C2-T1zn/build/C2-T1zn/C2-T1n/build/gen/s20261116-n9999/lean
N=../C2-T1zn/build/gen/s20261127-n50/lean
bash docs/notes/c2-t1zp/run-shapes.sh "$N" build/C2-T1zp n50     # 2 s a compiler
bash docs/notes/c2-t1zp/run-shapes.sh "$A" build/C2-T1zp all     # 320, 327 and 364 s
python3 -I docs/notes/c2-t1zp/compare1.py build/C2-T1zp/shapes1-{all,n50}-{ecj,javac,kotlinc}.tsv
python3 -I docs/notes/c2-t1zp/shapes1.py ../C2-T1zn/build/C2-T1zn/sizing-r/packages build/C2-T1zp/shapes1-d0431.tsv kotlinc d0431 d0431
for c in ecj javac kotlinc; do
  python3 -I docs/notes/c2-t1zp/cover1.py build/C2-T1zp/shapes1-all-$c.tsv $c 6 --why --docs build/C2-T1zp/docs-all-$c-Q.tsv
  python3 -I docs/notes/c2-t1zp/cover1.py build/C2-T1zp/shapes1-all-$c.tsv $c 6 --units 200 --docs build/C2-T1zp/docs-200-$c-Q.tsv
  python3 -I docs/notes/c2-t1zp/cover1.py build/C2-T1zp/shapes1-n50-$c.tsv $c 6 --whole 2 --why --docs build/C2-T1zp/docs-n50-$c-Q.tsv
done
python3 -I docs/notes/c2-t1zp/pdiff.py "$A" ecj c0000 'gen.G0000#gridSum()J' c0140 'gen.G0702#gridSum()J'
```

The `d0431` comparison joins `shapes1-d0431.tsv` to `shapes1-all-kotlinc.tsv` by method id: 298 theorems, 0 differ in R, R1 or P.

Raw files (not committed; under `build/C2-T1zp/`). The first-200 plans are what C2-T1zn's self-test compares its choosing code with: the programs and entries of each of its 53 documents a compiler.

| File | Bytes | SHA-256 |
|---|---:|---|
| `shapes1-all-ecj.tsv` | 74,726,750 | `99c1b1a7f5b0a18a8fdb1ac9816ec0ed3ca58c4fe0f0722d80b3503d4a7f0b2d` |
| `shapes1-all-javac.tsv` | 75,933,084 | `9d274c3cb2bf7a6aed1ea045d69c2f63c321c461507918ed6e06ca3dfaca5c1a` |
| `shapes1-all-kotlinc.tsv` | 84,887,154 | `5c669c8ae13e5fe40f44d793c39462e97aeb0bbe8e8f01655dbaa706c1a247b5` |
| `shapes1-n50-ecj.tsv` | 373,288 | `3d1ce21b3e7fa14d8056b49a9a882a55c28f4a1b1d88712891a20b11efbcd053` |
| `shapes1-n50-javac.tsv` | 379,322 | `f8b783d2b745dd9e03763e93926cc5603bf8beb9d17d4e9c73b57b175d0f7155` |
| `shapes1-n50-kotlinc.tsv` | 424,567 | `fc7bd118a71792ffc89ecb9be550aac3260f529011b5125ee5cd21d7edf3843d` |
| `shapes1-d0431.tsv` | 37,831 | `7d72a10fe24b357a2243d8e198f078540bddff13514193f7d535ad09dfae6dae` |
| `docs-200-ecj-Q.tsv` | 261,129 | `ccf5654ddde7a3105b3af92d845fe4eea0c698500c2319b6128647392e93883b` |
| `docs-200-javac-Q.tsv` | 261,312 | `ca704c754698a2365d4f0b6396c54a8022d804a5da43bf92f52e9783a6a173b3` |
| `docs-200-kotlinc-Q.tsv` | 261,315 | `452208359a2c1abfc7ff597dd8053176cc49765023f2988fe984d89ad64d633f` |
| `docs-all-ecj-Q.tsv` | 2,370,243 | `9b6aa89758b69021df77600ce1932e315c092e2addee881000f4cabf2f1e7e57` |
| `docs-all-javac-Q.tsv` | 2,374,597 | `4987482d04f1427da3e36f827d3c2ecc80ed69c5c88227a44df8a6df09636ded` |
| `docs-all-kotlinc-Q.tsv` | 2,374,427 | `bec58f34f8fa1a2908bd6b477c9cf1bbdfaab5878ae462471bb49b5d5acf185f` |
| `docs-n50-ecj-Q.tsv` | 21,257 | `8450876c9d444dcb8e34d8b21f595b42e6a36d129948dc5e6046b02b2e7514d5` |
| `docs-n50-javac-Q.tsv` | 21,257 | `82376ba11b2bce9899b11e8bacba5cdbbd8465bd0a7ee0bf132a9f90c94e872f` |
| `docs-n50-kotlinc-Q.tsv` | 20,482 | `50f25f37541c8e37c17b0dfbaf390f315be81bce558f277f560d51b7bfb94e02` |
| `cover1-all-ecj.log` | 3,837 | `a97781d3aad8cdce85f3d299edb57d87e971cab2f70710bfa349db3c35c52386` |
| `cover1-all-javac.log` | 3,699 | `8319eddae620984676d65a4caeda0078b8101ce7d1a70ea20dcc4997db3fe432` |
| `cover1-all-kotlinc.log` | 3,701 | `521740e828ea3279fd305e709695d4eaedbcd98c1087d2a87942c6aa6503c923` |
| `cover1-200-ecj.log` | 1,006 | `a72e9e29a4028308f9e6d20c8cef25a147fda5e20ec3715a557a18ce20236772` |
| `cover1-200-javac.log` | 1,008 | `c7b35868015e2046f1d5e1012e3e2c2dbf44c8495cb6151ddf3c783bd1d16aa6` |
| `cover1-200-kotlinc.log` | 1,013 | `b75fdb1ade11a94e4f1ec4ada9b10da3c0ba619ce6f2300ab902d86898e3dc65` |
| `cover1-n50.log` | 8,370 | `f55f7019f755cdb5765ec58361de447995c3f7c709bd1cca191a093852c4532c` |
| `compare1.log` | 2,714 | `64b25ab1352cac3c9f58bba30281171aa752523a5aeb58f51325599e1f21b561` |
