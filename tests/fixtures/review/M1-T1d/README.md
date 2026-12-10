# Reviewer fixtures for M1-T1d (`docs/ir-spec.md`: the depth rule, 3.4, L13, V-SYN-4, section 9)

Filed by the reviewer on 2026-09-30 against branch `M1-T1d` (a specification change: no code). Verdict in
`docs/reviews/M1-T1d.md`.

**Property.** A lifter that follows L1–L13 writes, for every method it lifts, a document in which every statement's
expression is at most 64 deep and that is valid under section 10 (V-SYN-4 and V-DIV-1 included), whose meaning
under section 4 is the JVMS outcome of the bytecode for every argument tuple; no method is refused or fails for its
depth; and no valid document is refused by a reader that keeps section 9's bound (a valid M1 document nests at most
70 levels against the reader's 256).

**Run.** `tests/fixtures/review/M1-T1d/run.sh [<repo root>]` (about 15 s; the gate runs it). Needs `javac`, `java`
(the pinned JDK 21) and `bin/achates` (`validate-ir`). It compiles the M1-T1a reviewer's `tools/Canon.java` from
`../M1-T1a/tools/` for the canonical-bytes check, the 26 other rules and the interpreter of section 4 compared with
the JVM. `tools/Depth.java` is this review's own reading of the spec: an IR builder, the canonical writer of section
9, the derivation of the expected documents from L1–L13, and the validator cases. `achates extract` does not exist
yet (M1-T2b); when it does, step 4 of the script compares its output for each fixture with `expected/<Name>.ir.json`
byte for byte, with the class's static methods as entries.

**Header.** `Deep.java` and `DeepDiv.java` start with the `// achates-fixture` marker and a `docs/fixture-format.md`
v2 header: `source: promoted:review-M1-T1d`, `feature` equal to the stem, `milestone: M1`, `compilers: javac` (the
temporaries depend on the stack shape, which ECJ may change: that is a new expected document, M2), `verdict:
ACCEPT`, `evidence: diff+monitor`. The files under `tools/` and `expected/` carry no marker.

| File | What it pins |
|---|---|
| `Deep.java`, `expected/Deep.ir.json` (15 methods) | L13 on `javac` shapes at the bound. `sum64` and `neg63` are depth 64 and one expression; `sum65`, `neg64`, `storeDeep` (`int y = …`: `t1` before `y` in `locals`), `convDeep` (`i2l` pops the deep entry), `shiftDeep` (`lshl` stores its `int` count with type `I`), `longNeg64` (`t1` of type `J`) each store the depth-64 operand at the instruction that pops it. `neg126` gets one temporary and `neg127` two: ⌊(n − 1)/63⌋, with the second temporary at the 127th `ineg`. `dupAdd`: `(y = d) + y` stores the same tree twice, `y` by the `istore` and `t1` by L13 at the `iadd`. `postDeep`: `d + x++` is L3's store of the depth-64 entry that reads `x` (an `assign` of depth 64 is valid), bottom of the stack first. `negAddPost`: `(d + 1) + x++` is L13 at the first `iadd`, then L3 for `load x` only (the entry `iadd(load t1, 1)` no longer reads `x`). `boolDeep`: the `toBool` of a `Z` return stores a depth-64 entry (`t1 := …; return toBool(load t1)`); `boolDeep63` at depth 63 stores nothing. Every method agrees with the JVM on the edge values. |
| `DeepDiv.java`, `expected/DeepDiv.ir.json` (8 methods) | L13 against L4 and V-DIV-1. `divDeep`: `t1 := d; check.divisor(load t1); idiv(load a, load t1)`. `deepDiv`: only the dividend is deep, stores first, then the check of `load b`. `bothDeep`: `t1`, `t2`, the check on `load t2`. `innerDiv`: `c / (62 negations over a / b)`: the inner check of `load b` at its own instruction, the tree of depth 64 stored at the outer `idiv`, then `check.divisor(load t1)`; V-DIV-1 holds for the `idiv` inside `t1`'s value. `dupDiv`: `(y = d) / y` stores `d` as `y` and again as `t1`, the check on `load y`. `remDeep`: `lrem` at 64 bits, `t1` of type `J`. `divPost`: `a / d + b++`: after L13 the quotient reads `t1`, not `b`, so `b++` forces no store of it (`t2 := b` only). `divDeepDividendPost`: `d / b + b++`: L13 stores the dividend, then at the `iinc` L3 stores the quotient `idiv(load t1, load b)` (`t2`) and `load b` (`t3`). |
| `tools/Depth.java` `docs`, run through `achates validate-ir` (21 cases) | 3.4 and V-SYN-4 (a): depth 64 is valid in `return`, `assign`, `check.divisor`, on the right of a `binop` and over a `const` leaf; the `load` leaf nests 70 levels, the `const` leaf 69. Depth 65 is V-SYN-4 in each statement kind at that member's pointer with the method's id; two deep statements give two errors. L13's order under V-DIV-1: store-then-check of a deep divisor is valid; with only the dividend stored both orders are valid; check-then-store of the divisor (the check tests the deep tree, the node's `right` is `load t1`) is V-DIV-1; a deep tree stored after an assignment to a local its inner divisor reads (a lifter that stores later than L3 allows) is V-DIV-1 at the inner `idiv`. Section 9: an expression of depth 250 nests exactly 256 levels, is read, and is V-SYN-4 (a) at the member; depth 251 nests 257 and is V-SYN-4 alone with `-`; 257 nested arrays likewise; 256 nested arrays are read and refused by another rule (V-SYN-2). A document with a refused method, `params` and `locals` nests 8. |
