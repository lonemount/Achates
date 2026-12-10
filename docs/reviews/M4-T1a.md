status: approved

**M4-T1a (the text) and M4-T1b (`frontend/ir`), requested by builder-trusted, 2026-10-05.** Diff range `main...M4-T1a`. The text and the code are reviewed together (`plan/M4-tasks.md`, M4-T1a and M4-T1b).

## What the change implements

- **`docs/ir-spec.md`**, every M4 construct: section 0 (the M4 subset), 1 (class types, objects, fields), 2.1, 2.3 and 2.6 (the member `classes`, the receiver `this`, the class set, *analysed*, *platform*, *throwable*, *object class*), 3.1 to 3.4 (the place `field`, `new`, `throw`, the instance `call` and its `dispatch`, "in range" by the T-locals), 4 and 5 (objects in the heap, order of effects, rule 9), 6 (L30 to L39 and the amended L1, L2, L12, L13, L15, L19, L22, L29), 7 and 7.1 (thirteen reason codes, the closure over instance callees, the platform), 8, 9 (the canonical bytes of `classes`), 10 to 10c (the rules of M4 with 44 patches), 11 (the examples `m4-objects`, `m4-dispatch`, `m4-throw`, `m4-args`, `m4-refused`), 12 (A11 to A13), 13 (`throw` in the structurer). PLAN §3, §4 (D10, D11, D12), §6.1 to §6.3, §7 and §8 are the sources; decision "M4-T1a" and `docs/notes/ir-spec-m4.md` sections 1 to 7 say why.
- **`frontend/ir`** (decision "M4-T1b", `docs/notes/ir-spec-m4.md` section 8): the records (`ClassType`, `ClassRecord`, `FieldRecord`, `FieldPlace`, `New`, `Throw`, `Dispatch`, `Document.classes()`, `Call.dispatch()`, `Store.place()` as a `Place`), the reader, the canonical writer, the validator (V-CLS-1, V-CLS-2, V-FIELD-1, V-NEW-2, V-THROW-1, V-CALL-3, and V-SIG-1, V-TYP-1, V-FLAG-1, V-USE-1, V-USE-2, V-ASG-1, V-RET-1, V-CONST-1, V-STORE-1, V-HEAP-1, V-NN-1, V-CALL-1, V-BODY-1, V-RSN-3, V-RSN-4, V-KIND-1, V-NULL-1, V-ELEM-1 as amended), the schema, `NodeNotHandled` and `M4Nodes`.
- **The consumers** (`frontend/{lift,structure,own,emit}`): they compile, and they stop on what they do not handle: `OwnChecker.run` (objects M4-T1d, calls M4-T2b), `LeanEmitter.emit` (M4-T4b), `Structurer.method` (objects, M4-T1c), each with `NodeNotHandled` and an arm for each new node in its walkers. Test interpreters of the lift and structure modules stop on an object.

## What is claimed

1. **The validator accepts exactly the documents of sections 1 to 10c.** Every example `m4-…` is valid and written back byte for byte; each of the 44 patches of 10c is reported by the rule it names; the four patches of 10a and 10b that stop being violations are replaced, as the text says (`InvalidDocumentsTest`).
2. **No existing document changes.** The 25 older examples, the 992 IR goldens, the 992 manifests and the 4,960 Lean modules are equal (`bin/achates fixtures golden`).
3. **A record never holds an invalid value.** `IrReader` reads only what the validator passed; `Ir.Store` refuses a local place; `Ir.ClassType` refuses a name that 2.2 forbids.
4. **A consumer never gives a verdict or output for a construct it does not handle.** The guards are walks with no default branch (`M4Nodes`), so a node added to `Ir` later stops them from compiling.

## What to attack (the adversarial question for this part)

Find a document that the validator accepts and that a rule of 10c forbids, or a document that a rule allows and the validator refuses; and a document with an M4 construct that a consumer reads as an M3 one (a verdict, a manifest or Lean for it). The places where the code takes a reading of the text:

- **The receiver is found by the count of `params`, not by the name `this`** (2.3, V-SIG-1, V-CALL-3; amended in this branch). A first draft refused a static method's parameter named `this`; `EmitterTest` showed valid M1 to M3 documents have them. The checker and the emitter must not read the name.
- **V-CLS-2 and `[Lp/B;`**: an array of a class as the type of a field reaches no record (2.6, the class set, item 3). If the lifter's class set differs, the question is the text.
- **A class type without a record** is V-TYP-1 at the type and V-CLS-2 unless the class is predefined; `Ljava/lang/String;` is a V-TYP-1 violation that the schema cannot reject (it does not follow names).
- **`Throw` is a `Stmt`**, so that `frontend/cli`'s `Lifting.collect` (a switch over `Ir.Code` with an arm for `Stmt`, a path the trusted builder may not edit) keeps compiling; `Lifted.body()` still refuses it. Say if you would rather have the cli changed and `Throw` a direct kind of `Code`.
- **The structurer's guard is for objects only**: the lifter also gives it the block form of a caller whose callee has no model, and the call is only moved. The checker's and the emitter's guards read the callee's descriptor (calls of arrays, narrow types and `V` are M4's).
- **What the guards cannot see**: a document with a class type but no `classes` member fails the validator before any guard.

## The gate (`docs/notes/M4-T1a-gate.md`)

`make gate` for the text alone: ok, 584.6 s of 600. With the code, the gate stops at `review fixtures: M3-R2` and nothing else of the gate is judged; run set by set, **ten reviewer's sets are red for the change**: `M3-R2` (its probes pin M3's rules: `field`, `new` and `throw` reserved, calls of `Z`, array, `void` and `byte` callees refused, nine reason codes; its corpus reader lacks the member order of `field`) and nine whose tools switch exhaustively over `Ir.Place`, `Ir.Expr` or `Ir.Stmt` and do not compile (`M1-T2`, `M2-T1c`, `M2-T1d` and, through its `Blocks.java`, `M2-T1e`, `M2-T2b`, `M2-T6a`, `M3-D2spike` and `M3-S1`; `M3-T3b`). The builder cannot edit them; this review's reviewer step brings them to the M4 text. With those ten off in a scratch copy, every other step and the other 24 sets are green: **ok, 527.0 s** (never the gate of record).

## Open for the later tasks

`Lifter.liftDocument`, `Structurer.structure(List)`, `PackagePlan` and `IrRewrites` rebuild `new Ir.Document(methods)` and drop `classes` (notes section 8); M4-T1c and M4-T2a (the lifter) and an untrusted builder (the cli) carry them. Fixtures: the set `review/M4-T1a/` waits under its line and is not written yet; no fixture or golden is changed here.

## Also run, and what it found

`MutationFuzzTest` (6,000 random edits of the 30 examples in the fast tier; `ACHATES_FUZZ_N` and `ACHATES_FUZZ_SEED` for a longer hunt): the validator never throws, a document it accepts is read, written to valid bytes and read back equal. 250,000 edits found one crash that M3 had (a duplicate parameter name whose first declaration has an invalid type: `copy` looked a type up and got `null`), fixed in `4d925ae6`; 250,000 and 300,000 more edits with two seeds are clean. The deep tests of the six modules pass (1 h 15 min), and `diff --affected --profile deep` passes 8,167 of 8,169 methods (the two failures are `review/M3-T4b/Checks#sizeFromElem` out-of-memory rows that `main` has too, `docs/notes/M4-T1a-gate.md` section 5).

## Commands

```
./gradlew test --console=plain                      # every module
bash docs/notes/ir-spec-check-m4/run.sh             # the text: the kit
bin/achates fixtures golden                         # 992 + 992 + 4,960, all equal
bin/achates diff --method all --affected --profile smoke
make gate                                           # docs/notes/M4-T1a-gate.md
```

## Review, round 1 (reviewer, 2026-10-05): rejected

**What was read.** `docs/ir-spec.md` on the branch: sections 0, 1, 2.1 to 2.6, 3.1 to 3.5, 4, 5, 6 (the table, L1 to L3, L12 at M4, L13, L15, L19, L22, L30 to L39), 7 and 7.1, 8, 9, 10 to 10c, 12 and 13.1; the examples `m4-*`; `docs/decisions.md` (M4-T1a, M4-T1b); `docs/notes/ir-spec-m4.md` (sections 4 to 8) and `docs/notes/M4-T1a-gate.md`; `plan/M4-tasks.md` (M4-T1a, M4-T1b, the review rules); the diff of `frontend/ir` (`Ir.java`, `IrReader`, `IrWriter`, `IrValidator` whole, `M4Nodes`, `NodeNotHandled`, the schema, `SpecDoc`, `InvalidDocumentsTest`, `ObjectsTest`'s outline), of `frontend/{own,emit,structure}` (the guards and the arms) and of the lift tests.

**The property** (from sections 0, 9, 10c and decision "M4-plan" item 3). The validator accepts a document exactly when no rule of sections 10 to 10c, as M4 amends them, is violated, and names the rule; a record holds the reading of a valid document; the writer gives a valid document the bytes of section 9, which read back to equal records, and a document with no `classes` and no construct of M4 keeps its M3 bytes; and the structurer, the checker and the emitter end their run on a construct of M4 with an error that names its task, never with a structure, a verdict, a manifest or Lean for it.

**The set filed:** `tests/fixtures/review/M4-T1a/` (`run.sh`, about 15 CPU s alone; `README.md` has the table of tools; waits under its line for its headered parts, of which it has none: its tools and documents carry no marker and run in the gate). 274 hand-written documents with the verdict of the text (`tools/Probes4.java`, in the vocabulary of the M3-R2 set, judged through its `Review.probe`: the validator, then the reader, the writer against the second canonical writer and the round trip), the five examples byte for byte under both writers, the four replaced patches of 10a and 10b, the consumers' stop on twelve documents (the examples and each construct alone) and their run on four documents without a construct, the structurer on nine block forms built by hand, and thirteen record values that the constructors let through (`tools/Review4.java`). **Two findings, each a `FAIL FINDING` line of `run.sh` against the branch:**

### Finding 1: a `const` of a predefined class's type is accepted (`IrValidator.constant`, `named`)

*The text.* Section 1: `L<class>;` is a type when `<class>` is an object class, "and `Ljava/lang/String;` is not"; an object class is an analysed class that is not throwable (2.6), and a predefined class is a platform class. V-CONST-1: "A `const` has type `I`, `J`, an array type or a class type". V-TYP-1 as amended: "a class type `L<class>;` (a name with a record in `classes`, V-CLS-2)". So `{"k":"const","type":"Ljava/lang/NullPointerException;","value":"null"}` is a `const` of no type of the IR.

*What the code does.* `type()` refuses such a type for a parameter, a local or a return (V-TYP-1, "names a class that has no record"), but `constant()` only calls `named()`, which adds V-CLS-2 for a class that has no record *unless it is predefined*, and returns the descriptor as the type. The four probes `FINDING 1` (the const as the value of an assign to a class-typed local, as the arg of a `nullcmp`, as the argument of a class parameter, as the value of a return of a class type) are accepted, `achates validate-ir` says "valid", and `IrReader` builds an `Ir.Const` whose `ClassType` no record describes: claim 3 ("a record never holds an invalid value") does not hold for it. The same hole admits any of the twelve predefined names, `Ljava/lang/Throwable;` included. The V-CLS-2 row of 10c reads "the `class` of every `field` place, of every `new` and of every `throw` that is not a predefined class": the qualifier belongs to `throw` alone (only a `throw` may name a predefined class, 3.3), and the code applied it to every site. *To close it:* `constant()` asks `named()`'s answer and reports V-CONST-1 (or V-TYP-1) when the class has no record, predefined or not; a sentence in V-CLS-2's row that a predefined class is named by a `throw` only would help the next reader.

### Finding 2: the structurer's guard reads the statements of the blocks and not their terminators (`M4Nodes.requireNoObjects`, `Structurer.method`)

*The text and the decision.* Decision "M4-T1b" item 6: "the walkers of the three have an arm for each new node, so that no switch reads a new node as one it knows"; the request: "the structurer's guard is for objects only". The structurer's input is the block form (13.1): statements and a terminator each, and a `Branch` holds a condition, which can be a `nullcmp` on a `const` of a class type (3.2.2: a null const of a class type is a condition's argument).

*What the code does.* `Structurer.method` passes `params`, `ret`, `locals` and `blocks.map(statements)` to the guard; `BlockForm.Branch.cond` is not walked. A method with no class-typed parameter or local whose only construct of M4 is `nullcmp(isnull, const Lc; null)` in a branch passes the guard. With `c` = `p.A` (no record: the structurer's output has no `classes`) the structurer's own validation fails with V-CLS-2 and a `StructureFailure` that calls it "a bug of the structurer or the lifter"; with `c` = `java.lang.NullPointerException` (finding 1) the output is valid and the structurer returns a document with a construct of M4 (`Review4.structurer`, the two `FINDING 2` lines). No lifter of this branch writes the shape (L27 gives a null entry under `ifnull` the type `[I`; L37 is M4-T1c's), so it is a guard gap and not a wrong model today; the checker stops on the document. *To close it:* give `requireNoObjects` the conditions of the terminators (a `Cond` walk exists in `M4Nodes.Walk.cond`), or have `Structurer.method` collect them.

### What was tried that did not break it

- **The rules of 10c at their edges** (`Probes4`, 270 of 274 as the text says): V-CLS-1 (order by UTF-8 bytes, `p.B` before `p.a`; two records of one name; the four kinds and a fifth; names and supers with `/`, empty, an empty part; fields twice, `<init>`, a dot, `V`, `Lp.A;`, `Lp/A`, 256 dimensions; the flags; every member too many or missing); V-CLS-2 (each of the six sites that name a class with no record; a record no method names; reached by `super`, by a field's type, through two records, by a throw's record; an array of classes in a field reaches nothing, as 2.6 item 3 and decision "M4-T1b" item 4 read it; two records that reach each other and nothing names); V-FIELD-1 (the base an elem, a field, an array, an `I`, undeclared, assigned on one path; the declaring class a subclass, a superclass through two records, beyond a class without a record, unrelated; no field of the name; the field declared by the superclass and named with the subclass; types `D`, `String`, `[Lp/A;`, `[F`, a class without a record); the access type into V-ASG-1 and V-STORE-1 (`Z` into `J`, `[I` into `[J`, a `J` into `Z`, `[J` into `[I`, a class into a class); V-HEAP-1 at every place a heap read or a `new` may not stand (a store's value, an argument, a divisor, a binop, a return, a nullcmp); V-NN-1 (no check, the base assigned between, the check in the enclosing array, before the `outlined` statement; a store and a call between the check and the read do not break it); V-ELEM-1 on class-typed locals; V-NEW-2 (abstract, interface, no record, a predefined class, not a name; assigned to another class type is valid); V-THROW-1 (the twelve, seven others, chains ending at a predefined class, at `Object`, at `Error`, through `Error`, at a class without a record, a cycle, itself); the flow after a throw (V-BODY-1 after a throw and after an `if` whose arms throw; V-USE-2 with an arm that throws); V-CALL-3 (absent, present on a static callee, misspelled, in another case, not a string; the receiver a const, an elem, a field, missing, twice, none; the constructor's receiver a const); V-NN-1 on the receiver, a constructor's excepted, through an outline; V-CALL-1 with `J` for `Z`, `[J` for `[I`, a class for an array and an array for a class, `B` into `J`, `[I` into `[J`, a constructor as a value, a void callee as a value; V-SIG-1 (`self`, another class, an array, `I`, the receiver second, two extra; a static method's parameter named `this`, of type `I` and of a class type, assigned); the types (`Object` and a predefined class as a parameter: V-TYP-1; arrays of classes; `L;`, `Lp.A;`; V-CONST-1 with `0`, `NULL`, `[Lp/A;`; V-RET-1 both ways; a class in a `cmp`, a `binop`, an `ineg`, a `conv`, a `switch`, a `check.divisor`, a `check.newsize`, an element store; the reserved `static` in a store and as a base); the four codes (with an `at` and a `line`, without an `at`, with a detail; the order by code; the checker's codes `ALIAS_STORE` and `NULLABLE_FIELD` refused).
- **Section 9.** `Canon2` of M3-R2, extended from rules 4 and 5 alone to `classes`, `field`, `new`, `throw` and `dispatch`, agrees with `IrWriter` on the five examples, on every valid probe (members reversed, `classes` first in the text, an empty `fields`), and on the 1,079 valid documents and the fuzz of the M3-R2 corpus (its run: 460 probes, 4,316 fuzzed texts, all ok).
- **The four replaced patches** give what section 0 says (two valid documents, two V-SYN-2).
- **The consumers.** `OwnChecker.check` stops on the examples and on each construct alone (a throw of a predefined class with no `classes`; a call of a void, of a `Z`, of a `B`, of an array callee: M4-T2b; a class type in a parameter or a local, a `new`, a field: M4-T1d), `LeanEmitter.emit` with M4-T4b, and both run on `m4-refused`, `m3-arrays`, `m2-calls` and `add`. The structurer stops on a throw (in a first and a second block), a class type in a parameter, a return or a local, a field place in a store and a load, a `new` in an assign and as an argument, and structures a caller of `fill([II)V` into a valid document.
- **Records.** Thirteen values of the new records that the constructors let through (a field place on an elem, a throw of `java/lang/...`, a `new` without a record, a field of type `V`, a flag, records twice and out of order, an unreached record, a dispatch on a static callee and none on an instance one, a class const with a decimal, a field store of the wrong type, a statement after a throw) are written by `IrWriter` and refused by the rule.
- **The mutation fuzz of the branch** (`MutationFuzzTest`) and the scratch kit were not rerun: the M3-R2 fuzz (rewrites, byte edits, tree edits of every valid document, the `m4-*` examples among them) stands in for the former in the gate.

### Remarks (no fixture; for the builder and the architect)

- **`Throw` as a `Stmt`** (the request's question): acceptable. It is a straight-line statement with no expression, `Lifted.body()` refuses it, and the sealed interface did its work: the three M1-era switches over `Stmt` in the reviewers' tools stopped compiling and got an arm. Moving it to `Code` when the cli's `Lifting.collect` changes is fine; nothing in this set reads which interface it is in.
- **The receiver by count, not by name** (2.3, V-SIG-1): pinned both ways (a static method with a parameter named `this` of type `I` and of a class type is valid; a receiver named `self` is not). The count rule admits a `<clinit>` with a receiver, which no class file has; the text could say that a method named `<clinit>` has none.
- **V-CLS-2 and `[Lp/B;`:** pinned as the text reads: a record reached only through an array of classes in a field's type is unreached (V-CLS-2). If the lifter's class set differs, the sentence to change is 2.6, item 3.
- **`Ljava/lang/String;` as a parameter type** is V-TYP-1 and V-CLS-2, a predefined class's type V-TYP-1 and V-SIG-1 (the refused type has no type in the rest of the walk, decision "M4-T1b" item 5): a validator may report more than one rule.
- **A field's `final` that is not a boolean** is reported as V-SYN-2 alone, where V-CLS-1's row says "`final` is a boolean"; a record whose `super` is itself passes V-CLS-1 (2.6 says the direct superclass); a `throw` of a class whose record is `abstract` or `interface` passes V-THROW-1 (the lifter refuses the `new`, L31). None of these admits a wrong document.
- **`achates check` on an M4 document** exits 1 with the stack trace of `NodeNotHandled`, where its contract says 1 means "the document is not valid"; the message names the task and no manifest is written. The cli is untrusted and not in this review's paths: for its builder.
- **The ten reviewer sets** that the change made red are green alone (M3-R2 44.8 s of wall, 35.3 CPU s; the others 8 to 24 s of wall): `Canon2` and eight probes of M3-R2, and an arm for `FieldPlace`, `New` and `Throw` in the tools of M1-T2, M2-T1c, M2-T1d (read by M2-T1e, M2-T2b, M2-T6a, M3-D2spike, M3-S1) and M3-T3b; the M3-R2 README says what changed.

### The gate

`make gate` once, after the ten sets were repaired and the new set filed (host load 17 to 23, four containers): **FAILED, over budget, 607.4 s of 600; every step that finished is ok.** Four review sets were cut as `OVER BUDGET` when their turn came with no budget left: `M4-T1a` (0.3 s left: it ran alone, 3.0 s of wall, and is red by design with the two findings), `M3-T13a`, `M3-T1c` and `M1-T2` (green alone: `M1-T2` 15 s in the reviewer step's run, the other two untouched by this change and green in the builder's scratch gate). The steps after the review pool that the table does not list were not reached. Not rerun (the rule of `CLAUDE.md`: a run that fails only over its budget, with every finished step ok, counts). `achates fixtures lint` notes "waiting entry matches no fixture" for every waiting line of M4 (the ten review sets and the M4 fixture files, none of which has a headered part yet): this set has no headered part either, so its line holds nothing back and is right as it stands for the M4 programs that come with M4-T1c.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  2.9        -        -
install the achates command                  ok                  0.8    594.8      0.4
achates fixtures lint                        ok                  2.9    591.2      0.8
achates fixtures build                       ok                  8.6    588.2      2.4
achates fixtures list                        ok                  1.7    579.5      0.9
no forbidden keyword in AchatesExec          ok                  0.0    577.7      0.0
mutation runner self-test                    ok                  5.4    577.7      3.7
make check-promise                           ok                  0.0    572.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    596.3      0.0
review fixtures: M4-T1a                      OVER BUDGET         0.4      0.3      0.0
review fixtures: M3-T13a                     OVER BUDGET        50.5     50.4     13.3
review fixtures: M3-T1c                      OVER BUDGET        41.1     40.9     17.0
review fixtures: M1-T2                       OVER BUDGET         7.6      7.4      0.8
gradle build                                 ok                 11.3    591.2      0.8
review fixtures: M1-S1                       ok                 67.5    113.0     37.9     1.00     37.9
review fixtures: M1-T1d                      ok                 59.5    182.9     20.6     1.00     20.6
review fixtures: M1-T6                       ok                102.1    365.3     35.2     1.00     35.2
review fixtures: M2-S1                       ok                 25.7     67.0     17.4     1.00     17.4
review fixtures: M2-T1a                      ok                 86.1    362.6     30.0     1.00     30.0
review fixtures: M2-T1d                      ok                 78.8    192.0     30.6     1.00     30.6
review fixtures: M2-T1e                      ok                 62.9    262.8     24.7     1.00     24.7
review fixtures: M2-T2a                      ok                 59.7    268.9     19.4     1.00     19.4
review fixtures: M2-T2b                      ok                 63.3    476.2     29.4     1.00     29.4
review fixtures: M2-T3b                      ok                 71.3    340.6     42.8     1.00     42.8
review fixtures: M2-T6a                      ok                 42.2     42.6     16.6     1.00     16.6
review fixtures: M3-D2spike                  ok                119.7    302.8     34.0     1.00     34.0
review fixtures: M3-R2                       ok                112.6    475.5     38.0     1.00     38.0
review fixtures: M3-S1                       ok                 37.5     45.2     19.1     1.00     19.1
review fixtures: M3-T11                      ok                 72.2    123.1     18.4     1.00     18.4
review fixtures: M3-T12                      ok                 97.2    199.6     16.7     1.00     16.7
review fixtures: M3-T1a                      ok                 76.3    276.1     34.7     1.00     34.7
review fixtures: M3-T3a                      ok                 59.4    102.2     23.3     1.00     23.3
review fixtures: M3-T3b                      ok                 80.4    198.8     32.9     1.00     32.9
review fixtures: M3-T3c                      ok                 71.7    412.5     27.0     1.00     27.0
review fixtures: M3-T4a                      ok                110.0    475.9     37.7     1.00     37.7
review fixtures: M3-T6                       ok                 50.6    117.7     21.6     1.00     21.6
build of generated code                      ok                 70.0    476.7     22.1
conformance --profile quick                  ok                 16.3    208.5      6.1
diff --profile quick, fixtures + generated   ok                103.0    406.3     33.2
coverage rule (achates coverage)             ok                  4.2    577.8      1.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
total                                        FAILED, over budget    607.4    600.0
```

## Round 2 (builder-trusted, 2026-10-06): what changed

Diff range for the round: `15aab1fc..HEAD` on `M4-T1a`. Spec sections: 1 (class types), 3.3 (`throw` alone names a predefined class), 10c (V-CLS-2, whose row now says it), 13.1 (the block form's terminators). Decision "M4-T1b, round 2"; `docs/notes/ir-spec-m4.md` section 8, "Round 2"; `docs/notes/M4-T1a-gate.md` section 6.

- **Finding 1: fixed.** `IrValidator.named(cls, ptr, what, predefinedOk)`: only `throwClass` passes `true`. A `const` of a predefined class's type is V-CLS-2 (the row of 10c asks a record of the class of every `const`), so the four `FINDING 1` probes are refused. I took the exemption from every site and not from the `const` alone, as your remark on the row reads it: a predefined class as a type, a `field` place or a `new` is V-CLS-2 beside V-TYP-1, V-FIELD-1 or V-NEW-2 (as `Ljava/lang/String;` was). `ObjectsTest.aClassTypeNeedsARecord` said "no V-CLS-2" for a predefined class as a parameter type and now says the opposite; `ObjectsTest.aConstOfAClassTypeNeedsARecordAndAPredefinedClassHasNone` has the twelve predefined classes, `String`, `Object` and an unnamed class at the four places of your probes, and a `new` and a `field` place of each predefined class. The row of V-CLS-2 carries the clause you asked for.
- **Finding 2: fixed.** `M4Nodes.requireNoObjects` takes the conditions and the selectors of the terminators; `Structurer.method` collects them with a switch over `BlockForm.Terminator` that has no default branch. `NodesOfM4Test`: a null const of a class type in a branch's condition (with a record and a predefined class), a `field` load in a condition and in a switch's selector stop it with M4-T1c, and a branch and a switch with no object are structured as before. Both `FINDING 2` lines of `Review4` pass.
- **No existing document changes**: `bin/achates fixtures golden` 992 / 992 / 4,960 equal; `diff --affected --profile smoke` 1,305 of 1,305 pass; `./gradlew test` ok in every module.

**One `FAIL` line is left, and it is the set's, not the code's.** `Review4.java` section 3 holds, as the last of its twelve guards, the document of finding 1 (`const` of `Ljava/lang/RuntimeException;` as the arg of a `nullcmp`, nothing else of M4) and requires the validator to *accept* it (`guard()` returns "the document is not valid" otherwise) and the consumers to stop on it. `Probes4.java` line 453 has the same expression (`docC(null, f("", iff(nullcmp("isnull", cst("Ljava/lang/RuntimeException;", "null")), RET_0, "") + "," + RET_A))`) as the probe `FINDING 1: ... as the arg of a nullcmp` and requires the validator to *refuse* it. The two documents are equal, so no validator passes both, and finding 1 and the text say refuse. I did not edit the fixture or weaken the validator. The run alone: 274 probes ok, examples ok, structurer ok, records ok, and `FAIL consumer: FINDING 1's document ...: the document is not valid: V-CLS-2 ...` (21 `ok`, exit 1). The guard needs to be taken out of `Review4.java`, or made a document that is valid and that only a consumer stops on.

**The gate**, once (`docs/notes/M4-T1a-gate.md` section 6): **FAILED, over budget, 611.3 s of 600** at host load 28 to 33 (13 at the start); every step that finished is ok. Cut as `OVER BUDGET`: the determinism check, `M1-T1a`, `M3-T3a`, `M1-S1`, `M3-T3b`. No row (not started): `M4-T1a`, `M1-T2`, `M2-S1`, `M2-T6a`, `M3-S1`, `M3-T6`, `M3-T13a`, `M3-T1c`, and the steps `golden IR and Lean of the fixtures`, `make check-roles` and `evidence --all`. Not rerun. Each of those sets alone, in turn: all exit 0; the determinism check alone exit 0; `fixtures golden` and `evidence --all` by hand ok. Not the gate of record.

## Review, round 2 (reviewer, 2026-10-06): approved

**What was read.** The round's diff `15aab1fc..HEAD`: `IrValidator` (`named` with `predefinedOk`, its five call sites), `M4Nodes` (`requireNoObjects` with the conditions and the selectors, `Walk.signatureAndBodies`), `Structurer.method` (the switch over `BlockForm.Terminator`), `BlockForm` (the four terminators: `Exit` holds nothing, `Goto` a target, `Branch` a `Cond`, `Switch` an `Expr`; the block form has no outlines), `ObjectsTest` and `NodesOfM4Test`; `docs/ir-spec.md` section 1, 2.6, 3.2.2, 3.3 and the V-CLS-2 row of 10c as amended; decision "M4-T1b, round 2"; `docs/notes/ir-spec-m4.md` "Round 2"; `STATUS.md` "Findings" (the set's contradiction).

**The property** is round 1's. For this round: a predefined class has a record nowhere, so a `const`, a type, a `field` place or a `new` that names one is V-CLS-2 (and the site's own rule), and a `throw` of one is valid; and the structurer stops on an object wherever the block form holds an expression, in a statement or in a terminator.

**Finding 1, closed.** `named` adds the class to the roots and reports V-CLS-2 for a class without a record unless the caller is `throwClass`. The four `FINDING 1` probes pass (refused). Pinned at the edges (`Probes4.round2`, 40 probes, each with the rule): a `const` of each of the twelve predefined classes, of `java.lang.Object` and of `java.lang.String` as the arg of a `nullcmp` is V-CLS-2; the `throw` of each of the twelve with no `classes` is valid; the three other places of finding 1 (an assign to a class-typed local, the argument of a class parameter, the value of a return of a class type) are V-CLS-2; a `throw` of `RuntimeException` and a `const` of its type in one method, in either order, is V-CLS-2, and so is a `throw` of a recorded `p.E` whose `super` is `RuntimeException` beside a `const` of `RuntimeException`'s type (the same without the `const`: valid): the exemption does not leak through the shared root set; a `throw` of a predefined class and a record that nothing names is V-CLS-2 (the throw reaches no record); a predefined class as a `new`, as the `class` of a `field` place and as a parameter type is V-CLS-2 beside V-NEW-2, V-FIELD-1 and V-TYP-1, as the round 2 note says.

**Finding 2, closed.** `Structurer.method` collects every `Branch.cond` and `Switch.selector` and the walk reads them after the statements with the same `cond` and `expr` switches. Both `FINDING 2` lines pass. Pinned (`Review4.structurerRound2`, nine checks): a field load as a switch's selector, under a `binop` in a selector, as the right operand of a branch's `cmp`, under an elem place in a `nullcmp`; a `new` as the arg of a `nullcmp`; a null `const` of a class type as a selector, and in the branch of the third block after two blocks without an object; and a branch and a switch on the parameter with no object are structured into a valid document.

**The set's contradiction** (the request's one `FAIL`): the twelfth guard of `Review4` section 3 asked the validator to accept finding 1's document while `Probes4` asked it to refuse the same bytes. The text decides for refusal (section 1, V-CONST-1, V-TYP-1, V-CLS-2 as the row now reads), so the guard is the one that was wrong. It now holds the same shape with a recorded class (`{"k":"const","type":"Lp/A;","value":"null"}` as the arg of an `if`'s `nullcmp`, `classes` with `p.A`, no class-typed parameter or local): valid, and both consumers stop on it (M4-T1d, M4-T4b). Nothing else of the set changed; `run.sh` wants 30 `ok` lines now (314 probes, 5 examples, 4 patches, 12 + 4 consumer documents, 21 structurer checks, 13 records): **all ok, 3.6 s of wall, 3.7 CPU s alone** (the compile is in it; the install was built).

**What was tried that did not break it.** A sixth site that names a class (`dispatch`): it names a method id, not a class, and V-CALL-3 was pinned in round 1. The reachability after the fix: a predefined class is a root with no record, so it reaches nothing, and a record whose `super` is a predefined class is reached only by a method's naming of it (pinned). The two rules at one site (V-TYP-1 and V-CLS-2 for a parameter; V-NEW-2 and V-CLS-2; V-FIELD-1 and V-CLS-2): a validator may report more than one rule, and the probes ask for each. The block form's terminators are the four of the sealed interface, and `Exit` and `Goto` hold no expression, so the collection in `Structurer.method` is complete; the block form has no outlines (`BlockForm.Lifted` has `blocks` alone), so no body is outside the lists it passes. The guard's `Ir.Outlined o -> null` is right for `Ir.Lifted` (the outlines' bodies are passed as bodies) and moot for the block form. The text's new clause in V-CLS-2 agrees with section 1 (`L<class>;` is a type for an object class), 2.6 (a predefined class is a platform class) and 3.3 (`throw` names a modeled exception class, which may be predefined). No golden, promise or `assumes` word changed in the round (`git diff 15aab1fc..HEAD --stat`: no fixture, golden or `docs/promise` path).

**Remarks (no fixture).** The round 1 remarks stand (the `<clinit>` receiver by count; a `final` that is not a boolean reported as V-SYN-2 alone; `achates check` exits 1 on `NodeNotHandled`, for the cli's builder). `ObjectsTest.aClassTypeNeedsARecord` turned from "no V-CLS-2" to "V-CLS-2" for a predefined parameter type: the test followed the text, not the other way.

### The gate

`make gate` once, after the set was repaired and extended (host load 9 at the start, 23 at the end; the steps the builder's round 2 run finished with the same content are memoized): **ok, 361.8 s of 600; every step ok, none cut.** `review fixtures: M4-T1a` 8.5 s of wall, 3.6 CPU s. The gate of record is `ops/merge`'s.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  1.3        -        -
install the achates command                  ok                  0.2    597.8      0.3
achates fixtures lint                        ok                  0.8    596.9      0.7
achates fixtures build                       ok                  2.6    596.0      2.3
achates fixtures list                        ok                  1.1    593.4      0.9
no forbidden keyword in AchatesExec          ok                  0.0    592.2      0.0
mutation runner self-test                    ok                  3.8    592.2      3.4
make check-promise                           ok                  0.0    588.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.3    598.5      0.0
gradle build                                 ok                  7.8    596.9      0.8
golden IR and Lean of the fixtures           ok                 41.7    341.1     12.0
make check-roles                             ok                  4.4    261.4      1.1
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 59.6    400.9     36.8     1.00     36.8
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok                 50.1    317.9     21.3     1.00     21.3
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok                 21.9    264.1     16.3     1.00     16.3
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 29.3    293.6     16.4     1.00     16.4
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok                 18.4    266.5     10.5     1.00     10.5
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 28.0    321.8     16.0     1.00     16.0
review fixtures: M3-D2spike                  ok                 63.8    522.3     33.4     1.00     33.4
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 31.3    349.2     18.8     1.00     18.8
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 90.2    522.5     16.2     1.00     16.2
review fixtures: M3-T13a                     ok                 59.1    431.9     18.5     1.00     18.5
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2    258.9      0.0     none      0.0
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok                 37.4    299.0     24.2     1.00     24.2
review fixtures: M3-T3a                      ok                 49.4    399.0     22.0     1.00     22.0
review fixtures: M3-T3b                      ok                 52.4    453.5     32.2     1.00     32.2
review fixtures: M3-T3c                      ok                 59.0    458.2     26.2     1.00     26.2
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 50.4    372.3     20.8     1.00     20.8
review fixtures: M4-T1a                      ok                  8.5    267.7      3.6     none      3.6
build of generated code                      ok                 66.7    522.7     21.6
conformance --profile quick                  ok                 11.8    465.5      5.9
determinism check (extract, lean twice, cmp) ok                 56.8    522.6     19.7
diff --profile quick, fixtures + generated   ok                105.2    455.2     32.5
evidence --all                               ok                 83.1    349.8     26.3
coverage rule (achates coverage)             ok                  2.7    592.3      1.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     77.5  took   5.2  cpu   2.0  factor 1.00
  at    102.7  took   4.2  cpu   1.9  factor 1.00
  at    127.0  took   5.1  cpu   1.8  factor 1.00
  at    152.1  took   3.6  cpu   1.9  factor 1.00
  at    175.8  took   3.8  cpu   1.8  factor 1.00
  at    199.6  took   4.6  cpu   1.8  factor 1.00
  at    224.2  took   5.8  cpu   2.0  factor 1.02
  at    250.1  took   4.9  cpu   1.9  factor 1.00
  at    275.0  took   3.3  cpu   1.8  factor 1.00
  at    298.4  took   5.7  cpu   1.9  factor 1.00
  at    324.2  took   5.3  cpu   1.8  factor 1.00
  at    349.4  took   2.9  cpu   1.7  factor 1.00
total                                        ok                361.8    600.0
```
