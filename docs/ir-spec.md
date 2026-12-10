# IR specification: `achates-ir/0.1`

The authority for the IR that `achates extract` writes and that `achates validate-ir`, `check` and `lean` read (PLAN §6.1, §6.5). Written in M1-T1a from the JVMS (SE 21, chapters 2, 4.10 and 6), PLAN §1.2, §3.1, §3.3, §4 (D10, D12), §6.1–§6.3 and §7. M2-T1a added control flow and static calls: the nodes of 3.2.2 and 3.3, nesting and outlining (3.5), the rules L14 to L20 of section 6, the refusals of section 7, the rules of section 10a, the examples `m2-…` of section 11 and the structurer's policy (section 13). M2-T2b added `nop` (the row of section 6's table and L21; no node, no change to the document). M3-T1a added arrays, the narrow types, the null tests and `void`: the types of section 1, the place `elem`, the expressions `alen`, `newarray` and `multianewarray`, the conversions of 3.2.1, the condition `nullcmp` (3.2.2), the statements `store` and the three checks (3.3), the heap in section 4, the rules L22 to L29 of section 6, the refusals of section 7, the rules of section 10b and the examples `m3-…` of section 11. M4-T1a added objects and what they bring: the type `L<class>;`, the document member `classes` and its class records (2.1, 2.6), the leading parameter `this` (2.3), the place `field`, the expression `new`, the statement `throw` and the instance `call` with its `dispatch` (3.1 to 3.3), the meaning of objects, of calls that write the heap and of `throw` (sections 4 and 5), the rules L30 to L39 and the amended L1, L2, L12, L15, L19, L22 and L29 of section 6, four reason codes and the closure over instance callees and the platform (7, 7.1), the rules of section 10c and the examples `m4-…` of section 11. The JSON Schema resource and the records of `frontend/ir` (M1-T1b, M2-T1b), the lifter (M1-T2, M2-T1d, M2-T1e), the structurer (M2-T2a) and the emitter (M1-T6, M2-T3b) implement this file; where they disagree with it, this file is right and they are wrong.

## 0. Scope, authority and versioning

`lean/AchatesExec/Sem.lean` is the executable reading of sections 4 and 5; this text remains the authority.

- **What the IR is.** A method-at-a-time, typed, stack-free form of a JVM method in which every check that can throw is an explicit statement (PLAN §6.1), so that the emitter and the proofs can see it. One JSON document holds the methods of one `achates extract` run.
- **The M1 subset.** This file defines two things: the *shape* of every construct the IR will have (sections 3 and 8) and the *subset* a document may contain (sections 3, 10, 10a). A reserved construct (section 8) is invalid: the validator names it as reserved. The M1 subset is exactly: `int` and `long` constants; loads of and assignments to locals; the `int` and `long` arithmetic, bitwise and shift operations; `i2l` and `l2i`; the `boolean` boundary conversions `ofBool` and `toBool` (D10); `check.divisor`; and one `return` that ends the body. Bodies have no branches, calls, fields or arrays. An expression is at most 64 deep (3.4).
- **The M2 subset** adds to it, and is what a document may contain today: the operation `lcmp` (3.2.1); the condition `cmp` (3.2.2); the statements `if`, `switch`, `loop`, `block`, `break`, `continue`, `outlined` and `call`, and a `call` as the value of an `assign` (3.3); any number of `return`s in a body; the method member `outlines` (2.3, 3.5); and the locals that the rules L15 and L19 create. The values are still `int`, `long` and, at a boundary, `boolean`. Nothing is added to the types: no reference, array, field, object, instance call, `void`, narrow type, exception handler or `throw` is in the IR before M3.
- **The M3 subset** adds to the M2 subset, and is what a document may contain from M3-T1b on (section 10b): the types `B`, `S`, `C` at a boundary, arrays of a primitive element type of one or more dimensions as parameters, results and locals, and `V` as a result (section 1); the place `elem`; the expression `alen`, and the constant `null` of an array type; `newarray`, `multianewarray` and the read of an `elem` as the whole `value` of an `assign` (3.2, V-HEAP-1); the conversions `i2b`, `i2s`, `i2c` and the boundary conversions of `B`, `S` and `C` (3.2.1); the condition `nullcmp` (3.2.2); the statements `store`, `check.nonnull`, `check.index` and `check.newsize`, and `return` without a value (3.3). Still reserved (section 8): fields, `this`, objects other than primitive arrays, instance calls and calls whose descriptor has a parameter of another type than `I` and `J` or a result of another type than `I`, `J` and `Z` (L19, V-CALL-1), `throw`, `float` and `double`. The state of a run now has a heap (section 4).
- **The M4 subset** adds to the M3 subset, and is what a document may contain from M4-T1b on (section 10c): the type `L<class>;` of an object class (sections 1 and 2.6) for parameters, results, locals and constants, and the leading parameter `this` of an instance method (2.3); the document member `classes` (2.1, 2.6); the place `field` (3.1) and the expression `new` (3.2), both heap operations like those of arrays, and the constant `null` of a class type; the condition `nullcmp` on a class type (3.2.2); the statements `store` to a field and `throw` (3.3); a `call` of an instance method, with its `dispatch` (3.3); and calls whose parameters and result have any IR type, `V` included (V-CALL-1). Still reserved (section 8): the place `static` (M5) and the flags `nullable` and `unsigned` set to `true` (M6). What the lifter does with the rest (a static field, a monitor, an `invokedynamic`, an identity comparison, a call it cannot resolve) is section 7's: those are refusals with reason codes, four of them new in M4.
- **Later milestones** add constructs to this file in the commit that implements them. Adding a construct does not change the version. **A change that makes a valid M1 document invalid, or changes what one means, changes the schema version** (`achates-ir/0.2`), and is recorded in `docs/decisions.md`.
- **M5 JDK calls** (M5-T2a; activation M5-T2c) add the closed set of platform targets of 7.2 to the existing `call` node. Their models have no method record in the document. Sections 2.1, 3.3, L19, 7.1 and the call validator rows include that exception below. Every older valid document retains its meaning and canonical bytes under `achates-ir/0.1`. The historical refusal of `Math.abs` in `m2-calls` describes M2's extraction; from M5-T2c a newly extracted call can link by E2. The constants text is task M5-T1a's.
- **M2 keeps `achates-ir/0.1`.** Every valid M1 document is valid under the rules of M2, with the same meaning: the ten examples of M1 in section 11 and the 44 violations of section 10 are the test. M2-T1a applied each of the 44 violations to its example under the amended rules, and ran the examples through the lifter and the structurer of sections 6 and 13: nine of the ten documents come out byte for byte, and the tenth (`refused`) comes out with `abs` translated, which is a document of M2. The 68 goldens of M1 on `main` (`tests/fixtures/expected/ir`) are valid under the amended rules, and 66 are what the M2 pipeline writes for their fixtures byte for byte; the two that differ are the reviewer fixtures whose methods M2 lifts (`review/M1-T1a/Refuse.java` `nb`, `review/M1-S1/Mixed.java` `viaHelper`), as `plan/M2-tasks.md` (M2-T2c) says (decision "M2-T1a", `docs/notes/ir-spec-check-m2.md`). Four rules of M1 are worded for the larger subset and say the same on M1 documents, which have one array and no jump but the last `return`: V-BODY-1 (a body cannot complete normally and no statement follows a jump), V-USE-2 (a local is assigned on every path to its loads), V-DIV-1 (the check is an earlier statement of the same array) and V-LOC-1 (the order of the text). What an M1 document may not contain, and an M2 document may, is no longer reserved: the tables of section 8 lose the rows that M2 defines.
- **M3 keeps `achates-ir/0.1`.** Every valid document of M1 and M2 is valid under the rules of M3 with the same meaning: M3 adds constructs, types and rules, and no rule of section 10 or 10a is made stricter for a construct that M2 has. The 18 examples of section 11 are the test (10b). What an M2 document may not contain, and an M3 document may, is no longer reserved or refused: a method that M2 refused for its types or its instructions (a narrow type, an array, `aconst_null`, `void`) is lifted by M3, so the *documents* that `achates extract` writes for earlier fixtures change, and the old documents stay valid. Of the 82 violations of sections 10 and 10a, 81 are reported by the rule they name under the M3 rules; the one that is not is the V-TYP-1 patch of section 10 (`set /methods/0/params/0/type "B"`: `B` is a type now, so the document breaks V-SIG-1, not V-TYP-1), which 10b replaces by a patch with `"F"` (decision "M3-T1a", item 9). That row of section 10 keeps its text and its patch, because a test reads it (`docs/notes/ir-spec-m3.md`, section 7).
- **M4 keeps `achates-ir/0.1`.** Every valid document of M1, M2 and M3 is valid under the rules of M4 with the same meaning: M4 adds constructs, types, an optional member of the document (`classes`, 2.1) and rules, and makes no rule of sections 10, 10a or 10b stricter for a construct that M3 has. The 25 examples of section 11 that are older than M4 are the test (10c). What an M3 document may not contain, and an M4 document may, is no longer reserved or refused: a method that M3 refused for a `new`, a field, an `athrow`, an instance call, a `checkcast`, an `if_acmp<cond>` or a call whose descriptor has an array, a narrow type, `void` or a class, is lifted by M4 where sections 6 and 7 say so, so the *documents* that `achates extract` writes for earlier fixtures change, and the old documents stay valid. A document with no `classes` member and none of the constructs of M4 has the canonical bytes that it had under M3. Of the 126 patches of sections 10, 10a and 10b, 122 are reported by the rule that their row names under the M4 rules. The four that are not are the third patch of V-CALL-1 in 10a (`p.A#flag(Z)I` as the target is a valid call now), the patch of V-CALL-1 in 10b (`fill([II)V` with an array and an `int` is a valid call now) and the first and the second patch of V-KIND-1 in 10b (`field` and `new` are kinds now, and the node breaks V-SYN-2 instead). Their rows keep their text and their patches, because a test reads them, and 10c replaces each by a patch of M4 (decision "M4-T1a", `docs/notes/ir-spec-m4.md`, section 6). Rule 4 of the class set (2.6; M4-T16b, `docs/notes/ir-spec-leaf.md`) adds records for the analysed subclasses of a class of kind `class`, and V-CLS-2 admits them: a valid document of M4-T1b stays valid with the same meaning, the example `m4-leaf` is the one that has such a record, and the two patches of V-CLS-2 that name it are the test.
- **The one exception, V-SYN-4.** The depth limit of 3.4 and the reader's limit of section 9 (rule V-SYN-4, section 10) make invalid a document whose expression is deeper than 64, and the version stays `achates-ir/0.1` (decision "IR expression depth", item 5; the person confirmed it on 2026-09-30). The version rule protects documents that were written, and no document deeper than 64 was: the spec was silent on depth, no tool wrote IR (`achates extract` did not exist), no golden existed, and the deepest expression in the IR documents of the repository before the rule (about 80 of them, on every branch) was 14. The only documents deeper than 64 today are the invalid test files of V-SYN-4. A bump would have rewritten all of those 80 documents and protected nothing. From the first golden (M1-S1) on, the rule of the paragraph above applies without exception: a limit added after that, or lowered, changes the version.
- **What differs from PLAN §6.1's example**, which is only an illustration: nodes are objects with a `k` member (not positional arrays); a body is an array of statements (no `seq` wrapper); operations are named by their JVM mnemonic (`iadd`, not `add` with a width); the method has a `ret` member and a refused method has a `refused` member; locals carry no `debug` name; one document holds a `methods` array; a condition is the node `cmp` of an `if` (not an expression); a `loop` and a `block` have an `id` and a `break` or `continue` names its `target` (not a nesting depth); `block` and `outlined` are new (3.3, 3.5).
- **Not in this file:** the Lean names of the operations and of the functions the emitter writes for loops, outlined blocks and calls (`docs/naming.md`), the JSON Schema (a resource of `frontend/ir`, checked against this file by M1-T1b), the value format of runner inputs (`docs/value-format.md`), the manifest (`docs/ownership.md`, M3), and what an array write means for the Lean model (the model passes written arrays back as values and is right only for what the checker accepts; section 4, last paragraph, and `docs/ownership.md`).

**M5 constants (M5-T1a).** Sections 2.7 and 9a, the place `static` (3.1), and L38 define the constants extension of `achates-ir/0.1`. It adds an optional document member and a read, and changes no meaning of a valid earlier document. The consumers implement it in M5-T1b and M5-T1c; M5-T1d activates the lifter. Documents without constants and packages without a constant retain their earlier bytes. This text depends on M5-T1-f2's class-file reader rules in 2.6, CF1 to CF4; that branch merges first. It does not implement or restate those rules.

**M6 data classes, companions and default arguments (M6-T3a).** This is the text of KD1 to KD4 of `plan/M6-tasks.md`, as redesigned at decision "M6-T3a, the redesign" and approved by reviewer step 0, round 2. M6-T3b implements and activates it. L38.3 adds one initializer production; L38.4 defines D and the class C that it names, from their indexed bytes. Section 2.3 adds the optional parameter kind `marker`, L40 gives its bytecode form, and 10e gives its validator rules. The checker may give a marker method a callable model while rejecting its own manifest entry (`docs/ownership.md` 5.1 and 8). Data classes use the existing class and field records; the refusal of the three instance methods named in KD4 is the checker's, not an IR refusal. No promise word, comparison or schema string changes. Documents with no marker keep their earlier shape and meaning. The written fixtures to be read again are listed in `docs/notes/m6-t3a-text.md`, section 3.

**M6 unsigned text (M6-T2a).** Decisions "M6-T2a-r1", "M6-T2a-r2" and the person's "M6-T2a-r3" close KU1 to KU5. This text adds no node or descriptor: it defines the unsigned boundary below, CP1 to CP4 and P2k in 2.6, fourteen candidate external rows in 7.2, their JVM meaning in section 4 and their validator rules in 10g. The code and activations are separate: the class-path rules in M6-T2g and the scan's reader in M6-T2h; the flag with the metadata tasks; J in M6-T2c; K only in M6-T2f after promise v4 is approved. The row list is final only with M6-T2d's reviewed listing. Historical tables and executable patches of sections 10 to 10d retain their form. Every earlier valid document keeps its meaning and bytes; before each activation the implementation retains its earlier admitted subset.

## 1. Types and values

A type is written as a JVM descriptor (JVMS §4.3.2).

| Type | Values | In a document |
|---|---|---|
| `I` | 32-bit two's complement integers, −2³¹ … 2³¹−1 | parameters, return, locals, expressions |
| `J` | 64-bit two's complement integers, −2⁶³ … 2⁶³−1 | parameters, return, locals, expressions |
| `Z`, `B`, `S`, `C` | `boolean`: `true`, `false`; `byte`: −128 … 127; `short`: −32768 … 32767; `char`: 0 … 65535 | parameters and return only (the *boundary types*), and the element types of arrays (below). In a body each of them is an `I`: it appears only as the operand or the result of a boundary conversion (D10, 3.2.1, L7, V-BOOL-1) |
| `[<t>` | `null`, or a reference to an array object (below) | parameters, return, locals, expressions: `<t>` is `Z`, `B`, `S`, `C`, `I`, `J` or `[<t>`, so `[I`, `[Z` and `[[J` are types and `[Ljava/lang/Object;` and `[F` are not (1 to 255 `[` before the leaf) |
| `V` | no value | the return of a method that returns nothing; nowhere else |
| `L<class>;` | `null`, or a reference to an object (below) | parameters, return, locals, expressions: `<class>` is the binary name of an *object class* (2.6) with `/` between the parts, so `Lp/A;` and `Lp/Outer$Inner;` are types, and `Ljava/lang/String;` is not |
| `F`, `D` and arrays of them | | never valid in `achates-ir/0.1`: a method that uses them is refused with `FLOAT` |

Inside a body a `boolean`, a `byte`, a `short` and a `char` are an `I` (D10, extended to the three narrow types by M3-T1a): a `boolean` holds 0 or 1, and the other three hold whatever the JVM's `int` holds. `Z`, `B`, `S` and `C` exist only at descriptor boundaries, and the lifter crosses them with the conversions of 3.2.1 (section 6, L7). A `call` node has the type of the return of its callee, with `Z` read as `I` (3.3): the JVM narrows a `boolean` on `ireturn`, so the value is 0 or 1. A `cmp` has no type: it is a condition (3.2.2).

**Arrays.** An array type is the descriptor of an array, and two array types are equal when their descriptors are. `[I` is not `[J`, `[Z` is not `[B`, and `[[I` (an array of `[I`) is not `[I`. The *element type* of `[<t>` is `<t>`. A value of an array type is `null`, or a reference to one *array object*, which has a fixed length from 0 to 2³¹ − 1 and, for each index in `0 … length − 1`, an element of the element type; two references may name one object, and a write through one is seen through the other (section 4). An array expression is a `load` of a local (or of an `elem` place, 3.3) and the constant `null` of the array type: no operation has an array as its result except `newarray` and `multianewarray` (3.2). The elements of an array are read and written as follows (3.1, `elem`):

| Element type | A read gives | A write of an `I` stores |
|---|---|---|
| `Z` | an `I`, 0 or 1 | the low bit of the value (`& 1`) |
| `B` | an `I`: the byte, sign-extended | the low 8 bits |
| `S` | an `I`: the short, sign-extended | the low 16 bits |
| `C` | an `I`: the char, zero-extended | the low 16 bits |
| `I` | the `I` | the `I` |
| `J` | the `J` | the `J` (the value is a `J`) |
| `[<t>` | the reference (which can be `null`) | the reference |

This is what `baload`, `caload`, `saload`, `bastore`, `castore` and `sastore` do (JVMS §6.5, checked on the pinned JVM in the three execution modes, `docs/notes/ir-spec-m3.md`), and what makes `[Z` a type of its own (L23): `baload` and `bastore` are the instructions for both `[B` and `[Z`, and only the type of the array says which of the two reads and writes is meant. A new array has every element 0 (`false` for `[Z`) or, for an array of arrays that `multianewarray` makes, a new array of the dimension below.

**Objects.** An *object class* is an analysed class that can be written and is not a throwable class (2.6): `p.A` is one when `p/A.class` is on the class path, is no part of the JDK or of the Kotlin standard library, does not extend `java.lang.Throwable`, and can be written. Its type is `L<class>;`, and two class types are equal when their descriptors are. A value of a class type is `null`, or a reference to one *object*, of the named class or of a subclass of it when the type names a class; an interface type may hold an object of any class (L12, A12). An object has an *identity* and, for every instance field of its class and of its superclasses (2.6), a value of that field's type: a `Z`, `B`, `S`, `C`, `I` or `J` value, or a reference. A new object has every field zero: 0, `false` for `Z`, or `null` for a field of an array or class type. Two references may name one object, and a write through one is seen through the other (section 4), as for arrays. The IR does not compare the classes of two class types: an assignment, an argument, a return or a store takes any class type where a class type is expected, because the JVM's verifier accepted the bytecode before the lifter read it (L12) and the validator has no hierarchy to check it with. What a consumer may assume about the classes, and what it must check itself, is in 2.6 and in `docs/ownership.md`. An *exception* is not an object: it has no type, no expression and no identity in the IR, and exists only as the class of a `throw` (3.3, L35).

A field is read and written as an element of an array of its type is (the table above). A field of type `Z`, `B`, `S` or `C` is read as an `I` (`Z`: 0 or 1; `B`: the byte, sign-extended; `S`: the short, sign-extended; `C`: the char, zero-extended) and written with the low bit, the low 8 bits, the low 16 bits and the low 16 bits of an `I`; a field of type `I` or `J` is read and written as it is, and so is a field of an array or class type (a reference). JVMS §6.5 names the narrowing of `putfield` for a `boolean` field only ("the int value is narrowed by taking the bitwise AND of value and 1") and none for `byte`, `short` and `char`; the pinned HotSpot keeps the low bits there as an array store does, in the interpreter, in C1 and in C2, and standing condition 1 of `docs/promise/assumptions.md` assumes it (`docs/notes/ir-spec-m4.md`, section 2; D10's conformance case of M4 is the record that stays).

Every parameter, the return and every field of a class record (2.6) carry the flags `nullable` and `unsigned` (D12). Java writes `false` for both. They are booleans in every document. From M6, section 6a defines their metadata source and V-FLAG-1 admits true flags only at its allowed slots in a document whose every method has compiler `kotlinc`. No flag changes a descriptor or an operation. Section 10g describes the unsigned flag's consequences for this text's boundaries and calls. That an array parameter may be `null` at run time is not a flag: the IR's meaning lets any array parameter and any parameter of a class type, `this` included, be `null` (section 4), and the assumption that it is not is the manifest's (`nonnull(p)`, PLAN §6.2; `docs/ownership.md`).

## 2. The document

### 2.1 Document

```
{"schema": "achates-ir/0.1", "methods": [ <method>, … ], "classes": [ <class>, … ]}
```

- `schema` is exactly `achates-ir/0.1`. A reader that meets another string fails with a message that names both strings and never guesses (V-DOC-1).
- `methods` is not empty. Its entries are lifted methods (2.3) or refused methods (2.4), in ascending order of `id` (the order of the UTF-8 bytes of the id), with no id twice (V-DOC-2). The order does not depend on the order of `--entry` options, so equal input gives equal bytes.
- `classes` is optional: it is present exactly when the class set of the document (2.6) is not empty, and then it is not empty either (V-CLS-1). Its entries are class records (2.6), in ascending order of `name` (the order of the UTF-8 bytes of the name), with no name twice (V-CLS-1). A document of M1 to M3 has none.
- Methods refer to each other only through `call` nodes. A `target` is the id of a lifted method of the same document, or an admitted JDK row of 7.2 (V-CALL-2). A document is self-contained together with that fixed runtime table: no reader discovers another callee from a class file. Nothing else refers from one method to another. A class that a method names is declared in `classes`, never found anywhere else (2.6); a JDK target alone adds no class record.

### 2.2 Method id

`<class>#<name><descriptor>`, for example `p.A#add(II)I`, or `Limbs#norm()J` in the default package.

- `<class>` is the binary name of the class with `.` between package parts and `$` in nested names (`p.Outer$Inner`). `<name>` is the method name, including `<init>` and `<clinit>`. `<descriptor>` is the method descriptor of the class file, so class names inside it use `/` (`Lp/A;`), as in PLAN §6.2.
- The class and the name are non-empty. Each part of `<class>` between dots, and `<name>` unless it is `<init>` or `<clinit>`, is a string of Unicode scalar values that contains none of: U+0000–U+0020, U+007F, and the characters `. ; [ / # ( ) < > " \`. Within the descriptor, the class names are separated by `/` and follow the same rule.
- The descriptor is well formed (JVMS §4.3.3). V-ID-1.

A method whose id does not fit (a name with a space, say) cannot be an entry of `achates extract`: that is a usage error of the command, not a refusal.

### 2.3 Lifted method

| Member | Type | Meaning |
|---|---|---|
| `id` | string | 2.2 |
| `compiler` | string | The compiler that produced the class file: `javac`, `ecj`, `kotlinc` or `assembler` (`docs/fixture-format.md` section 5). The caller of `extract` gives it. The lifter never guesses it. V-CMP-1 |
| `params` | array of *param* | One entry per parameter of the descriptor, in order. An instance method, a constructor included (a method that is not `static`), has one entry more, first: the receiver, named `this`, of the type `L<class of the id>;`. A static method has none (V-SIG-1). A reader finds the receiver by that count, never by the name: the parameter of a static method may be named `this` (a LocalVariableTable can say so, 2.5; M1 to M3 documents have some), and such a method has no receiver |
| `ret` | *ret* | The return type; `V` when the method returns nothing |
| `locals` | array of *local* | Every local other than a parameter, in the order of its first assignment in the text of the method: `body`, then the `body` of each outline in the order of `outlines` (V-LOC-1) |
| `body` | array of statements | Section 3.3 |
| `outlines` | array of *outline* | Optional: absent when no statement of the method is outlined (3.5, V-OUT-1) |

- *param*: `{"name", "type", "nullable", "unsigned"}`, with optional `"kind":"marker"` only for the last descriptor parameter of a marker method (below). There is no `kind` on an ordinary parameter. *ret*: `{"type", "nullable", "unsigned"}`. *local*: `{"name", "type"}`. *outline*: `{"id", "body"}` (3.5). Types: section 1, with the marker declaration exception below.
- `params` and `ret` agree with the descriptor of the id (V-SIG-1); except for the marker declaration below, the type of a parameter is `Z`, `B`, `S`, `C`, `I`, `J`, an array type or a class type, and the type of `ret` is one of those or `V` (V-TYP-1). Locals have type `I`, `J`, an array type or a class type, never `Z`, `B`, `S`, `C` or `V` (V-TYP-1).
- An ordinary parameter of type `I`, `J`, an array type or a class type (`this` included) is a local that starts with the argument's value, and it may be assigned (assigning an array or class parameter changes which object the name stands for; it never changes an object). A parameter of type `Z`, `B`, `S` or `C` is read only at entry (section 6, L7) and never assigned.
- The argument of an ordinary array parameter is `null` or a reference to any array object of the parameter's type, and the arguments of two array parameters may be the same object (section 4). The argument of a parameter of a class type is `null` or a reference to an object of the type's class or of a subclass, and the arguments of two reference parameters may be one object, or one may be a part of the other (section 4). A JVM never enters an instance method with a `null` receiver, but the IR does not say so: `this` is a reference like another one, and the assumption that it is not `null` is the manifest's (`nonnull(this)`, `docs/promise/assumptions.md`). The receiver of a constructor is the object that is being built: an object of the class with every field zero when a `new` made it (L31), or the same object after what has run so far, when the constructor is called by another one of the class or of its subclass (L33). The argument of a parameter of type `Z`, `B`, `S` or `C` is a value of that type (A1).

**The marker parameter (M6, KD3).** `kind: "marker"` declares the last descriptor parameter of the bytecode form in L40. Its `type` is `Ljava/lang/Object;` for a static method whose name ends in `$default`, or `Lkotlin/jvm/internal/DefaultConstructorMarker;` for an instance `<init>`. Its name follows 2.5, and `nullable` and `unsigned` are both `false`; metadata does not change this declaration. It remains in `params`, so the count, descriptor, receiver test and positions of every other parameter stay as before. It is absent from the IR state, and no statement or expression in `body` or an outline may read or assign its name (V-MARK-2). No class record is required for a marker declaration, and it grants no new value type: every ordinary parameter, local, field, return, constant and place still follows sections 1 and 2.6. An analysed lookalike class is judged by those ordinary rules, not admitted or excluded by the marker declaration. The ordinary-parameter type and state rules above apply to every other parameter. The source lifter checks `ACC_SYNTHETIC` and the local-slot condition of L40; the validator checks the declaration's shape and its absence from the body, not facts about bytecode that the document does not contain. Section 4 says what this declaration and a call without its marker argument mean on the JVM.

**The unsigned boundary (KU4, M6).** `unsigned` is a boolean on a parameter, return or instance-field record; no local, expression or constant record gains a flag. KN3's single flag function only widens it: it sets it when the matched metadata classifier and JVM descriptor are respectively `kotlin/UByte` and `B`, `kotlin/UShort` and `S`, `kotlin/UInt` and `I`, or `kotlin/ULong` and `J`. KN1/KN2 of the metadata text supply the strict reader, same-class exact JVM signature match and the mapping of slots: context parameters, then an extension receiver, then value parameters, in descriptor order; an instance receiver precedes those in IR `params` but is not the extension receiver. Thus the extension receiver of `fun UInt.twice()` is descriptor parameter 0 and gets the flag. A typealias keeps its expanded classifier and gets the same flag. No metadata fact proves an operation or clears an existing flag.

A companion's `val` whose fact is in `D$Companion` and field in `D`, a `@JvmStatic` bridge or `$default` with no matching fact, and a primary constructor whose fact names only its synthetic marker constructor get no flag on the unmatched member. A `UIntArray` (`[I`, classifier `kotlin/UIntArray`) and the other unsigned arrays get no flag: their elements retain the descriptor's signed reading. A boxed `UInt?` (`Lkotlin/UInt;`) gets none and its platform object type stays refused. These omissions preserve the bits and change only the possible boundary name and input edge selection. A missing or mismatched fact leaves the member's bytecode rules in force; reader failures follow the metadata text, never invent an unsigned model.

`unsigned` changes no JVM type, operation, narrowing, comparison or call. An unsigned comparison is a call of an exact row in 7.2, not a different meaning for `icmp` or `lcmp`. The value format carries the same bits at the descriptor's width (`docs/promise/same-behavior.md` 2); its existing signed-carrier spellings remain those of `docs/value-format.md`. The harness adds unsigned edge values as bit patterns. `docs/naming.md`, "Unsigned boundaries and external rows (M6)", fixes the Lean types. Task 1's metadata text amends V-FLAG-1 for both `nullable` and `unsigned` (KN5); that row supplies the permitted slots for a true flag. Section 10g applies it to the unsigned boundaries and calls.

### 2.4 Refused method

A method that the lifter or the structurer does not translate has no body. Its record is

```
{"id": …, "compiler": …, "refused": [ <reason>, … ]}
```

with no `params`, `ret`, `locals` or `body` (V-METH-1): a refusal is never a partial translation. Refusal is per method: it never stops the other methods of the run. Section 7 defines *reason* and says what the lifter and the structurer report. The M3 checker uses the same *reason* record (in the manifest, `reasons`, PLAN §6.2).

### 2.5 Names

A parameter or local name matches `[A-Za-z_][A-Za-z0-9_]*` and is unique among the parameters and locals of the method (V-NAME-1). A name is an identifier of the IR, not of Lean: the emitter maps names to Lean identifiers (`docs/naming.md`).

The lifter chooses names by this scheme (the validator checks only the grammar and uniqueness). It gives a name to each variable in the order it creates them: parameters first, then locals, temporaries and stack variables in the order in which the lifter first needs them. It walks the blocks in the order of 13.1, and the instructions of a block in order. A local is needed at the first load, store or `iinc` of its pair (slot, type) that the walk meets: that can be a load, when a jump goes round the lowest-offset store of the pair (`LoadBeforeStore`). A stack variable is needed by the first block, at its start, whose entry stack (L15) has its position and type, the positions in ascending order, or by the flush that first assigns it, whichever the walk meets first. The names depend on that walk, not on the order of the text that the structurer later writes.

1. *Base.* The receiver of an instance method: `this`, whatever the LocalVariableTable says. A parameter: its name in the LocalVariableTable (`-g`) at the entry of the method (the entry for its slot that starts at offset 0), else `p<i>`, with `i` the position in the descriptor's parameter list, from 0. A local: the name in the LocalVariableTable entry for its slot that starts at the instruction after the lowest-offset `istore`, `lstore` or `astore` of the pair (slot, type) (an `iinc` is not a store here; an `astore` of a `null` is one of the pair that L22 says it is for, when L22 writes a statement for it), whatever the descriptor of the entry (a `boolean` variable has `Z` there, and the local has type `I`), else `l<slot>`. A temporary (L3, L13, L19): `t<k>`, with `k` counting temporaries in the order of their creation, from 1. A stack variable (L15): `s<i>`, with `i` the position of the entry from the bottom of the stack, from 0. The copy of a `Z` parameter (L7): the parameter's name.
2. *Sanitize.* Replace every Unicode scalar value outside `[A-Za-z0-9_]` by one `_` (a supplementary character is one `_`, and so is a lone surrogate in a debug name); if the result is empty or starts with a digit, put `_` in front.
3. *Unique.* If the name is taken, append `_<n>` with the smallest `n ≥ 1` that gives a free name.

### 2.6 Classes

A document declares the classes that its methods name, so that a reader needs no class file: the checker (`docs/ownership.md`) and the emitter (`docs/naming.md`) read the IR and nothing else.

**Words.** Sections 1 to 8 use these.
- A *platform class* is a class of the JDK, or a class that the lifter read from the pinned Kotlin standard library (7.1). Where a class was read from decides it, never its name.
  - For a `java.*` class, the source is the JDK image even when a class file with that name is on the application class path. The pinned application loader delegates to its parents, and `ClassLoader.defineClass` prohibits such a definition by an application loader. Such a file supplies no analysed replacement for a row of 7.2. This exception to source classification is about the class path; a patched image or another JDK still has to satisfy the promise's standing condition 2, including its behaviour requirement. A user class with a lookalike method name and descriptor gains no JDK model.
- An *analysed class* is a class whose class file is on the class path of the run and that is not a platform class, whatever the entries of the run, its mode and the closure of 7.1 (`docs/promise/assumptions.md` section 1, "Analysed classes", as promise v2 has it from M4). The class path of the run is the `--classpath` of `achates extract`; for `achates scan` it is the unit's search path (`docs/scan.md` section 2).
  - *The lifter reads every analysed class in every run.* L34 (class-hierarchy analysis) and rule 4 of the class set below read them all, whether or not a method of the run has a call that needs them. The entries, a scan's mode and the closure of 7.1 choose which methods are judged, never which classes are read.
  - *To read a class file is to parse it.* A class that cannot be linked (L12) is still read, and so is a class that cannot be written (below). Every parse goes through the same reader and the checks CF1 to CF6 below, in every mode: an entry's class, the index of analysed classes, a class read from the pinned Kotlin standard library, and a class read from the JDK's image.
  - *A class file on that class path that the lifter cannot parse* is a failure of the tool, never a class left out. It is one for every method of the run (for `achates scan`, of the unit), so the run stops, with the class's name in the message, and writes no document (as L12 says of a class that cannot be linked, with no reason code: PLAN §7 is unchanged). A narrower scope would have to cover at least each method whose document has a member of kind `class` in `classes` or a call with `dispatch` `cha`; the whole run is the one that this text states. A module descriptor (`ACC_MODULE`, major version 53 or above, at whatever path) declares a module and no class, so it is no analysed class; a file called `module-info.class` without that interpretation declares a class and is counted. `docs/scan.md` section 2 says what a scan does with a file that is called `*.class` and is not a class file.
  - *A class whose class file is not on that class path* is not an analysed class, even when the program's JVM loads it from its own class path. `closed_world` speaks of it (`docs/promise/assumptions.md` section 2).
- *The class files of the run*, where a rule of sections 3 to 8 says so, are the class files on the class path of the run and, for a platform class, the JDK's own.
- A *throwable class* is a class that has `java.lang.Throwable` among its superclasses. The superclasses of a platform class are the JDK's own (`Class.getSuperclass()` of the JDK that runs the tool); those of any other class come from its class file, and from the first platform class on from the JDK.
- An *object class* is an analysed class that can be written (*A class that cannot be written*, below) and is not a throwable class. Its type is an IR type (section 1). It can be a final class, a class that is not final, an abstract class or an interface: which of them the checker accepts is its own rule (`docs/ownership.md`).
- A *predefined class* is one of the twelve exception classes of PLAN D11 (`docs/naming.md`, "Exceptions"): `java.lang.Throwable`, `java.lang.Exception`, `java.lang.RuntimeException`, `java.lang.NullPointerException`, `java.lang.ArithmeticException`, `java.lang.IndexOutOfBoundsException`, `java.lang.ArrayIndexOutOfBoundsException`, `java.lang.NegativeArraySizeException`, `java.lang.ArrayStoreException`, `java.lang.IllegalArgumentException`, `java.lang.IllegalStateException` and `java.lang.UnsupportedOperationException`.
- A *modeled exception class* is a predefined class, or an analysed throwable class that can be written, whose own binary name is ASCII identifier segments `[A-Za-z_$][A-Za-z0-9_$]*` joined by single dots (`docs/value-format.md` section 7; `Bridge.isClassName`; decision "M4-S2", item 13), whose superclass chain, followed through analysed classes that can be written, reaches a predefined class, and whose constructors are trivial and whose chain is clean (L35: no class of the chain declares `fillInStackTrace()Ljava/lang/Throwable;`, which every constructor of `java.lang.Throwable` calls, and each constructor links to the constructor of its superclass that it calls). It can be abstract: a `new` of an abstract one is refused (L31). A chain that passes a class that is neither analysed nor predefined (`java.io.IOException`, `java.lang.Error`), or an analysed class that cannot be written, reaches no predefined class, so no such class is modeled, and in particular no `java.lang.Error` and no subclass of it is: no model throws an `Error` (`docs/promise/assumptions.md` section 5).

**The class-path index (CP1 to CP4, M6; KU3).** The class path given to Achates is the CLI's parsed list of elements, in order. The CLI drops an empty element of `--classpath`; every JVM run of the tool's own receives that parsed list. A program run by hand with the raw string can search the working directory for an empty element and therefore has a different class path. A module descriptor is a file with `ACC_MODULE` at major version 53 or above, at whatever path; it declares no class. The file name `module-info.class` alone never identifies one. At version 52 or below that flag does not identify a module descriptor: the file is read as a class, as on the pinned JVM.

Each element, including the pinned jar, is checked before any lift. The rules hold with or without a standard library and regardless of entries, mode, closure or a name being shadowed by an earlier element:

- **CP1. Versioned class files.** No class file beneath `META-INF/versions/` in a jar or directory, except a module descriptor. The rule is independent of the manifest, JVM version and `jdk.util.jar.*` properties. On the pinned JVM a module descriptor supplies no definition; with no other versioned file a jar supplies each definable class from its root entry. This stops the versioned subclass of S22 and the versioned-path classes of S27/S28 in `review/M4-T2a`, including a path the JVM loads under its literal `META-INF.versions.…` name. It also stops a directory's such file (I6).
- **CP2. A manifest's `Class-Path`.** No jar whose manifest as `java.util.jar.JarFile` reads it has `Class-Path` in its main attributes, the name compared as `Attributes.Name` compares it, whatever the value. The JVM inserts the elements it names after that jar and before the next element; without the attribute it searches only the given elements. This includes a lowercase manifest entry name, `CLASS-PATH`, a continued value, a directory value and two manifest names (`mf-lower-name`, `mf-attr-case`, `mf-continuation`, `cp-dir-value`, `mf-two-names`). A named section alone (`mf-named-section`) is not the main section. A directory's manifest names no extra search element.
- **CP3. One entry per name.** No jar whose central directory holds any entry name twice, including a resource or manifest. A zip reader's choice of one duplicate is not a class-path rule; removing duplicates leaves one byte sequence per entry name. The pinned JVM and today's index take the second `duplicate` entry, but this text depends on neither choice.
- **CP4. A class file says its name.** Every class file of every element at every position, other than a module descriptor, has `this_class` equal to its relative path without `.class`, in internal-name spelling. This includes root and non-versioned `META-INF/` files, classes called `module-info`, and entries that lose to an earlier element. The JVM defines no wrong-named file and tries no later element after that hit. Check the class-file name as well as the path: on a file system that folds case or normalizes names, a file at another path can answer for a requested name. An entry whose spelling is no `p/A.class` path of a binary name (leading `/`, dot segment or different-case extension: `leading-slash`, `dot-segment`, `class-ext-case`) stops rather than receiving a repaired name; the pinned JVM matches no such entry spelling, so defines nothing from it. A backslash can be a literal character of a binary name (JVMS 4.2.1/4.2.2): `p\Sub.class` is the path of `p\Sub`, so CP4 judges their equality and holds `review/M4-T2a`'s S26 as today. The round-3 `backslash` form instead holds `kotlin/jvm/internal/Intrinsics` at `kotlin\jvm\internal\Intrinsics.class` and stops by CP4's name equality. A `.class` file starting with magic `CAFEBABE` whose header or `this_class` cannot be read stops. A file without that magic defines no class; CF3 and `docs/scan.md` 2 retain their existing failure/skip rules for it. A directory entry ending in `.class` is no class file.

**One reading.** Every reader takes its class list from this index, checked where it makes its class path: the lifter, each unit of `achates scan`, the fixtures and the harness. A scan's cut into units selects search elements and roots, never removes a class file by its file name. In particular a class named `p/module-info` in a directory and a class beneath a jar's non-versioned `META-INF/` must be counted for the leaf rule. Leaving either out can make `p.Base` a false leaf; the JVM defines that subclass and the accepted model can then be wrong. CF1 to CF4 remain the shared parse rules below; CP4 does not replace them.

**Held and not claimed.** A directory is read flat, with links followed as the pinned JVM follows them; a dangling link is no file and a link that loops stops. A jar supplies root entries, including classes beneath non-versioned `META-INF/`. The first element holding a name wins. `META-INF/INDEX.LIST`, a jar inside a jar, directory manifests and resources supply no extra classes on the pinned JVM; `!/`, `#` and `%` in an element path retain their literal file-path reading. A missing element or a file that is not a readable directory or zip stops, where the JVM skips it: the sound direction. A changed signed entry or a split sealed package may throw `SecurityException` on the JVM where the index reads the bytes. The text claims no successful definition for those cases: standing condition 1's requirement that the JVM runs the bytes Achates read places the failed definition outside A. A class file of an element in a package of a module of the boot layer outside `java/` (`javax/swing/Foo`) is read as any class file, but the pinned application loader never defines it from the class path: it asks that module. A lifted method's resolution of such a name fails on the JVM, which standing condition 1 also places outside A, and in 7.2's second root set the render stops. A different JDK whose loaders read the surviving forms otherwise must satisfy that same condition. These rows are not a claim that every indexed class loads successfully.

**P2k. The packages of the pinned standard library.** The pinned standard library is the element whose bytes are the install's jar, not one selected by a file name or a code source. In a run whose parsed class path holds it, no class file of any other element at any position may lie in a package of the jar. Here "other" means an element whose bytes are not the install's jar: a byte-identical copy passes; a re-packed or re-signed copy does not. The packages are read from the jar's root class entries (47 at the pin), never a typed list or the pattern `kotlin/**`. CP4 makes a file's path package and `this_class` package agree. For P2k a class file is any file or non-directory zip entry at a `.class` path that starts with `CAFEBABE`, a module descriptor included whatever name it declares. A `.class` directory entry is none; an empty non-magic file is none; a magic but truncated file stops at its read. Thus `md-under-name` cannot block a trusted name while escaping P2k. A run with no pinned-library element has no platform library owner to trust and P2k asks nothing of it; CP1 to CP4 still apply.

**Stops and their order.** CP/P2k failures are tool failures of the whole run (for a scan, its unit), naming the element and entry; they write no document, omit no class and have no refusal reason code. Inspect elements in parsed order; for a jar check CP3 before interpreting its manifest for CP2. Inspect class paths in ascending UTF-8 order; reading a candidate establishes its magic, version, flags and name through the shared reader, then checks CP1, CP4 and P2k in that order. A read failure stops there as CF3 does. The first failure under that order is the diagnostic; no partial document is an outcome of a stopped run. On the JVM each such stop declines a class path whose definitions the permitted indexing could not establish: CP1 avoids version-dependent bytes, CP2 avoids extra elements, CP3 avoids an ambiguous entry, CP4 avoids a name mismatch, and P2k avoids a library-package definition from another element.

**Why P2k closes the class-path case.** A trusted name is a name resolved by a row's body-call closure, by verification, an initializer or reflection on a string: KU1's K roots, L29's four signatures and KS4's constructors (2.6.1) all trust names of the pinned jar. A trusted name defined from other bytes has two parts. **(a)** From the parsed class path: a shadow `Intrinsics`, `KotlinNullPointerException`, `UInt$Companion`, a versioned entry or a manifest's extra jar. CP1 leaves only root entries, CP2 only the listed elements, CP3 one entry per name, and CP4 their declared names. P2k reads every one, even after the pinned jar, and leaves no such definition except the jar's own. The pinned jar's constant-pool and descriptor references name only its classes and the image's. Its two reflective targets (`android.os.Build$VERSION`, `kotlin.reflect.jvm.internal.ReflectionFactoryImpl`) are reached by none of the roots of 7.2's reach; 7.2 requires that reach to be rendered at each pin.

**(b)** Defined otherwise: the program's `Lookup.defineClass`, an agent, a program loader, `-Xbootclasspath/a` or a class path of the program's JVM that was not given to Achates, including a raw empty element. No reading of the parsed class path sees those bytes; a code source can still name the pinned jar. For this part the person's sentence, decision "M6-T2a-r3", is: **"an execution in which the JVM has defined such a class, before or during the activation, is outside A"**. It concerns a class of one of the pinned jar's packages defined from other bytes and does not depend on its behaviour. It is the second clause of KU5's sentence 3 for promise v4, not a consequence of any standing condition of v2. Until v4 is approved this part stays open for L29: a shadow that preserves the null check's outcome and writes an extracted constant elsewhere can satisfy v2 while changing the answer (the review set's `Side3a.kt`). No K row links before that approval. This text neither edits nor approves the promise.

The implementation order is M6-T2g (index and P2k), M6-T2h (scan's list), then the row activations of 7.2. The saved census of 405 jars stops 14 under CP1 to CP4 (10 versioned-class jars, three `Class-Path` jars and one already wrong-named jar); no product fixture, golden, conformance case or verdict changes from these checks. The review probes they re-read are inventoried in `docs/notes/kotlin-unsigned.md`.

**The class-file reader (CF1 to CF4, M5-T1-f2; CF5 and CF6, M5-T2-f1).** Names are read as strings, as L19, L32 and L34 describe. The reader checks the bytes before any rule uses them:

- **CF1. Every string is its standard encoding.** Every `CONSTANT_Utf8` entry holds exactly the standard modified UTF-8 of the string that the pinned ASM decodes from it (JVMS §4.4.7): one byte for U+0001 to U+007F, two for U+0000 and U+0080 to U+07FF, three for U+0800 to U+FFFF. A supplementary character is its two UTF-16 surrogate code units, three bytes each; an unpaired surrogate can be encoded too. The check decodes, encodes again by that rule, and compares the bytes, for every entry, whatever reads it: names, descriptors, attribute names, string constants, signatures and annotations, including unused entries. An entry in which a character's bytes, by that decoding, run past the entry's end is not standard: the decoding reads bytes that are not the entry's, and the encoding of what it decodes is never the entry's bytes. Thus equality of decoded strings is equality of their bytes, as the pinned JVM compares symbols. Below version 48 HotSpot can keep an overlong encoding that ASM decodes to the same string as a standard one; CF1 stops it at every version and relies on no JVM format check.
- **CF2. Members are unique.** No class declares two fields with the same name and descriptor, or two methods with the same name and descriptor (JVMS §4.5, §4.6), regardless of their flags. With CF1, every lookup by name and descriptor finds at most one member, as the JVM's check requires. Two fields of one name with different descriptors remain legal; two *instance* fields of one name make a class one that cannot be written (below).
- **CF3. Scope and failure.** These checks are part of parsing, in the shared reader. The class-path index parses every analysed class before any lift, even when the mode models no objects and even when no entry or callee uses the class. A class file of that path that breaks CF1, CF2, CF4, CF5 or CF6 is one the lifter cannot parse: the whole run stops with the class's name and writes no document, as the words above require; for `achates scan` the unit stops (`docs/scan.md`, "An unreadable class stops its unit"). It is a tool failure under L12, with no refusal reason invented and no class omitted from the index. A class file of the JDK's image that breaks CF1, CF2 or CF4 gives no answer, as an unreadable image class does; one that breaks CF5 or CF6 stops the run (CF5, CF6). No class file on the measured record breaks these checks (`docs/notes/m5-t1a-redesign3.md`, sections 2 and 3, and `docs/notes/m5-t1a-redesign4.md`, section 2, on branch M5-T1a).
- **CF4. Attributes by version.** No parsed class file holds a predefined attribute named by JVMS §4.7 Table 4.7-B below the version, major and minor, where that table first defines it. The check applies by name at every attribute location: the class, each field, each method, each `Code` attribute and each record component, including locations where the attribute is otherwise ignored. Unknown attributes have no threshold. Below a threshold the reader stops, rather than relying on what the JVM does with the attribute there. The thresholds are:

| First class-file version | Predefined attributes (JVMS 21 Table 4.7-B) |
|---|---|
| 45.3 | `ConstantValue`, `Code`, `Exceptions`, `SourceFile`, `LineNumberTable`, `LocalVariableTable`, `InnerClasses`, `Synthetic`, `Deprecated` |
| 49.0 | `EnclosingMethod`, `Signature`, `SourceDebugExtension`, `LocalVariableTypeTable`, `RuntimeVisibleAnnotations`, `RuntimeInvisibleAnnotations`, `RuntimeVisibleParameterAnnotations`, `RuntimeInvisibleParameterAnnotations`, `AnnotationDefault` |
| 50.0 | `StackMapTable` |
| 51.0 | `BootstrapMethods` |
| 52.0 | `RuntimeVisibleTypeAnnotations`, `RuntimeInvisibleTypeAnnotations`, `MethodParameters` |
| 53.0 | `Module`, `ModulePackages`, `ModuleMainClass` |
| 55.0 | `NestHost`, `NestMembers` |
| 60.0 | `Record` |
| 61.0 | `PermittedSubclasses` |

- **CF5. Element values nest at most N_J = 1,024 deep** (M5-T2-f1, J2 (b)). The pinned ASM reads an element value (JVMS §4.7.16.1) by recursion, and only the attribute's `u4` length bounds how deep it goes. So before ASM reads a class file, the reader walks every element value in it with a work list, with no recursion of its own. A value of an annotation's pairs, and an `AnnotationDefault`'s value, is at depth 1; a member of an array value, and a value of the pairs of an annotation value, is one deeper than the value that holds it. An empty array value or annotation value holds no value. No value is deeper than N_J. The walk reads the seven attributes that hold element values (JVMS §4.7.16 to §4.7.22): `RuntimeVisibleAnnotations`, `RuntimeInvisibleAnnotations`, `RuntimeVisibleParameterAnnotations`, `RuntimeInvisibleParameterAnnotations`, `RuntimeVisibleTypeAnnotations`, `RuntimeInvisibleTypeAnnotations` and `AnnotationDefault`. It reads them by name at every attribute location, the class, each field, each method, each `Code` attribute and each record component, including locations where ASM and the JVM ignore the attribute. Each such attribute holds exactly one structure of its kind, with the tags and target types that JVMS §4.7.16.1 and §4.7.20.1 define, every length inside it, and nothing after it; one that does not breaks CF5 as a value past N_J does. A class file that breaks CF5 is one the lifter cannot parse (CF3). Unlike CF1, CF2 and CF4, a class file of the JDK's image that breaks it stops the run too, with the class's name, and is not a class with no answer: J2 (b) of M5-T2-f1 says the run stops, for every class file the reader parses. The deepest nesting on record and in the corpora of the measurement is in `docs/notes/m5-t2-f1.md`, "CF5 on record".
- **CF6. A dynamic constant's size is at most N_D = 1,024** (M5-T2-f1, J2 (b)). The pinned ASM reads a `CONSTANT_Dynamic` entry (JVMS §4.4.10) by recursion. It reads the `bootstrap_method_ref` and each of the `bootstrap_arguments` of the entry of the `BootstrapMethods` attribute (JVMS §4.7.23) that the entry's `bootstrap_method_attr_index` names, and it reads a `CONSTANT_Dynamic` among them the same way. JVMS §4.4.10 allows an entry to reach itself so, and only the constant pool bounds an acyclic chain. So before ASM reads a class file, the reader gives every `CONSTANT_Dynamic` entry of its constant pool a *size*, whether or not anything names the entry, with a work list and no recursion of its own. The size is 1, plus the size of each `CONSTANT_Dynamic` entry among the `bootstrap_method_ref` and the `bootstrap_arguments` of the entry's bootstrap method, counted as often as it occurs there. An entry that reaches itself has no size, nor does an entry that reaches such an entry. Every `CONSTANT_Dynamic` entry has a size, and none is larger than N_D. When the constant pool has a `CONSTANT_Dynamic` entry, the reader also requires the structure that ASM reads:
  - the class's attributes table holds exactly one `BootstrapMethods` attribute (ASM reads that one, and no `BootstrapMethods` at another location);
  - that attribute holds exactly one structure of its kind, with every length inside it and nothing after it;
  - the `bootstrap_method_attr_index` of each `CONSTANT_Dynamic` entry is below its `num_bootstrap_methods`;
  - each `bootstrap_method_ref` and each bootstrap argument of a bootstrap method that a `CONSTANT_Dynamic` entry names is the index of an entry of the constant pool: not 0, below `constant_pool_count`, and not the index after a `CONSTANT_Long` or `CONSTANT_Double`.

  A class file that does not meet these breaks CF6, as an entry with no size does. CF6 reads nothing else of these entries: whether a reference is of the kind that JVMS §4.7.23 asks for is not its question. A class file that breaks CF6 is one the lifter cannot parse (CF3). As for CF5, a class file of the JDK's image that breaks it stops the run too, with the class's name. An entry's size bounds both the depth of ASM's recursion and the number of `ConstantDynamic` nodes of the value that ASM builds from the entry; the other bootstrap arguments of those nodes are not counted, and the reader's memory for them is stated in `docs/notes/m5-t2-f1.md`, "J2's audit". No class file on record or in the corpora of the measurement has a `CONSTANT_Dynamic` entry (`docs/notes/m5-t2-f1.md`, "CF6 on record").

**What the reader establishes (R5-N1).** CF1 and CF4 make the names, and which predefined attributes count at a class file's version, the pinned JVM's. Whether the JVM loads a class file (JVMS §4.8's format checks and its superclasses), and what an attribute means under another condition (`Record`'s superclass, `ConstantValue`'s `ACC_STATIC`), is for the rule that reads it. These checks do not establish that ASM and the JVM interpret every attribute identically: a duplicate `NestMembers`, for example, is a JVM format failure even at its first version. A rule that reads a class the JVM has not loaded before that read must load it there, or not read it; standing condition 1 covers a class the JVM does not find, not one it finds and cannot load. Flags and other version-dependent meanings remain the rule's responsibility.

**The class record.** `classes` (2.1) holds one record for each class of the *class set* (below). A record has these members, in this order:

| Member | Type | Meaning |
|---|---|---|
| `name` | string | The binary name of the class, with `.` between the parts of the package and `$` in nested names (`p.A`, `p.Outer$Inner`). It follows the rule of 2.2 for the class part of an id |
| `kind` | string | `final` (a class with `ACC_FINAL`), `class` (a class that is neither final nor abstract), `abstract` (`ACC_ABSTRACT` and not an interface) or `interface` (`ACC_INTERFACE`) |
| `super` | string | The binary name of the direct superclass, from `super_class` of the class file: `java.lang.Object` for an interface and for a class that extends nothing. It need not name a class of the set |
| `fields` | array of *field* | The instance fields that the class declares itself (those of its superclasses are in their records), in the order of the class file. Static fields are not listed (the place `static` is reserved, section 8) |

A *field* is `{"name", "type", "final", "nullable", "unsigned"}`. `name` follows the rule of 2.2 for a method name that is not `<init>`. `type` is the descriptor of the field in the class file's spelling (JVMS §4.3.2): any field descriptor, `I`, `[I`, `Lp/B;`, `Ljava/lang/String;`, `F`, so that a reader can tell that a class holds a field of a type that no model has. `final` is `ACC_FINAL`. `nullable` and `unsigned` obey V-FLAG-1 (D12), as task 1's metadata text amends it for both flags (KN5), from the flag activation. Only these instance-field records can carry a field flag. Field names are unique within a record (V-CLS-1).

**The class set** of a document is the smallest set of analysed classes that can be written (below) such that:
1. it holds every analysed class that a type `L<c>;` names in an ordinary `params` entry, a `ret` or `locals` entry or in a `const`, and the `class` of every `field` place, of every `new` and of every `throw` that is analysed;
2. it holds the superclass of each of its members, when that is an analysed class;
3. it holds each object class that the `type` of a field of a member names (so that the type of every field is known);
4. it holds each analysed class whose `super` is a member that is an object class of kind `class` (so that the document shows each direct subclass of such a member: the *subclasses*).

Rule 4 reads every analysed class (the words above), so the document does not depend on the entries or on the closure. A subclass that rule 4 adds is a member like another: rules 2 to 4 apply to it in turn, so its own superclass, the object classes of its fields and, when it is of kind `class` too, its own subclasses are in the set.

The `super` of a record that is not in the set names a platform class (`java.lang.Object` almost always), or an analysed class that no method of the document needs, or one that cannot be written; a reader treats such a class as unknown, which is the sound direction. The checker takes a class as a type only by its own rules, which read `super` too: a class whose `super` is not `java.lang.Object` or `java.lang.Record` is not a value or an owned class, whether its superclass is in the set or not (`docs/ownership.md` section 3). The record of a modeled exception class lists its fields as the class declares them; no code of the document reads or writes them (L35).

**What a reader takes from rule 4.** A member of kind `class` that no record names as its `super` has no analysed subclass: each analysed class that extends it directly is a member, by rule 4, or cannot be written, and then the member cannot be written either (below) and has no record. This is the one place where a *missing* record is read as a fact (the leaf rule of `docs/ownership.md` section 3; `docs/promise/assumptions.md` section 1, "Leaf class"), so a lifter that leaves a record out makes a class look like a leaf class that is not one: that is a mistake of trusted code, which the promise does not hide (`docs/promise/assumptions.md` section 2, *A mistake stays visible*). An analysed class whose superclass's class file is not on the class path of the run gets no record by rule 4, since that superclass is not an analysed class; `closed_world`'s second case covers a class below it (*A chain through a class outside*, `docs/promise/assumptions.md` section 2; `docs/notes/leaf-classes.md` section 2).

**A class that cannot be written.** A class *cannot be written* when its name, the name of its superclass, or the name or the descriptor of one of its fields holds a character that the rule of 2.2 forbids or an unpaired surrogate, or when two instance fields have the same name (even with different descriptors), or when the first bullet below takes it so. It is still an analysed class if the lifter read it (`docs/promise/assumptions.md` section 1, "Analysed classes"): a class that cannot be written is counted, not left out. It has no record, and it is neither an object class nor a modeled exception class, so a method that needs its record is refused by the rows of section 7 for such a class (a type, a `new`, a field, a call). Elsewhere a reader takes a class that has no record as unknown, which is the sound direction. In two places a missing record would be read as a fact, and there the lifter refuses instead:
- *Rule 4 of the class set.* An analysed class that a class that cannot be written names as its `super` is taken as a class that cannot be written too, and so on up its superclasses: it has no record, and the methods that need one are refused. Otherwise no record would name it as `super`, and if it is of kind `class` it would look like a leaf class (`docs/ownership.md` section 3).
- *L34, step 2.* When a class whose selection step 2 computes cannot be written, or any superclass or superinterface of one, directly or not, cannot be written, whether or not the selection reads that class, the instruction is refused: `UNRESOLVED_DISPATCH`.

A `detail` that would name such a class holds its name, and the name may hold a character that section 7 forbids in a `detail`; section 7 says how it is written.

**What the records are for.** The validator reads names, kinds, superclasses and field types (V-CLS-1, V-FIELD-1, V-NEW-2, V-THROW-1), and which records rule 4 reaches (V-CLS-2). The checker reads the type class of each object class: final or not, abstract or an interface, the finality and the types of its fields, its superclass chain, and whether a record of the document names the class as its `super` (`docs/ownership.md` section 3). The emitter reads the fields, in order, and the superclass chain of an exception class (`docs/naming.md`). Nobody reads a class file again after the lifter.

### 2.6.1 Closed class trees (M6, KS1)

This is M6-T4a's text of the fourth redesign (decision `M6-T4a-r4`, step 0 round 5). The consumers implement it in the hierarchy consumer task, then the lifter activates it. Until that activation, the earlier executable subset applies. The extension keeps `achates-ir/0.1`: unmarked records and documents without the new constructs keep their meaning and bytes. Section 10f adds its validator rules without changing the executable patches of sections 10 to 10d.

**Words, on class files.** A *candidate* is an analysed object class (2.6: analysed, can be written, not throwable) with `ACC_ABSTRACT` and without `ACC_INTERFACE`, whose class file has a `PermittedSubclasses` attribute (JVMS §4.7.31) with at least one entry. Whether a class is a candidate is read from its own class file, and from nothing else. The *tree* of a candidate R whose superclass (`super_class`) is `java/lang/Object` is the smallest set of classes that holds R and, for each candidate in it, every class that its list names. The class files of the run are finite, so the tree is finite.

The candidate and root conditions above fold in KS1's (a) and (b), whose JVM reasons are given below. The closure clauses retain KS1's labels: R's tree is *closed* when (c), (d) and (e) hold of it:

- (c) Every entry of the list of a candidate N of the tree names a class P such that: P is an analysed object class (2.6); P's class file names N as its `super_class` (JVMS §4.1); P is public, or in N's package; Link(P) is linked (L12).
- (d) Every class of the tree is R, a class with `ACC_FINAL`, or a candidate.
- (e) No list of the tree names a class twice.

When R's tree is *closed*, R is a *root*, each candidate of its tree is a *node* (R among them), and each class of it with `ACC_FINAL` is a *variant*. A class is a node only through the tree of a root; no condition above reads “node”. A variant is a final class of this tree, whereas “leaf class” remains M4's term for a non-final class with no analysed subclass.

The lifter reads these facts from the class files of the run, whatever the entries, the closure or the methods' verdicts. It asks L12's Link to load the classes before reading their attributes as facts (2.6, R5-N1). CF4 already stops a class file with this attribute below 61.0; no second version check is added. A non-empty list matters: the pinned HotSpot treats an empty one as not sealed. A root extending another class, such as `ArrayList` or `Enum`, is outside this form. A listed class extending `Object` instead of its lister fails (c), even though the JVM may load it. The JVM checks the subclass's side, not that every entry of a superclass's list actually extends it. See [permitted-subclasses.md](notes/permitted-subclasses.md).

**The record and the class set.** A node's record has two further members after `fields`, in this order: `sealed` (the boolean `true`, the mark), and `permitted` (an array of binary class-name strings, the list in the attribute's order, using 2.2's spelling). Both are present together, and both are absent on every other record; `sealed: false` is not a spelling. The mark means the JVM closure that this section establishes, not a source-language keyword. The list means the attribute's entries, not a list inferred from the classes that happen to extend it. Node fields remain the ordinary `fields` array; whether they make the node's type open is the checker's, not the tree's.

Rule 5 of the class set: it holds every class of the tree of a node that it holds. Rules 1 to 4 of 2.6 still apply to those members. V-CLS-2 gains reach through `permitted`: a record named by the list of a reached marked record is reached. Thus a variant that no method otherwise names is still in the document through its node. Class records remain sorted by `name`, not by the lists.

**The validator's rule is the definition, read on the records.** This table and the rule under it are the rule's one statement in the text. Its left column quotes this section's class-file clauses; its right column reads the same clauses on records. Every other section that uses the rule points here. The checks have their one statement, V1 to V6 word for word, in 10f.

| | The Words and KS1, on class files (quoted from this section) | The rule's text, on the records of a document |
|---|---|---|
| candidate | “an analysed object class (…) with `ACC_ABSTRACT` and without `ACC_INTERFACE`, whose class file has a `PermittedSubclasses` attribute (JVMS §4.7.31) with at least one entry” | A *candidate record* is a marked record of kind `abstract` whose list has at least one entry. |
| tree | “The *tree* of a candidate R whose superclass (`super_class`) is `java/lang/Object` is the smallest set of classes that holds R and, for each candidate in it, every class that its list names.” | The *tree* of a candidate record R whose `super` is `java.lang.Object` is the smallest set of names that holds R and, for each candidate record in it, every name that its list names. |
| (c) | “Every entry of the list of a candidate N of the tree names a class P such that: P is an analysed object class (…); P's class file names N as its `super_class` (…); P is public, or in N's package; Link(P) is linked (L12).” | Every entry of the list of a candidate record N of the tree names a P such that P has a record, and P's record names N as its `super`. |
| (d) | “Every class of the tree is R, a class with `ACC_FINAL`, or a candidate.” | Every name of the tree is R, a name whose record is of kind `final`, or a candidate record. |
| (e) | “No list of the tree names a class twice” | No list of the tree names a name twice. |
| closed, root, node, variant | “R's tree is *closed* when (c), (d) and (e) hold of it.” “When R's tree is *closed*, R is a *root*, each candidate of its tree is a *node* (R among them), and each class of it with `ACC_FINAL` is a *variant*.” | R's tree is *closed* when (c), (d) and (e) hold of it. Then R is a root, each candidate record of its tree is a node (R among them), and each name of it whose record is of kind `final` is a variant. |

**The rule:** *the marked records are exactly the nodes of the closed trees of the document.*

Each clause keeps KS1's quantifiers and their order, and replaces only these words:

- a class by its name, and its class file by its record (V-CLS-1: one record per name);
- “an analysed object class” by “a record”, so “P is an analysed object class” by “P has a record”;
- a class with `ACC_ABSTRACT` and without `ACC_INTERFACE` by a record of kind `abstract`, and a class with `ACC_FINAL` by a name whose record is of kind `final` (2.6's `kind`);
- the superclass (`super_class`) by `super`, and `java/lang/Object` by `java.lang.Object` (2.6's `super`);
- the `PermittedSubclasses` attribute by the mark, and its entries by the list, in the attribute's order;
- “a candidate” by “a candidate record”.

What the right column drops rests on the lifter alone, as rule 4 does. It has already read: the analysed-object-class condition on **every class of a tree** (analysed, can be written, not throwable), on the root by the candidate clause and on every other class by (c); the attribute itself and its version, bounded by CF4; and that a listed class is public or in its node's package, and links. This is not a claim that every class with a record is non-throwable: modeled exception classes also have records (2.6; round-5 N35). The entries themselves are the record's list, so their names and count remain the validator's. No second wording of the rule or of V1 to V6 is supplied here.

A record outside every tree may name a node or a variant as its `super`. It is no variant and gains no hierarchy type; M4's type rule still refuses it. The JVM loads no unlisted subclass of a node and no subclass of a final variant, so no object of such a record exists. An unmarked `super` cycle remains the earlier document's, judged by the earlier rules. A listed class that is not an analysed object class fails (c), including a throwable even if it has a modeled-exception record: its tree gets no mark. The candidate stays an ordinary abstract class; its type, test and cast are refused by the earlier rules.

**The JVM argument, link by link (KS1).** “HELD” names a JVM or standing-condition check; “REFUSED” names a condition of the form; “NOT CLAIMED” names an excluded execution. This table is about programs and does not restate the validator's record rule.

| # | Link | Rests on | Loading probe in `review/M6-T4a` |
|---|---|---|---|
| 1 | A place of node type N holds null or an instance of N | HELD by verification of a class type at a call, return and `putfield` (JVMS §4.10.1.2). An interface is REFUSED | L11, L13 |
| 2 | No object's class is N itself | REFUSED by the candidate's abstract flag; `new N` throws `InstantiationError` and L31 refuses it | Conc, L4b |
| 3 | A class directly below N is named by its list, is in its run-time module (and package unless public), and is not hidden | HELD by JVMS §5.3.5 at 61.0 and above with a non-empty list; REFUSED otherwise by the form and CF4 | L1, L2, L3, L6, L7a, L8 |
| 4 | That class has the analysed bytes of its name | HELD by standing condition 1 for an analysed class that the activation uses, with one defining loader (the variant and each intermediate node in its superclass chain). Other bytes are NOT CLAIMED by the JVM; before promise v4 they are unreachable by KS7's first form (ownership 3.1) | L9 |
| 5 | That class extends N and is one level below it in the tree | REFUSED otherwise by (c)'s `super_class` check | L10 (SU) |
| 6 | It is a variant or a candidate to which links 2 to 6 apply again | (d); a final class's subclass is refused by the JVM at every version | L5 |
| 7 | The object's class is a variant of N's tree | Induction down the finite tree along its superclass chain; (e) forbids duplicate entries | L15, SDup |

L12's Link uses one fresh loader for World's classes, and standing condition 1 gives the program one loader. The names, module and package at §5.3.5 are the same. A no from Link's own bounds refuses the tree. If the tool linked a class that the program refused, the model would have an uninhabited case, changing no outcome. The check is by class file for javac, ECJ, kotlinc and assembler alike. Sealed interfaces, hierarchies closed only by convention and Java enums with constant bodies stay outside this form.

**Kotlin library exceptions (KS4).** A throwable class of the pinned Kotlin standard library is a modeled exception class when its binary name meets 2.6's modeled-exception name rule; its superclass chain reaches a predefined class through classes of that library; each of those classes' constructors of L35's descriptors (`()V`, `(Ljava/lang/String;)V`) has L35's trivial code; and the chain is clean (L35). Here L35's “every constructor” reads those two descriptors only: every call of any other descriptor is still `UNKNOWN_EXTERNAL`, so none of its code runs in a model. The rule for analysed application throwables stays as it was.

On the pinned library this models five classes: `kotlin.NoWhenBranchMatchedException`, `kotlin.KotlinNothingValueException`, `kotlin.UninitializedPropertyAccessException`, `kotlin.KotlinNullPointerException`, `kotlin.io.ReadAfterEOFException`. The first is the fresh exception in an exhaustive inline `when`'s default arm. The model keeps that arm as a `throw`, exact even where unreachable. The other ten library throwables fail the chain or trivial-code condition: the two subclasses of `Error`, `TypeCastException`, the six I/O subclasses reaching non-predefined I/O classes, and `InstantFormatException` whose `(String)V` calls an intrinsic. The measured list is `docs/notes/m6-t4a-r3.md` section 3 and the review set's section 4b.

For a lifted `throw` of such a library class, the class set also holds its ordinary exception record and each non-predefined library superclass through which its modeled chain runs, in the existing sorted record order. This is the library-exception extension of rules 1 and 2: it makes the chain available to V-THROW-1 and the emitter, which read no class file after lifting. The predefined end has no record. These records have no `sealed` mark, supply no object type and do not turn library classes into analysed classes for `closed_world` or closure selection. An unused library exception adds no record. V-CLS-2 reaches them from the `throw` and then their `super` members, exactly like an application-exception chain.

Link(E) already defines such a class from the pinned library's bytes: the library is a platform-marked element of the class path; its non-image names outside `java/` are World's bytes (L12, 7.1). World reads those bytes when the rule asks, not when the index is built (N38). No new loader source is added. Without that class-path element this sentence models none of its classes. The program's library is standing condition 2's: the behavior of a modeled constructor is the constructor behavior there. The draft promise's completion of that condition's list of kinds belongs to its own approval, not to this text.

### 2.7 Extracted constants (M5)

- `constants` is optional and present exactly when the document has a `load` of a `static` place; it holds the records of 2.7, once per field, in the order there. It follows `classes` when that member exists, otherwise `methods`. A constant holder need not be an object class in `classes`: its binary name lives in the constant record.

For the class-declaration rule above, an object or throwable class that a method names is declared in `classes` (2.6); a static constant's holder is named by `constants` instead (2.7).

A field key F is the triple `(class, name, type)`: its **declaring** class's binary name, field name, and exact field descriptor, never a field name alone (JVMS 4.5, 5.4.3.2). The constant set is precisely the keys that a lifted method's `load static` names. Refused methods contribute no record. `constants` is absent when the set is empty; otherwise it is a non-empty array of records sorted lexicographically by the UTF-8 bytes of the three components, with no duplicate key. Each class component and field name meets 2.6's class-record name rule (2.2 and section 9, rule 3); a field name has no exception for `<init>` or `<clinit>`. Descriptors are `Z B S C I J` or an array of one of them, at most 255 dimensions. A holder need not meet the object-class rules of 2.6.

A scalar record has exactly `class`, `name`, `type`, `value`. `value` is a canonical decimal **string**, as 3.2's integer literal, in the descriptor's range: `Z` is `"0"` or `"1"`, `B` −128…127, `S` −32768…32767, `C` 0…65535, and `I` and `J` section 1's ranges. These are the values reflection reads after initialization, including the field's `ConstantValue` or default when no initializer assigns it.

An array record has exactly `class`, `name`, `type`, `root`, `arrays`. `root` is a non-negative integer id. `arrays` is a flat, non-empty array of records with exactly `id`, `type`, `elements`. A node's `type` is its exact array descriptor; `elements` is an array of scalar strings in the ranges above when its component type is primitive, or integer node ids when its component type is an array. No JSON `null`, `"null"`, object element, or unsupported type is allowed. A child id names a node of exactly the component type. Node ids are 0, 1, …, in **postorder**, visiting elements in index order from the root; children precede parents, the root is last and has the field's type. Every node is reachable and occurs once in this traversal. Thus the graph is a tree: no cycle, repeated child, unused node, or second parent.

```json
{"class":"p.Tables","name":"N","type":"J","value":"-7"}
{"class":"p.Tables","name":"T","type":"[[I","root":2,"arrays":[{"id":0,"type":"[I","elements":["1","2"]},{"id":1,"type":"[I","elements":[]},{"id":2,"type":"[[I","elements":[0,1]}]}
```

**Sharing is refused**, rather than expanded. For each D needed by a read that passes L38.1–L38.3 and the name rule, extraction reads **every static final field D declares whose type 2.7 allows**, in one fresh loader and thread (L38.4). This batch is fixed by D's bytes, regardless of the requested entries, their closure, access from a particular reader, name eligibility for a record, or any method's other refusal reasons. Enumerate the fields from the parsed bytes, never from reflection. Each field triple occurs once in the batch; reading the same field twice in a method is not sharing.

Walk the entire batch in key order, children in index order, with one identity map. Visit each array's elements once, retaining the graph's edges and which field roots reach each node; do not expand shared subgraphs. A repeated array identity, within one field or between fields, is `CLINIT_SIDE_EFFECT` at reads of **every** field whose reachable arrays participate in that sharing. A top-level null or null row is `NULL_ELEMENTS` at reads of every field that reaches it. Continue past nulls and repeated identities, completing the graph and field-root reachability before assigning reasons; a field that reaches both has both reasons. Invalid fields still participate in the walk and in sharing attribution to other fields. Equal array contents with distinct identities are not sharing.

The final document records only successful constants used by lifted methods; pruning never changes the extraction batch or its results. Thus `AliasPair`'s A and B are refused even with just entry f, while `NoAliasPair`'s distinct arrays pass. Cross-class array sharing cannot be built by L38.3, which neither reads another class nor calls code. The choice keeps the ownership forest (ownership.md 2, 6) without a new assumption.

**Bound.** L38.3 sets N = **1024 elements** per initializer. For the one initializer the JVM runs, the sum of the lengths of all allocated arrays is at most N, and their number is at most N plus the number of allocation instructions in D's bytes (an allocation can make an empty outer array). `ConstantValue` fields are scalars; no array is created before initialization. The record's total element count per declaring class is at most N. Zero-length nodes are bounded by D's allocation instructions as well as N; neither the walk nor the source is bounded by a tree expansion. The Lean and memory measurements are in `docs/notes/m5-t1a-text.md`.

For M5 refusals, V-RSN-3 also admits `CLINIT_SIDE_EFFECT` without `detail`, and V-RSN-4 requires its `at` to be the reading `getstatic`'s offset. Earlier valid documents retain their meaning. Section 11's `m4-refused` example now uses L38's M5 static-read reasons.

The validator checks the record and its references by 9a, without running bytecode. It establishes the types and shape the checker and emitter use. Like L12 and the earlier IR's bytecode correspondence, the fact that a supplied document was actually extracted from the named class is the lifter's responsibility, not a claim of `validate-ir`.

## 3. Nodes

Every node is a JSON object with a member `k` that names its kind. Members are exactly those listed: no other member is allowed, and an optional member (`line`) is absent when it does not apply, never `null`. Types written `expr`, `cond` and `place` are nodes of that class; `name` is a string as in 2.5. The numbers in a document are the JSON integers `at`, `line`, `id`, `target` and `outline`, and from M5 the constant-node ids and reference elements of 2.7; the value of a `const` is a JSON string of decimal digits (section 9).

### 3.1 Places

| `k` | Members | Meaning |
|---|---|---|
| `local` | `name` | The parameter or local `name` |
| `static` | `class`, `name`, `type` | The field triple in the constants record (2.7), read only by the whole-assignment load below |
| `elem` | `array` (a place), `index` (expr of type `I`) | The element `index` of the array object that the place `array` holds |
| `field` | `base` (a place), `class` (a class name), `name` | The field `name` of the object that the place `base` holds. `class` is the class that declares the field (below) |

The type of a `local` place is the type of the local (a parameter of type `Z`, `B`, `S` or `C` has its own type, which appears only in the copy of L7). The `array` of an `elem` has an array type `[<t>`, and the place has the *access type* of `<t>`: `I` when `<t>` is `Z`, `B`, `S`, `C` or `I`, `J` when it is `J`, and `[<t'>` when `<t>` is `[<t'>` (so a place of `[[I` is of type `[I`: a row). In M3 the `array` of an `elem` is a `local` (V-ELEM-1): no place is nested, and a row of an array of arrays is read into a local before it is used as an array (L23). An `elem` is written by `store` (3.3) and read by a `load` that is the whole `value` of an `assign` (V-HEAP-1); it is defined only where V-NN-1 and V-IDX-1 hold.

The `base` of a `field` is a `local` place of a class type (V-FIELD-1: no place is nested, as for an `elem`, so an object that is the field of another is read into a local first, L32). `class` is the class that declares the field: the class of the type of `base`, or one of its superclasses, found through the `super` members of the records (2.6), and its record lists a field `name` (V-FIELD-1). The place has the *access type* of that field's `type`: `I` when it is `Z`, `B`, `S`, `C` or `I`, `J` when it is `J`, and an array or a class type as it is. A field whose type is not an IR type (`F`, `D`, an array of them, a class that is not an object class, an array of classes) is named by no place: the lifter refuses the instruction (7, L32). Like an `elem`, a `field` is written by `store` and read by a `load` that is the whole `value` of an `assign` (V-HEAP-1), and it is defined only where V-NN-1 holds: the object that `base` holds is not `null`. The value that a field read gives is the field's value at the moment the statement runs: a field of an array or class type can hold `null` (a new object has every field zero, section 1), so a read of one is used as a reference only after the check of V-NN-1.

```json
{"k":"local","name":"a"}
{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}}
{"k":"field","base":{"k":"local","name":"this"},"class":"p.A","name":"w"}
```

**`static` (M5).** Exactly `{"k":"static","class":D,"name":n,"type":descriptor}`. Its triple names a record of 2.7. The access type is `I` for `Z B S C I`, `J` for `J`, and the array descriptor itself otherwise. Only a `load` that is the whole `value` of an `assign` may read it, as for `field` and `elem`; `store` and checks cannot name it. L38 writes the read at the `getstatic` instruction, and the value model binds an array result to a constant root, never to a fresh allocation. The value is the recorded constant at the anchor of `extracted_constants`; `clinit_ok` covers initialization and L38 covers linking. Neither is simulated by an initializer in the IR. Narrow reads extend exactly as L32's field reads and section 1 say.

### 3.2 Expressions

An expression has no effect and cannot throw (section 4). It is evaluated where its statement runs. A `call` is not an expression: it has effects and can throw, so it appears only as the whole `value` of an `assign` or as a statement of its own (3.3). Nor is a read of an array element, a field, or a static, nor an allocation: they read or change the heap, so each is the whole `value` of an `assign` (V-HEAP-1). So every expression that is a part of another is a function of the locals alone, the same at any moment between two assignments to the locals that it reads, and what the lifter keeps as a pending expression (L2) never reads the heap.

| `k` | Members | Type | Meaning |
|---|---|---|---|
| `const` | `type` (`I`, `J`, an array type or a class type), `value` (a string) | `type` | The constant. For `I` and `J`, `value` is `0`, or an optional `-` and a digit `1`–`9` and more digits, in the range of `type` (V-CONST-1). For an array type or a class type `value` is the string `null` (four letters: a JSON string, since a document has no JSON `null`): the null reference of that type |
| `load` | `place` | the type of the place | The current value of the place. A `load` of an `elem`, a `field`, or a `static` reads the heap: it is the whole `value` of an `assign` and nowhere else (V-HEAP-1) |
| `unop` | `op`, `arg` | the result of `op` | 3.2.1 |
| `binop` | `op`, `left`, `right` | the result of `op` | 3.2.1 |
| `conv` | `op`, `arg` | the result of `op` | 3.2.1 |
| `alen` | `array` (a `local` place of an array type, V-ELEM-1) | `I` | The length of the array object that the place holds, from 0 up. Defined only when the place is not `null` (V-NN-1). The length of an object never changes, so `alen` is a function of the local that its place names, like any other expression |
| `newarray` | `type` (an array type of one dimension), `length` (expr of type `I`) | `type` | A new array object of that type and length, every element 0 (`false` for `[Z`). Defined only when `length` is not negative (V-NEW-1). The whole `value` of an `assign` (V-HEAP-1) |
| `new` | `class` (a class name) | `L<class>;` | A new object of `class`, with every field zero (section 1). It runs no constructor: the constructor is the `call` that follows it (L31, L33). `class` is an object class of kind `final` or `class` (V-NEW-2). The whole `value` of an `assign` (V-HEAP-1) |
| `multianewarray` | `type` (an array type), `lengths` (an array of two or more exprs of type `I`, as many as `type` has dimensions) | `type` | A new array object of `type` of length `lengths[0]`; each element is a new array object of the type below, of length `lengths[1]`, each a different object, and so on down; the elements of the last dimension are 0 (a count below a dimension of length 0 is checked and builds nothing). Defined only when no length is negative (V-NEW-1). The whole `value` of an `assign` (V-HEAP-1) |

```json
{"k":"const","type":"I","value":"-2147483648"}
{"k":"const","type":"J","value":"4294967296"}
{"k":"load","place":{"k":"local","name":"a"}}
{"k":"unop","op":"lneg","arg":{"k":"load","place":{"k":"local","name":"x"}}}
{"k":"binop","op":"ishl","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"33"}}
{"k":"conv","op":"l2i","arg":{"k":"load","place":{"k":"local","name":"n"}}}
{"k":"const","type":"[I","value":"null"}
{"k":"const","type":"Lp/A;","value":"null"}
{"k":"new","class":"p.A"}
{"k":"load","place":{"k":"field","base":{"k":"local","name":"this"},"class":"p.A","name":"w"}}
{"k":"alen","array":{"k":"local","name":"a"}}
{"k":"newarray","type":"[B","length":{"k":"load","place":{"k":"local","name":"n"}}}
{"k":"multianewarray","type":"[[I","lengths":[{"k":"load","place":{"k":"local","name":"n"}},{"k":"const","type":"I","value":"3"}]}
```

#### 3.2.1 Operations

The operation is named by the JVM mnemonic, and means what JVMS §6.5 says for that instruction on values of the operand types. The table gives the operand types, and the points of §6.5 that are easy to get wrong. The Lean definition of each is in `docs/naming.md`, "Runtime".

| `op` | Node | Operands → result | Meaning |
|---|---|---|---|
| `iadd` `isub` `imul` | binop | `I I → I` | The 32 low-order bits of the exact result (wraps) |
| `idiv` | binop | `I I → I` | The exact quotient rounded toward 0. `MIN / -1 = MIN`, without exception. **Defined only when `right ≠ 0`** (3.3, V-DIV-1) |
| `irem` | binop | `I I → I` | `left − (left idiv right) × right`: the sign of `left`. `MIN % -1 = 0`. **Defined only when `right ≠ 0`** |
| `iand` `ior` `ixor` | binop | `I I → I` | Bitwise |
| `ishl` `ishr` `iushr` | binop | `I I → I` | `left` shifted by `right & 0x1f`: left, arithmetic right (the sign bit is copied), logical right (zeros come in) |
| `ladd` `lsub` `lmul` | binop | `J J → J` | The 64 low-order bits of the exact result |
| `ldiv` `lrem` | binop | `J J → J` | As `idiv` and `irem`, at 64 bits. **Defined only when `right ≠ 0`** |
| `land` `lor` `lxor` | binop | `J J → J` | Bitwise |
| `lshl` `lshr` `lushr` | binop | `J I → J` | `left` shifted by `right & 0x3f`. **The count `right` is an `int`**: a `long` count is narrowed with `l2i` first, and then masked |
| `lcmp` | binop | `J J → I` | `-1` when `left < right`, `0` when they are equal, `1` when `left > right`, as signed integers (JVMS §6.5 `lcmp`) |
| `ineg` | unop | `I → I` | `0 − arg`, wrapping: `ineg(MIN) = MIN` |
| `lneg` | unop | `J → J` | `0 − arg`, wrapping |
| `i2l` | conv | `I → J` | Sign extension |
| `l2i` | conv | `J → I` | The 32 low-order bits |
| `ofBool` | conv | `Z → I` | `false ↦ 0`, `true ↦ 1` (D10) |
| `toBool` | conv | `I → Z` | `true` when the low bit is 1, that is `arg & 1 = 1` (D10; the narrowing `ireturn` applies to a `boolean` method, JVMS §6.5 `ireturn`) |
| `i2b` | conv | `I → I` | The low 8 bits of `arg`, sign-extended: −128 … 127 (JVMS §6.5 `i2b`) |
| `i2s` | conv | `I → I` | The low 16 bits of `arg`, sign-extended: −32768 … 32767 |
| `i2c` | conv | `I → I` | The low 16 bits of `arg`, zero-extended: 0 … 65535 |
| `ofByte`, `ofShort` | conv | `B → I`, `S → I` | The value, sign-extended, so it is preserved (the entry of a `byte` or `short` parameter, L7) |
| `ofChar` | conv | `C → I` | The value, zero-extended, so it is preserved |
| `toByte`, `toShort` | conv | `I → B`, `I → S` | The low 8 or 16 bits of `arg` as a `byte` or a `short`: the narrowing that `ireturn` applies in a method that returns one, JVMS §6.5 `ireturn` (checked on the pinned JVM, `docs/notes/ir-spec-m3.md`) |
| `toChar` | conv | `I → C` | The low 16 bits of `arg` as a `char` |

`i2b`, `i2s` and `i2c` are the instructions of the same names: an `int` that is narrowed inside a body is still an `int`. The six boundary conversions are not instructions; they exist so that the type of the value at a descriptor boundary is in the IR (as `ofBool` and `toBool` are, D10), and the Lean type of a parameter or result is the IR's type. `toByte(i2b(x))` is `i2b(x)` as a value of type `B`; the lifter writes both when the source has a cast and a `byte` return (L7 narrows whatever is returned, and L9 forbids dropping the `i2b`).

#### 3.2.2 Conditions

A *condition* is the node that an `if` tests. It is not an expression: it has no value and no type, and it appears nowhere else (V-KIND-1). There are two kinds, `cmp` and `nullcmp`; a test of one reference against another (`if_acmpeq`, `if_acmpne`) is not in the IR: the lifter refuses it with `IDENTITY` unless one side is `null` (section 7, L37).

| `k` | Members | Meaning |
|---|---|---|
| `cmp` | `op`, `left`, `right` | `left` and `right` are expressions of type `I`. The condition holds when `left op right` as signed integers |
| `nullcmp` | `op`, `arg` | `arg` is an expression of an array type or a class type. The condition holds when `arg` is `null` (`op` is `isnull`) or is not `null` (`op` is `notnull`) |

For `cmp`, `op` is one of `icmpeq icmpne icmplt icmpge icmpgt icmple` (equal, not equal, less, greater or equal, greater, less or equal): the mnemonic of `if_icmp<cond>` without the `if_`. An `if` on a `long` goes through `lcmp` (3.2.1): `lcmp(a, b) < 0` is `a < b`. For `nullcmp`, `isnull` is `ifnull` and `notnull` is `ifnonnull`. A `nullcmp` reads no object and cannot throw: a test of a `null` reference is not a dereference, so it has no `check.nonnull` before it (L27).

```json
{"k":"cmp","op":"icmplt","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"load","place":{"k":"local","name":"n"}}}
{"k":"nullcmp","op":"isnull","arg":{"k":"load","place":{"k":"local","name":"a"}}}
```

The *negation* of a `cmp` has the same operands and the opposite `op`: `icmpeq` and `icmpne`, `icmplt` and `icmpge`, `icmpgt` and `icmple` are each other's. It holds exactly when the condition does not (the operands are `int`, so the order is total). The negation of a `nullcmp` has the same `arg` and the other `op` (`isnull` and `notnull`): a reference is `null` or it is not. The structurer uses it (13.5).

#### 3.2.3 In range

Inside a body a `boolean`, a `byte`, a `short` and a `char` are an `I` (section 1), and the JVM does not narrow an argument on its way into a method (JVMS §6.5 `invokestatic`, `invokevirtual`; A1). So a call that passes an `I` where the callee's parameter has type `Z`, `B`, `S` or `C` is right only when the value is in the range of that type: the callee's model takes a value of the type. The lifter writes such a call only when the IR *shows* that the value is in range, by forms that depend on nothing but the method itself (L19); otherwise the callee has no model for this call.

The *range* of `Z` is 0 … 1, of `B` −128 … 127, of `S` −32768 … 32767 and of `C` 0 … 65535. An expression `e` of type `I` is *in range of T given X*, for `T` one of `Z`, `B`, `S` and `C` and `X` a set of locals, when one of these holds:
1. `e` is a `const` of type `I` whose value is in the range of `T`.
2. `e` is a `conv`: `i2b` is in range of `B` and `S`, `i2s` of `S`, `i2c` of `C`; `ofBool` is in range of every `T`, `ofByte` of `B` and `S`, `ofShort` of `S`, `ofChar` of `C` (the ranges are those of the types of the operation: `i2b` gives −128 … 127, `ofChar` gives 0 … 65535, and so on).
3. `e` is a `binop` `iand`, `ior` or `ixor` whose two operands are in range of `T` given `X`. The range of each `T` is the set of the `int` values whose bits above a width are all equal to a sign bit (`B` and `S`) or all 0 (`Z` and `C`); a bitwise operation on two such values has equal bits there too.
4. `e` is a `binop iand` one of whose operands is a `const` `c` of type `I` with 0 ≤ c and `c` in the range of `T`: the result lies in 0 … c, which is in the range of `T` because the lower end of every range is 0 or below.
5. `e` is a `load` of a local that is in `X`.
6. `e` is a call node (it is the whole `value` of an `assign`, and the local that the `assign` targets is judged by 5) whose callee returns `Z`, `B`, `S` or `C` of a range that lies in the range of `T`: the callee's `ireturn` narrowed the value (JVMS §6.5 `ireturn`; section 1).
7. `e` is a heap read (the whole `value` of an `assign`, as in 6) of an `elem` of an array of element type `Z`, `B`, `S` or `C`, or of a `field` of such a type, of a range that lies in the range of `T`: the read gives a value of that type (section 1).

The ranges are nested as follows: the range of `Z` lies in all four; that of `B` lies in `B` and `S`; that of `S` in `S`; that of `C` in `C`. For a call node and a heap read, 6 and 7 are about the *value of the `assign`*: such an `assign` counts as having a `value` in range of `T` when its callee or its place has the type that 6 or 7 names.

The *T-locals* of a method are the largest set `X` of its locals of type `I` that are not parameters such that every `assign` that targets a member of `X`, in `body` and in the outlines, has a `value` that is in range of `T` given `X` (a call node or a heap read counting as 6 and 7 say). An expression is *in range of T* when it is in range of `T` given the T-locals of its method. Every value that a member of `X` holds was assigned by one of those statements (V-USE-2: a local holds nothing before its first assignment), so, by induction on the steps of a run, it is in range of `T`: the set is an invariant of every run, whatever the order of the assignments or the number of times a loop runs. The copy of a parameter of type `Z`, `B`, `S` or `C` (L7) is a member for its own type: its one assignment is an `ofBool`, `ofByte`, `ofShort` or `ofChar`. No other form is in range: an `I` parameter, an arithmetic result, a `load` of a local that has an assignment that is none of the above. The predicate is flow-insensitive on purpose: it is a sound over-approximation that a reader can check by looking at the assignments of the locals. The checker's own use of it at a call site is in `docs/ownership.md`.

#### 3.2.4 Closed-tree tests (M6, KS3)

The expression `{"k":"test","class":"p.A","arg":{"k":"load","place":{"k":"local","name":"s"}}}` has exactly `k`, `class`, `arg`, in that canonical order. `class` is a binary class name with a record; `arg` is a pure expression of the class type C. C and the tested class P belong to the same tree of 2.6.1; P can be a node or a variant. The expression has type `I`: 0 on null, 1 when the object's variant is P or below P in that tree, 0 otherwise. This is JVMS §6.5 `instanceof`, not an identity or equality test. Its depth is 1 plus the depth of `arg`; all earlier depth and nesting limits stay.

The lifter writes it for `instanceof P` only when P is accessible to the caller (public or in its package), as well as the same-tree condition. For a non-null operand the JVM resolves P and can throw an access error; on null it returns 0 without resolving P. The access and loading checks rest on the lifter, since the record does not retain access flags. Every other `instanceof`, including one on an interface or between two trees, stays `UNSUPPORTED_INSN:instanceof`. An `object` or `data object` class tested with `is` is an ordinary final variant for this rule. Reading its static `INSTANCE` and comparing it by equality remain the static and call rules' refusals; comparing identities remains L37's.

### 3.3 Statements

`line` is optional on `assign`, `store`, `check.divisor`, `check.nonnull`, `check.index`, `check.newsize`, `return`, `throw`, `call`, `if` and `switch`: the source line (1–65535) of the instruction the statement stands for, from the LineNumberTable (section 6, L10). It is absent when the class file has no line for that instruction. `loop`, `block`, `break`, `continue` and `outlined` stand for no instruction (the structurer writes them) and have no `line`.

| `k` | Members | Meaning |
|---|---|---|
| `assign` | `local` (a name), `value` (expr, a call node, a heap read, `new`, `newarray` or `multianewarray`), `line`? | Evaluate `value`, then set the local or parameter `local` to it. The types are equal (V-ASG-1). A parameter of type `Z`, `B`, `S` or `C` is not a target. A *call node* is `{"k":"call","target","args"}` (below): the statement runs the call and sets `local` to its result. A *heap read* is a `load` of an `elem` or of a `field` (3.1): the statement sets `local` to the element or the field as it is when the statement runs. `new`, `newarray` and `multianewarray` allocate (3.2): `local` is set to a reference to the new object |
| `store` | `place` (an `elem` or a `field`), `value` (expr), `line`? | Evaluate `value` and, for an `elem`, the `index` of `place`; then write `value` to that element of the array object that `place`'s array holds, or to that field of the object that `place`'s base holds, narrowed to the element or field type (section 1: the low 8 bits for `[B` and `B`, the low bit for `[Z` and `Z`, the low 16 bits for `[S`, `S`, `[C` and `C`, nothing for the others). Defined only when the array or object is not `null` and, for an `elem`, the index is in range (V-NN-1, V-IDX-1). The type of `value` is the type of the place (V-STORE-1). It changes the heap, and no local |
| `check.divisor` | `divisor` (expr of type `I` or `J`), `line`? | Evaluate `divisor`. If it is 0 (at its own width: a `long` of 2³² is not 0), the method ends by throwing `java.lang.ArithmeticException`. Otherwise nothing happens |
| `check.nonnull` | `place` (a `local` place of an array type or a class type, V-ELEM-1), `line`? | Evaluate `place`. If it holds `null`, the method ends by throwing `java.lang.NullPointerException`. Otherwise nothing happens |
| `check.index` | `array` (a `local` place of an array type, V-ELEM-1), `index` (expr of type `I`), `line`? | Evaluate `array` and `index`. If `index` is negative or is not below the length of the array object, the method ends by throwing `java.lang.ArrayIndexOutOfBoundsException`. Otherwise nothing happens. Defined only when the array is not `null` (V-NN-1) |
| `check.newsize` | `length` (expr of type `I`), `line`? | Evaluate `length`. If it is negative, the method ends by throwing `java.lang.NegativeArraySizeException`. Otherwise nothing happens |
| `return` | `value`? (expr), `line`? | Evaluate `value`, if there is one, and end the method, returning it (or nothing). `value` is absent exactly when the method returns `V` (V-RET-1); its type is the method's return type. In a method that returns `Z`, `B`, `S` or `C` it is a `toBool`, `toByte`, `toShort` or `toChar` node (L7) |
| `throw` | `class` (a class name), `line`? | The method ends by throwing an exception of `class`. Nothing is evaluated and no value is thrown: an exception is its class alone (D11; `docs/promise/same-behavior.md` section 2). `class` is a modeled exception class (V-THROW-1, 2.6, L35) |
| `call` | `target` (a method id), `args` (array of expr), `dispatch`?, `line`? | Evaluate the `args`, left to right, then run the method `target` on them. The result is dropped |
| `if` | `cond` (a condition), `then`, `else` (arrays of statements), `line`? | Evaluate `cond`. Run `then` if it holds and `else` if it does not. Either array may be empty |
| `switch` | `selector` (expr of type `I`), `cases` (array of *case*), `default` (array of statements), `line`? | Evaluate `selector`. Run the `body` of the case whose `keys` hold its value; when no case does, run `default` |
| `loop` | `id`, `body` | Run `body`, and again when it ends normally or with `continue` of this loop. The statement ends only by a `break` of this loop, or by something that leaves it (4) |
| `block` | `id`, `body` | Run `body`. A `break` of this block ends the statement normally |
| `break` | `target` | Leave every statement up to the `loop` or `block` whose `id` is `target`, and go on after it |
| `continue` | `target` | Leave every statement up to the `loop` whose `id` is `target`, and run its `body` again |
| `outlined` | `outline` | Run the `body` of the outline whose `id` is `outline`, here (3.5) |

- A *case* is `{"keys", "body"}`: `keys` is a non-empty array of strings, each the canonical decimal spelling of an `I` (as the `value` of a `const`), and `body` is an array of statements. `cases` may be empty (every key went where `default` goes). A selector value that is in no `keys` goes to `default`; a case holds no fall-through (the structurer writes a fall-through with `block` and `break`, section 13).
- A *call* names its callee by its method id (2.2): `target` is the id of a lifted method of the same document or an admitted JDK row of 7.2 (V-CALL-2), `args` has one expression for each ordinary entry of a lifted callee's `params` (a `kind: "marker"` entry is omitted, 2.3 and L40), or of a JDK row's adapted descriptor (7.2), the receiver first for an instance method, of the parameter's type; the argument of a parameter of type `Z`, `B`, `S` or `C` is an expression of type `I`, and 3.2.3 and L19 say when the lifter writes such a call (V-CALL-1). The callee runs in a state of its own: its ordinary parameters hold the values of the `args`, and the caller's locals are not touched. It runs on the heap that the caller has: what it writes to the arrays and objects that its arguments reach, and to those that it makes reachable from them, is there when the call ends (section 4). The call ends the caller's run when the callee throws (with the exception the callee threw: there is no handler) and does not end when the callee does not. A call node as the `value` of an `assign` has the type of the callee's return, with `Z`, `B`, `S` and `C` read as `I` (the callee's `return` narrowed the value, JVMS §6.5 `ireturn`: it is in range of its type, 3.2.3), and the callee's return is not `V` (V-CALL-1); a call statement may name a callee of any return type. Recursion, direct and through other methods, is allowed.
- A call of an instance method (a callee whose first parameter is `this`) has the member `dispatch`, `exact` or `cha`, and a call of a static method has none (V-CALL-1). `exact` says that the call runs `target` and no other method, whatever the class of the receiver: `target` is private or final, or the class that the instruction names is final, or the instruction is an `invokespecial` (L34). `cha` says that `target` is the only method that the call can run among the analysed classes, found by class-hierarchy analysis over the analysed classes (2.6, L34): the call is right only when no class outside the analysed classes overrides or implements it, which is the assumption `closed_world` (`docs/promise/assumptions.md`). The meaning of the node is the same for both: run `target` on the arguments. The receiver is `args[0]`, a `load` of a local (V-CALL-1), so that V-NN-1 can name it, and a call of an instance method other than a constructor is defined only where V-NN-1 holds: the receiver is not `null`. A constructor is called on an object that a `new` made, or on `this`, and needs no check.
- A `loop` whose `body` is empty is valid, and means what any `loop` means: it never ends (a `break` of it cannot be written, so it cannot complete normally). The structurer writes one for a cycle of blocks that have no statement (13.1: threading leaves a trivial block that goes to itself; `Threaded.asm`, `trivialCycle`), and the emitter writes it like any other loop (M2-T3b).
- A statement *can complete normally* unless it is: a `break`, `continue`, `return` or `throw`; an `if` whose two arrays cannot; a `switch` none of whose arms (the `body` of each case, and `default`) can; a `loop` that no `break` leaves (no `break` whose `target` is its `id`, anywhere inside it, outlines included); a `block` whose `body` cannot and that no `break` leaves; an `outlined` whose outline's `body` cannot. An array *can complete normally* when it is empty or its last statement can. In a valid document no statement follows one that cannot complete normally (V-BODY-1), so a jump ends its array, and a `body` cannot complete normally: every run of a method ends at a `return` or a throw (a `throw` statement, or a check or a callee that throws), or does not end.

```json
{"k":"assign","local":"r","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}},"line":4}
{"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"b"}},"line":7}
{"k":"return","value":{"k":"load","place":{"k":"local","name":"r"}},"line":9}
{"k":"return","line":9}
{"k":"check.nonnull","place":{"k":"local","name":"a"},"line":5}
{"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":5}
{"k":"check.newsize","length":{"k":"load","place":{"k":"local","name":"n"}},"line":6}
{"k":"assign","local":"t1","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}}},"line":5}
{"k":"store","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}},"value":{"k":"const","type":"I","value":"7"},"line":5}
{"k":"assign","local":"t1","value":{"k":"call","target":"p.A#twice(I)I","args":[{"k":"load","place":{"k":"local","name":"a"}}]},"line":3}
{"k":"call","target":"p.A#twice(I)I","args":[{"k":"load","place":{"k":"local","name":"a"}}],"line":4}
{"k":"break","target":2}
{"k":"continue","target":0}
{"k":"outlined","outline":0}
{"k":"assign","local":"t1","value":{"k":"new","class":"p.A"},"line":3}
{"k":"assign","local":"t2","value":{"k":"load","place":{"k":"field","base":{"k":"local","name":"this"},"class":"p.A","name":"w"}},"line":5}
{"k":"store","place":{"k":"field","base":{"k":"local","name":"this"},"class":"p.A","name":"x"},"value":{"k":"load","place":{"k":"local","name":"v"}},"line":6}
{"k":"call","target":"p.A#set(I)V","args":[{"k":"load","place":{"k":"local","name":"t1"}},{"k":"const","type":"I","value":"1"}],"dispatch":"exact","line":4}
{"k":"throw","class":"java.lang.IllegalArgumentException","line":7}
```

**M6 narrowing (KS2.4, KS3.2).** An `assign` can have the further member `narrow`, after `value` and before `line`, with value `true`; it is absent on every ordinary assignment, and `false` is not a spelling. Its value is exactly a `load` of a reference local x of class type C, and its target is a local y of class type P strictly below C in the same tree. It means the successful `checkcast P` of that same JVM reference followed by its copy to y. It allocates nothing, writes no heap field and preserves identity. The validator requires 6.1's must-analysis to prove P (or a class below P) for x at this point. The emitter writes the projection only for this flag, never for an ordinary flow of two different class types. Its total fallback is unused on every execution in A. This flag adds no throwing cast or `ClassCastException` to the model.

The compound statements are in the examples of section 11 (`if`, `switch`, `loop`, `block`, `outlined`).

### 3.4 Depth

The *depth* of an expression counts the levels of nodes from its root to its deepest leaf:

- a `const` or a `load` of a `local` has depth 1 (the `place` of such a `load` is not counted), and so does an `alen` (its `array` is a `local`);
- a `load` of an `elem` has depth 1 plus the depth of the `index` of the place (the heap read, whole `value` of an `assign`); a `load` of a `field` has depth 1 (its `base` is a local, like the `array` of an `alen`), and so has a `new`;
- a `unop` or a `conv` has depth 1 plus the depth of its `arg`;
- a `binop` has depth 1 plus the larger of the depths of its `left` and its `right`;
- a `cmp` has depth 1 plus the larger of the depths of its `left` and its `right`, as a `binop` does; a `nullcmp` has depth 1 plus the depth of its `arg`;
- a `call` node has depth 1 plus the largest depth of its `args` (1 when it has none);
- a `newarray` has depth 1 plus the depth of its `length`, and a `multianewarray` 1 plus the largest depth of its `lengths`.

The depth of a statement is the depth of the expression or condition it holds: its `value` (`assign`, `return` when it has one), its `divisor` (`check.divisor`), its `length` (`check.newsize`), its `cond` (`if`), its `selector` (`switch`); for a call, in either form, the depth of the call node; for `check.index` the depth of its `index`; for `store` the larger of the depths of its `value` and of the `index` of its place; for a `store` to a field the depth of its `value`; for `check.nonnull`, `throw`, `loop`, `block`, `break`, `continue` and `outlined` there is none. The arrays that a statement holds are statements, each with a depth of its own. **In a valid document every statement has depth at most N = 64** (V-SYN-4, section 10). `a + b` has depth 2 and `x` under 63 `ineg` has depth 64.

N bounds the IR, not the methods the tool can model: a method whose bytecode builds a deeper tree (a class file can hold one about 65,000 deep, `ineg` being one byte) is lifted all the same, because the lifter stores the subtree that would pass N in a temporary (L13, section 6). No method is refused, and none fails, for its depth; there is no reason code for it. The size of a statement's expression is not bounded by N, only its depth. A valid document nests at most 197 levels of JSON (3.5, section 9).

Why 64: Lean elaborates an expression in the emitter's shape up to about 250 levels at its default `maxRecDepth` (248 build, 252 fail), so at 64 a generated body, and a proof or a specification that restates one, has a margin of four and needs no option for an expression; at 256 it would not elaborate at the default. The deepest expression among the IR documents that existed when the limit was chosen is 14, so an ordinary method gets no temporary (`docs/notes/ir-depth-lean.md`).

### 3.5 Nesting, labels and outlines

**Level.** The statements of `body`, and of the `body` of each outline, are at *level* 1. A statement in an array that a statement of level *k* holds (`then`, `else`, the `body` of a `loop` or a `block`, `default`, the `body` of a case) is at level *k* + 1. **At most 32 levels** (V-NEST-1). An `outlined` statement holds no array, so it ends a nest. Lean's `do` elaborator stops at about 65 levels of nested `else` at the default `maxRecDepth` (D2: `docs/notes/partial-fixpoint.md`), and a document is read by a recursive reader; 32 keeps a generated definition at half of what Lean takes, and the JSON text far below the reader's bound (below).

**Labels.** The `id` of a `loop` or a `block` is a JSON integer, 0 to 65535. The ids of a method are 0, 1, 2, … in the order of the text, each used once: first the `loop`s and `block`s of `body` in pre-order (a statement before the statements it holds, arrays in the order they are written), then those of the `body` of each outline in the order of `outlines` (V-LBL-1). The `target` of a `break` is the `id` of a `loop` or `block` that *encloses* it, and the `target` of a `continue` the `id` of a `loop` that encloses it (V-LBL-2). A statement encloses what is in the arrays it holds, and an `outlined` statement encloses the `body` of its outline as if that body stood in its place: the labels in scope at the `outlined` statement are in scope in the body.

**Outlines.** `outlines` is an array of `{"id", "body"}`, ids 0, 1, 2, … in order, each `body` a non-empty array of statements. An outline is a part of the statement tree that was cut out to keep the nesting down: `{"k":"outlined","outline":n}` runs the body of the outline `n`, here, in the same state (the locals are the method's own), exactly as if the statements of that body were written in place of the `outlined` statement. Each outline is the target of exactly one `outlined` statement, which is in `body` or in the body of another outline, and every outline can be reached from `body` that way (V-OUT-1): the outlines are a forest hung from `body`, never a cycle and never shared. `completes`, label scope, the assignments of V-USE-2 and the writes of V-DIV-1 follow an `outlined` statement into its body. The *guards* do not: V-DIV-1, V-NN-1, V-IDX-1 and V-NEW-1 say "an earlier statement of the same array", the body of an outline is another array, and a check before an `outlined` statement does not guard the statements of its body. That is safe because the structurer cuts whole arrays (13.6): a check and what it guards stay in one array. The emitter writes each outline as a function of its own (`docs/naming.md`), so that the nest in the Lean text is cut as the nest in the IR is; the structurer decides where to cut (13.6).

**The JSON nesting of a valid document.** The document is level 1 of JSON, `methods` 2, a method 3, its `body` 4, a statement of level 1 at 5; and an outline's `body` is at 6, two deeper, because of `outlines` and the outline object, so its statements start at 7. Each level of statements adds 2 levels of JSON through an `if`, a `loop`, a `block` or `default`, and 4 through a case (`cases`, the case, its `body`, the statement). A statement of level 32 is therefore at JSON level at most 5 + 4 × 31 = 129 in `body` and 131 in an outline, and the deepest thing in a statement is a call argument of depth 63 (the call itself is the 64th level): the statement's `value`, `args`, the argument and 62 levels more, and the `place` of its `load` (+3, +62, +1: 66 below the statement). **So a valid document nests at most 197 levels of JSON** (131 + 66). `docs/notes/ir-spec-m2.md` builds the two worst cases. The nodes of M3 keep the bound: below its statement, a heap read has its `value` (+1), its `place` (+2) and the root of its `index` (+3) before an expression of depth at most 63, a `multianewarray` its `value` (+1), `lengths` (+2) and the roots of the lengths (+3) before depth at most 63, a `store` its `place` (+1) and the root of the `index` (+2) before depth at most 64: each is 66 below the statement, as a call is (`docs/notes/ir-spec-m3.md`, section 6). The nodes of M4 keep the bound too: below its statement a heap read of a `field` has its `value` (+1), its `place` (+2) and the `base` (+3), a `store` to a field its `place` (+1) and its `base` (+2) before a `value` of depth at most 64, a `new` its `value` (+1) and a `throw` nothing, and a call node of an instance method has its receiver among its `args` as any argument: each is at most 66 below the statement. The reader's bound J = 256 (section 9) stays and refuses no valid document: it is 59 levels above the deepest.

## 4. Meaning

**State.** A run of a method has a state that maps each ordinary parameter and each local to a value of its type, and a *heap*. A value of an array type or of a class type is a *reference*: `null`, or the identity of one object. The heap maps each such identity to an array object: its array type, its length and its elements (section 1); or to an object: its class and the value of each of its instance fields (section 1). At entry the ordinary parameters hold the arguments and the locals hold nothing; the heap holds the objects that the arguments refer to and everything that is reachable from them: the rows of an array, the fields of an object, and the arrays and objects that those hold. An object that a run makes (`newarray`, `multianewarray`, `new`) is a new one, whose identity no reference held before. Any two references that the arguments reach (two parameters, a parameter and a row or a field of another, a row of a row, two rows of one array, two fields of one object, a field and a row) may name one object; a row or a field of a reference type may be `null`. Every argument of type `Z`, `B`, `S` or `C` is a value of its type (assumption A1, section 12). V-USE-2 ensures that no `load` reads a local that holds nothing.

**Statics (M5).** The state also has a slot per field triple in `constants`: a scalar value or an array identity in the same heap. At the field's anchor its values and reachable elements agree with 2.7's record, under `extracted_constants`. The slot and heap are supplied by the corresponding execution; the record does not require the program's objects to have the identities of the lifter's reflected objects, or forbid outside code before entry from arranging equally valued arrays to share. A raw IR `load static` reads the slot, and two loads of it have one array identity. Stores through that reference update the heap in the ordinary IR meaning, and subsequent loads see those updates. The checker prohibits those stores and other uses that could observe static sharing before the emitter uses a frozen constant value (ownership.md 6). No initializer is a body of the IR; `clinit_ok` covers initialization, and L38 establishes the read's link and extraction.

**Unsigned flags and external calls (M6).** An `unsigned` parameter, return or instance field denotes the same 8, 16, 32 or 64 bits as the JVM value of its descriptor `B`, `S`, `I` or `J`. Write `u_w(x)` for the natural number represented by those w bits, and `s_w(x)` for their two's complement signed reading. An unsigned flag changes neither the state nor the instruction that operates on it. For a linked row of 7.2, evaluating the arguments and running the JVM method has the following meaning; every successful scalar result has the bits of the stated number at the result width, and the caller's heap and locals are unchanged. Each row is an existing `call`, so a throw ends the caller at that call and effect order is section 5's. Initialization is `clinit_ok`'s; K's code identity also needs 2.6 and approved v4.

| JVM row | Meaning on the JVM |
|---|---|
| `java/lang/Integer.divideUnsigned(II)I` | Throws `java.lang.ArithmeticException` when `u_32(y) = 0`; otherwise returns `floor(u_32(x) / u_32(y))` at width 32 |
| `java/lang/Integer.remainderUnsigned(II)I` | Throws `java.lang.ArithmeticException` when `u_32(y) = 0`; otherwise returns `u_32(x) mod u_32(y)` at width 32 |
| `java/lang/Integer.compareUnsigned(II)I` | Returns the 32-bit −1, 0 or 1 according as `u_32(x)` is less than, equal to or greater than `u_32(y)` on the pinned JVM |
| `java/lang/Integer.toUnsignedLong(I)J` | Returns `u_32(x)` at width 64: the low 32 bits copied and the high 32 bits zero |
| `java/lang/Long.divideUnsigned(JJ)J` | Throws `java.lang.ArithmeticException` when `u_64(y) = 0`; otherwise returns `floor(u_64(x) / u_64(y))` at width 64 |
| `java/lang/Long.remainderUnsigned(JJ)J` | Throws `java.lang.ArithmeticException` when `u_64(y) = 0`; otherwise returns `u_64(x) mod u_64(y)` at width 64 |
| `java/lang/Long.compareUnsigned(JJ)I` | Returns the 32-bit −1, 0 or 1 according as `u_64(x)` is less than, equal to or greater than `u_64(y)` on the pinned JVM |
| `kotlin/UInt.constructor-impl(I)I` | Returns its argument's 32 bits unchanged; constructs no object |
| `kotlin/ULong.constructor-impl(J)J` | Returns its argument's 64 bits unchanged; constructs no object |
| `kotlin/UByte.constructor-impl(B)B` | Returns its in-range byte argument's 8 bits unchanged; constructs no object |
| `kotlin/UShort.constructor-impl(S)S` | Returns its in-range short argument's 16 bits unchanged; constructs no object |
| `kotlin/jvm/internal/Intrinsics.compare(II)I` | Returns the 32-bit −1, 0 or 1 according as `s_32(x)` is less than, equal to or greater than `s_32(y)`; the operation itself is signed, including for Kotlin's masked narrow operands |
| `kotlin/UnsignedKt.uintCompare(II)I` | Returns the 32-bit −1, 0 or 1 according as `u_32(x)` is less than, equal to or greater than `u_32(y)` |
| `kotlin/UnsignedKt.ulongCompare(JJ)I` | Returns the 32-bit −1, 0 or 1 according as `u_64(x)` is less than, equal to or greater than `u_64(y)` |

The four division/remainder calls do their own zero check. A `check.divisor` need not precede them; V-DIV-1 remains the rule for the partial expression nodes `idiv`, `irem`, `ldiv`, `lrem`. These rows never diverge inside A: the pinned bodies have finite paths with terminating scalar callees. G alone permits loops and proves no such fact for an unlisted method.

**Index stops and the JVM.** A stop writes no document and has no method completion or reason; no execution node represents it. A CP1 stop declines a class path whose versioned class bytes can be selected by the JVM instead of the indexed root bytes. A CP2 stop declines a jar whose JVM search can include elements that the parsed class path does not name. A CP3 stop declines an element whose duplicate entry admits a reader-dependent byte choice. A CP4 stop declines a file whose path and declared class name cannot name one JVM definition; the JVM either never matches that entry or fails that first hit without searching a later element. A P2k stop declines a class path that holds another definition or blocking class file for a package whose code the model trusts. A read, missing-element or link-loop stop declines a run whose permitted index cannot establish the class definitions, even when the JVM can skip the element or search another path. Their scope and deterministic diagnostic order are 2.6's; none substitutes an exception in a modeled method for a tool failure.

`null` is a value, and a local that holds it has been assigned; a local that holds nothing has not (V-USE-2). A reference is copied by `assign`, by the `store` of a row and by the `store` of a reference into a field: after `assign(b, load a)` the locals `a` and `b` hold one object, and a `store` into its elements or its fields through either is seen through the other. The IR has no test of one reference against another (section 7: the lifter refuses `if_acmpeq`, `if_acmpne` and the identity hash with `IDENTITY`), so the identity of an object is observable only through such writes.

**Markers (M6).** A parameter of `kind: "marker"` means that the JVM method's last argument occupies its descriptor's local slot but no instruction can read or write that slot (L40). The IR state has values for the ordinary parameters only. Holding those values and the heap fixed, the JVM method has the same outcome for every value of its marker; changing it changes no step of its execution. A `call` of this method evaluates its ordinary `args` in order and corresponds to invoking the JVM method with those arguments and `null` in the last position. L40 requires a consecutive `aconst_null` on every path into that invocation. This push has no effect and cannot throw, so omitting it omits no observable evaluation. Independence of the callee alone would not justify dropping an arbitrary expression for the marker: that expression could throw or have an effect before the callee runs. This meaning is for a callable callee; the marker method's own manifest entry remains `REJECTED`, since the approved promise has no abstraction of its marker (`docs/ownership.md` 8).

**The companion production (M6).** The five-instruction row of L38.3 allocates one fieldless C, initializes C (which has no initializer or superinterface), runs its two constructors and `Object.<init>()V`, then stores that reference into D's own static final field f. It is part of extraction's JVM execution, never an IR `new`, `call`, `store` or constant of object type. Every extracted scalar or array of D is the value read after D's initializer ran, including this row, as L38.4 and `extracted_constants` already require. D and C are defined from the unit's indexed bytes in one fresh loader; each other name goes to the platform or fails. Thus the execution and its work depend on the bytes of N(D) and the pinned platform alone. A failure to define, link, initialize or read either class gives no extracted value, with L38.4's distinction between a refusal and a tool failure.

**Flags and the JVM (M6).** A `nullable` parameter denotes the same JVM reference argument as its descriptor did: when it is null the model receives `none`, otherwise `some` of its tree; the entry assumption waives only `nonnull(p)`'s first part. A `nullable` return denotes the JVM returned reference, including null, and a caller reads that same result flag. A `nullable` instance field denotes the reference held in the JVM field, including its default null; a read observes it and a store replaces it with null or a reference. The flag on a containing array never makes its rows nullable. A flag that is false proves no non-nullness in this IR meaning.

An `unsigned` flag on `B`, `S`, `I` or `J` denotes the same 8, 16, 32 or 64 bits the JVM carries for UByte, UShort, UInt or ULong; it changes the reading and printing of the same bits, and the input builder's edge values only. Arithmetic, narrowing, branches and calls retain their bytecode meanings. It is not an unsigned operation node. Metadata list entries, extension receivers and context parameters name the corresponding JVM arguments in section 6a's order; no new parameter kind is introduced. The additional L29 row `checkNotNull(Object,String)V` tests its first reference and throws `java.lang.NullPointerException` exactly when it is null, with no observable non-null effect; its String message is outside the outcome comparison. The ownership binding `M(p)` and copy groups are analysis facts about this heap, not IR nodes (`docs/ownership.md` 4).

**Completions.** A run of a statement, or of an array of statements, in a state ends with a *completion*, or does not end. The completions are: *normal*; `break t` and `continue t` for a label `t`; `return v`; and *throws C*, with `C` the binary class name of an exception.

- An array runs its statements in order and stops at the first that does not complete normally: its completion is that statement's. An empty array completes normally.
- `assign`, `store`, `check.divisor`, `check.nonnull`, `check.index`, `check.newsize` and `call` complete normally, or throw (below), or do not end. `return v` and `return` complete with `return v` and with `return`. `throw` with the class `C` completes with *throws C*. `break t` and `continue t` complete with themselves.
- `if` and `switch` complete as the array they run does.
- `loop` with id `t` runs its `body`; when that completes normally or with `continue t`, it runs it again; with `break t`, the loop completes normally; with any other completion, the loop completes with it (a `break` or `continue` of another label, a `return`, a throw). A loop with no `break t` completes only with something else, or does not end.
- `block` with id `t` runs its `body`; `break t` makes it complete normally and any other completion is its own.
- `outlined` runs the body of its outline and completes as that body does.

**Execution.** The run of a method runs `body`. Its completion is `return v` (the result is *returns v*), `return` (*returns*, for a method of type `V`) or *throws C*; no other completion can be (V-LBL-2, V-BODY-1). The run may also not end: that is *diverges*.

**Outcome.** A run's outcome is one of *returns v*, *returns*, *throws C* or *diverges*, with `C` the binary class name of an exception: `java.lang.ArithmeticException`, `java.lang.NullPointerException`, `java.lang.ArrayIndexOutOfBoundsException`, `java.lang.NegativeArraySizeException`, the class of a `throw` statement, and what a callee throws (nothing else). When a run returns, what is observable besides the value is the heap at the end of the run, up to the renaming of identities: the array objects and the objects that are reachable from the references that the arguments held at entry, and from the returned reference, with the elements of each array and the fields of each object one by one (rows and nested objects included) and with which of them are one object. A returned reference is observed as that graph, and not as an identity. For a constructor the object that is being built is an argument, so it is observed so. (A caller can tell two rows of one object from two rows of equal content by writing through one; the rule of the promise package that compares the contents of the updated arrays is weaker, `docs/promise/same-behavior.md`.) Locals and temporaries are not observable, and after a throw the state, the heap included, is unspecified (D2). A run diverges when a loop or a chain of calls does not end. (A JVM that runs out of stack in a deep recursion throws `StackOverflowError`, and one that cannot allocate throws `OutOfMemoryError`; the model does neither: assumptions A8 and A9.)

**Expressions.** `⟦e⟧` is the value of `e` in the state at the moment its statement runs. `const` is its value (`null` for an array type). `load` of a `local` is the current value of the local. The operations are those of 3.2.1. A condition `cmp` or `nullcmp` holds or does not (3.2.2). An expression cannot throw and has no effect. `alen` is the length of the object that its local holds. The only partial nodes are `idiv irem ldiv lrem` (defined when the divisor is not 0), `alen` and the heap read of an `elem` (defined when the array is not `null`, and for the read when the index is also in range), the heap read of a `field` (defined when the object is not `null`), `newarray` and `multianewarray` (defined when no length is negative). V-DIV-1, V-NN-1, V-IDX-1 and V-NEW-1 make them total in the same way: each requires an earlier check in the same array (`check.divisor`, `check.nonnull`, `check.index`, `check.newsize`) with the same operand trees, and no assignment, in between, to a local that those trees read. Then the operand evaluates to the value that the check tested, which passed, or the method has already thrown. The statements `store` and `check.index` and the call of an instance method are defined under the same conditions (3.3; a constructor's call needs none); no valid document meets an undefined case (V-NN-1, V-IDX-1), and this section gives none a meaning. A `store` or a call between a check and its use changes no local and no length, so it does not make the check stale: the nullness of a local, the length of an object and the sign of a count do not depend on the heap (a field that is read into a local is a new value of that local, and V-NN-1 asks for a check of the local).

**The heap read, the store and the allocations.** `assign(x, load elem(a, i))` sets `x` to the element `i` of the object that `a` holds, read as section 1 says (sign- or zero-extended, 0 or 1 for `[Z`); for an array of arrays the element is a reference, which can be `null`. `store elem(a, i) := e` writes `⟦e⟧` to that element, narrowed as section 1 says. `assign(x, load field(b, C, f))` sets `x` to the field `f` of the object that `b` holds, read as section 1 says (the same table); `store field(b, C, f) := e` writes `⟦e⟧` to it, narrowed so. `newarray`, `multianewarray` and `new` make the objects that 3.2 describes: `new` an object with every field zero. All of these are statements, so they happen in the order of the statements, between the checks that guard them and the checks that follow them (section 5), and a pending expression (L2) never reads an element whose value a later `store` could change.

**Calls.** A `call` evaluates its `args` in the caller's state, in order, and runs the method `target` in a state of its own whose ordinary parameters hold those values. For a marker method, the omitted last JVM argument is `null`, as the marker meaning above says. If the callee *returns v*, the call has the value `v` (in range of its type for a `Z`, `B`, `S` or `C` return, 3.2.3) and the caller goes on; if it *throws C*, the caller's run ends with *throws C* at that point; if it *diverges*, so does the caller. The caller's locals are the same after the call. The callee runs on the caller's heap, so a call can write it: what the callee writes to the arrays and objects that its arguments reach, to the objects that it makes, and to what those reach, is there when the call ends, and a later statement of the caller reads it, as it reads what a `store` of the caller wrote. Nothing else is shared: a callee has no static to write (section 8), and its locals are its own. In M2 and M3 a callee had no effect that a caller could see, because its parameters were `int` and `long` values; from M4 `static void fill(int[] a, int v)` is a callee, and so is a constructor, which writes the fields of its receiver: the `new` and the `call` of the constructor make an object together (L31, L33). The meaning of an instance call is that of `target` on the arguments, `dispatch` or not (3.3); `dispatch` says how sure the lifter is that no other method could run, not what the call means.

**Which nodes throw.** `check.divisor`, with `java.lang.ArithmeticException`; `check.nonnull`, with `java.lang.NullPointerException`; `check.index`, with `java.lang.ArrayIndexOutOfBoundsException`; `check.newsize`, with `java.lang.NegativeArraySizeException`; a `call`, with what its callee throws; and `throw`, with its `class`. `assign` (a heap read and an allocation too), `store`, `return`, the control statements and all expressions never throw.

**Assigned.** A local that is not a parameter *holds nothing* until an `assign` sets it. A `load` must read a local that is *assigned on every path* that reaches it: the set of such locals at each point is computed like this (V-USE-2 states the rule). Let `A` be the set on entry to a statement; a parameter is always in `A`. The set after the statement is:

- `assign x e`: the `load`s of `e` (and the locals that its places and `alen`s name) read locals of `A`; the set after is `A` plus `x`. (The assignment does not count for its own value: the value is read first.)
- `check.divisor`, `check.nonnull`, `check.index`, `check.newsize`, `store`, `call`: their `load`s (and the locals that their places and `alen`s name) read locals of `A`; the set after is `A`.
- `return v`, `return`, `throw`: the `load`s (of the value of a `return`) read locals of `A`; no path goes on, and the set after is *all locals* (`⊤`).
- `if c T E`: the `load`s of `c` read locals of `A`; the arrays `T` and `E` start with `A`; the set after is the intersection of the sets after `T` and after `E`.
- `switch s K D`: the same, with the intersection over every `body` of `K` and `D`.
- `block t B`: `B` starts with `A`; the set after is the intersection of the set after `B` and the sets at every `break t` inside it.
- `loop t B`: `B` starts with `A`; the set after is the intersection of the sets at every `break t` inside it, and `⊤` when there is none. (An iteration starts with at least `A`, because assignments only add; so the set at the top of `B` is `A`.)
- `break t`, `continue t`: no path goes on: `⊤` after. A `break t` hands the set before it to the `block` or `loop t`.
- `outlined n`: the body of the outline `n` is run as an array, from `A`.
- An array runs its statements in order, each starting with the set the one before it left.

`⊤` meets everything: the intersection of `⊤` and a set is that set.

**Faithful.** A lifted method *represents* a bytecode method if for every tuple of arguments that fits the descriptor (each `boolean`, `byte`, `short` and `char` a value of its type; each array parameter `null` or any array object of its type, each class parameter `null` or any object of its class or a subclass, two parameters possibly one object, and an object possibly a part of another), and for every heap that holds them, the outcome of the IR method is the outcome of the bytecode method under the JVMS: the same returned value (an array as its content), or the same exception class, or both diverge; and, when the run returns, the same reachable heap (the elements of every array object and the fields of every object that is reachable from the arguments or from the result, and which of them are one object). For a method that returns `boolean`, `byte`, `short` or `char` the returned value of the bytecode is the narrowed one (JVMS §6.5 `ireturn`: `value & 1`, the low 8 bits sign-extended, the low 16 bits sign-extended, the low 16 bits zero-extended). **A call with `dispatch` `cha` is right on the executions that satisfy `closed_world`:** the lifter chose `target` among the analysed classes, and no class outside them overrides or implements the method that the call names (`docs/promise/assumptions.md`). On any other execution the JVM may run another method, and the IR does not describe it; this is one place where a lifted method represents its bytecode only under an assumption of the manifest, and the checker lists `closed_world` for it. Every other call, with `dispatch` `exact` or static, runs `target` on every execution. From M5 a static read uses the corresponding field-slot state under `extracted_constants`, with `clinit_ok` for initialization; the checker lists the existing words as ownership.md 8 says. A class whose class initializer runs, or fails, at a `new` or a call is outside the model (A7, A11). Section 6 gives rules that make a lifter's output represent its input, and section 13 rules that make a structurer's output represent its input.

**What this meaning is not.** It is the JVM's own, with aliasing: any two array or class parameters may be one object, a field may hold a part of another object, and a store through one reference is seen through the other. The Lean model that the emitter writes has no heap. It passes each array and each object that a method writes back as a value (PLAN §6.3) and makes an object as a structure value, which is the same function only when no two references that the run can reach name one object that it writes (the heap is a forest, PLAN §7). The checker accepts a method only when that holds under the assumptions in its manifest (`docs/ownership.md`). The IR makes no such claim: a lifter is right by this section, aliasing included, and the claim of the model is the checker's and the emitter's, or, for a method whose theorem `<fn>.tv` is validated, that theorem's (`docs/promise/soundness.md` section 6).

### 4.1 Meaning of the closed-tree extension (M6)

The state and heap of section 4 are unchanged. A node-typed local denotes null or the same JVM object as its current variant; it denotes no new object or parent object. The `sealed` mark and `permitted` list mean the class-file facts of 2.6.1; their document rule is only that section's table. A `test` evaluates its operand and returns the JVM's int 0 or 1 according to 3.2.4, without reading or writing the object's fields. A `narrow: true` assignment denotes the same object through a more precise type, at a successful JVM `checkcast`; it preserves the heap and reference identity. An ordinary injection into a node-typed place likewise preserves that object's class, fields and footprint. These are changes of representation in Lean, not JVM allocation or mutation.

Each new row has the same meaning on the JVM: rule 5's additional class records describe the classes the JVM permits below a node; L30's nearest common node denotes both possible reference classes at a join; L33's omitted linked delegation finishes normally, initializes `this` and changes no modeled field; L34's selection runs the one selected method on the receiver's actual variant; L35's library throw ends with that exception class and no modeled message; L36's test and proved narrowing are exactly 3.2.4 and 3.3. Sections 6.1 and 7.3 give the respective preconditions and refusals. A refusal emits no partial model. A tool stop emits no document and claims no JVM outcome. Neither is a `throw` node.

The five library exceptions of 2.6.1 are represented by `JExn`'s exact binary class name and chain (PLAN §4's decision D11), so different exception classes remain different outcomes. Keeping an exhaustive chain's default `throw` preserves its meaning, including a null subject where the chain reaches that arm. Test/narrowing activations list the existing `closed_world` word in its existing manifest position (ownership section 8); no word, equality row or same-behavior rule changes here. Nodes at a parameter, result or field wait for promise v4 and its boundary task. `nullable` and `unsigned` retain the rules of their own texts.

The rendering is the existing `if` chain, with its tests emitted as matches in their expression (naming, “Closed class trees”). No new structured statement is added. A future whole-chain `match` must retain the chain's order, states and default arm and is not required by this text.

## 5. Order of effects

The order of the statements is the order in which the JVM executes the instructions that have effects or can throw. An expression has no effect. Its value is that of the moment its statement runs, and section 6 (L2, L3) says why that equals the value the JVM computed earlier.

1. **Throwing statements keep the bytecode order.** If instruction `x` throws or can throw, and instruction `y` does after it, the statement for `x` comes before the statement for `y`. In `a / b + c / d` the check of `b` comes before the check of `d`, whatever the operands. In M1 and M2 all throws of a lifted method had one class (a call's callee threw nothing else), so a swap would not show in an outcome. From M3 on there are four classes, and from M4 a `throw` statement adds the class that it names and a field access or an instance call adds `NullPointerException` at its receiver; the order shows: `a[i]` with a `null` `a` and a bad `i` throws `NullPointerException`, not `ArrayIndexOutOfBoundsException`; `new int[n][m]` with a negative `m` throws `NegativeArraySizeException` whether or not `n` is 0 (L26); `a[i / j]` with `j = 0` and a `null` `a` throws `ArithmeticException`, because the division comes first; `o.f = 1 / j` with `j = 0` and a `null` `o` throws `ArithmeticException` for the same reason, and `o.m(g())` with a `null` `o` runs `g` first and then throws `NullPointerException`, because the receiver is tested by the call, after its arguments (checked on the pinned JVM, `docs/notes/ir-spec-m4.md` section 2). The order is the one of rules 8 and 9.
2. **No throw moves across an effect, and no effect across a throw.** The effects are the assignments of locals, the `store` (to an element or to a field), the allocations (`new` included) and the calls. After a throw no local, no element and no field is observable (D2), so no outcome shows the order of a store and a later throw; the rule is kept so that no later component relies on it being free (a handler would make the order observable, and the IR has none), and because a store that moved before the checks that guard it would be a store that is not defined (V-IDX-1 forbids that in the text).
3. **A throwing statement is never removed, merged or moved by any component** (lifter, structurer, checker, emitter): not when its operand is a nonzero constant, not when the value of the division is dropped or never read, not when the same divisor was checked before; not a `check.nonnull` of a local that holds an array or an object just allocated, nor one of `this`, not a `check.index` whose index is a constant below the length that the code just gave, not a second check of the same array and index. The lifter emits exactly one `check.divisor` per executed division instruction (L9), and exactly the checks of rule 8 per executed array instruction.
4. **The emitter emits the statements in array order.** It may not reorder, hoist or share them. It writes a compound statement as the semantics of 4 says: the arrays in the order they run, and a `break`, `continue` or `return` that leaves a construct as the jump it is.
5. **A call is an effect that can throw and can fail to end.** It is ordered like a `check.divisor` (rules 1 to 3): a throw of the bytecode before it comes before it in the array, one after it comes after, and no component removes, merges, moves or duplicates it, also when its result is unused (the statement form) or its callee cannot throw. From M4 a call can also write the heap (section 4), so a heap read, a `store` and an allocation keep their order relative to a call, as they do relative to each other (rule 8). Its arguments are evaluated when the statement runs, left to right, and are pure: an argument that reads a local assigned between the instruction that pushed it and the call is stored to a temporary first (L3). So in `f(g(a), h(b))` the call of `g` is a statement that comes before the call of `h`, each with a temporary for its result, and the call of `f` follows with `load`s of both.
6. **A condition, a selector or an argument that holds a division** is evaluated by its statement, and the `check.divisor` that guards the division is an earlier statement *of the same array* (V-DIV-1). For `if (a / b > 0)` the array holds `check.divisor(b)` and then the `if`; for `b != 0 && a / b > 1` the check is the first statement of the array that the first operand's branch selects (the `m2-values` example, `safe`).
7. **The structurer moves no statement.** It places the statements of each block, in order, in one array, and no statement leaves its block, enters another, is duplicated or is dropped (13.8); it adds only `if`, `switch`, `loop`, `block`, `break`, `continue` and `outlined`, which have no effect of their own.
8. **Array instructions: the checks, then the effect, in the order of the JVM.** JVMS §6.5 says, for every one of these instructions, which exception comes first. An instruction becomes these statements, in this order, and no others (L23 to L26):

   | Instruction | Statements |
   |---|---|
   | `iaload`, `laload`, `baload`, `caload`, `saload`, `aaload` | `check.nonnull(a)`, `check.index(a, i)`, `assign(t, load elem(a, i))` |
   | `iastore`, `lastore`, `bastore`, `castore`, `sastore`, `aastore` | `check.nonnull(a)`, `check.index(a, i)`, `store elem(a, i) := v` |
   | `arraylength` | `check.nonnull(a)`; the pending expression `alen(a)` |
   | `newarray` | `check.newsize(n)`, `assign(t, newarray(T, n))` |
   | `multianewarray` | `check.newsize(n₁)`, …, `check.newsize(n_k)` in the order of the counts, then `assign(t, multianewarray(T, [n₁, …, n_k]))` |

   The index and the value of a store, and the counts, are pending expressions that were pushed by earlier instructions: their divisions were checked there (rule 6), which is before the checks of this instruction, as in the JVM. A `store` and an allocation are effects that are kept (rule 2): none is removed, duplicated, merged or moved by any component, also when it is overwritten later or its result is never read. A heap read is ordered as an effect, because a store between two reads may change what the second sees; this is why it is a statement and never a part of an expression (3.2, V-HEAP-1).

9. **Object instructions: the checks, then the effect, in the order of the JVM.** JVMS §6.5 says, for each of these instructions, what is evaluated before it and which exception comes first. An instruction becomes these statements, in this order, and no others (L30 to L37):

   | Instruction | Statements |
   |---|---|
   | `new` | `assign(t, new C)` |
   | `getfield` | `check.nonnull(a)`, `assign(t, load field(a, C, f))` |
   | `putfield` | `check.nonnull(a)`, `store field(a, C, f) := v` |
   | `invokevirtual`, `invokeinterface`, `invokespecial` (not `<init>`) | `check.nonnull(r)`, then the call (`call`, or `assign(t, call)`) |
   | `invokespecial` of an `<init>` | the call, with no check: its receiver is a local that a `new` assigned, or `this` |
   | `athrow` | `throw` |

   The value of a `putfield`, the arguments of a call and the operands of the other instructions are pending expressions that earlier instructions pushed: their divisions were checked there (rule 6), before the checks of this instruction, as in the JVM. The receiver of a call is tested after the arguments have been evaluated, and the receiver of a `getfield` or a `putfield` is tested by the instruction itself, after the value has been evaluated (section 4; the pinned JVM). A `new` comes first in the bytecode of `new C; dup; <arguments>; invokespecial C.<init>`, so its `assign` is written at the `new`, before the statements that the arguments need, and the constructor's `call` at the `invokespecial`, after them: that is the JVM's order, and the allocation can be kept where it is because the new object is reachable from nothing yet (L31). A `new` and a `store` are effects that are kept (rule 2): none is removed, duplicated, merged or moved by any component, also when its result is never read.

Example (`two`, section 11): the bytecode is `iload a, iload b, idiv, iload c, iload d, idiv, iadd, ireturn`. The IR is `check.divisor(b)`, `check.divisor(d)`, `return (a / b) + (c / d)`. The two divisions stay inside the expression, guarded by the checks that come first.

## 6. Correspondence with bytecode: what a lifter must guarantee

These rules are sufficient for the lifter's output to represent its input (section 4). They are the questions to put to the lifter and the reviewer. The instruction names are ASM's (`Opcodes.ILOAD` covers `iload_0`…`iload_3` and `wide iload`, and so on); JVMS §6.5 is the meaning of each. The lifter's result for a method that is not refused is the *block form* (13.1: blocks of statements with a terminator each), and the structurer (section 13) turns it into the body of section 3; L1 to L13 are about the statements of one block, L14 to L20 about how blocks are cut and joined, L21 about the one instruction that has no statement of its own, L22 to L29 (M3) about references, arrays, the narrow types and the Kotlin calls that test for `null`, and L30 to L39 (M4) about class types, objects, fields, constructors, instance calls, exceptions, casts, identity, statics and records. M4 also amends L1, L2, L12, L13, L15, L19, L22 and L29, each in the rule itself or in a paragraph that follows it.

| Bytecode | IR |
|---|---|
| `iconst_m1` … `iconst_5`, `bipush`, `sipush`, `ldc` of an `int` constant (`CONSTANT_Integer`) | pushes `const` of type `I` |
| `lconst_0`, `lconst_1`, `ldc` (`ldc2_w`) of a `long` constant (`CONSTANT_Long`) | pushes `const` of type `J` |
| `aconst_null` | pushes a null entry (L22) |
| `iload`, `lload` | pushes a `load` of the IR local for the slot (L1) |
| `aload` | pushes a `load` of the IR local for the slot (L1, L22), or a null entry when the slot holds `null` by its type (L22) |
| `istore`, `lstore` | `assign` (L3) |
| `astore` | `assign` of the array or class local (L3, L22, L30), or no statement for a null that nothing reads (L22) |
| `iinc` | `assign` of `iadd(load, const)` (L6) |
| `iadd` … `lxor`, `ineg`, `lneg`, `i2l`, `l2i` | pops the operands, pushes the node, after storing an operand of depth 64 (L13); `idiv irem ldiv lrem` also emit `check.divisor` (L4) |
| `i2b`, `i2s`, `i2c` | pops the operand, pushes the `conv` node, after storing an operand of depth 64 (L28, L13) |
| `iaload`, `laload`, `baload`, `caload`, `saload`, `aaload` | `check.nonnull`, `check.index`, then `assign` of a heap read to a temporary, which is pushed (L23) |
| `iastore`, `lastore`, `bastore`, `castore`, `sastore`, `aastore` | `check.nonnull`, `check.index`, then `store` (L24) |
| `arraylength` | `check.nonnull`, then the pending expression `alen` (L25) |
| `newarray`, `multianewarray` | `check.newsize` for each count, then `assign` of the allocation to a temporary, which is pushed (L26) |
| `pop`, `pop2`, `dup`, `dup_x1`, `dup_x2`, `dup2`, `dup2_x1`, `dup2_x2`, `swap` | no node: they drop, copy and permute entries of the abstract stack (L2) |
| `nop` | no node: it does nothing (JVMS §6.5), so it pops, pushes and emits nothing (L21) |
| `ifeq` `ifne` `iflt` `ifge` `ifgt` `ifle`, `if_icmpeq` `if_icmpne` `if_icmplt` `if_icmpge` `if_icmpgt` `if_icmple` | ends the block with a conditional branch on a `cmp` (L16) |
| `ifnull`, `ifnonnull` | ends the block with a conditional branch on a `nullcmp` (L27) |
| `lcmp` | pops two `J` entries and pushes `binop lcmp`, after storing an operand of depth 64 (L13) |
| `goto`, `goto_w` | ends the block with a jump (L17) |
| `tableswitch`, `lookupswitch` | ends the block with a multiway branch (L18) |
| `invokestatic` | `assign` of a `call` to a temporary, or a `call` statement (L19); a call of one of L29's four exact Kotlin signatures that test for `null`, with the `ldc` of its message: a `check.nonnull` (L29); `System.identityHashCode`: refused with `IDENTITY` (L37) |
| `new` | `assign` of a `new` to a temporary, which is pushed (L31); of a modeled exception class, an exception entry and no statement (L35) |
| `getfield` | `check.nonnull`, then `assign` of a heap read to a temporary, which is pushed (L32) |
| `putfield` | `check.nonnull`, then `store` (L32) |
| `invokespecial` of `<init>` | no step, a `call` of the constructor, or the initialization of an exception entry (L33, L35) |
| `invokevirtual`, `invokeinterface`, `invokespecial` (not `<init>`) | `check.nonnull` of the receiver, then a `call` with its `dispatch` (L34); a call that the platform, identity or a record decides: L37, L39 |
| `athrow` | `throw` of an exception entry (L35) |
| `checkcast` | no step when the cast cannot throw (L36) |
| `if_acmpeq`, `if_acmpne` | ends the block with a conditional branch on a `nullcmp` when an operand is `null`; otherwise refused with `IDENTITY` (L37) |
| `ireturn`, `lreturn`, `areturn`, `return` | `return` (L8, L20) |
| `getstatic` | `assign` of `load static` to a temporary, which is pushed, when L38 holds; otherwise refused there |
| `putstatic` | read by L38.3 when extracting an initializer; ordinary method translation refuses it (L38) |
| `monitorenter`, `monitorexit`, `instanceof`, `invokedynamic`, `jsr`, `ret` and the rest | the method is refused (section 7, L38, L39) |
| everything else | the method is refused (section 7) |

**L1. Slots.** Slots do not appear in the IR. The IR has one local for each pair *(slot, type)* that the method uses, and the parameter slots start with the arguments. The type of a slot at an instruction is the verifier's (ASM's `Analyzer`, checked against the StackMapTable where there is a frame; a disagreement is a failure, L12), never a guess from the opcode: `int` (also for a `boolean`, `byte`, `short` or `char` variable), `long`, `null`, an array type, a class type (L30), or another reference (L22, L12). A slot used at two types is two locals (`LocalsSlotReuse`), and two array types, or two class types, are two types: a slot that holds a `[I` and, later, a `[J` is the locals `(slot, [I)` and `(slot, [J)`. A parameter of an array or class type is the local of its slot and its type, and so is the receiver, in slot 0 of an instance method (L30). A `long` in slots *k* and *k+1* is one local, and a store into either slot ends it. Two variables of the source that share a slot and a type are one IR local.

**L2. Pending expressions.** The lifter keeps the operand stack as a stack of *pending* expressions. `dup` and the other stack instructions copy, move and drop entries (by their category, from the analysis). Copying an entry copies a pure tree. Dropping an entry drops its value and never a check (L4, L9). An entry is a pure expression (3.2: it never reads the heap), or a *null entry* (L22), or a *text entry* (L29, L35), or an *exception entry* (L35). A `long` is one entry of two words and every other entry, a reference too, is one entry of one word, so `dup2` on an array and an index copies both entries. The nine instructions act on words, as JVMS §6.5 says: `dup2` copies the top two words, and `dup_x1`, `dup_x2`, `dup2_x1`, `dup2_x2` put a copy of the top one, one, two, two words under the next one, two, one, two words, in the forms that the JVMS lists (the verifier makes the words fall on entries: no `long` is split). They are lifted, with arrays as with `int` and `long` entries: `a[i] += x` is `dup2` on the entries of `a` and `i`; `r = (a[i] = v)` is `dup_x2` on `int` entries (a copy of `v` goes under `a` and `i`) and `dup2_x2` on a `long` `v` (checked by the examples `m3-…` and the random programs of `docs/notes/ir-spec-check-m3.md`).

**L3. Freshness.** An entry stands for the value the JVM pushed, at the moment the statement that uses it runs. That is the same value only if no local it reads was assigned in between. So, immediately before it emits `assign(x, e)` (for `istore`, `lstore`, `iinc`), the lifter takes every entry of the abstract stack that reads `x` (an entry *reads* the local `x` when a `load` of the local `x`, or an `alen` whose `array` is the local `x`, occurs in it; a null entry reads nothing; the value being stored has been popped; a copy of the same tree that `dup` left on the stack is an entry like any other), and emits `assign(t, entry)` for a fresh temporary `t`, from the bottom of the stack to the top, and puts `load t` in its place. Two consequences:
- `x++ + x` (`iload x, iinc x 1, iload x, iadd`) gives `t1 := x; x := x + 1; return t1 + x`. Without L3 it would return `(x + 1) + (x + 1)`.
- `a / b + (b = 0)` gives `check.divisor(b); t1 := a / b; b := 0; return t1 + 0`. The division was computed with the old `b`, and its guard V-DIV-1 sees no assignment to `b` in between.

A lifter may materialize an entry earlier, or more often: that is always sound, because expressions are pure and the divisions inside a pending entry (and the `alen`s: L25) were guarded when their instruction was lifted. L3 is about locals only: no entry reads the heap (3.2), so a `store` or an allocation never disturbs an entry and needs no store of entries before it. It may not do it later. Since the goldens are what a lifter writes, the policy of the M1 lifter is fixed here: it stores for four reasons and no other: L3's own stores above, the one earlier store of this paragraph, the stores of L13 (below) and the flush of L15. Before `dup`, `dup_x1`, `dup_x2`, `dup2`, `dup2_x1` or `dup2_x2` copies an entry of more than 256 nodes (a `const`, a `load` and an `alen` count 1, every other node 1 plus its operands), the lifter stores the entry (when two entries are copied and both are over the bound, the one nearer the bottom first) to a temporary first (`assign(t, entry)`, numbered like the others) and copies the `load t`, so that a chain of `dup` and arithmetic cannot double the size of a tree at each step.

**L4. Checks.** At each `idiv`, `irem`, `ldiv`, `lrem` the lifter pops the two operands, emits `check.divisor(d)` with the popped divisor entry as `d`, and pushes the `binop` node with the same entries. The check comes at the position of the instruction, so in bytecode order (section 5, 1). `d` is the entry as it stands, and it is not narrowed: the divisor of `ldiv` is a `long`, and the check tests all of its 64 bits. (A check of `l2i(d)` would pass a divisor of 2³² and then divide by it.)

**L5. Constants.** The value of the `const` is the decimal spelling of the constant that the instruction pushes (sign-extended for `bipush` and `sipush`). Constants are not folded with anything.

**L6. `iinc`.** `iinc x c` (also `wide iinc`) is `assign(x, iadd(load x, const I c))`, with `c` the decimal spelling of the sign-extended signed immediate (`iinc_w 0 200` gives `200`), after L3 for `x`.

**L7. The boundary of a narrow type (D10).**
- *Copy.* For each parameter of type `Z`, `B`, `S` or `C`, in order, the body starts with a statement `assign(t, conv <of> (load <param>))`, where `<of>` is `ofBool`, `ofByte`, `ofShort` or `ofChar` (3.2.1) and `t` is a new local of type `I`. It stands for the slot of that parameter, so the later `iload` of that slot is a `load t` (L1). Such a parameter is read nowhere else, and it is copied even when the method never uses it (V-BOOL-1). These statements have no `line`.
- *Return.* `ireturn` in a method whose return type is `Z`, `B`, `S` or `C` gives `return(conv <to> (value))`, with `<to>` `toBool`, `toByte`, `toShort` or `toChar`: the JVMS narrows the value as it leaves the method, `& 1` for a `boolean`, the low 8 bits for a `byte`, the low 16 bits for a `short` or a `char` (JVMS §6.5 `ireturn`; the pinned JVM does so in the interpreter, in C1 and in C2, `docs/notes/ir-spec-m3.md`, section 2). A cast that the source wrote (`i2b`) before the `ireturn` stays (L9): the value is `toByte(i2b(x))`.
- *Nowhere else.* `Z`, `B`, `S` and `C` never appear in a local, in an operation or in a comparison. A `boolean` that is computed inside the method is an `int` 0 or 1 (`p & q` is `iand`, `p ^ true` is `ixor` with the constant 1); a `byte`, a `short` and a `char` that are computed are an `int` that a source cast narrowed with `i2b`, `i2s` or `i2c` (L28), or that no cast narrowed.
- An `istore` into the slot of such a parameter assigns the copy (the pair `(slot, I)`, L1): the parameter itself is never assigned.
- The JVMS does not narrow *arguments*. `ofBool`, `ofByte`, `ofShort` and `ofChar` at entry are right for the arguments of the type's own values only (the values 0 and 1 for a `boolean`): assumption A1.

**L8. Return.** `ireturn`, `lreturn` and `areturn` give a `return` statement that ends its block: value is the popped entry (in the conversion of L7 for the types that L7 names; an array entry as it is, or a null entry typed as the return, L22); `return` gives a `return` statement with no `value`. A method may have several (L20). A method with an instruction that no path from the first instruction reaches is refused (section 7).

**L9. No optimization.** The lifter does not fold, simplify, reassociate, reorder or delete anything: not a constant expression, not a store to a local that is never read, not a division whose result is dropped. Exactly one `check.divisor` is emitted for each division instruction, including one whose divisor is a nonzero constant. (This is what makes section 5, 3 checkable, and what makes the golden IR readable against `javap`.) No branch is folded, no call is removed or inlined, and no jump is shortened by the lifter. The structurer's one cut that looks like an optimization, jump threading (13.1), works on the graph of blocks and drops no statement.

**L10. Lines.** A statement's `line` is the line of the instruction being lifted when the statement is created: the last `LineNumberNode` before that instruction in ASM's instruction list (which is the LineNumberTable entry with the greatest `start_pc` not above the instruction's offset, and for two entries at one offset the later one). Statements created by L7's copy rule have none. A statement created by L3 has the line of the store that forced it. There is no `line` at all when the class has no LineNumberTable. A LineNumberTable entry with line number 0 (legal in a class file, never written by `javac`) gives no `line` either: the instruction is treated as having no entry.

**L11. The `locals` array.** The lifter emits one `locals` entry for each local that some `assign` targets and that is not a parameter, in order of first assignment (the `Z` copies of L7 first, since they are assigned at entry), with the type of the slot (L1) or, for a temporary, of the entry it holds.

**L12. Refusal.** Anything that this table does not translate is refused, per section 7. Nothing is lifted partly.

**The verifier comes first.** Before translating a method that no row refuses, L12 requires Link(C), for its class C, to be linked. A class whose link would verify a class of major version 50 is instead refused by step 1's class row, with `VERIFIER_CHOICE` and no `at`, beside its other reasons. It is outside S0, so 7.1 refuses its callers. A class the JVM rejects or cannot link is a failure of the tool for every method of it that would otherwise be lifted (A6). A refused method remains refused whether its class verifies or not. A name the pinned image has cannot stand for C's class-path bytes: L12 is then a failure of the tool.

**Link(T), shared with L31 and L32 (G0 to G7 of M5-T1-f1).** The outcome is a function of T's name, the bytes the reader already holds (2.6, World's Known) and the pinned JDK. It has four outcomes: the JVM's choice, linked, not linked, and the tool's. The JVM's choice is decided first, before reading the JVM measurement, defining anything, applying the work bound or asking the JVM. V(T) contains T and its transitive superclasses and superinterfaces that the loader would define from the class path: the image lacks their names and they are outside `java/`. An explicit work list with a seen set computes V(T), even on a cycle. Any major version 50, at every minor, makes the outcome the JVM's choice (`VERIFIER_CHOICE`). A class the verifier only loads for assignability is outside V(T); loading does not verify it (JVMS 5.4.1). A missing class and a class of the image are outside it too.

Every other link reads one measurement made before first use: linking rejects a generated invalid class with the form's VerifyError, runs no initializer, the JVM refuses to define a generated class that declares a method named `achates;link` (ClassFormatError), and the actual JVM input arguments all fit L38.4's closed list. D4 reads this same measurement. A failed measurement makes these links the tool's. Expanded options files, agents, boot-class-path additions and module options are outside the list; no verdict depends on them. The same measurement reads the launch's state: every package of every boot-layer module is exported and opened to the lifter's unnamed module exactly as its descriptor declares, and the process maps no `libinstrument.so`; a JVM that fails one reading makes these links the tool's. L38.4 also defines how a trusted change may add a form, the channels a harness uses for its own setting, and the rule that those channels reach no read by the lifter, its runtime libraries or the pinned image.

Each link runs in a fresh platform-parent loader at the base of a fresh 8 MiB thread, with no inherited thread locals and no clock limit. Interrupted waiting is the tool's. The loader answers an image name from the platform loader; otherwise a class-path name outside `java/` from World's bytes; otherwise not found. It never delegates a non-image name, nor rereads the class path. It defines supertypes first by iterative postorder; a supertype cycle fails with ClassCircularityError before defining the cycle. Its Java stack never grows with the hierarchy. Field resolution is likewise an explicit work-list search, in JVMS 5.4.3.2's order: own fields, each direct superinterface's full search in order, then the superclass.

The loader's work W is the sum of P(X) over its definitions, and must not exceed 65,536. P(X) = 1 + the sum of P over its class-file superclass and interfaces, including an interface's Object edge and image supertypes. Object and missing names have P = 1; a cycle has no P. A loop computes and memoizes P, saturating above the bound. Before each definition, a sum beyond the bound fails as a load failure, never a timeout. This bounds every unfolded supertype walk by W, the number of definitions by W/2, and native link recursion by 360 class-path classes. Work per visited class remains a polynomial in its bytes (including its method signatures); memory is polynomial in W and those bytes. A host unable to finish stops the run and gives no verdict. Measurements: `docs/notes/m5-t1-f1.md`.

The load is Class.forName(T, false, loader). The link asks MethodHandles for a static method of T named `achates;link` with descriptor `()V` (privateLookupIn for a defined class, publicLookup for an image class). JVMS 4.2.2 forbids `;` in every method name, so no class the link can meet declares it: the JVM refuses to define such a class, which the measurement above checks, and the pinned image has none (`docs/notes/m5-t1-f1-g5form.md`). HotSpot links T and its unlinked supertypes before it looks a name up, and the lookup then finds nothing, whatever T and its supertypes declare. So no member of T or of a supertype is resolved, no declaration in T's hierarchy decides the outcome, no class that only a descriptor names is loaded, no handle is made, and no initializer runs. The load's no is ClassNotFoundException or LinkageError. The link's yes is NoSuchMethodException with a NoSuchMethodError as its immediate cause; its no is IllegalAccessException with a LinkageError as its immediate cause, one level down. Loading, verification and preparation throw no NoSuchMethodError (JVMS 5.3 to 5.4.2), so neither answer can stand for the other. Each holds only when no VirtualMachineError occurs anywhere in its causes or suppressed exceptions. Every other end is the tool's, including a normal return, RuntimeException, other Error, a reflective failure that is neither of the two, and interrupted waiting. The tool stops with the method's id and no verdict. It never searches a wrapper chain for a LinkageError to decide no. The memo is keyed by T alone: it reuses an outcome, never a loader.

No accepted method's own links (L12, L31, L32 and D4) verify a class at 50. An initializer the activation runs may link one: it is never a callee (7.1), and the model runs no initializer (A7, A11). On a JVM that does not fail over it can throw VerifyError there; that execution is outside A by clinit_ok (R3-N1). The JVM's choice precedes the JVM measurement in the class row, L31, L32 and D4 alike; a failed measurement makes only links G6 does not decide the tool's (R3-N2).

The analysis (L1: the types of the slots and the stack entries, and their check against the StackMapTable) runs only at step 3 of section 7, for a method that steps 1 and 2 let through. A method that step 1 or step 2 refuses is not given the analysis: what its record says is decided without it (7.2, E2 3, says what that means for an `arraycopy` in it). So no failure of the analysis, and no error of the tool's JVM in it, reaches that record. The lifter runs one other flow over a method's instructions, L38's for `STATIC_ARRAY_WRITE`. From M5-T2-f1 (J6) it runs at step 3 too, after the analysis and its check, beside the type rows, on a method that steps 1 and 2 let through and that has a `getstatic`. That flow reads no type and gives no other reason, and no link of 7.1 or 7.2 reads it. A failure of it is a failure of the tool where it is caught: the analysis has completed on the same bytes, so it is a disagreement of two readings of them. So nothing in the lifter analyses a method that step 1 or step 2 refuses: no fixpoint over a method's values runs on it, and what steps 1 and 2 run are scans, one pass over the jumps and an iterative search (L14).

The rule that a method this section refuses is refused whether or not its class verifies includes the type rows of section 7 (step 3), which read the analysis: they are asked before the verifier is, so a method that a type row refuses is refused on a class that HotSpot rejects too (ECJ writes `java/io/Serializable` for the stack at the join in `Object[] o = c ? a : b` on an `int[][]` and a `long[][]` and then declares the variable `[Ljava/lang/Object;`: HotSpot rejects that class with a `VerifyError`, and `UNSUPPORTED_INSN:astore` and `:aload` are true of the method). If the analysis throws on such a class, or the two readings disagree, that is the failure of the tool of the next paragraph; a method that no row refuses is translated only after the verifier has accepted its class, as before. The tool also fails every such method not already refused by the version-50 class row when the JVM does not run its verifier on the classes of a scratch loader (for example under `-Xverify:none`), or when linking runs code of a class: it measures both before its first use. No reason code of PLAN §7 says any of these, and PLAN §7 is unchanged: a refusal with a reason that is not true would hide a bug. The tool stops with the method's id in the message (open item A6).

After the verifier, the analysis and the StackMapTable are checked against each other (L1). If the analysis throws, or if the two disagree, that is a failure of the tool too. For a class that HotSpot accepts they agree on `int` and `long`, so this second reading is a defence against a bug in the lifter's own analysis. **From M3 the analysis tells references apart by their types** (it compared them by kind only in M1 and M2): `null`; an array type, by its dimensions and its leaf; and a *class* (any other reference). Two array types are one type when the dimensions and the leaf are equal; an array and a class, two different leaves and two different classes are different; at a join the types merge as JVMS §4.10.1.2 says for these types: the same type merges to itself, `null` and a reference type give the reference type, two different array types whose element types are both references (an array or a class) give an array of the merge of the element types (a `[[I` and a `[[J` give `[Ljava/lang/Object;`, a `[[[I` and a `[[I` give `[Ljava/lang/Object;`, a `[[[I` and a `[[[J` give `[[Ljava/lang/Object;`), and every other pair of different types (two classes, a class and an array, two arrays one of which has a primitive element type: a `[I` and a `[J`, a `[I` and a `[[I`) gives `java/lang/Object`, a class. A merge keeps an array an array because the analysis checks the operand of `arraylength`, `aaload` and `aastore` as ASM's verifier does, and a class that HotSpot accepts takes the length of the `Object[]` that is the join of an `int[][]` and a `long[][]`. The check against a frame is "the frame's type is the analysis' type, or one that the analysis' type is assignable to": a frame may say `[I` where the analysis knows `null` (javac writes the declared type of a variable in a frame, and the analysis knows that only `null` was stored), and nothing else may differ: `[I` against `[J`, `[I` against `[[I`, an `int` against a reference, an array against a frame class other than `java/lang/Object`, `java/lang/Cloneable` and `java/io/Serializable` (the three classes that every array is assignable to), or against an array of one of those three that has fewer dimensions than the analysis' array (an array of arrays is assignable to an array of `Object`: `Object[] o = m` with an `int[][]` `m` has `[Ljava/lang/Object;` in the frames and `[[I` in the analysis, JVMS 4.10.1.2). Against *another reference* (L22: a class, an array whose leaf is a class, what a merge gave) the frame may say any reference that is neither `null` nor a primitive array, whatever its name and its dimensions: an array of a class is compared as a class is. javac writes `[Ljava/lang/Object;` (or `[Ljava/lang/Cloneable;` for a variable of that type) for the join of an `int[][]` and a `long[][]`, ECJ writes `java/io/Serializable` for the stack entry and `[Ljava/lang/Object;` for the variable, and the analysis has `[Ljava/lang/Object;`: they agree, and the method is refused by a type row of section 7, not failed (round 2 of the review of M3-T1a: the first text called a merge of arrays `java/lang/Object` and a frame array a disagreement). A class is never loaded for this: the classes of the run are compared by name only (equal names are the same class, and any two classes are "a class" without a question of assignability), so the verdict on a method does not depend on which classes the tool itself has or on the class path (a class of the run passed as `Object`, or held at a join with another class, is not a failure). The classes' own assignability is HotSpot's, which has verified them; what the lifter reads of a class is only that a value is not an array of a primitive type (L22), and a method that uses such a value is refused. (The plan's words, "a `SimpleVerifier` that knows the class path", are met for what the IR can model: the arrays; a class came in at M4, and "L12 at M4" below asks the question. Decision "M3-T1a", item 7.)

**L12 at M4: the class is asked now (L30).** The analysis gives a reference one more type, the class type of an object class, and compares the frames as follows. A frame's `uninitialized(o)` is checked against the analysis' class type of the `new` at offset `o` (L31), and its `uninitializedThis` against the class type of the method's own class (L30). A frame class `c'` is checked against an analysis class type `c` of an object class by the class files of the run: `c'` is `c`, or a superclass of `c`, or any interface (JVMS §4.10.1.2, A12), and a frame that names anything else is a disagreement, a failure of the tool as for any other (a verified class does not have one). A frame class that is not an object class (a platform class, a throwable class, `java/lang/Object`) is compared as M3 compares another reference: any reference that is neither `null` nor a primitive array, whatever its name. Class files that the check needs and that are not on the class path are not loaded: the check then compares by name only, as in M3, and says nothing about assignability.

**L13. Depth (3.4).** No expression that the lifter writes is deeper than N = 64, and it keeps to that by storing, never by refusing. An instruction that builds a node from popped entries (in M1: `iadd` … `lxor`, `ineg`, `lneg`, `i2l`, `l2i`, and the `ireturn` of a method that returns `Z`, whose node is L7's `toBool`) first looks at the entries it pops. For each popped entry of depth 64 it emits `assign(t, entry)` for a fresh temporary `t`, and uses `load t` in its place. When both operands of a binary instruction have depth 64, both are stored, the left one first (the order in which the JVM pushed them). Then the instruction goes on as before: a division emits its `check.divisor` (L4) with the divisor as it now stands (`load t` if the divisor was stored), and the node is built from the entries.
- *It is enough.* Every entry of the abstract stack has depth at most 64. A `const` or a `load` has depth 1 and L3's temporaries are loads; `dup` and the other stack instructions copy, move and drop entries and add no depth; L6's `iinc` and L7's copy build depth 2; a node is built over operands of depth at most 63 (an operand of depth 64 has become a `load`), so it has depth at most 64. The expression of a statement is a popped entry, or one such node, so it has depth at most 64 (V-SYN-4). L3's bound on copies counts nodes, and this rule counts levels: neither changes the other.
- *Where the stores go.* They are statements at the position of the instruction, before any statement that the instruction emits itself. So they come after every check emitted for an earlier instruction and before every check of this one and of later ones, which is the order of effects (section 5, 1). For a division they come before L4's check, and the check then tests the stored divisor: `t := divisor`, `check.divisor(load t)`, and the node's `right` is `load t`, the same tree, as V-DIV-1 requires. When the divisor is stored the order is forced: with the check first, the check would test the deep tree and the node's `right` would be `load t`, and V-DIV-1 would fail. When only the dividend is stored, either order is sound; this rule says stores first, always, so that the output does not depend on which operand was deep.
- *Why it is sound.* For the reason that L3 gives for any earlier store. Expressions are pure, and an entry has the value that the JVM pushed until a local that it reads is assigned; L3 has stored it before that happens. So the entry has the same value when the store runs, at the instruction that pops it. The divisions inside it were guarded when they were lifted, and V-DIV-1 holds for the store as for any statement, for the same reason: no assignment to a local that a divisor reads lies between its check and now. The temporary is read only by the statements that this rule writes and is assigned nowhere else, so the store changes no other entry. It cannot throw, so no throw moves across it, and no state outside the method can see it, so it is no effect in the sense of section 5, 2.
- *Names.* These temporaries are named and counted with L3's (2.5: `t<k>`, in the order of creation), take their `line` from the instruction (L10) and their type from the entry (L11), and are listed in `locals` in the order of their first assignment.
- *Policy.* As for L3's bound, the goldens are what a lifter writes, so the policy is fixed: this rule stores exactly the popped entries of depth 64, at the instruction that pops them, and nothing for depth.
- *Examples.* (1) `a / d`, where `d` is `b` under 63 `ineg` (depth 64): the stack holds `load a` and `d`, and `idiv` emits `t1 := d`, then `check.divisor(load t1)`, and pushes `idiv(load a, load t1)`. If `a` were the deep operand and `d` shallow, it would emit `t1 := a`, then `check.divisor(d)`, and push `idiv(load t1, d)`. (2) In a method that returns `int`, a chain of *n* `ineg` over `x` gets a temporary at its 64th `ineg`, and then at every 63rd one after it, so ⌊(*n* − 1) / 63⌋ temporaries. (3) `ireturn` of a `Z` method over an entry of depth 64 emits `t1 := entry`, then `return toBool(load t1)`.

M2 applies the rule to the nodes it adds that are built from popped entries: the `cmp` of L16 (it counts one level, as a `binop`, so its operands are stored at depth 64 first, the left one first), the `binop lcmp`, and the `call` of L19 (its arguments, left to right). It does not apply to the other new instructions: a `switch` takes the popped selector as it stands (depth at most 64: no node is built), a flush stores the entries as they stand (L15). **M3 applies the rule to** the `conv` nodes `i2b`, `i2s`, `i2c` (their operand: L28), the heap read of an `elem` (its popped `index`: L23, which counts one level above the index), `newarray` (its popped `length`: L26) and `multianewarray` (its popped counts, left to right: L26); and **to none of** `alen` (its operand is a local: no popped entry), `nullcmp` (its `arg` is a `load` or a `const`: depth 1), a `store`, `check.index` and `check.newsize` (they hold the popped entries as they stand, so their depth is that of the entry, at most 64: L24, L26). Where the rule stores an operand, the checks that follow use the stored operand, as L13 says for a divisor, so that the node and its check hold the same tree (V-IDX-1, V-NEW-1). **M4 applies the rule to** the call of an instance method as to any call (its arguments, the receiver included: a `load` of a local has depth 1), and **to none of** the new nodes: a `field` place holds a local, a `new` holds nothing, and a `store` to a field and a `throw` hold the entries as they stand (depth at most 64, L32, L35). A later milestone that adds a node built from popped entries applies this rule to it, and says so here.

**L14. Blocks (13.1).** The lifter cuts the instructions of a method into *blocks*. A *leader* is: the first instruction; the target of a `goto` or of a conditional branch; every target of a `tableswitch` or `lookupswitch` (each key's and the default's); and the instruction after a `goto`, a conditional branch, a switch or a return. A block runs from a leader to the instruction before the next one. The blocks are numbered 0, 1, … in ascending order of the offset of their first instruction. Each block holds the statements that its instructions give (L1 to L13, L15 to L19), in the order of the instructions, and ends with a *terminator*:
- `exit`, when its last instruction is `ireturn`, `lreturn`, `areturn`, `return` or `athrow` (L8, L20, L35): the `return` or `throw` statement is the last of its statements;
- `goto t`, when its last instruction is a `goto`, or is not a jump, a switch or a return (the block goes on into the next one: L15 flushes the stack first);
- `branch c T F` when it ends with a conditional branch (L16, L27), and `switch s K D` when it ends with a switch (L18).

If the method has a parameter of type `Z`, `B`, `S` or `C`, the first block of the form is the *entry block*, which comes before the block of the first instruction: it holds the copies of L7, in order, no other statement, and goes to that block. (The copies cannot be the first statements of that block, which may be the target of a back edge: they must run once.) Without such a parameter there is no entry block and the block of the first instruction is block 0.

The cut is a partition of the instructions: none is copied, moved or dropped, so the order of effects inside a block is that of L1 to L13. Every block can be reached from the first instruction (a method with an instruction that no path reaches is refused, section 7, so the lifter never builds a block that is not).

**L15. The stack at the boundary of a block.** The abstract stack (L2) is empty at the first instruction of the method and is not carried from one block to the next in expressions: it goes through variables.
- *Entry.* The abstract stack at the start of a block is `load s_0`, …, `load s_{n-1}`, for the *n* entries that the verifier's frame (L1's analysis) holds before the block's first instruction; an entry is a value, so a `long` is one entry. `s_i` is the *stack variable* of position *i*, counted from the bottom of the stack from 0, with the type that the frame gives that entry: `I`, `J`, an array type or a class type (an `uninitialized(o)` entry has the class type of the `new` at `o`, and `uninitializedThis` the class type of the method's class: L30, L31). The method has one IR local for each pair (position, type) that some block uses, as L1 has one for each pair (slot, type); it is named `s<i>` (2.5) and listed in `locals` (L11). **A position whose type in the frame is `null`** (every path into the block pushed `null` there) **is a null entry** (L22) and has no variable. The entry stack of a block does not depend on the block that reached it: the lifter never compares or merges stacks. If an entry of the frame is none of `I`, `J`, an array type, a class type and `null` (the paths into the block disagree on its type, or it is another reference), the method is refused: `UNSUPPORTED_INSN:<mnemonic>` of the first instruction of that block, at it (section 7).
- *Exit.* Before a block ends with a `goto`, a conditional branch or a switch, or without a jump (it goes on into the next block), the lifter *flushes* the abstract stack. It takes the entries from the bottom to the top; for the entry *e* at position *i*:
  - if *e* is `load s_i`, the variable of position *i* and the type of *e*, it writes nothing;
  - if *e* is a null entry, the variable is the one of the array or class type that the frames of the block's successors give for position *i* (the successors in the order of the terminator; a successor whose frame gives `null`, or a type that is neither a primitive array nor an object class, has no variable and does not count): the lifter writes `assign(s_i, const null)` of that type, with the same L3 treatment as below; when no successor gives an array or class type it writes nothing, and when they give two different such types the method is refused, `UNSUPPORTED_INSN:<mnemonic>` of the last instruction of the block, at it;
  - otherwise L3 applies to the local `s_i`, with the *operands of the terminator* counted as entries above the top of the stack (the two operands of a `cmp`, the left one first, the argument of a `nullcmp`, or the selector): each entry above *i* and each operand that reads `s_i` is stored to a temporary first, from the bottom to the top and then the operands, and then the lifter writes `assign(s_i, e)`.

  The flush statements, and the temporaries it needs, take the `line` of the last instruction of the block (L10). A block that ends with a return has no successor and flushes nothing: the entries below the returned value are dropped.
- *Why it is sound.* Every edge into a block leaves a block that flushed, so when the block starts `s_i` holds the value the JVM has at position *i*: by induction over the paths from the first instruction, a flush either assigns each position, or finds that the position holds what it should (an entry that is `load s_i` read `s_i` at the start of the block, and only a flush assigns a stack variable, so `s_i` still holds that value). The order of the assignments is L3's: an entry that reads `s_i` is stored before `s_i` changes, and so are the operands of the terminator, which the statement of the terminator reads after the flush. Entries are pure, as in L3, and the divisions inside an entry were guarded when their instruction was lifted, by statements of the same block (13.8), so V-DIV-1 holds for the flush as for any statement.
- *Policy.* As for L3 and L13, the goldens are what a lifter writes, so the policy is fixed: stack variables are named by position and type, the flush writes the assignments above and no other statement for the stack, and an entry is stored for the reasons of L3 (its own stores and the copy bound), of L13 and of this flush, and no other.

**L16. Conditional branches and `lcmp`.** `ifeq`, `ifne`, `iflt`, `ifge`, `ifgt` and `ifle` pop one entry `a` and give the condition `cmp(op, a, const I 0)`. `if_icmpeq`, `if_icmpne`, `if_icmplt`, `if_icmpge`, `if_icmpgt` and `if_icmple` pop two entries, `b` and then `a` (`a` was pushed first), and give `cmp(op, a, b)`. In both, `op` is the condition under which the JVM jumps, with the name of 3.2.2: `eq` is `icmpeq`, `ne` is `icmpne`, `lt` is `icmplt`, `ge` is `icmpge`, `gt` is `icmpgt`, `le` is `icmple`. L13 applies to the node `cmp`: an operand of depth 64 is stored first, the left one before the right one, before the flush of L15. The block ends with the terminator `branch c T F`, with `c` the `cmp`, `T` the block of the instruction's target (the JVM jumps when `c` holds) and `F` the next block. The statement `if` that the structurer writes for it has the `line` of the instruction (L10). The divisions in the operands were checked by statements of the same block, which come before the `if` in the same array (V-DIV-1, section 5, 6).

`lcmp` pops two `J` entries, `b` and then `a`, and pushes `binop lcmp(a, b)` (L13 applies to the node: an operand of depth 64 is stored first, the left one first). No state of the comparison is kept: the `if<cond>` that follows pops the node like any entry. `ifnull` and `ifnonnull` are L27's. `if_acmpeq` and `if_acmpne` are L37's (from M4: a comparison with `null` is a `nullcmp`, the identity of two references is `IDENTITY`).

**L17. `goto`.** `goto` and `goto_w` end the block with the terminator `goto t`, after the flush of L15. The structurer turns the edge into a `break`, a `continue`, nothing, or the code of `t` (13.4).

**L18. `tableswitch` and `lookupswitch`.** Each pops the selector entry (type `I`) and ends the block, after the flush of L15, with the terminator `switch s K D`: `s` is the entry, `K` the list of keys with the block of each key's target, ascending by key (for `tableswitch` the keys `low` to `high` one by one, for `lookupswitch` the pairs of the instruction), and `D` the block of the default. The lifter keeps every key. The structurer groups the keys by target, and leaves out those that go where the default goes (13.1). The `switch` statement has the `line` of the instruction (L10). The selector is the popped entry as it stands, also at depth 64: no node is built over it, so L13 stores nothing.

**L19. Calls** (M2; amended by M4). This rule is about `invokestatic`. The constructors (L33) and the other instance calls (L34) are written as *Translation* and *The arguments* below say, and are linked as *Linking* says.
- *The M5 platform case.* Before the analysed lookup below, a platform target is judged by E2 of 7.2. A linked admitted row has a model without a record in the document, and uses the same translation and argument rules, with the array checks and `arraycopy` adaptation of 7.2. No other platform call gains a model.
- *The callee.* `invokestatic owner.name desc` names the method `<owner as a binary name>#<name><desc>` (2.2: dots between the parts of the class, `/` in the class names of the descriptor); call it the *callee*. The lifter looks for the callee in the class `owner` and nowhere else (not in its superclasses). The callee has a *model* only if `owner` is an analysed class (the platform case is 7.2), declares a static method of that name and descriptor, and that method is in the set `M*` of 7.1. Its descriptor can have any IR type, arrays, `B`, `S`, `C`, `V` and the object classes too (before M4 only `I`, `J` and `Z`); a callee whose descriptor has a type that is not an IR type is not lifted (section 7) and so is not in `M*`. Any other callee has no model. A call whose callee id does not fit 2.2, or whose callee is named `<init>` or `<clinit>`, is not a call: step 1 refuses it (below). (JVMS 4.4.2: a name that begins with `<` in a `CONSTANT_Methodref_info` must be `<init>`, with a `void` return, so a class file with `<clinit>` there is malformed, and an `invokestatic` of `<init>` runs no instance initialization method; HotSpot 21.0.12.1 refuses to load such a class, `ClassFormatError`, so a class that verifies has neither. The refusal is of the text, not of a class that can be run.)
- *Linking.* The verifier accepts an `invokestatic` that resolution refuses (JVMS 5.4.3.3, 5.4.3.4, 5.4.4), so a class that verifies can throw `IncompatibleClassChangeError` or `IllegalAccessError` at a call, which no model of the callee shows. The callee has a model *for this call* only if the call is *linked*, in the strict form that needs no class but the two it compares: (a) the instruction is an `InterfaceMethodref` exactly when `owner` is an interface (`MethodInsnNode.itf`); (b) `owner` is accessible to the caller's class, that is public or in the same package (all the classes of a run have one loader, so the same run-time package is the same package name); (c) the method is `public` (and `owner` is accessible), or `protected` or without an access flag and `owner` is in the caller's package, or `private` and `owner` is the caller's own class; (d) every argument for a parameter of type `Z`, `B`, `S` or `C` is in range of that type (3.2.3). A private method of a nestmate, and a protected method of a superclass in another package, are left out: they need the nest and the superclass chain, and an unlinked call only means that the callee has no model for this caller (`UNKNOWN_EXTERNAL`, 7.1), which is the sound direction. A callee is also a method with code, as the first bullet says, which a call to a method of the wrong kind (`IncompatibleClassChangeError`) or a `native` one (`UnsatisfiedLinkError`) is not. (d) is the one place where the JVMS gives no help: it does not narrow an argument on the way in (A1), the callee's model takes a value of its type, and so the call is right only where the IR shows the value to be one. 3.2.3 says how it shows it; **(d) is decided on the block form that the translation writes for the caller with every call translated** (the form that *What is refused* uses for a caller whose callee has no model), and only for a caller that steps 1 to 3 of section 7 did not refuse: no document holds the body of any other caller, so its calls are judged by (a) to (c) alone. The same strict form is the link of L33 and L34, with the class that the instruction names as `owner`, and L34 adds a rule for `invokeinterface`.
- *Translation.* The lifter pops one entry for each parameter of the descriptor, the last parameter first (and, for an instance call, the receiver last of all: L34), and builds the call node `call(target, args)` with the entries in the order of the parameters, the receiver first. If the callee returns `V`, the call is the statement `call`, with the `line` of the instruction, and nothing is pushed. If the instruction after the call, in the same block, is `pop` and the descriptor returns a value of one word (`I`, `Z`, `B`, `S`, `C`, an array or a class), or is `pop2` and it returns `J` (the instruction after the call is the next instruction of the code, so a `nop` between the two stops this: L21), the result is dropped: the lifter writes the statement `call`, with the `line` of the call instruction, and writes nothing for that `pop` or `pop2`, which it skips. Only then: a `pop2` after a call that returns a value of one word, and a `pop` that is not the next instruction of the block (a jump target starts a block), are L2's `pop` and `pop2` on the entry the call left (the call keeps its temporary). Otherwise it writes `assign(t, call)` with a fresh temporary `t`, named and counted as L3's, of the type of the return, with `Z`, `B`, `S` and `C` read as `I` (an array or a class type as it is), and pushes `load t`. The statement is written at the position of the instruction: after every statement that an earlier instruction wrote and before every statement of a later one (section 5, 5).
- *The arguments* are the popped entries. L3 has stored, before this statement, every entry that a later assignment would disturb, and L13 applies to the call node (3.4): an argument of depth 64 is stored first, the arguments from left to right, before the statement of the call. An argument that holds a division was guarded by a statement before the call (V-DIV-1, section 5, 6). An argument that is a null entry is the constant `null` of the parameter's array or class type (L22); for a parameter of type `Z`, `B`, `S` or `C` the argument is the popped `I` entry, and *Linking* (d) asks whether it is in range.
- *What is refused* (section 7). A call whose callee id does not fit 2.2, or whose callee is named `<init>` or `<clinit>`, is `UNSUPPORTED_INSN:invokestatic` at the instruction. A callee that has no model for this call (it is neither in `M*` nor linked by E2, or its analysed call is not linked, *Linking*) is `UNKNOWN_EXTERNAL:<callee id>` at the instruction (7.1). A caller whose callee has no model is not translated (a callee with neither a lifted record nor an admitted E2 link, or with a record that is no model, gives no `call` node that V-CALL-2 can accept), but steps 1 to 3 still look at it, so a reason of its own is reported beside the callee's: its blocks are cut and its entry stacks read (L14, L15) as for any method, and the structurer is asked about the block form that the translation would write if every call of it were translated by the stack effect of its descriptor alone, that is, one entry popped for each parameter (the receiver of an instance call too; a `long` or a `double` is one entry, of two words), one entry pushed for a result that is not `void`, and one statement for the call (`call`, or `assign(t, call)`, by the rule of *Translation* above, so that a result of one word is dropped by the same `pop`). In that form a result is an entry of the type that the descriptor gives (`I` for `Z`, `B`, `S`, `C` and `I`; `J`; an array type or the class type of an object class as its own type; an opaque entry for `float`, any other class and an array of classes, of one word, and for `double`, of two), and an `astore` of an opaque entry stores nothing. That form is only asked about: its statements are not a document's, and what is taken from the structurer's answer is `IRREDUCIBLE_CFG`, if it gives it, at the offset that 13.2 names for the graph of those blocks. The blocks that have no statement, which threading drops (13.1), are then the ones that the translation would give if the callees had models, so the offset is the same as for the method translated. `invokedynamic` is `INVOKEDYNAMIC`.
- *Class initialization.* A call can run the static initializer of the callee's class; the model does not (A7).

**L20. Returns.** Each `ireturn`, `lreturn`, `areturn` and `return` ends its block with a `return` statement and the terminator `exit` (L8). An `athrow` of an exception entry (L35) ends its block with the statement `throw` and the same terminator. A method has as many returns as its code has; in a method that returns `Z`, `B`, `S` or `C` every one has the conversion of L7 as its value, and in a method that returns `V` none has a value. An instruction after a return is a block of its own when a jump or a switch targets it, and is unreachable otherwise (L14, section 7).

**L21. `nop`** (M2-T2b). `nop` does nothing (JVMS §6.5): no entry is popped or pushed, no local or stack variable changes, nothing is thrown, and the lifter writes no statement and no node for it. kotlinc writes it for a source line that has no code of its own (`while (true) {` or `when {` alone on its line, a `continue` that skips nothing, the end of an inline lambda, one inline call inside another), so it is common in Kotlin. It is an instruction like any other in every rule that counts or names instructions, and in none of them is it dropped, skipped or looked through:
- *The cut (L14).* A `nop` is a leader when a jump or a switch targets it, or when it follows a jump, a switch or a return, and for no other reason. It never ends a block. The blocks are cut from the method's instructions with the `nop`s in them. A block whose instructions are `nop`s, or `nop`s and a last `goto`, writes no statement unless L15's exit writes a flush in it (a null entry to which a successor's frame gives an array or class type); a block that writes none is *trivial* (13.1), and threading takes it out of the form unless it is block 0 or a block of a cycle of trivial blocks.
  - *Taking the `nop`s out* of a method's code removes its `nop`s and keeps every other instruction, with its opcode and its operands, in the same order; only offsets change. Every offset into the code that the class file holds (a jump's or a switch's target; the bounds of an exception-table entry; the start and the end of an entry of the LineNumberTable, the LocalVariableTable, the LocalVariableTypeTable and a type annotation; the offset of a StackMapTable frame, and of the `new` that an `uninitialized` type names) becomes the offset of the same instruction in the new code, and the offset of a `nop` that of the next instruction that is not a `nop`, or the end of the code when none follows. LineNumberTable entries that fall on one instruction are listed in the order of their old offsets (those of one old offset in their old order), so that L10 gives every other instruction the line it had; the LocalVariableTable keeps its order; of the StackMapTable frames that fall on one instruction the last is kept; a switch takes the padding of its new offset (JVMS §6.5). This is defined for a class that the pinned JVM loads and links (JVMS §5.3, §5.4) when the JVM loads and links the new class too, and when the method's code meets this condition on what the verifier checks at its `nop`s: in a class of version 51 or above, which the type checker verifies (JVMS §4.10.1), no StackMapTable frame that taking the `nop`s out does not keep names a class, and no type state at a `nop` in the range of an exception-table entry (the frame at the `nop`, or the state that the instruction before it leaves) names one; in a class of version below 50, which type inference verifies (JVMS §4.10.2), no path reaches a `nop`, or the code that a path reaches holds no reference. A frame or a type state names a class when it gives a local or a stack entry a class or interface type (`java/lang/Object` among them) or an array type whose element type is one; `top`, a primitive type, `null`, an uninitialized type and an array of a primitive type name none. Then the checks at the `nop`s load no class that the other checks do not, and verifying the new class loads the same classes as verifying the class, so each link that verifies the class's code gives the new class the same outcome with the same work, whichever class the tool asks it of (L12's Link, which L31, L32 and L35 share, of the class or of a class below it, whose Link links the class first; L38.4's, of the class alone, with the platform's classes); and a link that would verify a class of version 50 is the JVM's choice whatever its code (L12; L38.4 refuses it). Nothing below is said of any other class, nor of a method for which the tool stops (a failure of the tool is no record, A6). The JVM does not, for one, when an entry of the LineNumberTable or the LocalVariableTable would start at the end of the code (at a `nop` that no other instruction follows, which no path reaches), when an exception-table range of `nop`s alone would be left empty, or when two LocalVariableTable entries would become one (JVMS §4.7.3, §4.7.12, §4.7.13); and outside the condition a link of the tool's can differ, when a check at a `nop` loads a class that no other check loads: a frame that the transform drops is checked against the next frame, the type state at a `nop` in a range against the handler's frame, and type inference merges the states at a `nop` that a path reaches (L38.4's loader has none of the class path, and L12's counts the work of each class it defines). Leaders that only `nop`s separate fall on one instruction. With the `nop`s, each of them but the last starts a block of `nop`s alone that goes on into the next, and threading sends an arm to any of them where it sends an arm to the last, unless the chain from the last comes back to one of them: then they are blocks of one cycle of trivial blocks, threading stops each arm at the first block reached twice (13.1), and they stay distinct.
  - *Where the record stays the same.* Take a method for which taking the `nop`s out is defined, (i) that is not a class initializer (a method named `<clinit>`, which L38.3 reads whatever its descriptor and flags) and has no exception handler, (ii) in which no LocalVariableTable entry starts right after a `nop` or names a slot `t<k>`, the form of name that 2.5 gives a temporary (`k` a number from 1), (iii) in which, at every instruction that a path reaches, the analysis (L1) gives each stack entry the type `int` or `long` and each local `int`, `long` or no value (the verifier's `top`: a slot not yet set, the second slot of a `long`, or one that paths set to different types), so that the code that a path reaches holds no reference of any kind, no `float`, no `double` and no return address, and (iv) in which no call reaches the method itself (the call's callee, 7.1, is the method, or a method one of whose calls reaches it) or names a method that has a parameter of type `Z`, `B`, `S` or `C` (L19, *Linking*, (d)). Taking its `nop`s out gives the same record of the method (lifted: the same body after structuring, the same locals with the same names and the same lines of the statements; refused: the same reasons in the same order, with the same `code`, `detail` and `line`), but in these cases, each exact:
    1. *Offsets.* A reason's `at` can differ, and so can the `line` of an `IRREDUCIBLE_CFG` at a block that starts with a `nop` (the next bullet).
    2. *A flush's line.* The flush of a block that ends with a `nop`, and the temporaries it needs (L15), take the line that L10 gives the `nop` with the `nop`s, and without them the line of the block's last instruction that is not a `nop` (the next bullet).
    3. *A call, `nop`s, and then, in the same block, the `pop` or `pop2` that L19 drops without them* (the bullet *A call*). With the `nop`s the call writes `assign(t, call)` and the `pop` drops `load t`. So a lifted record has `assign(t, call)` in place of the statement `call`, `t` among its locals, and every temporary that 2.5 numbers after `t` one number higher.
    4. *A `nop` that is the lowest-offset instruction that no path reaches* (the bullet *A `nop` that no path reaches*). When step 2 runs (step 1 found nothing), it gives `UNSUPPORTED_INSN:nop` with the `nop`; without it, step 2 names the lowest other such instruction, and, when there is none, step 3 runs too.
    5. *An `ldc` of a `String`, `nop`s, and then, in the same block (L14), the call of L29 or L35.* With the `nop`s the `ldc` is refused, `UNSUPPORTED_INSN:ldc` (step 1). Without them it is a text entry, which no reason names. Inside the class such an `ldc` is in code that no path reaches (a `String` is a reference), so when step 1 then finds nothing, step 2 names the lowest-offset instruction that no path reaches.
    6. *A cycle of trivial blocks entered at blocks that only `nop`s separate* (decision "C1-S2-f4"). After threading, arms from outside the cycle reach two or more of its blocks, and every instruction from the first instruction of the lowest of them up to the first instruction of the highest, that one left out, is a `nop`. With the `nop`s the cycle has two or more entries, and the graph is irreducible (13.2). Without them those blocks are one, the cycle has one entry, and it is an empty `loop` (3.3). So when section 7 reaches `IRREDUCIBLE_CFG` (step 3, after steps 1 and 2 and the type rows found nothing), the method is refused `IRREDUCIBLE_CFG` with the `nop`s, and without them the structurer refuses it only for another part of its graph. When the blocks that the arms reach are not all so separated, the graph is irreducible either way, and only the reason's `at` and `line` differ.

    Why: a `nop` changes no frame, so with no handler every instruction but a `nop` has the same frame with the `nop`s and without them, and by (iii) every frame that a path reaches holds only `int`s and `long`s. So no type row of section 7 fires (each needs a value of another type), L15 reads the same entry stacks and writes no statement in a block of `nop`s alone, and the rules of references (L22, L29 to L37, and L38's writes through statics) have nothing to read where a path reaches. Wherever an instruction is, the rows of step 1 read it and the declarations of classes, which the transform keeps, but for case 5's text entry and for what some of them read of a class's code: a link (L12, L31, L32, L35, L38.4), which verifies the code of the class that it links and of the classes above it, and whose outcome the domain keeps whichever class it is asked of; the opcodes and operands that L38.2 and L39 look for, which the transform keeps; and the constructors and class initializers that L35, L38.3 and L38.4 read or run, which by (iii) and (i) are other methods (the last bullet). Threading gives the same graph up to the blocks' numbers, but for a trivial block 0 that structures to nothing and for case 6. Step 4 gives the same reasons: by (iv) and the domain no callee's verdict depends on this method's code (7.1: no call reaches the method, and no link verifies its code otherwise), and L19's (d) has no argument to judge. L10 gives every instruction but a `nop` the line it had; by (ii) 2.5 reads the same LocalVariableTable entries and gives no variable but a temporary a name `t<k>`, so its *Unique* step never sets a temporary against another variable, and case 3's `t` changes no name but those of the later temporaries (`docs/notes/c1-s2-f4.md`, sections 15 to 18, 22 to 24 and 27 to 30).
  - *Elsewhere the record can differ, and both forms are sound.* Each form is the rules' reading of its own code, and the two codes run alike (a `nop` does nothing, JVMS §6.5): a lifted record means what either code means, and a refusal is never unsound. Among the differences outside (i) to (iv): a block of `nop`s alone entered with a null entry to which the next block's frame gives an array or class type writes L15's flush, which without the `nop`s moves into the blocks that reach it, or makes one of them refused for two types; a type row of section 7 that names a block's first or last instruction (L15, L35) can name a `nop`, and can fire at more than one of the blocks that only `nop`s separate; L22's store of `null` reads a local's types at every instruction, a `nop` that ends a block among them; 2.5 can name a local or a parameter from another LocalVariableTable entry, or from none, and, with case 3's `t`, its *Unique* step can give a temporary, or a local or a parameter that a LocalVariableTable names `t<k>`, another name; a class initializer's own `nop`s make its reads of its own class's constants `CLINIT_SIDE_EFFECT` (L38.3); a call whose callee's verdict follows the method's own (7.1), and a call with an argument for a narrow parameter, which L19's (d) judges only when steps 1 to 3 do not refuse the method, can be `UNKNOWN_EXTERNAL` one way and not the other; and a method with an exception handler is refused `EXCEPTION_HANDLER` either way, its other reasons not claimed.
  - *Other methods.* Taking the `nop`s out of another method's code changes this method's record only through that method's verdict as a callee (7.1), a constructor of an exception class (L35: the code of a trivial constructor has no `nop`) and a class initializer (L38.3: its grammar has no `nop`, so with one the reads of the class's constants are `CLINIT_SIDE_EFFECT`).
- *The offset and the line of a block.* A block's `at` is the offset of its first instruction, and its `line` is the line that L10 gives that instruction, whatever the instruction is. A block that starts with a `nop` has the `nop`'s offset and the `nop`'s line (for `while (true) {` alone on its line, the header of the loop is the block that starts at the `nop`, with the line of the `{`). Both are seen only in a reason that names the block's first instruction (`IRREDUCIBLE_CFG`, 13.2, and the type rows of section 7 that name it, L15 and L35, whose `detail` is then `nop`); no statement takes its line from the block's, and a `nop` gives no line to a later instruction and takes none from an earlier one: L10 reads the LineNumberTable for each instruction by its own offset. The statements that a `nop` can give a line to are a flush and the temporaries it needs (L15): they take the line of the last instruction of the block, and when that is a `nop` it is the `nop`'s line.
- *A call (L19).* A `nop` between an `invokestatic` and a `pop` makes the `pop` no longer the next instruction of the call: the call writes `assign(t, call)`, and the `pop` drops the entry `load t` (L2), as for a `pop` that a jump targets.
- *A `nop` that no path reaches* is unreachable code, as any instruction is: step 2 of section 7 gives `UNSUPPORTED_INSN:nop` when it is the lowest-offset instruction that no path reaches. Step 1 gives no reason for a `nop`, so a method whose only reason was a `nop` is lifted, and a method that has dead code and a `nop` that something reaches is refused for its dead code alone (the lowest-offset dead instruction, which may be the `nop` or another).
- *Why it is sound.* The JVM's state after a `nop` is its state before, except for the program counter, and the model has no counter: the position in the statements of a block and the block's arms are the order of the instructions that have an effect, which L1 to L20 keep (section 4). The stack at the start of a block (L15) is the verifier's frame, which a `nop` does not change, and a block that a `nop` starts is entered with the stack that the next instruction would be.

**L22. References, array locals and `null`** (M3-T1a; M4 adds the class types: where this rule says an array type of a local, a flush, a store or a consumer, an object class's type does the same, and L30 to L32 and L34 have the consumers' rows). The analysis (L12) gives every slot and every stack entry that holds a reference one of three types in M3, and of four in M4 (L30): `null`; a *primitive array*, an array type of 1 to 255 dimensions whose leaf is `Z`, `B`, `S`, `C`, `I` or `J`; or *another reference* (a class, an array of classes, `java/lang/Object`, what two different array types merge to: `java/lang/Object` or an array of it, L12). The IR has the first two.
- *Array locals.* `aload k` of a slot whose type at the instruction is a primitive array `[t` pushes `load` of the local `(k, [t)` (L1); `astore k` of an entry of the type `[t` is `assign((k, [t), entry)`, with L3's treatment of the entries that read it. These locals are named and listed like all (2.5, L11); a parameter of an array type is the local of its slot at entry. A method that reads a slot whose type is *another reference* at an `aload`, or whose block is entered with such a stack entry (L15), is refused (section 7): no value of another reference reaches a statement.
- *Null entries.* `aconst_null` pushes a *null entry*: an entry that is a known `null`, with no expression and no type of its own. So does an `aload k` of a slot whose type at the instruction is `null`: the verifier has shown that only `null` was stored there on every path (the type `null` has the one value), and no local is read. `dup`, `swap` and `pop` copy and drop a null entry as any entry; it reads no local (L3). A null entry becomes the constant `const` of an array type, with the value `null`, at the instruction that consumes it, and that instruction gives the type:

  | Consumer | Type of the `const` |
  |---|---|
  | `astore k` | the array or class type of the slot, below |
  | `areturn` | the return type of the method |
  | `aastore` (the value) | the element type of the type of the array |
  | the flush (L15) | the type that L15 says |
  | `ifnull`, `ifnonnull` (L27) | `[I` |
  | `getfield`, `putfield`, a call's receiver (L32, L34) | `L<owner>;`, the class that the instruction names (an object class: otherwise the instruction is refused) |
| `athrow` | none: the method is refused, `UNSUPPORTED_INSN:athrow` (L35) |
| an array instruction that takes it as the array (L23 to L25) | `[I` for `iaload`, `iastore`, `arraylength`; `[J` for `laload`, `lastore`; `[B` for `baload`, `bastore`; `[C` for `caload`, `castore`; `[S` for `saload`, `sastore` |
  | `aaload`, `aastore` (the array) | none: the method is refused, `UNSUPPORTED_INSN:aaload` or `:aastore` (the element type of a `null` is not known) |
  | the three Kotlin calls (L29) | `[I` |
  | an `invokestatic` of L19 | none (the call is not translated) |

  An array instruction that takes a null entry as its array writes `assign(t, const null)` with a fresh temporary `t` (named and counted as L3's) of that type, after the stores of L13 for its other operands (those come before any statement that the instruction emits itself) and before its checks, and `t` is the array of its checks and of its access: the array of `check.nonnull`, `check.index`, `elem` and `alen` is always a local (V-ELEM-1).
- *Stores of `null`.* `astore k` of a null entry writes `assign((k, T), const null)` for the one array or class type `T` that the slot `k` has at some instruction of the method (any instruction, a parameter's entry included). If the slot has no array or class type at any instruction, it writes **no statement**: no `aload` reads that slot at such a type, every `aload` of it has the type `null` and pushes a null entry, so the local would be assigned and never read, and the IR has no local for it. If the slot has two or more such types, the method is refused, `UNSUPPORTED_INSN:astore` at the instruction (which of the locals the `null` is for is not decided by the code). This is the translation, not an optimization (L9): the JVM holds `null` in the slot and no instruction can tell the difference.
- *Why it is sound.* A `null` is one value whatever type it is given: it is `null`, a test of it holds, a dereference of it throws `NullPointerException`. The type of a `const null` is the IR's own bookkeeping, so that V-ASG-1, V-STORE-1 and V-RET-1 are met, and any choice that makes the document valid gives the same outcomes; the choices above are fixed so that the goldens are determined. A read at the type `null` is exact by the verifier's own rule.

**L23. Array reads.** `iaload`, `laload`, `baload`, `caload`, `saload` and `aaload` pop the index `i` and then the array entry `A`. L13 applies to `i` (the heap read counts one level above its index): an `i` of depth 64 is stored to a temporary first. `A` is a `load` of a local `a` (an array entry always is: a heap read is never pending, L22 gives the null entry its temporary); the lifter writes, at the position of the instruction, `check.nonnull(a)`, `check.index(a, i)` and `assign(t, load elem(a, i))`, with `t` a fresh temporary (L3's names) of the type of the place (3.1: `I` for `[Z`, `[B`, `[S`, `[C`, `[I`, `J` for `[J`, the row type for `[[…`), and pushes `load t`. **The type of `a` decides how the element is read, not the instruction** (section 1: `baload` on a `[Z` reads a bit, on a `[B` a signed byte). The three statements have the `line` of the instruction (L10). An `aaload` gives a row, which is a reference that can be `null`: `t` is a local of the row type, and it is the array of the next instruction that uses the row (`m[i][j]` is `t := m[i]`, then the checks on `t`).

**L24. Array writes.** `iastore`, `lastore`, `bastore`, `castore`, `sastore` and `aastore` pop the value `v`, the index `i` and the array entry `A`. The lifter writes `check.nonnull(a)`, `check.index(a, i)` and `store elem(a, i) := v`, with the `line` of the instruction. No store of an entry for depth (L13): the statements hold `v` and `i` as they stand, and their depth is that of the entries. The narrowing is the meaning of the `store` for the type of `a` (section 1: the low 8 bits into a `[B`, the low bit into a `[Z`, the low 16 bits into a `[S` or `[C`). For `aastore`, `v` is a `load` of a local of the row type, or a `const null` of it (L22): the store copies a reference, and the row then belongs to two places until one is overwritten (the checker's concern, `ALIAS_STORE`). The verifier lets any reference into an array of references, so an `aastore` whose value is not of the element type of the array can throw `ArrayStoreException` (`Object[] o = m; o[0] = r;` with an `int[][]` `m` and a `long[]` `r` verifies, and the analysis gives `o` the type `[[I`): such an `aastore` is refused (section 7, a type row). A lifted one cannot throw it: an array of a type `[[t…` has no object of another class, and its value is of the element type or `null`.

**L25. `arraylength`.** Pops the array entry `A` and writes `check.nonnull(a)` (the `line` of the instruction), then pushes the pending expression `alen(a)`, of type `I` and depth 1, which reads the local `a` (L3). It needs no depth rule (L13).

**L26. Allocation.**
- `newarray` pops the count `n` (L13: stored first when its depth is 64, because the node holds it) and writes `check.newsize(n)` and `assign(t, newarray(<type>, n))`, with `t` a fresh temporary of the array type, and pushes `load t`. The `atype` gives the type: `T_BOOLEAN` is `[Z`, `T_CHAR` `[C`, `T_BYTE` `[B`, `T_SHORT` `[S`, `T_INT` `[I`, `T_LONG` `[J`; `T_FLOAT` and `T_DOUBLE` are refused (`FLOAT:newarray`, section 7).
- `multianewarray D 1` (one count; javac never writes it, and its meaning is `newarray D`'s) is lifted as `newarray` of `D` with that count: the IR's `multianewarray` has two counts or more, so a meaning has one spelling.
- `multianewarray D d` (the descriptor `D`, the number of dimensions `d`, at least 2) pops the `d` counts, the last one on top, and applies L13 to each from the first count to the last (each of depth 64 is stored first, in that order). It writes `check.newsize(n₁)`, …, `check.newsize(n_d)` in the order of the counts, and then `assign(t, multianewarray(D, [n₁, …, n_d]))`, with `t` a fresh temporary of the type `D`, and pushes `load t`. It is lifted only when `d` is the number of dimensions of `D` (every inner array is made) and the leaf of `D` is `Z`, `B`, `S`, `C`, `I` or `J`; otherwise it is refused (section 7).
- `anewarray` is refused (section 7): its elements would be `null`.
- *Why every count is checked first.* JVMS §6.5 `multianewarray` throws `NegativeArraySizeException` if *any* count is negative, and the pinned JVM does so also when an earlier count is 0 and nothing is allocated for the later ones (`new int[0][-1]`; `docs/notes/ir-spec-m3.md`, section 2). One check for each count, all before the allocation, is that order (when an earlier count is positive the JVM allocates the outer array before it tests a later one, so with no memory for it the error is `OutOfMemoryError`, not `NegativeArraySizeException`: A9). The statements have the `line` of the instruction. The allocation is kept when its result is dropped (`new int[5];`: a `pop` of the entry `load t`, L2): L9 and section 5, rule 8.

**L27. Null tests.** `ifnull` and `ifnonnull` pop the entry `A` (a `load` of an array local, or a null entry with the type `[I`, L22) and give the condition `nullcmp(isnull, A)` and `nullcmp(notnull, A)`. The block ends with the terminator `branch c T F`, `T` the block of the instruction's target (the JVM jumps when `c` holds) and `F` the next block, as L16 says for a `cmp`, with the flush of L15 before it (the argument of the condition counts among the terminator's operands). No `check.nonnull` is written: a test of a reference reads no object. The `if` that the structurer writes for it has the `line` of the instruction (L10).

**L28. Narrowing conversions.** `i2b`, `i2s` and `i2c` pop an `I` entry (L13: stored first when its depth is 64) and push `conv` with the `op` of the same name, of type `I`. No check, no statement. A `byte`, `short` or `char` that the source narrows with a cast or a compound assignment (`b += 1` is `iload b; iconst_1; iadd; i2b; istore b`) is these nodes; a `char` that is added to an `int` is an `int` with no node.

**L29. Kotlin's tests for `null`.** kotlinc writes, at the start of a public function for each parameter of a non-null reference type, `aload p; ldc "p"; invokestatic kotlin/jvm/internal/Intrinsics.checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V`; for `x!!` it writes `dup; invokestatic Intrinsics.checkNotNull(Ljava/lang/Object;)V`; and after a call that returns a platform type, `dup; ldc "f()"; invokestatic Intrinsics.checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V` (`docs/notes/ir-spec-m3.md`, section 3). Each of those three tests its first argument and throws `java.lang.NullPointerException` when it is `null` (checked on the stdlib that the pin names, `docs/notes/ir-spec-m3.md`, section 3), and does nothing else that a caller can see. The IR records such a call as the statement **`check.nonnull`** of its first argument, which does the same:
**M6 adds one exact row:** `kotlin/jvm/internal/Intrinsics.checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V`, whose pinned bytecode has the same null/NPE and non-null/no-effect behaviour (the catalog on branch `M6-T5`, `docs/notes/kotlin-intrinsics.md`). It is `check.nonnull` of the first argument; its message is popped as the text entry below. No other catalog proposal is adopted.
- *The library.* These four signatures are those read from the pinned Kotlin standard library, a platform class under 2.6. A class of the user with the same owner name is an analysed class: its calls are ordinary calls (L19), and its messages are not text entries for this rule. Recognition checks the origin of the class file as well as the owner, name and descriptor.
- *The text entry.* An `ldc` of a `String` constant whose next instruction in the same block is an `invokestatic` of `checkNotNullParameter`, `checkNotNullExpressionValue`, or the two-argument `checkNotNull` (owner, name and descriptor as above) pushes a *text entry*: no expression, no type; the call pops it. M4 adds the second place: an `ldc` of a `String` whose next instruction in the same block is an `invokespecial` of a constructor of an exception class with the descriptor `(Ljava/lang/String;)V` (L35). An `ldc` of a `String` in any other place is refused (`UNSUPPORTED_INSN:ldc`, section 7).
- *The call.* The `invokestatic` of one of the four signatures, with the descriptors above and no others, pops its arguments (the text entry first, when it has one) and the reference entry `A` (an array or a class: a `load` of a local, or a null entry, which gets a temporary as L22 says), and writes `check.nonnull(a)` with the `line` of the instruction, and nothing else: no `call`, no temporary, and no `UNKNOWN_EXTERNAL`. The callee is not a callee of the run: it adds no record to the closure (7.1). Any other function of `Intrinsics`, and any other descriptor of these names, is an ordinary call (L19).
- *Why it is sound.* The one visible effect of the Kotlin function is the exception, at the place of the call, of the class that `check.nonnull` throws; its message and the stack trace it rewrites are not compared (D11, same-behavior). So the statement means what the call means, and the statement is what the checker reads: on an established non-null binding under `nonnull(p)` it is a no-op (PLAN §7; `docs/ownership.md`), while the IR keeps it (section 5, rule 3).

**L30. Class types and `this`** (M4). The analysis (L12, L22) gives a reference one of four types: `null`; a *primitive array* (an array type of 1 to 255 dimensions whose leaf is `Z`, `B`, `S`, `C`, `I` or `J`); a *class type* `L<c>;` of an object class `c` (2.6), which the IR has; or *another reference* (an instance of a platform class or of a throwable class, an array of classes, `java/lang/Object`, and what a merge gives).
- *`this`.* In an instance method, slot 0 holds `this` from the first instruction. The analysis gives it the class type of the method's class when that is an object class; otherwise (a throwable class, a platform class) it is another reference, and the method is refused for its `this` (section 7, the row of `this`). In a constructor the verifier calls it `uninitializedThis` until a constructor of the superclass or of the class itself has been called. The lifter gives it the class type from the first instruction, and lifts the two instructions that the verifier lets take it before then, a `putfield` of a field of the class (L32) and the `invokespecial` of a constructor (L33), as those rules say. The receiver is the first parameter (2.3): an `aload 0` pushes `load this`, and the receiver is never copied (no `ofBool`-like copy: it is a reference).
- *Merge.* At a join, equal class types merge to themselves, `null` and a class type to the class type (as `null` and an array type to the array type), and two different class types, or a class type and an array type, to another reference. A merge to the common superclass would give a slot whose type is the type of none of the locals that the branches assigned (L1), so the lifter does not make one: a value of another reference is refused where it is used (the rows of L22 and of section 7).
- *Uninitialized.* An entry that the verifier calls `uninitialized(o)`, made by the `new` at offset `o`, has the class type of that `new` in the analysis from the `new` on (L31).
- *No subtyping.* The analysis keeps the class that a value was made with: after `Base b = new Sub()` the slot of `b` has the type `L<Sub>;`. An instruction that names `Base` (`invokevirtual Base.m`) is resolved from the class that it names, as L34 says, and not from the analysis' type. Assignability between classes is the verifier's (L12), and the IR does not state it (section 1).

**L31. `new`** (M4). `new C` pushes an entry of the class type of `C`, in one of three ways. In either accepted form, `C` must be loadable and linkable on the pinned JVM, checked by L12's Link(C) without initialization (JVMS §5.4.3.1, §6.5 `new`); the JVM's choice is `VERIFIER_CHOICE`, not linked is `UNSUPPORTED_INSN:new`, each at the instruction; the tool's stops the run. Not linked includes a class whose field is declared twice or whose code does not verify.
- *An object class `C` of kind `final` or `class`* (2.6) that is accessible to the caller (public, or in the caller's package, as JVMS §5.4.3.1 says for the class of a `new`): the lifter writes `assign(t, new C)` with a fresh temporary `t` of type `L<C>;`, named and counted as L3's, at the instruction, with its `line`, and pushes `load t`. `dup` copies the entry. The arguments of the constructor, which can hold calls and branches (`new A(c ? 1 : 2)` has a join with the object on the stack), are evaluated after it, and `t` crosses the join through a stack variable of L15 like any reference. The constructor runs at the `invokespecial` that takes the entry (L33).
- *A modeled exception class `C`* (2.6) that is not abstract and is accessible to the caller: no statement and no node. The entry is an *exception entry* (L35).
- *Anything else is refused* (section 7): an analysed throwable class that can be written and is not modeled, with `UNSUPPORTED_TYPE:L<C>;`; an abstract class or an interface, including an abstract modeled exception class (the JVM throws `InstantiationError`), a class that is not accessible to the caller (it throws `IllegalAccessError`), a class that cannot be written (2.6), a platform class that is not a predefined exception, and an array class, with `UNSUPPORTED_INSN:new`.
- *Why the allocation can be written where the `new` is.* The new object is reachable from nothing but `t`, and `t` is read only by the statements that the constructor's arguments and its call need, so the order of the allocation against the statements of the arguments cannot be seen: an allocation that fails is `no_oom`, and the initialization of `C` that the `new` needs is `clinit_ok` (A11). The verifier forbids every use of the object before its constructor has run, except `dup` and the constructor's own call, so nothing reads a field before the constructor wrote it; the IR does not need that rule, because a new object has every field zero (section 1), and does not state it.

**L32. `getfield` and `putfield`** (M4). `getfield owner.name:desc` pops the receiver `A`. `putfield` pops the value `v` and then `A`.
- *The class must load.* Before the analysis or translation, every field instruction that the descriptor and access rows below accept must have its `owner` loaded and linked by L12's Link(owner), with no initialization, using the same check as L31's `new`. The JVM's choice is `VERIFIER_CHOICE` at the instruction; the tool's stops the run. Not linked is `UNSUPPORTED_INSN:getfield` or `UNSUPPORTED_INSN:putfield` at that instruction's offset and line. Field resolution first resolves the class reference (JVMS §5.4.3.2), before the null check (§6.5), so a null receiver does not remove this condition. Resolution itself only needs loading; also requiring linking is conservative. A refused method emits no field place and contributes no owner record to the class set.
- *The field.* The lifter resolves the field as JVMS §5.4.3.2 does, over the class files of the run: in `owner`, then in its superinterfaces, then in its superclass, and so on. The class where it finds a field of that name and descriptor is the *declaring class* `C`. The instruction is *linked* when all of these hold: `owner` is an object class; the field is found, is not `static`, and `C` is an analysed class that is a member of the class set (2.6) with the field in its record; the field is accessible to the caller as L19 (b) and (c) say for a method (public, or protected or package with the caller's package, or private with the caller's own class: a nestmate is left out, as there); and, for a `putfield`, the field is not `final`, or it is final and the method is a constructor of `C` (JVMS §6.5 `putfield`: a final field is written only by an instance initialization method of its own class; the pinned HotSpot throws `IllegalAccessError` elsewhere). The descriptor `desc` must be an IR type for the instruction to be lifted: `I`, `J`, `Z`, `B`, `S`, `C`, an array of a primitive leaf, or an object class.
- *What is refused* (section 7, step 1): a `getfield` or `putfield` whose descriptor is `F`, `D` or an array of them is `FLOAT:<descriptor>`, and whose descriptor is another type that the IR does not have (a class that is not an object class, an array of classes), `UNSUPPORTED_TYPE:<descriptor>`, each at the instruction; any other instruction that is not linked is `UNSUPPORTED_INSN:getfield` or `UNSUPPORTED_INSN:putfield`.
- *The statements.* `getfield` writes `check.nonnull(a)` and `assign(t, load field(a, C, name))`, with `t` a fresh temporary of the access type of the field (3.1), and pushes `load t`. `putfield` writes `check.nonnull(a)` and `store field(a, C, name) := v`. `A` is a `load` of a local (an object entry always is) or a null entry, which gets an `assign(t, const null)` of type `L<owner>;` first (L22), after the stores of L13 for the other operands and before the checks. `v` is held as it stands: the statement holds it, so its depth is that of the entry, at most 64 (L13). The statements have the `line` of the instruction. The narrowing of a `putfield` is the meaning of the `store` for the type of the field (section 1); the lifter writes no `i2b` of its own.
- *The receiver is `this` in a constructor.* A `putfield` of `this` before the constructor of the superclass is called (javac writes the fields that an inner class copies from its enclosing instance so) is lifted like any other. A store of a field of array or class type before `this(…)` is L33's early store.
- *Why it is sound.* The two instructions are exactly the effect of the statements (section 5, rule 9): the check, then the read or the write. The field named by the place is the one that the JVM resolves (`class` is the declaring class), so no other field of the same name is read.

**L33. Constructors** (M4). `invokespecial owner.<init>desc` pops the arguments, the last first, and the receiver `R`.
- *`java/lang/Object.<init>()V` and `java/lang/Record.<init>()V`* with the receiver `this` of a constructor of an object class: no statement and no node. They do nothing (the classes have no state), and the receiver entry is popped. The instruction must name a `Methodref`: a class file of version 52 or later can hold an `InterfaceMethodref` there (`MethodInsnNode.itf`, JVMS §4.9.1), and resolution then throws `IncompatibleClassChangeError` because the class is not an interface (§5.4.3.4), so L19 (a) makes it a call with no model. Another receiver, another owner of the same name or the flag is one of the cases below.
- *A constructor of an exception class* (the receiver is an exception entry): L35.
- *A constructor of an object class `owner`:* the statement `call(owner#<init>desc, [R, arguments…])` with `dispatch` `exact` (a constructor is never overridden), written at the instruction with its `line`, and nothing is pushed (`V`). `R` is a `load` of the local that a `new` assigned (L31), or of `this` (a call of another constructor of the class or of its superclass, `this(…)` and `super(…)`). The callee `owner#<init>desc` is a callee of the run (7.1), and the call is linked as L19 says for an instance method of `owner` (a protected constructor needs the caller's package, a private one the caller's class). A callee with no record or no model gives `UNKNOWN_EXTERNAL:<callee id>` (7.1). The call needs no `check.nonnull`: its receiver is an object that a `new` made or `this` (V-NN-1 does not ask for one).
- *A constructor of a platform class* that is not one of the above (`java/util/ArrayList.<init>()V`, `java/lang/Object.<init>` with a receiver that is not `this`): `UNKNOWN_EXTERNAL:<callee id>` (7.1).
- *Early stores (M12).* For every object class `C` of the run's class files, over every constructor of `C` in its class file, lifted or not, refused or not, a constructor *stores early* when its code holds a `putfield` whose field reference names `C` and a field of array or class type, on any receiver, and an `invokespecial` of `C.<init>`, on any receiver, in any order, reachable or not: a predicate over the instructions alone, no analysis, defined on every constructor of the class file. When a constructor of `C` stores early, every constructor of `C` in the run gets the reason `CTOR_EARLY_STORE:<id>`, `<id>` the storing constructor's id (2.2), `detail` required, `at` absent, one per storing constructor (the reasons a set, V-RSN-2's order; section 7, step 4). Why: JVMS §4.10.1.9 permits only `C`'s own `<init>` methods to store into an uninitialized `this`, only into fields `C` declares, so every early store is such a `putfield` and every `this(…)` such an `invokespecial`, whatever local or stack entry carries `this`. Thus every JVM entry of an accepted constructor holds a receiver whose fields of array or class type are `null`: `new`, a `this(…)` from a constructor of `C` that stores no reference early, and no `super(…)` into an accepted constructor in A (`docs/notes/m12-t1.md` section 6).
- *The meaning.* The `new` and the constructor's call make the object together: the object that `R` names after the call is the built one, and the constructor is a method like another (its record has `this` and returns `V`). `docs/naming.md` says how the model of a constructor starts from a default-initialised object and returns it (`docs/promise/same-behavior.md` 3.4).

**L34. Instance calls and dispatch** (M4). `invokevirtual`, `invokeinterface` and `invokespecial` (other than `<init>`) pop the arguments, the last first, and the receiver `R`. The lifter writes `check.nonnull(r)` and then the call, in the form of L19's *Translation* (the statement `call`, or `assign(t, call)` for a result that is used, or the statement for a result that the next `pop` drops), with `args` the receiver and then the arguments, and `dispatch`. `R` is a `load` of a local; a null entry gets a temporary of type `L<owner>;` first (L22). The statements have the `line` of the instruction.
- *The callee and `dispatch`.* Let `owner.name desc` be the instruction. Every step reads the class files of the run (2.6): those of every analysed class, whether or not an earlier step of this call needed them, and, for a platform class, the JDK's. So the selections of step 2 range over every analysed class of the class path, whatever the entries and the closure.
  1. *`invokespecial`.* The method is the one that JVMS §6.5 `invokespecial` selects: the class that the instruction names, or, for `super.m()` in a class with `ACC_SUPER` (every class file javac, ECJ and kotlinc write), the direct superclass of the caller's class, and then the first method of that name and descriptor up the superclass chain. `dispatch` is `exact`.
  2. *`invokevirtual` and `invokeinterface`.* Resolution (JVMS §5.4.3.3, §5.4.3.4) finds a method `m` starting at `owner`. If `m` is private, or final, or `owner` is a final class, the call runs `m` on every execution: `target` is `m` and `dispatch` is `exact`. Otherwise the call runs the method that selection (JVMS §5.4.6) picks for the receiver's class, which can be `owner` or any subclass of it (for an interface, any class that implements it, directly or through a superclass or superinterface). The lifter computes the selection for every concrete analysed class that is `owner` or a subclass of it, directly or not (for an interface: that implements it, directly or through a superclass or superinterface), among the class files of the run. If such a class, or any superclass or superinterface of one, directly or not, cannot be written (2.6), whether or not the selection reads that class, the instruction is refused: `UNRESOLVED_DISPATCH` (section 7, step 4); the lifter does not leave that class out of the selections. Otherwise, if the selections give exactly one method, `target` is it and `dispatch` is `cha`. If they give none, or more than one, the instruction has no single target and the method is refused with `UNRESOLVED_DISPATCH` at the instruction (section 7, step 4).
  3. *A platform callee.* If `m`, or the method that selection picks, is declared by a platform class, the callee has no record: `UNKNOWN_EXTERNAL:<callee id>` (7.1), unless L37 or L39 decides the instruction.
- *Linking.* L19's strict form: (a) the instruction is an `InterfaceMethodref` exactly when `owner` is an interface; (b) `owner` is accessible to the caller's class; (c) the resolved method is `public`, or `protected` or package in the caller's package, or `private` in the caller's own class, and it is not `static` and has code; (d) the narrow arguments are in range (3.2.3). For `invokeinterface` there is one more: (e) the receiver's type at the instruction is an object class `c` such that `c`, or one of its superclasses, implements `owner`, directly or through superinterfaces. The verifier treats an interface type like `Object` (JVMS §4.10.1.2), so a class that verifies can pass an object that does not implement `owner`, and the JVM then throws `IncompatibleClassChangeError` at the call; (e) is what shows that it cannot. A call that is not linked has no model for this call: `UNKNOWN_EXTERNAL:<callee id>`.
- *`target` is never abstract:* selection gives methods with code, and a call that no concrete class implements has no selection (`UNRESOLVED_DISPATCH`).
- *`closed_world`.* `cha` is right only when no class outside the analysed classes overrides or implements the method (section 4, "Faithful"). The checker lists the word for a method that has such a call (`docs/ownership.md`).
- *Why it is sound.* `exact` holds because JVMS §5.4.6 selects the resolved method when it is private or final, and the class of the receiver is the named class when that is final. `cha` holds, on the executions that satisfy `closed_world`, for a receiver that is an object of an analysed class whose selection step 2 computed: that selection gave `target`, and the receiver's class is a subclass of `owner` by the verifier (for a class) or by (e) (for an interface).
- *The reach of that argument.* `closed_world` does not make every class that can be the receiver's an analysed class. For a call that class-hierarchy analysis resolved, it excludes a receiver whose class or whose superclasses or superinterfaces include a class outside the analysed classes only when that class overrides or implements the target (`docs/promise/assumptions.md` section 2, case 1). Two receivers of a class outside the analysed classes slip through:
  - *G1:* a class outside that overrides nothing and inherits an override from an abstract analysed class, or a default method from an analysed interface, whose selection step 2 does not compute (step 2 computes the selections of concrete classes);
  - *G2:* a class outside that extends an abstract owner and overrides the resolved method `owner.m`, not the target, which a concrete analysed subclass of the owner declares.

  Neither can happen while the checker takes as types only final classes and leaf classes (`docs/ownership.md` section 3). A receiver whose declared type is one of them is an object of that class itself: a final class has no subclass, and a leaf class has none that the activation meets (`closed_world`, case 2). That class is an analysed class whose selection step 2 computed, and which is `owner` or a subclass of it (the verifier, or (e)). So the argument holds in M4, and M4 changes nothing in the analysis. A milestone that takes as a type a class that has analysed subclasses (a sealed class whose cases are abstract or open, say) repairs step 2 first, or a promise round makes the word exclude both receivers (`plan/M6.md`, "Carried from M4-T16a").

**L35. Exceptions** (M4). An exception has no IR value: it is its class (D11), and it exists in the lifter as an *exception entry* of the abstract stack, which is neither an expression nor a type.
- *`new E`.* For a modeled exception class `E` (2.6) the lifter pushes the exception entry `Exn(E)`, *uninitialized*; `dup` and the other stack instructions copy it. It writes no statement. `E` must load and link as L31 requires, even when the entry is dropped before or after its constructor; otherwise the instruction is `UNSUPPORTED_INSN:new`.
- *The constructor.* `invokespecial E.<init>desc`, the receiver an uninitialized `Exn(E)`, initializes it (every copy of it on the stack) when the constructor is *modeled*: `desc` is `()V` or `(Ljava/lang/String;)V`, the class `E` is modeled, and the constructor is *linked* as L33 says for the constructor of an object class: the instruction names a `Methodref` (L19 (a): `E` is a class, so an `InterfaceMethodref` is an `IncompatibleClassChangeError`), `E` declares the constructor (a predefined class declares both, public), `E` is accessible to the caller, and so is the constructor (public; protected or package-private with `E` in the caller's package; private with `E` the caller's own class). The JVM throws `NoSuchMethodError` for an `<init>` that the class named does not declare (resolution finds a superclass's, JVMS §6.5 `invokespecial`) and `IllegalAccessError` for one that the caller cannot call (§5.4.4). The popped argument, a text entry (L29), a null entry (L22: `(String) null`, or a local that holds only `null`) or none, is dropped: an exception has no message and no field (D11), and a null message is a message that no model shows. A constructor whose descriptor is another, whose class is not modeled, that the class does not declare or that the caller cannot call, is `UNKNOWN_EXTERNAL:<callee id>` (7.1: the callee has no model), and the entry stays uninitialized.
- *Trivial constructors.* An analysed throwable class has trivial constructors when every constructor `E.<init>` that it declares has the descriptor `()V` or `(Ljava/lang/String;)V` and has the code, up to labels, line numbers and frames, `aload_0`; then `aload_1` when the descriptor has the `String`, or an `ldc` of a `String`, or nothing; then one `invokespecial` of a constructor of the direct superclass `S` with the descriptor `()V` or `(Ljava/lang/String;)V` according to what was pushed; then `return`. `S` is predefined, or an analysed class that can be written and has trivial constructors too. Such a constructor reads and writes no field, calls nothing but the constructor of its superclass, and has no branch, so it terminates and has no effect except the exception's own state; a class whose superclass chain reaches a predefined class through analysed classes with trivial constructors is a modeled exception class (2.6), if its chain is also *clean*. Two things are not in the shape of a constructor and run user code or throw a linkage error in a `new E`. (a) Every constructor of `java.lang.Throwable` (`Throwable()` and `Throwable(String)`, JDK 21; the constructors of the other eleven predefined classes only call their superclass's) calls `fillInStackTrace()Ljava/lang/Throwable;` on the new object, so an analysed class of the chain that declares that method, of any access, makes the class not modeled. (b) The constructor of `E` calls a constructor of `S`: `S` must declare it and it must not be private (a protected one is called by the subclass, a package-private one from `S`'s package), `S` must be accessible to `E`, `S` must be neither final nor an interface, and the instruction must name a `Methodref` (L19 (a)), or the JVM throws `NoSuchMethodError`, `IllegalAccessError` or `IncompatibleClassChangeError` when it loads or runs `E`.
- *`athrow`.* An initialized exception entry `Exn(E)` is popped and the lifter writes the statement `throw` with `class` `E` (the binary name), with the `line` of the instruction. The block ends with the terminator `exit` (13.1). An `athrow` of any other operand (a parameter, a local, a field, a call's result, a null entry) is refused: `UNSUPPORTED_INSN:athrow` (a type row, section 7).
- *`pop`* drops an exception entry (`new E(…);` as a statement): no statement. Any other use of an exception entry (an `astore`, an argument, a `putfield`, an `areturn`), and an exception entry at the start or the end of a block (the stack of L15 has no such entry), is refused: `UNSUPPORTED_INSN:<mnemonic>` of the instruction that uses it (a type row).
- *Why it is sound.* The only thing an exception shows is its class (`docs/promise/same-behavior.md` 2). The statement `throw` ends the method with that class, as the `athrow` does when the operand is a fresh object of the class whose constructor has no effect, which the definition of *trivial* ensures. The arguments of the constructor were evaluated by earlier statements, and a dropped pure entry has no effect (L2).
- *`Error`.* No class that has `java.lang.Error` among its superclasses is modeled (2.6), so no model throws one: an analysed one that can be written is refused by L31 (`UNSUPPORTED_TYPE`), and a platform one, `AssertionError` and `StackOverflowError` included, and one that cannot be written, by L31 (`UNSUPPORTED_INSN:new`).

**L36. `checkcast`** (M4; decision "M4-plan", item 5a). `checkcast T` pops an entry `X` and pushes it back. The lifter writes no statement when the cast *cannot throw*, which it decides from the analysis' type of `X` (L30) by JVMS §6.5 `checkcast`: `X` is `null` (a null entry passes any cast), or its type is assignable to `T` as the JVMS says. For a class type `c` that is: `T` is `c`, or a superclass of `c`, or an interface that `c` or one of its superclasses implements, directly or through superinterfaces, in the class files of the run (a class that the run did not read gives no answer, and the cast is refused). For an array type, `T` is that type, or `java/lang/Object`, `java/lang/Cloneable` or `java/io/Serializable`, or an array of references whose element type is a supertype of the element type of `X` (an array of arrays is an array of `Object`: kotlinc writes `checkcast [Ljava/lang/Object;` over an `int[][]` before an `arraylength`, decision "M3-S2", item 9). The verifier checks the class of every value that the analysis types with a class, and nothing of one that it types with an interface (JVMS §4.10.1.2: it takes the object for an `Object`; assumption A12), so a field, a parameter or an array element of an interface type can hold an object of any class, and the cast of such an `X` can fail: when the analysis' type of `X` is an interface (an object class of kind `interface`), or an array whose innermost element type is an interface, only a cast to `java/lang/Object` cannot throw (and, for an array, a cast to `java/lang/Cloneable`, to `java/io/Serializable` or to an array of `Object`), not even a cast to the type of `X` itself or to a superinterface of it. For an object the cast also needs the class `T` (for an array type, its element class) to be accessible to the caller, public or in the caller's package: the JVM resolves `T` before it compares (JVMS §5.4.3.1; §6.5 `checkcast` lists the linking exceptions first) and throws `IllegalAccessError` for another; a `null` is not resolved and passes any cast. The entry stays as it is, with the type that the analysis gave it (which is at least as precise as `T`: the cast keeps the object, and the later instructions are lifted by the type of `X`). Every other `checkcast` is refused: `UNSUPPORTED_INSN:checkcast` (a type row, section 7). `instanceof` is refused as before (`UNSUPPORTED_INSN:instanceof`): PLAN §3.1 lifts it for closed hierarchies in M6.

**L37. Identity: `if_acmp<cond>` and the identity hashes** (M4; decision "M3-T1c-nullcmp", item 5). The model has no identity: a Lean value has none, and two references that name one object differ from two that name equal ones only through writes (section 4).
- *`if_acmpeq` and `if_acmpne`* pop `b` and then `a`. When the analysis' type of `a` or of `b` is `null` (a null entry, L22), the instruction is `ifnull` or `ifnonnull` of the other operand `x`: `if_acmpeq` gives the condition `nullcmp(isnull, x)` and `if_acmpne` `nullcmp(notnull, x)`, and the block ends with `branch c T F` as L27 says (the flush, the operand and the `line` of L27). When both are `null`, `x` is a null entry, which gets the type `[I` as L27 gives it. When neither is `null`, the instruction compares the identity of two references, and the method is refused: `IDENTITY` at the instruction. The sorting reads the analysis' types, so it is asked at step 3 with the other type rows (section 7): a method that has a reason of step 1 or 2 shows that reason and not `IDENTITY`, and a method that has `IDENTITY` beside another type row shows both.
- *The identity hashes.* A call is refused with `IDENTITY` at the instruction (step 1) when it is an `invokestatic` of `java/lang/System.identityHashCode(Ljava/lang/Object;)I`, or an `invokevirtual`, `invokeinterface` or `invokespecial` whose resolved method is `java.lang.Object.hashCode()I` (resolution as L34 does it: over the class files of the run, and from the first platform class on over the JDK's, which finds `Object`'s method when no analysed class and no platform class below `Object` declares one). No `UNKNOWN_EXTERNAL` is reported for such a call: the reason is the identity.
- *Why.* The JVM's identity hash is the object's address, which no value of the model can have; `a == b` on two references can differ from the model's comparison of values (`docs/promise/same-behavior.md` 2: identity is never compared). A comparison with `null` is not a comparison of identity: it tests a value (PLAN §7).

**L38. Statics and extracted constants** (M5-T1a; task 1's fifth redesign in `plan/M5-tasks.md`, D1 to D5).

**L38.1. Which reads (D1).** For `getstatic owner.name:desc`, look only in the analysed class `owner` for a declared field with that name **and descriptor**. The reference must name the declaring class D itself. Link access by L19's strict form, (b) and (c), cited there, with F in place of the method; no nestmate and no superclass search. The decision reads only the reader and D, both loaded before the read (L12 and L38.4), and no attribute or supertype. The reader's parsed names and the names reflection receives agree with the pinned JVM's by 2.6, CF1 to CF4. D1 does not decide whether arbitrary attributes are valid: D4 asks the JVM to load D.

An unlinked read is `UNSUPPORTED_INSN:getstatic`; so is a read whose owner is not analysed (JDK or Kotlin standard library). A field found only through a superclass or superinterface is unlinked, even when the JVM would find it. This covers the reference that names a subclass the program's JVM cannot load. Protected access through another package and private nestmate access remain refused. **R6-N2's measured cost:** no such nestmate read occurs among the 10 reads on record, 125 in the tool's jars, or 1,500 in the Gradle cache. In the pinned JDK image at version 65, however, excluding nestmates refuses 10 of 143 reads of tables in the form, nine through a nested holder and one with D as host. This is coverage information for a later widening with its own design (C1 or M7), not evidence that modern javac never writes such reads (`docs/reviews/M5-T1a.md`, round 6).

**L38.2. Class and field (D2).** D is a class, not an interface, directly extends `java/lang/Object`, and declares **no superinterface**. F has `ACC_STATIC` and `ACC_FINAL` and a type of 2.7. A linked field that is not static or final is `MUTABLE_STATIC`; `F`, `D` or an array with either leaf is `FLOAT:<descriptor>`, as at L32; another unsupported type is `UNSUPPORTED_TYPE:<descriptor>`. A class outside these class clauses is `CLINIT_SIDE_EFFECT`.

No method of D whose name is not `<clinit>` may hold `putstatic` with F's name and descriptor, **whatever owner that instruction names**, reachable or not. Otherwise reads of F are `MUTABLE_STATIC`. At versions below 53 a final field can be written by another method of D; from 53 the JVM itself restricts it to the initializer. At every version `putstatic` from another class and `REF_putStatic` handles cannot write F. The scan covers bytecode `putstatic`; reflection, JNI, agents and other writers outside the activation are the approved promise's `extracted_constants`, parts 1 and 3. Such code inside the activation has no model. The scan does not claim to discover those writers (R2-N1).

**L38.3. The initializer grammar (D3).** Inspect **every method named `<clinit>`**, regardless of descriptor, flags or class-file version. No initializer means no method of that name. Every such method has code, no exception handler, and every branch target is strictly after its branch. All instructions, reachable or not, must be in this closed list:

- `iconst_*`, `lconst_*`, `bipush`, `sipush`; `ldc`/`ldc_w` only of `CONSTANT_Integer`, `ldc2_w` only of `CONSTANT_Long`, by the raw pool tag;
- `iload lload aload istore lstore astore`, their short forms, and `iinc`, **without `wide`**;
- `pop pop2 dup dup_x1 dup_x2 dup2 dup2_x1 dup2_x2 swap`;
- the `int` and `long` arithmetic, bitwise and shift instructions of section 6's table, `lcmp`, `i2l l2i i2b i2c i2s`;
- `if*`, `goto` (including its `goto_w` encoding), `tableswitch`, `lookupswitch`, with all targets forward;
- `iaload laload baload caload saload iastore lastore bastore castore sastore` for the primitive components of 2.7; `aaload` and `aastore` for array components of its nested array types; `arraylength` for every array type of 2.7;
- `newarray` of those primitives; `anewarray` and `multianewarray` only of an array type of 2.7;
- `getstatic` and `putstatic` whose reference names D and a field D declares static final of a type of 2.7;
- `return`.

`if*` here includes the conditional branch mnemonics, including reference and null branches: execution is the JVM's, and identity can influence the value computed from D's bytes. Ordinary lifted code still follows L37. Every other opcode is outside, except in the companion production below: in particular no `nop`, `wide`, call, `new`, `athrow`, `aconst_null`, monitor, cast, `instanceof`, floating-point instruction, or `ldc` of a String, class, or dynamic constant. ASM's normalized instruction stream alone cannot decide `wide` or the pool tag: read the raw encoding too. Labels, lines and frames are not opcodes.

For an allocation with k counts, the k instructions immediately before it are integer constant pushes (the integer forms above). Neither the allocation nor any of those pushes except the first is a branch target. Counts are non-negative. k is 1 for `newarray`/`anewarray`, and the dimensions operand for `multianewarray`, which may allocate fewer than the type's dimensions. Its element count is exactly `c1 + c1*c2 + … + c1*…*ck`; a zero count makes all later products zero. Sum these counts over **all** allocation instructions of each initializer, exactly as natural numbers, with no machine overflow. The sum must be at most **N = 1024**. Acyclic control flow makes each instruction run at most once; zero-length array headers are bounded by the number of allocation instructions plus N. The memory bound is D's bytes and N, not the lifter's heap size. Partial allocation may pass this grammar and then fail the non-null value walk.

**The companion production (M6, KD2).** The list gains exactly one production:

`new C; dup; aconst_null; invokespecial C.<init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V; putstatic D.f:LC;`

- C is any class name other than D; f is any field D declares `ACC_STATIC` and `ACC_FINAL` with descriptor `LC;`. The conditions never test the spelling `Companion`, `Factory` or a suffix of C's name.
- These five instructions are consecutive, ignoring labels, lines and frames, and none except `new C` is a branch target. There is at most one occurrence among all D's methods named `<clinit>`, reachable or not. A second occurrence is outside the grammar. Thus C, when present, is a function of D's bytes.
- C is an analysed class. Its bytes are the unit's indexed bytes for that name under 2.6 and CF1 to CF4, with the same duplicate and multi-release rules as D's; extraction performs no new class-path lookup. C is `ACC_FINAL`, is not an interface, directly extends `java/lang/Object`, and declares no superinterface, no field (static or instance) and no method named `<clinit>`.
- C has exactly two methods named `<init>`. The `()V` constructor's code is `aload_0; invokespecial java/lang/Object.<init>()V; return`. The `(Lkotlin/jvm/internal/DefaultConstructorMarker;)V` constructor's code is `aload_0; invokespecial C.<init>()V; return`. Neither has an exception handler. The loads of local 0 include short and `wide` encodings; the raw instructions and referenced names and descriptors are read as for D's initializer. This grammar imposes no further access or synthetic flag on those constructors: defining and running them must succeed under L38.4.
- C's other methods are not grammar productions. The JVM verifies them when it links C, under the loader of L38.4. Their calls are never run by the production. In particular the closed marker constructor is justified here by its bytes, not by the checker's judgement of it as a lifted callee.
- All remaining instructions of the initializer obey the original list and the original array count bound. `new`, `aconst_null` and any invocation remain outside the list everywhere else. Its other `getstatic` and `putstatic` instructions still name only D's fields of 2.7's types, so none reads or writes f. The one fieldless object contributes one bounded allocation beyond the arrays counted by N; it does not increase N.

An object whose production names D itself, an interface's companion, and a C with a superinterface fail these clauses. This takes the ordinary and named companions whose bytes meet the clauses, without taking Kotlin `object` state. A read of f in lifted code, including a companion getter call through it or an `@JvmStatic` wrapper, remains `UNSUPPORTED_TYPE:LC;` under L38.2: the grammar's object is no extracted object constant. PLAN §7's summary "calls only modeled methods" is implemented here by this closed code in addition to D3's call-free instructions; it does not ask for an accepted manifest for C's constructors or for an initializer.

A failure of any grammar clause, including the clauses on C, or the count bound is `CLINIT_SIDE_EFFECT` at reads of D's constants. The initializer runs only for extraction, and has no modeled IR body. `putstatic` in an ordinary requested `<clinit>` remains `UNSUPPORTED_INSN:putstatic`; a `putstatic` in any other requested method remains `MUTABLE_STATIC`. This grammar is the special reader for extraction, not a relaxation of L26's ordinary array-allocation rules.

**L38.4. Extraction beside L12 (D4).** Let N(D) be D alone when the initializer has no companion production, and D and that production's C otherwise. Before defining either, refuse **major version 50, every minor version**, in any class of N(D), with `VERIFIER_CHOICE`, before reading the shared JVM measurement. Below major 50 the verifier is by type inference; from 51 it is by type checking. JVMS 4.10.1 permits fail-over only at **50.0**. At 50.1 and above the pinned JVM's fail-over is a leniency, not a permitted choice (R6-N1, `Fm50W1`). Standing condition 1 carries neither divergence, so the refusal covers the whole major version, C included. A C at 50 is refused even when its frames let it link; at 51 a missing required frame instead gives the JVM's `VerifyError` (`CLINIT_SIDE_EFFECT`); at 49 inference is permitted. L12's class row, L31 and L32 use the same version cause (M5-T1-f1).

For each candidate declaring class, use a fresh loader with the platform loader as parent. It defines **only the classes of N(D)**, from their indexed bytes. Define D first; define C, if present, when the JVM first asks this loader for C's name, whether during D's verification or at `new C`. Each is defined once. **For a name in N(D), return its already defined class or define it from these bytes before any delegation; for every other name, delegate to the pinned platform or fail.** Merely overriding `ClassLoader.findClass` does not implement this rule: its inherited `loadClass` delegates first. The loader defines no third class and reads none from the run's class path at extraction. For two declaring classes naming the same C, each batch has its own fresh definition of C.

Start a fresh thread per declaring-class batch with **8 MiB stack**, initialize D and read all the fields in 2.7's batch in key order there, and wait without a clock limit. Never reuse the loader or the caller's thread. Check L12's verifier measurements before first use. Linking verifies all methods of D and C; another unit class required by either verifier is unavailable here and linking fails. The JVM's or JDK's answer that defining, linking, initializing or reading D or C failed is `CLINIT_SIDE_EFFECT` at all otherwise eligible reads of D's constants, including a `LinkageError` such as `ClassFormatError` during definition or a `SecurityException` from a prohibited `java.*` definition; an exception of the tool's own code there is a tool failure (A6). A failed getter for any field in the fixed batch refuses the batch too: no read is accepted on a partially inspected batch. The VM-failure rule below takes precedence.

Which types verification asks for depends on the bytes and version of both classes: a type-inference merge can load both types (`OldMerge`, refused; `OldMergeJdk`, extracted); the type checker can check against a frame without loading them (`NewMerge`, extracted). A C's catch type or `athrow` operand can require loading a unit exception against `Throwable` (`K19`, `K23` of `review/M6-T3a`): this fails, while a platform exception (`K22`, `K24`) is delegated and can succeed. The same set's kotlinc factories have `checkcast`s before the merge or `areturn` checks, so their unit result classes need not load (`K17`, `K18`, `K20`, `K21`, measured at 49 and 51); removing `K20`'s return cast makes verification require an unavailable class and refuses extraction. These are coverage limits, never permission to define more classes. Every refusal here depends on the bytes of N(D) and the pinned JDK alone.

Resolve a getter by **name and descriptor**, `MethodHandles.privateLookupIn(D, lookup).findStaticGetter(D, name, descriptorClass)`, then invoke it. Never enumerate fields, constructors or methods of D or C by reflection, with `getDeclaredFields`, `getDeclaredConstructors`, `getDeclaredMethods` or their public enumeration forms, and never use `getDeclaredField(name)`: other members' class-path types must not be loaded. Primitive and primitive-array descriptor classes load no program class. Read errors, including `NoSuchFieldException` for an unusual legal JVM field name, are `CLINIT_SIDE_EFFECT`. The grammar and loader make the path and work functions of the bytes of N(D) and the pinned platform, not of other classes in the unit. A class in a JDK-module package that the program's JVM cannot load is standing condition 1's resolution condition; it does not authorize reading arbitrary unloaded classes for an access decision. For example, N(D) can answer a C named `jdk/internal/misc/Unsafe` from the unit's bytes, whereas a delegating application loader can fail to run that initializer: that execution does not satisfy the existing resolution and `clinit_ok` conditions.

A `VirtualMachineError`, including an `OutOfMemoryError`, `StackOverflowError` or `InternalError`, at any point in loading, initialization, reading or walking is **tool failure**, with the reading method's id and no verdict, never a reason code. Unwrap reflective/thread wrappers before deciding this. The thread bounds the maximum frames of D and C, the grammar bounds allocations, and the loader of N(D) bounds linking; a remaining VM failure is a host/tool failure. Interrupted waiting is also tool failure; it is not an extraction timeout or a refusal.

**Measurements before first constant use.** Extract a generated class with `max_locals = max_stack = 65535` on the same 8 MiB thread, and read L12's shared measurement, including the JVM input arguments from `RuntimeMXBean.getInputArguments()`. A failure makes every constant-reading method a tool failure. The launcher measurements and permitted options are recorded in `docs/notes/m5-t1a-text.md`; the closed list is:

- exact `-XX:TieredStopAtLevel=1`, `-XX:+UseSerialGC`, `-XX:-UsePerfData`, `-Xint`, `-ea`, `-enableassertions`, `-da`, `-disableassertions`;
- `-Xmx`, `-Xms`, `-Xss` followed by a positive decimal quantity and optional `k K m M g G`; `-XX:ActiveProcessorCount=` followed by a positive decimal integer;
- `-D` followed by exactly one of `achates.spec`, `achates.lift.reviewed`, `achates.lift.reviewed.m2`, `org.gradle.internal.worker.tmpdir`, `achates.lean.dir`, `achates.emit.m2`, `achates.structure.reviewed.m2`, `achates.structure.reviewed.m3`, `achates.repo`, `achates.ownership`, `achates.emit.reserved`, `achates.golden.ir`, `inputs`, `steps`, then `=` and its value;
- `-Dachates.emit.regenerate=false` or `-Dachates.emit.regenerate=true`;
- exact `-Dfile.encoding=UTF-8`, `-Duser.country=US`, `-Duser.language=en`, and `-Duser.variant` or `-Duser.variant=`.
- exact `-Xlog:class+load=info:file=` P `:uptime,level,tags:filecount=0`, where P is `/` followed by one or more ASCII letters, digits, `.`, `_`, `-`, `/`, or two-character `%p` sequences. No other character or `%` sequence is permitted.

Every argument must fit one of these forms. The list is closed. A form is added only by a trusted change that shows it changes none of (a) which bytes are verified or whether they are verified, (b) which names the image has or how a name loads, (c) what the JDK's code does, or (d) what the lifter's code does, with a review round. A harness's own setting never needs a new form.

A harness running code in the tool's JVM passes its own setting by a program argument after the main class, an environment variable whose name begins `ACHATES_`, or a file at a path the harness fixes. None is a JVM argument. `JAVA_TOOL_OPTIONS`, `_JAVA_OPTIONS` and `JDK_JAVA_OPTIONS` supply JVM arguments whose contents appear in `getInputArguments` and are judged by the list; they are not harness channels. A JVM that lifts starts with `java -cp` on compiled classes, never with the source-file launcher (`java File.java`), which adds `--add-modules=ALL-DEFAULT`.

The lifter's code reads no system property, no environment variable and no JVM argument, except L12's canary and G0's measurement. Each library on its main runtime class path reads only fixed names of its own: `jackson-core` reads `com.fasterxml.jackson.core.util.BufferRecyclers.trackReusableBuffers` and `line.separator`. The pinned image names no `achates` property or `ACHATES_` variable. These are rules of the text, supported by the measurement in `docs/notes/m5-t1-f1-jvmargs.md`, section 3. A trusted change that adds such a read says in the text why the read cannot see a harness channel; otherwise the reviewer refuses the change. At a JDK pin change, run parts A and C of the note's scan again; at a change of `frontend/lift`'s dependencies, run part B again. The names already in the list stay; a trusted change may drop a name that no launcher passes any more.

This permits neither a general `-D` property nor a general `-XX` option. Argument files are read by their **expanded contents** in `getInputArguments`, as round 4 measured for both `@argfile` and `-XX:VMOptionsFile`. Thus a system class loader, security manager or file-system provider property fails the list even through an options file. Agents of every form, boot-class-path additions, module and patch options, and a flags file also fail it. The pinned JDK, its files, `LD_PRELOAD`, a later agent attachment from the host, and executable-jar launcher agents are the host's trusted JVM (soundness.md 6.1); the CLI does not launch via `-jar`. No new promise word is added.

**Showing for the class-loading trace form** (decision "M5-T10b, F5"; `docs/notes/m5-t10b-f5.md`, section 5; source reading `docs/notes/m5-t10b-f5-hotspot.md`). The form sets no VM flag and no system property, as measured against plain runs. In the CLI's JVM, only G0's and D4's check reads the JVM's arguments; the image's and install's other readers are outside that execution or inspect a different option which this form cannot contain. At the pinned JDK, HotSpot's `class+load` sites at `info` only format and write their line from existing metadata: they load no class, ask no loader, call no Java code and change no verification or loading path. The tag set has no wildcard and enables neither its `debug` sites nor any larger tag set. With the reducer's temporary log file as the target, the CLI's stdout and stderr are as in a plain run. Thus the form changes none of which bytes are verified or whether, which names the image has or how a name loads, what the JDK's code does for the lift, or what the lifter does, apart from admitting this observation at the argument check. Logging's resource use can still stop a run; L38.4's VM-failure rule makes that a tool failure, never a verdict. Other tags, levels, outputs, decorators, output options and paths remain outside this exact form.

The read and companion production execute code only in D, C when present, and `Object`; loads needed to verify either class are confined by the loader above. Besides resolution and access, `getstatic` checks F is static (L38.2). Initialization sets scalar `ConstantValue` fields, initializes `Object`, and asks the defining loader about assertions (JVMS 5.5, step 8). That query runs JDK code which a program loader cannot override, and the grammar has no call that observes the answer. C, when present, has no initializer or superinterface: its initialization executes none of its own code and initializes no interface (JVMS 5.5, step 7), and its assertion query has the same property. D and C have one defining loader, so resolving the marker constructor from D imposes no constraint between different loaders on its marker type (JVMS 5.3.4, 5.4.3.3). Type checking accepts `null` for that reference type without loading its class (4.10.1.2); the set's loader row b runs the production with no standard-library class visible. A JVM that did require the marker class would fail the load, with no value extracted. Whether the pinned JVM actually makes the query was **not measured** (round 6's correction, `c21d594f`). These steps do not open another class-loading path.

**L38.5. Value and refusal order (D5).** Check the requested field key's names by 2.7 before reflection; a name the IR cannot write is `CLINIT_SIDE_EFFECT`. Other fields in the fixed batch are still read and walked even when their names cannot be written in a record. Walk the **value itself** by identity, not just its elements (2.7). A scalar is recorded at its descriptor width; arrays and all reference elements must be non-null and of the allowed exact types. Null is `NULL_ELEMENTS`, repeated array identity is `CLINIT_SIDE_EFFECT`; 2.7 defines the complete walk and attribution when both occur. Record only successful constants, then prune those that no lifted method reads; `Consts.lean` uses the record alone. The walk is iterative and bounded by allocated arrays and elements, even for a 255-dimensional shared graph.

For each `getstatic`, first decide L38.1 (unlinked or non-analysed: `UNSUPPORTED_INSN:getstatic`); then L38.2 (static/final, descriptor, class clauses, and writer scan, in that order); then the names, the grammar (including the unique production and every clause on C), major versions of all N(D), extraction and walk. The version checks precede definition of either class and the shared measurement; C is not defined to decide a grammar or version clause. A failed stage gives its stated reason and later stages are not run for that read. These stages do not suppress independent reasons of the requested method under section 7. `CLINIT_SIDE_EFFECT` and `NULL_ELEMENTS` have no `detail`; `FLOAT` and `UNSUPPORTED_TYPE` have their descriptors and the other codes keep section 7's details. The version refusal is `VERIFIER_CHOICE`; the name and sharing refusals remain `CLINIT_SIDE_EFFECT`. Both are cautious rules with evidence `none` (fixture-format.md 6.1). All extraction reasons carry the **getstatic's** offset and line, not the initializer's. Tool failures stop the run instead of giving a refused record.

**Writes through statics.** `STATIC_ARRAY_WRITE` is reported at each array store (`iastore`, `lastore`, `bastore`, `castore`, `sastore`, `aastore`) and each `putfield` whose array or object operand *derives from a static*, at that instruction. Whether a value derives from a static is a forward flow on the bytecode of the method, over the reachable instructions, and reads no type: a value derives from a static when it is the value of a `getstatic` of a field whose descriptor is an array or a class; a value that an `aload`, `dup`, `dup_x1`, `dup_x2`, `dup2`, `dup2_x1`, `dup2_x2`, `swap` or `checkcast` copies derives when what it copies does, and so does a slot that an `astore` stored it in; the value of an `aaload` derives when the array does, and that of a `getfield` of an array or class field when the object does; nothing else derives (`aconst_null`, `new`, `newarray`, `ldc`, the result of a call); and at a join a slot or an entry derives when it does on one of the paths. A write through a static that goes through a call is the checker's: every callee-summary write through a constant-derived actual argument is `STATIC_ARRAY_WRITE` at that call (ownership.md 6). With lifted constants, the checker also enforces the direct-store rule on the IR's S(F) paths even if this bytecode flow did not find it. This flow is no longer merely a reason beside a refused getstatic: no accepted method writes a static-derived tree, returns it, or stores its reference into another owned tree. The flow is a row of step 3 (section 7), asked after the analysis and its check, beside the type rows, for a method that steps 1 and 2 let through (M5-T2-f1, J6): a method that a reason of step 1 or step 2 refuses lists no `STATIC_ARRAY_WRITE`, and a failure of the flow is the tool's (L12).

**L39. Monitors, `invokedynamic` and records** (M4).
- `monitorenter`, `monitorexit` and a `synchronized` method are `MONITOR` as before (section 7), and the exception table that a `synchronized` block makes is `EXCEPTION_HANDLER`. `invokedynamic` is `INVOKEDYNAMIC`. `instanceof` is `UNSUPPORTED_INSN:instanceof`.
- A *record* (an object class whose `super` is `java.lang.Record`) is an object class like another: its constructor calls `Record.<init>()V`, which L33 takes as no step, and its accessors are methods like others. Its generated `equals`, `hashCode` and `toString` are `invokedynamic` methods (`java/lang/runtime/ObjectMethods`; JDK 21 javac and ECJ write them so). A call whose resolved method (L34) is a method of a record class that has an `invokedynamic` instruction in its code is refused with `INVOKEDYNAMIC` at the call instruction (step 1), and not with `UNKNOWN_EXTERNAL`: the call has no model because its callee is one of these (PLAN §3.2, §7). Such a callee, when it is a callee of the run, is refused as a method with the same code.

**L40. Default-argument markers (M6, KD3).** Before section 7's parameter type rows, recognise a marker method m from its class-file bytes, independently of metadata and of the `compiler` label:

- m is `ACC_SYNTHETIC` and has at least one descriptor parameter. It is either static, with a name ending in `$default` and last parameter `Ljava/lang/Object;`, or an instance `<init>` with last parameter `Lkotlin/jvm/internal/DefaultConstructorMarker;`.
- Let s be the JVM local slot of that last parameter. Start at 0 for a static method and at 1 for a constructor; each preceding `J` or `D` takes two slots, each other descriptor parameter one. Read all instructions, reachable or not, including their short and `wide` forms. No `iload`, `lload`, `fload`, `dload`, `aload`, `istore`, `lstore`, `fstore`, `dstore`, `astore`, `iinc` or `ret` names s. No `lload`, `dload`, `lstore` or `dstore` names s − 1. A two-slot store at s − 1 could be harmless, but is outside this closed form.

These are the instructions by which JVM code can read or write a local (JVMS 2.6.1 and 6.5); verification reads the marker's type, never its value. Hence changing only the marker's value changes no executed step or outcome of m. A method outside either clause is no marker method: every parameter and call is treated as before. In particular an open or interface member whose `$default` tests or forwards the last slot is outside the form. No general unused-parameter rule is introduced.

Lift m as an ordinary method, except that its last parameter has `kind: "marker"` (2.3), is left out of the signature type rows, contributes no class to 2.6's class set, and has no local or statement in the lifted body. Every other type, instruction, link, flow and closure rule still applies. The mask parameters are ordinary `I` parameters; their bit tests are ordinary `iand` and branches. A marker method that passes steps 1 to 3 can belong to `M*` (7.1), regardless of the checker rejecting its own manifest entry. A marker method that the lifter or structurer refuses has the ordinary refused record (2.4), not a partially lifted marker record.

For a call linked to a marker method, the instruction immediately before the invocation, ignoring labels, lines and frames, must be `aconst_null`, and the invocation must not be a branch target. Otherwise that call has no model: `UNKNOWN_EXTERNAL:<callee id>` in step 4 at the invocation's offset and line, even if the callee itself is lifted. An invocation at a handler's start is already refused by step 1's nonempty-exception-table row (`EXCEPTION_HANDLER`). This test is read from the caller's bytes and is additional to the ordinary link and closure tests of L19, L33 and L34. When it passes, consume the final null stack entry without a statement or temporary for that entry and write a `call` whose `args` omit only the marker (3.3, V-CALL-1). Preserve evaluation of every other argument, in its JVM order. The requirement protects the argument's evaluation: dropping a marker expression that reads an array could drop its exception even though m never inspects the resulting reference (section 4).

The one-parameter companion constructor is a marker method when it meets this form. It can be a lifted callee of an ordinary `new C; dup; aconst_null; invokespecial C.<init>(Marker)V` caller, subject to all the ordinary rules. In the initializer production, L38 instead runs its closed code directly and asks for no lifted verdict. The checker judges marker bodies with the marker absent, keeps their models in its callable closure when all other rules pass, and rejects their own entries with `UNSUPPORTED_TYPE:<marker descriptor>` without an offset or line (`docs/ownership.md` 5.1 and 8). Its callers have their own accepted entries and their own words; no word or registry input is invented for the marker.

**L41. The tool's JVM** (M5-T2-f1, J1 to J5 and J7). What the lifter writes is a function of the bytes it reads and of the pinned JVM. The resources and the state of the JVM that runs the tool (its stack, its heap, its compiler, the caller's depth, a clock) are not inputs.

- *One analysis thread per lift call (J1).* Each public entry of the lifter (`Lifter.methods`, `lift`, the `liftBlocks` and `liftDocument` overloads) runs its work on a new thread whose stack is S = 256 MiB, and waits for it with no time limit. An entry called on that thread runs where it is. On it run the reading of class files (2.6, CF1 to CF6), the index, steps 1 to 4 of section 7, the analyses and their check, the type rows and L38's flow, the translation, the structurer that `liftDocument` is given (which runs in place there, and on a thread of its own of the same size only when it is called outside a lift), 7.1, the class set and the document's validation. L12's links and L38.4's extraction start their own threads from it, as their rules say. The thread inherits no inheritable thread local. An interrupted wait for it is a failure of the tool: the run stops and writes no document.
- *Every recursion is bounded (J2).* Each recursion that can run on that thread (the lifter's, the structurer's, the validator's and the pinned ASM's) is bounded by a constant of the class-file format for one method or one class (the 65,535 bytes of a method's code, 255 array dimensions, L13's 64 levels, the two levels of attribute tables in a `Code` or `Record` attribute), by a check of the reader (CF5's N_J, CF6's N_D), or by a constant of the tool (the validator's 256 levels of JSON). A walk whose depth the class path or the run sets (a walk up a hierarchy, the calls of 7.1) is a work list. Nothing is decided by catching a `StackOverflowError`. `docs/notes/m5-t2-f1.md`, "J2's audit", lists each recursion with its bound and where it is entered.
- *The stack (J3).* For each of those bounds, an input at the bound completes on a stack of at most S/8 = 32 MiB under `-Xint`, under the default compiler after warm-up and under `-XX:TieredStopAtLevel=1`: the largest measured is under 11 MiB, the deepest nesting of `if`s that 65,535 bytes of code give, structured (`docs/notes/m5-t2-f1.md`, "J3: the stack"). S is reserved address space: only the pages the work touches are committed.
- *A `VirtualMachineError` is the tool's (J4).* A `StackOverflowError`, `OutOfMemoryError`, `InternalError` or `UnknownError`, on that thread or on a thread it starts, is found under whatever holds it (an `ExecutionException`, an `InvocationTargetException`, a joined thread's uncaught throwable, a cause). It stops the run with the method's id, or the run's, and no document. It is never a reason, never "no type", never `false`, and the work is never tried again on another thread or with another size. The failures that are the bytes' answer (an `AnalyzerException`, a `RuntimeException` of ASM's checks, an `AssertionError` that ASM throws by `throw`) mean what L12 says, and no `assert` statement decides an outcome. The heap that one method's analyses hold is bounded by V_L below. The rest of the run's heap (the class path's index, the documents) grows with the run, so whether a run on a small heap ends with a document is the host's, and which document it writes is not. A JVM that a `VirtualMachineError` reached runs no further lift.
- *No clock (J5).* No outcome waits on time, and none is read from a clock.
- *The work and memory of a method's analyses (J7).* For a method that steps 1 and 2 let through, N is the number of nodes of its instruction list as the reader holds it (instructions, labels, line numbers, frames), L is max_locals + max_stack, and V(m) = (N + 1)(L + 1). Before its first analysis makes a frame, V(m) is at most **V_L = 2^25**. The analyses are L1's analysis with L36's question in it, its check against the StackMapTable, the type rows with their exception walk, and L38's flow; each keeps at most V(m) values of frames. From the start of step 3 the method has two counts:
  - **A**, at most **M_A = 2^30**: one per value that a frame makes, copies or merges (a frame operation counts the frame's size), one per instruction an analysis executes, and one per unit of a pass of steps 3 and 4 whose work is superlinear in N or L. These passes are L19(d)'s greatest fixpoint, of which each node it reads counts one, and the structurer's two dominator computations and its climbs up the loop forest, of which each predecessor read and each step up a tree counts one (13.2, 13.3).
  - **H**, at most **M_H = 2^24**: one per class that a walk over the class path visits for the analyses (the check's, L36's, the type rows'), as the walk is written. A memo makes the work smaller, never the count.

  A method whose V(m) passes V_L, or whose count passes its limit, is a failure of the tool at that point, with the method's id and the limit's name. It is never a reason: no code of section 7 says "the analysis would need more than the bound". The counts read no memo, cache, other method or order of the run, and the analyses are deterministic and start afresh for each method, so the same bytes and class path fail at the same point in every run that a `VirtualMachineError` does not end first. Left out, as their work is at most linear in N, in L or in V(m): steps 1 and 2 (the scan, the leaders, the call sites, the search), the translation, the rest of the structurer, and the validation. Left out too are the class path's questions asked once per instruction or per call site (L12's and L31's links, L19's and L32's resolutions, L34's CHA): each costs at most a walk over the index's classes, which is time on a large class path, never an outcome. `docs/notes/m5-t2-f1.md` ("J2's audit" and "J7 on record") states each pass's work and the counts measured on record and in real code.

### 6.1 Closed-tree lifting, delegates and narrowing (M6)

These are the hierarchy additions to L12, L30, L33, L34, L35 and L36. The older rules continue outside these additions; in particular an existing non-throwing M4 cast stays as L36 says. The validator's hierarchy rule is 2.6.1's table, and its checks are 10f. The checker, rather than the lifter, decides whether a record is an open type (ownership 3.1).

**L12's library source.** Link(E) for a library exception of 2.6.1 already takes its non-image name from World's bytes, from the pinned library's platform-marked class-path element (2.6, 7.1). It reads those bytes when needed, not at index time; the source and loader are the existing L12's. The linked class is the class that 2.6.1 judged. Without that element the new exception rule applies to nothing.

**L30's join.** Two class types of the same tree join at their nearest common node, unless one is the other or its ancestor, in which case that ancestor is the join. Null joins as before. Other reference joins keep L30's earlier behavior. This denotes the verifier's class assignability and causes ordinary flows to use the injection of ownership 3.1. Stack variables of L15 are reference locals for the analysis below.

**L33's delegation case (KS2.5).** An `invokespecial` of a node's `<init>` on `this` of a constructor writes no statement and no node, with its argument entries dropped as `pop` drops an entry, when the call is a *linked delegation call* and the constructor it names is a *delegation*. Evaluation of those arguments in the calling method keeps its earlier statements and their effects. Dropping the call is no license to drop argument evaluation.

A delegation's code, up to labels, lines and frames, is:

- `aload_0`;
- then pushes of the first three rows of section 6's table, or loads of its own parameters: `iconst_<i>`, `lconst_<l>`, `bipush`, `sipush`, and `ldc`, `ldc_w`, `ldc2_w` only of a `CONSTANT_Integer` or a `CONSTANT_Long`, by the **raw pool tag** as L38.3 reads it; `aconst_null`; `iload`, `lload`, `aload` of a parameter's slot other than 0;
- one `invokespecial` of an `<init>` on `this`, linked from the delegation's own class, naming `java/lang/Object.<init>()V` or a constructor that is again a delegation;
- `return`.

It has no exception table. The chain reaches `java/lang/Object.<init>()V` with no constructor twice. The parameter loads include their short and wide encodings as section 6's local row does. No other instruction is in the shape: in particular no branch, local store, field access or ordinary call, and no `ldc` of `CONSTANT_Dynamic`, even with descriptor `I` or `J`. A dynamic constant runs bootstrap resolution; a String, Class or MethodType constant also lies outside these pushes.

A *linked delegation call*, from the class C whose code makes it, meets all four conditions:

1. It names a `Methodref` (L19 (a)).
2. The class D it names **declares** `<init>` of the call's descriptor (`java/lang/Object` declares `()V`). D is C or its direct superclass, as the verifier requires for `<init>` on `this` (JVMS §4.10.1.9). A constructor found only in D's superclass is not declared by D and is refused.
3. D is accessible to C by L19 (b).
4. The constructor is accessible to C by L19 (c), or it is private, D differs from C and `Nest(C, D)` says yes.

This link is read for the variant's initial call and for **every call of the chain**, from its own calling class. It is not only a check of the variant against the root. A call of any other node constructor, or a delegation call that is not linked, is L33's `UNKNOWN_EXTERNAL:<callee id>` at the call site; it refuses the calling method, not the tree. The closure's step 4 does not demand a method model for an omitted delegation call: such a call is no IR `call`. A node constructor requested as an entry still has node-typed `this` and is rejected by ownership 3.1.

**Nest(C, D).** Ask the pinned JVM in a fresh loader of L12's Link, with the platform's names from the platform loader, class-path names from World's bytes, and Link's work bound. Load C and then D with `Class.forName(name, false, loader)` (no initializer); ask `C.getNestHost()` and then `D.getNestHost()`, in JVMS §5.4.4's order, current class first. Yes when the hosts are the same class, no when they differ. A `VirtualMachineError` among the causes, a load failure (the tree's Link already loaded both), or any other end stops the tool with the method's id. There is no fabricated refusal reason for such a stop. The memo is keyed by the ordered pair (C, D) with World's bytes and the pinned JDK; those are the outcome's inputs.

`getNestHost` is the pinned HotSpot's own nest-host determination; private-member access compares the same hosts. An unresolved host, a host in another run-time package or a host not listing the member makes the member its own host on this JDK. This rule reads no nest attribute as a substitute for that answer. A host can be an interface or a subclass; duplicate member entries can load; a host with both attributes cannot load; an array host is no host. A third outer host, outside the sealed tree, is allowed by this test (javac and ECJ's `Outer`). A `NestHost` is a symbolic reference of the member's run-time constant pool: standing condition 1 covers each host the program loads or tries to load in linking, before or during the activation, so its bytes are World's or the JDK's. A tool no where the program says yes refuses soundly. See [nestmates.md](notes/nestmates.md).

Only this delegation clause gains the nest test. All other L33 constructor links and L19/L34 method links keep their strict forms. Kotlinc's node constructors use the public synthetic marker constructor, not nest attributes. Those marker pushes and delegation constructors are in the shape; a default-argument mask branch or store is not.

**What the JVM can do at a dropped call (D1 to D12).** The variant call and its chain are omitted together. This is the approved table of KS2.5; its row identifiers name program checks, not document validator rules.

| # | What the JVM can do at a call of the chain, or between two | Rests on | Plant |
|---|---|---|---|
| D1 | `IncompatibleClassChangeError`: the instruction names an `InterfaceMethodref` (JVMS §5.4.3.4) | REFUSED by L19 (a) | L33's (M4) |
| D2 | `NoClassDefFoundError` or `IllegalAccessError` at the class D | HELD: D is C or C's direct superclass (the verifier, JVMS §4.10.1.9), which the loader resolved before it created C, and whose access JVMS §5.3.5 checked then. L19 (b) refuses any other | — |
| D3 | `NoSuchMethodError`: D declares no `<init>` of the descriptor | REFUSED: "D declares" | `L14d` |
| D4 | `IllegalAccessError` at the constructor: a private one from another class without a nest, a package-private one from another package | REFUSED by L19 (c) and the nest test, the JVM's own | `L14a`, `L14c` (refused); `L14b`, `JN`, `JM`, `Outer` (taken); `n01` to `n20` |
| D5 | a protected constructor of a superclass in another package, which the JVM allows | REFUSED by L19 (c) although the JVM runs it: coverage, not soundness. No compiler on record writes it in the unnamed module (N18) | `L14e` |
| D6 | an `<init>` that is static, final, synchronized, native, abstract or a bridge | HELD: HotSpot's format check refuses each at versions 61 and 65 (measured; JVMS §4.6), so the class does not load and KS1's Link fails. Strict, varargs and synthetic load and change nothing | r2, section 1 |
| D7 | a push or a load throws, or runs code | HELD: a push of section 6's first three rows and a load of a parameter throw nothing and run nothing (JVMS §6.5). Outside the list by the pool tag (N22): an `ldc` of a `String`, a `Class` or a `MethodType`, which resolves and loads; and a dynamically computed constant (`CONSTANT_Dynamic`, of any descriptor, `I` and `J` included), whose resolution runs its bootstrap method (JVMS §5.4.3.6) | `L18` (`BootstrapMethodError`) |
| D8 | the constructor writes, calls, branches or catches | REFUSED by the shape: no other instruction, no exception table | `P2`, `P6`, `J3` |
| D9 | the chain does not end | REFUSED: it reaches `Object.<init>()V` with no constructor twice | — |
| D10 | a class is initialized | HELD: `invokespecial` initializes nothing (JVMS §5.5). The variant's `new` initializes it and its superclasses (L31, `clinit_ok`) | — |
| D11 | a class of the chain does not verify | HELD: KS1's Link verified every class of the tree | — |
| D12 | `StackOverflowError`, or another `VirtualMachineError` | NOT CLAIMED: `no_stack_overflow`, `no_oom`, standing condition 3 | — |

The evidence called r2 is `docs/notes/m6-t4a-r2.md` section 1. By induction over the finite chain, a linked delegation reads only its constants and parameters, writes no field or local, finishes normally and changes nothing but initialization of `this`. The model's constructor already starts from the zero object, so D12 is the only remaining JVM outcome the model leaves out. This admits kotlinc's nested marker forms and javac/ECJ's `this(0)` and `this(x, 0L)`; it refuses an init call, a mask branch, javac's dead store, a field instruction and an unlinked constructor anywhere in the chain.

**L34's receiver class (KS6).** For a node-typed receiver the concrete classes below it are precisely its tree's variants, each linked by 2.6.1. Its JVM argument's table gives every receiver in A one of those classes; hence neither G1 nor G2 has a member there. Until promise v4 no call reaches a method declared on a node: its `this` is rejected, and a call resolving or selecting it is `UNKNOWN_EXTERNAL`, even on a variant receiver (`WA().g()` selecting `W.g`). A node-typed receiver resolves to a declaration on that node or above, so no such call is accepted in this first form. Variants' own methods keep the ordinary call rules. More than one target stays `UNRESOLVED_DISPATCH`; the one-target `dispOne` on a node is a verdict only after the boundary task.

**L35's library constructors (KS4).** Use 2.6.1's library-exception sentence and the existing L35 link and throw. Only `()V` and `(String)V` are modeled; a different descriptor is `UNKNOWN_EXTERNAL` at its call site. The fresh default-arm exception is not an object-typed value. Its initializer and constructor are kept under L31/L35's existing assumptions.

**L36's test and cast (KS3).** `instanceof P` is `test` by 3.2.4. For `checkcast P` on an analysis class C of the same tree: P equal to C, or above it, writes no statement (an upcast, with injection where a value flows). P strictly below C writes the marked assignment of 3.3 only when the must-analysis proves it. Every other cast in a tree is `UNSUPPORTED_INSN:checkcast`; no throwing narrowing is modeled. The assignment gets the cast's line and a target temporary of type P by L15's naming and uniqueness rules.

Every tree cast also retains L36's existing target-access check: for a non-null object operand P must be public or in the caller's package. The must-analysis proves the object's class, not accessibility of the cast's symbolic target. An inaccessible target remains `UNSUPPORTED_INSN:checkcast`; a known null retains L36's earlier no-resolution rule.

**The must-analysis, on blocks (KS3.3).** It is a forward analysis over L14's blocks and edges, without exception edges: a method with an exception table has `EXCEPTION_HANDLER` before this analysis runs. At each point it holds a partition of reference locals (IR locals and L15 stack variables) into classes that hold the same JVM value, and for each partition class a set of tree classes proved by a test.

- `assign(y, load x)` puts y into x's class, with its facts (a marked narrowing is also this same-value copy). Any other assignment to y removes y from its old class, puts it alone and gives it no fact.
- An edge proving P for x adds P to x's class. At a meet two locals share a class only if they share one on every incoming edge, and the facts intersect for the locals that remain together.
- For `branch c T F`, T's edge is where c holds, F's where it fails. When c is a `cmp` with one operand `test(load x, P)` and the other an int constant, evaluate c over the test's **two values 0 and 1**. An edge proves P exactly when its condition holds for 1 alone. If the test is on the right, read the operands in their written order, equivalently swap and reverse the comparison. With test on the left against 0, `icmpne` and `icmpgt` prove on T, `icmpeq` and `icmple` on F; `icmplt` and `icmpge` prove nothing. This same two-value reading decides every other constant. Every other condition proves nothing.
- Meet incoming **edges**, not predecessor blocks. Two edges of a branch entering one block both contribute, so a fact present on only one is lost.
- The entry starts with each local alone and no fact. Every edge not yet computed starts at top: all reference locals together, all tree classes proved. Iterate downward to the greatest fixpoint. The finite locals and tree classes make it terminate. Facts survive exactly when every route to that point preserves them; this includes a loop whose back edge copies or leaves the tested local alone. Starting at bottom would falsely refuse such a loop.

A narrowing to P of `load y` is proved when y's partition class holds P or a class below P. Only a branch on the test itself establishes a fact; storing its int result and later branching on that local establishes none. A switch over that result establishes none either. The latter two cuts are coverage limits of the approved form, not counterexamples to its soundness.

**The validator's must-analysis, on structure.** Check every marked assignment by the same state and meet above, statement by statement as *Assigned* does, including outlines. The method entry and top are the block analysis's. These are the equations:

- `assign`: the transfer above. Any other statement that does not jump preserves the state: a `store`, `call` or check assigns no local, and an object's class cannot change. An assigning call or heap read is an `assign` and kills its target's facts.
- `return`, `throw`, `break t`, `continue t`: top after. A break hands its state to the enclosing block or loop t, and a continue hands it to loop t.
- `if c T E`: T starts with the entry state and what c's holding proves; E with the entry and what c's failing proves. Meet the two states after. Read c as it stands: 13.5's negation flips its proving edges too.
- `switch s K D`: each case body and D starts with the entry state; a switch proves no fact. Meet all states after. There is no implicit fall-through between case bodies.
- `block t B`: B starts with the entry; after is the meet of its normal end and every `break t` state.
- `loop t B`: B starts at the greatest fixpoint of the entry met with B's normal end and every `continue t` state, computed from top. After is the meet of the `break t` states from that start, or top when there are none.
- `outlined n`: run its body from the entry state, as *Assigned* does.
- An array runs its statements in order, from the state the preceding statement left.

These are the block equations read through 13.8's structure: each arm represents graph edges and each meet the block they enter. A jump's top makes an unreachable successor impose no constraint. Unlike *Assigned*, the loop equation needs a fixpoint. The execution induction proves the block facts sound; the same transfers and meets prove the structured facts sound. Neither a copied operand, a killed alias, an alternate bypass nor a loop back edge can evade the validator's proof obligation.

Kotlinc's in-place tests, its copied subjects, javac/ECJ's pattern-binding chain and K2's already-known upcasts are read by these rules, not by compiler name. The existing `if` chain is kept as the structure. `invokedynamic typeSwitch` is still `INVOKEDYNAMIC` (PLAN §3.2), whether the hierarchy is closed or not; option C needs its own design and approval. See [typeswitch.md](notes/typeswitch.md).

## 6a. Kotlin metadata and flags (M6-T1a; KN1 to KN3)

This is the text of decision "M6-T1a-r2", approved by step 0 round 3. It adds no node, parameter kind or schema member: D12's flags already exist. `frontend/kotlin` implements the reader in the metadata task; the lifter sets the flags in its later activation. The validator and the ownership/emitter changes are the consumer task named in `docs/ownership.md` 0. Metadata supplies flags only; it changes neither a descriptor nor the bytecode's operations, links or refusals.

**KN1. Reading a class.** Read only an analysed class's `RuntimeVisibleAnnotations`, for a document whose every method has compiler `kotlinc`, and only the annotation with descriptor `Lkotlin/Metadata;`. Use the pinned `kotlin-metadata-jvm` 2.4.20 in strict mode. Do not read a platform class. No annotation, an invisible annotation, two visible annotations of that descriptor, a strict-read refusal (unreadable data, a version below 1.1.0 or above 2.5.0), or a kind other than class (1), file facade (2) or multi-file part (5) gives the class **no facts**. Extraction continues with its flags false; a multi-file facade (kind 4) gets none. The extraction key hashes the pinned library jar as well as the input class files.

Walk `KmClass`'s functions, constructors and properties, or `KmPackage`'s functions and properties. A value is its `KmType`, with the abbreviation expanded: its classifier and `isNullable`. A flexible type is its lower bound; a platform type is therefore not marked nullable. The JVM argument order measured on the pinned compiler is:

| Member named by metadata | Values, in descriptor order | Return or field value |
|---|---|---|
| function `signature` | `contextParameters`, then `receiverParameterType` if present, then `valueParameters` | `returnType` |
| constructor `signature` | `valueParameters` | none (its JVM result is `V`) |
| property `getterSignature` | `contextParameters`, then the receiver if present | `returnType` |
| property `setterSignature` | the getter's list, then the setter value | none (`V`); the value's type is `setterParameter.type` when present, otherwise the property's `returnType` |
| property `fieldSignature` | none | `returnType`, only when `isDelegated` is false |
| property `syntheticMethodForAnnotations`, `syntheticMethodForDelegate` | no declaration value is carried by this member | no fact |

Each of these seven signatures may be absent: an absent signature names no member. A default setter has no `setterParameter` in the library's model; its argument still has the property's type. A delegated property's backing field holds the delegate, so it gets no field fact; its accessor lists are judged normally. No list maps onto the dispatch receiver (`this`). An extension receiver and an anonymous context parameter are values in the list, counted by the descriptor, exactly like a named parameter.

A function or property with non-empty `contextReceiverTypes` gets no fact: this is the older context-receiver form, whose order was not measured; the pin refuses `-Xcontext-receivers`. Class-level context receivers are not values of these member lists: an older compiler places them in hidden constructor parameters and in fields read by the members. The arity guard refuses that constructor's fact. `KmClass.contextReceiverTypes`, `inlineClassUnderlyingType` and `supertypes` do not supply an extra declaration value or an unboxing rule.

**The library's model table (KN1).** The reader's module test reads the pinned library's own metadata in strict mode, including `KmClass`, `KmPackage`, `KmFunction`, `KmConstructor`, `KmProperty`, `KmValueParameter`, `KmType`, `KmTypeProjection`, `KmFlexibleTypeUpperBound` and the file facade `JvmExtensionsKt`. It checks every property whose type is a model type (`KmType`, `KmValueParameter`, `KmTypeProjection`, `KmFlexibleTypeUpperBound`, `KmClassifier`, `KmVariance`, `KmPropertyAccessorAttributes`) or a list of one, and every recorded JVM method/field signature, against the following dispositions:

| Model property or form | Disposition; meaning when absent |
|---|---|
| container `functions`, `properties`, `constructors` | walk the declaration lists above; a container without a constructor list has none to walk |
| `contextParameters`, `valueParameters`, `returnType`, `KmValueParameter.type` | the values above; an empty list has no values; `returnType` and `type` are not optional |
| `receiverParameterType`, `setterParameter` | no receiver when absent; setter value falls back to `returnType` when absent |
| function/property `contextReceiverTypes` | refuse the member when non-empty |
| `classifier`, `arguments`, projection `variance` and `type` | KN2; an absent projection type/variance is a star; `classifier` is not optional |
| `typeParameters`, `varargElementType` | not read: bounds supply no declaration value; `type` already names the vararg array, not one element; absence supplies nothing |
| `abbreviatedType`, `outerType`, `flexibleTypeUpperBound` | not read: use the expanded type, no outer-instance value here, and the flexible type's lower bound; absence supplies nothing |
| property `getter`, `setter` | not read: signatures and the lists above decide the values, not accessor attributes; an absent setter supplies no attributes to read |
| class `contextReceiverTypes`, `inlineClassUnderlyingType`, `supertypes` | not read for member values, for the reasons above; an absent underlying type supplies no value |
| seven JVM signature properties | their rows above; absent means no named member |
| `KmClassifier.Class`, `TypeParameter`, `TypeAlias`; `KmVariance.INVARIANT`, `IN`, `OUT` | the complete classifier and variance cases of KN2 |

A missing disposition, or a nullable property without an absence meaning, fails the module test. A library upgrade that adds a value list, signature, classifier or variance must map or refuse it before the build passes. A newer compiler's kind that the pin drops is not guessed: the descriptor's arity still has to agree.

**KN2. Three guards, in order, for the whole member.**
1. **Signature:** a fact names a member of the very class file whose metadata holds it, with exactly the member's JVM name and descriptor, byte for byte. No matching fact, or two matching facts, gives no fact. Use a recorded mangled name verbatim; no name pattern or `ACC_SYNTHETIC` shortcut. `@JvmSynthetic` can have a fact; `$default`, `access$…` and other generated copies without their own recorded signature have none.
2. **Arity:** the descriptor's parameter count equals the number of values above. Do not count the IR's leading `this`; fields have no parameters. Any hidden parameter makes the whole member get no fact, even if another position would have matched.
3. **Types by position:** compare each value and its descriptor position only where the table gives a set; the descriptor must be in that set. Compare the return where the list supplies one, and the field's type for a field fact. A mismatch or a `TypeAlias` classifier at a value gives the whole member no fact. A type parameter is not compared. The table does not infer the member's type or grant it an IR type.

| Kotlin value type (nullable or not) | Compared descriptors | Meaning of this row on the JVM |
|---|---|---|
| `kotlin/BooleanArray`, `ByteArray`, `ShortArray`, `CharArray`, `IntArray`, `LongArray` | `[Z`, `[B`, `[S`, `[C`, `[I`, `[J`, respectively | the reference to that primitive array; nullness does not change its descriptor |
| `kotlin/Array<U>` with invariant or `OUT` projection | `[` followed by an element form of `U`, when the element row supplies one | a reference to an array whose elements have that reference type |
| `kotlin/Boolean`, `Byte`, `Short`, `Char`, `Int`, `Long` | `Z`, `B`, `S`, `C`, `I`, `J`, respectively, or the corresponding `java/lang` wrapper descriptor | the primitive value or a reference to its box; nullable values and some override returns are boxed |
| `kotlin/UByte`, `UShort`, `UInt`, `ULong` | `B`, `S`, `I`, `J`, respectively, or `Lkotlin/UByte;`, `Lkotlin/UShort;`, `Lkotlin/UInt;`, `Lkotlin/ULong;` | the unsigned value's bits or a reference to its box |
| `kotlin/Unit` | `V` or `Lkotlin/Unit;` | a void result or a reference to the Unit object, according to the descriptor |
| element form of `U` | a primitive array: its own descriptor; `Array<V>`: recursively this table; a scalar: its wrapper only; an unsigned type: its Kotlin box only; otherwise none | an array element is a reference, so `Array<Int>` is `[Ljava/lang/Integer;`, never `[I`; `Array<UInt>` is `[Lkotlin/UInt;` |
| everything else | not compared | a class outside `kotlin`, a type parameter, `Array<in U>`, `Array<*>`, or another Kotlin classifier (`String`, `Any`, `Nothing`, function types, `UIntArray`, Float/Double included) has no claimed descriptor set here |

A class outside `kotlin` can be a Kotlin value class, boxed as its own class or unboxed as its underlying type. The reader does not inspect another class's metadata to distinguish these forms. An un-compared position does not refuse the member. `Array<in U>` and `Array<*>` use Object elements, and no element form is claimed for `Unit`. The comparison admits neither boxed-object arrays nor platform boxes as supported IR/checker types; their existing `UNSUPPORTED_TYPE` refusals stand.

**Placement, after all three guards pass.** Map the values one to one onto descriptor positions, skipping an instance method's leading IR `this`. Set `nullable` only when the metadata value is marked nullable and the descriptor position is an array or class type. Set `unsigned` only when the value's classifier is `kotlin/UByte`, `UShort`, `UInt` or `ULong` and that position is `B`, `S`, `I` or `J`, respectively. Placement reads the descriptor, not the comparison table. A nullable value class may therefore be flagged on its box or on an unboxed reference. A value class not marked nullable whose underlying reference can be null, or a type parameter bounded by a nullable type, gets no nullable flag. `T : UInt` erased to `I` gets no unsigned flag: the classifier is `TypeParameter`. A boxed `UInt?` gets `nullable`, never `unsigned`; an unsigned array gets no element flag.

**KN3. Direction and boundaries.** One function supplies each value's flags; it only sets them true and has no path that clears one. No flag proves that a reference is non-null. False leaves the parameter under `nonnull(p)`, the field under the bytecode's definite-non-null rule, and a local under the ownership analysis, exactly as for Java. A true nullable flag widens a slot only because every producer and consumer of that slot reads the same document's flag: entry/call arguments for parameters, returns/call results for a result, stores/reads/definite assignment for an instance field (`docs/ownership.md` 4 and 5). A static field has no class-record slot, so a metadata fact on it sets no flag; L38's null-constant refusal stays. One checker function reads the flag of a slot at every such boundary.

A misorder invisible to the type guard (two reference positions, or two primitive positions of one width) is not a non-nullness proof. A false flag where null can arrive leaves entry executions outside `nonnull(p)` or refuses the document's null writer; a true flag where null never arrives requires the reader to handle it. A misplaced unsigned flag changes only the boundary's bits reading and tested edge values, never an operation. These are coverage limits, not a way to remove the receiver's or the bytecode's checks.

**Hidden constructor marker (R3-N1; coverage left open).** In `KU(val u: UInt, val b: IntArray?)` and analogous boxed or unboxed value-class constructors, metadata names `<init>(I[ILkotlin/jvm/internal/DefaultConstructorMarker;)V`: three descriptor parameters, two metadata values. KN2's arity guard gives the **whole constructor no fact**, including no nullable flag for `b`; a data class's `copy` can still keep its own flags. This is the approved design's outcome, alongside enum/inner constructors, suspend continuations, value-class static receivers, overload/copy wrappers and masks/markers without a matching list. The coverage limits also include `@JvmOverloads` overloads, `@JvmStatic` copies, `DefaultImpls`, a value class's own static receiver (`equals-impl`, `hashCode-impl`), enum/inner constructors, suspend continuations, non-empty member context receivers, companion fields in the outer class, kind-4 multi-file facade delegates, an unmarked nullable underlying value-class type and nullable-bounded type parameters. A value-class position itself is not a reason to discard a fact: descriptor-decided placement handles it after the three guards. This text has no rule to strip, map or ignore the hidden marker. The separate marker-parameter design does not by itself repair KN2's count. The coverage question is recorded for the architect in `docs/notes/m6-t1a-text.md`; until a redesign, the caller's null marker argument and unsupported marker type keep their existing refusals.

**KN5. Validator boundary.** V-FLAG-1 (section 10) checks allowed flag positions and the compiler of every method in the whole document, including refused methods. A field has no compiler member; its flag reads that whole-document condition. Nullable is allowed only on an array/class parameter other than the instance receiver, return or instance field; unsigned only on `B`, `S`, `I`, `J` slots. A static field has no record and no flag. The validator does not re-read metadata or prove a fact's provenance: KN1 to KN3 are the lifter's obligation, and the determinism check reads the resulting bytes. V-CALL-2, V-SIG-1, the expression/type/heap checks and canonical reason rules stay in force.

**Refusal and order.** No metadata failure adds a method reason: no fact means flags stay false, then section 7's ordinary lifter refusals and `docs/ownership.md` 7's checker reports apply. Signature precedes arity, then positional type checks, then placement. Unsupported boxed types remain `UNSUPPORTED_TYPE:<descriptor>`; null at an unflagged parameter/return or an array row is `NULL_ELEMENTS`; null stored in an unflagged field is `NULLABLE_FIELD`; stale or multiple paths are `AMBIGUOUS_PATH`; escaping parameter paths keep `ALIAS_STORE`/`ALIAS_RETURN`; callers of refused methods keep `UNKNOWN_EXTERNAL:<id>`. These are existing codes, not metadata diagnostics. The canonical reason order is still section 7's V-RSN-2 order, and the checker's statement/report order is `docs/ownership.md` 5 and 7.

The written fixtures and exact parts that read these rules are listed in `docs/ownership.md` 6.2, including the files read on the four test-writer branches. That list is a handoff for deriving headers, not an edit or activation of any fixture.

## 7. Refusal

A *reason* is the record

```
{"code": <string>, "detail": <string>?, "at": <int>?, "line": <int>?}
```

- `code` matches `[A-Z][A-Z0-9_]*`. It is a reason code listed in `docs/fixture-format.md` 6.1, including `CLINIT_SIDE_EFFECT` and `VERIFIER_CHOICE` of PLAN §7. `detail`, when present, is a non-empty string of Unicode scalar values without control characters. When a string that the lifter copies into a `detail` from a class file holds an unpaired surrogate (a class file can write one in its modified UTF-8) or a control character, the reason is written with the same code and each unpaired UTF-16 code unit and each control character replaced by U+FFFD, so that the method is refused and the document can be written (section 9, rule 3; decision "M3-S2", item 10). A *control character* is one of U+0000 to U+001F and U+007F to U+009F, as the validator reads it (V-RSN-1). The rule of 2.2 forbids U+0000 to U+0020 and U+007F in a name, and allows U+0080 to U+009F. So the descriptor in an `UNSUPPORTED_TYPE` that names a class that cannot be written (2.6) can hold a character of the first kind, and a `detail` that names a class that can be written (`UNSUPPORTED_TYPE`, `UNKNOWN_EXTERNAL:<callee id>`) can hold one of the second; the replacement applies to both. Two details that differ only in the characters replaced are one `detail`, and so one reason (V-RSN-2). `at` is the bytecode offset of the instruction the reason is about, from the start of the method's code as `javap -c` prints it (0–65535; for `wide` the offset of the `wide` byte). `line` is that instruction's line (L10). It is absent when `at` is absent, and when the class file has no line for the instruction.
- A refused method lists **every** reason the lifter and the structurer find, in this order (V-RSN-2): reasons without `at` first, then by `at` ascending, ties by `code` and then `detail` (UTF-8 bytes, an absent `detail` first). No two reasons agree in `code`, `detail` and `at`: the reasons are a set, and a row that fires more than once with the same `code`, `detail` and `at` (two parameters of one type, `this` and a parameter of the same class) writes one reason. There is at least one reason (V-RSN-1).
- `detail` for `UNSUPPORTED_INSN`, `FLOAT`, `UNSUPPORTED_TYPE`, `UNKNOWN_EXTERNAL` and `CTOR_EARLY_STORE` is required, and for `INVOKEDYNAMIC`, `EXCEPTION_HANDLER`, `MONITOR`, `IRREDUCIBLE_CFG`, `NULL_ELEMENTS`, `IDENTITY`, `MUTABLE_STATIC`, `STATIC_ARRAY_WRITE` and `UNRESOLVED_DISPATCH` absent (V-RSN-3). From M5 the lifter also writes `CLINIT_SIDE_EFFECT`, without `detail`, for L38. Names the IR cannot write and repeated extracted array identities use this code. `VERIFIER_CHOICE` has no `detail`, and its `at` may be absent: step 1's class row has none, and the link rows of L31 and L32 and the version guard of L38.4 have the instruction's offset. The lifter and the structurer previously wrote only these thirteen codes, the last four of them from M4 (PLAN §7 has them; M4 gives the lifter the instructions that carry them, L37, L38, L34); a later component adds its own to this list when it writes them (the checker's codes of `docs/ownership.md` are its own, in the manifest).

**What the lifter and the structurer report.** In four steps, each for every method of the run; a method is refused when any step gives a reason, and then its record lists all of them.

1. *The scan.* Every row of the table below that is not tagged with another step, over every instruction of the method, reachable or not.
2. *Unreachable code*, the second last row, only if the scan found nothing.
3. *The block form* (L14, L15) and, only if steps 1 and 2 found nothing, the structurer: first the *type rows*, which read the types of the analysis (L12) at an instruction or at the start of a block, the rows of the table below that are tagged "a type row", and beside them L38's row of `STATIC_ARRAY_WRITE`, tagged "step 3", which reads no type (M5-T2-f1, J6); and, if none of them fired, `IRREDUCIBLE_CFG` (13.2). A method that is not translated because a callee has no model (L19) is asked about too, on the form that L19 names.
4. *Callees* (7.1): for each call whose callee has no model, `UNKNOWN_EXTERNAL`, and for each `invokevirtual` or `invokeinterface` that L34 cannot resolve to one method, `UNRESOLVED_DISPATCH`, in every method of the run, refused or not.

| Trigger | `code:detail` | `at` |
|---|---|---|
| The type of a parameter or of the return is `F` or `D`, or an array whose leaf is one of them | `FLOAT:F`, `FLOAT:D`, `FLOAT:<descriptor>` (`FLOAT:[F`, `FLOAT:[[D`) | absent |
| The type of an ordinary parameter (L40 excludes a recognised marker declaration) or of the return is anything else that is not `Z`, `B`, `S`, `C`, `I`, `J`, an array of a primitive leaf, an object class (2.6), or `V` as the return: a class that is not an object class (a class that cannot be written, 2.6, included), an array of classes | `UNSUPPORTED_TYPE:<descriptor>` | absent |
| The method is an instance method of a class that is not an object class (a throwable class, a class that cannot be written, a platform class): its `this` | `UNSUPPORTED_TYPE:L<class>;` | absent |
| Linking the method's class would verify a class-path class of major version 50 (L12, V(C)), whether or not another row refuses the method | `VERIFIER_CHOICE` | absent |
| A `new`, `getfield` or `putfield` whose earlier rows permit its link, when V(target) holds a class at major 50 (L31, L32) | `VERIFIER_CHOICE` | the instruction |
| The method is `synchronized` | `MONITOR` | absent |
| A `monitorenter` or `monitorexit` | `MONITOR` | the instruction |
| An `invokedynamic` | `INVOKEDYNAMIC` | the instruction |
| The exception table is not empty | `EXCEPTION_HANDLER` | `handler_pc` of the first entry (in class-file order) |
| An instruction of a float or double kind, `newarray` of `float` or `double`, `multianewarray` whose leaf is `float` or `double` | `FLOAT:<mnemonic>` (`FLOAT:newarray`, `FLOAT:multianewarray`) | the instruction |
| `anewarray`; a `multianewarray` that gives fewer counts than its array type has dimensions (L26) | `NULL_ELEMENTS` | the instruction |
| A `multianewarray` whose leaf is a class | `UNSUPPORTED_TYPE:<descriptor of the array type>` | the instruction |
| An `invokestatic` whose callee id does not fit 2.2, or whose callee is named `<init>` or `<clinit>` (L19) | `UNSUPPORTED_INSN:invokestatic` | the instruction |
| An `invokevirtual`, `invokeinterface` or `invokespecial` whose callee id does not fit 2.2 (the class of `owner` that cannot be written has such an id, 2.6; L33, L34) | `UNSUPPORTED_INSN:invokevirtual`, `UNSUPPORTED_INSN:invokeinterface`, `UNSUPPORTED_INSN:invokespecial` | the instruction |
| A linked `getstatic` whose constant fails L38 | `CLINIT_SIDE_EFFECT`, `VERIFIER_CHOICE`, `MUTABLE_STATIC`, `NULL_ELEMENTS`, `FLOAT:<descriptor>`, or `UNSUPPORTED_TYPE:<descriptor>`, in L38.5's order | the read instruction |
| A `putstatic` in a method that is not named `<clinit>` (L38) | `MUTABLE_STATIC` | the instruction |
| (step 3, beside the type rows) An array store (`iastore`, `lastore`, `bastore`, `castore`, `sastore`, `aastore`) or a `putfield` whose array or object derives from a static (L38) | `STATIC_ARRAY_WRITE` | the instruction |
| An `invokestatic` of `java/lang/System.identityHashCode(Ljava/lang/Object;)I`, or a call whose resolved method is `java.lang.Object.hashCode()I` (L37) | `IDENTITY` | the instruction |
| A call whose resolved method is a method of a record class that has an `invokedynamic` instruction in its code (L39) | `INVOKEDYNAMIC` | the instruction |
| A `new` of an analysed throwable class that can be written and is not a modeled exception class (L31) | `UNSUPPORTED_TYPE:L<class>;` | the instruction |
| A `new` of an abstract class (a modeled exception class included), an interface, an array class, a class that is not accessible to the caller, a class that cannot be loaded or linked, a class that cannot be written (2.6), or a platform class that is not a predefined exception class (L31) | `UNSUPPORTED_INSN:new` | the instruction |
| A `getfield` or `putfield` whose descriptor is `F`, `D` or an array of them (L32) | `FLOAT:<descriptor>` | the instruction |
| A `getfield` or `putfield` whose descriptor is another type that the IR does not have: a class that is not an object class, an array of classes (L32) | `UNSUPPORTED_TYPE:<descriptor>` | the instruction |
| A `getfield` or `putfield` that is not linked: `owner` cannot be loaded or linked in L12's scratch loader or is not an object class, the field is not found in a class of the class set (a class that cannot be written is none, 2.6), is `static`, is not accessible, or is `final` and written outside a constructor of its class (L32) | `UNSUPPORTED_INSN:getfield`, `UNSUPPORTED_INSN:putfield` | the instruction |
| Any other instruction that section 6's table does not translate (a `getstatic` that L38 does not link, an `instanceof` whose class is in no closed tree or is not accessible to the caller (3.2.4, 7.3), a `putstatic` in a requested `<clinit>`, an `ldc` of a `String` that L29 and L35 do not take are some) | `UNSUPPORTED_INSN:<mnemonic>` | the instruction |
| (step 4) Every constructor of an object class `C` in the run, refused or not, for each constructor of `C` in its class file that stores early (L33), lifted or not, refused or not | `CTOR_EARLY_STORE:<the storing constructor's id>` | absent |
| (step 4) A call (`invokestatic`, or an instance call, a constructor's included) of a callee that has no model for the call (7.1: it has no record, it is not in `M*`, or the call is not linked, L19, L33, L34, or a marker call fails L40), whose id fits 2.2 and whose callee is not named `<clinit>` | `UNKNOWN_EXTERNAL:<callee id>` | the instruction |
| (step 4) An `invokevirtual` or `invokeinterface` that L34 cannot resolve to one method: the selections give none or more than one, or step 2 meets a class that cannot be written (2.6) | `UNRESOLVED_DISPATCH` | the instruction |
| (step 3, a type row) A block entered with a stack entry of none of the types `I`, `J`, an array, a class type and `null` (L15) | `UNSUPPORTED_INSN:<mnemonic of the first instruction of the block>` | that instruction |
| (step 3, a type row) An `aload` of a slot whose type at that instruction is another reference (L22) | `UNSUPPORTED_INSN:aload` | the instruction |
| (step 3, a type row) An `aaload` or `aastore` whose array has the type `null` at that instruction (L22) | `UNSUPPORTED_INSN:aaload`, `UNSUPPORTED_INSN:aastore` | the instruction |
| (step 3, a type row) An `aastore` whose value is not `null` and has another type than the element type of its array (L24) | `UNSUPPORTED_INSN:aastore` | the instruction |
| (step 3, a type row) An `astore` of a value of the type `null` into a slot that has two or more array types in the method (L22) | `UNSUPPORTED_INSN:astore` | the instruction |
| (step 3, a type row) A block that ends with a `null` on its stack whose successors' frames give two different array types for it (L15), one reason for each such block | `UNSUPPORTED_INSN:<mnemonic of the last instruction of the block>` | that instruction |
| (step 3, a type row) An `athrow` whose operand is not an initialized exception entry (L35) | `UNSUPPORTED_INSN:athrow` | the instruction |
| (step 3, a type row) An exception entry that something other than `dup`, its own constructor, `athrow` or `pop` uses, or that is on the stack at the start or the end of a block (L35) | `UNSUPPORTED_INSN:<mnemonic of the instruction that uses it, or of the first or last instruction of the block>` | that instruction |
| (step 3, a type row) A `checkcast` that the analysis does not show to be unable to throw (L36) | `UNSUPPORTED_INSN:checkcast` | the instruction |
| (step 3, a type row) An `if_acmpeq` or `if_acmpne` neither of whose operands has the type `null` (L37) | `IDENTITY` | the instruction |
| (step 3) The control-flow graph of the blocks is irreducible (13.2) | `IRREDUCIBLE_CFG` | the start of the lowest block that 13.2 names |
| (step 2, only if no reason above) an instruction that no path from the first instruction reaches (L14) | `UNSUPPORTED_INSN:<mnemonic>` of the lowest-offset such instruction | that instruction |

- Each row fires on its own: one instruction can match several (`multianewarray [[F 1` is `FLOAT:multianewarray` and `NULL_ELEMENTS`). The two exceptions are a `putstatic` that has the reason of its own row, which gets no `UNSUPPORTED_INSN` beside it, and a call that has `IDENTITY` or the `INVOKEDYNAMIC` of a record's method, which gets no `UNKNOWN_EXTERNAL` for the same instruction.
- `<mnemonic>` is ASM's opcode name in lower case, for the normalized form: `iload` (not `iload_0`), `ldc` (also for `ldc_w` and `ldc2_w`), `iinc` (not `iinc_w`), `goto` (also for `goto_w`). In the unreachable row it is the mnemonic of the lowest-offset instruction that no path reaches, which may be one that the subset translates (`UNSUPPORTED_INSN:iload` for dead code after `ireturn`, as in M1, where straight-line code made that the instruction after the first return; `UNSUPPORTED_INSN:nop` for a `nop` that nothing reaches, L21): the reason says that the method has code that never runs.
- **The link rows (step 1).** A `new` or field instruction whose earlier descriptor/access rows permit a link reads L12's four outcomes: linked goes on; the JVM's choice gives `VERIFIER_CHOICE` at that instruction, in place of `UNSUPPORTED_INSN:new`, `:getfield` or `:putfield`; not linked keeps those codes; the tool's stops the run. The earlier rows keep their reasons and ask no link.
- **The type rows (step 3).** In M2 the stack-entry row could not fire on a class that verifies: a reference reached the stack only through an instruction that step 1 refused, and a type disagreement at a join fails the JVM's verifier (L12). From M3 the rows can fire, and a fixture reaches each of them: two different array types met at a join (a `[I` and a `[J` kept as an `Object`: `c ? ia : la` passed on, or stored in a variable of type `Object`) make the type of the entry or of the slot another reference, so the block is refused at its entry (the stack-entry row) or the `aload` of the variable is (the `aload` row); so do an `int[][]` and a `long[][]` (or an `int[][]` and an `int[][][]`) kept as an `Object[]` (`Object[] o = c ? m : n`), which javac and ECJ write for the same reason and which the analysis holds as `[Ljava/lang/Object;`, an array of a class (L12: its frame, which says `Object[]`, `Cloneable[]` or `Serializable`, agrees, and the method is refused, not failed). `aaload` and `aastore` of a `null` (`int[][] m = null; m[0]`, where only `null` was stored in the slot) are refused because no row of the IR can say what type the row has, and so is an `aastore` of a reference that is not of the element type of its array, because the model has no `ArrayStoreException`; a `null` stored in a slot that holds two array types at different times, and a `null` that ends a block with two successors that disagree on its array type, because the code does not say which local or variable the `null` is for. Each row is a refusal of what the IR cannot say, and none is a failure. From M4 the type rows also say what the lifter cannot say of a reference: an `athrow` of what is not a fresh exception, an exception entry that something else uses, a `checkcast` that may throw, and the identity of two references.
- *An instruction of a float or double kind* is one of: `fconst_0` `fconst_1` `fconst_2` `dconst_0` `dconst_1`, `fload` `dload` `fstore` `dstore`, `faload` `daload` `fastore` `dastore`, `fadd` `dadd` `fsub` `dsub` `fmul` `dmul` `fdiv` `ddiv` `frem` `drem` `fneg` `dneg`, `i2f` `i2d` `l2f` `l2d` `f2i` `f2l` `f2d` `d2i` `d2l` `d2f`, `fcmpl` `fcmpg` `dcmpl` `dcmpg`, `freturn` `dreturn`, and `ldc` of a `float` or `double` constant.
- `pop`… `swap` are translated (6, L2), and so is `nop` (6, L21: no statement; M2-T2b took it out of this list). The instructions of the M2 groups are translated (6, L14 to L20): branches, `goto`, switches, `lcmp`, `invokestatic`, the returns. Every other instruction of the JVMS that section 6's table does not name is `UNSUPPORTED_INSN`: `jsr`, `ret`, `getstatic`, `instanceof`, `ldc` of a `String` (but for the ones of L29 and L35), a `Class`, a method type or handle or a dynamically computed constant, and the rest. (From M4 `new`, `getfield`, `putfield`, every call, `athrow`, `checkcast` and `if_acmp<cond>` are translated where L31 to L37 say, and carry the rows above where they are not.) (`ifnull`, `ifnonnull`, `return`, `areturn` and the instructions of arrays are translated from M3: section 6, L22 to L28, and `anewarray` and the other refusals about arrays have their own rows above.) When a later milestone translates one of them it changes this table, and the lifter's output for a method that uses it changes from a refusal to a body: no valid document becomes invalid.
- A method with no `Code` attribute (`abstract` or `native`) has nothing to lift. Naming one as an entry is a usage error of `extract`, as for an id that does not fit 2.2 (open item A2).
- **Spelling of `detail`.** `UNSUPPORTED_INSN`: the lower-case mnemonic as above (`UNSUPPORTED_INSN:jsr`, `UNSUPPORTED_INSN:invokestatic`). `FLOAT`: `F` or `D` for a parameter or return type, the descriptor for an array of them (`[F`, `[[D`) and for a `getfield` or `putfield` of a field of such a type; the mnemonic for an instruction (`newarray` and `multianewarray` for the two that make arrays of them). `NULL_ELEMENTS`: no `detail`; the `at` is the instruction. `UNSUPPORTED_TYPE`: the descriptor of the type as the class file writes it (`Lp/A;`, `[Lp/A;`, `[[Ljava/lang/String;`, with `/` in class names; for `this`, the descriptor of the class; for a `multianewarray`, the descriptor of its array type; for a `new`, the descriptor of its class; for a `getfield` or `putfield`, the descriptor of the field). `UNKNOWN_EXTERNAL`: the id of the callee, 2.2 (`java.lang.Math#abs(I)I`: dots in the class name, `/` in the descriptor). The detail of a reason is compared as a string; `docs/fixture-format.md` takes its `reason:` field in the form `CODE:detail` from here.

### 7.1 Callees and the closure

An `achates extract` run has a set of *entries* (the ids given with `--entry`, or the implicit entry of a fixture) and a flag `--closure`. The *run set* `R` is the entries, and with `--closure` also the *callee* of every call that a method of `R` has: the method of an `invokestatic` (L19), the constructor of an `invokespecial` of an `<init>` of an object class (L33), and the one method that L34 finds for an `invokevirtual`, `invokeinterface` or `invokespecial`. The callee's id must fit 2.2 and its name must not be `<clinit>`; its class must be an analysed class, not a platform class (below); and it must have a `Code` attribute. The instruction is found by the scan of step 1, in every method of `R`, refused or not, and the target of an instance call as L34 says. The document has one record for each method of `R`, in the order of 2.1. A callee that is in no analysed class (the JDK's `Math.abs`; a method of the Kotlin standard library), is of the wrong kind for its instruction, or is not found where the lookup of L19 to L34 looks for it has no record. A marker method is a callee by the same scan: its record retains its full descriptor and marked last parameter, while a lifted call omits that argument (L40). A callee gets its record whether or not the call that found it is linked (L19): the record says what the method is, and the link is a property of the call. The three Kotlin functions of L29 are not callees of the run: a call of one is a `check.nonnull`, adds nothing to `R` and gives no `UNKNOWN_EXTERNAL`.

Let `S0` be the methods of `R` for which steps 1 to 3 gave no reason. `M*` is the largest subset of `S0` such that every call of every method of `M*` either links to an admitted JDK row by E2 (7.2), or has its callee in `M*` *and is linked to the method's class* (L19, L33, L34), with a marker call also satisfying L40: a method leaves `S0` when one of its calls does not, until nothing leaves. (Before M4 a callee also had to have a descriptor with no type but `I`, `J` and `Z`; that condition is gone: a callee of any IR type is a callee, V-CALL-1.) The methods of `M*` are lifted and each of their calls is a `call` node. Every other method of `R` is refused; its reasons are those of steps 1 to 3 and, for each of its calls whose callee id fits 2.2 (and is not `<clinit>`) and which is not so satisfied, `UNKNOWN_EXTERNAL:<callee id>` at the instruction, and, for each virtual call that L34 cannot resolve to one method, `UNRESOLVED_DISPATCH` at the instruction.

Except for a call linked by E2, a caller is refused when its callee is in no analysed class, or is refused, or is not an entry of a run without `--closure`, or is not accessible to it, or is reached through a call that is not linked, or reaches such a method only through other methods; a cycle of calls is in `M*` when each of its methods is, and out when one is. A document is self-contained with the runtime table: each `target` is a lifted method of the document or an admitted JDK row of 7.2 (V-CALL-2).

**The platform** (M4; decision "M4-plan", item 5c). A callee that a platform class declares (2.6) has no record and is not in `R`, *whether or not its class file is on the class path*. The Kotlin standard library is on the class path of every kotlinc fixture, and a method of it that the closure lifted would be a method that Achates read and that no promise text covers (`docs/promise/assumptions.md` section 5, "Code that Achates did not read"; the Kotlin functions of L29, which the IR turns into `check.nonnull`, are the exception that the promise names). Where a class was read from decides whether it is a platform class (2.6), never its name: a class of the user's in a package called `kotlin` is not one. From M5-T2c, E2 of 7.2 supplies models for its linked admitted rows. Every other call of such a callee has no model for the call, `UNKNOWN_EXTERNAL:<callee id>`; so `kotlin.UByteArray#getSize-impl([B)I`, which M3 lifted, is refused from M4 on, as is `kotlin.internal.ProgressionUtilKt#getProgressionLastElement(III)I` (decision "M2-plan2", item 3). A later promise text may let a method of the standard library be analysed (decision "M3-S4", item 6, option (b)): that changes this paragraph, and needs the promise's approval.

*The structurer's verdict is part of `S0`.* An irreducible method (13.2) has a reason of step 3, so it is not in `S0` and its callers have no model. A method that is not translated for a callee that has no model (L19) has the structurer's reason too, so its record lists `IRREDUCIBLE_CFG` beside the `UNKNOWN_EXTERNAL` of its call. The lifter's block form alone (`Lifter.liftBlocks`) applies 7.1 to the verdict of steps 1 and 2 and of the type rows of step 3; `Lifter.liftDocument` applies it to the structurer's too, which is the document of `achates extract`.

**M6 unsigned callees.** In the definition of `M*` and of a self-contained document above, "admitted JDK row" also includes an activated J row of KU1 below, and after approved promise v4 and M6-T2f an activated K row. Neither part adds a platform method to `R` or gives it a method record. The platform paragraph retains its source test: without the pinned jar a user class named `kotlin.…` remains analysed, and P2k asks nothing of it. With the jar, P2k is a run-level stop, not `UNKNOWN_EXTERNAL`. Every unlisted or inactive platform call retains the existing refusal and template rule, including `UByteArray.getSize-impl` and `Intrinsics.compare(JJ)I` as a direct call.

### 7.2 JDK models and the external template (M5-T2a)

This is E1–E3 of decision "M5-T2a redesign", after step 0 round 2.
The implementation tasks are M5-T2b (runtime) and M5-T2c (pipeline and
activation). No unlisted method gains a model by satisfying G.

**E1: the exact table.** Each cell below names the method's declaring class,
name and complete descriptor. `T` ranges over `I`, `J`, `B`, `S`, `C`, `Z`,
independently in each row; `[T` is one dimension. This expands to 35 rows.
Names in class-file references use `/`; IR ids use binary class names (2.2). Admission is necessary; each row
also needs its runtime model, conformance cases and review before activation.

| Class | Name | Descriptors | Rows |
|---|---|---|---:|
| `java/lang/System` | `arraycopy` | `(Ljava/lang/Object;ILjava/lang/Object;II)V` | 1 |
| `java/lang/Math` | `abs` | `(I)I`, `(J)J` | 2 |
| `java/lang/Math` | `min`, `max` | `(II)I`, `(JJ)J`, each | 4 |
| `java/lang/Integer` | `numberOfLeadingZeros`, `numberOfTrailingZeros`, `bitCount` | `(I)I`, each | 3 |
| `java/lang/Integer` | `rotateLeft`, `rotateRight` | `(II)I`, each | 2 |
| `java/lang/Long` | `numberOfLeadingZeros`, `numberOfTrailingZeros`, `bitCount` | `(J)I`, each | 3 |
| `java/lang/Long` | `rotateLeft`, `rotateRight` | `(JI)J`, each | 2 |
| `java/util/Arrays` | `fill` (whole array) | `([TT)V` | 6 |
| `java/util/Arrays` | `fill` (range) | `([TIIT)V` | 6 |
| `java/util/Arrays` | `copyOf` | `([TI)[T` | 6 |

**E2: linking a lifted call.** An instruction links to a JDK model exactly
when all these hold:

1. It is `invokestatic`, and its symbolic owner, name and descriptor are
   string-equal to an E1 row admitted by E3. All 35 rows in the pinned image
   are declared `public static` in `public final` classes of `java.base`,
   in exported `java.*` packages. Resolution finds the row itself; an
   inherited spelling, another owner, an instance instruction, a method
   handle and an `invokedynamic` never link by this rule.
2. L19's link (a)–(d) holds. In particular the reference is a
   `CONSTANT_Methodref`, not an `InterfaceMethodref`. A narrow `fill`
   argument of type `Z`, `B`, `S` or `C` is proved in range by 3.2.3 on
   L19's block form. Public class and member access give (b) and (c).
   For this rule alone, L19's requirement of a method with code is replaced
   by an E3-admitted row, so the native `System.arraycopy` can link.
3. For `System.arraycopy`, both array operands have the same analysis
   type, one of `[I`, `[J`, `[B`, `[S`, `[C`, `[Z` (L22, L30). A known null
   entry takes that type from the other operand; if neither operand gives
   a unique one of these types, the call does not link. A merge typed as
   `java/lang/Object`, mixed element types, nested arrays and object arrays
   do not link. `[Z` and `[B` are distinct.

   The analysis types are step 3's (L12). A caller that step 1 or step 2 of section 7 refuses is not given the analysis (L12): no operand of an `arraycopy` in it has an analysis type, so the call does not link, whatever its operands, and 7.1 gives the caller `UNKNOWN_EXTERNAL` at it. A caller that a type row of step 3, the structurer or 7.1 refuses has step 3's analysis, and this item reads it.

Failure gives `UNKNOWN_EXTERNAL:<callee id>` at the instruction, with the
existing propagation of 7.1. The template below records unknown callee ids
absent from the document's method records; it grants no model to a refused caller.
A row with an unlinked narrow argument remains unknown for that caller.

**The IR call.** Use the existing `call` statement or `assign` of a `call`,
with `target` the JVM id, the descriptor's parameter order, and no
`dispatch`. The result-dropping and temporary rules are L19's. No JDK
method record, body, class record or new node is written by the lifter.
For compatibility with older hand-written IR, a target that has a method
record is always judged as that lifted/refused record, before the JDK
table is considered; a refused record cannot be bypassed by a model.
Only a target absent from `methods` can denote an external row. The
checker and emitter use the same precedence. Arguments and
results have the descriptor's types, with narrow scalar arguments as `I`
under 3.3. The sole descriptor adaptation is `arraycopy`: positions 0 and
2 are the same one-dimensional primitive-array IR type from E2, despite
`Object` in its JVM descriptor; positions 1, 3 and 4 are `I`. The model is
specialized to that element type, without erasing it in the IR.

Evaluate and stabilize all arguments before the call checks, as L3 and
L13 require. Each array argument is a load of a local; materialize a typed
null constant into a fresh local first. At the call instruction, after
argument evaluation and before the call, write `check.nonnull` for every
array argument in parameter order (source then destination for
`arraycopy`). These checks have the call instruction's line. There is no
caller-side `check.index` for a bulk range and no `check.newsize` before
`copyOf`'s null check: the model checks the complete range or requested
length. The pinned JDK throws `NullPointerException` before any index,
range or size error for every admitted row. Checking both arrays in either
null case compares the same exception class; messages are not compared.
The checks are required even where ownership proves the local non-null.

**E3: the complete body closure.** Read the pinned JDK's class files from
`jrt:/`. The closure is the least set containing the root and every
resolved static target of every `invokestatic` Methodref in that set.
Inspect the entire method, including unreachable code and code after its
first instruction outside G. A negative verdict never truncates edges.
There is no initialization or dispatch edge. Array clones are separate
sites, not an expansion into `Object.clone` or its overrides.

**G: a closed grammar.** Every method in a row's closure must be the exact
native `java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V`,
or have code, be unsynchronized, have no exception handler, and have only
these instructions:

- Constants: `iconst_m1` through `iconst_5`, `lconst_0`, `lconst_1`,
  `bipush`, `sipush`, `aconst_null`; `ldc` and `ldc_w` only from
  `CONSTANT_Integer`, `ldc2_w` only from `CONSTANT_Long`.
- `iload`, `lload`, `aload`, `istore`, `lstore`, `astore`, their short and
  `wide` forms, and `iinc`, including its `wide` form.
- `pop`, `pop2`, `dup`, `dup_x1`, `dup_x2`, `dup2`, `dup2_x1`, `dup2_x2`, `swap`.
- `iadd`, `isub`, `imul`, `idiv`, `irem`, `ineg`, `ladd`, `lsub`, `lmul`,
  `ldiv`, `lrem`, `lneg`; `ishl`, `ishr`, `iushr`, `lshl`, `lshr`, `lushr`,
  `iand`, `ior`, `ixor`, `land`, `lor`, `lxor`; `lcmp`, `i2l`, `l2i`,
  `i2b`, `i2c`, `i2s`.
- The six integer-zero branches `ifeq` through `ifle`, the six
  `if_icmp<cond>` branches, `ifnull`, `ifnonnull`, `goto`, `goto_w`,
  `tableswitch`, `lookupswitch`, in either direction.
- `iaload`, `laload`, `baload`, `caload`, `saload`, and `iastore`, `lastore`,
  `bastore`, `castore`, `sastore`; `arraylength`; `newarray` of `Z`, `B`,
  `S`, `C`, `I`, `J`; `checkcast` to an array of 1–255 dimensions with one
  of those primitive leaves.
- `ireturn`, `lreturn`, `areturn`, `return`.
- `invokestatic` of a Methodref resolving in the image by JVMS 5.4.3.3 and
  5.4.4 to an accessible static method: that target joins the closure.
- `invokevirtual` of a Methodref with an array owner of 1–255 dimensions
  and a `Z`, `B`, `S`, `C`, `I` or `J` leaf, name `clone` and descriptor
  `()Ljava/lang/Object;`: the JVM's array clone.

Everything else is outside G, including `nop`, every field instruction,
`new`, `anewarray`, `multianewarray`, `athrow`, monitors, `instanceof`,
`if_acmp<cond>`, reference-array loads and stores, every other invocation,
`invokedynamic`, and every floating-point instruction. A
`CONSTANT_Dynamic` is outside G even with descriptor `I` or `J`: its
bootstrap execution is no static-call edge. Strings, classes, method
handles and method types are outside too. A native other than the exact
`arraycopy`, a synchronized method (an implicit monitor), a handler or a
method without code blocks the row.

A widened local instruction is judged as its modified instruction with
its full local index and increment, and counts once; widening admits no
`ret` or floating-point instruction. `goto_w` is `goto` with its full
branch offset and counts once. Instruction indices are one-based ordinals
of actual instructions; labels, frames, lines, operands and switch padding
do not count. They are not bytecode offsets. If an offset is given, it is
zero-based in `Code`, at `wide` for a widened instruction.

Resolve the symbolic class before looking up a static target. A Methodref
to an interface is invalid. Accessibility includes the symbolic class,
run-time package and module access, as well as member access. A resolved
instance method is outside G. Missing or invalid resolution/access stops
the render (`JDK_CLOSURE_UNRESOLVED`); it never omits an edge or admits a
row. Private access uses JVMS 5.4.4's validated nestmate test, not just equal
nest-host names. This is G's reading of the pinned image; L19 still leaves
private calls to another analysed class out. No admitted E1 closure needs
nestmate access on this pin.

**The two natives and the exceptions the JVM constructs.** The pinned
primitive `System.arraycopy` validates operands then copies a finite
number of primitive cells. It reads source contents and both lengths,
writes only destination cells, and calls no code of the program. Its
exception classes are `NullPointerException`, `ArrayIndexOutOfBoundsException`
and `ArrayStoreException`. E2 excludes unequal primitive types and all
reference-array copies, so a linked copy has only the first two. For
reference arrays a failed copy can leave a partial write; that case gains
no model here.

The array clone allocates a fresh outer array of the receiver's run-time
type and length and copies its elements, with no program callback. Its
exceptional outcomes are `NullPointerException` for a null receiver and
`OutOfMemoryError` for allocation (`no_oom`). A nested clone is shallow:
its subarrays are shared. E1's `copyOf` rows take one-dimensional primitive
arrays, so their entire result footprints are fresh. G alone grants no
fresh-result summary to a later nested-array row.

The JVM also constructs exceptions raised by G's instructions. Their
constructor and stack-trace code is outside the body-call closure: on the
pinned JDK it yields the named exception class, with construction failures
covered by `no_oom` and `no_stack_overflow`. No application exception
constructor or callback is substituted. This is a pinned native/implicit
exception reason, not permission for a Java `new` or `athrow` in G.

**Initializers and remaining errors.** Record potential initialization
requests for the class declaring the root and every resolved static
callee, plus its superclass and superinterface prerequisites under JVMS
5.5 step 7. Name the declaring class, not a symbolic owner that inherited
the method. These facts do not say that each initializer runs on every
call and do not expand initializer bodies. Their normal completion,
erroneous classes and writes into arguments are `clinit_ok`'s, already
listed for every accepted method. G reads no static state, so a completed
initializer changes nothing of a row's operands or primitive-array
contents inside A.

G's ordinary exception classes are `NullPointerException`,
`ArrayIndexOutOfBoundsException`, `ArithmeticException`,
`NegativeArraySizeException`, `ClassCastException`, `ArrayStoreException`.
It has no explicit `Error` allocation or throw. `StackOverflowError` is
`no_stack_overflow`'s; `OutOfMemoryError`, including a requested length over
the VM's array-size limit at any heap size, is `no_oom`'s. An initializer's
`ExceptionInInitializerError` or `NoClassDefFoundError` is `clinit_ok`'s.
`InternalError` and `UnknownError` are standing condition 3's. Failed
static resolution/access is a render failure; an unlinked lifted call is
refused by E2. An analysed class's `VerifyError` is not excused by a standing
condition and still needs the lifter's refusal. There is no blanket
exception for `LinkageError` or for Java code allocating an `Error`.

Thus the closure has no transfer into application code, depends only on
its scalar operands and the primitive arrays they reach, and writes only
argument-reachable or fresh primitive arrays. On executions inside A no
admitted row throws an `Error`, and no model throws one. This reads
`assumptions.md` section 5's "can throw" relative to A, as step 0 round 2
confirmed; it changes no word or outcome comparison.

**The committed verdicts.** Read M5-T2d's step-2 listing at `a03cb7f2`,
`docs/jdk-model-closure.txt`, SHA-256
`87fdaf1fa598e553944e72d947c8a8782d055d47d84f8859e033755f15c72d42`.
Its renderer is `df527746`. It reports Temurin `21.0.12.1+1-LTS`, image
SHA-256 `70c5465dabf8e1bec2860631ea3ffd342f0ec23a5e2efd3a389d2abe32448f98`.
The E1 expansion and these groups account for every row:

| Rows | Count | Verdict and complete body closure | Potential initialization classes |
|---|---:|---|---|
| All `Math` rows | 6 | admitted; root only | `Math`, `Object` |
| All `Integer` rows | 5 | admitted; root only | `Integer`, `Number`, `Object` |
| `Long.bitCount`, `rotateLeft`, `rotateRight` | 3 | admitted; root only | `Long`, `Number`, `Object` |
| `Long.numberOfLeadingZeros`, `numberOfTrailingZeros` | 2 | admitted; root and corresponding `Integer` row | `Long`, `Integer`, `Number`, `Object` |
| `System.arraycopy` | 1 | admitted; the named native | `System`, `Object` |
| All whole-array `Arrays.fill` rows | 6 | admitted; root only | `Arrays`, `Object` |
| All `Arrays.copyOf` rows | 6 | admitted; root, `Math.min(II)I`, `System.arraycopy`, and one clone site at instruction 6 of the root | `Arrays`, `Math`, `System`, `Object` |
| All range `Arrays.fill` rows | 6 | blocked; root and `Arrays.rangeCheck(III)V`; first outside instruction in `rangeCheck` is 4: `new java/lang/IllegalArgumentException` (bytecode offset 5) | `Arrays`, `Object` |

The six dropped descriptors are `([IIII)V`, `([JIIJ)V`, `([BIIB)V`,
`([SIIS)V`, `([CIIC)V`, `([ZIIZ)V`, all `java/util/Arrays.fill`.
`rangeCheck` builds its exception message before throwing. Its throwing
path is retained, without post-dominance pruning; each caller stays
`UNKNOWN_EXTERNAL`. No conformance operation or model is assigned to
those rows. `Integer.sum`, `Integer.hashCode`, `Boolean.hashCode`,
`StrictMath.abs` and `Math.absExact` are unlisted, regardless of G's verdict.

The listing is sorted UTF-8, one fact per LF-terminated line: root flags,
each method and its verdict/first outside instruction or method condition,
clone sites, initialization classes and row verdicts, with format, JDK,
vendor and image digest facts. The gate re-renders and compares bytes;
neither normalization nor sorting repairs an edited listing. A changed
JDK pin requires that check and review of changed verdicts before models
are admitted. The review of M5-T2d's renderer is separate from this text.

**Termination is per row.** G permits loops and recursive edges; it proves
no termination bound. All 29 admitted E1 models are total, giving `ok` or
`throw`, never `div`, for executions inside A. Their arguments are:

| Rows | Termination argument |
|---|---|
| `Math`'s six and `Integer`'s five | Finite paths, no backward branch or call. |
| `Long`'s five | Finite paths; the two zero-count calls use the terminating `Integer` row. |
| `System.arraycopy` | Validates, then copies finitely many primitive cells with no callback. |
| Whole-array `fill`, all six | Null throws before the loop; otherwise `i` increases from 0 to fixed length, and `length - i` decreases at each store. Length is at most 2147483647, so the final increment cannot wrap. |
| `copyOf`, all six | Finite paths with terminating allocation or clone, `Math.min` and primitive `arraycopy`; null/negative length throws and allocation failure is `no_oom`'s. |

The admitted `TreeInfo.firstFlag(0L)` of step 0 can loop forever; it is no
E1 row and gains no model. A timeout never establishes the divergence
bullet. Initializer termination remains `clinit_ok`'s.

**Behaviour and names.** `docs/naming.md`, "JDK models (M5)", gives each
admitted model and conformance operation. Its behaviour is the pinned
JDK's, including exact exception classes and HotSpot's intrinsics;
M5-T3 compares interpreted and compiled calls. Ownership and write-backs
are `docs/ownership.md` 5.2. Every admitted exceptional outcome occurs
before a write. In particular `arraycopy` validates whole ranges without
32-bit addition overflow, and `copyOf` returns a fresh array even at equal
length or length zero.

**M6 unsigned rows (KU1 to KU5).** This extends E1 by the following closed table of fourteen candidates, after the design's three step-0 rounds and decision "M6-T2a-r3". Admission still needs E3's reviewed listing, the runtime, conformance and activation. The 35-row M5 table, its 29 admitted models and six dropped fills above describe M5's listing; this addition does not change their verdicts.

| Part | Declaring class | Name | Exact descriptor |
|---|---|---|---|
| J | `java/lang/Integer` | `divideUnsigned` | `(II)I` |
| J | `java/lang/Integer` | `remainderUnsigned` | `(II)I` |
| J | `java/lang/Integer` | `compareUnsigned` | `(II)I` |
| J | `java/lang/Integer` | `toUnsignedLong` | `(I)J` |
| J | `java/lang/Long` | `divideUnsigned` | `(JJ)J` |
| J | `java/lang/Long` | `remainderUnsigned` | `(JJ)J` |
| J | `java/lang/Long` | `compareUnsigned` | `(JJ)I` |
| K | `kotlin/UInt` | `constructor-impl` | `(I)I` |
| K | `kotlin/ULong` | `constructor-impl` | `(J)J` |
| K | `kotlin/UByte` | `constructor-impl` | `(B)B` |
| K | `kotlin/UShort` | `constructor-impl` | `(S)S` |
| K | `kotlin/jvm/internal/Intrinsics` | `compare` | `(II)I` |
| K | `kotlin/UnsignedKt` | `uintCompare` | `(II)I` |
| K | `kotlin/UnsignedKt` | `ulongCompare` | `(JJ)I` |

**KU1's in-place boundary.** The construct grammar is a sufficient condition for the pinned kotlinc's emitted references to fall within this table; it never grants a row to a name pattern. At each of `UByte`, `UShort`, `UInt`, `ULong` and across widths it contains arithmetic with wraparound, division and remainder (`/`, `%`, `floorDiv`, `mod`), comparison, conversions among those and the signed integer types, shifts, bitwise operations and `inv`, literals and `MIN_VALUE`/`MAX_VALUE`; `while` and `do`-`while` on such comparisons and `repeat`; and ranges only in these positions:

- A test `x in r`, `x !in r`, or a `when` arm `in r` or `!in r`, with `r` written there as `a..b`, `a..<b` or `a until b`. Every pair of widths for `x` and the bounds is included.
- A loop `for (i in r)`, with `r` written there as `a..b`, `a..<b`, `a until b`, `a downTo b`, `(a..b).reversed()` or `(a downTo b).reversed()`.

The spelling is read by the function it resolves to: the pinned unsigned `rangeTo`, `rangeUntil`, `until`, `downTo` or `reversed`, not a user-defined function of the same name. Parentheses, a typed loop variable, labels, `break`/`continue`, a test saved as a Boolean, negation and a test in a `while` retain that position. `a`, `b` and `x` are expressions of the grammar; an operand outside it contributes its own references (`n!!` or `n ?: 0u` on a boxed value adds `unbox-impl`). `step 1` can fold into a listed loop: an outside spelling can still emit only listed calls, which is the harmless direction. The admitted target rule remains exact even then.

The measurements cover 243 initial shapes, 16 loop functions and 338 range functions by position, kind, width and every pair of widths, plus round 3's 26 functions (`docs/notes/kotlin-unsigned.md`). J supplies UInt/ULong comparisons and same-width division/remainder. `toUnsignedLong` has no ordinary kotlinc conversion site: kotlinc uses `i2l; ldc2_w 4294967295; land`; the row serves Java callers (and an explicit Kotlin call of that Java method). K supplies the four identity constructors, signed `Intrinsics.compare` after `iand 255`/`65535` for narrow comparisons, and `UnsignedKt`'s two comparisons for range tests and loop bounds.

Outside this grammar by name are `x in a downTo b` (and its `!in`/`when` variants), a test of any reversed range, a `for` over a reversed `until`/`..<`, a range stored in a local, passed or returned, `r.contains(x)` by name, `r step k`, and `first`, `last`, `isEmpty`, `count` or other range members. They construct a range/progression or box a value and name `URangesKt.downTo-…`, `until-…`, `reversed`, `step`, `UIntRange.<init>`, progression getters, `UProgressionUtilKt.getProgressionLastElement-…`, `UInt.box-impl` or `CollectionsKt.contains/count`: none is a row. The unsigned arrays, text, boxing, `==` against `Any`, `hashCode`, `takeHighestOneBit`, `takeLowestOneBit`, `maxOf`, `minOf`, `coerce*`, `Float` and `Double` conversions are also outside. Their calls stay unknown unless a separate existing rule already models an exact target; other instruction/type refusals still apply. `countOneBits`, rotations and zero counts can call M5's listed rows, but an unsigned result can also need K's constructor.

**One owner.** `Intrinsics.compare(II)I` belongs to task 2 alone. Task 5's intrinsics catalog labels it "KU1's K row (task 2)" and makes no independent classification; before K activation its call is `UNKNOWN_EXTERNAL`. Every other `Intrinsics` method belongs to task 5, `compare(JJ)I` included: being an edge of `ulongCompare`'s closure does not make it a root row. Every `UnsignedKt` method belongs to task 2: only `uintCompare` and `ulongCompare` are rows; the other eighteen are not. `UInt.hashCode-impl(I)I` and `equals-impl0(II)Z` satisfy G but gain no row. A multifile facade spelling such as `UComparisonsKt.maxOf-J1ME1BU` or `URangesKt.coerceAtLeast-J1ME1BU` resolves in a `___` superclass and fails E2's own-declaration rule as well as being unlisted. Even `Intrinsics`, which is public and not final, grants no row through a subclass's owner spelling.

**KU2: link and refusal order.** J links by E2 unchanged. K links only after approved v4 and M6-T2f, when CP1 to CP4/P2k have let the run through, its symbolic owner is a platform class read from the byte-pinned jar, the instruction is `invokestatic` with a `CONSTANT_Methodref`, and its exact owner/name/descriptor names the public static row declared in that owner, admitted by the second root set of KU3. L19 (a) to (d), including access and narrow argument range, still applies. A `UByte`/`UShort` constructor argument is proved in range by 3.2.3 on L19's block form: kotlinc supplies an `i2b`/`i2s` result, a `B`/`S` parameter through its boundary conversion, or a `baload`/`saload` result. An arbitrary int outside that proof never links. A constructor result is read with the ordinary B/S return boundary; the name `constructor-impl` does not make it an instance constructor.

No new method reason code is added. The run-level stops happen before the section-7 method scan. Thereafter the existing scan, unreachable check, type/structurer checks and 7.1's closure run in their existing order; every unlisted, inactive, dropped or otherwise unlinked call gives `UNKNOWN_EXTERNAL:<callee id>` at its instruction unless section 7's existing identity/record-call exception suppresses that reason. Other applicable type and instruction rows remain. Reasons use V-RSN-2's order (no `at` first, then `at`, code, detail by UTF-8), V-RSN-1's replacement and the normal template rule. This is a refusal to claim the JVM callee, not a substitute execution of an approximately matching unsigned helper.

**KU3: the second root set.** J's closures resolve in the pinned image as E3 does. For K, keep G's grammar and resolve each static edge as the pinned JVM's application loader resolves its name: a name in a package of a module of the boot layer from that module alone, a `java/` name never from the jar, any other name from the jar's root entries. Each class of the jar that G reads for a row (its owner, each edge's symbolic class and each target's declaring class) must be one that the pinned JVM derives and links, verification included (JVMS 5.3.5, 5.4.1). A failed resolution, access, derivation or link stops the render, as E3's failure rule says. P2 of the image and P2k of 2.6 establish those sources for class-path definitions; the person's approved-v4 clause places definitions otherwise. A closure outside G drops its row and its callers stay unknown. The gate re-renders M6-T2d's listing and compares exact bytes; no unlisted edge gains a model, no model throws an `Error`, and the same E3 Error analysis applies, with the derivation and linking of the jar's classes, which the application loader verifies.

At each pin the listing renders row owner and public/static flags, each closure and first outside instruction, potential initialization classes and whether their initializers have string/class `ldc` or a dynamic site, and the jar's packages and CP1–CP4 facts. It also renders the complete reach of every trusted call of the standard library. Those calls are the seven K rows, L29's four signatures, and the constructors of L35's two descriptors declared by each class of the jar that 2.6.1's library-exception sentence (KS4) makes a modeled exception class, read by that sentence at each pin and never from a list. The listing renders the reach's methods and classes and its counts of reflective loaders and of dynamic sites (`invokedynamic` and `ldc` of a dynamic constant). The render stops when a root uses an argument whose declared type is not a final class other than by a null test of it (a constructor root's receiver excepted), so that no object the caller chooses reaches a call inside a trusted call. The listing reads the sentence through the lifter's own function on a class path of the pinned jar alone and enforces this stop. The K rows and L29's four signatures stay exact lists, as their texts give them. At the measured pin the sentence models five classes, which declare nine such constructors, so the reach has twenty roots. The reach is 104 methods of 24 classes, with zero reflective loaders and zero dynamic sites (M6-T2d's listing, its `reach counts` line). the jar has 994 root classes and one versioned module descriptor, `Multi-Release: true`, no `Class-Path`, no duplicate or wrong-named class entry. These measurements are inputs to the listing, not a claim that an unrendered changed pin passes. The four constructor bodies are identity paths, `uintCompare` flips the int sign bits then calls signed `compare(II)I`, and `ulongCompare` does the long version through `compare(JJ)I`; each has finite paths. Initializers remain `clinit_ok`'s, not part of G's body closure.

**KU5: activation and the promise.** v2's externals are JDK models; it covers J and supplies no K external. This text describes both tables but does not extend v2. Until v4 is approved, M6-T2c can link J only: UInt/ULong comparisons and same-width division/remainder, equality, conversions to signed types and constants need no K row; arithmetic, shifts, bitwise operations, conversions to unsigned types, narrow comparisons, ranges and loops with K calls stay `UNKNOWN_EXTERNAL`. After approval M6-T2f may activate K, with its runtime and conformance operations (`docs/naming.md`). The person's part-(b) clause in 2.6 is the clause to carry to v4; it cites no standing condition. The promise draft's wording questions (byte-identical copies, unclaimed signed/sealed definitions, a different program class path) remain the draft's and its reviews'; 2.6 states the mechanism's precise scope. No word of `assumes` or same-behaviour changes here.

**Written fixtures read by the unsigned text (rule 3 (c)).** The inventory and reproducible `git grep` search are `docs/notes/kotlin-unsigned.md` 3 and its saved output, with complete headers and pinned branch trees. It reads both Java/Kotlin `PitByteCompare` and `AlgoLimbAdd` file parts (ordinary masked/bias arithmetic), `ConstInt`, `ConstLong` and `NamesRuntimeClasses` as search controls; `review/M3-T1a/Intrinsics.kt` (`ub-*` directly, the full header retained), `review/M3-T1c/Refusals.asm`; the generated class-path cases of `review/M4-T2a` (K1, S22/S27/S28, I5/I6, S23/S29–S37); `review/M5-T2a/Template.asm`'s no-platform user class; all four Kotlin probes and shadow of `review/M6-T2a`; and the written unsigned metadata probes on the sibling metadata branch at the recorded head. Its planned U-group catalog names are listed as unwritten, not inferred fixtures. Class-path rules apply globally to every fixture's class path; the inventory names the written constructs that exercise them, including unmarked generated review inputs. Fixture owners derive their headers again from these rules, never from the saved tool verdicts.

**The external template.** The trusted emitter writes
`JdkExternal_Template.lean` from the IR document and the checker's answer
for that document. Define `R(s)` by replacing each control character
(U+0000–U+001F and U+007F–U+009F, V-RSN-1) with U+FFFD and leaving every
other Unicode scalar unchanged. Let `D` be the set of `R(id)` for every
record in `methods`, lifted or refused, and `U` the set of `R(detail)` for
`UNKNOWN_EXTERNAL` reasons in refused IR records or rejected manifest
entries. Emit one entry for each key in `U` absent from `D`, with every
caller and reason site whose detail has that key. Duplicate reasons give
no duplicate entry or site. Compare and deduplicate after replacement;
sort keys by ascending UTF-8 bytes before escaping them for comments.
`docs/naming.md` fixes the form of the key, refusal and sites.

An entry identifies a reason-detail spelling, including its descriptor,
which can differ from the original JVM id by U+FFFD. The replacement is
lossy: two absent callees whose details have the same key get one entry
with their combined sites. If that key also matches any recorded id
after replacement, emit no entry, even when an absent callee shares the
key. Do not reconstruct replaced characters or choose a supposed original
id. Applying `R` to manifest details too makes this rule independent of
whether the checker has already applied V-RSN-1's replacement; today's
checker can still supply a raw C1 character (review round 2, N8).

The rule uses no class path, class provenance or package-name test. It
covers blocked E1 rows, unlisted methods and calls failing E2 when their
keys are absent from `D`, as well as missing classes and analysed callees
outside the run set under the same condition. A recorded callee's key
gets no entry, including a callee refused by the checker or an unlinked
call to a recorded callee. L29's translated intrinsics give no
`UNKNOWN_EXTERNAL` reason and hence no entry. A row failing E2 still
gets an entry when another call to that row links successfully, provided
its key is absent from `D`.

No entry infers a Lean model signature from a descriptor. A descriptor
does not encode whether a callee is static or needs a receiver (JVMS
§4.3.3), and these two inputs supply no call kind for an absent callee.
The user must determine the receiver, representations, reads and writes.
A constructor entry keeps `<init>` and its `(...)V` descriptor;
`V` describes its JVM return, not a model's receiver write-back.
Its receiver representation and effects also need
the user's model. The template remains metadata only.

For `review/UseKt.f(I)I` in the reviewer's `Template.asm`, extraction
without `--closure` yields the same document on all three class paths
(pinned stdlib, missing callee class, user's class). Each therefore gets
the same entry for `kotlin.ranges.RangesKt___RangesKt#coerceAtLeast(II)I`.
With `--closure` and the user's class, that callee is recorded and accepted,
so it gets no entry. An existing file at the output template path is a
user copy for preservation, including a previous generated template:
never overwrite it. To regenerate entries, the user removes or relocates
that file before running `achates lean` again.

The template is outside the promise. It contains no active declaration,
import, stub or proof placeholder. No generated module imports it and it
is neither a `lean_lib` root nor the executable root. The forbidden-word
check continues to cover the five generated modules; the template is
checked separately to be comment-only and is excluded from that modules'
substring check, since a callee id in a comment may contain such a word.
Editing a user copy never supplies a function to an accepted model. The
package check verifies the roots and absence of template imports, and no
user template bytes change model signatures or behaviour.

### 7.3 Closed-tree refusals and stops (M6)

No reason code is added. Section 7's scan order, independent rows, `at`/`line` locations, sanitizing of `detail`, deduplication and V-RSN-2 ordering continue. In particular `INVOKEDYNAMIC` and `EXCEPTION_HANDLER` are step 1; an `instanceof` whose class is in no closed tree or is not accessible to the caller stays at step 1. Only an `instanceof` of an accessible class in a closed tree is decided at step 3: it is the test of 3.2.4 or the type row `UNSUPPORTED_INSN:instanceof`. An unproved tree cast is a type row of step 3; an unlinked node constructor is step 4. An open object type is the checker's `UNSUPPORTED_TYPE`, with no line for type-class/boundary reasons and the statement's line for a forbidden flow (ownership section 7). A method is never lifted in part to retain a successful arm.

| Construct or check | Result and location | What that result means on the JVM |
|---|---|---|
| A candidate failing the class-file form of 2.6.1 | No tree mark; its ordinary abstract type is `UNSUPPORTED_TYPE`, its `instanceof` is `UNSUPPORTED_INSN:instanceof`, a cast below it is `UNSUPPORTED_INSN:checkcast` | The model establishes no closed set of possible object classes for it |
| A node with instance fields, a node whose tree has an open variant, or a recursive field-type tree | Checker's `UNSUPPORTED_TYPE:<descriptor>` by ownership 3.1 | There is no finite representation of all the node's possible fields/variants under this type rule; the other closed variants retain their own types |
| A node parameter (`this` included), result or field before v4 | Checker's `UNSUPPORTED_TYPE:<descriptor>` by ownership 3.1 | Before promise v4 this declared JVM type had no boundary comparison row; v4's boundary is ownership 3.1 |
| A sealed interface, a conventional closed hierarchy or an enum with constant bodies | Earlier type/refusal rows | The class-type closure argument does not establish the required modeled values |
| `instanceof` whose class is in no closed tree or is not accessible to the caller | `UNSUPPORTED_INSN:instanceof` at the instruction, step 1 | The target establishes no accessible closed-tree test |
| `instanceof` of an accessible class in a closed tree, failing 3.2.4's operand/same-tree condition | `UNSUPPORTED_INSN:instanceof` at the instruction, a type row of step 3 | The operand's possible classes have no admitted test against this target |
| A tree cast not proved by 6.1 | `UNSUPPORTED_INSN:checkcast` at the instruction, a type row of step 3 | The cast could throw a class-cast or linking error |
| A node-constructor call outside 6.1's linked delegation | `UNKNOWN_EXTERNAL:<callee id>` at the instruction, step 4 | The JVM call may have behavior or a linking error omitted by a delegation model |
| A call selecting a method declared on a node before v4 | When 7.1 lifts the caller and callee with `--closure`, the checker's `UNKNOWN_EXTERNAL:<callee id>` by `callee-models` at the call's `line`, with no `at` (ownership section 7); other cases follow 7.1 | Its receiver is a node boundary value, which has no model in this form |
| More than one dispatch target | Existing `UNRESOLVED_DISPATCH` at the call, step 4 | The JVM may run more than one concrete method |
| Any `invokedynamic`, including `SwitchBootstraps.typeSwitch` | Existing `INVOKEDYNAMIC` at the instruction, step 1 | Bootstrap/linking and call-site behavior have no admitted model |
| An object equality arm or identity comparison | Existing static/callee refusals for `INSTANCE` and equality; `IDENTITY` for identity | Equality can execute code; object identity is not a value comparison |
| `PermittedSubclasses` below 61.0, unreadable class bytes or an existing class-file-reader failure | CF3/CF4's tool stop, naming the class, no document | The reader has no established class-file facts; this is no modeled JVM exception |
| `Nest(C, D)` host inequality | The unlinked constructor row above | The JVM's private-member access test does not grant this call |
| A load failure, `VirtualMachineError` among causes or any other end of the Nest query | Tool stop with the method's id, no document (6.1) | The query has no usable access answer; the model claims no outcome for it |

A method that step 1 or 2 refuses gets no step-3 analysis and no type-row reason for a tree test or cast (L12). The four javac/ECJ IR goldens of `public/jpf-regression/ExDarkoFalse` and `ExDarkoTrue` retain both `UNSUPPORTED_TYPE:Ljava/lang/Object;` and `UNSUPPORTED_INSN:instanceof` for `jpf_regression.MyInteger#equals(Ljava/lang/Object;)Z`: its test target is in no closed tree. The same pair stays in `review/M4/expected/KRejects.kotlinc.txt` for `review.KRPair#equals(Ljava/lang/Object;)Z` and `KAccepts.kotlinc.txt` for `review.KAPt#equals(Ljava/lang/Object;)Z`. These goldens and pins do not move.

A node's `this` type alone does not refuse its method in 7.1. When caller and callee pass the lifter's rules with `--closure`, the checker rejects the callee for that `this` type (ownership 3.1) and its caller by `callee-models` at the call's line; `review/M6-T4a`'s `callInherited` selects `review.W#g()I`. Without `--closure`, when that callee is not an entry, 7.1's ordinary lifter refusal at the instruction applies, as for any callee outside the run.

An ordinary Link “not linked”, including its work bound, refuses the tree or `new` by the existing Link/L31 rules; an infrastructure failure follows L12's existing tool-failure rule. These outcomes must remain distinct from D12, which describes a program execution excluded by existing assumptions.

## 8. Reserved constructs

Their `k` values and the names of the members listed here are reserved. A document may not use them: V-KIND-1 reports the construct as reserved. The milestone that adds a construct fixes its members and meaning in this file, and updates the validator. The member lists are sketches (PLAN §6.1); only the kind names are reserved. A type that the IR does not have (`float`, a class that is not an object class) is not a kind: V-TYP-1 reports it; a reserved kind is reported wherever it stands. The constructs of M2 (`cmp`, `if`, `switch`, `loop`, `block`, `break`, `continue`, `outlined`, a `call` to a static method, `lcmp`), of M3 (the place `elem`, `alen`, `newarray`, `multianewarray`, `nullcmp`, the conversions `i2b`, `i2s`, `i2c` and the boundary conversions of 3.2.1, `store` to an `elem`, `check.nonnull`, `check.index`, `check.newsize`, `return` without a value, the types `B`, `S`, `C`, `[<t>` and `V`), of M4 (the type `L<class>;`, the document member `classes`, the leading parameter `this`, the place `field`, the expression `new`, `store` to a `field`, `throw`, the call of an instance method with its `dispatch`, and calls of every descriptor), and of M5 (the place `static` and the document member `constants`) are defined in sections 1, 2 and 3 and are not in this table.

| Class | `k` / value | Sketch | Milestone (PLAN §12; `plan/M<n>.md` decides) |
|---|---|---|---|
| stmt | `store` to a `static` | `place`, `value` | never in the constants subset; `MUTABLE_STATIC` |
| flag | `nullable`, `unsigned` set to `true` outside the permitted slots | Task 1's metadata text amends V-FLAG-1 for both flags (KN5); before the flag activation all true flags are reserved | M6 |

Rules that hold for the later constructs already, so that the order of effects (section 5) cannot break:
- An expression that can throw or has an effect (`call`, `new`, `newarray`, `multianewarray`, and the read of an `elem` or a `field`) appears only as the whole `value` of an `assign`, or as a statement of its own, never inside another expression. Every check that guards an expression is a statement before the statement that holds the expression, in the same array.
- A construct that contains statements holds them as an array, so the layout rule of section 9 applies.

## 9. Canonical bytes

`achates extract` run twice on the same class files writes identical bytes (PLAN §1.2). The writer's output is canonical by these rules, and a reader accepts any document that is valid JSON with the members of section 3 (any whitespace, any order of members), so a document that was edited by hand still validates.

**One limit on what a reader accepts: nesting.** A reader refuses a text whose objects and arrays nest deeper than 256 levels, the document object being level 1. It reports V-SYN-4 (section 10) alone, with `-` for the method and the empty pointer, as it reports V-SYN-1, and it reads no further: whatever the text, a reader recurses at most 256 levels. A valid M1 document nests at most 70 levels (3.4) and a valid document of M2 or M3 at most 197 (3.5), so the limit refuses no valid document. It belongs to the reader, not to the grammar of the IR: a milestone that nests deeper raises it in this paragraph, and raising it makes no valid document invalid.

1. **Text.** UTF-8 without a byte-order mark, `\n` line ends, no tabs, no trailing spaces, and exactly one `\n` after the closing `}` of the document.
2. **Numbers.** `at`, `line`, `id`, `target` and `outline` are JSON integers in decimal without sign (a label and an outline id are not negative), leading zeros, fraction or exponent. The `value` of a `const` is a JSON string of decimal digits (section 3.2), for `I` and `J` alike, because a `J` does not fit a JSON number in general (PLAN §6.1) and a rule that depends on the width is one more thing to get wrong. From M5 a constant record's `root`, array-node `id` and reference elements are non-negative JSON integers; scalar elements and values remain strings (2.7). There are no other numbers, no floating-point numbers, and no JSON `null` anywhere (the constant `null` of an array type is the string `"null"`, 3.2).
3. **Strings.** Written as UTF-8, with the escapes `\"`, `\\` and, for U+0000–U+001F, `\u00xx` (lower-case hex). No other escape, and `/` is not escaped. A string with an unpaired surrogate cannot be written: a method id with one is not an entry (2.2), a class or a field with one in a name or a descriptor cannot be written, and is still an analysed class (2.6), and the lifter replaces each unpaired surrogate and each control character of a `detail` by U+FFFD before it writes it (section 7). In M1 no string of a document holds a character that this table escapes: ids (2.2) and the details of section 7 exclude `"`, `\` and control characters, so the writer never uses the table.
4. **Members and their order.**

   | Object | Members, in this order |
   |---|---|
   | document | `schema`, `methods`, `classes`, `constants` |
   | scalar constant record | `class`, `name`, `type`, `value` |
   | array constant record | `class`, `name`, `type`, `root`, `arrays` |
   | constant array node | `id`, `type`, `elements` |
   | `static` place | `k`, `class`, `name`, `type` |
   | class | `name`, `kind`, `super`, `fields` |
   | field (of a class) | `name`, `type`, `final`, `nullable`, `unsigned` |
   | lifted method | `id`, `compiler`, `params`, `ret`, `locals`, `body`, `outlines` |
   | refused method | `id`, `compiler`, `refused` |
   | param | `name`, `type`, `nullable`, `unsigned`, `kind` (`kind` is absent for an ordinary parameter; otherwise exactly `"marker"`, 2.3) |
   | ret | `type`, `nullable`, `unsigned` |
   | local | `name`, `type` |
   | reason | `code`, `detail`, `at`, `line` |
   | `assign` | `k`, `local`, `value`, `line` |
   | `check.divisor` | `k`, `divisor`, `line` |
   | `return` | `k`, `value`, `line` (`value` is absent when the method returns `V`) |
   | `store` | `k`, `place`, `value`, `line` |
   | `check.nonnull` | `k`, `place`, `line` |
   | `check.index` | `k`, `array`, `index`, `line` |
   | `check.newsize` | `k`, `length`, `line` |
   | `call` (a statement) | `k`, `target`, `args`, `dispatch`, `line` (`dispatch` is absent for a static callee) |
   | `call` (the value of an `assign`) | `k`, `target`, `args`, `dispatch` |
   | `throw` | `k`, `class`, `line` |
   | `if` | `k`, `cond`, `then`, `else`, `line` |
   | `switch` | `k`, `selector`, `cases`, `default`, `line` |
   | case | `keys`, `body` |
   | `loop`, `block` | `k`, `id`, `body` |
   | `break`, `continue` | `k`, `target` |
   | `outlined` | `k`, `outline` |
   | outline | `id`, `body` |
   | `const` | `k`, `type`, `value` |
   | `load` | `k`, `place` |
   | `unop`, `conv` | `k`, `op`, `arg` |
   | `binop`, `cmp` | `k`, `op`, `left`, `right` |
   | `nullcmp` | `k`, `op`, `arg` |
   | `alen` | `k`, `array` |
   | `newarray` | `k`, `type`, `length` |
   | `multianewarray` | `k`, `type`, `lengths` |
   | `local` (place) | `k`, `name` |
   | `elem` (place) | `k`, `array`, `index` |
   | `field` (place) | `k`, `base`, `class`, `name` |
   | `new` | `k`, `class` |

   An optional member that does not apply is absent.
5. **Layout.** A value is written *compact* (no space and no line end outside strings, `{"a":1,"b":[2]}`) unless this rule makes it *expanded*. Expanded, and nothing else: the document; the `methods` array; each method; the `classes` array, each class record (an object) and its `fields` array when it is not empty; each of `params`, `locals`, `body`, `refused` and `outlines` when it is not empty; each outline, an object; each `if`, `switch`, `loop` and `block` statement, an object, with each of its statement arrays (`then`, `else`, `body`, `default`) when it is not empty; and, in a `switch`, `cases` when it is not empty and each case, an object, with its `body` when that is not empty. So a param, a local, a field of a class, a reason, `ret`, a `keys` array, a `cond`, a `selector`, a `lengths` array, every node inside them, and every other statement (`assign`, `store`, `check.divisor`, `check.nonnull`, `check.index`, `check.newsize`, `return`, `throw`, `call`, `break`, `continue`, `outlined`) are compact. An expanded array has each element on its own line. An expanded object has each member on its own line, written `"key": value`. Members and elements are separated by a `,` at the end of the line; the opening bracket ends the line that holds it; the closing bracket is on a line of its own. Indentation is two spaces for each enclosing expanded container. An empty array is `[]`. A later construct that holds statements joins the expanded set together with the statement arrays it holds, and the milestone that adds it says so here.
6. **Order of arrays.** `methods` by id (2.1); `params` by the descriptor; `locals` by first assignment in the text (V-LOC-1); `body` is the order of section 5, and of the structure of section 13; `outlines` by id; `cases` by the first key of each case, and `keys` ascending, as signed integers (V-SWITCH-1); `refused` by section 7; `classes` by `name` (2.1), and the `fields` of a class in the order of the class file (2.6).

## 9a. Validator rules of M5 constants

These extend the earlier rules only for 2.7 and `static`. Missing or extra members and wrong JSON kinds are V-SYN-2, unknown descriptors are V-TYP-1, and duplicate JSON members remain V-SYN-1. The following are module-test cases for M5-T1b; the record examples of 2.7 are illustrations, not yet lifted example documents of section 11.

| Rule | Requirement | Violation of 2.7's examples |
|---|---|---|
| V-CST-1 | `constants` absent or non-empty; unique triples sorted by UTF-8 bytes; exactly the set of lifted `load static` keys; names as 2.7 | duplicate the scalar record; change its name to `<clinit>`; add a record no method reads |
| V-CST-2 | Scalar string is canonical and in its descriptor range; array leaf values meet the same rule | set a `B` value to `"128"`; set a `Z` value to `"2"`; write a JSON number instead of a string |
| V-CST-3 | Node ids and order are postorder, root last, each child earlier and of exact component type; all nodes visited once, no null or sharing | change root to 0; change root elements to `[0,0]`; insert an unreachable node; a child of type `[J` in `[[I` |
| V-CST-4 | Each array length is at most 2147483647; total elements for each declaring class at most 1024 | an array of 1025 elements; two fields of D with 600 elements each |
| V-STATIC-1 | Place triple names exactly one constant; access type as 3.1; read only as whole value of `assign`; no `store static` | change `[I` to `[J` in the place; nest its load in arithmetic; store to it |

M5-T1b updates 10c's V-KIND-1 unknown-place patch from `static` (now defined) to `global` (still unknown). Its module corpus keeps the unknown-place check; the static-load and static-store violations are tested against the rows above. No lifted example or fixture golden changes.

The flat form does not increase JSON nesting with array dimensions, and keeps section 9's reader limit. The validator validates references before traversing them, so a malformed cycle cannot recurse. It checks sums exactly, not in fixed-width arithmetic. Static loads join V-HEAP-1's whole-assignment reads; V-USE-1, V-ASG-1 and other existing rules see the access type. A scalar `static` is not a reference root; an array `static` is one for the ownership checker.

## 10. Validator rules

A document is valid when no rule is violated. Every error message starts with the rule id, then the id of the method (`-` for the document), then the JSON pointer (RFC 6901) of the node, then the text: `V-DIV-1 p.A#two(IIII)I /methods/0/body/2/value/right: …`. Tests match on the rule id. A validator may report more than one rule for one fault (a wrong type also gives a signature error, say). It reports every violation it finds, and never stops at the first.

*The same JSON tree* (V-DIV-1, V-IDX-1, V-NEW-1, V-NN-1) means equal as JSON values: the same members with the same values, in whatever order and with whatever white space (section 9: a reader accepts any order of members).

The last column names one violation for the rule: the example of section 11, then a patch: `set <pointer> <json>` (replace, or add a member), `delete <pointer>`, `insert <pointer> <json>` (add an array element at that index). Applied to the example, the patch makes the validator report the rule. M1-T1b turns each into a test.

| Rule | Requirement | Violation |
|---|---|---|
| V-SYN-1 | The text is one JSON value (RFC 8259) in UTF-8 without a byte-order mark, followed by nothing but white space. No object has a member name twice. Every number is a JSON integer (no fraction, no exponent, no `-0`) | a trailing `,`; a second `"id"` in a method; `"line": 4.0` |
| V-SYN-2 | Every object has exactly the members that section 3 (or 2.3, 2.4, 3.5, 7) lists for its kind, with the JSON types given there; optional members may be absent | `add: set /methods/0/extra "x"` |
| V-SYN-3 | `at` is in 0–65535, `line` in 1–65535, and `id`, `target` and `outline` in 0–65535 | `boolean: set /methods/0/body/1/line 0` |
| V-SYN-4 | (a) The expression of every statement, at any level of nesting and in any outline (the `value` of `assign`, `store` and `return`, the `divisor` of `check.divisor`, the `length` of `check.newsize`, the `index` of `check.index` and of the place of a `store`, the `cond` of `if`, the `selector` of `switch`, and each argument of a `call`) has depth at most 64 (3.4), where a call, a heap read, `newarray` and `multianewarray` are one level above their arguments, index and counts: an argument of depth 64 makes its call 65 deep. One error for each such member that is deeper, at the pointer of that member. (b) The objects and arrays of the text nest at most 256 levels, the document object being level 1 (section 9). A deeper text gets this error alone, with `-` for the method and the empty pointer, and is read no further | An expression of depth 65 in any statement; a text of 257 nested arrays |
| V-KIND-1 | `k` of a node is a kind of its class: the places `local`, `elem`, `field`; the expressions `const`, `load`, `unop`, `binop`, `conv`, `alen`, `new`, `newarray`, `multianewarray`; the conditions `cmp`, `nullcmp`, as the `cond` of an `if` and nowhere else; the statements `assign`, `store`, `check.divisor`, `check.nonnull`, `check.index`, `check.newsize`, `return`, `throw`, `call`, `if`, `switch`, `loop`, `block`, `break`, `continue`, `outlined`; and a `call` node as the `value` of an `assign`. A reserved kind (section 8) is reported as reserved, and any other value, or a kind of another class (a `cmp` where an expression stands), as unknown | `add: set /methods/0/body/0/value/k "cmp"` |
| V-DOC-1 | `schema` is `achates-ir/0.1` | `add: set /schema "achates-ir/0.2"` |
| V-DOC-2 | `methods` is not empty; ids are pairwise different and in ascending order (2.1) | `add: set /methods []`, `refused: set /methods/1/id "p.A#aaa(II)I"`, `refused: set /methods/1/id "p.A#abs(I)I"` |
| V-ID-1 | `id` fits 2.2 | `add: set /methods/0/id "p.A.add(II)I"` |
| V-CMP-1 | `compiler` is `javac`, `ecj`, `kotlinc` or `assembler` | `add: set /methods/0/compiler "gcc"` |
| V-METH-1 | A method has the lifted members or `refused`, not both. (A method with only some of the lifted members is a V-SYN-2 error: a missing member.) | `add: set /methods/0/refused []` |
| V-SIG-1 | `params` and `ret` agree with the descriptor of `id`: count, order, types. An instance method has one entry more, first, named `this` and of the type `L<class of the id>;` (2.3); a method has it exactly when `params` has one entry more than the descriptor, and a reader tells an instance method from a static one by that count and not by a name (a parameter of a static method may be named `this`) | `add: set /methods/0/ret/type "J"` |
| V-TYP-1 | Except for a marker declaration that satisfies V-MARK-1 (10e), parameter types are `Z`, `B`, `S`, `C`, `I`, `J`, an array type (section 1: 1 to 255 dimensions and a leaf `Z`, `B`, `S`, `C`, `I` or `J`) or a class type `L<class>;` (a name with a record in `classes`, V-CLS-2); the return type is one of those or `V`; local types are `I`, `J`, an array type or a class type. (Under the M3 rules the first patch of this row, with the type `B`, is a violation of V-SIG-1 and not of this rule, since `B` is a type: section 10b replaces it.) | `add: set /methods/0/params/0/type "B"`, `materialize: set /methods/0/locals/0/type "Z"` |
| V-FLAG-1 | A true flag is allowed only in a document whose **every method**, refused methods included, has compiler `kotlinc`. `nullable` may be true only on a descriptor parameter other than the leading instance receiver, a return, or an instance field of a class record, with an array or class type. `unsigned` may be true only on a parameter, return or such field with type `B`, `S`, `I` or `J`. False flags remain valid everywhere; `this` is identified by V-SIG-1, not by a static parameter's spelling. | `add: set /methods/0/params/0/unsigned true` |
| V-NAME-1 | Names match `[A-Za-z_][A-Za-z0-9_]*` and are unique among parameters and locals | `add: set /methods/0/params/1/name "a"`, `add: set /methods/0/params/1/name "1b"` |
| V-LOC-1 | Every local is the target of some `assign`, and `locals` is in order of first assignment in the text of the method: `body`, then the body of each outline in order, the statements of an array in order and a statement before the arrays it holds (as the order of V-LBL-1) | `add: insert /methods/0/locals/0 {"name":"u","type":"I"}`, `materialize: set /methods/0/locals [{"name":"z","type":"I"},{"name":"y","type":"I"}]` |
| V-BODY-1 | `body` is not empty and cannot complete normally (3.3), and in every array of the method, the body of an outline included, no statement follows one that cannot complete normally | `add: set /methods/0/body []`, `add: insert /methods/0/body/0 {"k":"return","value":{"k":"const","type":"I","value":"0"}}` |
| V-TYPE-1 | Each operation other than `lcmp` gets operands of the types 3.2.1 gives, and a `conv` or `unop` has an `op` of its class | `add: set /methods/0/body/0/value/op "ladd"`, `long-mixed: set /methods/0/body/0/value/right/arg/op "i2l"` |
| V-USE-1 | A `load`, and every place or `alen` that names a local (the `array` of an `elem`, of an `alen` and of a `check.index`, the `base` of a `field`, the `place` of a `check.nonnull`), names a declared parameter or local | `add: set /methods/0/body/0/value/left/place/name "zz"` |
| V-USE-2 | A `load` of a local that is not a parameter, and every place or `alen` that names one (as V-USE-1 lists them), reads a local that is assigned on every path that reaches it (section 4, Assigned); the assignment of a statement does not count for the expressions of that statement | `materialize: delete /methods/0/body/0` |
| V-ASG-1 | `assign` targets a declared parameter or local that is not a `Z`, `B`, `S` or `C` parameter, and `value` has the type of the target (an array type is equal to another only by its descriptor; a class type is any class type, section 1; a heap read has the type of its place, 3.1; a `new` has the type `L<class>;`); a call node has the type of its callee's return, with `Z`, `B`, `S` and `C` read as `I` | `wide: set /methods/0/body/0/local "j"`, `boolean: set /methods/0/body/0/local "p"`, `wide: set /methods/0/body/0/value {"k":"const","type":"J","value":"1"}` |
| V-CHK-1 | The `divisor` of `check.divisor` has type `I` or `J`, and the `length` of `check.newsize` has type `I` | `boolean: insert /methods/0/body/1 {"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"p"}}}` |
| V-DIV-1 | For each `idiv`, `irem`, `ldiv`, `lrem` node in a statement `s` (in any expression that `s` holds: its `value`, `divisor`, `cond`, `selector`, `args`, `index`, `length` or `lengths`, also inside the `divisor` of a `check.divisor`), an earlier statement *of the same array as `s`* is a `check.divisor` whose `divisor` is the same JSON tree as the node's `right`, and no statement strictly between it and `s` writes a local that this tree reads; a statement writes a local when it assigns it or holds, at any depth (the outline of an `outlined` included), a statement that does | `two: delete /methods/0/body/1`, `materialize: set /methods/1/body/0/divisor {"k":"load","place":{"k":"local","name":"a"}}`, `materialize: insert /methods/1/body/1 {"k":"assign","local":"b","value":{"k":"const","type":"I","value":"0"}}` |
| V-BOOL-1 | (a) A `load` of a parameter of type `Z`, `B`, `S` or `C` occurs only as the `arg` of the conversion of its type (`ofBool`, `ofByte`, `ofShort`, `ofChar`), and only in that parameter's copy statement. (b) `toBool`, `toByte`, `toShort` and `toChar` occur only as the whole `value` of a `return`, and the one of the method's return type. (a) is about where the copies are: (c) puts them at the start of `body`, and (a) says that nothing else loads such a parameter. (c) The body starts with one copy statement per parameter of those types, in parameter order: `assign` of a local of type `I` that is not a parameter, with the value `conv` of its `of…` of `load` of that parameter | `boolean: delete /methods/0/body/0`, `boolean: set /methods/0/body/1/value/arg/place/name "p"`, `wide: set /methods/0/body/0/value {"k":"conv","op":"toBool","arg":{"k":"const","type":"I","value":"1"}}` |
| V-RET-1 | A `return` has a `value` exactly when the method does not return `V`. The value has the return type of the method (an array type: the same descriptor; a class type: any class type), and in a method that returns `Z`, `B`, `S` or `C` it is a `toBool`, `toByte`, `toShort` or `toChar` node | `add: set /methods/0/body/0/value {"k":"const","type":"J","value":"0"}`, `boolean: set /methods/0/body/1/value {"k":"load","place":{"k":"local","name":"p"}}` |
| V-CONST-1 | A `const` has type `I`, `J`, an array type or a class type. For `I` and `J` its `value` is a canonical decimal (3.2) in the range of its type; for an array type or a class type it is `null` | `add: set /methods/0/body/0/value/left {"k":"const","type":"I","value":"2147483648"}`, `add: set /methods/0/body/0/value/left {"k":"const","type":"I","value":"01"}` |
| V-RSN-1 | A refused method has at least one reason. `code` matches `[A-Z][A-Z0-9_]*`. `detail` is not empty and has no control character | `refused: set /methods/0/refused []`, `refused: set /methods/0/refused/0/code "unsup"` |
| V-RSN-2 | Reasons are in the order of section 7, and no two agree in `code`, `detail` and `at` | `refused: insert /methods/0/refused/1 {"code":"UNSUPPORTED_INSN","detail":"iflt","at":1,"line":5}`, `refused: insert /methods/2/refused/0 {"code":"FLOAT","detail":"dreturn","at":2,"line":8}` |
| V-RSN-3 | `code` is one of section 7's codes (including `VERIFIER_CHOICE`, whose `at` may be absent), with a `detail` where section 7 requires one and none where it forbids one | `refused: set /methods/0/refused/0/code "IRREDUCIBLE_CFG"`, `refused: delete /methods/0/refused/0/detail` |

V-FLAG-1's add patch violates the compiler condition because the example is javac. The slot restrictions also exclude a true nullable flag on the instance receiver named this, on an I slot or on a V return, and a true unsigned flag on an [I slot; the compiler condition excludes any true flag in a mixed-compiler document.

V-SYN-1 concerns bytes, and V-SYN-4 a depth that a patch could only reach by writing out 65 levels, so the violations of these two rules are files, not patches. The rules of the M2 constructs are in 10a.

## 10a. Validator rules of M2

The rules for the constructs of M2, in the form of section 10: each patch is applied to an example of section 11 (the `m2-…` ones), and the validator reports the rule named. The second table adds violations of rules of section 10 that only a body with control flow or calls can commit; the rule is the one of section 10 (as amended there), and a tool that reads both tables joins the violations of one rule in the order they are written. `frontend/ir` reads this section as it reads section 10 (M2-T1b).

| Rule | Requirement | Violation |
|---|---|---|
| V-COND-1 | The `cond` of an `if` is a `cmp` node whose `op` is one of `icmpeq icmpne icmplt icmpge icmpgt icmple`, and whose `left` and `right` have type `I`, or a `nullcmp` node (V-NULL-1, section 10b) | `m2-branch: set /methods/0/body/0/cond/op "icmpxx"`, `m2-branch: set /methods/2/body/0/cond/left {"k":"load","place":{"k":"local","name":"a"}}` |
| V-LBL-1 | The `id`s of the `loop`s and `block`s of a method are 0, 1, 2, … in the order of the text: `body` first, a statement before the statements it holds, the arrays of a statement in the order they are written (`then` before `else`, the cases in order, then `default`), and then the `body` of each outline in the order of `outlines` (3.5) | `m2-loops: set /methods/0/body/1/id 3`, `m2-exits: set /methods/0/body/2/body/3/id 5` |
| V-LBL-2 | The `target` of a `break` is the `id` of a `loop` or `block` that encloses the `break`, and the `target` of a `continue` is the `id` of a `loop` that encloses it; an `outlined` statement encloses the body of its outline (3.5) | `m2-loops: set /methods/0/body/1/body/3/then/0/target 7`, `m2-values: set /methods/0/body/0/body/0/then/0/then/1/k "continue"`, `m2-exits: set /methods/0/body/2/body/0/then/0/target 1` |
| V-SWITCH-1 | The `keys` of a case are not empty. Each key is a canonical decimal string (as the `value` of a `const`) in the range of `I`. No key is in two places of a `switch`. The keys of a case ascend, and the cases ascend by their first key, as signed integers | `m2-switch: set /methods/1/body/0/cases/0/keys []`, `m2-switch: set /methods/1/body/0/cases/0/keys ["01"]`, `m2-switch: set /methods/1/body/0/cases/0/keys ["2147483648"]`, `m2-switch: set /methods/1/body/0/cases/1/keys ["7"]`, `m2-switch: set /methods/1/body/0/cases/2/keys ["-2000"]` |
| V-OUT-1 | `outlines`, when it is present, is not empty and its ids are 0, 1, 2, … in order. Each outline is the `outline` of exactly one `outlined` statement, which is in `body` or in the body of an outline, and every outline is reached from `body` through such statements | `m2-outline: set /methods/0/outlines/0/id 1`, `m2-outline: set /methods/0/outlines []` |
| V-NEST-1 | No statement is at a level above 32 (3.5), in `body` or in the body of an outline | a document with an `if` nested 33 levels deep in a `body`, and one with the same nest in an outline's `body`: files, not patches |
| V-CALL-1 | A `call` has a `target` that is a method id (2.2), and `args` of the number and the types of the parameters of the callee as 3.3 says: when the callee is in the document (V-CALL-2) its ordinary `params` entries (omit only `kind: "marker"`, 10e), the receiver first for an instance method; otherwise the parameters of the descriptor of the id, taken as static, with the `arraycopy` adaptation of 7.2 for its admitted JDK target. A parameter of type `Z`, `B`, `S` or `C` takes an expression of type `I`, an array parameter an expression of the same array type, and a class parameter an expression of any class type. A call that is the `value` of an `assign` has a callee whose return is not `V`. (Before M4 every parameter was `I` or `J` and the return `I`, `J` or `Z`) | `m2-calls: insert /methods/0/body/0/value/args/1 {"k":"const","type":"I","value":"1"}`, `m2-calls: set /methods/0/body/0/value/args/0 {"k":"const","type":"J","value":"1"}`, `m2-calls: set /methods/0/body/0/value/target "p.A#flag(Z)I"` |
| V-CALL-2 | The `target` of a `call` is the id of a lifted method of the document (2.1), or an admitted JDK row (7.2). An unlisted or E3-blocked external is invalid | `m2-calls: set /methods/0/body/0/value/target "p.A#hyp(I)I"`, `m2-calls: set /methods/0/body/0/value/target "p.A#nothere(I)I"` |
| V-TYPE-2 | The operands of `lcmp` have type `J`, and the `selector` of a `switch` has type `I` | `m2-branch: set /methods/2/body/0/cond/left/left {"k":"const","type":"I","value":"0"}`, `m2-switch: set /methods/1/body/0/selector {"k":"conv","op":"i2l","arg":{"k":"load","place":{"k":"local","name":"x"}}}` |
| V-RSN-4 | `UNKNOWN_EXTERNAL`, `IRREDUCIBLE_CFG`, `NULL_ELEMENTS`, `IDENTITY`, `MUTABLE_STATIC`, `STATIC_ARRAY_WRITE` and `UNRESOLVED_DISPATCH` have an `at`, and the `detail` of `UNKNOWN_EXTERNAL` is a method id (2.2) | `m2-calls: set /methods/5/refused/0/detail "abs"`, `m2-calls: delete /methods/5/refused/0/at`, `m2-irreducible: delete /methods/0/refused/0/at` |

| Rule | Requirement | Violation |
|---|---|---|
| V-SYN-2 | as in section 10 | `m2-branch: delete /methods/0/body/0/else`, `m2-loops: set /methods/0/body/1/extra "x"` |
| V-SYN-3 | as in section 10 | `m2-loops: set /methods/0/body/1/id 65536` |
| V-KIND-1 | as in section 10 | `m2-branch: set /methods/0/body/0/cond/k "const"` |
| V-ASG-1 | as in section 10 | `m2-calls: set /methods/0/locals/0/type "J"` |
| V-RET-1 | as in section 10 | `m2-branch: set /methods/0/body/1/value {"k":"const","type":"J","value":"0"}` |
| V-LOC-1 | as in section 10 | `m2-loops: set /methods/3/locals [{"name":"i","type":"I"},{"name":"s","type":"I"}]` |
| V-BODY-1 | as in section 10 | `m2-branch: delete /methods/0/body/1`, `m2-values: insert /methods/2/body/0/then/0 {"k":"return","value":{"k":"const","type":"I","value":"0"}}` |
| V-USE-2 | as in section 10 | `m2-values: delete /methods/2/body/0/else/0`, `m2-loops: delete /methods/3/body/1` |
| V-DIV-1 | as in section 10 | `m2-values: delete /methods/3/body/0/body/0/then/1/then/0`, `m2-loops: delete /methods/1/body/2/body/1` |
| V-RSN-3 | as in section 10 | `m2-calls: set /methods/5/refused/0/code "IRREDUCIBLE_CFG"` |

V-NEST-1 concerns a depth that a patch could only reach by writing out 33 levels, so its violations are files, as those of V-SYN-1 and V-SYN-4 are.

## 10b. Validator rules of M3

The rules for the constructs of M3, in the form of 10a, for `frontend/ir` to read from M3-T1b on. The rule id in the first cell of a row is written in backticks, unlike the rows of 10 and 10a, so that a reader of the rows whose line begins with a bar and `V-` (the review set of M2-T1a counts 82 patches in the whole file) does not take these. Their patches are applied to the examples of section 11 that are marked `example-m3` (named `m3-…`): the marker is not the one of the examples of M1 and M2, so that the readers that existed before M3 (`SpecDoc` in `frontend/ir`, the lifter's and the structurer's tests, the review sets of M1-T1a and M2-T1a) do not see this section or these examples until they are changed to (`docs/notes/ir-spec-m3.md`, section 7). The rules that M3 *amends* are amended in place, in the rows of sections 10 and 10a (V-SYN-4, V-KIND-1, V-TYP-1, V-USE-1, V-USE-2, V-ASG-1, V-CHK-1, V-DIV-1, V-BOOL-1, V-RET-1, V-CONST-1, V-RSN-3, V-COND-1, V-RSN-4): their patches there are unchanged, and the second table of this section adds patches of M3 for them. **Where a patch of section 10 or 10a stops being a violation of the rule that its row names, this section says so and replaces it: one patch, V-TYP-1's first** (with the type `B` the parameter and the descriptor of the id disagree, which is V-SIG-1; it also breaks V-BOOL-1 and V-TYPE-1, since the load of a `B` parameter is not in a copy and an `iadd` takes it as an `I`). As in section 10, a patch breaks the rule that names it and may break others, and a test asks that the rule be among those reported. Each of the rules V-NN-1, V-IDX-1 and V-NEW-1 judges a node where V-HEAP-1 lets it stand; a heap read or an allocation anywhere else is reported by V-HEAP-1 alone.

| Rule | Requirement | Violation |
|---|---|---|
| `V-ELEM-1` | The array operand of an `elem`, of an `alen`, of a `check.index` (their `array`) and of a `check.nonnull` (its `place`) is a `local` place whose type is an array type (a `check.nonnull` also takes a class type): no place is nested (3.1; a nested `elem` breaks V-IDX-1 as well, since no `check.index` can have it as its `array`). The `index` of an `elem` and of a `check.index` has type `I`. The type of an `elem` is the access type of the element type of its array (3.1), and V-ASG-1, V-STORE-1 and V-TYPE-1 check what follows from it | `m3-new: set /methods/0/body/5/value/place/array {"k":"elem","array":{"k":"local","name":"g"},"index":{"k":"load","place":{"k":"local","name":"i"}}}`, `m3-arrays: set /methods/1/body/2/body/2/place/name "s"`, `m3-arrays: set /methods/3/body/2/body/2/index {"k":"load","place":{"k":"local","name":"s"}}` |
| `V-HEAP-1` | A `load` of an `elem` or of a `field`, a `new`, a `newarray` and a `multianewarray` occur only as the whole `value` of an `assign`, and in no other place: not inside another expression, and not as the `value` of a `store` or a `return`, the `divisor` of a check, an argument, a `cond`, a `selector`, an `index`, a `length` or an item of `lengths` | `m3-arrays: set /methods/1/body/2/body/5/value/right {"k":"load","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}}}`, `m3-new: set /methods/3/body/2/value {"k":"newarray","type":"[I","length":{"k":"load","place":{"k":"local","name":"n"}}}` |
| `V-NN-1` | For each `alen`, each `elem` or `field` (the place of a `store`, or the place of the heap read that is the `value` of an `assign`), each `check.index`, and each call of an instance method other than a constructor (an `<init>`) whose receiver is `load a`, on the local `a`, in a statement `s`: an earlier statement *of the same array as `s`* is a `check.nonnull` whose `place` is `a`, and no statement strictly between it and `s` writes the local `a` (a statement writes a local when it assigns it or holds, at any depth, the outline of an `outlined` included, a statement that does) | `m3-arrays: delete /methods/2/body/0`, `m3-arrays: delete /methods/0/body/1/body/0`, `m3-new: insert /methods/1/body/1 {"k":"assign","local":"a","value":{"k":"const","type":"[I","value":"null"}}` |
| `V-IDX-1` | For each `elem` in a statement `s` (the place of a `store`, or the place of the heap read that is the `value` of an `assign`): an earlier statement of the same array as `s` is a `check.index` whose `array` and `index` are the same JSON trees as the `elem`'s, and no statement strictly between it and `s` writes a local that either tree reads (the local `a` of the array too) | `m3-arrays: delete /methods/2/body/1`, `m3-arrays: set /methods/0/body/1/body/3/index {"k":"const","type":"I","value":"0"}` |
| `V-NEW-1` | For each `newarray` (its `length`) and each `multianewarray` (each item of `lengths`) in the `value` of an `assign` `s`, and for each count: an earlier statement of the same array as `s` is a `check.newsize` whose `length` is the same JSON tree as the count, and no statement strictly between it and `s` writes a local that the tree reads. The `type` of a `newarray` is an array type of one dimension; the `type` of a `multianewarray` is an array type with as many dimensions as `lengths` has items (at least two); every count has type `I` | `m3-new: delete /methods/3/body/0`, `m3-new: set /methods/2/body/2/value/lengths [{"k":"load","place":{"k":"local","name":"n"}}]`, `m3-new: set /methods/3/body/1/value/type "[[I"` |
| `V-STORE-1` | The `place` of a `store` is an `elem` or a `field`, and its `value` has the type of the place (3.1): `I` for an array of `Z`, `B`, `S`, `C` or `I` or a field of such a type, `J` for `[J` or a field `J`, for an array of arrays the row type, as the same descriptor, and for a class type any class type | `m3-arrays: set /methods/0/body/1/body/4/value {"k":"const","type":"J","value":"0"}`, `m3-arrays: set /methods/0/body/1/body/4/place {"k":"local","name":"v"}`, `m3-new: set /methods/4/body/2/value {"k":"const","type":"[J","value":"null"}` |
| `V-NULL-1` | The `op` of a `nullcmp` is `isnull` or `notnull`, and its `arg` has an array type or a class type | `m3-null: set /methods/1/body/0/cond/op "isnil"`, `m3-null: set /methods/1/body/0/cond/arg {"k":"const","type":"I","value":"0"}` |

| Rule | Requirement | Violation |
|---|---|---|
| `V-SYN-2` | as in section 10 | `m3-arrays: delete /methods/2/body/1/index`, `m3-null: set /methods/1/body/1/place/extra "x"` |
| `V-USE-1` | as in section 10 | `m3-arrays: set /methods/2/body/0/place/name "zz"` |
| `V-CHK-1` | as in section 10 | `m3-new: set /methods/3/body/0/length {"k":"const","type":"J","value":"1"}` |
| `V-KIND-1` | as in section 10 | `m3-arrays: set /methods/2/body/2/value/place/k "field"`, `m3-new: set /methods/3/body/1/value/k "new"`, `m3-null: set /methods/1/body/0/cond/k "acmpeq"` |
| `V-TYP-1` | as in section 10, with this patch in place of the first of section 10 | `add: set /methods/0/params/0/type "F"`, `m3-arrays: set /methods/0/locals/0/type "B"`, `m3-new: set /methods/3/ret/type "[F"` |
| `V-SIG-1` | as in section 10 | `m3-narrow: set /methods/3/params/0/type "I"`, `m3-arrays: set /methods/0/ret/type "I"` |
| `V-CONST-1` | as in section 10 | `m3-null: set /methods/2/body/0/value/value "0"`, `m3-null: set /methods/2/body/0/value/type "[F"` |
| `V-ASG-1` | as in section 10 | `m3-new: set /methods/3/locals/0/type "[J"` |
| `V-USE-2` | as in section 10 | `m3-new: delete /methods/0/body/2` |
| `V-DIV-1` | as in section 10 | `m3-arrays: set /methods/2/body/1/index {"k":"binop","op":"idiv","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"load","place":{"k":"local","name":"j"}}}` |
| `V-BOOL-1` | as in section 10 | `m3-narrow: delete /methods/3/body/0`, `m3-narrow: set /methods/3/body/1/value/op "toShort"` |
| `V-RET-1` | as in section 10 | `m3-arrays: set /methods/0/body/2 {"k":"return","value":{"k":"const","type":"I","value":"0"}}`, `m3-null: delete /methods/2/body/0/value` |
| `V-BODY-1` | as in section 10 | `m3-arrays: delete /methods/0/body/2` |
| `V-COND-1` | as in 10a | `m3-null: set /methods/1/body/0/cond {"k":"cmp","op":"icmpeq","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"0"}}` |
| `V-CALL-1` | as in 10a | `m3-arrays: insert /methods/2/body/0 {"k":"call","target":"p.A#fill([II)V","args":[{"k":"load","place":{"k":"local","name":"a"}},{"k":"const","type":"I","value":"0"}]}` |
| `V-RSN-3` | as in section 10 | `m3-refused: set /methods/2/refused/0/detail "anewarray"` |
| `V-RSN-4` | as in 10a | `m3-refused: delete /methods/2/refused/0/at` |

## 10c. Validator rules of M4

The rules for the constructs of M4, in the form of 10b, for `frontend/ir` to read from M4-T1b on. The rule id in the first cell of a row is written in backticks, as in 10b, so that a reader of the rows whose line begins with a bar and `V-` (the review set of M2-T1a counts 82 patches in the whole file) does not take these. Their patches are applied to the examples of section 11 that are marked `example-m4` (named `m4-…`), and, for the replacements below, to the older examples that they name: the marker of the new examples is not the one of the examples of M1 to M3, so that the readers that existed before M4 do not see this section or these examples until they are changed to (`docs/notes/ir-spec-m4.md`, section 6). The rules that M4 *amends* are amended in place, in the rows of sections 10, 10a and 10b (V-KIND-1, V-SIG-1, V-TYP-1, V-FLAG-1, V-USE-1, V-ASG-1, V-RET-1, V-CONST-1, V-RSN-3, V-CALL-1, V-RSN-4, V-ELEM-1, V-HEAP-1, V-NN-1, V-STORE-1, V-NULL-1): their patches there are unchanged, and the second table of this section adds patches of M4 for them. **Four patches stop being violations of the rule that their row names, and this section replaces them** (the patches are counted per rule over the three tables, as the test counts them): the third and the fourth of V-CALL-1 (`p.A#flag(Z)I` as the target of the call in `m2-calls`, and `fill([II)V` with an array and an `int` in `m3-arrays`, are valid calls now) and the third and the fourth of V-KIND-1 (`field` and `new` are kinds now, so `m3-arrays` and `m3-new` break V-SYN-2 instead). As in section 10, a patch breaks the rule that names it and may break others, and a test asks that the rule be among those reported. The rules V-FIELD-1, V-NN-1 and V-NEW-2 judge a node where V-HEAP-1 lets it stand; a heap read or an allocation anywhere else is reported by V-HEAP-1 alone. A reader reads `classes` before the methods, as V-FIELD-1 and V-TYP-1 need the records.

| Rule | Requirement | Violation |
|---|---|---|
| `V-CLS-1` | `classes`, when present, is not empty; its records are in ascending order of `name` (UTF-8 bytes), no name twice; each has exactly the members of 2.6; `kind` is `final`, `class`, `abstract` or `interface`; `name` and `super` follow the rule of 2.2 for a class name; in `fields` no `name` is twice, each `name` follows the rule of 2.2 for a method name, each `type` is a field descriptor (JVMS §4.3.2), `final`, `nullable` and `unsigned` are booleans; the flags obey V-FLAG-1 | `m4-objects: set /classes/0/kind "open"`, `m4-objects: insert /classes/0/fields/1 {"name":"x","type":"I","final":false,"nullable":false,"unsigned":false}`, `m4-objects: set /classes/0/fields/0/type "Q"`, `m4-dispatch: insert /classes/1 {"name":"p.A$Sq","kind":"final","super":"java.lang.Object","fields":[]}` |
| `V-CLS-2` | Every class that a type `L<c>;` names in an ordinary `params` entry, a `ret` or `locals` entry or in a `const`, and the `class` of every `field` place, of every `new` and of every `throw`, has a record in `classes` (a `throw` alone may name a predefined class, which has none, 3.3: a predefined class is no object class, so no type, `const`, `field` place or `new` names one); every record is reached from those, by the `super` of a record that has one, by the type of a field of a record, or by rule 4 of the class set (2.6): a record is reached when its `super` is a reached record of kind `class` whose chain of `super` members, through records, does not end at a predefined class (the record of an object class: V-THROW-1 reads a chain the same way), and the record reached so is a root of the same reach in turn; and `classes` is present exactly when some method names a class | `m4-objects: delete /classes`, `m4-throw: set /classes/0/name "p.A$Other"`, `m4-refused: set /classes [{"name":"p.A$Box","kind":"final","super":"java.lang.Object","fields":[]}]`, `m4-leaf: set /classes/2/super "java.lang.Object"`, `m4-leaf: set /classes/0/kind "final"` |
| `V-FIELD-1` | The `base` of a `field` is a `local` place whose type is a class type; its `class` has a record, and is the class of the base's type or one of its superclasses, found through the `super` members of the records; the record lists a field `name`; and that field's `type` is `Z`, `B`, `S`, `C`, `I`, `J`, an array of a primitive leaf, or a class type that has a record. The type of the place is the access type of that field (3.1) | `m4-objects: set /methods/2/body/1/value/place/name "v"`, `m4-objects: set /methods/2/body/1/value/place/class "p.B"`, `m4-objects: set /methods/3/body/1/value/place/base {"k":"local","name":"t1"}`, `m4-objects: set /classes/0/fields/1/type "F"` |
| `V-NEW-2` | The `class` of a `new` has a record whose `kind` is `final` or `class`, and the `new` has the type `L<class>;` (V-ASG-1) | `m4-objects: set /classes/0/kind "abstract"`, `m4-objects: set /methods/4/body/0/value/class "p.B"` |
| `V-THROW-1` | The `class` of a `throw` is a predefined class (2.6), or has a record in `classes` such that the first class without a record in its chain of `super` members is a predefined class | `m4-throw: set /methods/0/body/0/then/0/class "java.io.IOException"`, `m4-throw: set /classes/0/super "java.lang.Error"` |
| `V-CALL-3` | `dispatch` is present exactly when the callee (V-CALL-2) is a lifted method with a receiver (an admitted JDK row has none; V-SIG-1: its `params` has one entry more than the descriptor of its id), and is then `exact` or `cha`; the first `arg` of such a call is a `load` of a `local` place | `m4-dispatch: delete /methods/1/body/1/value/dispatch`, `m4-dispatch: set /methods/2/body/4/value/dispatch "maybe"`, `m4-args: set /methods/4/body/0/value/dispatch "exact"`, `m4-objects: set /methods/7/body/1/value/args/0 {"k":"const","type":"Lp/A;","value":"null"}` |

| Rule | Requirement | Violation |
|---|---|---|
| `V-SYN-2` | as in section 10 | `m4-objects: set /methods/3/body/1/value/place/extra "x"`, `m4-dispatch: delete /classes/0/fields` |
| `V-KIND-1` | as in section 10, and the replacements of the two patches above | `m3-arrays: set /methods/2/body/2/value/place/k "global"`, `m3-new: set /methods/3/body/1/value/k "newobject"` |
| `V-SIG-1` | as in section 10 | `m4-objects: set /methods/3/params/0/name "self"`, `m4-objects: set /methods/3/params/0/type "Lp/B;"` |
| `V-TYP-1` | as in section 10 | `m4-objects: set /methods/3/locals/0/type "Ljava/lang/String;"` |
| `V-FLAG-1` | as in section 10 | `m4-objects: set /classes/0/fields/0/unsigned true` |
| `V-USE-1` | as in section 10 | `m4-objects: set /methods/3/body/1/value/place/base/name "zz"` |
| `V-USE-2` | as in section 10 | `m4-objects: delete /methods/4/body/0` |
| `V-ASG-1` | as in section 10 | `m4-objects: set /methods/4/locals/0/type "[I"` |
| `V-RET-1` | as in section 10 | `m4-objects: set /methods/4/body/5/value {"k":"const","type":"I","value":"0"}` |
| `V-CONST-1` | as in section 10 | `m4-objects: set /methods/4/body/1/value {"k":"const","type":"Lp/A;","value":"0"}` |
| `V-STORE-1` | as in 10b | `m4-objects: set /methods/1/body/5/value {"k":"const","type":"J","value":"0"}`, `m4-objects: set /methods/1/body/1/place {"k":"local","name":"x"}` |
| `V-HEAP-1` | as in 10b | `m4-objects: set /methods/3/body/2/value {"k":"load","place":{"k":"field","base":{"k":"local","name":"this"},"class":"p.A","name":"x"}}` |
| `V-NN-1` | as in 10b | `m4-objects: delete /methods/2/body/0`, `m4-dispatch: delete /methods/1/body/0`, `m4-objects: insert /methods/3/body/1 {"k":"assign","local":"this","value":{"k":"const","type":"Lp/A;","value":"null"}}` |
| `V-CALL-1` | as in 10a, and the replacements of the two patches above | `m2-calls: set /methods/0/body/0/value/target "p.A#gcd(II)I"`, `m3-arrays: insert /methods/2/body/0 {"k":"call","target":"p.A#fill([II)V","args":[{"k":"load","place":{"k":"local","name":"a"}}]}`, `m4-args: set /methods/6/body/0/value/target "p.A#fill([II)V"` |
| `V-BODY-1` | as in section 10 | `m4-throw: insert /methods/2/body/2 {"k":"return","value":{"k":"const","type":"I","value":"0"}}` |
| `V-RSN-3` | as in section 10 | `m4-refused: set /methods/3/refused/0/detail "x"` |
| `V-RSN-4` | as in 10a | `m4-refused: delete /methods/3/refused/0/at` |

## 10d. Validator rules for M5 JDK calls

These additions apply from M5-T2c. They add no member or kind. The call
rows above include the admitted platform targets; the reader uses the
fixed 7.2 table, never a platform method record or class-file lookup.

| Rule | Requirement | Violation |
|---|---|---|
| `V-JDK-1` | An admitted external target has no `dispatch`; its arguments and result have 7.2's types. `arraycopy` has five arguments, positions 0 and 2 loads of locals of the same `[I`, `[J`, `[B`, `[S`, `[C` or `[Z` type and the others `I`; its result is `V`. A target with a record is judged as that record under V-CALL-2, not as an external | Add `dispatch: exact` to a JDK call; give `arraycopy` `[I` and `[J` operands |
| `V-JDK-2` | Every array argument is a local load guarded by an earlier `check.nonnull` of the same local in the same statement array, with no intervening assignment to that local (including assignments in nested statements/outlines), as V-NN-1 judges other checks. For narrow scalar parameters the argument is in range under 3.2.3. These rules also apply to calls in unreachable statements | Delete the null check of a `copyOf` argument; pass constant 300 to `fill([BB)V` |

E2 checks the original instruction's reference kind and access in the
lifter. The IR holds the result of that link, not a class-file reference
kind that a reader could re-resolve. V-CALL-1, V-CALL-2 and V-JDK-1/2
reject every external spelling or argument form outside the fixed models.
V-HEAP-1 and V-DIV-1 still govern the placement and evaluation of calls.

## 10e. Validator rules for M6 default-argument markers

These rules implement the declaration and call shape of 2.3 and L40 in M6-T3b. V-SIG-1 still counts the marker and compares its descriptor; V-TYP-1 permits the two marker descriptors only on the marked declaration; V-CLS-2 and 2.6's class set omit that declaration; V-CALL-1 compares `args` with the ordinary parameters only. V-SYN-2 permits the optional `kind` member only on a parameter, with the value `"marker"`; it is absent otherwise. No statement kind or ordinary type is added. The source conditions (`ACC_SYNTHETIC`, no instruction naming the slot, and `aconst_null` immediately before a call that is no branch target) are checked by L40 against bytes, not reconstructed by a validator that reads IR alone. As with `dispatch`, the declaration states a source fact whose structural consequences the validator checks.

The example below is marked `example-m6-default`, so readers of M1 to M5's example fences and violation rows do not consume a construct that M6-T3b has not implemented. The existing examples and violation patches retain their bytes. A reader implementing this extension adds this fence and the following rows to its tests.

| Rule | Requirement | Violation |
|---|---|---|
| `V-MARK-1` | At most one parameter has `kind: "marker"`, and it is the last descriptor parameter, never the receiver. A static method (V-SIG-1's count) has a name ending in `$default` and marker descriptor `Ljava/lang/Object;`; an instance method has name `<init>` and marker descriptor `Lkotlin/jvm/internal/DefaultConstructorMarker;`. Both flags on the marker are `false`. | `m6-default: set /methods/0/params/0/kind "marker"`, `m6-default: set /methods/0/id "p.A#d(ILjava/lang/Object;)I"`, `m6-default: set /methods/0/params/1/nullable true` |
| `V-MARK-2` | No name reference in `body` or any outline names a marked parameter: neither a `local` place in any expression or check nor the target `local` of an `assign`. The marker has no state value or assignment, even in unreachable IR. | `m6-default: set /methods/0/body/0/value/place/name "marker"`, `m6-default: insert /methods/0/body/0 {"k":"assign","local":"marker","value":{"k":"const","type":"[I","value":"null"}}` |
| `V-CALL-1` | For a marked callee, `args` has exactly its ordinary parameters, with the same order and type rules as 3.3; the marker has no argument. Unmarked callees and JDK rows keep their existing arity rules. | `m6-default: insert /methods/1/body/0/value/args/1 {"k":"const","type":"[I","value":"null"}`, `m6-default: delete /methods/1/body/0/value/args/0` |
| `V-TYP-1` | The marker declaration exception applies only when V-MARK-1 holds. Every ordinary type occurrence still follows section 1 and V-CLS-2; the exception supplies no expression, local, field or result type and no class record. | `m6-default: delete /methods/0/params/1/kind`, `m6-default: insert /methods/1/locals/1 {"name":"m","type":"Ljava/lang/Object;"}` |

The first row means that the JVM's last argument is the erased marker of one of L40's two method forms; the second keeps its value inaccessible in the IR as in that bytecode. The call row means that the omitted last JVM argument is the effect-free null push of L40, while the remaining argument evaluations and callee execution keep section 4's meaning. The type row means that admitting this declaration gives no additional permission for JVM `Object` or `DefaultConstructorMarker` values in a modeled computation; ordinary type rules, including source classification of an analysed lookalike, are unchanged.

<!-- example-m6-default: valid/m6-default -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#d$default(ILjava/lang/Object;)I",
      "compiler": "assembler",
      "params": [
        {"name":"x","type":"I","nullable":false,"unsigned":false},
        {"name":"marker","type":"Ljava/lang/Object;","nullable":false,"unsigned":false,"kind":"marker"}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"x"}}}
      ]
    },
    {
      "id": "p.A#use(I)I",
      "compiler": "assembler",
      "params": [
        {"name":"x","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"t1","value":{"k":"call","target":"p.A#d$default(ILjava/lang/Object;)I","args":[{"k":"load","place":{"k":"local","name":"x"}}]}},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}}}
      ]
    }
  ]
}
```

Here `d$default` comes from a static synthetic `iload_0; ireturn` method; `use` comes from `iload_0; aconst_null; invokestatic p/A.d$default(ILjava/lang/Object;)I; ireturn`, with no branch target at the invocation. The JVM returns x. The helper's marker entry is `REJECTED` with `UNSUPPORTED_TYPE:Ljava/lang/Object;` without `at` or `line`, and its model takes x only. `use` is accepted and calls that model; it has no marker parameter and its manifest lists only its own words. This example specifies the new shape; T0 checks the existing fences, and M6-T3b's module tests check this one against its implementation.

## 10f. Validator rules for closed class trees (M6)

This section implements 2.6.1's one table and rule, and 6.1's must-analysis. Its rule ids are in backticks and its examples are marked `example-m6`; the existing readers of sections 10 to 10d and earlier example markers retain their executable patch sets. No commentary is inserted into an older Violation column. A patch below is an executable `set`, `delete` or `insert` on the example it names, and may violate further rules too. The hierarchy consumer task adds these readers/tests when it implements the extension. Unmarked records retain the earlier rules and the earlier valid documents retain their meaning.

**V1 to V6.** These are the one statement of the six checks, word for word from the approved design. Each is a condition on **each marked record**, read from that record, its list and the records they name. “Marked” and “list” mean `sealed: true` and `permitted` of 2.6.1. Validate the members and references before following chains; use visited names, so a malformed document's cycle terminates with a violation rather than recursion.

| Check | Requirement | Violation |
|---|---|---|
| `V-SEAL-1` (V1) | Its kind is `abstract`. | `m6-tree: set /classes/3/kind "final"` |
| `V-SEAL-2` (V2) | Its list has at least one entry, names no class twice, and each name in it has a record. | `m6-tree: set /classes/3/permitted []`, `m6-tree: insert /classes/3/permitted/2 "r.B"`, `m6-tree: set /classes/3/permitted/1 "r.Missing"` |
| `V-SEAL-3` (V3) | The record of each name in its list has it as `super`. | `m6-tree: insert /classes/3/permitted/2 "r.S"` |
| `V-SEAL-4` (V4) | The record of each name in its list is marked or of kind `final` (by V1, not both). | `m6-tree: set /classes/1/kind "class"` |
| `V-SEAL-5` (V5) | Its `super` is `java.lang.Object`, or a marked record whose list names it. | `m6-tree: set /classes/2/super "r.B"` |
| `V-SEAL-6` (V6) | Its chain of `super` members, through marked records, reaches a record whose `super` is `java.lang.Object`: it is on no cycle and below none. | `m6-unmarked-cycle: set /classes/0 {"name":"r.S","kind":"abstract","super":"r.S","fields":[],"sealed":true,"permitted":["r.S"]}` |

The equivalence proof uses 2.6.1's table only: V5/V6 put a marked record below a root, V1 to V4 give that tree the table's clauses; conversely those clauses give V1 to V5 and the finite membership iteration with one `super` per name gives V6. V-CLS-1 fixes one record per name, and V3 prevents two different parents. The approved measurements are recorded in `docs/notes/m6-t4a-r3.md` section 1 and r4 section 1 (38,196,340 documents and 31 plants in the latter), with the reviewer's additional 1,100,008 documents in round 5. They are evidence, not alternative definitions.

| Rule | Requirement | Violation |
|---|---|---|
| `V-SEAL-SYN-1` | 2.6's class-record members are extended only by the pair `sealed: true`, `permitted: array of strings`, with class names of 2.2; neither member occurs alone. V-CLS-1's order/uniqueness and ordinary field rules continue. | `m6-tree: delete /classes/3/sealed`, `m6-tree: set /classes/3/sealed false`, `m6-tree: set /classes/3/permitted "r.B"` |
| `V-CLS-2` | Apply 2.6.1's addition to the reach of V-CLS-2 through `permitted` (rule 5). Its earlier seeds and requirements remain. | `m6-tree: delete /classes/1` |
| `V-TEST-1` | `test` has exactly the members and type of 3.2.4; `arg` has a class type C and the named class P is in the same tree. It has depth 1 plus its argument and is subject to V-SYN-4. V-USE-1 and V-USE-2 read all loads inside it. | `m6-tree: set /methods/0/body/1/cond/left/arg {"k":"const","type":"I","value":"0"}`, `m6-tree: set /methods/0/body/1/cond/left/class "r.Other"` |
| `V-NARROW-1` | The optional assignment member and its source/target are exactly 3.3's `narrow` form, and 6.1's structured must-analysis proves its target class for its source local at this point. The ordinary assignment/type rules continue; no unmarked assignment permits a downward flow by projection. | `m6-tree: set /methods/0/body/1/cond/op "icmpeq"`, `m6-tree: set /methods/0/body/1/then/0/narrow false`, `m6-tree: set /methods/0/body/1/then/0/value {"k":"const","type":"Lr/S;","value":"null"}` |

The checker still judges ownership/type-class/boundary restrictions; a validator does not invent class-file access facts. It does check the must-analysis on documents a lifter did not write, so a hand-written document cannot claim a proof by setting a flag. `test` adds an expression kind under V-KIND-1 and `narrow` an optional assignment member under V-SYN-2; the limits, effect order and the other patches of those rules stay as before. The canonical member orders are 2.6.1, 3.2.4 and 3.3; omission on old documents keeps their bytes.

## 10g. Validator rules for M6 unsigned boundaries and calls

These are amendments for the flag and row activations named in section 0. They add no member or node kind. Until an activation, its true flag or external target remains outside that implementation's subset. Section 10's historical Violation cells and all earlier example documents and executable patches remain unchanged; they are the older rules' regression inputs, not prose annotations of this amendment.

- **V-FLAG-1, unsigned boundaries.** The permitted true-flag slots and the compiler condition are those of section 10's V-FLAG-1 as task 1's metadata text amends it (KN5); this section adds no separate slot rule. No flag member is permitted on a local, expression, call or constant record (V-SYN-2). A true `unsigned` waives none of V-FLAG-1's rules for `nullable`. The validator reads the document, not metadata: it establishes the legal positions and representations, not that a supplied flag came from the bytecode. KN's reader/match is the lifter's responsibility.
- **V-CALL-1/2 and V-JDK-1/2, row amendment.** An external scalar target must be an activated, E3-admitted exact row of 7.2, with no method record or `dispatch`. J and K each use their exact descriptor count, parameter order, scalar types and result. I/J arguments have those expression types; B/S constructor arguments have the ordinary I access type and are proved in range by 3.2.3, as for M5's narrow fill. B/S call results have their ordinary boundary-to-I reading (3.3, L19). A target with a lifted method record is judged as that record, never inferred to be external from its name. Unlisted/inactive targets fail V-CALL-2, a dispatch or wrong external signature fails V-JDK-1, and a narrow argument without the proof fails V-JDK-2. Calls in unreachable statement arrays obey these same rules.
- **V-HEAP-1 and V-DIV-1.** Each non-void call remains the whole value of an `assign`; arguments obey the existing expression/depth rules. A divide/remainder row performs its own divisor check and needs no preceding `check.divisor`; partial arithmetic expression nodes still need that guard. No true unsigned flag changes an operand's expression type or makes a signed partial operation unsigned.
- **V-RSN-1/2/3/4.** Unknown calls retain their existing code, detail and instruction-site constraints and order. CP1 to CP4 and P2k never produce a refused method, reason record, synthetic class record or partial document, so no validator reason code is added for them. The validator makes no class-path lookup; it cannot certify their pre-lift checks from a supplied document.

## 11. Examples

Each example is a complete document in canonical form (section 9) with the Java source it was written from. The documents were derived from the JVMS (the instruction semantics of §6.5) and `javap -c -l` of the compiled source (`javac --release 21 -g`). They were then checked: each is valid under section 10, each patch of the table in section 10 is reported by the rule it names, and the value of every lifted method was compared with the JVM on edge inputs (`docs/notes/ir-spec-check.md`). M1-T1b turns the documents and the violations into tests under `frontend/ir/src/test/resources/ir/`. Together the valid examples contain every node kind of section 3 and every operation of 3.2.1.

`add`: one operation, no check.

<!-- source: add -->
```java
package p;
public class A {
    public static int add(int a, int b) { return a + b; }
}
```
<!-- example: valid/add -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#add(II)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false},
        {"name":"b","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"return","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}},"line":3}
      ]
    }
  ]
}
```

`two`: two divisions in one expression. Both checks come first, in bytecode order, and the divisions stay in the expression (section 5).

<!-- source: two -->
```java
package p;
public class A {
    public static int two(int a, int b, int c, int d) {
        return a / b + c / d;
    }
}
```
<!-- example: valid/two -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#two(IIII)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false},
        {"name":"b","type":"I","nullable":false,"unsigned":false},
        {"name":"c","type":"I","nullable":false,"unsigned":false},
        {"name":"d","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"b"}},"line":4},
        {"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"d"}},"line":4},
        {"k":"return","value":{"k":"binop","op":"iadd","left":{"k":"binop","op":"idiv","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}},"right":{"k":"binop","op":"idiv","left":{"k":"load","place":{"k":"local","name":"c"}},"right":{"k":"load","place":{"k":"local","name":"d"}}}},"line":4}
      ]
    }
  ]
}
```

`boolean`: a `boolean` parameter and return (D10). Each `Z` parameter is copied to an `int` local at entry (L7), and the return leaves through `toBool`. `mixed` has a `Z` parameter between an `int` and a `long`; only the `Z` is copied.

<!-- source: boolean -->
```java
package p;
public class A {
    public static boolean idz(boolean p) { return p; }
    public static boolean mixed(int a, boolean p, long b) { return p ^ true; }
    public static boolean nb(boolean p, boolean q) { return p & q; }
}
```
<!-- example: valid/boolean -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#idz(Z)Z",
      "compiler": "javac",
      "params": [
        {"name":"p","type":"Z","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"Z","nullable":false,"unsigned":false},
      "locals": [
        {"name":"p_1","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"p_1","value":{"k":"conv","op":"ofBool","arg":{"k":"load","place":{"k":"local","name":"p"}}}},
        {"k":"return","value":{"k":"conv","op":"toBool","arg":{"k":"load","place":{"k":"local","name":"p_1"}}},"line":3}
      ]
    },
    {
      "id": "p.A#mixed(IZJ)Z",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false},
        {"name":"p","type":"Z","nullable":false,"unsigned":false},
        {"name":"b","type":"J","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"Z","nullable":false,"unsigned":false},
      "locals": [
        {"name":"p_1","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"p_1","value":{"k":"conv","op":"ofBool","arg":{"k":"load","place":{"k":"local","name":"p"}}}},
        {"k":"return","value":{"k":"conv","op":"toBool","arg":{"k":"binop","op":"ixor","left":{"k":"load","place":{"k":"local","name":"p_1"}},"right":{"k":"const","type":"I","value":"1"}}},"line":4}
      ]
    },
    {
      "id": "p.A#nb(ZZ)Z",
      "compiler": "javac",
      "params": [
        {"name":"p","type":"Z","nullable":false,"unsigned":false},
        {"name":"q","type":"Z","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"Z","nullable":false,"unsigned":false},
      "locals": [
        {"name":"p_1","type":"I"},
        {"name":"q_1","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"p_1","value":{"k":"conv","op":"ofBool","arg":{"k":"load","place":{"k":"local","name":"p"}}}},
        {"k":"assign","local":"q_1","value":{"k":"conv","op":"ofBool","arg":{"k":"load","place":{"k":"local","name":"q"}}}},
        {"k":"return","value":{"k":"conv","op":"toBool","arg":{"k":"binop","op":"iand","left":{"k":"load","place":{"k":"local","name":"p_1"}},"right":{"k":"load","place":{"k":"local","name":"q_1"}}}},"line":5}
      ]
    }
  ]
}
```

`long-mixed`: `int` and `long` together, `i2l` and `l2i`, a shift whose count came from a `long`.

<!-- source: long-mixed -->
```java
package p;
public class A {
    public static long conv(int a, long b) { return a + b + (int) b; }
    public static long lshift(long a, int n) { return a >>> n; }
    public static int sh(int a, long n) { return a << (int) n; }
}
```
<!-- example: valid/long-mixed -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#conv(IJ)J",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false},
        {"name":"b","type":"J","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"J","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"return","value":{"k":"binop","op":"ladd","left":{"k":"binop","op":"ladd","left":{"k":"conv","op":"i2l","arg":{"k":"load","place":{"k":"local","name":"a"}}},"right":{"k":"load","place":{"k":"local","name":"b"}}},"right":{"k":"conv","op":"i2l","arg":{"k":"conv","op":"l2i","arg":{"k":"load","place":{"k":"local","name":"b"}}}}},"line":3}
      ]
    },
    {
      "id": "p.A#lshift(JI)J",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"J","nullable":false,"unsigned":false},
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"J","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"return","value":{"k":"binop","op":"lushr","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"n"}}},"line":4}
      ]
    },
    {
      "id": "p.A#sh(IJ)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false},
        {"name":"n","type":"J","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"return","value":{"k":"binop","op":"ishl","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"conv","op":"l2i","arg":{"k":"load","place":{"k":"local","name":"n"}}}},"line":5}
      ]
    }
  ]
}
```

`materialize`: the freshness rule (L3) and `dup` (L2). `post` and `late` need a temporary; `chain` and `lchain` are `dup` and `dup2`, and copy a pure tree.

<!-- source: materialize -->
```java
package p;
public class A {
    public static int post(int x) { return x++ + x; }
    public static int chain(int x) {
        int y;
        int z = y = x + 1;
        return z + y;
    }
    public static int late(int a, int b) { return a / b + (b = 0); }
    public static long lchain(long x) {
        long y;
        long z = y = x << 3;
        return z + y;
    }
}
```
<!-- example: valid/materialize -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#chain(I)I",
      "compiler": "javac",
      "params": [
        {"name":"x","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"y","type":"I"},
        {"name":"z","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"y","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"x"}},"right":{"k":"const","type":"I","value":"1"}},"line":6},
        {"k":"assign","local":"z","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"x"}},"right":{"k":"const","type":"I","value":"1"}},"line":6},
        {"k":"return","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"z"}},"right":{"k":"load","place":{"k":"local","name":"y"}}},"line":7}
      ]
    },
    {
      "id": "p.A#late(II)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false},
        {"name":"b","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"}
      ],
      "body": [
        {"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"b"}},"line":9},
        {"k":"assign","local":"t1","value":{"k":"binop","op":"idiv","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}},"line":9},
        {"k":"assign","local":"b","value":{"k":"const","type":"I","value":"0"},"line":9},
        {"k":"return","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"t1"}},"right":{"k":"const","type":"I","value":"0"}},"line":9}
      ]
    },
    {
      "id": "p.A#lchain(J)J",
      "compiler": "javac",
      "params": [
        {"name":"x","type":"J","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"J","nullable":false,"unsigned":false},
      "locals": [
        {"name":"y","type":"J"},
        {"name":"z","type":"J"}
      ],
      "body": [
        {"k":"assign","local":"y","value":{"k":"binop","op":"lshl","left":{"k":"load","place":{"k":"local","name":"x"}},"right":{"k":"const","type":"I","value":"3"}},"line":12},
        {"k":"assign","local":"z","value":{"k":"binop","op":"lshl","left":{"k":"load","place":{"k":"local","name":"x"}},"right":{"k":"const","type":"I","value":"3"}},"line":12},
        {"k":"return","value":{"k":"binop","op":"ladd","left":{"k":"load","place":{"k":"local","name":"z"}},"right":{"k":"load","place":{"k":"local","name":"y"}}},"line":13}
      ]
    },
    {
      "id": "p.A#post(I)I",
      "compiler": "javac",
      "params": [
        {"name":"x","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"local","name":"x"}},"line":3},
        {"k":"assign","local":"x","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"x"}},"right":{"k":"const","type":"I","value":"1"}},"line":3},
        {"k":"return","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"t1"}},"right":{"k":"load","place":{"k":"local","name":"x"}}},"line":3}
      ]
    }
  ]
}
```

`wide`: `i += 200` is `iinc_w` (L6). A parameter is assigned.

<!-- source: wide -->
```java
package p;
public class A {
    public static int wide(int i) {
        i += 200;
        return i;
    }
}
```
<!-- example: valid/wide -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#wide(I)I",
      "compiler": "javac",
      "params": [
        {"name":"i","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"assign","local":"i","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"200"}},"line":4},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"i"}},"line":5}
      ]
    }
  ]
}
```

`constants`: `ldc` and `ldc2_w` at the ends of the ranges, `lconst_1`, `lneg`.

<!-- source: constants -->
```java
package p;
public class A {
    public static long neg(long x) { return -x + 1L; }
    public static int mask(int x) { return (x & 0x7fffffff) + -2147483648; }
    public static long flip(long x) { return x ^ -9223372036854775808L; }
}
```
<!-- example: valid/constants -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#flip(J)J",
      "compiler": "javac",
      "params": [
        {"name":"x","type":"J","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"J","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"return","value":{"k":"binop","op":"lxor","left":{"k":"load","place":{"k":"local","name":"x"}},"right":{"k":"const","type":"J","value":"-9223372036854775808"}},"line":5}
      ]
    },
    {
      "id": "p.A#mask(I)I",
      "compiler": "javac",
      "params": [
        {"name":"x","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"return","value":{"k":"binop","op":"iadd","left":{"k":"binop","op":"iand","left":{"k":"load","place":{"k":"local","name":"x"}},"right":{"k":"const","type":"I","value":"2147483647"}},"right":{"k":"const","type":"I","value":"-2147483648"}},"line":4}
      ]
    },
    {
      "id": "p.A#neg(J)J",
      "compiler": "javac",
      "params": [
        {"name":"x","type":"J","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"J","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"return","value":{"k":"binop","op":"ladd","left":{"k":"unop","op":"lneg","arg":{"k":"load","place":{"k":"local","name":"x"}}},"right":{"k":"const","type":"J","value":"1"}},"line":3}
      ]
    }
  ]
}
```

`int-ops` and `long-ops`: every operation of 3.2.1 once, as `r ^= …`. `/` and `%` each have their own check.

<!-- source: int-ops -->
```java
package p;
public class A {
    public static int ints(int a, int b) {
        int r = a + b;
        r ^= a - b;
        r ^= a * b;
        r ^= a / b;
        r ^= a % b;
        r ^= -a;
        r ^= a & b;
        r ^= a | b;
        r ^= a ^ b;
        r ^= a << b;
        r ^= a >> b;
        r ^= a >>> b;
        return r;
    }
}
```
<!-- example: valid/int-ops -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#ints(II)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false},
        {"name":"b","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"r","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"r","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}},"line":4},
        {"k":"assign","local":"r","value":{"k":"binop","op":"ixor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"isub","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":5},
        {"k":"assign","local":"r","value":{"k":"binop","op":"ixor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"imul","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":6},
        {"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"b"}},"line":7},
        {"k":"assign","local":"r","value":{"k":"binop","op":"ixor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"idiv","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":7},
        {"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"b"}},"line":8},
        {"k":"assign","local":"r","value":{"k":"binop","op":"ixor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"irem","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":8},
        {"k":"assign","local":"r","value":{"k":"binop","op":"ixor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"unop","op":"ineg","arg":{"k":"load","place":{"k":"local","name":"a"}}}},"line":9},
        {"k":"assign","local":"r","value":{"k":"binop","op":"ixor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"iand","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":10},
        {"k":"assign","local":"r","value":{"k":"binop","op":"ixor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"ior","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":11},
        {"k":"assign","local":"r","value":{"k":"binop","op":"ixor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"ixor","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":12},
        {"k":"assign","local":"r","value":{"k":"binop","op":"ixor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"ishl","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":13},
        {"k":"assign","local":"r","value":{"k":"binop","op":"ixor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"ishr","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":14},
        {"k":"assign","local":"r","value":{"k":"binop","op":"ixor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"iushr","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":15},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"r"}},"line":16}
      ]
    }
  ]
}
```

<!-- source: long-ops -->
```java
package p;
public class A {
    public static long longs(long a, long b, int n) {
        long r = a + b;
        r ^= a - b;
        r ^= a * b;
        r ^= a / b;
        r ^= a % b;
        r ^= -a;
        r ^= a & b;
        r ^= a | b;
        r ^= a ^ b;
        r ^= a << n;
        r ^= a >> n;
        r ^= a >>> n;
        return r;
    }
}
```
<!-- example: valid/long-ops -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#longs(JJI)J",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"J","nullable":false,"unsigned":false},
        {"name":"b","type":"J","nullable":false,"unsigned":false},
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"J","nullable":false,"unsigned":false},
      "locals": [
        {"name":"r","type":"J"}
      ],
      "body": [
        {"k":"assign","local":"r","value":{"k":"binop","op":"ladd","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}},"line":4},
        {"k":"assign","local":"r","value":{"k":"binop","op":"lxor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"lsub","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":5},
        {"k":"assign","local":"r","value":{"k":"binop","op":"lxor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"lmul","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":6},
        {"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"b"}},"line":7},
        {"k":"assign","local":"r","value":{"k":"binop","op":"lxor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"ldiv","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":7},
        {"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"b"}},"line":8},
        {"k":"assign","local":"r","value":{"k":"binop","op":"lxor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"lrem","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":8},
        {"k":"assign","local":"r","value":{"k":"binop","op":"lxor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"unop","op":"lneg","arg":{"k":"load","place":{"k":"local","name":"a"}}}},"line":9},
        {"k":"assign","local":"r","value":{"k":"binop","op":"lxor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"land","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":10},
        {"k":"assign","local":"r","value":{"k":"binop","op":"lxor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"lor","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":11},
        {"k":"assign","local":"r","value":{"k":"binop","op":"lxor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"lxor","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}},"line":12},
        {"k":"assign","local":"r","value":{"k":"binop","op":"lxor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"lshl","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"n"}}}},"line":13},
        {"k":"assign","local":"r","value":{"k":"binop","op":"lxor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"lshr","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"n"}}}},"line":14},
        {"k":"assign","local":"r","value":{"k":"binop","op":"lxor","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"binop","op":"lushr","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"n"}}}},"line":15},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"r"}},"line":16}
      ]
    }
  ]
}
```

`refused`: a method with a branch, a method with `double`, and one that is lifted. The three are in id order. This is what the lifter of M1 writes; from M2 the branch is translated (`abs` is in `m2-branch`), the document stays valid, and `toD` is still refused.

<!-- source: refused -->
```java
package p;
public class A {
    public static int add(int a, int b) { return a + b; }
    public static int abs(int x) {
        if (x >= 0) return x;
        return -x;
    }
    public static double toD(int x) { return x; }
}
```
<!-- example: valid/refused -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#abs(I)I",
      "compiler": "javac",
      "refused": [
        {"code":"UNSUPPORTED_INSN","detail":"iflt","at":1,"line":5}
      ]
    },
    {
      "id": "p.A#add(II)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false},
        {"name":"b","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"return","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}},"line":3}
      ]
    },
    {
      "id": "p.A#toD(I)D",
      "compiler": "javac",
      "refused": [
        {"code":"FLOAT","detail":"D"},
        {"code":"FLOAT","detail":"i2d","at":1,"line":8},
        {"code":"FLOAT","detail":"dreturn","at":2,"line":8}
      ]
    }
  ]
}
```

### M2 examples

The examples named `m2-…` show the control flow and the calls of M2. Each is the document that the lifter (section 6) and the structurer (section 13) write for the source printed with it, compiled by `javac --release 21 -g`, with every static method of the class as an entry (the implicit entry of `docs/fixture-format.md` section 4, so `--closure` is not needed). The policy of both is fixed so that these are the bytes. They come from a literal implementation of sections 6, 7 and 13, and were checked: each is valid under sections 10 and 10a, writes back to the same bytes, and agrees with the JVM on edge inputs, as did every method of 3,300 random programs with branches, loops, switches and calls (`docs/notes/ir-spec-check-m2.md`). The `line` numbers are those of the source as printed (line 1 is `package p;`). Together with the examples above they contain every node kind of section 3 and every operation of 3.2.1.

`m2-branch`: `if` and several `return`s. The condition is the jump condition of the bytecode (`iflt` is `icmplt`), and the `then` array is the code the JVM jumps to (13.5): in `abs` the jump is the `x < 0` case. An arm that returns lets the code of the other arm follow the `if`; when both arms return, the shorter stays inside (`clamp`, `cmp`: guards in a row, not a nest). `lcmp` turns a `long` comparison into an `int` that `cmp` tests. In `pick` the `boolean` parameter was copied to an `int` local by the entry block (L7, L14), and the `if` tests the copy.

<!-- source: m2-branch -->
```java
package p;
public class A {
    public static int abs(int x) {
        if (x >= 0) return x;
        return -x;
    }
    public static int clamp(int x, int lo, int hi) {
        if (x < lo) return lo;
        else if (x > hi) return hi;
        return x;
    }
    public static int cmp(long a, long b) {
        if (a < b) return -1;
        if (a == b) return 0;
        return 1;
    }
    public static int pick(boolean p, int a, int b) {
        if (p) return a;
        return b;
    }
}
```
<!-- example: valid/m2-branch -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#abs(I)I",
      "compiler": "javac",
      "params": [
        {"name":"x","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmplt","left":{"k":"load","place":{"k":"local","name":"x"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"return","value":{"k":"unop","op":"ineg","arg":{"k":"load","place":{"k":"local","name":"x"}}},"line":5}
          ],
          "else": [],
          "line": 4
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"x"}},"line":4}
      ]
    },
    {
      "id": "p.A#clamp(III)I",
      "compiler": "javac",
      "params": [
        {"name":"x","type":"I","nullable":false,"unsigned":false},
        {"name":"lo","type":"I","nullable":false,"unsigned":false},
        {"name":"hi","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmplt","left":{"k":"load","place":{"k":"local","name":"x"}},"right":{"k":"load","place":{"k":"local","name":"lo"}}},
          "then": [
            {"k":"return","value":{"k":"load","place":{"k":"local","name":"lo"}},"line":8}
          ],
          "else": [],
          "line": 8
        },
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmple","left":{"k":"load","place":{"k":"local","name":"x"}},"right":{"k":"load","place":{"k":"local","name":"hi"}}},
          "then": [
            {"k":"return","value":{"k":"load","place":{"k":"local","name":"x"}},"line":10}
          ],
          "else": [],
          "line": 9
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"hi"}},"line":9}
      ]
    },
    {
      "id": "p.A#cmp(JJ)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"J","nullable":false,"unsigned":false},
        {"name":"b","type":"J","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmplt","left":{"k":"binop","op":"lcmp","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"return","value":{"k":"const","type":"I","value":"-1"},"line":13}
          ],
          "else": [],
          "line": 13
        },
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmpne","left":{"k":"binop","op":"lcmp","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"return","value":{"k":"const","type":"I","value":"1"},"line":15}
          ],
          "else": [],
          "line": 14
        },
        {"k":"return","value":{"k":"const","type":"I","value":"0"},"line":14}
      ]
    },
    {
      "id": "p.A#pick(ZII)I",
      "compiler": "javac",
      "params": [
        {"name":"p","type":"Z","nullable":false,"unsigned":false},
        {"name":"a","type":"I","nullable":false,"unsigned":false},
        {"name":"b","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"p_1","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"p_1","value":{"k":"conv","op":"ofBool","arg":{"k":"load","place":{"k":"local","name":"p"}}}},
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmpeq","left":{"k":"load","place":{"k":"local","name":"p_1"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"return","value":{"k":"load","place":{"k":"local","name":"b"}},"line":19}
          ],
          "else": [],
          "line": 18
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"a"}},"line":18}
      ]
    }
  ]
}
```

`m2-values`: A value that two paths leave at a join goes through a stack variable (L15): the ternary in `max` and `grade`, and the short circuit in `both` (a `block` and a `break` stand for the second jump to the `0` that both tests share). In `safe` the division is inside the condition of the second test, and again in the arm: each is guarded by a `check.divisor` in the array that holds it, and the check of the outer array does not guard the inner one (V-DIV-1).

<!-- source: m2-values -->
```java
package p;
public class A {
    public static int max(int a, int b) { return a > b ? a : b; }
    public static boolean both(int a, int b) { return a > 0 && b > 0; }
    public static int safe(int a, int b) { return b != 0 && a / b > 1 ? a / b : 0; }
    public static int grade(int a, int b) { return a > 0 ? (b > 0 ? 1 : 2) : 3; }
}
```
<!-- example: valid/m2-values -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#both(II)Z",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false},
        {"name":"b","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"Z","nullable":false,"unsigned":false},
      "locals": [
        {"name":"s0","type":"I"}
      ],
      "body": [
        {
          "k": "block",
          "id": 0,
          "body": [
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpgt","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"0"}},
              "then": [
                {
                  "k": "if",
                  "cond": {"k":"cmp","op":"icmpgt","left":{"k":"load","place":{"k":"local","name":"b"}},"right":{"k":"const","type":"I","value":"0"}},
                  "then": [
                    {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"1"},"line":4},
                    {"k":"break","target":0}
                  ],
                  "else": [],
                  "line": 4
                }
              ],
              "else": [],
              "line": 4
            },
            {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"0"},"line":4}
          ]
        },
        {"k":"return","value":{"k":"conv","op":"toBool","arg":{"k":"load","place":{"k":"local","name":"s0"}}},"line":4}
      ]
    },
    {
      "id": "p.A#grade(II)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false},
        {"name":"b","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"s0","type":"I"}
      ],
      "body": [
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmple","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"3"},"line":6}
          ],
          "else": [
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmple","left":{"k":"load","place":{"k":"local","name":"b"}},"right":{"k":"const","type":"I","value":"0"}},
              "then": [
                {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"2"},"line":6}
              ],
              "else": [
                {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"1"},"line":6}
              ],
              "line": 6
            }
          ],
          "line": 6
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s0"}},"line":6}
      ]
    },
    {
      "id": "p.A#max(II)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false},
        {"name":"b","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"s0","type":"I"}
      ],
      "body": [
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmple","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}},
          "then": [
            {"k":"assign","local":"s0","value":{"k":"load","place":{"k":"local","name":"b"}},"line":3}
          ],
          "else": [
            {"k":"assign","local":"s0","value":{"k":"load","place":{"k":"local","name":"a"}},"line":3}
          ],
          "line": 3
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s0"}},"line":3}
      ]
    },
    {
      "id": "p.A#safe(II)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false},
        {"name":"b","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"s0","type":"I"}
      ],
      "body": [
        {
          "k": "block",
          "id": 0,
          "body": [
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"b"}},"right":{"k":"const","type":"I","value":"0"}},
              "then": [
                {"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"b"}},"line":5},
                {
                  "k": "if",
                  "cond": {"k":"cmp","op":"icmpgt","left":{"k":"binop","op":"idiv","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}},"right":{"k":"const","type":"I","value":"1"}},
                  "then": [
                    {"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"b"}},"line":5},
                    {"k":"assign","local":"s0","value":{"k":"binop","op":"idiv","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}},"line":5},
                    {"k":"break","target":0}
                  ],
                  "else": [],
                  "line": 5
                }
              ],
              "else": [],
              "line": 5
            },
            {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"0"},"line":5}
          ]
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s0"}},"line":5}
      ]
    }
  ]
}
```

`m2-loops`: `loop` with a `break` in an `if` at its top, for the `for` of `sum` and `skip` and the `while` of `steps`; the `continue` of `skip` is the end of the arm (the jump goes to the update that follows); the `do`/`while` of `digits` has its test at the bottom, and the check of the division by a constant is inside the body. `steps` tests a `long` with `lcmp` and divides a `long`.

<!-- source: m2-loops -->
```java
package p;
public class A {
    public static int sum(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) { s += i; }
        return s;
    }
    public static int skip(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            if (i % 3 == 0) continue;
            s += i;
        }
        return s;
    }
    public static int digits(int n) {
        int c = 0;
        do { c++; n /= 10; } while (n != 0);
        return c;
    }
    public static int steps(long n) {
        int k = 0;
        while (n != 1 && k < 200) { n = (n & 1) == 0 ? n / 2 : 3 * n + 1; k++; }
        return k;
    }
}
```
<!-- example: valid/m2-loops -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#digits(I)I",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"c","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"c","value":{"k":"const","type":"I","value":"0"},"line":17},
        {
          "k": "loop",
          "id": 0,
          "body": [
            {"k":"assign","local":"c","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"c"}},"right":{"k":"const","type":"I","value":"1"}},"line":18},
            {"k":"check.divisor","divisor":{"k":"const","type":"I","value":"10"},"line":18},
            {"k":"assign","local":"n","value":{"k":"binop","op":"idiv","left":{"k":"load","place":{"k":"local","name":"n"}},"right":{"k":"const","type":"I","value":"10"}},"line":18},
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpeq","left":{"k":"load","place":{"k":"local","name":"n"}},"right":{"k":"const","type":"I","value":"0"}},
              "then": [
                {"k":"break","target":0}
              ],
              "else": [],
              "line": 18
            }
          ]
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"c"}},"line":19}
      ]
    },
    {
      "id": "p.A#skip(I)I",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"s","type":"I"},
        {"name":"i","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"s","value":{"k":"const","type":"I","value":"0"},"line":9},
        {"k":"assign","local":"i","value":{"k":"const","type":"I","value":"0"},"line":10},
        {
          "k": "loop",
          "id": 0,
          "body": [
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"load","place":{"k":"local","name":"n"}}},
              "then": [
                {"k":"break","target":0}
              ],
              "else": [],
              "line": 10
            },
            {"k":"check.divisor","divisor":{"k":"const","type":"I","value":"3"},"line":11},
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpne","left":{"k":"binop","op":"irem","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"3"}},"right":{"k":"const","type":"I","value":"0"}},
              "then": [
                {"k":"assign","local":"s","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"s"}},"right":{"k":"load","place":{"k":"local","name":"i"}}},"line":12}
              ],
              "else": [],
              "line": 11
            },
            {"k":"assign","local":"i","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"1"}},"line":10}
          ]
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s"}},"line":14}
      ]
    },
    {
      "id": "p.A#steps(J)I",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"J","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"k","type":"I"},
        {"name":"s0","type":"J"}
      ],
      "body": [
        {"k":"assign","local":"k","value":{"k":"const","type":"I","value":"0"},"line":22},
        {
          "k": "loop",
          "id": 0,
          "body": [
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpeq","left":{"k":"binop","op":"lcmp","left":{"k":"load","place":{"k":"local","name":"n"}},"right":{"k":"const","type":"J","value":"1"}},"right":{"k":"const","type":"I","value":"0"}},
              "then": [
                {"k":"break","target":0}
              ],
              "else": [],
              "line": 23
            },
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"k"}},"right":{"k":"const","type":"I","value":"200"}},
              "then": [
                {"k":"break","target":0}
              ],
              "else": [],
              "line": 23
            },
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpne","left":{"k":"binop","op":"lcmp","left":{"k":"binop","op":"land","left":{"k":"load","place":{"k":"local","name":"n"}},"right":{"k":"const","type":"J","value":"1"}},"right":{"k":"const","type":"J","value":"0"}},"right":{"k":"const","type":"I","value":"0"}},
              "then": [
                {"k":"assign","local":"s0","value":{"k":"binop","op":"ladd","left":{"k":"binop","op":"lmul","left":{"k":"const","type":"J","value":"3"},"right":{"k":"load","place":{"k":"local","name":"n"}}},"right":{"k":"const","type":"J","value":"1"}},"line":23}
              ],
              "else": [
                {"k":"check.divisor","divisor":{"k":"const","type":"J","value":"2"},"line":23},
                {"k":"assign","local":"s0","value":{"k":"binop","op":"ldiv","left":{"k":"load","place":{"k":"local","name":"n"}},"right":{"k":"const","type":"J","value":"2"}},"line":23}
              ],
              "line": 23
            },
            {"k":"assign","local":"n","value":{"k":"load","place":{"k":"local","name":"s0"}},"line":23},
            {"k":"assign","local":"k","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"k"}},"right":{"k":"const","type":"I","value":"1"}},"line":23}
          ]
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"k"}},"line":24}
      ]
    },
    {
      "id": "p.A#sum(I)I",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"s","type":"I"},
        {"name":"i","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"s","value":{"k":"const","type":"I","value":"0"},"line":4},
        {"k":"assign","local":"i","value":{"k":"const","type":"I","value":"0"},"line":5},
        {
          "k": "loop",
          "id": 0,
          "body": [
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"load","place":{"k":"local","name":"n"}}},
              "then": [
                {"k":"break","target":0}
              ],
              "else": [],
              "line": 5
            },
            {"k":"assign","local":"s","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"s"}},"right":{"k":"load","place":{"k":"local","name":"i"}}},"line":5},
            {"k":"assign","local":"i","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"1"}},"line":5}
          ]
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s"}},"line":6}
      ]
    }
  ]
}
```

`m2-exits`: Loops with more than one exit. In `count`, `continue outer` is a `continue` of loop 0 from inside loop 1. In `find`, the labeled `break` leaves two loops at once: it is a `break` of loop 1, the outer loop, after which the statement `r = i` follows; the exit of the outer loop on its own test skips that statement, through block 0; `continue outer` of the `for` is a `break` of the inner loop because the update of the outer loop follows it. `pair` returns from inside two loops.

<!-- source: m2-exits -->
```java
package p;
public class A {
    public static int find(int n, int m) {
        int r = 0;
        outer:
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < m; j++) {
                if (j == 3) continue outer;
                if (i * j == 12) { r = i; break outer; }
                r += j;
            }
        }
        return r;
    }
    public static int count(int n, int m) {
        int c = 0, i = 0;
        outer:
        while (i < n) {
            i++;
            for (int j = 0; j < m; j++) {
                if ((i + j) % 5 == 0) continue outer;
                c++;
            }
            c += 100;
        }
        return c;
    }
    public static int pair(int n) {
        for (int i = 1; i < n; i++) {
            for (int j = 1; j < i; j++) {
                if (i * j == 12) return i + j;
            }
        }
        return -1;
    }
}
```
<!-- example: valid/m2-exits -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#count(II)I",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"I","nullable":false,"unsigned":false},
        {"name":"m","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"c","type":"I"},
        {"name":"i","type":"I"},
        {"name":"j","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"c","value":{"k":"const","type":"I","value":"0"},"line":16},
        {"k":"assign","local":"i","value":{"k":"const","type":"I","value":"0"},"line":16},
        {
          "k": "loop",
          "id": 0,
          "body": [
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"load","place":{"k":"local","name":"n"}}},
              "then": [
                {"k":"break","target":0}
              ],
              "else": [],
              "line": 18
            },
            {"k":"assign","local":"i","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"1"}},"line":19},
            {"k":"assign","local":"j","value":{"k":"const","type":"I","value":"0"},"line":20},
            {
              "k": "loop",
              "id": 1,
              "body": [
                {
                  "k": "if",
                  "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"j"}},"right":{"k":"load","place":{"k":"local","name":"m"}}},
                  "then": [
                    {"k":"break","target":1}
                  ],
                  "else": [],
                  "line": 20
                },
                {"k":"check.divisor","divisor":{"k":"const","type":"I","value":"5"},"line":21},
                {
                  "k": "if",
                  "cond": {"k":"cmp","op":"icmpeq","left":{"k":"binop","op":"irem","left":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"load","place":{"k":"local","name":"j"}}},"right":{"k":"const","type":"I","value":"5"}},"right":{"k":"const","type":"I","value":"0"}},
                  "then": [
                    {"k":"continue","target":0}
                  ],
                  "else": [],
                  "line": 21
                },
                {"k":"assign","local":"c","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"c"}},"right":{"k":"const","type":"I","value":"1"}},"line":22},
                {"k":"assign","local":"j","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"j"}},"right":{"k":"const","type":"I","value":"1"}},"line":20}
              ]
            },
            {"k":"assign","local":"c","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"c"}},"right":{"k":"const","type":"I","value":"100"}},"line":24}
          ]
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"c"}},"line":26}
      ]
    },
    {
      "id": "p.A#find(II)I",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"I","nullable":false,"unsigned":false},
        {"name":"m","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"r","type":"I"},
        {"name":"i","type":"I"},
        {"name":"j","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"0"},"line":4},
        {"k":"assign","local":"i","value":{"k":"const","type":"I","value":"0"},"line":6},
        {
          "k": "block",
          "id": 0,
          "body": [
            {
              "k": "loop",
              "id": 1,
              "body": [
                {
                  "k": "if",
                  "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"load","place":{"k":"local","name":"n"}}},
                  "then": [
                    {"k":"break","target":0}
                  ],
                  "else": [],
                  "line": 6
                },
                {"k":"assign","local":"j","value":{"k":"const","type":"I","value":"0"},"line":7},
                {
                  "k": "loop",
                  "id": 2,
                  "body": [
                    {
                      "k": "if",
                      "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"j"}},"right":{"k":"load","place":{"k":"local","name":"m"}}},
                      "then": [
                        {"k":"break","target":2}
                      ],
                      "else": [],
                      "line": 7
                    },
                    {
                      "k": "if",
                      "cond": {"k":"cmp","op":"icmpeq","left":{"k":"load","place":{"k":"local","name":"j"}},"right":{"k":"const","type":"I","value":"3"}},
                      "then": [
                        {"k":"break","target":2}
                      ],
                      "else": [],
                      "line": 8
                    },
                    {
                      "k": "if",
                      "cond": {"k":"cmp","op":"icmpeq","left":{"k":"binop","op":"imul","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"load","place":{"k":"local","name":"j"}}},"right":{"k":"const","type":"I","value":"12"}},
                      "then": [
                        {"k":"break","target":1}
                      ],
                      "else": [],
                      "line": 9
                    },
                    {"k":"assign","local":"r","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"load","place":{"k":"local","name":"j"}}},"line":10},
                    {"k":"assign","local":"j","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"j"}},"right":{"k":"const","type":"I","value":"1"}},"line":7}
                  ]
                },
                {"k":"assign","local":"i","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"1"}},"line":6}
              ]
            },
            {"k":"assign","local":"r","value":{"k":"load","place":{"k":"local","name":"i"}},"line":9}
          ]
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"r"}},"line":13}
      ]
    },
    {
      "id": "p.A#pair(I)I",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"i","type":"I"},
        {"name":"j","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"i","value":{"k":"const","type":"I","value":"1"},"line":29},
        {
          "k": "block",
          "id": 0,
          "body": [
            {
              "k": "loop",
              "id": 1,
              "body": [
                {
                  "k": "if",
                  "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"load","place":{"k":"local","name":"n"}}},
                  "then": [
                    {"k":"break","target":1}
                  ],
                  "else": [],
                  "line": 29
                },
                {"k":"assign","local":"j","value":{"k":"const","type":"I","value":"1"},"line":30},
                {
                  "k": "loop",
                  "id": 2,
                  "body": [
                    {
                      "k": "if",
                      "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"j"}},"right":{"k":"load","place":{"k":"local","name":"i"}}},
                      "then": [
                        {"k":"break","target":2}
                      ],
                      "else": [],
                      "line": 30
                    },
                    {
                      "k": "if",
                      "cond": {"k":"cmp","op":"icmpeq","left":{"k":"binop","op":"imul","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"load","place":{"k":"local","name":"j"}}},"right":{"k":"const","type":"I","value":"12"}},
                      "then": [
                        {"k":"break","target":0}
                      ],
                      "else": [],
                      "line": 31
                    },
                    {"k":"assign","local":"j","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"j"}},"right":{"k":"const","type":"I","value":"1"}},"line":30}
                  ]
                },
                {"k":"assign","local":"i","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"1"}},"line":29}
              ]
            },
            {"k":"return","value":{"k":"const","type":"I","value":"-1"},"line":34}
          ]
        },
        {"k":"return","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"load","place":{"k":"local","name":"j"}}},"line":31}
      ]
    }
  ]
}
```

`m2-switch`: `sw`: a `tableswitch` with a fall-through, a `default` in the middle and a case that returns. The keys that go where `default` goes (3, 4 and 6) are not listed. A fall-through is written with blocks and `break`s: case 1 goes on into the code of case 2, which follows block 1, and `default` goes on into the code of case 5, which follows the `switch` in block 1 (13.4). `sparse`: a `lookupswitch` with the smallest `int` and negative keys. `inLoop`: a `switch` inside a loop, with `continue` and `break`.

<!-- source: m2-switch -->
```java
package p;
public class A {
    public static int sw(int x) {
        int r = 0;
        switch (x) {
            case 1: r += 1;
            case 2: r += 2; break;
            default: r = 9;
            case 5: r += 5; break;
            case 7: return 70;
        }
        return r;
    }
    public static int sparse(int x) {
        switch (x) {
            case -2147483648: return 4;
            case -1000: return 1;
            case 7: return 2;
            case 100000: return 3;
            default: return 0;
        }
    }
    public static int inLoop(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            switch (i & 3) {
                case 0: continue;
                case 1: s += 1; break;
                default: s += 10;
            }
            s += 100;
        }
        return s;
    }
}
```
<!-- example: valid/m2-switch -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#inLoop(I)I",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"s","type":"I"},
        {"name":"i","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"s","value":{"k":"const","type":"I","value":"0"},"line":24},
        {"k":"assign","local":"i","value":{"k":"const","type":"I","value":"0"},"line":25},
        {
          "k": "loop",
          "id": 0,
          "body": [
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"load","place":{"k":"local","name":"n"}}},
              "then": [
                {"k":"break","target":0}
              ],
              "else": [],
              "line": 25
            },
            {
              "k": "block",
              "id": 1,
              "body": [
                {
                  "k": "switch",
                  "selector": {"k":"binop","op":"iand","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"3"}},
                  "cases": [
                    {
                      "keys": ["0"],
                      "body": [
                        {"k":"break","target":1}
                      ]
                    },
                    {
                      "keys": ["1"],
                      "body": [
                        {"k":"assign","local":"s","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"s"}},"right":{"k":"const","type":"I","value":"1"}},"line":28}
                      ]
                    }
                  ],
                  "default": [
                    {"k":"assign","local":"s","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"s"}},"right":{"k":"const","type":"I","value":"10"}},"line":29}
                  ],
                  "line": 26
                },
                {"k":"assign","local":"s","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"s"}},"right":{"k":"const","type":"I","value":"100"}},"line":31}
              ]
            },
            {"k":"assign","local":"i","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"1"}},"line":25}
          ]
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s"}},"line":33}
      ]
    },
    {
      "id": "p.A#sparse(I)I",
      "compiler": "javac",
      "params": [
        {"name":"x","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {
          "k": "switch",
          "selector": {"k":"load","place":{"k":"local","name":"x"}},
          "cases": [
            {
              "keys": ["-2147483648"],
              "body": [
                {"k":"return","value":{"k":"const","type":"I","value":"4"},"line":16}
              ]
            },
            {
              "keys": ["-1000"],
              "body": [
                {"k":"return","value":{"k":"const","type":"I","value":"1"},"line":17}
              ]
            },
            {
              "keys": ["7"],
              "body": [
                {"k":"return","value":{"k":"const","type":"I","value":"2"},"line":18}
              ]
            },
            {
              "keys": ["100000"],
              "body": [
                {"k":"return","value":{"k":"const","type":"I","value":"3"},"line":19}
              ]
            }
          ],
          "default": [
            {"k":"return","value":{"k":"const","type":"I","value":"0"},"line":20}
          ],
          "line": 15
        }
      ]
    },
    {
      "id": "p.A#sw(I)I",
      "compiler": "javac",
      "params": [
        {"name":"x","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"r","type":"I"}
      ],
      "body": [
        {
          "k": "block",
          "id": 0,
          "body": [
            {
              "k": "block",
              "id": 1,
              "body": [
                {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"0"},"line":4},
                {
                  "k": "switch",
                  "selector": {"k":"load","place":{"k":"local","name":"x"}},
                  "cases": [
                    {
                      "keys": ["1"],
                      "body": [
                        {"k":"assign","local":"r","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"const","type":"I","value":"1"}},"line":6},
                        {"k":"break","target":1}
                      ]
                    },
                    {
                      "keys": ["2"],
                      "body": [
                        {"k":"break","target":1}
                      ]
                    },
                    {
                      "keys": ["5"],
                      "body": []
                    },
                    {
                      "keys": ["7"],
                      "body": [
                        {"k":"return","value":{"k":"const","type":"I","value":"70"},"line":10}
                      ]
                    }
                  ],
                  "default": [
                    {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"9"},"line":8}
                  ],
                  "line": 5
                },
                {"k":"assign","local":"r","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"const","type":"I","value":"5"}},"line":9},
                {"k":"break","target":0}
              ]
            },
            {"k":"assign","local":"r","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"r"}},"right":{"k":"const","type":"I","value":"2"}},"line":7}
          ]
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"r"}},"line":12}
      ]
    }
  ]
}
```

`m2-calls`: Calls. In `chain` the calls of `twice` run in the order the JVM runs them, each with a temporary, and the argument of the second is an expression. In `drop` the result is popped, so the call is a statement. `gcd` is recursive, and the division in its argument is guarded in the arm. `even` and `odd` call each other under a short circuit; the call of a method that returns `boolean` has the value 0 or 1. `hyp` calls `Math.abs`, which is not on the class path, so it is refused with `UNKNOWN_EXTERNAL`, and so is `viaHyp`, which only calls `hyp` (7.1). `useFlag` calls a method with a `boolean` parameter, which no model does under M2's L19: `UNSUPPORTED_INSN:invokestatic` (from M4 the call is linked where the IR shows the argument in range, 3.2.3, and `useFlag` is lifted, as `m4-args` shows; the document below stays valid). The methods that are refused have no body and no call that another method of the document could name (V-CALL-2).

<!-- source: m2-calls -->
```java
package p;
public class A {
    static int twice(int x) { return x + x; }
    public static int chain(int a) { return twice(twice(a) + 1); }
    public static int drop(int a) { twice(a); return a; }
    public static int gcd(int a, int b) { return b == 0 ? a : gcd(b, a % b); }
    public static boolean even(int n) { return n == 0 || odd(n - 1); }
    public static boolean odd(int n) { return n != 0 && even(n - 1); }
    public static int hyp(int a) { return Math.abs(a) + 1; }
    public static int viaHyp(int a) { return hyp(a); }
    static int flag(boolean f) { return f ? 1 : 0; }
    public static int useFlag(int a) { return flag(a > 0); }
}
```
<!-- example: valid/m2-calls -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#chain(I)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"},
        {"name":"t2","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"t1","value":{"k":"call","target":"p.A#twice(I)I","args":[{"k":"load","place":{"k":"local","name":"a"}}]},"line":4},
        {"k":"assign","local":"t2","value":{"k":"call","target":"p.A#twice(I)I","args":[{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"t1"}},"right":{"k":"const","type":"I","value":"1"}}]},"line":4},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t2"}},"line":4}
      ]
    },
    {
      "id": "p.A#drop(I)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"call","target":"p.A#twice(I)I","args":[{"k":"load","place":{"k":"local","name":"a"}}],"line":5},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"a"}},"line":5}
      ]
    },
    {
      "id": "p.A#even(I)Z",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"Z","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"},
        {"name":"s0","type":"I"}
      ],
      "body": [
        {
          "k": "block",
          "id": 0,
          "body": [
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"n"}},"right":{"k":"const","type":"I","value":"0"}},
              "then": [
                {"k":"assign","local":"t1","value":{"k":"call","target":"p.A#odd(I)Z","args":[{"k":"binop","op":"isub","left":{"k":"load","place":{"k":"local","name":"n"}},"right":{"k":"const","type":"I","value":"1"}}]},"line":7},
                {
                  "k": "if",
                  "cond": {"k":"cmp","op":"icmpeq","left":{"k":"load","place":{"k":"local","name":"t1"}},"right":{"k":"const","type":"I","value":"0"}},
                  "then": [
                    {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"0"},"line":7},
                    {"k":"break","target":0}
                  ],
                  "else": [],
                  "line": 7
                }
              ],
              "else": [],
              "line": 7
            },
            {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"1"},"line":7}
          ]
        },
        {"k":"return","value":{"k":"conv","op":"toBool","arg":{"k":"load","place":{"k":"local","name":"s0"}}},"line":7}
      ]
    },
    {
      "id": "p.A#flag(Z)I",
      "compiler": "javac",
      "params": [
        {"name":"f","type":"Z","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"f_1","type":"I"},
        {"name":"s0","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"f_1","value":{"k":"conv","op":"ofBool","arg":{"k":"load","place":{"k":"local","name":"f"}}}},
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmpeq","left":{"k":"load","place":{"k":"local","name":"f_1"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"0"},"line":11}
          ],
          "else": [
            {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"1"},"line":11}
          ],
          "line": 11
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s0"}},"line":11}
      ]
    },
    {
      "id": "p.A#gcd(II)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false},
        {"name":"b","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"},
        {"name":"s0","type":"I"}
      ],
      "body": [
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"b"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"b"}},"line":6},
            {"k":"assign","local":"t1","value":{"k":"call","target":"p.A#gcd(II)I","args":[{"k":"load","place":{"k":"local","name":"b"}},{"k":"binop","op":"irem","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"load","place":{"k":"local","name":"b"}}}]},"line":6},
            {"k":"assign","local":"s0","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":6}
          ],
          "else": [
            {"k":"assign","local":"s0","value":{"k":"load","place":{"k":"local","name":"a"}},"line":6}
          ],
          "line": 6
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s0"}},"line":6}
      ]
    },
    {
      "id": "p.A#hyp(I)I",
      "compiler": "javac",
      "refused": [
        {"code":"UNKNOWN_EXTERNAL","detail":"java.lang.Math#abs(I)I","at":1,"line":9}
      ]
    },
    {
      "id": "p.A#odd(I)Z",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"Z","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"},
        {"name":"s0","type":"I"}
      ],
      "body": [
        {
          "k": "block",
          "id": 0,
          "body": [
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"n"}},"right":{"k":"const","type":"I","value":"0"}},
              "then": [
                {"k":"assign","local":"t1","value":{"k":"call","target":"p.A#even(I)Z","args":[{"k":"binop","op":"isub","left":{"k":"load","place":{"k":"local","name":"n"}},"right":{"k":"const","type":"I","value":"1"}}]},"line":8},
                {
                  "k": "if",
                  "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"t1"}},"right":{"k":"const","type":"I","value":"0"}},
                  "then": [
                    {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"1"},"line":8},
                    {"k":"break","target":0}
                  ],
                  "else": [],
                  "line": 8
                }
              ],
              "else": [],
              "line": 8
            },
            {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"0"},"line":8}
          ]
        },
        {"k":"return","value":{"k":"conv","op":"toBool","arg":{"k":"load","place":{"k":"local","name":"s0"}}},"line":8}
      ]
    },
    {
      "id": "p.A#twice(I)I",
      "compiler": "javac",
      "params": [
        {"name":"x","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"return","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"x"}},"right":{"k":"load","place":{"k":"local","name":"x"}}},"line":3}
      ]
    },
    {
      "id": "p.A#useFlag(I)I",
      "compiler": "javac",
      "refused": [
        {"code":"UNSUPPORTED_INSN","detail":"invokestatic","at":9,"line":12}
      ]
    },
    {
      "id": "p.A#viaHyp(I)I",
      "compiler": "javac",
      "refused": [
        {"code":"UNKNOWN_EXTERNAL","detail":"p.A#hyp(I)I","at":1,"line":10}
      ]
    }
  ]
}
```

`m2-outline`: A chain of 32 `else if`. Each level nests the next one in `then` (the jump is taken when `a` differs), so the 32nd `if` would be at level 33. The structurer cuts the array that would hold it (13.6): the `then` of the 31st `if` is the one statement `outlined` (level 32), and the last `if` and its two assignments are the body of outline 0.

<!-- source: m2-outline -->
```java
package p;
public class A {
    public static int grade(int a) {
        int r;
        if (a == 0) r = 1;
        else if (a == 1) r = 2;
        else if (a == 2) r = 3;
        else if (a == 3) r = 4;
        else if (a == 4) r = 5;
        else if (a == 5) r = 6;
        else if (a == 6) r = 7;
        else if (a == 7) r = 8;
        else if (a == 8) r = 9;
        else if (a == 9) r = 10;
        else if (a == 10) r = 11;
        else if (a == 11) r = 12;
        else if (a == 12) r = 13;
        else if (a == 13) r = 14;
        else if (a == 14) r = 15;
        else if (a == 15) r = 16;
        else if (a == 16) r = 17;
        else if (a == 17) r = 18;
        else if (a == 18) r = 19;
        else if (a == 19) r = 20;
        else if (a == 20) r = 21;
        else if (a == 21) r = 22;
        else if (a == 22) r = 23;
        else if (a == 23) r = 24;
        else if (a == 24) r = 25;
        else if (a == 25) r = 26;
        else if (a == 26) r = 27;
        else if (a == 27) r = 28;
        else if (a == 28) r = 29;
        else if (a == 29) r = 30;
        else if (a == 30) r = 31;
        else if (a == 31) r = 32;
        else r = 0;
        return r;
    }
}
```
<!-- example: valid/m2-outline -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#grade(I)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"r","type":"I"}
      ],
      "body": [
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"1"}},
              "then": [
                {
                  "k": "if",
                  "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"2"}},
                  "then": [
                    {
                      "k": "if",
                      "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"3"}},
                      "then": [
                        {
                          "k": "if",
                          "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"4"}},
                          "then": [
                            {
                              "k": "if",
                              "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"5"}},
                              "then": [
                                {
                                  "k": "if",
                                  "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"6"}},
                                  "then": [
                                    {
                                      "k": "if",
                                      "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"7"}},
                                      "then": [
                                        {
                                          "k": "if",
                                          "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"8"}},
                                          "then": [
                                            {
                                              "k": "if",
                                              "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"9"}},
                                              "then": [
                                                {
                                                  "k": "if",
                                                  "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"10"}},
                                                  "then": [
                                                    {
                                                      "k": "if",
                                                      "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"11"}},
                                                      "then": [
                                                        {
                                                          "k": "if",
                                                          "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"12"}},
                                                          "then": [
                                                            {
                                                              "k": "if",
                                                              "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"13"}},
                                                              "then": [
                                                                {
                                                                  "k": "if",
                                                                  "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"14"}},
                                                                  "then": [
                                                                    {
                                                                      "k": "if",
                                                                      "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"15"}},
                                                                      "then": [
                                                                        {
                                                                          "k": "if",
                                                                          "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"16"}},
                                                                          "then": [
                                                                            {
                                                                              "k": "if",
                                                                              "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"17"}},
                                                                              "then": [
                                                                                {
                                                                                  "k": "if",
                                                                                  "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"18"}},
                                                                                  "then": [
                                                                                    {
                                                                                      "k": "if",
                                                                                      "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"19"}},
                                                                                      "then": [
                                                                                        {
                                                                                          "k": "if",
                                                                                          "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"20"}},
                                                                                          "then": [
                                                                                            {
                                                                                              "k": "if",
                                                                                              "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"21"}},
                                                                                              "then": [
                                                                                                {
                                                                                                  "k": "if",
                                                                                                  "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"22"}},
                                                                                                  "then": [
                                                                                                    {
                                                                                                      "k": "if",
                                                                                                      "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"23"}},
                                                                                                      "then": [
                                                                                                        {
                                                                                                          "k": "if",
                                                                                                          "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"24"}},
                                                                                                          "then": [
                                                                                                            {
                                                                                                              "k": "if",
                                                                                                              "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"25"}},
                                                                                                              "then": [
                                                                                                                {
                                                                                                                  "k": "if",
                                                                                                                  "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"26"}},
                                                                                                                  "then": [
                                                                                                                    {
                                                                                                                      "k": "if",
                                                                                                                      "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"27"}},
                                                                                                                      "then": [
                                                                                                                        {
                                                                                                                          "k": "if",
                                                                                                                          "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"28"}},
                                                                                                                          "then": [
                                                                                                                            {
                                                                                                                              "k": "if",
                                                                                                                              "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"29"}},
                                                                                                                              "then": [
                                                                                                                                {
                                                                                                                                  "k": "if",
                                                                                                                                  "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"30"}},
                                                                                                                                  "then": [
                                                                                                                                    {"k":"outlined","outline":0}
                                                                                                                                  ],
                                                                                                                                  "else": [
                                                                                                                                    {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"31"},"line":35}
                                                                                                                                  ],
                                                                                                                                  "line": 35
                                                                                                                                }
                                                                                                                              ],
                                                                                                                              "else": [
                                                                                                                                {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"30"},"line":34}
                                                                                                                              ],
                                                                                                                              "line": 34
                                                                                                                            }
                                                                                                                          ],
                                                                                                                          "else": [
                                                                                                                            {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"29"},"line":33}
                                                                                                                          ],
                                                                                                                          "line": 33
                                                                                                                        }
                                                                                                                      ],
                                                                                                                      "else": [
                                                                                                                        {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"28"},"line":32}
                                                                                                                      ],
                                                                                                                      "line": 32
                                                                                                                    }
                                                                                                                  ],
                                                                                                                  "else": [
                                                                                                                    {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"27"},"line":31}
                                                                                                                  ],
                                                                                                                  "line": 31
                                                                                                                }
                                                                                                              ],
                                                                                                              "else": [
                                                                                                                {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"26"},"line":30}
                                                                                                              ],
                                                                                                              "line": 30
                                                                                                            }
                                                                                                          ],
                                                                                                          "else": [
                                                                                                            {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"25"},"line":29}
                                                                                                          ],
                                                                                                          "line": 29
                                                                                                        }
                                                                                                      ],
                                                                                                      "else": [
                                                                                                        {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"24"},"line":28}
                                                                                                      ],
                                                                                                      "line": 28
                                                                                                    }
                                                                                                  ],
                                                                                                  "else": [
                                                                                                    {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"23"},"line":27}
                                                                                                  ],
                                                                                                  "line": 27
                                                                                                }
                                                                                              ],
                                                                                              "else": [
                                                                                                {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"22"},"line":26}
                                                                                              ],
                                                                                              "line": 26
                                                                                            }
                                                                                          ],
                                                                                          "else": [
                                                                                            {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"21"},"line":25}
                                                                                          ],
                                                                                          "line": 25
                                                                                        }
                                                                                      ],
                                                                                      "else": [
                                                                                        {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"20"},"line":24}
                                                                                      ],
                                                                                      "line": 24
                                                                                    }
                                                                                  ],
                                                                                  "else": [
                                                                                    {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"19"},"line":23}
                                                                                  ],
                                                                                  "line": 23
                                                                                }
                                                                              ],
                                                                              "else": [
                                                                                {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"18"},"line":22}
                                                                              ],
                                                                              "line": 22
                                                                            }
                                                                          ],
                                                                          "else": [
                                                                            {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"17"},"line":21}
                                                                          ],
                                                                          "line": 21
                                                                        }
                                                                      ],
                                                                      "else": [
                                                                        {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"16"},"line":20}
                                                                      ],
                                                                      "line": 20
                                                                    }
                                                                  ],
                                                                  "else": [
                                                                    {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"15"},"line":19}
                                                                  ],
                                                                  "line": 19
                                                                }
                                                              ],
                                                              "else": [
                                                                {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"14"},"line":18}
                                                              ],
                                                              "line": 18
                                                            }
                                                          ],
                                                          "else": [
                                                            {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"13"},"line":17}
                                                          ],
                                                          "line": 17
                                                        }
                                                      ],
                                                      "else": [
                                                        {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"12"},"line":16}
                                                      ],
                                                      "line": 16
                                                    }
                                                  ],
                                                  "else": [
                                                    {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"11"},"line":15}
                                                  ],
                                                  "line": 15
                                                }
                                              ],
                                              "else": [
                                                {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"10"},"line":14}
                                              ],
                                              "line": 14
                                            }
                                          ],
                                          "else": [
                                            {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"9"},"line":13}
                                          ],
                                          "line": 13
                                        }
                                      ],
                                      "else": [
                                        {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"8"},"line":12}
                                      ],
                                      "line": 12
                                    }
                                  ],
                                  "else": [
                                    {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"7"},"line":11}
                                  ],
                                  "line": 11
                                }
                              ],
                              "else": [
                                {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"6"},"line":10}
                              ],
                              "line": 10
                            }
                          ],
                          "else": [
                            {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"5"},"line":9}
                          ],
                          "line": 9
                        }
                      ],
                      "else": [
                        {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"4"},"line":8}
                      ],
                      "line": 8
                    }
                  ],
                  "else": [
                    {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"3"},"line":7}
                  ],
                  "line": 7
                }
              ],
              "else": [
                {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"2"},"line":6}
              ],
              "line": 6
            }
          ],
          "else": [
            {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"1"},"line":5}
          ],
          "line": 5
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"r"}},"line":38}
      ],
      "outlines": [
        {
          "id": 0,
          "body": [
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"31"}},
              "then": [
                {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"0"},"line":37}
              ],
              "else": [
                {"k":"assign","local":"r","value":{"k":"const","type":"I","value":"32"},"line":36}
              ],
              "line": 36
            }
          ]
        }
      ]
    }
  ]
}
```

`m2-irreducible`: a graph that `javac`, ECJ and `kotlinc` do not write: the loop `L1`/`L2` has two entries, so neither of its blocks dominates the other and no loop of 13.2 contains it. It is an assembler listing (`docs/fixture-format.md` section 7). The structurer refuses the method with `IRREDUCIBLE_CFG` at the offset of the lowest block that 13.2 names, here `L1` (offset 4: `iload_0` is at 0 and `ifgt` at 1 to 3). The class has no line numbers.

<!-- source: m2-irreducible -->
```text
.class p/A 52
.method public static g (I)I
  iload_0
  ifgt L2
L1:
  iinc 0 1
  iload_0
  bipush 10
  if_icmplt L2
  iload_0
  ireturn
L2:
  iinc 0 2
  iload_0
  bipush 20
  if_icmplt L1
  iload_0
  ireturn
.end
```
<!-- example: valid/m2-irreducible -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#g(I)I",
      "compiler": "assembler",
      "refused": [
        {"code":"IRREDUCIBLE_CFG","at":4}
      ]
    }
  ]
}
```

### M3 examples

The examples named `m3-…` show the arrays, the narrow types, the null tests and `void` of M3. They are marked `example-m3`, and their sources `source-m3`, not as the examples above: the readers that existed before M3 do not read them (section 10b; `docs/notes/ir-spec-m3.md`, section 7). Each is the document that the lifter (section 6) and the structurer (section 13) write for the source printed with it, compiled by `javac --release 21 -g` (`m3-kotlin`: by `kotlinc` 2.4.20, as `A.kt`, with `compiler` `kotlinc`), with every static method of the class as an entry. They come from a literal implementation of sections 6, 7 and 13 and were checked: each is valid under sections 10, 10a and 10b, writes back to the same bytes, and agrees with the JVM on edge inputs, null arguments and aliased arguments, as did every method of the random array programs of `docs/notes/ir-spec-check-m3.md`. The `line` numbers are those of the source as printed (line 1 is `package p;`). Together with the examples above they contain every node kind of section 3 and every operation of 3.2.1.

`m3-arrays`: an `int[]` and a `long[]`. An element read is three statements (`check.nonnull`, `check.index` and `assign t1 := a[i]`, a heap read: section 5, rule 8), a write is two checks and a `store`; `a.length` is the expression `alen(a)` after its own `check.nonnull`, so each turn of the loop tests the array again. `fill` and `swap` return `void` (`return` has no `value`). `zero` is refused: its callee `fill([II)V` has a body above, but under M3's L19 a call whose descriptor has an array has no model (7.1), so the caller is refused with `UNKNOWN_EXTERNAL` (from M4 a call has any IR type in its descriptor, and `zero` is lifted; the document below stays valid).

<!-- source-m3: m3-arrays -->
```java
package p;

public class A {
    public static int sum(int[] a) {
        int s = 0;
        for (int i = 0; i < a.length; i++) {
            s += a[i];
        }
        return s;
    }

    public static void fill(int[] a, int v) {
        for (int i = 0; i < a.length; i++) {
            a[i] = v;
        }
    }

    public static void swap(int[] a, int i, int j) {
        int t = a[i];
        a[i] = a[j];
        a[j] = t;
    }

    public static long weigh(long[] a, int n) {
        long s = 0;
        for (int i = 0; i < n; i++) {
            s += a[i] * (i + 1);
        }
        return s;
    }

    public static int zero(int[] a) {
        fill(a, 0);
        return a.length;
    }
}
```
<!-- example-m3: valid/m3-arrays -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#fill([II)V",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[I","nullable":false,"unsigned":false},
        {"name":"v","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"V","nullable":false,"unsigned":false},
      "locals": [
        {"name":"i","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"i","value":{"k":"const","type":"I","value":"0"},"line":13},
        {
          "k": "loop",
          "id": 0,
          "body": [
            {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":13},
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"alen","array":{"k":"local","name":"a"}}},
              "then": [
                {"k":"break","target":0}
              ],
              "else": [],
              "line": 13
            },
            {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":14},
            {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":14},
            {"k":"store","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}},"value":{"k":"load","place":{"k":"local","name":"v"}},"line":14},
            {"k":"assign","local":"i","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"1"}},"line":13}
          ]
        },
        {"k":"return","line":16}
      ]
    },
    {
      "id": "p.A#sum([I)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"s","type":"I"},
        {"name":"i","type":"I"},
        {"name":"t1","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"s","value":{"k":"const","type":"I","value":"0"},"line":5},
        {"k":"assign","local":"i","value":{"k":"const","type":"I","value":"0"},"line":6},
        {
          "k": "loop",
          "id": 0,
          "body": [
            {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":6},
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"alen","array":{"k":"local","name":"a"}}},
              "then": [
                {"k":"break","target":0}
              ],
              "else": [],
              "line": 6
            },
            {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":7},
            {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":7},
            {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}}},"line":7},
            {"k":"assign","local":"s","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"s"}},"right":{"k":"load","place":{"k":"local","name":"t1"}}},"line":7},
            {"k":"assign","local":"i","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"1"}},"line":6}
          ]
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s"}},"line":9}
      ]
    },
    {
      "id": "p.A#swap([III)V",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[I","nullable":false,"unsigned":false},
        {"name":"i","type":"I","nullable":false,"unsigned":false},
        {"name":"j","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"V","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"},
        {"name":"t","type":"I"},
        {"name":"t2","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":19},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":19},
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}}},"line":19},
        {"k":"assign","local":"t","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":19},
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":20},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"j"}},"line":20},
        {"k":"assign","local":"t2","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"j"}}}},"line":20},
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":20},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":20},
        {"k":"store","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}},"value":{"k":"load","place":{"k":"local","name":"t2"}},"line":20},
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":21},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"j"}},"line":21},
        {"k":"store","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"j"}}},"value":{"k":"load","place":{"k":"local","name":"t"}},"line":21},
        {"k":"return","line":22}
      ]
    },
    {
      "id": "p.A#weigh([JI)J",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[J","nullable":false,"unsigned":false},
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"J","nullable":false,"unsigned":false},
      "locals": [
        {"name":"s","type":"J"},
        {"name":"i","type":"I"},
        {"name":"t1","type":"J"}
      ],
      "body": [
        {"k":"assign","local":"s","value":{"k":"const","type":"J","value":"0"},"line":25},
        {"k":"assign","local":"i","value":{"k":"const","type":"I","value":"0"},"line":26},
        {
          "k": "loop",
          "id": 0,
          "body": [
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"load","place":{"k":"local","name":"n"}}},
              "then": [
                {"k":"break","target":0}
              ],
              "else": [],
              "line": 26
            },
            {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":27},
            {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":27},
            {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}}},"line":27},
            {"k":"assign","local":"s","value":{"k":"binop","op":"ladd","left":{"k":"load","place":{"k":"local","name":"s"}},"right":{"k":"binop","op":"lmul","left":{"k":"load","place":{"k":"local","name":"t1"}},"right":{"k":"conv","op":"i2l","arg":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"1"}}}}},"line":27},
            {"k":"assign","local":"i","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"1"}},"line":26}
          ]
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s"}},"line":29}
      ]
    },
    {
      "id": "p.A#zero([I)I",
      "compiler": "javac",
      "refused": [
        {"code":"UNKNOWN_EXTERNAL","detail":"p.A#fill([II)V","at":2,"line":33}
      ]
    }
  ]
}
```

`m3-narrow`: the narrow types. A parameter of type `B`, `S`, `C` or `Z` is copied at entry (`ofByte`, `ofShort`, `ofChar`, `ofBool`: the copies are named like the parameter, `b_1`, and have no `line`); a `byte`, `short`, `char` or `boolean` return is `toByte`, `toShort`, `toChar` or `toBool` of the value, over the `i2b`, `i2s` or `i2c` of the cast in the source (L7, L9). `bump` writes `a[i] += 1` on a `byte[]`: the sum is narrowed by `i2b` before the store, and the store narrows again as a `[B` does (section 1). `unsigned` reads a `byte`, sign-extended by the read, and masks it. `flip` writes a `boolean[]` through a conditional: the stack holds the array, the index and the value at the join of the two arms, so the structurer sees the stack variables `s0` (an array), `s1` and `s2` (L15).

<!-- source-m3: m3-narrow -->
```java
package p;

public class A {
    public static byte neg(byte b) {
        return (byte) -b;
    }

    public static int widen(char c, short s, boolean z) {
        return z ? c + s : c - s;
    }

    public static short half(int x) {
        return (short) (x >> 1);
    }

    public static char up(char c) {
        return (char) (c + 1);
    }

    public static boolean flip(boolean[] f, int i) {
        f[i] = !f[i];
        return f[i];
    }

    public static int unsigned(byte[] a, int i) {
        return a[i] & 0xff;
    }

    public static void bump(byte[] a, int i) {
        a[i] += 1;
    }
}
```
<!-- example-m3: valid/m3-narrow -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#bump([BI)V",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[B","nullable":false,"unsigned":false},
        {"name":"i","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"V","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":30},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":30},
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}}},"line":30},
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":30},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":30},
        {"k":"store","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}},"value":{"k":"conv","op":"i2b","arg":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"t1"}},"right":{"k":"const","type":"I","value":"1"}}},"line":30},
        {"k":"return","line":31}
      ]
    },
    {
      "id": "p.A#flip([ZI)Z",
      "compiler": "javac",
      "params": [
        {"name":"f","type":"[Z","nullable":false,"unsigned":false},
        {"name":"i","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"Z","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"},
        {"name":"s0","type":"[Z"},
        {"name":"s1","type":"I"},
        {"name":"s2","type":"I"},
        {"name":"t2","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"f"},"line":21},
        {"k":"check.index","array":{"k":"local","name":"f"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":21},
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"f"},"index":{"k":"load","place":{"k":"local","name":"i"}}}},"line":21},
        {"k":"assign","local":"s0","value":{"k":"load","place":{"k":"local","name":"f"}},"line":21},
        {"k":"assign","local":"s1","value":{"k":"load","place":{"k":"local","name":"i"}},"line":21},
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmpne","left":{"k":"load","place":{"k":"local","name":"t1"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"assign","local":"s2","value":{"k":"const","type":"I","value":"0"},"line":21}
          ],
          "else": [
            {"k":"assign","local":"s2","value":{"k":"const","type":"I","value":"1"},"line":21}
          ],
          "line": 21
        },
        {"k":"check.nonnull","place":{"k":"local","name":"s0"},"line":21},
        {"k":"check.index","array":{"k":"local","name":"s0"},"index":{"k":"load","place":{"k":"local","name":"s1"}},"line":21},
        {"k":"store","place":{"k":"elem","array":{"k":"local","name":"s0"},"index":{"k":"load","place":{"k":"local","name":"s1"}}},"value":{"k":"load","place":{"k":"local","name":"s2"}},"line":21},
        {"k":"check.nonnull","place":{"k":"local","name":"f"},"line":22},
        {"k":"check.index","array":{"k":"local","name":"f"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":22},
        {"k":"assign","local":"t2","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"f"},"index":{"k":"load","place":{"k":"local","name":"i"}}}},"line":22},
        {"k":"return","value":{"k":"conv","op":"toBool","arg":{"k":"load","place":{"k":"local","name":"t2"}}},"line":22}
      ]
    },
    {
      "id": "p.A#half(I)S",
      "compiler": "javac",
      "params": [
        {"name":"x","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"S","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"return","value":{"k":"conv","op":"toShort","arg":{"k":"conv","op":"i2s","arg":{"k":"binop","op":"ishr","left":{"k":"load","place":{"k":"local","name":"x"}},"right":{"k":"const","type":"I","value":"1"}}}},"line":13}
      ]
    },
    {
      "id": "p.A#neg(B)B",
      "compiler": "javac",
      "params": [
        {"name":"b","type":"B","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"B","nullable":false,"unsigned":false},
      "locals": [
        {"name":"b_1","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"b_1","value":{"k":"conv","op":"ofByte","arg":{"k":"load","place":{"k":"local","name":"b"}}}},
        {"k":"return","value":{"k":"conv","op":"toByte","arg":{"k":"conv","op":"i2b","arg":{"k":"unop","op":"ineg","arg":{"k":"load","place":{"k":"local","name":"b_1"}}}}},"line":5}
      ]
    },
    {
      "id": "p.A#unsigned([BI)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[B","nullable":false,"unsigned":false},
        {"name":"i","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":26},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":26},
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}}},"line":26},
        {"k":"return","value":{"k":"binop","op":"iand","left":{"k":"load","place":{"k":"local","name":"t1"}},"right":{"k":"const","type":"I","value":"255"}},"line":26}
      ]
    },
    {
      "id": "p.A#up(C)C",
      "compiler": "javac",
      "params": [
        {"name":"c","type":"C","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"C","nullable":false,"unsigned":false},
      "locals": [
        {"name":"c_1","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"c_1","value":{"k":"conv","op":"ofChar","arg":{"k":"load","place":{"k":"local","name":"c"}}}},
        {"k":"return","value":{"k":"conv","op":"toChar","arg":{"k":"conv","op":"i2c","arg":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"c_1"}},"right":{"k":"const","type":"I","value":"1"}}}},"line":17}
      ]
    },
    {
      "id": "p.A#widen(CSZ)I",
      "compiler": "javac",
      "params": [
        {"name":"c","type":"C","nullable":false,"unsigned":false},
        {"name":"s","type":"S","nullable":false,"unsigned":false},
        {"name":"z","type":"Z","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"c_1","type":"I"},
        {"name":"s_1","type":"I"},
        {"name":"z_1","type":"I"},
        {"name":"s0","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"c_1","value":{"k":"conv","op":"ofChar","arg":{"k":"load","place":{"k":"local","name":"c"}}}},
        {"k":"assign","local":"s_1","value":{"k":"conv","op":"ofShort","arg":{"k":"load","place":{"k":"local","name":"s"}}}},
        {"k":"assign","local":"z_1","value":{"k":"conv","op":"ofBool","arg":{"k":"load","place":{"k":"local","name":"z"}}}},
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmpeq","left":{"k":"load","place":{"k":"local","name":"z_1"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"assign","local":"s0","value":{"k":"binop","op":"isub","left":{"k":"load","place":{"k":"local","name":"c_1"}},"right":{"k":"load","place":{"k":"local","name":"s_1"}}},"line":9}
          ],
          "else": [
            {"k":"assign","local":"s0","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"c_1"}},"right":{"k":"load","place":{"k":"local","name":"s_1"}}},"line":9}
          ],
          "line": 9
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s0"}},"line":9}
      ]
    }
  ]
}
```

`m3-new`: allocation and rows. `newarray` and `multianewarray` are the whole `value` of an `assign`, after a `check.newsize` for each count. `cell` reads `g[i][j]`: the row `g[i]` is read into the local `t1`, and the checks and the read of the element are on `t1` (no place is nested, V-ELEM-1). `put` stores a row into an array of rows: the `store` copies a reference (the checker's `ALIAS_STORE` when the row is not fresh). `copy` takes the count of the new array from `alen(a)`.

<!-- source-m3: m3-new -->
```java
package p;

public class A {
    public static int[] make(int n) {
        return new int[n];
    }

    public static int[][] grid(int n, int m) {
        return new int[n][m];
    }

    public static int cell(int[][] g, int i, int j) {
        return g[i][j];
    }

    public static void put(int[][] g, int i, int[] r) {
        g[i] = r;
    }

    public static int[] copy(int[] a) {
        int[] b = new int[a.length];
        for (int i = 0; i < a.length; i++) {
            b[i] = a[i];
        }
        return b;
    }
}
```
<!-- example-m3: valid/m3-new -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#cell([[III)I",
      "compiler": "javac",
      "params": [
        {"name":"g","type":"[[I","nullable":false,"unsigned":false},
        {"name":"i","type":"I","nullable":false,"unsigned":false},
        {"name":"j","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"[I"},
        {"name":"t2","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"g"},"line":13},
        {"k":"check.index","array":{"k":"local","name":"g"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":13},
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"g"},"index":{"k":"load","place":{"k":"local","name":"i"}}}},"line":13},
        {"k":"check.nonnull","place":{"k":"local","name":"t1"},"line":13},
        {"k":"check.index","array":{"k":"local","name":"t1"},"index":{"k":"load","place":{"k":"local","name":"j"}},"line":13},
        {"k":"assign","local":"t2","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"t1"},"index":{"k":"load","place":{"k":"local","name":"j"}}}},"line":13},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t2"}},"line":13}
      ]
    },
    {
      "id": "p.A#copy([I)[I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"[I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"[I"},
        {"name":"b","type":"[I"},
        {"name":"i","type":"I"},
        {"name":"t2","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":21},
        {"k":"check.newsize","length":{"k":"alen","array":{"k":"local","name":"a"}},"line":21},
        {"k":"assign","local":"t1","value":{"k":"newarray","type":"[I","length":{"k":"alen","array":{"k":"local","name":"a"}}},"line":21},
        {"k":"assign","local":"b","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":21},
        {"k":"assign","local":"i","value":{"k":"const","type":"I","value":"0"},"line":22},
        {
          "k": "loop",
          "id": 0,
          "body": [
            {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":22},
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"alen","array":{"k":"local","name":"a"}}},
              "then": [
                {"k":"break","target":0}
              ],
              "else": [],
              "line": 22
            },
            {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":23},
            {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":23},
            {"k":"assign","local":"t2","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}}},"line":23},
            {"k":"check.nonnull","place":{"k":"local","name":"b"},"line":23},
            {"k":"check.index","array":{"k":"local","name":"b"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":23},
            {"k":"store","place":{"k":"elem","array":{"k":"local","name":"b"},"index":{"k":"load","place":{"k":"local","name":"i"}}},"value":{"k":"load","place":{"k":"local","name":"t2"}},"line":23},
            {"k":"assign","local":"i","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"1"}},"line":22}
          ]
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"b"}},"line":25}
      ]
    },
    {
      "id": "p.A#grid(II)[[I",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"I","nullable":false,"unsigned":false},
        {"name":"m","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"[[I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"[[I"}
      ],
      "body": [
        {"k":"check.newsize","length":{"k":"load","place":{"k":"local","name":"n"}},"line":9},
        {"k":"check.newsize","length":{"k":"load","place":{"k":"local","name":"m"}},"line":9},
        {"k":"assign","local":"t1","value":{"k":"multianewarray","type":"[[I","lengths":[{"k":"load","place":{"k":"local","name":"n"}},{"k":"load","place":{"k":"local","name":"m"}}]},"line":9},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":9}
      ]
    },
    {
      "id": "p.A#make(I)[I",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"[I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"[I"}
      ],
      "body": [
        {"k":"check.newsize","length":{"k":"load","place":{"k":"local","name":"n"}},"line":5},
        {"k":"assign","local":"t1","value":{"k":"newarray","type":"[I","length":{"k":"load","place":{"k":"local","name":"n"}}},"line":5},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":5}
      ]
    },
    {
      "id": "p.A#put([[II[I)V",
      "compiler": "javac",
      "params": [
        {"name":"g","type":"[[I","nullable":false,"unsigned":false},
        {"name":"i","type":"I","nullable":false,"unsigned":false},
        {"name":"r","type":"[I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"V","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"g"},"line":17},
        {"k":"check.index","array":{"k":"local","name":"g"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":17},
        {"k":"store","place":{"k":"elem","array":{"k":"local","name":"g"},"index":{"k":"load","place":{"k":"local","name":"i"}}},"value":{"k":"load","place":{"k":"local","name":"r"}},"line":17},
        {"k":"return","line":18}
      ]
    }
  ]
}
```

`m3-null`: `null`. `len` tests a parameter (`nullcmp`) and returns `alen`; `none` returns the constant `null` of the result type; `clear` stores a `null` row, whose type is the element type of `g`; `onlyNull` is `aconst_null; astore_1; aload_1; …`: the slot only ever holds `null`, so there is no local for it, the `aload` pushes a null entry, and the `iaload` gives it a temporary of type `[I` (L22) whose `check.nonnull` throws; `pick` assigns `null` to a slot that also holds an `int[]`, so the local `t` has the type `[I`, the `null` is `const null` of that type, and `t == null` is a `nullcmp` on the local.

<!-- source-m3: m3-null -->
```java
package p;

public class A {
    public static int pick(int[] a, int n) {
        int[] t = null;
        if (n > 0) {
            t = a;
        }
        return t == null ? -1 : t[0];
    }

    public static int onlyNull(int x) {
        int[] a = null;
        return a[x];
    }

    public static int[] none() {
        return null;
    }

    public static void clear(int[][] g, int i) {
        g[i] = null;
    }

    public static int len(int[] a) {
        if (a == null) {
            return -1;
        }
        return a.length;
    }
}
```
<!-- example-m3: valid/m3-null -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#clear([[II)V",
      "compiler": "javac",
      "params": [
        {"name":"g","type":"[[I","nullable":false,"unsigned":false},
        {"name":"i","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"V","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"g"},"line":22},
        {"k":"check.index","array":{"k":"local","name":"g"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":22},
        {"k":"store","place":{"k":"elem","array":{"k":"local","name":"g"},"index":{"k":"load","place":{"k":"local","name":"i"}}},"value":{"k":"const","type":"[I","value":"null"},"line":22},
        {"k":"return","line":23}
      ]
    },
    {
      "id": "p.A#len([I)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {
          "k": "if",
          "cond": {"k":"nullcmp","op":"isnull","arg":{"k":"load","place":{"k":"local","name":"a"}}},
          "then": [
            {"k":"return","value":{"k":"const","type":"I","value":"-1"},"line":27}
          ],
          "else": [],
          "line": 26
        },
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":29},
        {"k":"return","value":{"k":"alen","array":{"k":"local","name":"a"}},"line":29}
      ]
    },
    {
      "id": "p.A#none()[I",
      "compiler": "javac",
      "params": [],
      "ret": {"type":"[I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"return","value":{"k":"const","type":"[I","value":"null"},"line":18}
      ]
    },
    {
      "id": "p.A#onlyNull(I)I",
      "compiler": "javac",
      "params": [
        {"name":"x","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"[I"},
        {"name":"t2","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"t1","value":{"k":"const","type":"[I","value":"null"},"line":14},
        {"k":"check.nonnull","place":{"k":"local","name":"t1"},"line":14},
        {"k":"check.index","array":{"k":"local","name":"t1"},"index":{"k":"load","place":{"k":"local","name":"x"}},"line":14},
        {"k":"assign","local":"t2","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"t1"},"index":{"k":"load","place":{"k":"local","name":"x"}}}},"line":14},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t2"}},"line":14}
      ]
    },
    {
      "id": "p.A#pick([II)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[I","nullable":false,"unsigned":false},
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t","type":"[I"},
        {"name":"t1","type":"I"},
        {"name":"s0","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"t","value":{"k":"const","type":"[I","value":"null"},"line":5},
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmpgt","left":{"k":"load","place":{"k":"local","name":"n"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"assign","local":"t","value":{"k":"load","place":{"k":"local","name":"a"}},"line":7}
          ],
          "else": [],
          "line": 6
        },
        {
          "k": "if",
          "cond": {"k":"nullcmp","op":"notnull","arg":{"k":"load","place":{"k":"local","name":"t"}}},
          "then": [
            {"k":"check.nonnull","place":{"k":"local","name":"t"},"line":9},
            {"k":"check.index","array":{"k":"local","name":"t"},"index":{"k":"const","type":"I","value":"0"},"line":9},
            {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"t"},"index":{"k":"const","type":"I","value":"0"}}},"line":9},
            {"k":"assign","local":"s0","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":9}
          ],
          "else": [
            {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"-1"},"line":9}
          ],
          "line": 9
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s0"}},"line":9}
      ]
    }
  ]
}
```

`m3-stack`: the stack instructions of array code, all lifted (L2). `add` is `dup2` on the entries of `a` and `i`; `assign` is `dup_x2` (a copy of `v` goes under `a` and `i`) and `assignLong` `dup2_x2`; `post` is `dup2` and then `dup_x2` for the old value of `a[i]++`, `postLong` the same on `long`s; `row` is `dup_x2` over a reference (a row). The copies are pure trees, so no statement is written for a stack instruction; where a `store` of the local that a copy reads could come first, L3 stores the copy to a temporary.

<!-- source-m3: m3-stack -->
```java
package p;

public class A {
    public static int assign(int[] a, int i, int v) {
        return a[i] = v;
    }

    public static long assignLong(long[] a, int i, long v) {
        return a[i] = v;
    }

    public static void add(int[] a, int i, int x) {
        a[i] += x;
    }

    public static int post(int[] a, int i) {
        return a[i]++;
    }

    public static long postLong(long[] a, int i) {
        return a[i]++;
    }

    public static int[] row(int[][] g, int i, int[] r) {
        return g[i] = r;
    }
}
```
<!-- example-m3: valid/m3-stack -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#add([III)V",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[I","nullable":false,"unsigned":false},
        {"name":"i","type":"I","nullable":false,"unsigned":false},
        {"name":"x","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"V","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":13},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":13},
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}}},"line":13},
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":13},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":13},
        {"k":"store","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}},"value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"t1"}},"right":{"k":"load","place":{"k":"local","name":"x"}}},"line":13},
        {"k":"return","line":14}
      ]
    },
    {
      "id": "p.A#assign([III)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[I","nullable":false,"unsigned":false},
        {"name":"i","type":"I","nullable":false,"unsigned":false},
        {"name":"v","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":5},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":5},
        {"k":"store","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}},"value":{"k":"load","place":{"k":"local","name":"v"}},"line":5},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"v"}},"line":5}
      ]
    },
    {
      "id": "p.A#assignLong([JIJ)J",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[J","nullable":false,"unsigned":false},
        {"name":"i","type":"I","nullable":false,"unsigned":false},
        {"name":"v","type":"J","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"J","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":9},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":9},
        {"k":"store","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}},"value":{"k":"load","place":{"k":"local","name":"v"}},"line":9},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"v"}},"line":9}
      ]
    },
    {
      "id": "p.A#post([II)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[I","nullable":false,"unsigned":false},
        {"name":"i","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":17},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":17},
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}}},"line":17},
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":17},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":17},
        {"k":"store","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}},"value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"t1"}},"right":{"k":"const","type":"I","value":"1"}},"line":17},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":17}
      ]
    },
    {
      "id": "p.A#postLong([JI)J",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[J","nullable":false,"unsigned":false},
        {"name":"i","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"J","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"J"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":21},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":21},
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}}},"line":21},
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":21},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":21},
        {"k":"store","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}},"value":{"k":"binop","op":"ladd","left":{"k":"load","place":{"k":"local","name":"t1"}},"right":{"k":"const","type":"J","value":"1"}},"line":21},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":21}
      ]
    },
    {
      "id": "p.A#row([[II[I)[I",
      "compiler": "javac",
      "params": [
        {"name":"g","type":"[[I","nullable":false,"unsigned":false},
        {"name":"i","type":"I","nullable":false,"unsigned":false},
        {"name":"r","type":"[I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"[I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"g"},"line":25},
        {"k":"check.index","array":{"k":"local","name":"g"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":25},
        {"k":"store","place":{"k":"elem","array":{"k":"local","name":"g"},"index":{"k":"load","place":{"k":"local","name":"i"}}},"value":{"k":"load","place":{"k":"local","name":"r"}},"line":25},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"r"}},"line":25}
      ]
    }
  ]
}
```

`m3-refused`: what M3 refuses. `first`: a `double[]` parameter and a `double` result (`FLOAT:[D`, `FLOAT:D`) and the instructions `daload` and `dreturn`. `objs` and `rows`: `anewarray` (`new Object[n]`, `new int[n][]`) is `NULL_ELEMENTS`, with an `at` and no `detail`. `same`: `if_acmpne` (`a == b` on two references) is `UNSUPPORTED_INSN`, since the IR has no test of one reference against another (from M4 the reason is `IDENTITY`, L37: the instruction is a type row of step 3; the document below stays valid). `text`: a `String` parameter is `UNSUPPORTED_TYPE`. `merge`: `c ? a : b` of an `int[]` and a `long[]` held as an `Object` has the type `Object` at its join, so the join block is refused at its first instruction (`astore`) and the `aload` of the variable is refused (the type rows of step 3). `reuse`: one slot holds an `int[]`, a `null` and then a `long[]`, so the `astore` of the `null` does not say which local it is for (L22). `upcast`: an `Object[]` variable holds an `int[][]` and a `long[]` is stored into it; the verifier lets any reference into an array of references and the JVM throws `ArrayStoreException`, which the IR does not have, so the `aastore` is refused (L24).

<!-- source-m3: m3-refused -->
```java
package p;

public class A {
    public static int objs(int n) {
        Object[] a = new Object[n];
        return a.length;
    }

    public static int rows(int n) {
        int[][] m = new int[n][];
        return m.length;
    }

    public static double first(double[] a) {
        return a[0];
    }

    public static int same(int[] a, int[] b) {
        return a == b ? 1 : 0;
    }

    public static int text(String s) {
        return 1;
    }

    public static int merge(boolean c, int[] a, long[] b) {
        Object o = c ? a : b;
        return o == null ? 0 : 1;
    }

    public static int reuse(int n) {
        {
            int[] a = new int[2];
            a = null;
        }
        {
            long[] b = new long[2];
            b[0] = n;
            return (int) b[0];
        }
    }

    public static void upcast(int[][] m, long[] r) {
        Object[] o = m;
        o[0] = r;
    }
}
```
<!-- example-m3: valid/m3-refused -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#first([D)D",
      "compiler": "javac",
      "refused": [
        {"code":"FLOAT","detail":"D"},
        {"code":"FLOAT","detail":"[D"},
        {"code":"FLOAT","detail":"daload","at":2,"line":15},
        {"code":"FLOAT","detail":"dreturn","at":3,"line":15}
      ]
    },
    {
      "id": "p.A#merge(Z[I[J)I",
      "compiler": "javac",
      "refused": [
        {"code":"UNSUPPORTED_INSN","detail":"astore","at":9,"line":27},
        {"code":"UNSUPPORTED_INSN","detail":"aload","at":10,"line":28}
      ]
    },
    {
      "id": "p.A#objs(I)I",
      "compiler": "javac",
      "refused": [
        {"code":"NULL_ELEMENTS","at":1,"line":5}
      ]
    },
    {
      "id": "p.A#reuse(I)I",
      "compiler": "javac",
      "refused": [
        {"code":"UNSUPPORTED_INSN","detail":"astore","at":5,"line":34}
      ]
    },
    {
      "id": "p.A#rows(I)I",
      "compiler": "javac",
      "refused": [
        {"code":"NULL_ELEMENTS","at":1,"line":10}
      ]
    },
    {
      "id": "p.A#same([I[I)I",
      "compiler": "javac",
      "refused": [
        {"code":"UNSUPPORTED_INSN","detail":"if_acmpne","at":2,"line":19}
      ]
    },
    {
      "id": "p.A#text(Ljava/lang/String;)I",
      "compiler": "javac",
      "refused": [
        {"code":"UNSUPPORTED_TYPE","detail":"Ljava/lang/String;"}
      ]
    },
    {
      "id": "p.A#upcast([[I[J)V",
      "compiler": "javac",
      "refused": [
        {"code":"UNSUPPORTED_INSN","detail":"aastore","at":5,"line":45}
      ]
    }
  ]
}
```

`m3-kotlin`: `kotlinc` 2.4.20. `checkNotNullParameter(a, "a")` at the start of `total`, and `checkNotNull(a)` after the `dup` of `a!!` in `size`, are `check.nonnull` of the array and nothing else (L29): no `call`, no temporary, no `UNKNOWN_EXTERNAL`; the first has no `line` because kotlinc writes none for it. `for (x in a)` reads `a.length` once into a local (`l3`) before the loop, as kotlinc writes it.

<!-- source-m3: m3-kotlin -->
```kotlin
package p

fun total(a: IntArray): Int {
    var s = 0
    for (x in a) {
        s += x
    }
    return s
}

fun size(a: IntArray?): Int = a!!.size
```
<!-- example-m3: valid/m3-kotlin -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.AKt#size([I)I",
      "compiler": "kotlinc",
      "params": [
        {"name":"a","type":"[I","nullable":true,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":11},
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":11},
        {"k":"return","value":{"k":"alen","array":{"k":"local","name":"a"}},"line":11}
      ]
    },
    {
      "id": "p.AKt#total([I)I",
      "compiler": "kotlinc",
      "params": [
        {"name":"a","type":"[I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"s","type":"I"},
        {"name":"l2","type":"I"},
        {"name":"l3","type":"I"},
        {"name":"t1","type":"I"},
        {"name":"x","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"a"}},
        {"k":"assign","local":"s","value":{"k":"const","type":"I","value":"0"},"line":4},
        {"k":"assign","local":"l2","value":{"k":"const","type":"I","value":"0"},"line":5},
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":5},
        {"k":"assign","local":"l3","value":{"k":"alen","array":{"k":"local","name":"a"}},"line":5},
        {
          "k": "loop",
          "id": 0,
          "body": [
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"l2"}},"right":{"k":"load","place":{"k":"local","name":"l3"}}},
              "then": [
                {"k":"break","target":0}
              ],
              "else": [],
              "line": 5
            },
            {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":5},
            {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"l2"}},"line":5},
            {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"l2"}}}},"line":5},
            {"k":"assign","local":"x","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":5},
            {"k":"assign","local":"s","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"s"}},"right":{"k":"load","place":{"k":"local","name":"x"}}},"line":6},
            {"k":"assign","local":"l2","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"l2"}},"right":{"k":"const","type":"I","value":"1"}},"line":5}
          ]
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s"}},"line":8}
      ]
    }
  ]
}
```

### M4 examples

The examples named `m4-…` show objects, fields, constructors, instance calls and their dispatch, a fresh exception and what M4 refuses. They are marked `example-m4`, and their sources `source-m4`, not as the examples above: the readers that existed before M4 do not read them (section 10c; `docs/notes/ir-spec-m4.md`, section 6). Each is the document that the lifter (section 6) and the structurer (section 13) are to write for the source printed with it, compiled by `javac --release 21 -g`; the entries are the methods that the text of the example names, and the closure (7.1) adds the callees. They were derived by hand from `javap -c -l` and the rules of section 6, written by the writer of section 9 (`docs/notes/ir-spec-check-m4.md`), and checked: the four examples with bodies agree with the JVM on the 164 runs of the note (edge values of the narrow fields and of the `int` arguments, null receivers and arguments, an empty and a negative array length), and each document is valid under sections 10 to 10c as far as the note's scratch checker reads them. The lifter of M4-T1c is the second reading: where it differs from an example, the first question is which of the two followed the text. The `line` numbers are those of the source as printed (line 1 is `package p;`). Together with the examples above they contain every node kind of section 3 and every operation of 3.2.1.

`m4-objects`: a final class with fields of four types, and its constructors. A constructor starts from the object that `new` made (every field zero), so the call of `Object.<init>` leaves no statement (L33), and a field is written by `store` after `check.nonnull(this)` (L32): `this.w = new int[n]` is the check and the allocation of L26, then the store of the temporary. `<init>(I)V` is `this(x, 4)`: a `call` of the other constructor on `this`, with `dispatch` `exact`. `set` writes a `byte` and a `boolean` field: the value is `i2b` of the argument for the first, and the store narrows as the type of the field does (section 1). The `boolean` `v > 0` leaves `this` on the stack at the join of its two arms, so the flush of L15 writes a stack variable of a class type (`s0`) and the value (`s1`). `first` reads the array field into a temporary and then an element of it (L32, L23). `use` calls a private method and a method of a final class: both calls are `exact` (L34). `make` builds an object whose constructor arguments hold a join: the `new` is written first, in the first block, and its two copies reach the constructor through the stack variables `s0` and `s1` of the class type (L31, L15); the constructor's `call` is written after the arguments, as the JVM runs it (section 5, rule 9).

<!-- source-m4: m4-objects -->
```java
package p;

public final class A {
    int x;
    int[] w;
    boolean f;
    byte b;

    public A(int x, int n) {
        this.x = x;
        this.w = new int[n];
    }

    public A(int x) {
        this(x, 4);
    }

    public int get() { return x; }

    public void set(int v) {
        this.x = v;
        this.b = (byte) v;
        this.f = v > 0;
    }

    public int first() { return w[0]; }

    private int twice(int v) { return v + v; }

    public int use(int v) { return twice(v) + get(); }

    public static A make(int k) { return new A(k > 0 ? k : -k, 2); }
}
```
<!-- example-m4: valid/m4-objects -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#<init>(I)V",
      "compiler": "javac",
      "params": [
        {"name":"this","type":"Lp/A;","nullable":false,"unsigned":false},
        {"name":"x","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"V","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"call","target":"p.A#<init>(II)V","args":[{"k":"load","place":{"k":"local","name":"this"}},{"k":"load","place":{"k":"local","name":"x"}},{"k":"const","type":"I","value":"4"}],"dispatch":"exact","line":15},
        {"k":"return","line":16}
      ]
    },
    {
      "id": "p.A#<init>(II)V",
      "compiler": "javac",
      "params": [
        {"name":"this","type":"Lp/A;","nullable":false,"unsigned":false},
        {"name":"x","type":"I","nullable":false,"unsigned":false},
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"V","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"[I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"this"},"line":10},
        {"k":"store","place":{"k":"field","base":{"k":"local","name":"this"},"class":"p.A","name":"x"},"value":{"k":"load","place":{"k":"local","name":"x"}},"line":10},
        {"k":"check.newsize","length":{"k":"load","place":{"k":"local","name":"n"}},"line":11},
        {"k":"assign","local":"t1","value":{"k":"newarray","type":"[I","length":{"k":"load","place":{"k":"local","name":"n"}}},"line":11},
        {"k":"check.nonnull","place":{"k":"local","name":"this"},"line":11},
        {"k":"store","place":{"k":"field","base":{"k":"local","name":"this"},"class":"p.A","name":"w"},"value":{"k":"load","place":{"k":"local","name":"t1"}},"line":11},
        {"k":"return","line":12}
      ]
    },
    {
      "id": "p.A#first()I",
      "compiler": "javac",
      "params": [
        {"name":"this","type":"Lp/A;","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"[I"},
        {"name":"t2","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"this"},"line":26},
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"field","base":{"k":"local","name":"this"},"class":"p.A","name":"w"}},"line":26},
        {"k":"check.nonnull","place":{"k":"local","name":"t1"},"line":26},
        {"k":"check.index","array":{"k":"local","name":"t1"},"index":{"k":"const","type":"I","value":"0"},"line":26},
        {"k":"assign","local":"t2","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"t1"},"index":{"k":"const","type":"I","value":"0"}}},"line":26},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t2"}},"line":26}
      ]
    },
    {
      "id": "p.A#get()I",
      "compiler": "javac",
      "params": [
        {"name":"this","type":"Lp/A;","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"this"},"line":18},
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"field","base":{"k":"local","name":"this"},"class":"p.A","name":"x"}},"line":18},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":18}
      ]
    },
    {
      "id": "p.A#make(I)Lp/A;",
      "compiler": "javac",
      "params": [
        {"name":"k","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"Lp/A;","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"Lp/A;"},
        {"name":"s0","type":"Lp/A;"},
        {"name":"s1","type":"Lp/A;"},
        {"name":"s2","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"t1","value":{"k":"new","class":"p.A"},"line":32},
        {"k":"assign","local":"s0","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":32},
        {"k":"assign","local":"s1","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":32},
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmple","left":{"k":"load","place":{"k":"local","name":"k"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"assign","local":"s2","value":{"k":"unop","op":"ineg","arg":{"k":"load","place":{"k":"local","name":"k"}}},"line":32}
          ],
          "else": [
            {"k":"assign","local":"s2","value":{"k":"load","place":{"k":"local","name":"k"}},"line":32}
          ],
          "line": 32
        },
        {"k":"call","target":"p.A#<init>(II)V","args":[{"k":"load","place":{"k":"local","name":"s1"}},{"k":"load","place":{"k":"local","name":"s2"}},{"k":"const","type":"I","value":"2"}],"dispatch":"exact","line":32},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s0"}},"line":32}
      ]
    },
    {
      "id": "p.A#set(I)V",
      "compiler": "javac",
      "params": [
        {"name":"this","type":"Lp/A;","nullable":false,"unsigned":false},
        {"name":"v","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"V","nullable":false,"unsigned":false},
      "locals": [
        {"name":"s0","type":"Lp/A;"},
        {"name":"s1","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"this"},"line":21},
        {"k":"store","place":{"k":"field","base":{"k":"local","name":"this"},"class":"p.A","name":"x"},"value":{"k":"load","place":{"k":"local","name":"v"}},"line":21},
        {"k":"check.nonnull","place":{"k":"local","name":"this"},"line":22},
        {"k":"store","place":{"k":"field","base":{"k":"local","name":"this"},"class":"p.A","name":"b"},"value":{"k":"conv","op":"i2b","arg":{"k":"load","place":{"k":"local","name":"v"}}},"line":22},
        {"k":"assign","local":"s0","value":{"k":"load","place":{"k":"local","name":"this"}},"line":23},
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmple","left":{"k":"load","place":{"k":"local","name":"v"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"assign","local":"s1","value":{"k":"const","type":"I","value":"0"},"line":23}
          ],
          "else": [
            {"k":"assign","local":"s1","value":{"k":"const","type":"I","value":"1"},"line":23}
          ],
          "line": 23
        },
        {"k":"check.nonnull","place":{"k":"local","name":"s0"},"line":23},
        {"k":"store","place":{"k":"field","base":{"k":"local","name":"s0"},"class":"p.A","name":"f"},"value":{"k":"load","place":{"k":"local","name":"s1"}},"line":23},
        {"k":"return","line":24}
      ]
    },
    {
      "id": "p.A#twice(I)I",
      "compiler": "javac",
      "params": [
        {"name":"this","type":"Lp/A;","nullable":false,"unsigned":false},
        {"name":"v","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"return","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"v"}},"right":{"k":"load","place":{"k":"local","name":"v"}}},"line":28}
      ]
    },
    {
      "id": "p.A#use(I)I",
      "compiler": "javac",
      "params": [
        {"name":"this","type":"Lp/A;","nullable":false,"unsigned":false},
        {"name":"v","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"},
        {"name":"t2","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"this"},"line":30},
        {"k":"assign","local":"t1","value":{"k":"call","target":"p.A#twice(I)I","args":[{"k":"load","place":{"k":"local","name":"this"}},{"k":"load","place":{"k":"local","name":"v"}}],"dispatch":"exact"},"line":30},
        {"k":"check.nonnull","place":{"k":"local","name":"this"},"line":30},
        {"k":"assign","local":"t2","value":{"k":"call","target":"p.A#get()I","args":[{"k":"load","place":{"k":"local","name":"this"}}],"dispatch":"exact"},"line":30},
        {"k":"return","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"t1"}},"right":{"k":"load","place":{"k":"local","name":"t2"}}},"line":30}
      ]
    }
  ],
  "classes": [
    {
      "name": "p.A",
      "kind": "final",
      "super": "java.lang.Object",
      "fields": [
        {"name":"x","type":"I","final":false,"nullable":false,"unsigned":false},
        {"name":"w","type":"[I","final":false,"nullable":false,"unsigned":false},
        {"name":"f","type":"Z","final":false,"nullable":false,"unsigned":false},
        {"name":"b","type":"B","final":false,"nullable":false,"unsigned":false}
      ]
    }
  ]
}
```

`m4-dispatch`: the three static methods are the entries, and the closure brings in `Sq`'s constructor and `area`. `viaClass` calls `area` on a receiver of a final class, so the call is `exact`. In `viaIface` the instruction names the interface `Shape`, and `Sq` is the only class that implements it among the analysed classes, so the call has one target and `dispatch` `cha`; the manifest then lists `closed_world` (section 4). The type of the receiver, `Lp/A$Sq;`, shows that the call is linked (L34 (e)); the local `sh` has that type although the source declares `Shape`. `cast` is `((Sq) (Shape) q).s`: javac keeps the `checkcast` of a value that the analysis already knows to be an `Sq`, which cannot throw, so it is no statement (L36). `Shape` has no record: no method of the document names it.

<!-- source-m4: m4-dispatch -->
```java
package p;

public class A {
    public interface Shape { int area(); }

    public static final class Sq implements Shape {
        final int s;
        public Sq(int s) { this.s = s; }
        public int area() { return s * s; }
    }

    public static int viaIface(int n) {
        Shape sh = new Sq(n);
        return sh.area();
    }

    public static int viaClass(Sq q) { return q.area(); }

    public static int cast(Sq q) { return ((Sq) (Shape) q).s; }
}
```
<!-- example-m4: valid/m4-dispatch -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#cast(Lp/A$Sq;)I",
      "compiler": "javac",
      "params": [
        {"name":"q","type":"Lp/A$Sq;","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"q"},"line":19},
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"field","base":{"k":"local","name":"q"},"class":"p.A$Sq","name":"s"}},"line":19},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":19}
      ]
    },
    {
      "id": "p.A#viaClass(Lp/A$Sq;)I",
      "compiler": "javac",
      "params": [
        {"name":"q","type":"Lp/A$Sq;","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"q"},"line":17},
        {"k":"assign","local":"t1","value":{"k":"call","target":"p.A$Sq#area()I","args":[{"k":"load","place":{"k":"local","name":"q"}}],"dispatch":"exact"},"line":17},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":17}
      ]
    },
    {
      "id": "p.A#viaIface(I)I",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"Lp/A$Sq;"},
        {"name":"sh","type":"Lp/A$Sq;"},
        {"name":"t2","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"t1","value":{"k":"new","class":"p.A$Sq"},"line":13},
        {"k":"call","target":"p.A$Sq#<init>(I)V","args":[{"k":"load","place":{"k":"local","name":"t1"}},{"k":"load","place":{"k":"local","name":"n"}}],"dispatch":"exact","line":13},
        {"k":"assign","local":"sh","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":13},
        {"k":"check.nonnull","place":{"k":"local","name":"sh"},"line":14},
        {"k":"assign","local":"t2","value":{"k":"call","target":"p.A$Sq#area()I","args":[{"k":"load","place":{"k":"local","name":"sh"}}],"dispatch":"cha"},"line":14},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t2"}},"line":14}
      ]
    },
    {
      "id": "p.A$Sq#<init>(I)V",
      "compiler": "javac",
      "params": [
        {"name":"this","type":"Lp/A$Sq;","nullable":false,"unsigned":false},
        {"name":"s","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"V","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"this"},"line":8},
        {"k":"store","place":{"k":"field","base":{"k":"local","name":"this"},"class":"p.A$Sq","name":"s"},"value":{"k":"load","place":{"k":"local","name":"s"}},"line":8},
        {"k":"return","line":8}
      ]
    },
    {
      "id": "p.A$Sq#area()I",
      "compiler": "javac",
      "params": [
        {"name":"this","type":"Lp/A$Sq;","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"},
        {"name":"t2","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"this"},"line":9},
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"field","base":{"k":"local","name":"this"},"class":"p.A$Sq","name":"s"}},"line":9},
        {"k":"check.nonnull","place":{"k":"local","name":"this"},"line":9},
        {"k":"assign","local":"t2","value":{"k":"load","place":{"k":"field","base":{"k":"local","name":"this"},"class":"p.A$Sq","name":"s"}},"line":9},
        {"k":"return","value":{"k":"binop","op":"imul","left":{"k":"load","place":{"k":"local","name":"t1"}},"right":{"k":"load","place":{"k":"local","name":"t2"}}},"line":9}
      ]
    }
  ],
  "classes": [
    {
      "name": "p.A$Sq",
      "kind": "final",
      "super": "java.lang.Object",
      "fields": [
        {"name":"s","type":"I","final":true,"nullable":false,"unsigned":false}
      ]
    }
  ]
}
```

`m4-throw`: a `throw` of a fresh exception. `new E; dup; ldc "…"; invokespecial E.<init>; athrow` is the one statement `throw` of the class (L35): no value, no message and no constructor `call`. `check` and `bare` throw a predefined class (`IllegalArgumentException` with a message, `IllegalStateException` without one). `app` throws the application class `p.A$MyExn`, a modeled exception class: its one constructor passes the message to `RuntimeException`'s, so it is trivial, and its record is in `classes` with a `super` that is a predefined class. The structurer keeps in the `if` the arm that is shorter and writes the other after it (13.5, case 4): in `check` and `bare` the two arms have one statement each, so the `throw` follows the `if`; in `app` the `throw` is shorter than the division, so it stays inside the negated test. A `throw` ends the body as a `return` does (V-BODY-1).

<!-- source-m4: m4-throw -->
```java
package p;

public class A {
    public static class MyExn extends RuntimeException {
        public MyExn(String m) { super(m); }
    }

    public static int check(int a) {
        if (a < 0) {
            throw new IllegalArgumentException("negative");
        }
        return a;
    }

    public static int app(int a) {
        if (a == 0) {
            throw new MyExn("zero");
        }
        return 10 / a;
    }

    public static void bare(int a) {
        if (a > 5) {
            throw new IllegalStateException();
        }
    }
}
```
<!-- example-m4: valid/m4-throw -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#app(I)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmpeq","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"throw","class":"p.A$MyExn","line":17}
          ],
          "else": [],
          "line": 16
        },
        {"k":"check.divisor","divisor":{"k":"load","place":{"k":"local","name":"a"}},"line":19},
        {"k":"return","value":{"k":"binop","op":"idiv","left":{"k":"const","type":"I","value":"10"},"right":{"k":"load","place":{"k":"local","name":"a"}}},"line":19}
      ]
    },
    {
      "id": "p.A#bare(I)V",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"V","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmple","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"5"}},
          "then": [
            {"k":"return","line":26}
          ],
          "else": [],
          "line": 23
        },
        {"k":"throw","class":"java.lang.IllegalStateException","line":24}
      ]
    },
    {
      "id": "p.A#check(I)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"return","value":{"k":"load","place":{"k":"local","name":"a"}},"line":12}
          ],
          "else": [],
          "line": 9
        },
        {"k":"throw","class":"java.lang.IllegalArgumentException","line":10}
      ]
    }
  ],
  "classes": [
    {
      "name": "p.A$MyExn",
      "kind": "class",
      "super": "java.lang.RuntimeException",
      "fields": []
    }
  ]
}
```

`m4-args`: calls whose descriptors have a narrow type, an array and `void`. `useFlag` passes `a > 0` to a `boolean` parameter: the two arms assign the stack variable `s0` the constants 1 and 0, so `s0` is a `Z`-local (every assignment of it is in range of `Z`) and the call is linked (3.2.3, form 5; L19 (d)). `useByte` passes `(byte) a`, an `i2b` (form 2). In the callees a `Z` or `B` parameter is copied at entry (`f_1`, `b_1`: L7). `viaArrays` calls `mk`, which returns a fresh array, then `fill`, a `void` method that writes it (the call is a statement), and reads an element. `fill` is the loop of `m3-arrays`.

<!-- source-m4: m4-args -->
```java
package p;

public class A {
    static int flag(boolean f) { return f ? 1 : 0; }

    static int small(byte b) { return b + 1; }

    static void fill(int[] a, int v) {
        for (int i = 0; i < a.length; i++) {
            a[i] = v;
        }
    }

    static int[] mk(int n) { return new int[n]; }

    public static int useFlag(int a) { return flag(a > 0); }

    public static int useByte(int a) { return small((byte) a); }

    public static int viaArrays(int n) {
        int[] a = mk(n);
        fill(a, 3);
        return a[0];
    }
}
```
<!-- example-m4: valid/m4-args -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#fill([II)V",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"[I","nullable":false,"unsigned":false},
        {"name":"v","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"V","nullable":false,"unsigned":false},
      "locals": [
        {"name":"i","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"i","value":{"k":"const","type":"I","value":"0"},"line":9},
        {
          "k": "loop",
          "id": 0,
          "body": [
            {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":9},
            {
              "k": "if",
              "cond": {"k":"cmp","op":"icmpge","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"alen","array":{"k":"local","name":"a"}}},
              "then": [
                {"k":"break","target":0}
              ],
              "else": [],
              "line": 9
            },
            {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":10},
            {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}},"line":10},
            {"k":"store","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"load","place":{"k":"local","name":"i"}}},"value":{"k":"load","place":{"k":"local","name":"v"}},"line":10},
            {"k":"assign","local":"i","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"i"}},"right":{"k":"const","type":"I","value":"1"}},"line":9}
          ]
        },
        {"k":"return","line":12}
      ]
    },
    {
      "id": "p.A#flag(Z)I",
      "compiler": "javac",
      "params": [
        {"name":"f","type":"Z","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"f_1","type":"I"},
        {"name":"s0","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"f_1","value":{"k":"conv","op":"ofBool","arg":{"k":"load","place":{"k":"local","name":"f"}}}},
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmpeq","left":{"k":"load","place":{"k":"local","name":"f_1"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"0"},"line":4}
          ],
          "else": [
            {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"1"},"line":4}
          ],
          "line": 4
        },
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"s0"}},"line":4}
      ]
    },
    {
      "id": "p.A#mk(I)[I",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"[I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"[I"}
      ],
      "body": [
        {"k":"check.newsize","length":{"k":"load","place":{"k":"local","name":"n"}},"line":14},
        {"k":"assign","local":"t1","value":{"k":"newarray","type":"[I","length":{"k":"load","place":{"k":"local","name":"n"}}},"line":14},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":14}
      ]
    },
    {
      "id": "p.A#small(B)I",
      "compiler": "javac",
      "params": [
        {"name":"b","type":"B","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"b_1","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"b_1","value":{"k":"conv","op":"ofByte","arg":{"k":"load","place":{"k":"local","name":"b"}}}},
        {"k":"return","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local","name":"b_1"}},"right":{"k":"const","type":"I","value":"1"}},"line":6}
      ]
    },
    {
      "id": "p.A#useByte(I)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"t1","value":{"k":"call","target":"p.A#small(B)I","args":[{"k":"conv","op":"i2b","arg":{"k":"load","place":{"k":"local","name":"a"}}}]},"line":18},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":18}
      ]
    },
    {
      "id": "p.A#useFlag(I)I",
      "compiler": "javac",
      "params": [
        {"name":"a","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"s0","type":"I"},
        {"name":"t1","type":"I"}
      ],
      "body": [
        {
          "k": "if",
          "cond": {"k":"cmp","op":"icmple","left":{"k":"load","place":{"k":"local","name":"a"}},"right":{"k":"const","type":"I","value":"0"}},
          "then": [
            {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"0"},"line":16}
          ],
          "else": [
            {"k":"assign","local":"s0","value":{"k":"const","type":"I","value":"1"},"line":16}
          ],
          "line": 16
        },
        {"k":"assign","local":"t1","value":{"k":"call","target":"p.A#flag(Z)I","args":[{"k":"load","place":{"k":"local","name":"s0"}}]},"line":16},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":16}
      ]
    },
    {
      "id": "p.A#viaArrays(I)I",
      "compiler": "javac",
      "params": [
        {"name":"n","type":"I","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"[I"},
        {"name":"a","type":"[I"},
        {"name":"t2","type":"I"}
      ],
      "body": [
        {"k":"assign","local":"t1","value":{"k":"call","target":"p.A#mk(I)[I","args":[{"k":"load","place":{"k":"local","name":"n"}}]},"line":21},
        {"k":"assign","local":"a","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":21},
        {"k":"call","target":"p.A#fill([II)V","args":[{"k":"load","place":{"k":"local","name":"a"}},{"k":"const","type":"I","value":"3"}],"line":22},
        {"k":"check.nonnull","place":{"k":"local","name":"a"},"line":23},
        {"k":"check.index","array":{"k":"local","name":"a"},"index":{"k":"const","type":"I","value":"0"},"line":23},
        {"k":"assign","local":"t2","value":{"k":"load","place":{"k":"elem","array":{"k":"local","name":"a"},"index":{"k":"const","type":"I","value":"0"}}},"line":23},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t2"}},"line":23}
      ]
    }
  ]
}
```

`m4-refused`: what M4 refuses and with which code, each method at the instruction that carries the reason (`at` is its bytecode offset in `javap -c`). `same` compares two references (`if_acmpne`): `IDENTITY` (L37), a type row of step 3; `hash` calls `Object.hashCode` (`IDENTITY`, step 1). `bump` reads and writes a non-final static (`MUTABLE_STATIC` at both reads and at the `putstatic`: L38.2); `put` reads a non-final static array (`MUTABLE_STATIC` at `getstatic`) and writes its element: step 1 refuses it, so L38's flow, which step 3 asks (M5-T2-f1, J6), is not asked, and the `iastore` carries no `STATIC_ARRAY_WRITE`. These static-read reasons follow M5's L38; the example retains its M4 name. `sync` has a monitor (`MONITOR` at each of its three instructions) and the handler that javac writes for it. `eq` calls the `equals` of a record, which is an `invokedynamic` method: `INVOKEDYNAMIC` at the call (L39). `speak` calls an interface method that two classes implement: `UNRESOLVED_DISPATCH` (L34). `boom` constructs an `AssertionError`, a platform class that is not a predefined exception (`UNSUPPORTED_INSN:new`), and calls its constructor (`UNKNOWN_EXTERNAL`, 7.1). No method is lifted, so the document has no `classes`.

<!-- source-m4: m4-refused -->
```java
package p;

public class A {
    public static final class Box {
        int v;
        public Box(int v) { this.v = v; }
    }

    public record P(int x, int y) {}

    public interface Animal { int sound(); }

    public static final class Dog implements Animal { public int sound() { return 1; } }

    public static final class Cat implements Animal { public int sound() { return 2; } }

    static int counter;
    static int[] table = new int[4];

    public static boolean same(Box a, Box b) { return a == b; }

    public static int hash(Box a) { return a.hashCode(); }

    public static int bump() {
        counter++;
        return counter;
    }

    public static void put(int i, int v) { table[i] = v; }

    public static int sync(Box a) {
        synchronized (a) {
            return a.v;
        }
    }

    public static boolean eq(P p, P q) { return p.equals(q); }

    public static int speak(Animal a) { return a.sound(); }

    public static void boom() { throw new AssertionError(); }
}
```
<!-- example-m4: valid/m4-refused -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#boom()V",
      "compiler": "javac",
      "refused": [
        {"code":"UNSUPPORTED_INSN","detail":"new","at":0,"line":41},
        {"code":"UNKNOWN_EXTERNAL","detail":"java.lang.AssertionError#<init>()V","at":4,"line":41}
      ]
    },
    {
      "id": "p.A#bump()I",
      "compiler": "javac",
      "refused": [
        {"code":"MUTABLE_STATIC","at":0,"line":25},
        {"code":"MUTABLE_STATIC","at":5,"line":25},
        {"code":"MUTABLE_STATIC","at":8,"line":26}
      ]
    },
    {
      "id": "p.A#eq(Lp/A$P;Lp/A$P;)Z",
      "compiler": "javac",
      "refused": [
        {"code":"INVOKEDYNAMIC","at":2,"line":37}
      ]
    },
    {
      "id": "p.A#hash(Lp/A$Box;)I",
      "compiler": "javac",
      "refused": [
        {"code":"IDENTITY","at":1,"line":22}
      ]
    },
    {
      "id": "p.A#put(II)V",
      "compiler": "javac",
      "refused": [
        {"code":"MUTABLE_STATIC","at":0,"line":29}
      ]
    },
    {
      "id": "p.A#same(Lp/A$Box;Lp/A$Box;)Z",
      "compiler": "javac",
      "refused": [
        {"code":"IDENTITY","at":2,"line":20}
      ]
    },
    {
      "id": "p.A#speak(Lp/A$Animal;)I",
      "compiler": "javac",
      "refused": [
        {"code":"UNRESOLVED_DISPATCH","at":1,"line":39}
      ]
    },
    {
      "id": "p.A#sync(Lp/A$Box;)I",
      "compiler": "javac",
      "refused": [
        {"code":"MONITOR","at":3,"line":32},
        {"code":"MONITOR","at":9,"line":33},
        {"code":"EXCEPTION_HANDLER","at":11,"line":34},
        {"code":"MONITOR","at":13,"line":34}
      ]
    }
  ]
}
```

`m4-leaf` (M4-T16b): rule 4 of the class set (2.6). `readBase` and `readLone` are the entries, and each reads one `int` field of the class that its parameter names: a `check.nonnull` and a read of the field (L32). `p.A$Base` and `p.A$Lone` are classes of kind `class` (neither final nor abstract) whose superclass is `java.lang.Object`. `p.A$Sub` extends `p.A$Base`, and no method of the document names it: its record is in `classes` because `Base` is a member of kind `class` and `Sub` is an analysed class whose `super` is `Base` (rule 4). So a reader finds that a record names `p.A$Base` as its `super`, and that `Base` has an analysed subclass: it is no leaf class. No record names `p.A$Lone` as its `super`: `Lone` has no analysed subclass, and it is the class that the checker's leaf rule takes as a leaf class (`docs/ownership.md` section 3, as M4-T16c amends it). `p.A` itself is no member (no `this` and no parameter has its type), and a record of it would be reached from nothing (V-CLS-2). The lifter reads `Sub` whatever the entries are: with `readLone` as the only entry, `Base` is no member, and the document is the one of `readLone` alone, without `Sub`. V-CLS-2 reaches `Sub`'s record through `Base` and rule 4; its two patches take that away (`Sub`'s `super` is changed, or `Base` becomes final: no subclass of a final class is reached).

<!-- source-m4: m4-leaf -->
```java
package p;

public class A {
    public static class Base {
        public int v;
    }

    public static final class Sub extends Base {
        public int w;
    }

    public static class Lone {
        public int u;
    }

    public static int readBase(Base b) { return b.v; }

    public static int readLone(Lone l) { return l.u; }
}
```
<!-- example-m4: valid/m4-leaf -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "p.A#readBase(Lp/A$Base;)I",
      "compiler": "javac",
      "params": [
        {"name":"b","type":"Lp/A$Base;","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"b"},"line":16},
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"field","base":{"k":"local","name":"b"},"class":"p.A$Base","name":"v"}},"line":16},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":16}
      ]
    },
    {
      "id": "p.A#readLone(Lp/A$Lone;)I",
      "compiler": "javac",
      "params": [
        {"name":"l","type":"Lp/A$Lone;","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [
        {"name":"t1","type":"I"}
      ],
      "body": [
        {"k":"check.nonnull","place":{"k":"local","name":"l"},"line":18},
        {"k":"assign","local":"t1","value":{"k":"load","place":{"k":"field","base":{"k":"local","name":"l"},"class":"p.A$Lone","name":"u"}},"line":18},
        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}},"line":18}
      ]
    }
  ],
  "classes": [
    {
      "name": "p.A$Base",
      "kind": "class",
      "super": "java.lang.Object",
      "fields": [
        {"name":"v","type":"I","final":false,"nullable":false,"unsigned":false}
      ]
    },
    {
      "name": "p.A$Lone",
      "kind": "class",
      "super": "java.lang.Object",
      "fields": [
        {"name":"u","type":"I","final":false,"nullable":false,"unsigned":false}
      ]
    },
    {
      "name": "p.A$Sub",
      "kind": "final",
      "super": "p.A$Base",
      "fields": [
        {"name":"w","type":"I","final":false,"nullable":false,"unsigned":false}
      ]
    }
  ]
}
```

### M6 closed-tree examples

These are rule-text documents, not verdict fixtures or new goldens. The marker keeps them out of earlier executable example sets until the hierarchy consumer adds the reader. `m6-tree` has no node at a boundary: its parameters are two final variants. The ordinary copy injects a variant into local `s`; the direct test proves the marked narrowing. Its nested node makes the class-set reach and intermediate-node checks visible. The structure keeps the `if` chain; each test's Lean expression is a match on its inductive.

<!-- example-m6: valid/m6-tree -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "r.Use#tag(Lr/A;Lr/B;)I",
      "compiler": "assembler",
      "params": [
        {"name":"a","type":"Lr/A;","nullable":false,"unsigned":false},
        {"name":"b","type":"Lr/B;","nullable":false,"unsigned":false}
      ],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [{"name":"s","type":"Lr/S;"},{"name":"x","type":"Lr/A;"}],
      "body": [
        {"k":"assign","local":"s","value":{"k":"load","place":{"k":"local","name":"a"}}},
        {"k":"if","cond":{"k":"cmp","op":"icmpne","left":{"k":"test","class":"r.A","arg":{"k":"load","place":{"k":"local","name":"s"}}},"right":{"k":"const","type":"I","value":"0"}},
         "then":[{"k":"assign","local":"x","value":{"k":"load","place":{"k":"local","name":"s"}},"narrow":true},{"k":"return","value":{"k":"const","type":"I","value":"1"}}],
         "else":[{"k":"return","value":{"k":"const","type":"I","value":"0"}}]}
      ]
    }
  ],
  "classes": [
    {"name":"r.A","kind":"final","super":"r.M","fields":[]},
    {"name":"r.B","kind":"final","super":"r.S","fields":[]},
    {"name":"r.M","kind":"abstract","super":"r.S","fields":[],"sealed":true,"permitted":["r.A"]},
    {"name":"r.S","kind":"abstract","super":"java.lang.Object","fields":[],"sealed":true,"permitted":["r.M","r.B"]}
  ]
}
```

`m6-unmarked-cycle` is a validator-valid document under the earlier shape rules, and a checker-rejected method. It establishes no hierarchy type. V6's patch marks the record and is T1 of the approved third-redesign plants; its self-list satisfies the other five checks and its cycle violates V6. This preserves the distinction between a document's validity and its methods' ownership verdicts.

<!-- example-m6: valid/m6-unmarked-cycle -->
```json
{
  "schema": "achates-ir/0.1",
  "methods": [
    {
      "id": "r.Use#unmarked(Lr/S;)I",
      "compiler": "assembler",
      "params": [{"name":"s","type":"Lr/S;","nullable":false,"unsigned":false}],
      "ret": {"type":"I","nullable":false,"unsigned":false},
      "locals": [],
      "body": [{"k":"return","value":{"k":"const","type":"I","value":"0"}}]
    }
  ],
  "classes": [{"name":"r.S","kind":"abstract","super":"r.S","fields":[]}]
}
```

## 12. Assumptions and open items

- **A1. `boolean`, `byte`, `short` and `char` arguments are values of their types.** The JVMS narrows a `boolean`, `byte`, `short` or `char` on return (`ireturn`) and into fields and arrays (`putfield`, `bastore`, `castore`, `sastore`), but not on entry: an invoker may pass any `int` for a `boolean` or `byte` parameter, and the callee's `iload` then sees it. `ofBool`, `ofByte`, `ofShort` and `ofChar` at entry (L7) make the model right for the arguments that are values of the type only: 0 and 1, −128 … 127, −32768 … 32767, 0 … 65535 (M3-T1a extended the item from `boolean` to the three narrow types: the gap is the same, and the word that closes it, if the promise package has one, covers all four). `docs/value-format.md` spells a `Z` as `true` or `false`, so the differential runs pass 0 and 1 only, and so does the code of `javac`, ECJ and `kotlinc` (a `boolean` is `iconst_0`, `iconst_1` or a bitwise operation on those). Nothing in the tests reaches the gap. Whether this is a word of the `assumes` vocabulary, or a condition of "any JVM state that satisfies A" (PLAN §13), is a decision for the promise package (M3): it is listed for M3-T9 in `STATUS.md` under "Needs a human". From M2 on the assumption is about the arguments of the entries only: a model never passes a `Z` argument, because a call of a method with a `Z` parameter is refused (L19).
- **A2. Methods without code.** An `abstract` or `native` method is not an entry of `extract` (a usage error). M4's dispatch analysis needs none: it selects concrete methods (L34), so a `target` is never abstract, and an abstract method has no record. If a later milestone needs one, it adds a record kind or a reason code to this file.
- **A3. No void, no narrow types. Closed by M3-T1a.** The M1 lifter refused `V`, `B`, `S`, `C` at the boundary, because a void result needs the value format to say what a void outcome looks like (`docs/value-format.md`, M3-T16a) and the narrow types need narrowing at returns and stores (JVMS `ireturn`). M3 lifts them: `V` is a return type with `return` and no value (3.3, L8), the narrow types cross the boundary with the conversions of 3.2.1 (L7) and are narrowed inside bodies with `i2b`, `i2s`, `i2c` (L28) and in arrays by the typed store (section 1). The value format and the Lean bridge follow (M3-T16a, M3-T16b).
- **A4. Offsets.** ASM's tree API does not give the offset of an instruction: `Label.getOffset()` throws for the labels that `ClassReader` makes, and instructions other than labels have no offset at all (checked, `docs/notes/ir-offsets.md`). The lifter computes `at` from the instruction sizes of the Code attribute, and checks its result against the line-number and local-variable tables, which carry offsets.
- **A5. Lean names.** The IR says which operation a node is. The mapping from `op` to the Lean definition, and from `check.divisor` and the division to Lean, is `docs/naming.md` (M1-T3, M1-T6). A proof must be able to see the check (PLAN §6.1): the emitter emits one Lean step for each `check.divisor`, in array order (section 5, 4).
- **A6. A class the JVM does not verify, and a disagreement of the analyses.** `plan/M1-tasks.md` (M1-T2) says that a disagreement between ASM's analysis and the StackMapTable refuses the method. PLAN §7 has no reason code for it, and inventing one is a change to PLAN. Decided at `M2-plan` (decision "M2-plan", item 3): no reason code, PLAN §7 unchanged. It is a failure of the tool, which never gives a wrong model, and the pinned JVM's verifier comes first (L12): ASM's `Analyzer` ignores the StackMapTable, so a frame less precise than the analysis (the M1-T2 review's `FrameTop`: `TOP` for a local that is read afterwards) passed the cross-check, and HotSpot rejects it. M1 methods have no frames, so M1 could not meet the case; M2's branches make frames common. Implemented by M2-T1c (`docs/notes/lift.md`, "The JVM's verifier first"). M3 (L12) reads references by their types in the analysis: arrays by dimensions and leaf, a class by name; a frame may be less precise than the analysis (`[I` where only `null` was stored) and may not differ otherwise. A class whose link verifies a class of major version 50 instead has step 1's `VERIFIER_CHOICE` (PLAN §7, M5-T1-f1); this is a refusal, never A6's tool failure.
- **A7. Class initialization.** An `invokestatic` initializes the callee's class when it first runs, and the static initializer can throw or have an effect the model does not have. The model runs no static initializer, as it runs none for the class of an entry (constants are inlined by the compiler, PLAN §3.3). M2 adds no check; M5's `CLINIT_SIDE_EFFECT` is the rule for the constants it models, and the promise package (M3) must state what is assumed of the other initializers. M4 adds `new` to the instructions that need a class initialized (A11).
- **A8. Stack depth.** A deep recursion makes the JVM throw `StackOverflowError`, and the model can run out of stack too; the semantics of section 4 has no such outcome (PLAN §13, `no_stack_overflow`). A differential run bounds recursion by its inputs (`bound`, `docs/fixture-format.md` section 9.2) and treats a stack overflow on either side as a case to investigate, never as agreement.
- **A9. Out of memory.** `newarray` and `multianewarray` make an object of any length that a non-negative `int` can be, and the model assumes that they succeed (PLAN §13, `no_oom`); the semantics of section 4 has no `OutOfMemoryError` outcome. The pinned JVM throws one for `Integer.MAX_VALUE` and `Integer.MAX_VALUE - 1` on every heap and for shorter lengths on a small heap, and it can throw one where the text says `NegativeArraySizeException`: for `new int[Integer.MAX_VALUE][-1]` it allocates the outer array first (L26). So for such lengths the model and the JVM differ by assumption, not by a defect: the check of the sign of a count (`check.newsize`) is the only one that `newarray` has, a differential run keeps array sizes small (PLAN §9.2), and an `OutOfMemoryError` on the JVM side is a case to skip and count, never agreement.
- **A10. The heap is the JVM's, the model's is not.** Section 4 gives the IR the heap of the JVM, aliasing included, so that a lifter can be checked against the JVM on any input. The Lean model that the emitter writes has no heap and is right only for what the checker accepts under the assumptions of its manifest (`docs/ownership.md`: disjoint arguments, no stored alias). Nothing in this file says that a method is accepted; a document of a method that `docs/ownership.md` rejects is a valid document.
- **A11. Class initialization at a `new`.** A `new C` initializes `C` when it first runs (JVMS §5.5), and the initializer can throw, or write what the model does not know. The model runs no initializer, as for the class of an entry and the class of a static callee (A7). The promise's word is `clinit_ok`, which covers a `new` from M4 (`docs/promise/assumptions.md` section 2; decision "M3-T9d"); an instance call (`invokevirtual`, `invokeinterface`, `invokespecial`) initializes nothing, and its method can be entered whatever the state of its class.
- **A12. Interfaces are `Object` to the verifier.** JVMS §4.10.1.2 makes the verifier accept a value of any class where an interface is expected, so a verified class can pass an object that does not implement the interface that an `invokeinterface` names, and the JVM then throws `IncompatibleClassChangeError` at the call. No model shows that, and no assumption of the promise excludes it: L34 (e) asks for a receiver whose type is a class that is known to implement the interface, and leaves every other `invokeinterface` unlinked (`UNKNOWN_EXTERNAL`), the sound direction. A promise text that excludes the case (a word of `assumes`, a change of version 2) would let L34 drop (e).
- **A13. The fields of an object hold values that a JVMS instruction could have stored.** The narrow fields are read as the values of their types (section 1; 3.2.3, form 7): a `byte` field that holds 200 because native code or `Unsafe` wrote it is outside the model. This is the "Values" bullet of standing condition 1 of `docs/promise/assumptions.md`, applied to fields; the harness builds every object from values of the types (`docs/value-format.md`).

## 13. Structuring

The structurer (`frontend/structure`, M2-T2a) turns the *block form* that the lifter writes (L14 to L20) into the `body`, and the `outlines`, of a lifted method. Like L3 and L13, the policy is fixed here so that the golden documents are determined: the same block form gives the same bytes. The structure that comes out is correct by the argument of 13.8, which a reviewer can check against it, and the output is validated by section 10 and 10a before the structurer returns it, as the lifter's output is (L12).

### 13.1 The block form

The block form of a method is the list of its blocks (L14), numbered 0, 1, … in ascending order of their first instruction (the entry block, when the method has one, is block 0). Each block has its statements, an array of statements of section 3 in the order of its instructions (its last statement is a `return` or a `throw` when its terminator is `exit`), and one terminator. The terminator gives the block's *arms*; each arm names a block and is one *edge*, so two arms to one block are two edges.

- `exit`: no arm.
- `goto t`: one arm, to `t`.
- `branch c T F`: two arms, the *taken* arm to `T` and the *fall* arm to `F`; `c` is a `cmp` or a `nullcmp`.
- `switch s K D`: the keys of `K` are grouped by target block, leaving out every key whose target is the target of `D` (the default arm covers those keys); the keys of a group ascend, and the groups ascend by their first key, as signed integers. There is one arm for each group, in that order, and then the arm of `D`. **The targets here are those after jump threading (below), which comes first:** two keys whose targets thread to one block are one group, and a key whose target threads to the target of `D` is left out (`case 1: break;` is a block that is only a `goto`).

**Jump threading** comes first. A block is *trivial* when it has no statement and its terminator is `goto t`. Every arm that goes to a trivial block goes instead to the end of its chain: from the trivial block, follow its `goto` as long as the block reached is trivial and has not been passed already; the block where that stops, which is not trivial or is the first one reached twice (a cycle of trivial blocks), is where the arm goes. Block 0 stays the entry. A trivial block that no arm reaches is dropped from the form. No statement is dropped (a trivial block has none), and a `goto` has no `line` that the output would lose (`break`, `continue` and `loop` have none, 3.3). Threading is what makes a `continue` or a `break` that `javac` writes as a `goto` to a `goto` not cost a `block`. Everything below is about the form after threading.

### 13.2 Order, dominators, loops, reducibility

All of this is computed from block 0 on the arms of 13.1.

- *Order.* A depth-first search from block 0 visits the successors of a block in ascending order of their numbers, each block once. The *reverse postorder number* `rpo(b)` is the position of `b` in the reverse of the order in which the search finished with the blocks: `rpo(0) = 0`.
- *Dominators.* A block `a` *dominates* `b` when every path from block 0 to `b` passes `a`; a block dominates itself. The *immediate dominator* of `b` is the nearest dominator other than `b`.
- *Edges.* An edge from `u` to `v` is a *retreating* edge when `rpo(v) ≤ rpo(u)`, and a *back edge* when `v` dominates `u`.
- *Reducible.* The graph is *reducible* when every retreating edge is a back edge. Otherwise the method is refused with `IRREDUCIBLE_CFG`: no block is split and no code is duplicated. The reason's `at` is the offset of the first instruction of the lowest-numbered block that is the target of a retreating edge that is not a back edge (it is never block 0, which dominates every block), and its `line` is that instruction's (L10).
- *Loops.* A *header* is the target of a back edge. The *loop* of a header `h` is `h` and every block from which the source of a back edge into `h` can be reached without passing `h`. In a reducible graph `h` dominates its loop, two loops are nested or disjoint, and the *parent* of a loop is the smallest other loop that contains its header.

### 13.3 Regions and units

A *region* is a part of the graph that becomes one array: the *method region* (every block; it has no head), or the *loop region* of a header `h` (the blocks of the loop of `h`; its *head* is `h`). Inside a region `R`:

- The *units* are the blocks of `R` that are in no loop that is inside `R`, and one *loop unit* for each loop whose parent is the loop of `R` (in the method region: each loop with no parent). The loop unit is named by its header, which is its *entry*; a block is its own unit and entry.
- The *region graph* has the units as nodes and an edge for each arm of a block `x` of `R` to a block `y`, as follows. If `y` is not in `R`, the arm leaves the region and gives no edge. If `y` is the head of `R`, the arm is a *continue* and gives no edge. Otherwise it is an edge from the unit of `x` to the unit of `y`, unless that is the same unit. The arms of the blocks of one loop unit that go to one unit count as one edge; every arm of an ordinary block is its own edge. The *indegree* of a unit is its number of edges in.
- The region graph has no cycle (every back edge into the head of `R` or inside a loop unit was left out), and in ascending order of `rpo` of the entries its units are in a topological order. The *dominator tree* of the region graph, from the head unit (in the method region, the unit of block 0), is defined as in 13.2; the *children* of a unit are the units it immediately dominates.
- A unit is *labeled* when its indegree is at least 2, or its immediate dominator is a loop unit (control leaves a loop unit only through a `break`, so what follows it is reached by one). The *labeled children* of a unit are listed in descending order of `rpo` of their entries.

### 13.4 Construction

`gen(u, R, ctx, k)` is the array of statements for the unit `u` of the region `R` and for everything that `u` dominates in `R`: its labeled children, each after the `block` or the loop that ends before it, and the other units, each inside the code of the unit whose arm reaches it; `k` is the block (or none) that the code after the array starts with, so that a branch to `k` at the end of the array needs no jump; `ctx` is a stack, innermost last, of entries `(block-end c L)`, `(loop-exit c L)` and `(loop-continue h L)`, which say what a jump to the block `c` or `h` is. Labels are *symbols*: fresh, and numbered at the end (13.7). The structured body is

```
body := gen(the unit of block 0, the method region, empty ctx, none)

gen(u, R, ctx, k) := within(u, [c1, ..., cm], R, ctx, k)          -- c1..cm: the labeled children of u in R, as in 13.3

within(u, [c1, ..., cm], R, ctx, k) :=
    if m >= 2, or m = 1 and u is not a loop unit:
        L := a new symbol
        body := within(u, [c2, ..., cm], R, ctx + (block-end c1 L), c1)      -- the end of body goes on to the code of c1
        stmts := [ block L { body } ] if a `break L` occurs in body, else body
        return stmts ++ gen(c1, R, ctx, k)
    if m = 1 (u is a loop unit):
        L := a new symbol
        return [ loopStmt(u, ctx + (loop-exit c1 L), L) ] ++ gen(c1, R, ctx, k)
    if m = 0 and u is a loop unit:
        L := a new symbol
        return [ loopStmt(u, ctx, L) ]
    if m = 0 and u is a block:
        return code(u, R, ctx, k)

loopStmt(h, ctx, L) := loop L { gen(h, the loop region of h, ctx + (loop-continue h L), h) }
                                                                          -- the end of the body goes on to h: the loop repeats

code(b, R, ctx, k) := the statements of b ++ the code of its terminator, where branch(y) := doBranch(y, R, ctx, k):
    exit:               nothing
    goto t:             branch(t)
    branch c T F:       mkIf(c, branch(T), branch(F), the line of the branch)             -- 13.5
    switch s K D:       [ switch s { cases: for each arm of K, in order: { keys: its keys, body: branch(its target) },
                                     default: branch(D), line: the line of the switch } ]

doBranch(y, R, ctx, k) :=
    if y = k:                                               []
    else if ctx has an entry whose block is y (the innermost):   [ continue L ] for (loop-continue y L); [ break L ] for the other two
    else:                                                   gen(the unit of y, R, ctx, k)     -- an unlabeled unit that this arm alone reaches
```

A `break` or `continue` of a symbol is the statement of 3.3. A `loop` and a `block` are written as 3.3 says, with the symbol as `id` until 13.7. The statements of a block are copied into its array as they are (the structurer changes no statement, section 5, 7), and the code of the terminator follows them.

### 13.5 The `if`

`mkIf(c, A, E, line)` receives the arrays of the taken arm (`A`) and of the fall arm (`E`) and writes the first of these that applies, with the `line` of the branch. The *size* of an array is its number of statements, the statements it holds counted too.

1. `A` and `E` are both empty: `if c { } else { }`.
2. `A` is empty: `if ¬c { E } else { }`, with `¬c` the negation of `c` (3.2.2: a `cmp` has the opposite `op`, a `nullcmp` the other of `isnull` and `notnull`).
3. `E` is empty: `if c { A } else { }`.
4. Neither `A` nor `E` can complete normally (3.3): the one with fewer statements stays in the `if` and the other follows it. If the size of `E` is smaller than the size of `A`: `if ¬c { E } else { }` and the statements of `A` after it. Otherwise (`A` is not larger): `if c { A } else { }` and the statements of `E` after it.
5. `A` cannot complete normally: `if c { A } else { }`, and the statements of `E` after it, in the enclosing array.
6. `E` cannot complete normally: `if ¬c { E } else { }`, and the statements of `A` after it.
7. Otherwise: `if c { A } else { E }`.

So `then` is the code the JVM jumps to, except where an arm is empty or ends in a jump; an arm that jumps away lets the other follow the `if` (so a loop with several exits tests, breaks, and goes on, one statement after another, and a method with several early returns is flat, whichever way `javac` laid out the guard: row 4 keeps the guard's own return inside and the rest of the method after it); and an arm that ends where the code goes on needs no jump. The nesting that is left (an `else if` chain whose arms go on) is what 13.6 cuts.

### 13.6 Outlining

After 13.4, the nesting is cut (3.5). The *roots* are `body`, and then each outline as it is made. The *height* of an array is the greatest, over its statements, of 1 for a statement that holds no non-empty array, and 1 plus the height of the highest non-empty array it holds otherwise; the height of an empty array is 0. For each root, in order, the statements are walked in pre-order with their levels (3.5). When a statement at level 31 holds an array that is not empty and has height at least 2, the array is *cut*: its statements move, in the same order, to a new outline with the next id (0, 1, … in the order of the cuts), which becomes the next root, and the array is left with the one statement `{"k":"outlined","outline":<the id>}`. The walk does not enter a cut array (its statements are the outline's, which is walked as a root). Afterwards no statement is at level 33: a statement at level 31 holds only arrays of height at most 1, whose statements, at level 32, hold nothing. A cut moves a whole array and no statement leaves it, so every array that held a check and the statement that uses it still does (13.8).

### 13.7 Labels, locals and the document

The symbols are numbered 0, 1, 2, … in the order of V-LBL-1: `loop`s and `block`s in the text, `body` first, then the outlines in id order. `locals` is the list the lifter made (L11, in the order its locals were created, L15 and L19 included), reordered into the order of V-LOC-1. `params` and `ret` are the lifter's. The record has `outlines` when the cut made one, and no member `outlines` when it did not.

### 13.8 What the structure guarantees

- **Nothing is lost, duplicated or reordered.** Every block is the argument of `code` exactly once: a labeled unit is generated by `within` of its immediate dominator, once; an unlabeled unit has one edge in, and is generated from the arm that is that edge. So each statement of the block form is in the output once, in its block's order, in one array and immediately followed by the code of its terminator; only `if`, `switch`, `loop`, `block`, `break`, `continue` and `outlined` are added, and they have no effect of their own (section 5, 7). The checks of a block stay in the arrays that hold the divisions they guard (V-DIV-1), also across a cut (a cut moves whole arrays).
- **Linear size.** The output has the statements of the blocks, at most one `if` or `switch` for each branch or switch terminator, at most one `loop` for each header, at most one `block` for each labeled unit, at most one `break` or `continue` for each arm, and one `outlined` for each cut; the arms are at most the instructions and the keys of the switches, so the size is linear in the bytecode. No code is duplicated: a graph that would need it (irreducible) is refused.
- **Deterministic.** Every choice above is fixed: the order of the search, the order of the labeled children, the rule of the `if`, the cut.
- **The structure represents the graph.** Call `gen(u, …)` the *code of `u`*. By induction on the construction: (a) running `code(b)` runs the statements of `b` and then follows the arm that the bytecode follows; (b) the array `doBranch(y)` writes starts the run of block `y`: `[]` when `y = k`, because the code that follows the array is the code of `k`, by the way `k` is passed (the body of a `block` goes on to the code of its child `c1` that follows the block, and the body of a loop goes on to the loop's header, which is where the loop repeats); a `break L` or `continue L` goes to the code that follows the `block L` (the code of `c1`, which `gen` writes after it) or the `loop L` (its exit child, written after it), or to the start of the body of `loop L`, for the entry of `y`, and when `y` is neither, it is generated here, once; (c) the rules of 13.5 and the removal of a `block` that no `break` leaves replace an array by another that runs the same statements in the same order in every state; (d) there is an entry for `y` in `ctx` whenever `y` is a labeled unit or the head of an enclosing loop: a labeled unit `y` of the region of `u` has its immediate dominator `d` open its `block` or `loop-exit` before it generates the code that holds the arm (the arm is from a unit dominated by `d` and not by `y`, because an arm from a unit that `y` dominates is a back edge, which has no edge in the region graph and is a `continue`), and an arm that leaves the region of a loop goes to a block that is labeled in the region where it is a unit (it has an edge from the loop unit that holds it, so it has indegree at least 2, or its dominator is that loop unit), and that region opened the label before it generated the loop unit; so a jump never misses its label. The arms of the blocks are the edges of the graph; the output has the same paths.
- **Soundness of what is refused.** A graph that is not reducible is refused, whole. Nothing is split to make it fit.
- **A block that no arm reaches.** Threading drops a trivial block that no arm reaches (13.1), and nothing else is dropped. The lifter never writes a block with a statement that no path reaches (L14; section 7, step 2 refuses dead code), so the structurer treats one as a failure of the tool, never as something to drop: the structure would lose its statements.

### 13.9 A reading guide

What the output looks like for what `javac` writes (the `m2-…` examples show each):

| Source | IR |
|---|---|
| `if (c) A else B` | `if c' { … } else { … }` with `c'` the jump condition: `then` is the code the JVM jumps to, usually the `else` of the source |
| `if (c) return x;` followed by code | `if c' { return x }`, and the code after it in the same array |
| `while (c) S`, `for (;c;u) S` | `loop L { if ¬c { break L }  S  u }`: the loop's own `break` is at the top; `continue` is the end of the body or a `continue L` |
| `do S while (c)` | `loop L { S  if ¬c { break L } }` |
| `break`, `continue` | a `break L`, a `continue L`, or no statement when the jump goes where the array goes on |
| `break outer`, `continue outer` | `break` or `continue` of the label of the outer loop or block |
| `c ? a : b`, `p && q`, `p || q` as a value | an `if` that assigns a stack variable `s<i>` in each arm; a short circuit is a `block` with a `break` out of the nested `if`s (the join where both tests meet) |
| `switch` | `switch` with one case for each group of keys; `break` is the end of the arm; fall-through is a `block` (or two) around the `switch`, with `break`s |
| a loop that has two exits | the first exit is `break` of the loop; each other exit is a `break` of a `block` that holds the loop |
| a nest deeper than 32 | `outlined` statements and `outlines` |
| `x = a[i]`, `a.length` | `check.nonnull(a)`, `check.index(a, i)`, `t := a[i]` (a heap read) and `x := t`; for `a.length`, `check.nonnull(a)` and the expression `alen(a)` (L23, L25) |
| `a[i] = v`, `a[i] += v` | `check.nonnull(a)`, `check.index(a, i)`, `store a[i] := v`; for `+=` the read comes first, with its own checks (L23, L24) |
| `m[i][j]` | `t := m[i]` (the row, with its checks), then the checks and the read on `t` (L23) |
| `new int[n]`, `new int[n][m]` | `check.newsize(n)`, `t := newarray [I n`; `check.newsize(n)`, `check.newsize(m)`, `t := multianewarray [[I [n, m]` (L26) |
| `a == null`, `a != null` | `nullcmp isnull` / `notnull`, an `if` like any other (L27); `null` itself is `const null` of the type its consumer gives (L22) |
| `(byte) x`, `b += 1` on a `byte` | `i2b`; `b := i2b(b + 1)` (L28); a `byte` return is `toByte` of it (L7) |
| `new A(x, y)` | `t := new A`, the statements of the arguments, then `call A#<init>(…) [t, x, y]` with `dispatch` `exact` (L31, L33); an argument with a join (`c ? x : y`) leaves `t` in stack variables of the class type (L15) |
| `o.f`, `o.f = v` | `check.nonnull(o)`, then `t := o.f` (a heap read) or `store o.f := v` (L32); `this.f` is the same with the local `this` |
| `o.m(x)` | `check.nonnull(o)`, then `call target [o, x]` with `dispatch` `exact` or `cha` (L34), as a statement or as `t := call` |
| `throw new E("m")` | the one statement `throw` of the class `E` (L35): no value, no message; the arm that ends in it can stay inside an `if` or follow it (13.5, case 4) |
| `o == null`, `o != null` on an object | `nullcmp isnull` / `notnull`, as for an array (L27, L37) |
