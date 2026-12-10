# Value format

**Version string: `achates-value/0.1`** (M1-T4a settled every item that M1 uses; M3-T16a settled `B`, `S`, `C`, arrays, `void` outcomes and `post`, and M4-T15a settled objects, and M6-T4e the value of a node of a closed class tree (section 15), without a change of version, section 10. The Lean side is `lean/AchatesExec/Bridge/Json.lean`: M1-T4b for the M1 types, M3-T16b for the rest; it reads no object until the trusted builder of M4-T4b gives it section 5).

PLAN §4 D9: Achates defines its own JSON value format for the inputs and outputs of the runners (`achates jvm-run`, `achates run`) and for the conformance harness. It is small and documented, so that consumers can map their own formats onto it. Both runners, the comparator and the Lean bridge read and write exactly this format; nothing else crosses the boundary between the JVM side and the Lean side.

Status marks: **fixed** = decided by the plan and not to change without a plan change; **decided (M1)** = settled by M1-T4a and recorded in `docs/decisions.md`, changed only with a version change (section 10); **decided (M3)** = settled by M3-T16a, recorded in `docs/decisions.md` (decision "M3-T16a"); **decided (M4)** = settled by M4-T15a (decision "M4-T15a"); **open** = a later milestone decides it. Nothing marked open is to be relied on.

The Java codec is `frontend/value` (`achates.value.ValueCodec`). The shared test vectors are `tests/values/achates-value-0.1.ndjson`, `tests/values/achates-value-0.1-m3.ndjson` and `tests/values/achates-value-0.1-m4.ndjson` and `tests/values/achates-value-0.1-m6.ndjson` (section 11); the codec's tests pass every line of all four, and the Lean bridge every line of the first (and of the second from M3-T16b; the third when it reads objects). The fourth is the Java codec's: the bridge's node reader has the tests of `AchatesProof.BridgeM3` and `BridgeM6`.

## 1. Where values appear

- **Input line** (`in.ndjson`, one JSON object per line): one call of one method.
  `{"v":"achates-value/0.1","args":[<value>,…]}`. `args` follows the JVM parameter order, with `this` first for instance methods (PLAN §6.3). A constructor's `args` hold its own parameters and no receiver (section 5).
- **Output line** (`out.ndjson`, same order, one line per input line): the outcome of that call. The members are `v` and then exactly one outcome (section 1.2).
- The version string is on every line. A reader that does not know the version fails with a message naming both versions; it never guesses.
- **The method id does not travel in a line** (decided, M1). One input file is for one method: the runner is given the method id (`--method`), and the signature that types the lines comes from its descriptor. A line carries no id either: input line *n* and output line *n* belong together, and an output file has exactly as many lines as its input file. A runner that cannot produce an outcome for a line still writes a line for it (`timeout`, or `fail`, section 7). How the generated `Main` receives the method id is in `docs/naming.md` (M1-T6).

### 1.1 Input line

`args` has one value per parameter of the descriptor. An input line that has no `args`, or whose `args` has another length than the descriptor's parameter count, is an error (`missing-member`, `arity`).

### 1.2 Output line: the outcome kinds

| Kind | Line | Meaning |
|---|---|---|
| return | `{"v":…,"ok":<value>,"post":[<value>,…]}` | the call returned normally. `ok` is the return value, or `null` for a `void` method (`V` has no values; and a method that returns an array or an object may return `null`, which the reader tells from `void` by the return type, sections 4 and 5), or the constructed object for a constructor (section 5). `post` holds the updated arrays and objects of the written parameters (section 6); it is always present, and `[]` when no parameter is written |
| exception | `{"v":…,"throw":"<class>"}` | the call threw (section 7). No `post` |
| timeout | `{"v":…,"timeout":true}` | no outcome within the per-call timeout (section 8) |
| divergence | `{"v":…,"div":true}` | the model reports its bottom `div` (PLAN §4 D2; section 8) |
| failure | `{"v":…,"fail":"<code>"}` | the harness could not make the call into an outcome (section 7) |

An outcome kind is never a value of the result type: a thrown exception is not an `int` result with a special number, and `ok` with the string `"throw"` is an error. Exactly one of the five kind members is present. `post` goes with `ok` only.

## 2. Types

A value is always read against a type from the method's descriptor, so the encoding carries no type tags. The JVM type and the JSON encoding are one-to-one (section 3). The codec reads `Z`, `B`, `S`, `C`, `I` and `J`, an array of any of them with one or more dimensions (`[I`, `[[J`, up to 30 dimensions, so that a line stays inside the 32 levels of nesting that a reader accepts, section 9), and, from M4-T15a, a class type `Lp/A;` when the caller's class table (section 5) has the class `p.A` and it is *codable*; from M6-T4e a node of a closed class tree is codable too, and its values carry the class of their variant (section 15). A parameter or a return of another descriptor (`F`, `D`, an object of a class that is not codable or not in the table, `[F`, `[Ljava/lang/String;`, an array of objects `[Lp/A;`, `V` as a parameter, or an array of more than 30 dimensions) is the error `unsupported-type`; it is found when the signature is read, before any line. A reader that is given no table reads no class type, as before M4.

## 3. Primitives

*Fixed:* the value set of each JVM type is exactly the JVM's, so `int` is 32-bit two's complement and `char` is an unsigned 16-bit value. *Decided (M1):* the spellings below are confirmed as proposed.

| Type | JSON | Notes |
|---|---|---|
| `Z` boolean | `true` / `false` | at descriptor boundaries only (D10). Not `0` and `1` |
| `I` int | a JSON integer in −2147483648…2147483647 | canonical: no `+`, no leading zeros, no fraction, no exponent, not `-0` |
| `J` long | a decimal string (`"-9223372036854775808"`) | canonical: `-?(0|[1-9][0-9]*)`, not `"-0"`, no spaces, no `+`. A JSON number loses precision above 2^53 in most readers; the IR spells longs this way too (PLAN §6.1). A long is never a JSON number, also when it is small |
| `B` byte | a JSON integer in −128…127 | decided (M3): read like `I`, with the range of the type |
| `S` short | a JSON integer in −32768…32767 | decided (M3) |
| `C` char | a JSON integer 0…65535 | not a string: unpaired surrogates have no JSON string form. Decided (M3) |

A value outside the type's range is an error (`range`), reported by line; it is never wrapped. A `byte`, `short` or `char` is read as an `int` is, and the same rules hold (`-0`, a fraction and an exponent are `number-format`; a string or `true` is `type-mismatch`). A `char` is a number everywhere, also in a `char[]`. Every JSON integer is exact: the reader converts the digits, not a floating-point number.

## 4. Arrays

*Decided (M3).*

- **Spelling.** An array is a JSON array of its element values, each read against the element type: `[1,-2,3]` for an `int[]`, `["5","-1"]` for a `long[]`, `[true,false]` for a `boolean[]`, `[65,66]` for a `char[]`, `[[1],[],[2,3]]` for an `int[][]` (rows of any length). An empty array is `[]`.
- **`null`.** A null array is `null`, at the top and as a row of a nested array (`[null,[1]]`). `null` is never an element of an array of primitives (`[null]` for an `int[]` is `type-mismatch`), and never a scalar. The reader accepts `null` wherever an array is read, so that it can read what the JVM or the model produced; it is the generator that makes none where `nonnull(p)` holds (section 12).
- **A `void` return and a null array return are both `ok:null`.** The return type tells them apart: for `V`, `null` is the void marker and anything else is `type-mismatch`; for an array type, `null` is the null array. A `void` method never returns a value, so `ok:null` against `V` is the only line it can have.
- **Copies.** Arrays are copied on every crossing: the runner builds every array argument afresh from its value for each call (`docs/promise/assumptions.md` section 5), so two arguments never share an object, also when their values are equal, and an argument is never the object a previous call left changed. Aliasing between two arguments is therefore not expressible in the input; the heap-shape monitor (PLAN §9.2) handles sharing on the JVM side by its own means. An aliasing input, when needed for a `shared-vs-copied` witness, is built by the witness (`docs/fixture-format.md` section 8), not by a value.
- **Types are not in the value.** An empty `int[]` and an empty `long[]` are both `[]`; the descriptor tells them apart. Two arrays are equal when their elements are equal, element by element, rows included (a `null` row equals only a `null` row).

## 5. Objects

*Decided (M4, M4-T15a).* The objects of the classes that Achates analysed, which `docs/ir-spec.md` 2.6 calls object classes, restricted to the classes of M4: no inheritance, so every object is of a class whose superclass is `java.lang.Object` or `java.lang.Record` and whose fields are the ones it declares.

- **Spelling.** An object is a JSON object with one member per instance field, named as the class declares the field, whose value is read against the field's type: `{"x":1,"y":-2}` for `p.Point` with `int x, y`; `{"a":{"x":1,"y":2},"b":null,"len":"9"}` for a class with two `Point` fields and a `long`; `{"w":[1,2],"g":[["5"],null]}` for a class with an `int[]` and a `long[][]`; `{}` for a class with no field. A writer writes the members in the order of the class's fields (the `fields` of its class record, which is the class file's order), no whitespace; a reader accepts any order. The class's name is not in the value: the descriptor of the signature gives it (`Lp/A;`, the binary name with slashes), and the value of a class that is not a node writes no class (`docs/promise/soundness.md` section 7 says what rests on that). A value of a node does write the class of its variant: section 15.
- **The class table.** A reader of objects is given a *class table*: for each class its binary name (dots), its kind and its fields in declaration order, each with its descriptor. The caller builds it from the class records of the document that it runs (`docs/ir-spec.md` 2.6); the codec reads no document. The Java codec's table is `achates.value.ClassTable`.
- **Codable classes.** A class is *codable* when every one of these holds, and the codable classes are the greatest set of the table for which they do: its kind is `final` or `class`; its name is an ASCII binary name (section 7) and each field name is an ASCII identifier `[A-Za-z_$][A-Za-z0-9_$]*`; each field is a `Z`, `B`, `S`, `C`, `I` or `J`, an array of one of them (one or more dimensions, section 4), or an object of a codable class of the table, itself included (a class may hold its own type, and two classes each other). Not codable: `F`, `D`, a class that the table lacks (`java.lang.String`, a class the lifter did not analyse), an abstract class and an interface, an array of objects, a field of any of these, and a class with one such field at any depth. A signature that names a class that is not codable is `unsupported-type`, found when the signature is read; the message gives the reason.
- **A class of kind `class` is coded as one of kind `final` with the same fields** (decision "M4-leaf": a class that is not final is a type from the checker's leaf rule on, when no analysed class extends it). Both kinds have the same bytes for the same fields, and the format does not say which of the two a class is; whether an object of a leaf class is a type at all is the checker's (`docs/ownership.md`). That an object read or written here is of the declared class itself, never of a subclass, is the harness's to keep (`docs/fixture-format.md` 9.1, the rule for a `gen` hook, M4-T15b): this file cannot say it, because the value of such a class has no class. For a node it can, and does (section 15).
- **`null`.** A null object is `null`, at the top, in `args` or `post`, and as the value of a field of a class type (`{"v":1,"next":null}`). The reader accepts `null` wherever an object is read, so that it can read what the JVM or the model produced; the input builder permits a null root only for an IR `nullable` parameter and a null field only for an IR `nullable` field (section 13; `docs/promise/assumptions.md` section 5). `null` is never the value of a field of primitive type (`type-mismatch`). A null array in an array field is `null` as in section 4.
- **Errors, found as the object is reached** (section 9's order): a member that is no field of the class is `unknown-member`, a field that the object lacks is `missing-member` (unknown first, then missing, then the fields' values left to right); a value that is not a JSON object or `null` is `type-mismatch`; a field's value is read by its type's own rules, so `number-format`, `range` and `type-mismatch` apply to it, and the message names the path (`args[0].b.y`). A member name twice is `duplicate-member`.
- **Values, not references.** An object is a tree of fields: two fields that hold equal values hold two objects, a value cannot say that two places are one object, and a cycle cannot be written. The runner builds every object afresh for every call, as it builds arrays (section 4, "Copies"): no two arguments share an object, none is reachable from a static field, and an argument is never the object a previous call changed. Aliasing is not expressible in the input; an aliasing witness is built by the witness (`docs/fixture-format.md` section 8) and the heap-shape monitor watches sharing on the JVM side. The comparison of two objects is *equality by value*: the fields, by their types, at every level, arrays element by element; never identity, never the class (`docs/promise/same-behavior.md` section 2).
- **Instance methods.** The receiver is `args[0]`, of the declaring class's type (`Lp/A;`), then the parameters. A method that writes the receiver or an object parameter has it in `post`, whole (section 6).
- **Constructors.** The entry `p.A#<init>(desc)V` is a call of the constructor on an object that the harness made with every field zero (`0`, `false`, `null`), without running any constructor. The receiver is not an input: **a constructor's `args` hold its declared parameters only** (the IR entry has `this` first; the harness's JVM side and the model's runner both supply it), and the **constructed object is the result**: the outcome is `{"ok":{…},"post":[…]}` with the object after the constructor returned, read against the class type `Lp/A;` as the return type (the reader is given that type: for a constructor, `ret` is the class, not `V`), and the receiver is never in `post`, whichever the summary says (`docs/promise/same-behavior.md` 3.4; `docs/fixture-format.md` 9.1). A constructor that throws is `{"throw":…}` as any call is.
- **Arrays of objects** are not a type of the IR (`docs/ir-spec.md` section 1) and are not read: `[Lp/A;` is `unsupported-type`, and so is a field of that type.
- **Nesting.** Objects count as levels (section 9). The input builder's depth 3 (section 13) is far inside the limit; a class that holds itself, written 31 objects deep, is a `syntax` error.

## 6. Post-states

*Fixed (PLAN §6.3, §9.2):* after a call, the output holds the updated value of every **written** parameter, in parameter order, next to the return value. The comparator checks the return value, every updated parameter and the exception class, under the rules in `docs/promise/same-behavior.md`.

*Decided (M1):*
- M1 methods are static and write no parameter (scalars are passed by value), so `post` is `[]` on every `ok` line. The key is present on every `ok` line, so that the line does not change shape.
- **Decided (M3, M4).** `post` lists only the **written** parameters, in parameter order, so that it is aligned with the method summary's `writes` (PLAN §6.2) and not with the descriptor. A parameter the summary marks as unwritten is omitted. Only an array or an object can be written: a scalar is passed by value. Each entry is the array or the object as the call left it (`null` stays `null`; the rows of a nested array included; an object whole, every field, the fields of its nested objects and the arrays in its fields included, not only the fields that the call changed). The receiver of an instance method is a written parameter like another, at index 0, when the summary lists it. The object that a constructor builds is its result and never an entry of `post` (section 5). The reader is given the types of the written parameters and checks `post` against them (`arity`, `type-mismatch`, `range`).
- **Who knows which parameters are written.** Neither the line nor the method id says it: the caller does, from the manifest. `achates jvm-run --writes 0,2` and `JvmRunner.run(..., writes, ...)` take their 0-based indices in ascending order; a scalar or an index out of range is an error of the run (exit 2). The model's runner writes `post` for the parameters of its own summary of the method, and the differential compares the two lines, so a mismatch in the set of written parameters shows as `arity`, an unreadable line, never as a pass.
- **Only `ok` has a post-state.** A call that throws, times out or diverges leaves a `post` unspecified in v0.1 (below), however much the method wrote before. A `void` method that writes an array and returns normally is `{"ok":null,"post":[[…]]}`.
- After a `throw` the post-state is unspecified in v0.1 (PLAN §4 D2): a `throw` line has no `post`, and the comparator does not compare it.

## 7. Exceptions and failures

*Fixed (PLAN §4 D11):* an exception is its class name only, as the JVM binary name with dots (`java.lang.ArithmeticException`, `ex.MyException`). Messages, causes and stack traces are never part of a value and are never compared. The same-behavior rules compare exception classes only.

*Decided (M1):*
- **Class name spelling.** ASCII only: `[A-Za-z_$][A-Za-z0-9_$]*` segments joined by single dots. A nested class is `p.Outer$Inner`. A name with a slash, a leading, trailing or doubled dot, a leading digit, a space or a non-ASCII character is the error `bad-class-name`. A runner that catches a class with such a name writes `{"fail":"bad-class-name"}`.
- **`StackOverflowError` and `OutOfMemoryError` are not exception outcomes.** The manifest assumes `no_stack_overflow` and `no_oom`, so an input that triggers one is outside the verified domain. The JVM runner writes `{"fail":"stack-overflow"}` or `{"fail":"out-of-memory"}`; the comparator treats any `fail` as a mismatch to investigate, never as a pass and never as equal to another `fail`. The investigation adds an assumption on the input, bounds the fixture's input in its header (which is not an assumption, `assumptions.md` section 6), or finds a real difference.
- **`fail` codes** are a closed set: `stack-overflow`, `out-of-memory` (the JVM runner), `crash` (written by `achates run` for a call during which the model process died; the Lean executable cannot write it), `bad-class-name`. Another code is the error `bad-fail-code`.

## 8. Timeouts, divergence and how outcomes compare

**The rule that the table below implements is `docs/promise/same-behavior.md` section 5** (the differential run's table), with 3.1 items 1 and 2 for what "equal" means for an `ok` pair: the result and every `post` value, element by element. This file only spells the lines; if the two differ, that file is the promise and this file is wrong.

*Fixed (D13):* every call has a timeout (2 s by default). A timeout is a mismatch to investigate, never a pass. A JVM timeout paired with a model `div` is recorded as "both diverge", also to investigate.

*Decided (M1):*
- **Spelling.** `{"timeout":true}` and `{"div":true}`. The value is the literal `true`; `false` or any other value is an error. `timeout` is written by the runner that enforced the timeout (`jvm-run` for the JVM, `achates run` for the model executable). `div` is written by the model executable when the evaluation of the model returns the bottom of `JResult` (for example a fuel-exhausted fallback); the JVM never writes `div`.
- **"Both diverge" is not a line.** It is a verdict of the comparator on a pair of lines. The table is the whole rule; a pair not in it is a mismatch.

| JVM line | Model line | Comparator verdict |
|---|---|---|
| `ok` | `ok` | equal if `ok` and every `post` value are equal (arrays: same length, same elements, rows included; objects: every field equal by its type, at every level, section 5) |
| `throw` | `throw` | equal if the class names are equal |
| `timeout` | `div` | `both-diverge`: a mismatch to investigate |
| `timeout` | `timeout` | `both-timeout`: a mismatch to investigate |
| anything else | anything else | mismatch (the kinds differ, or either side is `fail`, `timeout` or `div` alone) |

- Only `ok` with `ok`, and `throw` with `throw`, can be equal. Model `div` against a JVM `ok` is a mismatch: the model diverges where the program returns.

## 9. Encoding rules

- UTF-8, one JSON value per line (NDJSON), `\n` line endings, no trailing whitespace. The last line ends with `\n`. A blank line is a line, and an error (`syntax`); an input file and its output file have the same number of lines.
- **Writers** (canonical form): no whitespace outside strings; members in the order this file lists them (`v`, then `args`; `v`, then `ok` and `post`, or `throw`, `timeout`, `div` or `fail`); strings without escapes (every string of a line is ASCII without `"` or `\`). Equal values are written as identical bytes, so that the gate can compare runs.
- **Readers** accept insignificant whitespace (space, tab, carriage return) and any member order, and must not depend on either. They reject: a member name twice, a member the line's kind does not have, and every spelling in section 3 that is not canonical. Numbers have the JSON grammar and no more. JSON string escapes are read as JSON says (`1` is `1`), and a value that is read that way and written back is the canonical form: a line that is valid and not canonical is given in the vectors with its canonical text.
- No comments, no NaN or infinity (there are no floating-point types in v0.1, PLAN §3.2). Nesting of more than 32 levels is a `syntax` error: the line's object and its `args` or `post` array are two levels, so an array of 30 dimensions is the deepest that fits (section 2). An object is one level and so is each of its array fields' dimensions: a chain of 30 objects in an argument, the last one's field `null`, is the deepest that fits (every value counts, a scalar or a `null` too). The value of a node is two levels, the object that holds the class and the object of the variant (section 15), so a chain of nodes is half as long. **A writer that would write a value deeper than that fails** (the Java codec throws `IllegalArgumentException`) rather than write a line that no reader accepts; a harness keeps its objects inside it (section 13).
- **Errors.** Each one has a stable id, named in the vectors, and a message that starts with the id: `id: detail`. A file-level report prefixes `line <n>: ` (1-based). The order in which a reader finds them is: JSON errors (`syntax`, `duplicate-member`), then `version`, then unknown and missing members of the line (`unknown-member`, `missing-member`), then the outcome kind (`bad-outcome`), then the values left to right, depth first, an object's members in the order of its class's fields (`type-mismatch`, `number-format`, `range`, `arity`, `bad-class-name`, `bad-fail-code`, and, for an object, `unknown-member` and then `missing-member` as the object is reached, before its fields are read); `unsupported-type` is found when the signature is read, before any line.

| Id | When |
|---|---|
| `syntax` | not one JSON object; malformed JSON (bad number grammar such as `01`, `+1`, `0x10`, `NaN`; single quotes; a trailing comma; characters after the object); nesting too deep |
| `duplicate-member` | a member name twice in one object |
| `version` | no `v`, `v` not a string, or `v` is another version (the message names both) |
| `unknown-member` | a member that the line's kind does not have (`post` beside a non-`ok` kind is `bad-outcome`, not this); a member of an object that is no field of its class (the class is never a member of an object that is not the value of a node: `{"class":…}` is this error); in the value of a node, more than one member, or one that names no variant of the node (section 15) |
| `missing-member` | `args` is absent from an input line; `post` is absent from an `ok` line; a field of the class that an object lacks; a value of a node with no member (section 15) |
| `arity` | `args` or `post` has another length than its types |
| `type-mismatch` | the JSON kind is not the type's spelling (a string for `I`, `B`, `S` or `C`, a number for `J`, `0` for `Z`, `null` for a non-`void` `ok` of a non-array type or as an element of a primitive array, a non-array for an array type, a non-object for a class type (`null` is an object), `null` for a field of primitive type, a payload of a node's value that is no object (`null` too, section 15), a value for a `void` `ok`, `timeout`/`div` not `true`, a non-string `throw` or `fail`) |
| `number-format` | a JSON integer with a fraction or an exponent (`1.0`, `1e3`) or `-0`; a long string that is not `-?(0|[1-9][0-9]*)` or is `"-0"` (`""`, `"+5"`, `"05"`, `" 5"`, `"0x10"`) |
| `range` | an integer outside its type |
| `bad-class-name` | a `throw` class that is not an ASCII binary name (section 7) |
| `bad-outcome` | no kind member, more than one, or `post` beside a kind other than `ok` |
| `bad-fail-code` | a `fail` code outside the closed set (section 7) |
| `unsupported-type` | a descriptor the codec does not read (section 2): `F`, `D`, an object whose class is not codable or not in the table (every object when the reader has no table), an array of objects, `V` as a parameter, an array of more than 30 dimensions |

## 10. Changes to this format

The version string changes when a reader of the old version would misread a line of the new one. A change to a **fixed** item is a plan change. Record every change in `docs/decisions.md` with the date and the versions. A change to a **decided (M1)** item changes the version and the vector file together. M3-T16a added what the version string already promised (the readers of `B`, `S`, `C` and of arrays, `void` outcomes with `post`) without a new version: a reader of `achates-value/0.1` that does not have them refuses the signature with `unsupported-type` before it reads a line, so it never misreads one. The vectors that expected `unsupported-type` for those types moved to the M3 file as valid and invalid lines (decision "M3-T16a"). M6-T4e added the value of a node the same way (section 15): a reader that does not know nodes finds an abstract class that is not codable, refuses the signature with `unsupported-type` before it reads a line, and the lines of every other type are unchanged. M4-T15a added objects the same way (section 5): a reader that has none refuses the signature with `unsupported-type` before it reads a line, the lines of every earlier type are unchanged, and the vectors of the earlier files all stay valid and keep their errors (the M1 file's `unsupported-type` vectors for `Ljava/lang/Object;` stay so: the reader of that file has no class table). The one change to an existing message is that a `range` message now starts with the path of the value (`range: args[0].x: 2147483648 is outside int`); the id is the vectors' and the message is not. A change to a line that an M1 reader accepts would need a version.

## 11. Test vectors

`tests/values/achates-value-0.1.ndjson` (the M1 types, every outcome kind, every error id), `tests/values/achates-value-0.1-m3.ndjson` (`B`, `S`, `C`, arrays, `void`, `post`) and `tests/values/achates-value-0.1-m4.ndjson` (objects) and `tests/values/achates-value-0.1-m6.ndjson` (nodes) are the shared test of every reader and writer of this format. All four have the layout below; a reader passes the format when it passes the files it claims (every reader of objects passes the third, every reader of nodes the fourth). It is NDJSON; each line is one object:

| Member | Meaning |
|---|---|
| `name` | unique, lower-case, dash-separated |
| `dir` | `in` (an input line) or `out` (an output line) |
| `sig` | a method descriptor that types the line, such as `(IJZ)J`; the parameters type an `in` line, the return type an `out` line (`V` for `void`) |
| `post` | for `out`: the descriptor characters of the written parameters, in order (absent means none) |
| `line` | the exact text of the line, without its `\n` |
| `error` | present for an invalid line: the id of the error the line must fail with (section 9) |
| `canonical` | for a valid line that is not canonical: the bytes a writer produces for the value that was read; absent means `line` is canonical |
| `classes` | only in the M4 and M6 files, on a line with `dir` `classes` (which has no `sig` and no `line`): the class table that types every vector after it, up to the next such line. An array of `{"name":"p.A","kind":"final","fields":[{"name":"x","type":"I"},…]}`: the binary name with dots, the kind of `docs/ir-spec.md` 2.6, and the instance fields in declaration order with their descriptors in the class file's spelling (`Lp/B;`, `[I`, `Ljava/lang/String;`). In the M6 file a node's entry has the kind `abstract`, `"sealed":true`, `"permitted":[…]` (the binary names, in the order of the class record) and no field |

A reader passes the file when it (1) reads every valid `line` against its `sig` (and, in the M4 file, the class table in force) and writes the value back as exactly `canonical` (or `line`), and (2) refuses every invalid `line` with exactly its `error`. An `unsupported-type` vector fails while the signature is read, before the line. The file covers the edge values of each M1 type (0, ±1, `MIN`, `MAX`, and for `long` 2^53 and its neighbours), every outcome kind and every error id. The file is ASCII. The Java codec's tests read the three files; the Lean bridge (M1-T4b, in the gate through M1-T5b) reads the first, and reads the second from M3-T16b. The third is the Java codec's alone until the bridge reads objects (M4-T4b's bridge), and the fourth is the Java codec's.

## 12. Inputs for array parameters

*Decided (M3).* The differential run builds its inputs from the parameter types (PLAN §9.2). For a parameter of an array type the rules are these; `frontend/diff` (`ArrayInputs`, `DiffInputs`) implements them, and its tests check them.

- **Satisfy the manifest's words** (`docs/promise/assumptions.md` section 5). A parameter the IR marks `nullable` gets a `null` root among its inputs. An unmarked parameter never does. No nested array row is null under `nonnull(p)`, even for a nullable root. Every array is built afresh by the runner (section 4). Every `byte`, `short` and `char` is in its type's range (`in_range(p)`), which the reader enforces on every line.
- **Edge values first.** The curated arrays come first, in this order: `null` (nullable only), then for each length in 0, 1, 2, 3, 5, 8, 17 (the larger one last) five fills: the first edge value of the element type throughout; the edge values in order; every third edge value from the second; an ascending ramp; a descending ramp (folded into the element type's range). The edge values are those of the scalar type (`0`, ±1, ±2, `MIN`, `MAX` and their neighbours, 31/32/33/63/64, the powers of two; a `byte`, `short` and `char` the ones that lie in their range).
- **Nested arrays.** The outer length is 0, 1, 2 or 3; the rows are taken from six of the row type's curated arrays, spread evenly (so rows differ in length), by three patterns: in order, in order from the third, and the longest one throughout. An IR nullable parameter adds `null` as its first root candidate, without null rows. The older explicit array option for a parameter with no `nonnull(p)` also permits null rows; it is separate from the IR flag.
- **Rows of several parameters** are the curated diagonals of PLAN §9.2, as for scalars (`docs/conformance-format.md` section 5), with an array parameter as a coordinate over its curated list. A method with an array parameter has no exhaustive part. Then, for the quick and deep profiles, seeded random rows: each coordinate is, with equal probability, a curated value or a random one (a length from the lengths above, each element an edge value or uniform with equal probability), from the same stream rules as for scalars.
- **Pinned inputs come first** and are not bounded; they are read against the types like any line.
- **Bounds** (`docs/fixture-format.md` section 9.2) apply: the range of an array parameter bounds its elements, `len(p)` the innermost lengths (the lengths above that lie inside the range, and its ends and the lengths next to them).
- **Scalar parameters of type `B`, `S` and `C`** use the same edge and random rules as `I`, inside their own range, and an exhaustive small domain of 256 values (all bytes; a `short` and an `int` the bytes `−128…127`; a `char` `0…255`).

## 13. Inputs for object parameters

*Decided (M4-T15b; this section is the pointer, the rules are `docs/fixture-format.md` 9.1).* The differential run builds an object parameter from its class (the `gen(int seed)` hook first, then the default builder: only IR nullable fields may be null, every object distinct, depth 3) and reads it back as a value of section 5, so that the JVM and the model get the same fields. Every object that the harness makes is of the declared class itself, and the harness checks the classes of a hook's result before the call. None of this changes a line: the lines are the ones of section 5, and for a node the ones of section 15, whose builder rules are in `docs/fixture-format.md` 9.1.

## 14. Nullable and unsigned boundaries (M6)

The flags come from the validated IR parameters and class fields, never from a
Kotlin name or the presence of `nonnull(p)` in the manifest. That word remains
listed for a nullable reference too; its two parts except the marked parameter
root and marked fields respectively (`docs/promise/assumptions.md` section 2).

- A nullable array or object uses JSON `null` for Lean `none`, and the existing
  array or object encoding for `some value`. No `none`/`some` JSON tags are added.
  The codec already reads and writes these values for inputs, results, fields
  and `post`. It may read a manually supplied input outside the assumptions;
  the generator is what satisfies them.
- `diff`, and `evidence` through the same differential inputs, put `null` first
  in a marked parameter's curated candidates (after pinned regression lines).
  Every unmarked root, including `this`, remains non-null. Nullable array roots
  still have non-null nested rows. No array element has a flag.
- The default object builder alternates a marked field between null and a
  populated value by the parity of its field seed (root seed plus declaration
  index). It may leave that field null at the depth bound. The hook's fields
  obey the same nullability checks; non-null fields are checked recursively,
  and a nullable array field still cannot contain a null row. Primitive fields
  marked unsigned use unsigned boundary edges. Fields without flags keep their
  earlier seed and construction rules.
- Unsigned `B`, `S`, `I`, `J` inputs start with the bit patterns for 0, 1,
  2^(w−1)−1, 2^(w−1), 2^w−1 and their neighbours, then the existing edges without
  repetitions. The spellings stay signed decimal carriers: UByte 255 is `-1`,
  UInt 2147483648 is `-2147483648`, ULong 18446744073709551615 is `"-1"`.
  Descriptor ranges and the existing quoted-long rule stay in force. The
  unsigned flag changes no operation or comparison: equal carriers have equal
  bits. Fixture bounds still restrict generated values.
- `jvm-run` reads those same input lines; `--ir` carries the field flags and
  parameter positions to its worker. It takes an explicit input file, not a
  generated set. Its written parameters use their entry references: a written
  nullable parameter that was null at entry has JSON `null` in `post`, compared
  with the model's `none` by the T? row of `same-behavior.md` 3.1 item 2. A
  non-null post value is a mismatch against that null.

The worker shape includes every input and field flag in its serialized metadata
and memo identity. Without flags its wire bytes and every generated input line
retain their prior content (R11); no profile count or budget changes.

## 15. Nodes of closed class trees (M6-T4e)

*Decided (M6, M6-T4e), under promise v4* (`docs/promise/same-behavior.md` section 2, the row for an object of a node; `docs/naming.md`, "Node boundaries"; `docs/ownership.md` 3.1). A node `N` of a closed class tree (`docs/ir-spec.md` 2.6.1) is a type of parameters, results, fields and written parameters. Its value is `null`, or **one object whose one member is the binary name of the variant it stands for, with that variant's object as its value**:

```
{"p.A":{"x":7}}        a value of N that stands for an object of the variant p.A, with x = 7
{"p.B":{"x":7}}        a different value: the variant p.B with the same fields
null                    the null of N
```

- **The class is part of the value.** The promise compares a node's object by its variant and that variant's fields, never by the fields alone: two variants with equal fields, or with no field at all, are two values, and the comparator (equality of the data, section 8) tells them apart. The class is a member of its own, outside the variant's fields, so a field whose name is spelled like the class does not collide with it (`{"X":{"X":9}}` is the variant `X` with `X = 9`). The class is always the **final variant**: an intermediate node is never named, and neither is the node of the signature.
- **Class table.** A node's entry has the kind `abstract`, the mark `sealed` and the `permitted` list of its class record, in that order, and no instance field (the Java codec: `ClassTable.Layout(name, kind, fields, sealed, permitted)`). A node is *codable* when its entry is abstract and marked, declares no field, has a non-empty list that names no class twice, and every entry of the list is an entry of the table that is codable and either of kind `final` (a variant) or itself a codable node; the codable classes remain the greatest set of section 5, so a variant or a node whose list or fields name a class that is not codable is not codable. A sealed interface, a class that is not abstract and a node with a field are not codable (`unsupported-type`, with the reason). The **variants** of a node are the final classes below it, in the order of a depth-first walk through the lists with each intermediate node in place (`docs/naming.md`, "Closed class trees"); a class named in two lists is one variant, found at its first place. Recursion through nodes is not excluded by this file (the checker excludes it); depth is bounded by section 9.
- **Reading.** A value of a node's type is read as follows, in this order, and the first failure is the error (section 9's order for the rest):
  1. `null` is the null of the node;
  2. a value that is no JSON object is `type-mismatch`;
  3. an object with no member is `missing-member` (the class of the variant); one with more than one member is `unknown-member`;
  4. the member's name must be a variant of **this** node: another name (the node's own name, an intermediate node, a variant of another tree, the untagged fields of a variant such as `{"x":7}`) is `unknown-member`, found before the payload is looked at;
  5. the payload must be a JSON object, `null` included: any other value is `type-mismatch`;
  6. the payload is read as the object of that variant (section 5): `unknown-member`, `missing-member`, then its fields' values. A class member twice is `duplicate-member`, as any member twice.

  The class is chosen before any field is read, so a payload is never read against another variant's fields. A message names the path through the class (`args[0].t.p.A3.s.p.B.x`).
- **Writing.** `{"` + class + `":` + the variant's object, written by section 5 (the fields in declaration order) + `}`; `null` for the null. No whitespace; the class has no escape (section 7's spelling).
- **A variant-typed boundary keeps the object of section 5.** A parameter, result or field whose type is a *variant* (`Lp/A;`) is read and written as `{"x":7}`, with no class, and `{"p.A":{"x":7}}` there is `unknown-member`: its class is known from the descriptor. Only a place whose type is a node has the class in its value. The model converts between the two representations at an ordinary class flow (`docs/naming.md`, "Injection"); the value format has nothing for it.
- **Nesting.** A node's value is two levels (the object with the class, and the object of the variant). The writer fails with `IllegalArgumentException`, as for any value over the limit, rather than write a line that no reader accepts.
- **Inputs (the harness of `docs/fixture-format.md` 9.1).** The default builder makes a node's parameter as **one of its variants, each in turn**: seed `s` takes variant `s mod n` of the order above, built by the ordinary rules for that variant (its `gen(int)` hook, else its no-argument constructor and fields); a node-typed field takes its variant from its field seed (the root seed plus the field's declaration index), and a field the IR marks `nullable` alternates null and a variant as every nullable field does. A `static N gen(int)` hook of the node itself comes first (rule 1), and what it returns must be an object of exactly one variant of the node. Every object the harness makes or reads is checked to be of exactly such a class before the call; a class that is no variant of the node's tree, a subclass of a variant, or a hidden or anonymous class is a fixture error. The JVM side writes the actual runtime class of every node-typed object, a result or a written parameter included, and the model's runner writes the constructor's variant; the comparator sees two values, and unequal classes are a mismatch.
- **The Java codec.** A value of a node is `Datum.Obj` with `variant()` the binary name (null for every other object), so two variants with equal fields are unequal data; `ClassTable.variants` gives the order and `ClassTable.variant` builds a value. The vectors are `tests/values/achates-value-0.1-m6.ndjson`.
