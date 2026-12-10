# The Lean side of the value format for M3, checked (M3-T16b)

What was inspected before `lean/AchatesExec/Bridge/Json.lean` learned `B`, `S`, `C`, arrays, `void` outcomes and `post`, what Lean taught on the way, and what was run against the result. Everything ran in the agent image: Lean v4.34.1 (D0), JDK Temurin 21.0.12.1+1. The scratch programs are committed next to this file, in `docs/notes/value-bridge-m3/`, and run outside the gate (the guards and theorems of `lean/AchatesProof/BridgeM3.lean` and `BridgeM3Vectors.lean` are in it).

| File | What it is |
|---|---|
| `Vectors.lean` | a vector file through the bridge, in the words of the Java `VectorTest` (`in`: parameters of `sig`; `out`: return part and `post`); the file is read with `Lean.Json`, never with the reader under test |
| `gen_guards.py` | writes `lean/AchatesProof/BridgeM3Vectors.lean`, one `#guard` per line of `tests/values/achates-value-0.1-m3.ndjson` (the file's SHA-256 is in its header) |
| `fuzz.py`, `Diff.lean` | the seeded generator of adversarial lines over the M3 types, and the bridge's verdict on a case file in the words of the reviewer's `Diff.java` (`tests/fixtures/review/M1-T4b/`, which prints the Java codec's, and is used as it is) |
| `Members.lean` | the time of `Json.parse` on an object of *n* members |
| `mutate.py` | the one-line mutants of what this task changed in `Json.lean` |

## What was read

- `docs/value-format.md` in full (the M3 sections 2 to 4, 6, 8 and 12 as M3-T16a wrote them), the Java codec after M3-T16a (`ValueCodec.value`, `ValueType.read`, `Outcome`) and both vector files (185 and 135 lines), `docs/decisions.md` "M3-T16a" and "M1-T4b", the reviewer's `tests/fixtures/review/M1-T4b/` (`Props.lean`, `Vectors.lean`, `Diff.lean`, `known-diff.tsv`, `run.sh`), `lean/Conformance/Main.lean`, `lean/AchatesExec/Java/Array.lean` and `docs/naming.md` "Arrays (M3)".
- The Lean reader follows the Java codec's *order* of checks, as before: JSON errors left to right (a duplicate member at its second occurrence, once its value is read), then `version`, `unknown-member`, `missing-member`, the outcome kind, the arity, then the values from left to right: an array's elements in order, rows included, the first error ends it. For `ok` the value is read before `post`.
- **What the vectors and the Java codec leave to the Lean side**, and how it was settled:
  - *A `short` and a `char` are one Lean type.* `JShort` and `JChar` are both `BitVec 16` (`Java/Prim.lean`), so a type class chosen by the Lean type of a parameter cannot say which range to read: the old `Codec`, `Params` and `Ret` have **no instance for any narrow type**, and `tests/fixtures/review/M1-T4b/Props.lean` pins that (`#check_failure (inferInstance : Params (BitVec 16 × Unit))`). The new typed layer is chosen by the format type, a term (`Ty`), and computes the Lean types from it.
  - *The result of a method that writes parameters* has no spelling in PLAN §6.3 for a `void` method or for exactly one component. `Comps` settles it: none is `Unit`, one is itself, more are right-nested with no `Unit` at the end (`docs/naming.md`, "Typed functions, by format type").
  - *An array longer than 2^31 − 1 elements.* A `JArray` cannot hold it (D4), the Java side cannot build it, and a line that long is far larger than memory. The reader does not count: `Ty.ofVal` refuses it and `respondOn` reports `type-mismatch "internal: …"`. `readVal_hasTy` and `Ty.ofVal_toVal` say that this is the only way `Args.ofVals` can fail on what `decodeInput` read.
  - *`Serve.lean` needs no change*: it moves lines between the entries and stdin and stdout, and knows no type. (The task text names it with `Json.lean`; the new typed layer is in `Json.lean` because it is the same layer as `Codec`, `Params`, `Ret` and `respond`, which are there.)

## Lean facts found while writing it

- **`deriving DecidableEq` does not apply to an inductive type that contains itself in a `List`** (`Val.arr (elem : Ty) (items : List Val)`) in Lean v4.34.1: "None of the deriving handlers for class `DecidableEq` applied". `deriving BEq` does. A mutual structural definition of `decEq` and `decEqList` (about 40 lines, the cross cases grouped with `Val.noConfusion`) gives the instance, and the kernel checks that every answer carries its proof; `Outcome`'s `deriving DecidableEq` works over it.
- **`deriving Repr` for that type compiles but makes a `partial` instance, and a `partial` definition is an `opaque` constant.** `AchatesProof.Sealed` (M3-T2) scans every `opaque` constant of the library and failed: "Bridge.instReprVal.repr: an opaque constant that is not a holder". `Val.reprPrec` is written by hand, structural through `List.attach`.
- **`List.attach` makes a definition well-founded, and a well-founded definition has equation theorems of its own.** `writeVal` and `Val.reprPrec` were first written with `items.attach.map fun ⟨x, _⟩ => …`; Lean then generated `Bridge.writeVal.eq_def` and `Bridge.Val.reprPrec.eq_def`, and the reviewer's `tests/fixtures/review/M3-D2spike/tools/Library.lean` (a gate step) refused them: "a theorem of the library that is not a csimp theorem" (the library holds definitions only, D7). Both are now **mutual structural recursion** over `Val` and `List Val` (`writeVal` with `writeItems`, a loop that keeps the text so far; `reprPrec` with `reprItems`), which generates no theorem. The reader's recursion is structural on the *type* (`readVal` calls itself on the element type inside `readEach`'s reader argument, eta-expanded: a partial application of the recursive function is not accepted). `Val.decEq` was mutual structural from the start.
- **`abbrev` type-level functions by recursion unify with concrete types** (`Ty.toType`, `Args`, `Comps`, as `JArrayRefN` does): `JResult (JInt × JArrayRef JInt)` is accepted where `JResult (Comps (ret.toList ++ ws))` is expected, because `Option.toList (some t) ++ ws` reduces to `t :: ws` by `whnf`.
- **The descriptor reader is one structural loop on the characters** (`Ty.readAll`: `[` adds a dimension, a letter ends a type, the end of the text is an error inside an array type). A first version read one type at a time with a fuel equal to the length of the text; a mutant that returned a type at the end of the text inside a bracket survived, because that branch cannot be reached (the fuel is always the number of characters left). The loop has no such branch.
- **`Std.Data.HashSet` is allowed in `AchatesExec`** (`AchatesProof/ExecImports.lean` accepts `Init`, `Std` and `AchatesExec`; decision `M1-plan` item 1: "`Init`/`Std`"). The module's header said "`Init` only"; it says what it imports now.
- `JShort` and `JChar` print the same; `BitVec.repr` prints hexadecimal (`0x00000005#32`), which is what the guards on `reprStr` pin.

## Runs

### The vectors

`lake env lean --run docs/notes/value-bridge-m3/Vectors.lean <file>`: `achates-value-0.1.ndjson` 185 lines, 0 failed; `achates-value-0.1-m3.ndjson` 135 lines, 0 failed. The same 135 lines are `#guard`s in `AchatesProof/BridgeM3Vectors.lean` (generated), so `lake build AchatesProof`, a gate step, runs them; the file's lines that are not their own canonical text also get a second guard for the fixed point.

### Differential fuzz against the Java codec: 2,000,000 lines

`fuzz.py` mutates canonical lines over `Z`, `B`, `S`, `C`, `I`, `J` and arrays of up to three dimensions (input lines, `ok` with and without `post`, `throw`, `timeout`, `div`, `fail`; a twentieth of the cases have another signature than the line was made for), by edits of the text and by replacing one value token with another (`null`, `[]`, `[null]`, out-of-range numbers, strings, `-0`, `01`, `1.5`); a part is respelled (whitespace, `\u00xx` escapes, which cannot spell a surrogate). `Diff.java verdict` (the Java codec, compiled from `frontend/value/src/main`) and `Diff.lean` print `OK <canonical>` or `ERR <id>`; `cmp` on the files.

| Seeds | Lines | Accepted | Differences |
|---|---|---|---|
| 11 to 15 (text edits mostly) | 5 × 200,000 | 84,486 / 84,451 / 84,308 / 84,719 / 84,502 | 0 |
| 21 to 25 (value tokens too) | 5 × 200,000 | 64,129 / 63,849 / 63,955 / 63,801 / 64,047 | 0 |

The ids seen in the second set: `OK` 319,781; `syntax` 300,950; `type-mismatch` 236,305; `version` 62,836; `arity` 31,491; `range` 18,302; `unknown-member` 11,093; `number-format` 10,659; `bad-fail-code` 6,616; `bad-class-name` 1,714; `duplicate-member` 196; `bad-outcome` 57. Neither `missing-member` nor `unsupported-type` occurs in the generated verdicts (a damaged member name is an unknown member, and the generator writes only supported descriptors); the vectors and the guards cover both.

### Descriptor strings

`Ty.ofDescriptors` against `ValueType.ofDescriptors` through the same driver: 100,000 random strings over `ZBSCIJFDVL;/i[ ` (a tenth of them 25 to 40 characters, a fifth with 28 to 33 brackets before a letter), each as the parameters of an `in` case and as the `post` descriptors of an `out` case, with 0 to 4 values on the line (so that the count of types shows as `arity` or `OK`): 200,000 cases, 0 differences (164,330 `unsupported-type`, 28,528 `arity`, 3,866 `type-mismatch`, 3,276 `OK`).

The ten fuzz seeds above were run again on the final reader (after the descriptor reader lost its fuel, see "The mutants"): 0 differences.

### The time of the duplicate check

`Members.lean`, in the interpreter (`lean --run`), an object of *n* distinct members and the same with the first repeated at the end:

| *n* | distinct | first repeated | before (`acc.any`, M1-T4b review, compiled) |
|---|---|---|---|
| 1,000 | 14 ms | 15 ms | 64 ms |
| 4,000 | 74 ms | 68 ms | 1.0 s |
| 16,000 | 343 ms | 436 ms | 22 s |
| 64,000 | 1,330 ms | 1,478 ms | |
| 200,000 | 4,460 ms | 3,903 ms | did not finish |

Linear. `BridgeM3.lean` has the guards at 30,000 members (a quadratic reader would not finish them), the first and the last of many repeated, the second occurrence against a later syntax error, and an inner object with a set of its own.

## The mutants

One-line mutants of what this task changed (`mutate.py`; the list is in the script), each built alone in a scratch copy of `lean/` with `lake build AchatesProof.Bridge AchatesProof.BridgeM3 AchatesProof.BridgeM3Vectors`. "Killed" means the build fails on a guard or a theorem. **68 mutants, 68 killed, 0 survived.** In groups (the names are those of `mutate.py`):

- the narrow integers (16): the range of `char` (`-1`, 65536, no test), of `short` (32768, −32769, `<`), of `byte` (128, −129, `<`, no test); a non-canonical number accepted; a `short` read in `char`'s range and the reverse; a `byte` or a `char` read from a string; `null` read as a `char`.
- arrays, reading (6): `null` refused; a non-array read as the null array; an element `null` read as an `int`; the elements returned in reverse, with the first dropped, with an error ignored.
- arrays and narrow types, writing (10): a `char` written signed; a `short` and a `byte` unsigned; `;` for `,`, no separator, a leading separator; `(` and `)` for the brackets; the last element dropped; `null` written as `[]`; a long array element unquoted.
- the types (17): 31 or 29 dimensions; `<` against `≤`; no test; a bracket at the end of a descriptor accepted; brackets that do not add; a letter that keeps the dimensions; an error that ends the list; two brackets for one; trailing types accepted; `V` that is not `void`, and `[V` that is; `C` read as `short`, `S` as `char`, `B` as `int`, `F` as `int`; `spelling` of an array without the bracket.
- the duplicate check (5): off; names never recorded; tested before the value is read; one set for an object and its members; the members in reverse order.
- the typed layer (14): the null array written as an empty one; elements dropped; `char` written as `short`; the type of a null or an array not compared; a too long array answered as the null reference (killed by `Ty.ofVal_arr_not_null`: no list of 2^31 elements can be built to test it); the components in reverse, the last dropped, the value sent to `post`, `post` dropped, the first component only; a `throw` as `div` and `div` as a `throw`; the arity unchecked.

The first run (65 entries, each built alone, about a minute each) was on the revision before the descriptor reader lost its fuel: three entries were not Lean (a type error; two that break the structural recursion of `readVal`) and were dropped, and one mutant survived there. `readOne-bracket-at-end-ok` returned a type at the end of the text inside a bracket, a branch that cannot be reached (the fuel was always the number of characters left), so the reader was rewritten as one loop without fuel and the mutant has no place to stand. Two more survived: `ofVal-null-skips-type-check` (the element type of a null array was not compared: no guard converted a `Val.null` of another type; guards added) and `ofVal-too-long-ok-impossible` (the too long array: the theorem above); and `args-ofVals-wrong-order`, which adds a case that the next one makes unreachable, an equivalent mutant, and is not in the list. The 20 mutants that touch the descriptors, `Ty.ofVal` and `Ty.toVal` ran again on the final descriptor reader, and the 10 of the writer ran again after `writeVal` was rewritten (below); the others do not touch a line that changed, and the proof modules only gained guards.

## What the reviewer of M1-T4b's set does now

`tests/fixtures/review/M1-T4b/known-diff.tsv` lists, since M3-T16a, 70 lines of `B`, `S`, `C` and array signatures on which "the Java codec reads them and the bridge refuses them until M3-T16b", each with the bridge's verdict (`ERR unsupported-type`). The bridge reads them now, so the lines fail as listed, and the set's `Diff.lean` reads a return type of one character only (`[c]`), so an array return is still `unsupported-type` there. Both are the reviewer's to change (`docs/reviews/M3-T16b.md`, "For the reviewer"); `Diff.lean` in this directory is the reader that reads whole return parts, and `fuzz.py` gives the cases. This is not a defect of the bridge: the set pinned the refusal until this task.
