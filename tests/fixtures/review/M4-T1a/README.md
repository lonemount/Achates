# Reviewer fixtures for M4-T1a: the IR text for objects, calls and exceptions, and `frontend/ir` brought to it

Filed by the reviewer on 2026-10-05 (round 1) and extended on 2026-10-06 (round 2) on branch `M4-T1a`, against `git diff main...M4-T1a` (`docs/ir-spec.md` as M4-T1a
wrote it; `frontend/ir`, the guards of `frontend/{lift,structure,own,emit}` as M4-T1b wrote them). The request is
`docs/reviews/M4-T1a.md`, which also holds the verdict.

**Property.** The validator accepts a document exactly when no rule of sections 10, 10a, 10b and 10c (as amended by M4) is
violated, and names the rule otherwise; a record holds the reading of a valid document and nothing else; the writer gives a
valid document the bytes of section 9, which read back to equal records; a document with no `classes` member and no construct
of M4 has the bytes it had under M3; and a consumer (the structurer, the checker, the emitter) ends its run on a construct of M4
with an error that names the task that handles it, never with a structure, a verdict, a manifest or Lean for it (decision
"M4-plan", item 3).

**Run.** `tests/fixtures/review/M4-T1a/run.sh [<repo root>]`; the gate runs it (about 15 CPU s alone: the tools of two sets
compile in 6, the JVM runs in 8). It needs `java`, `javac` (the pinned JDK 21) and the CLI's install (`bin/achates --version`
builds it), whose `ir`, `own`, `emit`, `structure`, `lift` and `jackson-core` jars the tools compile against. It compiles the
M3-R2 set's tools with its own: the text read a second time by a reviewer, with no code of `frontend/ir` in it.

| Tool | What it is |
|---|---|
| `tools/Probes4.java` | 316 hand-written documents, each with the verdict the text gives it (valid; a rule among the errors; exactly one error; refused), in the form and the vocabulary of `../M3-R2/tools/Probes.java`: the class records at their edges (V-CLS-1: order by UTF-8 bytes, kinds, names, field descriptors, flags, members); what names a class and what reaches a record (V-CLS-2: `super`, the type of a field, an array of classes, a predefined class); field places (V-FIELD-1: the base, the declaring class through the `super` chain, the field's type, the access type into V-ASG-1 and V-STORE-1; V-NN-1 with a store and a call between the check and the read, through an outline; V-HEAP-1 at every place a heap read may not stand; V-ELEM-1 on class-typed locals; depth 64 and 65 under a store to a field and under an instance call); `new` (V-NEW-2, V-HEAP-1, V-ASG-1); `throw` (V-THROW-1: the twelve predefined classes, `Error`, `IOException`, `Object`, chains of records that end at a predefined class, at `Object`, at `Error`, in a cycle; V-BODY-1 and V-USE-2 after a throw); calls (V-CALL-3: the dispatch present, absent, misspelled, on a static callee; the receiver a const, an elem, a field, missing, of an array type; V-NN-1 on the receiver, a constructor's excepted; V-CALL-1 with every type in a descriptor; V-CALL-2 with a dispatch on a refused target); V-SIG-1 with the receiver (named `self`, typed otherwise, second, two extra; a static method's parameter named `this`); the types (V-TYP-1 on `Object`, a predefined class, arrays of classes; V-CONST-1, V-RET-1, V-NULL-1, V-COND-1, V-TYPE-1, V-TYPE-2, V-CHK-1 with class types; the reserved place `static`); the four new reason codes (V-RSN-3, V-RSN-4, V-RSN-2); the layout of section 9 (members reversed, `classes` first in the text, an empty `fields`). The four `FINDING 1` probes are finding 1 (fixed in round 2; they stay as pins). The 40 probes named `round 2` pin the fix at its edges: a `const` of each of the twelve predefined classes, of `Object` and of `String` is V-CLS-2 (and the `throw` of each of the twelve stays valid with no `classes`); the three other places of finding 1 by the rule; a `throw` of a predefined class and a `const` of its type in one method, in either order, and through a recorded subclass; a `throw` of a predefined class reaches no record; a predefined class as a `new`, a `field` place and a parameter type is V-CLS-2 beside V-NEW-2, V-FIELD-1 and V-TYP-1. |
| `tools/Review4.java` | The driver: 1 the probes through `Review.probe` of M3-R2 (the validator; for a valid one the reader, the writer against `Canon2`, the round trip); 2 the five examples `m4-*` byte for byte under `Canon2` and under `IrWriter`, and the four patches of 10a and 10b that stop being violations (two valid documents, two V-SYN-2); 3 the consumers: twelve documents with a construct of M4 (the examples, each construct alone, and, since round 2, a null `const` of a recorded class type as the arg of an `if`'s `nullcmp` with nothing else of M4, in place of finding 1's document, which the validator refuses now) stop `OwnChecker.check` with M4-T1d or M4-T2b and `LeanEmitter.emit` with M4-T4b, and four without one (`m4-refused`, `m3-arrays`, `m2-calls`, `add`) are checked and emitted; 4 the structurer on block forms built by hand: a `throw`, a class type in a parameter, a return or a local, a field place in a store and in a load, a `new` (in an assign and as an argument), a throw in a second block, each stops it with M4-T1c; a caller of `fill([II)V` (calls alone) is structured; a null const of a class type in a branch's condition is finding 2 (fixed in round 2; a pin); the round 2 checks (`structurerRound2`): a field load as a switch's selector, under a binop in a selector, as the right operand of a branch's `cmp`, under an elem place in a `nullcmp`, a `new` in a `nullcmp`, a null const of a class type as a selector and in the branch of a third block after two blocks without an object, each stops it with M4-T1c, and a branch and a switch on the parameter are structured into a valid document; 5 thirteen record values of M4 that the constructors let through are written by `IrWriter` and refused by the validator with the rule. |

**What the set changed elsewhere (the reviewer step of the task, `docs/notes/M4-T1a-gate.md` section 2).** Ten older sets were red
for the change: `../M3-R2/tools/Canon2.java` now writes `classes` (section 9, rule 5) and knows the member order of `field`,
`new`, `throw` and `dispatch`; eight probes of `../M3-R2/tools/Probes.java` that pinned the rules of M3 say what M4 says (the
three reserved kinds are V-SYN-2 or V-HEAP-1 now, the four calls of a `Z`, an array, a `void` and a `B` callee are valid, and
`IDENTITY` is a code; a thirteenth-code probe uses an unknown code); the switches over `Ir.Place`, `Ir.Expr` and `Ir.Stmt` of
`../M2-T1d/tools/Blocks.java` (read by M2-T1e, M2-T2b, M2-T6a, M3-D2spike, M3-S1), `../M1-T2/tools/Drive.java`,
`../M2-T1c/tools/Drive.java` and `../M3-T3b/tools/Judge.java` have an arm for `FieldPlace`, `New` and `Throw` (shown, or an
`IllegalStateException`: no lifter of M3 writes them). All ten are green alone.

**Findings of round 1** (each a `FAIL FINDING` line of `run.sh` until it is fixed; the verdict has the detail):

1. **A `const` of a predefined class's type is accepted.** Section 1: `L<class>;` is a type for an object class only, and a
   predefined class (2.6) is a platform class, so `Ljava/lang/NullPointerException;` is not a type; V-CONST-1 asks a class type of
   a `const`; V-TYP-1 (amended) says a class type is a name with a record. `{"k":"const","type":"Ljava/lang/NullPointerException;",
   "value":"null"}` as the value of an assign, the arg of a `nullcmp`, an argument of a class parameter or the value of a return
   passes every rule of the validator (`named` exempts a predefined class from V-CLS-2 and `constant` asks nothing else), and the
   reader builds an `Ir.Const` of a `ClassType` that no record describes. A parameter, a local or a return of that type is
   V-TYP-1, as the text says.
2. **The structurer's guard reads the statements of the blocks and not their terminators.** `M4Nodes.requireNoObjects` walks
   `params`, `ret`, `locals` and the statements of each block; the condition of a `Branch` (`BlockForm.Branch.cond`) is not among
   them, and a `nullcmp` on a null `const` of a class type can stand there with no class-typed local or parameter in the method.
   With a class that has no record the structurer's own validation fails (V-CLS-2, a `StructureFailure` that calls it "a bug of
   the structurer or the lifter"); with a predefined class (finding 1) the document is valid and the structurer writes it, a
   document with a construct of M4 that it does not handle. No lifter writes the shape today (L27 gives a null entry under
   `ifnull` the type `[I`): the fixture is of the guard, not of a path a class file takes.

**Round 2 (2026-10-06).** Both findings are fixed in `140794ef` (decision "M4-T1b, round 2"): `IrValidator.named` takes
`predefinedOk`, which only the `throw` site passes, and `Structurer.method` gives `M4Nodes.requireNoObjects` the conditions and
selectors of the terminators. The set's own guard of finding 1's document (which asked the validator to accept what `Probes4`
asked it to refuse) is replaced by the same shape with a recorded class; the `FINDING` probes and checks stay as pins and pass.
`run.sh` wants 30 `ok` lines (3.6 s of wall, 3.7 CPU s alone with a built install).

**Since M4-T1d (the reviewer of that task, 2026-10-06).** The checker judges the objects: the five guarded documents that have no call of M4 (`m4-throw`, a throw alone, a class type as a parameter, as a local with a null const, a null const in a `nullcmp`) get a verdict from `OwnChecker.check`, and `m4-objects` and `m4-dispatch` stop it with M4-T2b (their constructor and instance calls); the emitter still stops on every one of them with M4-T4b. `Guard.checkerTask` is null for the five.

**Since M4-T2b (the reviewer of that task, 2026-10-06).** The checker judges the calls of M4 too: the seven guarded documents that
stopped it naming M4-T2b get a verdict (`Guard.checkerTask` null), except `m4-objects`, which the checker now judges up to its names:
its overloaded constructors have no name under `docs/naming.md` until M4-T4a (the letters `Z`, `I`, `J`), and a document with a name
that the text refuses has no manifest (`docs/ownership.md` section 8, `lean`; `Guard.NAMING`). The emitter still stops on all twelve
with M4-T4b.

**What the set reads** (`reads`): the CLI's install (`cli`), `frontend/ir/src/test/resources/ir/valid` (the examples) and
`tests/fixtures/review/M3-R2/tools`. Nothing of `STATUS.md`, `docs/` or `plan/`.

**Section 4 since the review of M4-T1c (round 2, 2026-10-06).** M4-T1c removed the structurer's guard on purpose (`plan/M4-tasks.md`,
M4-T1c; decision "M4-plan", item 3), so the 18 probes of section 4 that asked for a `NodeNotHandled` naming M4-T1c now ask that the
structurer structures the same block forms into a lifted method and keeps the construct of M4 in it (`"k":"throw"`, `"type":"Lp/A;"`,
`"k":"field"`, `"k":"new"`, `"value":"null"`); the two forms with no object are structured as before. The set reads nothing new.

**Since M4-T4b's reviewer step (2026-10-06).** Check 3's guards of the consumers: the emitter no longer stops on a construct of M4 (it wrote
none until M4-T4b, naming M4-T4b); `docs/naming.md` ("Objects, calls and exceptions (M4)", "Which methods") has it write every method the
checker accepts and no other, and the suffix of M4 names the overloads of m4-objects, which the checker therefore judges whole. The 12
documents must now be judged by the checker and written by the emitter with a function for exactly the accepted methods (`Review4.guard`:
the emitted ids equal the manifest's `ACCEPTED` ids); the text the emitter writes is review/M4-T4b's to judge. Every other check unchanged.

**Since M5-T1b's reviewer step (2026-10-09; `docs/reviews/M5-T1b.md`, "Reviewer step").** `static` is a place kind since M5
(`docs/ir-spec.md` 2.7, 3.1, 9a). The two probes that pinned the reserved place `static` as V-KIND-1 (in a store; as the base of a
field) keep their place with an unknown kind (`global`, V-KIND-1, as 10c's patch since M5-T1b), and two probes beside them give a
static place with all its members the verdict of M5: a store to it is V-STATIC-1 (9a: no `store static`), and as the base of a field
it is V-FIELD-1 (3.1: the base is a local). Every other probe and check unchanged.
