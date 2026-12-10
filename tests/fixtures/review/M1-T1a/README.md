# Reviewer fixtures for M1-T1a (`docs/ir-spec.md`, schema `achates-ir/0.1`)

Filed by the reviewer on 2026-09-30 against branch `M1-T1a` (`docs/ir-spec.md`, a specification: no
code). Verdict in `docs/reviews/M1-T1a.md`.

**Property.** A document that a lifter writes by sections 6 and 7 is valid under section 10 and
canonical under section 9, and its meaning under section 4 is the JVMS outcome of the bytecode for
every argument tuple (booleans 0 or 1): the same value or the same exception class, with the checks
in bytecode order. A method outside the subset gets a reason record and no body.

**Run.** `tests/fixtures/review/M1-T1a/run.sh [<repo root>]` (about 30 s; the gate runs it).
Needs `javac` and `java` (the pinned JDK 21). `tools/Canon.java` is the reviewer's independent
reading of the spec: a strict JSON reader (V-SYN-1), the canonical writer of section 9, the 26
other validator rules of section 10 and the interpreter of section 4, compared with the JVM by
reflection on the compiled source over the edge values of each type. `achates extract` and
`achates evidence` do not exist yet (M1-T2, M3); when they do, the expected documents here are the
byte-for-byte output `extract` must give for each `<Name>.java`, with the class's static methods
as entries (the implicit entry of `docs/fixture-format.md` section 4).

**Since M2-T1a (2026-10-01, reviewer, step 3 of `plan/M2-tasks.md` M2-T1a; no verdict).** The spec
now also has the constructs of M2 (`lcmp`, `cmp`, `call`, `if`, `switch`, `loop`, `block`, `break`,
`continue`, `outlined`, `outlines`), eight `m2-…` examples and the rules of section 10a. Canon stays
a reader of the M1 subset, and says so: it checks the ten M1 examples and the eight fixtures here
in full, reads the `m2-…` examples as strict JSON only (V-SYN-1 did not change), skips a patch of
section 10 that names an `m2-…` example and does not read section 10a, and reports an M2 construct
in an M1 document with the tag `M2` instead of a rule (that method is not run against the JVM). The
rows of section 10 that were reworded for M2 (V-BODY-1, V-LOC-1, V-USE-2, V-DIV-1) say the same on
a flat body, and all 44 patches of section 10 still report their rule. Three rows an M1 document
can violate are read as amended: V-KIND-1 (section 8's reserved list no longer holds the M2 kinds;
a `cmp` where an expression or a statement stands is *unknown*), V-RSN-3 (eight codes;
`UNKNOWN_EXTERNAL` takes a detail, `IRREDUCIBLE_CFG` none) and V-RSN-4 (both carry an `at`, and
`UNKNOWN_EXTERNAL`'s detail is a method id). The M2 reading of the spec, with its own fixtures, is
the M2-T1a review's (`tests/fixtures/review/M2-T1a`), not this set's.

**Since M2-T2c (2026-10-02, reviewer step).** `achates extract` runs the lifter and the structurer of M2, so its output for
`Refuse.java` is no longer `expected/Refuse.ir.json`: `nb(Z)I` (a branch) is lifted as an `if` over the parameter's copy. The
expected documents here stay the M1 lifter's (`Lifter.lift`, which `frontend/lift`'s `GoldenTest` compares with them byte for
byte), and `run.sh` checks the scope of the difference: the tool's golden under `tests/fixtures/expected/ir/javac/review/M1-T1a/`
must be the same bytes as the expected document on every record but those the header gives to M2 (a method part with
`milestone: M2`: `nb` alone, refused here and lifted there), with no record this set does not expect (`Canon golden`). `nb`'s
part is now `ACCEPT`, `diff+monitor`, judged by the differential; the property it pinned for a refused `Z` parameter (no copy
statement, no partial body) stays pinned by the expected document's M1 reading.

**Header.** Each `.java` file starts with the `// achates-fixture` marker and carries a
`docs/fixture-format.md` v2 header: `source: promoted:review-M1-T1a`, `feature` equal to the file's
stem (section 3: a promoted fixture's feature is its stem), `milestone: M1`. Each is a judged
fixture: `achates fixtures lint` and `build` read it, and its expected document is what `extract`
must give. `compilers: javac` only: the expected document names one compiler, and the temporaries
of L3 depend on the stack shape, which ECJ (M2) may change. The files under `tools/` and `narrow/`
have no marker: they are the reviewer's own programs, read by `run.sh` only.

| File | What it pins |
|---|---|
| `Fresh.java` | L3 (freshness), L4 (the divisor as popped, never narrowed) and L9 (one check per division instruction) on 16 javac shapes: `x++ + x++`, `a / b++`, `a / b + b++`, `a % (b = 0)` (the check is of `const 0`), `a / (b = c)` (the check is of `c`), `(a = a / b) / a`, `a / (b / c) + (c = 0)` (a division inside a divisor), `x + (x = 5)`, `dup` of a division (two `idiv` nodes, one check), `a / b + a / b` (two checks), the same with `long`, a `long` shift count that is incremented, `(long) x + x++` (two temporaries of two types), `a / (int) b` (the check is of `l2i(b)`). A remaining copy of the stored tree after `dup` is materialized (`mulEmbed`, `lmulEmbed`, `divSelf`). |
| `Bools.java` | L7: a store to a `Z` parameter's slot targets its `int` copy (`p ^= true`); an unused `Z` parameter is still copied; a `Z` return without any parameter goes through `toBool`; `boolean` locals are `I`. |
| `narrow/`, `tools/Oracle.java`, `tools/Patch.java` | The JVM oracle for L7 and A1: a `(Z)Z` method whose body is `iload_0; ireturn` returns `v & 1` (2→0, 3→1, −1→1, 256→0, MIN→0) under the default JIT, `-Xint` and `-Xcomp`, so `toBool` is right; a `(Z)I` method returns its argument unchanged (2→2), so an invoker can hand a `boolean` parameter any `int`, and A1 is real. |
| `Names.java` | Section 2.5: "character" is a Unicode scalar value (the local `𝑥`, U+1D465, gives one `_`, and `$` then gives `__1`); a parameter named like the first temporary (`t1` → `t1_1`); a parameter named like the copy of a `Z` parameter (`p`, `p_1` → copy `p_2`). |
| `Refuse.java` | Section 7: a row that fires twice with one `code`, `detail` and no `at` (two `int[]` parameters; `this` and a parameter of the class) gives one reason, as V-RSN-2 requires; the order of reasons without `at` (by code, then detail) before those with `at`; `EXCEPTION_HANDLER` at `handler_pc` and its tie with `UNSUPPORTED_INSN:astore` at one offset; `INVOKEDYNAMIC` without detail; a class-typed return; `FLOAT:<mnemonic>` in the normalized form (`fstore`); a `Z` parameter in a refused method (no copy, no body: the M1 reading of `nb`, which M2 lifts); `MONITOR` for `synchronized`. |
| `Sort.java` | Section 2.1: `methods` in the order of the UTF-8 bytes of the ids: `Ａ` (U+FF21) before `𝑥` (U+1D465), where UTF-16 order (`String.compareTo`) puts `𝑥` first; `)` before `I` and `I` before `J` in descriptors of overloads. |
| `Iinc.java` | L6: the immediates of `iinc` and `wide iinc` as sign-extended decimals (127, 128, −128, −129, 32767, −32768), `i += 32768` (not an `iinc`, the same IR), `i++`, `i--`, `i += 0` (`iinc 0, 0` is kept, L9). |
| `Consts.java` | L5: `iconst_m1`, `iconst_5`, `bipush`, `sipush`, `ldc` of `int` and `ldc2_w` of `long` at the ends of their ranges, `MIN` as a decimal string, 2³² as a `long`; a left-nested tree, nothing folded. |
| `Slots.java` | L1: one IR local per (slot, type): javac's slot 1 holds `y` (`int`), `z` (`long`) and `w` (`int`) in turn; `y` and `w` are one local named `y`, `z` another of type `J`. |
| `tools/Canon.java` (`spec`, `patches`) | The 10 M1 example documents of section 11 are canonical, valid, and agree with the JVM on the edge product; the 44 patches of section 10 each make the validator report the rule of their row. The 8 `m2-…` examples are strict JSON (nothing more is checked here); the 38 patches of section 10a are the M2-T1a review's. |

**M4-T2a reviewer step (2026-10-07).** `Refuse#inst(Lreview/Refuse;)I` is an instance method of a leaf value class: the M1 lifter
(`expected/Refuse.ir.json`, what `Lifter.lift` writes) still refuses it for its `this`, and the M4 lifter of the goldens lifts it, and the
checker accepts it, so its part is `milestone: M4`, ACCEPT; `Canon golden` reads the part's milestone and says "lifted by M4's".

**M4-T2a step-5 sixth attempt, finding A16 (reviewer, 2026-10-08).** `tools/Canon.java` reads `-Dcanon.cap=N`: about N runs of a method
against the JVM instead of the 120,000, with the least step from total/N up whose tuples give every parameter each of its edge values
(`everyValue`; a method with no such step fails). review/M1-S1's gate part sets it (its `--deep` does not). This set and every other
caller run without it, unchanged. Note: the old stride holds some parameters to part of their values at the 120,000 too. On M4-T2a's
activation, 15 methods with four or more parameters try only a quarter to a half of one parameter's edge values, for example step 6
over `(IIII)`. The deep part keeps that sample, the old size.
