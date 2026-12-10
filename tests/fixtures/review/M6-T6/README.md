# Review set M6-T6: the generator's feature set `m6`

Filed at round 1 of the review of M6-T6 (`docs/reviews/M6-T6.md`, "Round 1"); step 9 and its tools filed at round 2 (F6). Steps 2,
4b, 5 and 9 read the manifest's per-method `lang` since F6's repair (the reviewer's step before round 3 proper, `tools/langs6.py`).
Step 10 and step 9a's F8 reading filed at round 3 (F7, F8). At round 4, step 9a reads M6-T1c as landed, and `tools/plant78.sh`
takes back each repair of round 3. At M6-T4c's step (after its text repair), Must6 reads a cast by ir-spec L36, step 4b counts KS5's
`instanceof` forms, step 9a reads M6-T2c and M6-T4c as landed, and `tools/plant4c.sh` takes back the m6 hierarchy recipe's repair. `run.sh [--deep] [<repo root>]`; about 46 CPU s on lane S2's E-cores at load 13 (`--deep` about
120 more); no wall-clock limit, so not a timed set. No file carries the fixture marker: these are
drivers and probes, judged by `run.sh`. The evidence judge (`achates evidence`) judges the pipeline on a fixture, and no M6 activation
has landed, so it cannot tell a generator recipe the pipeline will take from one it never will. This set reads the texts' rules on the
generated class files instead.

## The property

`plan/M6-tasks.md`, M6-T6; PLAN 9.3 items 2 and 3; `docs/generator.md` sections 8, 13 and 14. `--features m6` writes, for every
program, the M6 Kotlin constructs and Java twins built from features the pipeline supports at the activations m6 waits for, so that
every generated method of every compiler's variant can extract and agree with the JVM. The twins are the same program. The histogram
counts what the files hold. A generated source can be reduced. Every earlier feature set's output stays byte for byte (R11).

## Files

| File | What it is |
|---|---|
| `run.sh` | The checks, steps 1 to 9 (its header lists them). Failed on the branch at `9e4dfdd35` with F1 to F5 (round 1), and at `e4947f328` with F6 alone (round 2). |
| `tools/Must6.java` | The reviewer's reading of `plan/M6-tasks.md` KS3.1 to KS3.3, KS5, KS7, KS8 and KU1's rows, as merged in `docs/ir-spec.md` (2.6.1, 3.2.4, L36's test and cast) and `docs/ownership.md` 3.1 ("The first boundary rule (KS7)", "Interfaces"). It runs on compiled methods with ASM. It implements KS3.3's must-analysis on the bytecode: a partition of the locals, the proved classes per class, the edge table of `ifne`/`ifgt`/`ifeq`/`ifle`, the meet over edges and the greatest fixpoint. It is a reading, not the product. Since M6-T4c's step it types an operand as L36 says: a `checkcast` that cannot throw (an entry of a class C read in the run, the target C or above it, accessible) keeps the entry and its class, so kotlinc's folded `checkcast A` on a local of class A is no narrowing, and a store of such a cast is KS3.3's `assign(y, load x)`; a cast between two classes of one tree, neither above nor below the other, is reported `across the tree`. `--instanceof` counts a method's `instanceof` instructions (step 4b's KS5 count). |
| `tools/probes/KtP.kt`, `tools/probes/JavaP.java` | Hand probes of the reading, compiled with G0000 under the fixture flags. |
| `expected/must-probes.txt` | The reading on the 25 probe methods, each line derived by hand (below). |
| `tools/Twins6.java` | Runs kotlinc's G0000 and javac's and ECJ's twin on edge inputs and compares the outcomes. It lists every input on which kotlinc's form throws `ClassCastException`. |
| `tools/Pin6.java` | `r11`: the file-map digests of a 441-request grid over m1 to m5 (every language, seven seeds with both extreme longs, counts 1 and 13, m4's near misses, selected programs 0 and 12). `reduce`: whether `Reduction.original(o, i).source(lang)` equals the generated file, for m1 to m6. |
| `tools/pin-r11.sh`, `expected/r11.tsv` | Run by hand only (it needs history). It compiles main's whole `generator/src/main` at the merge base `ddae3a8cc` against the install's other jars (no class of the branch's generator on the path) and writes `Pin6 r11` to `expected/r11.tsv`. Pinned at `068797b70` until the round-4 wait (below). |
| `tools/hist6.py` | The m6 histogram against the files it describes. Since round 4 a `fun` header may carry a type-parameter list (`fun <T : IntArray?> name(`); no generated m6 source has one, so the head's reading is unchanged. |
| `tools/reasons6.py` | Step 9a (round 2): the product's manifests (`achates extract --closure`, `achates check`) of the m6 methods under each compiler. Each reason is read as the activation that removes it, by the texts (its header lists the reading); a reason no activation removes, or one whose activation `docs/generator.md` section 14 does not name, fails. Since round 3 (F8) it reads no reason as M6-T3b's: M6-T3b's activation is in the branch's base, and L38.3's KD2 paragraph keeps a companion getter read `UNSUPPORTED_TYPE:LC;`. Since round 4 it reads M6-T1c as landed too (`LANDED`; merged at `9463f3b80`, in the base since `4af1b7c56`): a `NULL_ELEMENTS` under kotlinc that remains today is final. Since M6-T4c's step it reads M6-T2c (merged in the base at `dae958042`) and M6-T4c (the lifter of the branch this set runs on) as landed too: a J row's `UNKNOWN_EXTERNAL`, or a tree's `UNSUPPORTED_INSN:instanceof`, `UNSUPPORTED_TYPE` or `UNKNOWN_EXTERNAL`, that remains is final. Since M6-T2f's reviewer step before round 1 (`docs/reviews/M6-T2f.md`), M6-T2c (merged at `dae958042`) and M6-T2f (its branch, `c58ee3fd3`, links the K rows) are landed too: an `UNKNOWN_EXTERNAL` of a J or K row that remains is final. |
| `tools/Alias6.java` | Step 9b (round 2): the m6 methods with an array result on the pinned JVM. A result that is an argument's array is `ALIAS_RETURN`'s sharing (same-behavior 3.1 item 4(b)); a javac or ECJ result that is null is `NULL_ELEMENTS` at an unflagged return (KN1 reads no flag for them). A method the manifest marks for one language runs under that language's compilers only and must be absent from the others. |
| `tools/langs6.py` | The manifest's per-method `lang` (`docs/generator.md` sections 5 and 14), read once for steps 2, 4b, 5 and 9: a compiler's methods are the entries with no `lang` and those whose `lang` is its language (kotlinc `kotlin`, javac and ECJ `java`); an entry marked for the other language must be absent from that compiler's classes (section 5: a method of both languages has no `lang`). `runs`: every `lang` names a language, and the `--lang java` run lists the `both` run's entries without those marked `kotlin`, in order. |
| `tools/plant6.sh` | By hand only (not run by `run.sh` or the gate): five plants of that reading, each an edit of what `achates gen` writes through a stand-in root, and a control. Each plant must fail the checks its header names. Its `alias-back` row named step 9a's round-2 prefix (`FAIL F6 G0000 kotlinc`) until M6-T4c's step; the line reads `F6/F8` since round 3. |
| `tools/inherit6.py` | Step 10 (round 3, F7): the m5 run of the same seed lists exactly the m6 run's inherited entries of the program, and each of them, extracted and checked (`achates extract --closure`, `achates check`) from the m5 program's classes and from the m6 program's classes under the same compiler, has the same status and reasons. |
| `tools/plant7.sh` | By hand only (round 3): the stated repairs of F7 (kotlinc's cast form on each arm of the Java twin's node conditional) and F8 (`@JvmField val BIAS`), planted through a stand-in root as `plant6.sh` does, alone and together, and a control. Each run's FAIL lines must be exactly its row's; with both repairs only step 7's requests on the hand-edited files fail. |
| `tools/plant11.sh` | By hand only (the R11 re-pin after main's `a7fe2ce44`): one edit to a copy of the root's generator sources per plant, compiled into the generator jar of a stand-in root whose other jars, `bin/` and `docs/` are the real root's. Step 6 reads the planted generator in-process; the other steps read the real one. Seven edits to m1 to m5 recipes (each set's stream, m4's Java and Kotlin near-miss forms, an m5 JDK recipe) must each move a row of their own set and make `run.sh` fail at R11 alone; two controls (no edit, an m6-only edit) must move no row and pass. |
| `tools/plant78.sh` | By hand only (round 4): one edit to a copy of `M6Programs.java` per plant, compiled into the generator jar of a stand-in root that has copies of `bin/achates` and of the install's start script, so `gen`, `reduce` and the in-process tools all run the planted generator. Plants: the F7 repair taken back (all three arms, or the `<P>Empty` arm alone), the F8 repair taken back (`val BIAS`, or `@JvmStatic val BIAS`), both, and `t1c-generic` (Kotlin's `nullableReturn` in `a7fe2ce44`'s generic near-miss form, which gives `NULL_ELEMENTS` under kotlinc after M6-T1c). Each run's FAIL lines must be exactly its row's: step 10 under javac and ECJ for F7, step 9a under kotlinc for F8 and `t1c-generic`; the no-edit control passes. `tools/plant7.sh` was for the round-3 head (`84e17b2d9`): on the repaired head its control row no longer fails, by design. |
| `tools/plant4c.sh` | By hand only (M6-T4c's step): plants of the m6 hierarchy recipe as `plant78.sh` plants them. `shared-node` takes `b9f6a1fc6` back (each arm calls through the narrowed copy of the three-path node local), in both languages or in one; `fold-kt` gives Kotlin's `sealedIf` one allocation per node local, which kotlinc folds. Each run's FAIL lines must be exactly its row's: step 9a's `AMBIGUOUS_PATH` under each compiler whose half is planted (and step 5's twins for one half), and step 4b's KS5 count for `fold-kt`; the no-edit control passes. |

## `expected/must-probes.txt`, derived by hand

Each probe line follows from KS3.3 as `plan/M6-tasks.md` states it, and from KS5, KS7 and KS8:

- `proved`, `whenLocal` (the generator's guarded subjectless `when`, on a local) and Java's `proved` are `clean`. Each cast is on the
  edge where the test of the same local is 1 (`ifeq`'s fall-through).
- In `unproved` (both languages), the cast to the other variant is on the jump edge of `instanceof A`, which proves nothing. The
  narrowing is unproved.
- In `viaCopy`, `val t = s` puts `t` into `s`'s class, so the test on `t` proves `A` for `s`. It is `clean`.
- In `viaBool`, the test is stored (`istore`) and branched on later, so it proves nothing.
- In `loopNoKill`, the fact survives the loop's back edge (the greatest fixpoint). It is `clean`.
- In `killed`, the store of `mk(-k)` takes `s` out of its class. The cast after it is unproved.
- `param` takes a node parameter: KS7.
- `typeSwitch` is `invokedynamic SwitchBootstraps.typeSwitch` (KS5). Its arms' casts follow a `tableswitch`, and no edge of a switch
  proves a fact (N28).
- Java's `iface` tests a local whose type is a sealed interface: KS8.
- Since M6-T4c's step, from ir-spec L36 ("The entry stays as it is, with the type that the analysis gave it") and KS3.2's first case
  ("P is C, or above C in the tree: L36 as today, no statement"):
  - `folded`: kotlinc folds `a is A` on `val a: S = A(k)` and writes `new A; checkcast S; astore 1; aload 1; checkcast A`. The cast to
    S cannot throw, so the local's class is A, and the cast to A is "P is C": no narrowing. It is `clean`.
  - `foldedOther`: kotlinc keeps `a is B` on the same local. The cast to B after it has B neither A, nor above A, nor below A: "Any
    other cast in a tree is `UNSUPPORTED_INSN:checkcast`". It is `across the tree`, though the test proved B.
  - Java's `copyCast`: `JS t = (JS) (Object) s` is `aload s; checkcast JS; astore t`, a cast that cannot throw on a node local. It is
    no statement, so the store is `assign(t, load s)` and t joins s's class; the test on t proves JA for s, and `(JA) s` is proved.
    It is `clean`.
  - Java's `upKept`: `JA a0 = new JA(k)`, then `(JS) (Object) a0` stored in s: s's class is JA, and `(JA) s` is no narrowing.
    It is `clean`.
  - Java's `upAcross`: the same s tested for JB; the cast to JB is `across the tree`.
  
  Outside the set, on this branch, the product agrees on each (docs/reviews/M6-T4c.md, "review/M6-T6 after the text repair"): `folded`
  and `upKept` `ACCEPTED` with no `narrow` member, `foldedOther` and `upAcross` `UNSUPPORTED_INSN:checkcast`, and `copyCast` with both
  narrowings written. Before this step Must6 read `folded`, `copyCast` and `upKept` as `unproved narrowing`, and `foldedOther` and
  `upAcross` as `clean`.

## What fails on the branch (round 1)

- **F1** (steps 4b and 5): `sealedIf` narrows to the second variant with no test (`x as Pair`, `(Pair) x`) under kotlinc, javac and
  ECJ. Its form throws `ClassCastException` on `Empty`.
- **F2** (step 4b): the Java twin's hierarchy is a sealed interface, under javac and ECJ.
- **F3** (step 4b): under kotlinc, the methods `sealedIf` and `sealedWhen` take a node parameter (KS7, M6-T4e), and the unsigned
  arithmetic and conversion methods call KU1's K rows (M6-T2f). `docs/generator.md` section 14 names neither activation.
- **F4** (step 7): `Reduction.original` rebuilds none of the m6 sources. `achates reduce` refuses the run's own `G0000.java` and
  `G0000.kt` ("source differs from its generator program"), and it refuses a `G0000Data` method ("program index outside count").
- **F5** (step 8): a `--lang java` run's `histogram.json` counts the 24 `kotlin:*` constructs 50 times each, though no Kotlin is
  written. `histogram-kotlin.json` counts `kotlin:elvis` and `kotlin:safe-call` 50 times against 100 uses each, and
  `kotlin:nullable-parameter` 50 times against 200 uses.

## What fails on the branch (round 2)

- **F6** (step 9): `nullableReturn(a, keep) = if (keep) a else null` (Java: `keep ? a : null`) returns its parameter's array. Every
  compiler's manifest has `ALIAS_RETURN` (`params-borrowed`), and javac's and ECJ's also `NULL_ELEMENTS`. ownership 5.0, "Order and
  reasons": a `nullable` flag "removes no ... `ALIAS_RETURN`", and ir-spec 6a (KN1) reads flags only for a kotlinc document. So no
  activation models it. On the JVM, `nullableReturn(a, true) == a` under all three compilers.
- The plant of round 2 (by hand, in `build/`): Kotlin's `if (keep && a != null) java.util.Arrays.copyOf(a, a.size) else null` passes
  9a and 9b. Its one reason is `NULL_ELEMENTS`, which M6-T1c's flag removes. The same form in Java still fails both (no flag).

## Since F6's repair (the reviewer's step before round 3 proper)

The repair `f2ac1a974` writes no Java `nullableReturn` and marks the manifest's entry `"lang": "kotlin"` (`docs/generator.md` sections 5
and 14). Before this step, steps 4b, 5 and 9 took every m6 entry as a method of all three compilers, and the lane-T gate on `bc080ab4d`
was red on the four lines of that. Now each compiler's entries are read through `tools/langs6.py`, and the set checks the form itself:
step 2 (`lang` names a language; the Java-only run is the `both` run without the Kotlin-only entries), 4b and 9b (an entry marked for
the other language is absent from that compiler's classes), and 5 (Twins6 runs a Kotlin-only method under kotlinc alone, with its
`ClassCastException` reading, and checks that no Java class has it). `tools/plant6.sh`: `java-keeps` (Java keeps a copy form while
the manifest marks it), `lang-dropped`, `alias-back` (round 2's `if (keep) a else null` under kotlinc), `java-lists` (the Java-only
manifest lists it) and `lang-other` each fail at the checks named; the control passes.

## What fails on the branch (round 3)

- **F7** (step 10): in the Java twin, `sealedIf` and `sealedWhen` join `new <P>Point(k)`, `new <P>Pair(k, -k)` and `new <P>Empty()` in
  a conditional whose frame names `<P>Shape`, so the type checker loads the variants and the node to check the merge. These methods
  are in `G<nnnn>`, the declaring class of M5's `TABLE` and `GRID`, which L38.4 links alone ("another unit class required by either
  verifier is unavailable here and linking fails"). So under javac and ECJ, `tableSum()J` and `gridSum()J`, accepted in the m5
  program, are `CLINIT_SIDE_EFFECT` in the m6 program. Outside the set (`build/`), the census over seed 1's 50 programs gives 100 of
  1,407 inherited entries under each Java compiler, all of them those two methods; under kotlinc, G0000 to G0005 differ nowhere
  (164 entries), since kotlinc writes `checkcast <P>Shape` after each constructor.
- **F8** (step 9a): kotlinc's `companionValue(I)I` reads the companion's `val BIAS` through `getstatic <P>Constants.Companion` and
  `getBIAS()`: `UNSUPPORTED_TYPE:Lgen/<P>Constants$Companion;` today, after M6-T3b's activation, and at every later one by L38.3's
  KD2 paragraph. Round 2's reading of step 9a had mapped it to M6-T3b.
- `tools/plant7.sh`: kotlinc's cast form in the Java twin (`(<P>Shape) (Object) new <P>Point(k)`) clears step 10, and
  `@JvmField val BIAS` clears step 9a.

## The round-4 wait: R11 re-pinned to main

The lane-T gate on `b77437891` (after the merge `4af1b7c56` of main `ddae3a8cc`) was red at step 6 alone: main's `a7fe2ce44`
("repair the two Kotlin near-miss recipes for the nullable flags") changed `NearMissPrograms`' Kotlin `null-elements` and
`field-nonnull` forms and the Kotlin `<owner>Box` helper, so m4's near-miss output moved on main. The branch's `NearMissPrograms.java`
equals main's. Read before re-pinning (scratch in `build/rv-t6r4/`, not committed):
- `Pin6 r11` on main's whole `generator/src/main` at `068797b70` and at `a7fe2ce44^` equals the old pin byte for byte; at `a7fe2ce44`
  and at `ddae3a8cc` it equals the branch's install. No other commit between `068797b70` and `ddae3a8cc` touches `generator/`.
- 12 of 441 rows moved: m4, `near`, `kotlin` and `both`, six seeds each. `java` rows and seed `Long.MAX_VALUE` stayed (its five
  near-miss programs use neither recipe).
- In those 12 requests only `.kt` files moved, and every moved line is one of `a7fe2ce44`'s six lines, old form to new form
  (`IntArray?` return to `<T : IntArray?>`, `OWNERBox` to `OWNERBox<IntArray?>`, the helper to `Box<T : IntArray?>`).

So the pin is main's generator at the new base; `tools/pin-r11.sh` now compiles all of main's generator sources rather than two
files over the branch's jar. The set on the head: 40 ok, 0 failed.

## R11 re-pinned after main's `a7fe2ce44` (the reviewer's step before round 4's gate)

The re-pin above was read again, row by row, against `a7fe2ce44` and the paragraph it adds to `docs/generator.md`, "The two null
recipes in Kotlin (M6-T1c)" (scratch in `build/rv-t6r4b/`, not committed). The 12 moved rows are 290, 295, 300, 305, 310 and 320 (m4
`kotlin` `near`, seeds 1, -7, 0, 2, `Long.MIN_VALUE` and 20261021) and 325, 330, 335, 340, 345 and 355 (the same under `both`). In
each one, the program whose manifest rule is `null-elements` or `field-nonnull` has moved in its mutated and valid `.kt` alone, and
only by that recipe's forms. The paragraph's descriptors hold under kotlinc. `tools/pin-r11.sh` writes the committed
`expected/r11.tsv` byte for byte. `tools/plant11.sh`: 9 ok, 0 failed. Its `m4-near-kt` plant takes one of `a7fe2ce44`'s forms back,
and it moves exactly these 12 rows.

## Round 4: the repairs read, and taken back (no failure on the head)

F7's and F8's repair, `c885c1484`, is in `M6Programs` alone. On the head (`1509db22e`): `run.sh` 40 ok, 0 failed; `--deep` 112 ok, 0
failed. Outside the set (scratch in `build/rv-t6r4c/`, `census.sh`, not committed), seeds 1 and -7, all 50 programs:
- under javac and ECJ, the 1,407 and 1,415 inherited entries keep their m5 verdicts from the m6 classes (all accepted);
- under kotlinc, the same holds for 254 and 107 entries (nine and four programs);
- `companionValue` is accepted under all three compilers in every program read;
- kotlinc's `nullableReturn` is accepted (M6-T1c landed).
javac's and ECJ's `sealedIf` now match kotlinc's bytecode up to the store of the node: `new`, `invokespecial`, then `checkcast <P>Shape`
on each arm. `tools/plant78.sh`: 7 ok, 0 failed (W234 s, load 6 to 13).

## M6-T4c's step after the text repair (on M6-T4c's branch, no failure on the head)

The set runs on M6-T4c's branch (the closed-tree lifter) with `b9f6a1fc6`'s recipe (the three-path node local, tested, no call through
it or a narrowed copy) and `2443f2268`'s section 14. Brought, never loosened (`docs/reviews/M6-T4c.md`, "review/M6-T6 after the text
repair"):
- step 9a reads M6-T2c and M6-T4c as landed (`tools/reasons6.py`);
- Must6 reads a cast by L36 (O1 of that review's previous step): the five new probes above (eight lines), and on `docs/reviews/M6-T4c/fold/`
  `Fold.kt` all three methods `clean`, as the product (`fold-after-o1.out`);
- step 4b's F1 also fails on a cast across the tree, which the old typing could not see;
- step 4b counts KS5's `instanceof` forms in each `kotlin:sealed-*` method of the program (at least 2, `M6GeneratorTest`'s count, under
  each compiler): with L36's reading, kotlinc's folded form is no unproved narrowing, so without the count the set would no longer
  catch the shape section 14 says loses the test.

On the head: `run.sh` 41 ok, 0 failed; `--deep` 117 ok, 0 failed. `tools/plant4c.sh`: 5 ok, 0 failed; `tools/plant78.sh`: 7 ok;
`tools/plant6.sh`: 6 ok (its `alias-back` row's text brought to step 9a's `F6/F8` prefix).

## Tried, no finding

- R11 on 441 requests, byte for byte as main's generator.
- The twins of all 23 m6 methods of G0000 (G0001 to G0004 with `--deep`) on edge inputs. Java equals kotlinc on every input (`null`
  only for the `IntArray?` parameters).
- Every m6 manifest method is present under each compiler.
- No `invokedynamic` in an m6 method: `sealedWhen`'s guarded first arm keeps KS5's `instanceof` chain, and every narrowing in it is
  proved.
- Outside the set (in `build/`): seven seeds (both extreme longs included) × 50 programs. Every M6 Java method lies inside its outer
  class, every header reads `milestone: M6`, and every run has no zero bin.
- `GenRun`'s key hashes the whole generator jar (so `M6Programs`) and the options with `features` (PLAN 10.3 item 3, D8). That was read,
  not run.
