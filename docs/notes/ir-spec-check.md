# How `docs/ir-spec.md` was checked (M1-T1a)

The spec is prose, so its rules were checked by writing them down twice: once as a validator and an interpreter (sections 3, 4, 10), once as a literal lifter (sections 6 and 7), and then running both against the JVM. The programs were scratch Python outside the repository (PLAN §1.3: no Python in the tool), three files of about 1,000 lines in all. This note says what they did so that M1-T1b (validator), M1-T2 (lifter) and the reviewer can repeat it in Java. JDK Temurin 21.0.12.1, `javac --release 21 -g`.

## 1. Examples and rules (sections 10 and 11)

- A strict JSON reader (no duplicate members, only integers, no BOM), a canonical writer that follows section 9 to the byte, a validator for every rule of section 10, and an interpreter for section 4.
- Every example document of section 11 (10 documents, 19 method records, 18 different ids): parses, validates with no error, and **re-serialized by the writer gives the bytes of the text** (the writer was written from the layout rule, then the rule text was reworded until it described the writer's output).
- Every patch of the "Violation" column (44 patches for 26 of the 27 rules; V-SYN-1 is about bytes): applied to its example, the validator reports the rule named. Where it reports a second rule too (a wrong `ret` type is also a wrong `return`), that is allowed by section 10. The eight byte-level cases of V-SYN-1 (trailing `,`, duplicate member, `4.0`, `1e2`, `-0`, BOM, trailing text, `NaN`) are all refused by the reader.
- Every lifted method of the examples was run by the interpreter and by the JVM (reflection on the compiled class) on the same inputs: edge values of each type (0, ±1, ±2, 31–33, 63–65, 127/128, 255/256, 32767, 65536, `MIN`, `MAX` and neighbours, 2³¹, 2³², 2³²+1, 2⁵³+1, two 0x5555… patterns) as a product over the parameters (7 to 25 values each by arity). 8,157 runs, 0 mismatches. That includes every `ArithmeticException` (division by 0 and `2³²` as a `long` divisor).

## 2. A literal lifter (sections 6 and 7)

- It reads `javap -c -l -s -p`, and implements L1–L11 and the section 7 table as written: one IR local per (slot, type), pending expressions, materialization before an assignment (bottom of the stack to the top), one `check.divisor` per division instruction with the divisor as it stands, the `ofBool` copy at entry and `toBool` at the return, `iinc` as `iadd`, no folding, names by section 2.5, lines by L10, reasons and offsets by section 7 (offsets from `javap`).
- **Reproduces every example of section 11 exactly** (10 of 10), including the refused records (`abs`: `UNSUPPORTED_INSN:iflt` at 1, line 5; `toD`: `FLOAT:D`, `FLOAT:i2d`, `FLOAT:dreturn`).
- **Random programs** (generator: random straight-line Java over `int`, `long` and `boolean` parameters and locals: declarations, assignments, compound assignments with widening and narrowing (`i += 5L`, `i <<= n` with a `long` count), `x++`, `++x`, `x--`, embedded assignments and increments inside expressions, chained assignments `a = b = e`, casts, `~`, all binary operations with `/` and `%` weighted double, literals at the edges, boolean `&`, `|`, `^` and `p ^ true`, boolean locals and boolean parameters that are assigned; plus one method with 140 `long` locals and `a1 += 200`, which uses `wide` forms). Each program is lifted, the whole document is validated, and the interpreter is compared with the JVM on the edge product plus three random values per parameter (at most 3,000 cases per method).

  | Seed | Methods | Runs | Validator errors | Mismatches |
  |---|---|---|---|---|
  | 1 | 301 | 239,363 | 0 | 0 |
  | 11 | 401 | 312,917 | 0 | 0 |
  | 12 | 401 | 309,335 | 0 | 0 |
  | 13 | 401 | 328,548 | 0 | 0 |

  Seed 1's opcodes: `iconst_*`, `bipush`, `sipush`, `ldc` (int and long), `lconst_*`, `iload`, `lload`, `istore`, `lstore`, `iinc`, all 21 binary operations, `ineg`, `lneg`, `i2l`, `l2i`, `dup` (91), `dup2` (84), `ireturn`, `lreturn`. 150 temporaries were created by rule L3.
- **Planted errors** (120 programs, seed 2): each wrong rule was caught.

  | Wrong rule | Caught by |
  |---|---|
  | No materialization (L3 skipped) | JVM comparison (`x++ + x` returns a wrong value); V-DIV-1 on four methods (an assignment between the check and the division) |
  | Materialization after the assignment | the same |
  | No `check.divisor` (L4) | V-DIV-1 on 136 divisions |
  | `check.divisor` of `l2i(d)` for a `long` divisor | V-DIV-1 on 56 divisions |
  | `dup` ignored | the lifter crashes (stack underflow) |

## 3. What this does not cover

- `pop`, `pop2`, `dup_x1`, `dup_x2`, `dup2_x1`, `dup2_x2`, `swap`: `javac` emits none of them in code without calls, fields and arrays. Their handling (L2) is stated generically and was not run. M1-T2 tests them on classes assembled with ASM (its task text says so).
- The types come from the opcode in the literal lifter, which is enough for straight-line code; L1's "type from the verifier" is not exercised (no slot changes type in these programs). M1-T2 has `LocalsSlotReuse` to do.
- Only `javac` output. ECJ is not in the image yet (M2-T4), so how it compiles `x++ + x`, chained and compound assignments was not looked at. It may keep values on the stack longer or use other stack instructions; L2 and L3 are stated for any stack code for that reason, and M2's compiler diversity is the check.
- The validator and interpreter share an author with the rules. The JVM is the independent judge for meaning; the byte layout and the rule table have no such judge, and the reviewer is asked to read them.
- Not run: any Lean. The emitter and the runtime definitions are M1-T6 and M1-T3.
