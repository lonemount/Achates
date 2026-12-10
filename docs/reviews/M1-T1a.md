status: approved

# Review request: M1-T1a — `docs/ir-spec.md`, IR schema `achates-ir/0.1`

**Author:** builder-trusted, 2026-09-30. **Diff range:** `main...M1-T1a`. This path (`docs/`) is not one `ops/finish` reviews on its own, so this file is what asks for the review (`plan/M1-tasks.md`, M1-T1a).

## What changed

| File | Content |
|---|---|
| `docs/ir-spec.md` | New. The authority for `achates-ir/0.1`: types, document, methods, refused methods, names, the M1 nodes, meaning, order of effects, the rules a lifter must follow, refusal, reserved constructs, canonical bytes, 27 validator rules, 10 example documents, open items. |
| `docs/notes/ir-offsets.md` | What was inspected in ASM 9.7: offsets, line-number entries, local-variable names. |
| `docs/notes/ir-spec-check.md` | How the spec was checked (validator, interpreter and a literal lifter against the JVM) and what that does not cover. |
| `docs/decisions.md` | Entry "IR `achates-ir/0.1` — encoding, guarded division, boolean copies, refusal". |
| `STATUS.md` | The task, one finding (A6), one item under "Needs a human" (A1). |

No code, no fixture, no Lean.

## Spec sections implemented

- `plan/M1-tasks.md`, M1-T1a (every bullet: the document, the method, types, places, expressions, statements, the checks, metadata; the M1 subset; later constructs reserved; order of effects; refusal records; canonical bytes; validator rules; examples).
- PLAN §1.2 (deterministic bytes), §3.1 (the subset, the stack instructions), §3.3 (types from the analysis, `-g` names), §4 D10 (booleans) and D12 (flags), §6.1–§6.3, §7 (reason codes), §8 (the operations), §13 (the assumption in A1).
- JVMS §6.5 for each M1 instruction; `ireturn`, `putfield`, `bastore` for the `boolean` narrowing.

## The reviewer's question

Can a lifter that follows this spec produce IR whose meaning differs from the bytecode: an exception in the wrong order, the wrong width, a boolean read as a full int?

## Where to push

1. **Freshness, L3 (section 6).** The claim: a pending stack entry is stored to a temporary before any assignment to a local it reads, so every entry evaluates, at its statement, to what the JVM pushed. Look for an M1 instruction sequence where this fails: `dup_x1`, `dup_x2`, `dup2_x*` and `swap` with entries that read the stored local; the stored value itself; an `int` and a `long` that overlap in slots; `iinc` on a parameter that a pending entry reads.
2. **The guard, V-DIV-1 (section 10, section 4 "Expressions").** The claim: a document that passes it never evaluates a division by 0. Look for a valid document where it does (structural equality of trees, assignments "strictly between", a division inside the divisor of a check, `l2i`-style narrowing).
3. **Order and completeness of checks (section 5, L4, L9).** Any way for a lifter that follows the rules to emit fewer or more `check.divisor` statements than the JVM has divisions, or in another order: a discarded division (`pop`), a duplicated tree (`dup`), a constant divisor.
4. **The boolean boundary (L7, A1).** The `ofBool` copy and `toBool` at the return. Is there a bytecode shape in the M1 subset where a `Z` is read as a full int or an `int` returned as a `Z` without the `& 1`? Is A1 (arguments are 0 or 1) the right way to leave the gap, and is the wording for the promise draft enough?
5. **Widths and constants.** Shift counts (`lshl` takes an `int`), `iinc` immediates, `ldc`/`ldc2_w`, `MIN` constants as decimal strings, `l2i` and `i2l`.
6. **Refusal (section 7).** Is every M1 bytecode outside the subset refused, and is any of them lifted partly? The "instruction after the first return" row; the six codes; `at` as a bytecode offset that ASM does not provide (A4).
7. **Canonical bytes (section 9).** Two byte sequences for one document, or one sequence for two: member order, absent optional members, escapes, the sort order of methods and reasons, `locals` order.
8. **A6.** `plan/M1-tasks.md` says an analysis/StackMapTable disagreement refuses the method. The spec makes it a failure of the tool because PLAN §7 has no code for it. Agree, or say which code.

## Evidence

`docs/notes/ir-spec-check.md`, in numbers:

- 10 example documents: valid, and equal to the writer's output byte for byte. 44 patches, one or more per rule (26 of 27 rules; V-SYN-1 is bytes), each reported by the rule it names. 8,157 runs of the examples' methods: the interpreter of section 4 and the JVM agree.
- A lifter written from sections 6 and 7 only reproduces the 10 examples exactly. On 1,504 random straight-line methods it gives IR that the validator accepts, and the interpreter agrees with the JVM in 1,190,163 runs (edge values plus random ones; `int`, `long`, `boolean`; compound and embedded assignments, chains, `dup`, `dup2`, `iinc`, `wide`).
- Five planted errors in that lifter (no materialization, late materialization, no check, a check of `l2i(d)`, `dup` ignored) are each caught by the validator, the comparison or a crash.

Not covered (also in the note): `pop`, `pop2`, `dup_x1`, `dup_x2`, `dup2_x1`, `dup2_x2`, `swap` (`javac` emits none here; M1-T2 tests them on assembled classes); types from the verifier (no slot changes type in the programs); ECJ; any Lean. The checking programs are scratch Python outside the repository (PLAN §1.3), so the reviewer repeats a check from the note, not from a script in the tree.

## Review (round 1, reviewer, 2026-09-30)

**Verdict: approved.** No filed fixture fails against the branch; no golden exists yet; nothing under `docs/promise/**` changed; no `assumes` word is added (A1 is proposed for M3-T9, not written into the package). The diff is documentation only (checked on `git diff main...M1-T1a --stat`).

**Property.** A document that a lifter writes by sections 6 and 7 is valid under section 10 and canonical under section 9, and its meaning under section 4 is the JVMS outcome of the bytecode for every argument tuple (booleans 0 or 1): the same value or the same exception class, with the checks in bytecode order. A method outside the subset gets a reason record and no body.

**Fixtures filed:** `tests/fixtures/review/M1-T1a/` (`run.sh [<repo root>]`, about 10 s; the gate picks it up; `README.md` there has the table). All pass on the branch. `tools/Canon.java` is my own reading of the spec (strict reader, canonical writer, the 26 non-byte validator rules, the interpreter of section 4), written from sections 4, 9 and 10 without the builder's scratch programs; the JVM is the judge for meaning, over the edge product of `docs/notes/ir-spec-check.md` (28 ints, 24 longs, 2 booleans per parameter, capped at 120,000 tuples per method).

| File | Finding |
|---|---|
| `tools/Canon.java` `spec`, `patches` | Section 11's 10 documents are the canonical bytes of what they say, valid, and every lifted method agrees with the JVM on the edge product (question 7: an independent writer reproduces all 10 byte for byte). Section 10's 44 patches each make my validator report the rule of their row, so the rule table is what its "Violation" column says. |
| `Fresh.java` (16 methods) | Questions 1–3. **L3's "except the value being stored" is ambiguous after `dup`**: the entry left on the stack by `dup; istore x` is the same tree as the value being stored, and it must still be materialized (`(x = x + 1) * x` is `t1 := x + 1; x := x + 1; y := t1 * x`; reading it as exempt gives `(x + 1) * x` with the new `x`). Pinned in `mulEmbed`, `lmulEmbed`, `divSelf`. Also pinned: `a % (b = 0)` checks `const 0` and `a / (b = c)` checks `c` (the divisor as popped, not the local it came from); a division inside a divisor (`a / (b / c)`: two checks, the second's divisor is `b / c`); `dup` of a division gives two `idiv` nodes under one check (`dupDiv`), and `a / b + a / b` two checks (`twoChecks`); `a / b++` checks the temporary (`t1`), so V-DIV-1 sees no assignment in between; `a / (int) b` checks `l2i(b)`; `(long) x + x++` needs a `J` and an `I` temporary in stack order. |
| `Bools.java`, `narrow/` | Question 4. `p ^= true` stores to the `Z` parameter's slot and the IR target is the copy (`p_1`); an unused `Z` parameter is still copied; `return true` in a `()Z` method is `toBool(const 1)`. The JVM oracle (`tools/Oracle.java`, `tools/Patch.java`) confirms both halves of L7/A1 on the pinned JDK under the default JIT, `-Xint` and `-Xcomp`: a `(Z)Z` method whose body is `iload_0; ireturn` returns `v & 1` (2→0, 3→1, −1→1, 256→0, MIN→0), and a `(Z)I` method returns its argument unchanged (2→2). |
| `Names.java` | Section 2.5 step 2 says "character"; 2.2 says "Unicode scalar value". A local named `𝑥` (U+1D465, one scalar, two UTF-16 units) gives one `_` and the next `$` gives `__1`; a UTF-16 reading gives `__` and `_`. Pinned with the scalar reading. Also: a parameter named `t1` pushes the first temporary to `t1_1`; parameters `p` and `p_1` push the copy of `p` to `p_2`. |
| `Refuse.java` (10 methods) | Question 6. **Section 7 read literally writes a reason per trigger**, and two `int[]` parameters, or `this` and a parameter of the class, trigger one row twice with the same `code`, `detail` and no `at`: the record would fail V-RSN-2. Pinned as one reason each. Also pinned: reasons without `at` by code then detail before those with `at`; `EXCEPTION_HANDLER` at `handler_pc` tied with `UNSUPPORTED_INSN:astore` at one offset (by code); `INVOKEDYNAMIC` without detail next to `UNSUPPORTED_TYPE:Ljava/lang/String;`; `FLOAT:fstore` (normalized, not `fstore_1`); `!p ? 1 : 0` refused by its branches with no copy statement and no body; `synchronized` gives `MONITOR` and nothing of its body. |
| `Sort.java` | Question 7. `methods` by the UTF-8 bytes of the id: `Ａ` (U+FF21) sorts before `𝑥` (U+1D465), where `String.compareTo` (UTF-16 units) puts `𝑥` first; `)` before `I` and `I` before `J` in overloads. A builder who sorts with `compareTo` gives other bytes. |
| `Iinc.java`, `Consts.java` | Question 5. `iinc` and `wide iinc` immediates as sign-extended decimals at both ends, `i += 32768` (an `iadd`, the same IR), `i += 0` (javac emits `iinc 0, 0`; kept by L9); every constant instruction at the ends of its range, `MIN` as a decimal string, 2³² as a `long`, a left-nested chain with nothing folded. |
| `Slots.java` | L1. javac's slot 1 holds `y` (`int`), `z` (`long`) and `w` (`int`) in turn: `y` and `w` are one IR local (named `y`, the entry after the first store), `z` another of type `J`. A lifter keyed by LocalVariableTable entry or by slot alone gives another document. |

**Answers to the eight questions.**
1. *Freshness.* Nothing found. L3 is keyed on entries, not stack positions, so `dup_x1`, `dup2_x2` and `swap` cannot hide an entry; an `int` stored into a `long`'s slot assigns a different IR local (L1's (slot, type) pairs), and the verifier forbids any later load of the killed `long`, so no pending entry can read a clobbered value without L3 firing at the `lstore` that brings the `long` back. `iinc` on a parameter: `post`, `postTwice`, `widenPost`.
2. *The guard.* Sound as stated: expressions are pure, any one unbroken check pins the divisor's value, an assignment in `s` itself happens after `s`'s value is evaluated, V-USE-2 covers reads of unassigned locals, and a narrowed check fails tree equality (the builder's planted `l2i(d)` and my `divByL2i` are the two sides). I did not find a valid document that divides by 0.
3. *Order and count of checks.* One check per instruction under `pop` (the check is a statement, the dropped value is not), `dup` (two nodes, one check: equal in meaning, `dupDiv`), constant divisors (`remZero`). The JVM never executes a division the IR skips; the IR may evaluate one twice, always under its check.
4. *The boolean boundary.* No shape in the subset reads a `Z` as a full `int`: in a body every `boolean` is already an `int`, the only `Z` reads are the copies (V-BOOL-1), and a store to the parameter's slot targets the copy (`flip`). A1 is the right way to leave the gap, and the oracle shows it is real. For the promise draft the sentence should be about *calls*: "every argument passed for a `boolean` parameter is 0 or 1"; say that it holds for code compiled by `javac`, ECJ and `kotlinc`, that no run of the differential tier or the checker can test it, and that the only model without it types `Z` parameters as `I` (which changes the Lean signature and the value format), so it is an assumption to state, not a check to add.
5. *Widths and constants.* `lshl` takes an `I` count (`sh`, `lshift`, `shiftPost`); `iinc` and the constants are pinned as above; `l2i`/`i2l` in `conv`, `widenPost`, `divByL2i`.
6. *Refusal.* Every javac shape I tried outside the subset is refused whole (`Refuse.java`), including one with a `Z` parameter. The six codes and `at` as an offset are consistent with A4. One wording point below (the "after the first return" row).
7. *Canonical bytes.* The writer rebuilt from section 9 reproduces the 10 examples and the 8 expected documents; the order of members, the absent optional members, the compact/expanded split and the empty-array form are unambiguous. Escapes only ever reach ids and details, which 2.2 and V-RSN-1 keep free of `"`, `\` and control characters, so the writer's escape table is never exercised in M1; ids with raw non-ASCII are written as UTF-8 (`Sort`).
8. *A6.* Agree: a straight-line method has no frames, so the case cannot arise in M1, and a refusal with a code that PLAN §7 does not have would hide a tool bug. A code, if the architect wants one at `M2-plan`, should also cover an `AnalyzerException` (a class that does not verify), which L12 treats the same way.

**Tried, did not break it:** hand-written invalid documents against the guard (a check after a re-assignment, a check of another tree, a division inside a check's divisor without its own check: all reported by V-DIV-1); `MIN / -1`, `MIN % -1`, a `long` divisor of 2³² (in the edge product, both throwing and not); `x = x++`, `x += x++`, chained `a = b = c = e` (as `chain`, `lchain`); the line rule L10 against javap for every fixture (every statement carries the method's line); the id grammar of 2.2 against `$`, `Ａ` and `𝑥` in method names.

**Wording to tighten in the next commit that touches `docs/ir-spec.md`** (no change requested of this branch; the fixtures pin the readings below):
1. Section 7: say the reasons form a set, one per distinct (`code`, `detail`, `at`); a row that fires twice (two parameters of one type, `this` and a parameter of the class) writes one reason.
2. Section 2.5 step 2: "character" → "Unicode scalar value"; a supplementary character is one `_`.
3. L3: "except the value being stored" → "except the popped value itself; a copy of the same tree that `dup` left on the stack is materialized".
4. L3's permission to materialize earlier or more often makes `extract`'s bytes depend on the lifter, so section 11 and every golden assume L3 exactly. Either strike the permission for the M1 lifter or say that the goldens fix the policy.
5. L10 and V-SYN-3: a LineNumberTable entry with `line_number` 0 is legal in a class file (an assembler can write it; javac never does) and has no rule: say "no `line`" or "an error".
6. Section 7, last row: the detail is the mnemonic of an instruction that may itself be in the subset (`UNSUPPORTED_INSN:iload` for dead code after `ireturn`); say so in the row, since a reader of the manifest will take it for a wrong detail.
7. Section 9.3: the escape table is never exercised in M1 (ids and details cannot contain the escaped characters); a sentence saying so would save M1-T1b a test.

**For later tasks:** M1-T2 must reproduce `expected/*.ir.json` byte for byte (the entries are the static methods of each class); the `at` offsets in `Refuse` are from `javap` and are the ones A4's walk must compute; the ECJ twins of `Fresh` are for M2 (its stack shapes may need other temporaries, which is a new expected document, not a change of these).

## Set change (M5-T1d reviewer step, 2026-10-09): V-RSN-3's codes

`tools/Canon.java` read V-RSN-3 with the eight codes of M1 and M2, and `Goldens` (M1-S1) left a record with a code of M4 out of its document.
Section 7 now lists fourteen codes (the eight, `NULL_ELEMENTS`, `IDENTITY`, `MUTABLE_STATIC`, `STATIC_ARRAY_WRITE`, `UNRESOLVED_DISPATCH` and,
from M5, `CLINIT_SIDE_EFFECT`), the detail required for the first four and forbidden for the rest; `CODES` is that list, the message says "not
a code of section 7". The set passes (the violation patches still report V-RSN-3). Section 10's row still says "thirteen" (a remark of
`docs/reviews/M5-T1d.md`).
