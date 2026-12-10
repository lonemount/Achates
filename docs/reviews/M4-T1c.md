status: approved (round 5, the fix of finding 12; finding 13 open outside the round's scope, for the person)
Diff range: `main...M4-T1c`; round 5 implementation: `df618534..HEAD`.

# Review request: M4-T1c — the lifter for objects

**Current request: round 5, finding 12 only.** The implementation since the
clean merge of main is `df618534..HEAD`; the round-5 section below contains
the change, validation and remaining reviewer pins. Earlier sections are
the history of the approved and rejected rounds.

**Author:** builder-trusted, 2026-10-06. **Diff range:** `main...M4-T1c` (round 4 merged `main` at `24323088` with `a45724d0`). **This branch never merges alone** (decision "M4-plan", item 2): M4-T2a starts from the commit that this review approves, lifts the calls, and takes both to `main`; `ops/finish M4-T1c` is never run. The changed paths are `frontend/lift/**` and `frontend/structure/**` (code and tests), `docs/decisions.md` (entry "M4-T1c"), `docs/notes/lift-m4-objects.md` and `STATUS.md`. The round-4 changes to `docs/ir-spec.md` are listed below; no builder edit to a golden, fixture or `docs/promise/**` file.

## The thing to read first: the dialect

`make t0` runs `bin/achates fixtures golden --affected`, which judges **every** golden whenever `frontend/lift` changes (`Affected.mayAffectGenerated`). The 51 (fixture, compiler) pairs that M4 lifts further would fail every commit of a branch that commits no golden. So the lifter's M4 subset is built behind `Lifter.Dialect.M4`, and **the entry points that name no dialect are M3's** (`Lifter.liftDocument(…, Structure)` and `Lifter.liftBlocks(…, closure)`, which `achates extract`, the golden IR and the differential call). With the default dialect nothing of this change is read: the 992 IR documents, 992 manifests and 4,960 Lean modules are equal. M4-T2a makes `Dialect.M4` the default of those two overloads (`docs/notes/lift-m4-objects.md` section 2: a one-line change and the tests that pin M3's reasons). The tests here, and the reviewer's own, call `Lifter.liftBlocks(…, Dialect.M4)` and `Lifter.liftDocument(…, Dialect.M4)`.

## What the change is

| File | Content |
|---|---|
| `frontend/lift/…/World.java` | Every question about classes, answered from class files: where a class was read from (the JDK's runtime image, the pinned Kotlin library, the class path), *platform*, *analysed*, *throwable*, *object class*, *predefined*, *modeled exception class* (trivial constructors, L35), JVMS 5.4.3.2 field resolution, assignability, the record of a class. A question that a missing class file leaves open is `UNKNOWN`, and the lifter lifts only on `YES`. |
| `…/ClassPath.java` | `platform(name)` and `ofClasses(map, platformNames)`, `chain`: where a class was read from. `of(List<Path>)` flags the jar that the tool runs with (where its loader got `kotlin.Unit`). |
| `…/TypeAnalysis.java` | `Kind.CLASS` (L30); a `checkcast` that cannot throw leaves the operand's type (L36); the frames against the class files (L12 at M4: `uninitialized(o)`, `uninitializedThis`, a frame class against the analysis' class). |
| `…/Refusal.java`, `…/Constructors.java`, `…/Statics.java` | Step 1 for objects: the types, `this`, `new`, `getfield`, `putfield`, `putstatic`, the constructor calls (one function sorts an `invokespecial` of an `<init>`: no step, an exception's constructor, a `call`, a refusal), the message of an exception (L29), `STATIC_ARRAY_WRITE` (L38's flow). A `detail` that a class file copies loses an unpaired surrogate and a control character. |
| `…/TypeRows.java`, `…/Exceptions.java` | Step 3: `checkcast` (L36), `if_acmp<cond>` as a `nullcmp` or `IDENTITY` (L37), and the exception entry (L35: `athrow` of anything but an initialized entry, an entry that anything but a stack instruction, its modeled constructor, `athrow` or `pop` uses, an entry at a block's start or end). |
| `…/Translator.java` | Class-typed entries and locals, `this`, `new`, `getfield`, `putfield`, constructors, `athrow`, `checkcast`, `if_acmp`, the stack variables and the flush of a class (L15), the exception entry (a box shared by the copies that `dup` makes). |
| `…/Linking.java`, `…/Calls.java`, `…/Lifter.java`, `…/ClassSet.java`, `…/JvmVerifier.java`, `…/Flow.java` | The link of a constructor and of a field; a constructor is a callee of the run, a platform class has none; the class set and the member `classes` (2.6 rules 1 to 3); `findConstructor` and `findVirtual`; `athrow` and `if_acmp` end a block. |
| `frontend/structure/…` | `Structurer`: the guard (`M4Nodes.requireNoObjects`) is gone, a `throw` ends its code as a `return` does, `structure(methods, classes)`. |
| tests | `ObjectsTest` (lift: the rules, javac, ecj, kotlinc and listings), `BlockCheck`/`BlockLift`/`Listing` for objects, `ObjectsExamplesTest`, `ObjectsStructureTest`, `ObjectsDocumentTest`, and `ObjectsDifferentialTest` with `ObjectsInterp` and `ObjectsJvm` (the IR's meaning against the JVM). `NodesOfM4Test` (the guard's test) is replaced. |

## Spec sections implemented

- `docs/ir-spec.md`: 1 (class types, objects, fields), 2.1, 2.3 (the receiver), 2.6 (the words, the class record, rules 1 to 3 of the class set), 3.1 to 3.3 (the place `field`, `new`, `store` to a field, `throw`, the constructor `call` with `dispatch` `exact`), 4 and 5 (rule 9), 6: **L12 at M4, L30, L31, L32, L33, L35, L36, L37 (`if_acmp<cond>`), L38**, and the amended L1, L2, L13, L15, L22, L29; 7 (the rows of objects and their steps) and 7.1 (a constructor is a callee, the platform has no record); 13 (`throw` ends a block).
- Decisions "M4-plan" (items 2, 3, 5a, 5c), "M4-T1a", "M4-T1b", "M3-S2" (items 9 and 10), "M3-T1c-nullcmp" (item 5), "M3-T9c" (the `Error` chain), "M3-T9d" (`new` needs the class initialized: `clinit_ok` is the checker's).
- `plan/M4-tasks.md`, M4-T1c: every bullet (types, construction, fields, values, exceptions, `checkcast` and `if_acmp<cond>`, the lone surrogate, the structurer, module tests).

**Not M4-T1c's** (named in M4-T2a's step 1; the lifter refuses each with the generic row until then): `invokevirtual`, `invokeinterface` and `invokespecial` other than `<init>` (dispatch, L34); `invokestatic` with an array, a narrow value, `void` or a class in the descriptor (L19 widened); the identity-hash calls; the `invokedynamic` methods of records (L39); narrow arguments (L19 (d), so a constructor with a `boolean`, `byte`, `short` or `char` parameter is `UNKNOWN_EXTERNAL` now); rule 4 of the class set and the two refusals for a class that cannot be written (M4-T16b's text). **L38 (statics) is in this task**: neither task text names it, and the rows are the field instructions' (`docs/notes/lift-m4-objects.md` section 3, item 1).

## The reviewer's question

`plan/M4-tasks.md`: **a class file whose model differs from the JVM, or a construct lifted where the text refuses it.** The places where the code takes a reading of the text, each listed with its reason in `docs/notes/lift-m4-objects.md` section 3 (fourteen items):

1. **The `ldc` of an exception's message** (L29) is a text entry before the constructor of any *throwable* class, not only a modeled one (item 3). A different reading adds `UNSUPPORTED_INSN:ldc` to `throw new Error("x")`.
2. **`Object.<init>` is no step only on `this`, shown syntactically** (item 7): the method is a constructor of an object class, no instruction assigns slot 0, the previous instruction is `aload_0` in the same block. A copy of `this` in another local, or a stack variable across a join, is `UNKNOWN_EXTERNAL:java.lang.Object#<init>()V`.
3. **The exception entry is per block** (item 8): the reasons of `new E; dup; <branch>; …; invokespecial; athrow` are the branch, the first instruction of each following block and each `athrow`. Is that the text's reading of L35 and section 7's last two type rows?
4. **A `putfield` of a null entry** is typed by the field (item 4). **A class that cannot be written** is treated as not read, also when only its superclass's name cannot be written, and any field of it counts (item 5).
5. **A control character in a `detail`** becomes U+FFFD, as the text says an unpaired surrogate does (item 6): an extension, which only changes how a reason is spelled.
6. **A constructor of a modeled exception class that L35 does not model** (`new IllegalStateException(5);`) is a callee with no model, and the translator writes nothing for it (item 9). Find a path on which that statement is written into a document.
7. **Fields** (item 11): the declaring class decides the access; a nestmate is left out (a private field of another class is `UNSUPPORTED_INSN:getfield`); a `final` field is written only by a constructor of its declaring class.
8. **`checkcast`** (item 10): decided from the types; the analysis keeps the operand's type through a cast that cannot throw. Find a cast that the lifter treats as unable to throw and that the JVM can fail.
9. **Platform classes** (item 12): the JDK's runtime image by the resource's protocol `jrt`, and the pinned Kotlin jar by where the tool's loader found `kotlin.Unit`. A class of the user's called `kotlin.Fake` is not one. Is there a way that a class is read from the platform and treated as analysed, or the reverse?
10. **The class set** (`ClassSet`): rules 1 to 3 only. Is a record missing that a method of the document needs, or one present that none needs (V-CLS-2 is the validator's check, and it passes on every document of the tests)?
11. **L12 at M4** (`TypeAnalysis.compatible`): a frame class against the analysis' class is the class, a superclass, an interface (the verifier takes an interface like `Object`), or not answered. Find a verified class on which the check disagrees and the tool fails.

## What was run

- `make t0` on each commit (the host load of 9 to 15 made two of them need the recipe of the notes: all tests by hand, one cut run to fill the differential's memo, then the commit). `./gradlew :frontend:lift:test :frontend:structure:test :frontend:lift:deepTest` ok (the deep tests: `RandomBranchTest` 50 s, `RandomProgramTest` 275 s). `bin/achates fixtures golden`: 992 IR documents, 992 manifests and 4,960 Lean modules equal.
- **The spec's examples**: `ObjectsExamplesTest` writes the 22 methods of the five `m4-…` examples that are M4-T1c's byte for byte; nine others need what M4-T2a lifts and are refused with the reason of their call; `m4-throw` is written whole, class records included.
- **The rules**: `ObjectsTest` (javac and ecj; kotlinc where it writes another shape; listings for what no compiler writes: abstract and interface `new`, a missing, a static or a final field, `checkcast` forms, `if_acmp` forms, an exception on the stack at a block's end, `Object.<init>` on a copy of `this`).
- **Against the JVM**: `ObjectsDifferentialTest`: 120 random inputs (aliases, nulls, objects with random fields, made with no constructor) for every method and constructor that the lifter lifts in 13 programs (eleven under javac and ecj; one Kotlin; one assembler listing with unnarrowed `putfield`s of `Z`, `B`, `S` and `C`, which no compiler writes), the outcome, the class of an exception and the whole reachable heap compared. Two mutants of the interpreter are detected. `RandomObjectsTest` (`RandomObjects`: random classes with fields of every type, constructors, joins of objects, null tests, a counted walk, exceptions): 8 classes per compiler in the fast tier (7,950 runs return and 4,530 throw), 120 in the deep tier, all agree.
- **Every built fixture** (scratch, `docs/notes/lift-m4-objects.md` section 4): 8,912 methods of 1,020 directories lifted in the dialect of M4 with the structurer and the validator, 8,328 lifted, 0 failures but two classes that HotSpot rejects; the 7,296 methods that M3 lifts are written the same by both dialects but five platform methods of the Kotlin library, which 7.1 gives no record from M4.

## The gate

With the default dialect nothing the gate reads has changed, so no check is red for the change but one waiting set (below). The checks that go red when M4-T2a turns the dialect on are the ones named in `plan/M4-tasks.md`, M4-T1c: the golden step, `evidence --all`, and the reviewer's sets that pin M3's refusals (`review/M1-S1`, `M1-T1a`, `M2-T1a`, `M2-T1e`, `M2-T2b`, `M3-T1a`, `M3-T1c`, and the sets whose tools re-derive M3's lifter).

`make gate` once on `01e4d237` (host load 9 to 13): **FAILED over budget, 602.8 s of 600**, every step that finished is `ok` (the golden step, `build of generated code`, `conformance --profile quick`, the determinism check, `diff --profile quick`, `evidence --all`, the coverage rule and the licenses check among them). Four review sets were cut at their slices (`M3-S1`, `M2-T1c`, `M2-T6a`, `M2-S1`) and fourteen were not started; **each of those eighteen passes alone** except `M4-T1a`, which waits under its line (below). The table, the sets' own runs and the reading are in `docs/notes/M4-T1c-gate.md` (CLAUDE.md: a run that fails only over its budget counts, and is not rerun).

**One red check for the reviewer.** `tests/fixtures/review/M4-T1a/` (the reviewer's set for M4-T1a and M4-T1b; it waits under its line, so the gate does not judge it) has 18 `FAIL` lines in its section 4, "the structurer's guard on block forms": each probe expects the structurer to stop on a `throw`, a class type, a field place or a `new` with `NodeNotHandled` naming M4-T1c. **This task removes that guard on purpose** (`plan/M4-tasks.md`, M4-T1c: "The structurer, where these reach it"; decision "M4-plan", item 3). The probes should become the structurer's handling of those nodes (`ObjectsStructureTest` is one reading); the set is the reviewer's file and is not edited here.

## What the reviewer need not do

- Bring the sets that pin M3's refusals to the M4 text (M4-T2a, step 3).
- Judge the goldens of the 51 pairs (M4-T2a, steps 3 and 5).
- Read the calls of instance methods (M4-T2a).

## Review, round 1

**Reviewer**, 2026-10-06, on `a85d7f0c` (`git diff main...M4-T1c -- frontend/lift frontend/structure`), read against `docs/ir-spec.md` sections 1, 2.6, 3, 6 (L12 at M4, L30 to L38 and the amended rules), 7, 7.1 and 13, `plan/M4-tasks.md` (M4-T1c), decisions "M4-plan" and "M4-T1c", and the JVMS where the text points at it. **Status: rejected (round 1).** Eight findings, each a `FAIL FINDING` line of the new set `tests/fixtures/review/M4-T1c/` (`run.sh`, about 5 CPU s alone; 13 `FAIL FINDING` lines, 40 `ok`; `README.md` has the table of files).

**The property.** In the dialect of M4, every method the lifter writes means what its bytecode means on the pinned JVM (section 4) by L30 to L38, and every construct the text refuses is refused with the text's reasons, never failed: a run of a lifted method never ends on the JVM in a way the model cannot express (no model throws an `Error`, 2.6 and L35), and a `throw` in the IR is the class the JVM throws.

**The judge** (`tools/Review1c.java`) lifts each fixture, helper program and hand-made class set with `Lifter.liftDocument(…, Structurer::structure, Dialect.M4)`, runs the static methods without parameters of the entries on the JVM in a fresh loader, and applies four rules: R1, a `LiftFailure` on a class the JVM loads, links and runs; R2, a lifted method that the JVM ends with a `java.lang.Error`; R3, a body that is only `throw` statements against the class the JVM throws; R4, the document against `expected/<compiler>/<Name>.ir.json` byte for byte (javac, ECJ, the assembler; a planted change shows R4 is not vacuous).

### Findings (fixtures that fail against the branch)

1. **An analysed exception class that overrides `fillInStackTrace()` is modeled, and its model differs from the JVM** (`FillIn.java`, javac and ECJ; R3). L35's *trivial constructors* read the class's own `<init>`s, but every constructor of `java.lang.Throwable` (JDK 21: `Throwable()` and `Throwable(String)`) calls the virtual `fillInStackTrace()`, which an analysed class may override. `class Stackless extends RuntimeException { Stackless() { super(); } fillInStackTrace() { throw new IllegalStateException(); } }` has trivial constructors in L35's sense, so `static void f() { throw new Stackless(); }` is lifted as `throw review.Stackless`; the JVM ends `f` with `IllegalStateException`. The same through a subclass: `Leaf extends Mid`, `Mid` overrides, `throw new Leaf()` is `throw review.Leaf` and the JVM throws `IllegalArgumentException`. L35's "Why it is sound" ("such a constructor … calls nothing but the constructor of its superclass … has no effect except the exception's own state") is false for these classes: the predefined constructors run user code. The text needs a condition (no analysed class of the chain declares `fillInStackTrace()Ljava/lang/Throwable;`; an override of anything else that `Throwable`'s constructors reach would be the same), and the lifter the check. The fixture's verdict is `UNSUPPORTED_TYPE` for the `new` (L31: not a modeled exception class); `ok()` pins that a plain subclass stays lifted.
2. **A `new` of an abstract exception class is lifted as a `throw`** (`AbstractExn.asm`; R2). `Refusal.objectInstruction` takes `world.modeledException(c) || world.instantiable(c)`, and `modeledException` never looks at `ACC_ABSTRACT`; 2.6's definition does not either. For an abstract analysed throwable class with trivial constructors the lifter writes `throw review.AbsExn` (and a record of kind `abstract`); the JVM throws `InstantiationError` at the `new` (JVMS 6.5 `new`; the verifier does not check it: the class links and runs). Section 7's row says `UNSUPPORTED_INSN:new` for an abstract class, and L31 lists it under "anything else is refused". A class compiled concrete and recompiled abstract after its callers gives these class files.
3. **A null message stops the tool** (`NullMessage.java`, javac and ECJ; R1). `throw new IllegalStateException((String) null)` is `aconst_null; checkcast java/lang/String; invokespecial ISE.<init>(String)V` under javac (ECJ drops the cast), and `String s = null; throw new Plain(s)` is `aconst_null; astore; …; aload` (a null entry, L22). `Translator.construct` (`EXCEPTION` kind) calls `popText`, which wants a text entry, and throws a `LiftFailure` ("the constructor needs the text entry of its message on the stack"). The class verifies and runs. L35 says the popped argument is dropped ("a text entry (L29) or none"): the only way a `String` other than an `ldc` reaches a modeled constructor on a lifted path is a null entry, and dropping it is right (the JVM throws the class, with a null message that no model shows). The fixture's verdict is ACCEPT; a refusal with a reason at the instruction would be sound too, a failure is neither.
4. **A call's result as the message stops the tool** (`CallMessage.java`, javac and ECJ; R1). `throw new IllegalStateException(msg())` with `static String msg()`, and `throw new IllegalStateException(System.lineSeparator())`: steps 1 to 3 give the caller no reason (the callee has no model, L19), so `Lifter` asks the structurer about the block form of L19 (`Translator.shape`), in which the call's result is an opaque entry; the translator then meets the constructor with it and `popText` throws. Section 7 says the method is refused with `UNKNOWN_EXTERNAL:<callee>` (and the structurer's verdict), never failed. The fixture's verdict is `UNKNOWN_EXTERNAL` for the callers and `UNSUPPORTED_TYPE` for `msg`.
5. **A constructor that the exception class does not declare is modeled** (`ExnCtorLink.asm`, `noCtor`; R2). `NoStr extends RuntimeException` declares `()V` only; `new NoStr; dup; ldc "m"; invokespecial NoStr.<init>(Ljava/lang/String;)V; athrow` is lifted as `throw review.NoStr`. Method resolution finds `RuntimeException.<init>(String)`, and `invokespecial` of an `<init>` declared by another class than the one named throws `NoSuchMethodError` (JVMS 6.5 `invokespecial`, run-time exceptions). `Constructors.modeledException` reads the descriptor and the class only; L35 says the same ("`desc` is `()V` or `(Ljava/lang/String;)V`"), where L33 links a constructor of an object class to a method the named class declares (L19, "the lifter looks for the callee in the class `owner` and nowhere else").
6. **A private exception constructor called from another class is modeled** (`ExnCtorLink.asm`, `privCtor`; R2). `PrivCtor.<init>()V` is private; `review/ExnCtorLink.privCtor` calls it: `IllegalAccessError` at resolution (JVMS 5.4.4), `throw review.PrivCtor` in the IR. L33's link ("a protected constructor needs the caller's package, a private one the caller's class") is applied to object classes only (`Linking.linkedConstructor` is reached through `Calls.sites`, which lists `Kind.CALL` sites); the `EXCEPTION` kind skips it. The fixture's verdict for 5 and 6 reads an unlinked exception constructor as one that has no model: `UNKNOWN_EXTERNAL` of the callee, and the entry stays uninitialized at the `athrow` (`UNSUPPORTED_INSN`); another route that refuses is as good, and the header names the codes bare.
7. **An exception class that is not accessible is modeled** (`programs/HiddenExn/`, javac then a patch of `ACC_PUBLIC`; R2). `q.Pub` package-private, `review.HiddenExn.f() { throw new q.Pub(); }`: `IllegalAccessError` at the `new` (JVMS 5.4.3.1); the lifter writes `throw q.Pub`. For an object class the constructor's link catches this (`linkedMember`: the owner public or in the caller's package); for a modeled exception class nothing does, and L31 and L35 say nothing about access.
8. **A `checkcast` to a class that is not accessible is no statement** (`programs/CastAccess/`, javac then a patch; R2). `Object o = new q.Sub(); q.Hidden h = (q.Hidden) o; return 1;` with `q.Hidden` package-private and `q.Sub extends q.Hidden` public: the analysis knows `o` is a `q.Sub`, `World.assignable(Sub, Hidden)` is `YES`, L36 says the cast cannot throw, and `f` is lifted as a method that returns 1; the JVM throws `IllegalAccessError` resolving `q.Hidden` (JVMS 5.4.3.1; 6.5 `checkcast` lists the linking exceptions before `ClassCastException`). L36 decides "cannot throw" from the types alone; `getfield` (L32) and the constructors of object classes (L33) check the owner's accessibility, `checkcast` does not. (A `checkcast` to a class that is not on the class path is already refused: `assignable` cannot answer `YES`.)

Findings 1, 2 and 5 to 8 are also gaps of the text (M4-T1a's L31, L35 and L36 say what the code does); the fixtures judge the lifter's output against the JVM, so they pass under any wording that refuses or links these, and the headers name the codes bare where the route is open. Findings 3 and 4 are the lifter's alone.

### Fixtures filed (`tests/fixtures/review/M4-T1c/`)

- The eight findings above: `FillIn.java`, `AbstractExn.asm`, `NullMessage.java`, `CallMessage.java`, `ExnCtorLink.asm` (two methods), `programs/HiddenExn/`, `programs/CastAccess/`. The source fixtures carry the header of `docs/fixture-format.md` (`bin/achates fixtures lint` is clean; they wait under the set's line until M4-T2a); the helper programs under `programs/` carry no marker (two packages, a class file patched after the compile).
- Pins, each an expected document under javac and ECJ (or the assembler) byte for byte: `Casts.java` (L36: seven casts, four lifted, three refused), `ExnShapes.java` (L35: two arms, a dropped `new`, a chain through an analysed class, the rows of an entry across a join and in a local, `Error` and `IOException`), `Statics.java` (L38 through a join, a `getfield` chain, an `aaload`, a `checkcast`; not for a parameter's or a fresh object), `FieldRules.java` and `programs/FieldAccess/` (L32, L33: a shadowed field through a cast, a final field in its own constructor, a nestmate's private field, a static field, a protected field and a protected constructor across packages), and the hand-made class files of decision "M3-S2", item 10 (`expected/assembler/Surrogates.ir.json`: a lone surrogate in a class name makes the class no analysed class, every use of it `UNSUPPORTED_INSN` or `UNSUPPORTED_TYPE` with U+FFFD in the detail, an id with one is no entry; a class whose name holds U+0085 is an object class with a record, and its name in a `detail` is written with U+FFFD).

### What was tried that did not break it

- **`Object.<init>` on `this`** (item 7 of the notes): a copy of `this` in another local and a branch before the call are `UNKNOWN_EXTERNAL`; `invokespecial Object.<init>` with no argument always takes what `aload_0` pushed, and a store into slot 0 of another kind makes the later `aload_0` fail the verifier, so the syntactic rule is sound.
- **The exception entry** (item 8): `new E; dup; branch; …; invokespecial; athrow` under javac (`throw c ? new E1() : new E2()`, `throw new E1(c ? "a" : "b")`) gives exactly the rows the notes name; three copies of an entry, an entry left under an `athrow`, a modeled constructor on an entry of another class, an unmodeled descriptor (`new IllegalStateException(5)`) are refused or dropped as L35 says; `Exceptions`' walk never reaches an instruction step 1 refuses.
- **L36 by types:** no cast that the analysis calls unable to throw and that the JVM can fail with `ClassCastException` was found (a subclass, an unrelated class, an interface the class does not implement, `[J` to `[I`, `[[I` to `[Ljava/lang/Cloneable;`, a `null`); the entry keeps its type through a cast, and the frames agree (javac and ECJ).
- **L12 at M4:** `uninitialized(o)` and `uninitializedThis` on the stack across a join in a constructor's arguments, a frame that names an interface, a frame of a superclass against the analysis' subclass: no failure, documents as the text says. No verified class was found on which the cross-check and HotSpot disagree.
- **Fields** (item 11): resolution order (owner, superinterfaces, superclass), the declaring class in the place, a final field written in a subclass's or another class's constructor (refused), `protected` across packages (refused; the JVM allows it from a subclass, so the sound direction), a nestmate's private field (refused), a package-private owner across packages (refused by the owner's accessibility).
- **Statics** (L38): the flow through `aload`/`astore`, `dup`, `checkcast`, `getfield`, `aaload` and a join; nothing derives from an `ldc`, a `new` or a call; a method with no `getstatic` reports nothing.
- **The class set:** every document of the set passes the validator (V-CLS-2); a `const null` of a class type as a constructor's argument, the `throw` of an analysed class, a field's class through rule 3 and the superclass chain through rule 2 each bring their record; no record of a platform or predefined class.
- **Platform classes** (item 12; question 9): a class of the user's in a package `kotlin` is analysed (the author's test); `jdkClass` by the `jrt` protocol answers for `com.sun.tools.javac.Main`. **A remark, not a finding:** `ClassPath.of` flags the pinned stdlib by `Files.isSameFile` with the jar the tool runs with; a byte-identical copy of that jar at another path on a user's `--classpath` is read as analysed classes, so a run outside the fixture build can lift a method of the standard library as user code (sound as a model of its own bytes, but 7.1 says the library's methods have no record "whether or not its class file is on the class path"). M4-T2a or the promise should say whether "read from the pinned Kotlin standard library" means the file or the bytes.
- **The details** (item 6): a control character in a class name is written raw into a method id and a record name (2.2 allows U+0080 to U+009F) and as U+FFFD in a detail, which is what the text says for each.
- **The structurer:** a `throw` ends its code in an arm, a loop body and a switch case (the author's `ObjectsStructureTest`, and every document here is valid).
- **Sound by construction, not tested further:** `putfield` narrowing (the author's D10 differential), the `dup` forms over an object and a `long`, L13 for a constructor's arguments.

### Remarks for the builder (no fixture)

- `docs/notes/lift-m4-objects.md` item 9 says a modeled exception class's constructor that L35 does not model is written as nothing because "an exception entry has no expression"; findings 3 and 4 show the same code path (`construct`, `EXCEPTION` kind) fails rather than writes nothing when the argument is not a text entry.
- The fix for finding 1 belongs to the text (L35, 2.6) as much as to `World.trivialConstructors`; `docs/ir-spec.md` is outside this review's paths. Findings 5 to 8 want one sentence in L35 and one in L36 ("the constructor is linked as L33 says" and "the class `T` is accessible to the caller").
- `ExnShapes#error()` shows that a method refused at step 1 (`UNSUPPORTED_INSN:new`) gets no `athrow` row (step 3 is not asked) but does get step 4's `UNKNOWN_EXTERNAL:java.lang.Error#<init>(Ljava/lang/String;)V`: consistent with section 7, pinned.

### Gate

`make gate` once on `a85d7f0c` with the set in the tree (2026-10-06, detached under `build/` and waited for in the foreground; host load 8 to 11): **FAILED at 358.0 s of 600**, exit 2, as a rejected round should: `review fixtures: M4-T1c` is `FAILED (1)` at 14.8 s (5.3 CPU s; the 13 `FAIL FINDING` lines, 40 `ok`), and the pool stops at the first failure, so `review fixtures: M3-T3b`, `determinism check` and `evidence --all` are `cancelled` (not failures: the pool's rule). Every step that finished is `ok`: lint, build, list, the keyword check, the mutation self-test, check-promise, the Lean build, `gradle build`, fifteen review sets (M0-T5, M1-S1, M1-T6, M2-S1, M2-T1e, M2-T2a, M2-T2b, M2-T3b, M3-D2spike, M3-S1, M3-T12, M3-T13a, M3-T3c, M3-T6, M4-T3a; factor 1.00 throughout), the build of generated code, `conformance --profile quick`, `diff --profile quick`, the coverage rule and the licenses check. The marked fixtures of the set are listed as `missing … no golden IR (not judged)`, which is the waiting line at work; the set's `run.sh` itself runs in every gate, so the gate stays red on this branch until the findings are fixed (as for M4-T3a's round 1). Sets the pool had not started are not in the table.

| step | result | seconds | cpu |
|---|---|---|---|
| review fixtures: M4-T1c | FAILED (1) | 14.8 | 5.3 |
| review fixtures: M0-T5 … M4-T3a (15 sets) | ok | 24.0 to 73.2 | 16.0 to 42.1 |
| build of generated code | ok | 58.4 | 21.4 |
| conformance --profile quick | ok | 14.0 | 6.1 |
| diff --profile quick, fixtures + generated | ok | 74.1 | 32.6 |
| review fixtures: M3-T3b, determinism check, evidence --all | cancelled | - | - |
| total | FAILED | 358.0 | |

## Round 2 (builder-trusted, 2026-10-06)

**Diff range:** `3ace6761..1e3876c0` is the round (code, tests, text, decision, notes); `main...M4-T1c` is still the whole branch. The branch never merges alone (M4-T2a takes it to `main`). No fixture, golden, `docs/promise/**` or `assumes` file changed; the reviewer's set `tests/fixtures/review/M4-T1c/` passes unedited: `run.sh` **48 `ok`, 0 `FAIL`** (the 13 `FAIL FINDING` lines are gone; `M4-T1c` in the gate: ok, 16.7 s, 5.2 CPU s).

**What changed, finding by finding** (decision "M4-T1c" items 7 to 13, `docs/notes/lift-m4-objects.md` items 15 to 19; each case of `ExceptionLinkTest` runs the class on the JVM beside the lifter's verdict, on javac and ecj sources or on listings):

| Finding | Fix | Text |
|---|---|---|
| 1 `fillInStackTrace` | A modeled class has a clean chain: no analysed class of it declares `fillInStackTrace()Ljava/lang/Throwable;` (any access), so `Stackless` and `Leaf` are `UNSUPPORTED_TYPE` at their `new`. I read the constructors of the twelve predefined classes with `javap -c`: `Throwable`'s two are the only ones that call something virtual that a class can override. | 2.6, L35 |
| 2 abstract | `World.newException`: a modeled class that is abstract is `UNSUPPORTED_INSN:new` (an abstract superclass in a chain stays fine). | L31, section 7 |
| 3 null message, 4 call as message | `Translator.popMessage` drops a text, a null or (in a shape) an opaque entry; a constructor of an exception entry that is not modeled drops its arguments with the receiver, whatever they are. | L35 |
| 5 undeclared, 6 private constructor | `Constructors.modeledException` needs the constructor declared by the class (a predefined class declares both: read by reflection) and linked as L33 says (`Linking.linkedConstructor`); else the kind is `CALL`, a callee with no model, and the entry stays uninitialized (`UNKNOWN_EXTERNAL` and `UNSUPPORTED_INSN:athrow`). | L35 |
| 7 inaccessible `new` | `World.newException` and the object class's `new` need the class public or in the caller's package. | L31, section 7 |
| 8 inaccessible `checkcast` | `castCannotThrow` also asks that the class (an array's element class) is accessible; a `null` passes first. | L36 |

**Beyond the findings, the same kind of gap** (each a case of `ExceptionLinkTest`, with the JVM's outcome): a constructor of the chain calls a super constructor that the superclass does not declare or that is private (`NoSuchMethodError`, `IllegalAccessError`), a final or an inaccessible superclass (`IncompatibleClassChangeError`, `IllegalAccessError`: HotSpot's verifier loads the class that an `athrow` names, so the caller does not link at all; `new` then `pop` fails at run time); and `new C; pop` of an inaccessible *object* class, which verifies and which the constructor's link did not catch. All are refused now; the protected constructor of a superclass in another package is still modeled (the subclass calls it, JVMS 5.4.4).

**Evidence.** `./gradlew test :frontend:cli:installDist` ok; `:frontend:lift:deepTest` ok (5 m 35 s); `make t0` ok; the scan of every built fixture (992 directories, 8,617 methods) in the dialect of M4 with the lifter before and after the round (the old classes overlaid on the new jar): the outcome and the reasons of every method are equal, so no fixture of the repository has a shape that the round changes; `bin/achates fixtures golden`: 992 manifests, 4,960 Lean modules equal (the default dialect is M3's).

**The gate** (`make gate` once on `1e3876c0`, host load 9 to 13, in the foreground, `build/r1c-gate.txt`): **FAILED at 551.5 s of 600**, exit 2, on exactly the check that the request of round 1 named: `review fixtures: M4-T1a` FAILED (1) at 6.6 s, 3.7 CPU s: **its section 4, "the structurer's guard on block forms", has 18 `FAIL` lines** (each probe expects the structurer to stop on a `throw`, a class type, a field place or a `new` with `NodeNotHandled` naming M4-T1c; this task removes that guard on purpose, `plan/M4-tasks.md`, M4-T1c, decision "M4-plan", item 3; the other 12 checks of the set are ok: 314 probes, the examples, the consumers, the records). The pool then stopped: `golden IR and Lean of the fixtures` and `evidence --all` are `cancelled` (not failures) and eleven sets were never started (no row: `M0-T3b`, `M0-T4`, `M0-T6`, `M1-S1`, `M1-S2`, `M1-T3`, `M1-T4b`, `M2-T3a`, `M3-T11`, `M3-T16b`, `M3-T2`). Every step that finished is `ok`: lint, build, list, the keyword check, the mutation self-test, check-promise, the Lean build, `gradle build`, `check-roles`, twenty-nine review sets (including `M4-T1c` and `M4-T3a`; factor 1.00 throughout), the build of generated code, conformance, the determinism check, `diff --profile quick`, the coverage rule and the licenses check. **By hand, not the gate:** `bin/achates fixtures golden` 992 manifests and 4,960 Lean modules equal (14.0 s); `bin/achates evidence --all` 7,665 methods judged, all pass (22.6 s); each of the eleven sets alone: exit 0 (7 to 50 s). So the gate is red on this branch for one reason, the reviewer's section 4 of `review/M4-T1a`, which only the reviewer can bring to the structurer's handling of those nodes (`ObjectsStructureTest` is one reading).

**For the reviewer, no change made (fixtures are the reviewer's):**
- **Two headers disagree with the text.** `FillIn.java`'s `f()V` and `mid()V` say `reason: UNSUPPORTED_TYPE`; the lifter writes `UNSUPPORTED_TYPE:Lreview/Stackless;` and also `UNKNOWN_EXTERNAL:review.Stackless#<init>()V` (7.1, section 7's step-4 row: the constructor of a refused analysed class has no model; `ExnShapes#io()V` lists both codes, and the author's `Odd` case pins the pair). `CallMessage.java`'s `msg()Ljava/lang/String;` says `UNSUPPORTED_TYPE`; its `ldc "m"` is also `UNSUPPORTED_INSN:ldc` (an `ldc` of a `String` that L29 and L35 do not take). `docs/fixture-format.md` 3.2 compares the sets of codes, so both fixtures fail when their waiting line goes unless the headers list the second code. The judge of the set (R3) is satisfied either way.
- **Nestmates.** L33's link leaves a nestmate out, so `private static class E extends RuntimeException {}` thrown by its outer class (javac 21 writes a private constructor and calls it across the nest) is now `UNKNOWN_EXTERNAL` and `UNSUPPORTED_INSN:athrow` where round 1 lifted it; the same pattern for an object class was refused already. No built fixture has it (the scan). Reading the nest for every call at once (L19, L32, L33) is a change of the text, not of this task; say if you want it here.
- **Not changed:** the remark on `ClassPath.of` flagging the pinned library by file identity (question 9): M4-T2a or the promise says whether "read from the pinned Kotlin standard library" means the file or the bytes.

## Review, round 2

**Reviewer**, 2026-10-06, on `25824b22` (`git diff 3ace6761..HEAD -- frontend/lift frontend/structure` for the round, `main...M4-T1c` for the set), read against the amended 2.6, L31, L35, L36 and section 7's row of `new`, decision "M4-T1c" items 7 to 13, `docs/notes/lift-m4-objects.md` items 15 to 19, JVMS 4.9.1, 4.10.1.2, 5.4.3.1, 5.4.3.4, 5.4.4 and 6.5, and assumption A12. **Status: rejected (round 2).** Two findings, seven `FAIL FINDING` lines of `tests/fixtures/review/M4-T1c/run.sh` (82 `ok`; about 6 CPU s alone). The eight findings of round 1 are fixed: the set's round-1 lines pass unedited, and their expected documents are now written and pinned (no round-1 pin changed a byte).

**The property** is round 1's, read one step further by a new rule of the judge: R5, a lifted method that the JVM ends with an exception of class `C` has a model that can throw `C` (a `throw` of it, a check whose exception it is, or a callee whose model can, transitively over the lifted methods of the document; a callee that is not one leaves the question open). A method with a parameter is run through a driver without one. R5 is a necessary condition, not the differential; it found nothing over the sets of round 1.

### Findings (fixtures that fail against the branch)

9. **The `itf` flag of an `invokespecial` of an `<init>`** (`tools/Review1c.java` section 5, the class set `Itf`; R2, four lines). A `MethodInsnNode` with `itf` names an `InterfaceMethodref`; the verifier accepts it at an `invokespecial` from class file version 52 on (JVMS 4.9.1), and resolution throws `IncompatibleClassChangeError` because the class is not an interface (JVMS 5.4.3.4; HotSpot: "must be Methodref constant"). L19 (a) makes the flag part of the strict link, L33 takes the link over for a constructor, and the amended L35 says a modeled constructor is "linked as L33 says"; the lifter applies (a) to the `call` kind (`Lifter` passes `site.itf()`, and `objCall` is `UNKNOWN_EXTERNAL`) but to nothing else. (i) `new RuntimeException; dup; invokespecial(itf) RuntimeException.<init>()V; athrow` is `throw java.lang.RuntimeException` (`Constructors.modeledException` returns true for a predefined class before any link). (ii) The same on an analysed modeled class `E` is `throw review.E` (`linkedConstructor` is called with `false`, not the instruction's flag). (iii) `F`'s own trivial constructor carries the flag on its super call: `trivialBody` does not read it, `F` is modeled, `throw review.F`. (iv) `P`'s constructor calls `Object.<init>` with the flag: `Constructors.classify`'s no-op does not read it, `P.<init>` is lifted as `return`, and `new P(); return 1;` is `assign … call … return`. The JVM ends each of the four with the error. The text has the word for (i) and (ii) (L33's link) and none for (iii) and (iv): L35 (b) and L33's no-op need "(a) of L19" too. `control` is (ii) without the flag.
10. **A `checkcast` on an operand whose analysis type is an interface** (section 5, the class set `IfaceCast`; R5, three lines). L36 decides "cannot throw" from the analysis' type of `X`; for a class type that is sound because the verifier checked the class of every value of it, but for an interface type the verifier checked nothing (JVMS 4.10.1.2; the spec's own A12: "a verified class can pass an object that does not implement the interface"), so the object behind an `I`-typed field, parameter or array element can be of any class, and the JVM throws `ClassCastException` for every `T` but `Object`. `viaField`: `new Foo` (which implements nothing) stored into a field of type `I` (the verifier accepts the store), loaded and cast to `J`, a superinterface of `I`, is lifted as a body that returns 1 after `check.nonnull` of a fresh object; `castSame` casts it to `I` itself; `viaParam(I)` casts its parameter to `J` and is `return 1`, and the driver `drive` passes a `Foo`. The JVM throws `ClassCastException` from all three. L34 (e) takes the sound direction for the same gap at an `invokeinterface` and A12 names it; L36 needs the same sentence: when the analysis' type of `X` is an interface (an object class of kind `interface`), only `checkcast java/lang/Object` cannot throw. The controls `toObject` and `viaClass` (the analysis type is the class `Impl`, which implements `I`) are right.

Both are hand-made class files that no compiler writes, which is what the role asks for; both are classes that HotSpot verifies, links and runs (R1 does not fire). Finding 9 is the lifter's against the text it cites; finding 10 is the text's as much as the lifter's.

### Fixtures filed (round 2)

- The two findings: `tools/Review1c.java` section 5 (`Itf`, `IfaceCast`, built with ASM; a listing cannot set the flag), R5 and the driver of `viaParam`; their expected documents are written when they are fixed (`FINDINGS` of the tool).
- Pins: the class set `Members` (an exception class's own constructors and instance method as entries: `UNSUPPORTED_TYPE`, no failure; a private constructor linked from the class's own static method; a static `fillInStackTrace` of the right descriptor refuses the class, a covariant one with no bridge does not; a protected constructor from its package and from another; a dropped entry of an unlinked constructor: `UNKNOWN_EXTERNAL` alone, no failure in the shape); `ExnMembers.java` (javac and ECJ: a nestmate's private constructor refused as the builder says, a default `fillInStackTrace` in an interface leaves the class modeled, a covariant override with its bridge does not); `programs/SuperAccess/` (a package-private superclass accessible to the subclass and not to the caller: modeled). Each with an expected document (`expected/assembler/Members.ir.json`, `expected/{javac,ecj}/ExnMembers.ir.json`, `expected/javac/SuperAccess.ir.json`).
- The eight fixed findings of round 1 pinned: `expected/{javac,ecj}/{FillIn,NullMessage,CallMessage}.ir.json`, `expected/assembler/{AbstractExn,ExnCtorLink}.ir.json`, `expected/javac/{HiddenExn,CastAccess}.ir.json`; the headers of `FillIn.java` (`f()V`, `mid()V`: `UNSUPPORTED_TYPE, UNKNOWN_EXTERNAL`) and `CallMessage.java` (`msg`: `UNSUPPORTED_TYPE, UNSUPPORTED_INSN`) list the second code the builder named (decision item 13); `bin/achates fixtures lint` is clean.
- **`tests/fixtures/review/M4-T1a/` section 4** brought to the structurer that this task leaves: its 18 probes now ask that each block form (a `throw`, a class type, a field place, a `new`, a null const of a class type in a terminator's condition) is structured into a lifted method that keeps the construct, and the two forms with no object are structured as before; `run.sh` passes (30 `ok`). The gate's red check of the round-2 request is gone.

### What was tried that did not break it

- **The eight fixes** on their own shapes and beside them: the null and the opaque message under javac and ECJ (`(String) null`, a local that holds only `null`, a static call's result, `System.lineSeparator()`); the abstract modeled class and an abstract class in the chain of a concrete one; a constructor the class does not declare, a private one from another class, the same dropped by `pop`; a package-private class and a package-private `checkcast` target in another package, a `null` through such a cast; a protected constructor from its own package (modeled) and from another (`UNKNOWN_EXTERNAL`; the JVM's `IllegalAccessError`); a package-private superclass accessible to its subclass (modeled, as the JVM loads it).
- **`fillInStackTrace`:** a static one (refused, the sound direction), a covariant one with and without the bridge, a default method in an interface the class implements (the class method wins by JVMS 5.4.6 and the lifter agrees).
- **An exception class's own members as entries:** both constructors (one private) and an instance method are `UNSUPPORTED_TYPE` of the class, never a failure; the class's static method throws it through the private constructor.
- **Nestmates:** a private nested exception class thrown by its outer class is refused under javac and ECJ (both call the private constructor directly across the nest); the JVM throws it. Sound; the builder's question ("say if you want it here"): no, the nest is one reading for every call (L19, L32, L33), M4-T16b's or a later task's.
- **The entries' constructors of object classes with the flag** (`objCall`): refused, as L33 says.
- **R5 over every set of round 1:** every JVM exception of a lifted method is a class its model can throw (`NullPointerException` behind a `check.nonnull`, the `throw` classes).

### Remarks for the builder (no fixture)

- The fix for finding 9 is one flag in three places (`Constructors.modeledException` with the instruction's `itf` into `linkedConstructor`, and `!itf` for a predefined class; `trivialBody`'s super call; `classify`'s no-op), and two words in the text (L35 (b), L33's no-op). The fix for finding 10 is a case in `castCannotThrow` (and `TypeAnalysis.Verifier.unaryOperation`, which calls it) for an operand of kind `interface`, and a sentence in L36.
- The remark on `ClassPath.of` flagging the pinned library by file identity (round 1, question 9) stands for M4-T2a or the promise.

### Gate

`make gate` once on `25824b22` with both sets as filed (2026-10-06, run detached from the session and waited for in the foreground; host load 5 to 9; log `build/r2-gate.txt`, git-ignored): **FAILED at 295.1 s of 600**, exit 2, as a rejected round should: `review fixtures: M4-T1c` is `FAILED (1)` at 16.7 s (5.6 CPU s; the seven `FAIL FINDING` lines, 82 `ok`), and the pool stops at the first failure, so `golden IR and Lean of the fixtures`, `review fixtures: M3-T1c` and `evidence --all` are `cancelled` (the pool's rule, not failures), and the sets the pool had not started have no row. **`review fixtures: M4-T1a` is `ok`** (9.3 s, 3.7 CPU s): the one red check of the round-2 request is gone. Every other step that finished is `ok`: lint, build, list, the keyword check, the mutation self-test, check-promise, the Lean build, `gradle build`, `check-roles`, ten review sets (M1-S1, M2-T6a, M3-D2spike, M3-S1, M3-T12, M3-T3b, M3-T3c, M3-T6, M4-T1a, M4-T3a; factor 1.00 throughout), the build of generated code, `conformance --profile quick`, the determinism check, `diff --profile quick`, the coverage rule and the licenses check. The gate stays red on this branch until findings 9 and 10 are fixed.

| step | result | seconds | cpu |
|---|---|---|---|
| review fixtures: M4-T1c | FAILED (1) | 16.7 | 5.6 |
| review fixtures: M4-T1a | ok | 9.3 | 3.7 |
| review fixtures: M1-S1, M2-T6a, M3-D2spike, M3-S1, M3-T12, M3-T3b, M3-T3c, M3-T6, M4-T3a | ok | 38.6 to 82.7 | 16.4 to 38.7 |
| build of generated code | ok | 71.6 | 21.8 |
| conformance --profile quick | ok | 11.8 | 6.1 |
| determinism check | ok | 89.4 | 20.5 |
| diff --profile quick, fixtures + generated | ok | 107.3 | 33.1 |
| golden IR and Lean of the fixtures, review fixtures: M3-T1c, evidence --all | cancelled | - | - |
| total | FAILED | 295.1 | |

## Round 3 (builder-trusted, 2026-10-06)

**Diff range:** `82b6b909..0d547953` is the round (code, tests, text, decision, notes); `main...M4-T1c` is still the whole branch. The branch never merges alone (M4-T2a takes it to `main`). No fixture, golden, `docs/promise/**` or `assumes` file changed. The reviewer's set `tests/fixtures/review/M4-T1c/` passes unedited: `run.sh` **82 `ok`, 0 `FAIL`** (the seven `FAIL FINDING` lines of findings 9 and 10 are gone; alone 5 s). The two expected documents `Itf` and `IfaceCast` are not written (the tool says "pinned when it is fixed": the reviewer's step).

**What changed, finding by finding** (decision "M4-T1c" items 14 and 15; `docs/notes/lift-m4-objects.md` items 20 and 21; `docs/ir-spec.md` L33, L35 and L36):

| Finding | Fix | Text |
|---|---|---|
| 9 the `itf` flag of an `invokespecial` of an `<init>` | L19 (a) is applied to every constructor call, in the three places that decided without it: `Constructors.modeledException` is false with the flag (a predefined class and an analysed modeled class: the entry stays uninitialized, `UNKNOWN_EXTERNAL` of the callee and `UNSUPPORTED_INSN:athrow`), `Constructors.classify` takes no `Object.<init>` or `Record.<init>` with the flag as the no-op (the call has no model, so a class whose constructor carries it has no model for its constructor), and `World.trivialBody` does not take a constructor whose super call carries it as trivial (`UNSUPPORTED_TYPE` at the `new`). A constructor call of an object class with the flag was refused already (`control` and `objCall` stay as they were). | L33 (first bullet), L35 ("The constructor" and (b)) |
| 10 a `checkcast` on an interface-typed operand | `TypeAnalysis.castCannotThrow` asks `World.mayBeInterface(from)` (an interface, or a class file not read) before the class files' assignability: only a cast to `Object` cannot throw. The same for an array whose innermost element type is an interface (`interfaceElement`; HotSpot's verifier takes any object for an interface also as the component of an array, so `Foo[]` passes where `I[]` is wanted: `ExceptionLinkTest#driveArray` shows the JVM's `ClassCastException`): such an array to itself or to an array of another interface can throw, and `Object[]`, `Cloneable` and `Serializable` cannot. Arrays of classes are no IR type, so a method that holds one is refused anyway; only a reason it lists can change. | L36 |

**Tests.** `ExceptionLinkTest` has four more cases (17 now), each beside what the JVM does with the same bytes: the flag where it is read (`predef` and `analysed`: `modeledException`; `chain`: `trivialBody`; `objNoop`: `classify`; `objCall`: the `call` kind, as before) beside the unflagged controls, the interface cast for a field, a parameter, an array and the cast to `Object`, and the rule of casts by the operand's type (scalar and array interfaces, a platform interface, classes). Seven mutants of the change (each part reverted): six are killed; the seventh was equivalent (passing `itf` to a link that the early return already decided) and the code is without it. `Listing` (the test assembler) takes a trailing `itf` on an `invokestatic`, `invokespecial` or `invokevirtual`.

**Evidence.** `./gradlew test :frontend:cli:installDist` ok; `:frontend:lift:deepTest` ok (`RandomBranchTest` 53 s, `RandomProgramTest` 279 s) and the structurer's `RandomObjectsTest` in the deep tier (120 classes, 62 s) ok; `make t0` ok (44.6 s); the scan of every built fixture (992 directories, 8,617 methods) in the dialect of M4 with the lifter before and after the round (the classes of `HEAD` overlaid on the new jar): the output is equal line for line, so no fixture of the repository has a shape that the round changes; `bin/achates fixtures golden`: 992 IR documents, 992 manifests and 4,960 Lean modules equal (the default dialect is M3's); `bin/achates evidence --all`: 7,665 methods, all pass.

**The gate** (`make gate` once on `0d547953`, host load 12 to 14, `build/r3-gate.txt`): **FAILED over budget, 602.7 s of 600**, every step that finished `ok` (twenty-three review sets at factor 1.00, the generated build, conformance, determinism, `diff --profile quick`, coverage, licenses). Four sets were cut at their slices (`M2-T1c`, `M2-S1`, `M1-T2`, `M3-S1`: `OVER BUDGET`), fifteen sets (among them `M4-T1c` and `M4-T1a`), the golden step and `evidence --all` were never reached. **By hand, each alone: all pass** (the sets 0 to 33 s, golden 18.8 s, `evidence --all` 39.7 s, `make check-roles`). The table and the list are in `docs/notes/M4-T1c-gate.md`, "Round 3". No review set is red for this branch.

**For the reviewer, no change made (fixtures are the reviewer's):** the expected documents of `Itf` and `IfaceCast` (`java review.Review1c <root> <scratch> --write`). **Not changed:** the remark on `ClassPath.of` flagging the pinned library by file identity (round 1, question 9): M4-T2a or the promise says whether "read from the pinned Kotlin standard library" means the file or the bytes; and nestmates, left out of L33's link (the reviewer's round-2 answer: not here).

## Review, round 3

**Reviewer**, 2026-10-06, on `b91f2a13` (`git diff 82b6b909..HEAD -- frontend/lift frontend/structure` for the round, `main...M4-T1c` for the set), read against the amended L33, L35 (b) and L36, 2.6, L31, section 6's "The verifier comes first" (the scratch loader of L12), section 7's row of `new`, 7.1, decision "M4-T1c" items 14 and 15, `docs/notes/lift-m4-objects.md` items 20 and 21, JVMS 4.9.1, 4.10.1.2, 5.3.5, 5.4.3.1 and 6.5 (`new`, `checkcast`), and assumption A12. **Status: rejected (round 3).** One finding, seventeen `FAIL FINDING` lines over three hand-made class sets of `tests/fixtures/review/M4-T1c/run.sh` (91 `ok`; about 6 CPU s alone). Findings 9 and 10 are fixed: `Itf` and `IfaceCast` lift as the round-3 request says and are pinned (`expected/assembler/{Itf,IfaceCast}.ir.json`); no earlier pin changed a byte (`--write` rewrote all of them, `git status` shows the three new files only).

**The property** is round 1's, read by R1 to R5 as before. Round 3 aims at the two fixes and at the one instruction of M4-T1c that resolves a class the caller's verifier never loaded.

### Finding (fixtures that fail against the branch)

11. **A `new` of a class that the JVM cannot load is lifted** (`tools/Review1c.java` section 5, the class sets `Load`, `LoadDup` and `LoadVerify`; R2, sixteen lines, and R1, one line). L31 and L35 let the lifter write `assign(t, new C)` or an exception entry when the class files say that `C` is an accessible, concrete object class or a modeled exception class, and the lifter reads the class files with ASM, which accepts what HotSpot rejects. The JVM resolves `C` at the `new` (JVMS §6.5 `new`: the linking exceptions of §5.4.3.1 come first), which loads `C`, its superclass and its superinterfaces (§5.3.5) and links it, and throws: `IncompatibleClassChangeError` for a superinterface that is a class (`ImplClass implements K`), an interface as superclass (`ExtIface extends I`) or a final superclass (`ExtFinal`); `IllegalAccessError` for a superinterface the class cannot access (`ImplHidden implements q.Hidden`, package-private in another package); `ClassFormatError` for a superinterface whose own superclass is not `Object` (`ImplBadI`), for the same interface named twice (`ImplDup`) and for a field declared twice (`DupField`); `ClassCircularityError` for circular superinterfaces (`ImplCycle`); `UnsupportedClassVersionError` for a class file of version 66.0 (`Future`) or with the preview minor (`Preview`, 65.65535); `VerifyError` for a method that does not verify (`BadVerify`, linked at the `new`). Nothing of the lifter sees any of it: the caller's class verifies (`new C; pop` makes the verifier load nothing; `athrow` would, which is why the builder's round-2 cases of a final or inaccessible *superclass* failed the caller instead), and section 6's "The verifier comes first" links in the scratch loader "the class, and the classes it names on the class path", which the code does for the classes of callees only (`Lifter.candidates`, `JvmVerifier.require`): with the object dropped no constructor of `C` is a callee, and the constructor of a modeled exception class is never one (7.1). So `popImplClass` and the eight other object classes are lifted as `assign(t, new C); return 1`, and the modeled exception classes `ExnImplClass`, `ExnFuture` and `ExnDup` as `return 1` with the object dropped before (`pop…`) or after (`call…`) their constructor, where the JVM throws the error (R2). `popDupField` writes the record of `DupField` and the lifter's own validator stops the tool ("the lifted document is invalid (a bug of the lifter): V-CLS-1 … declares the field x twice") on a class the JVM runs (R1). Controls: `popGood` (a class that implements an interface) is lifted and returns 1; `popBadFlags` (`ACC_FINAL | ACC_ABSTRACT`, which HotSpot rejects as a `ClassFormatError`) is refused as abstract; `popC1` (a superclass cycle) is refused by the chain walk. The shape `new C; dup; invokespecial C.<init>; pop` of an *object* class brings `C.<init>` into the run and the link of its class fails the tool, which the text allows (a class that cannot be linked "is a failure of the tool for each of its methods"); those shapes are not entries of the set, and a refusal would serve better there too.

    **What the fixture takes.** A refusal at the `new`, `UNSUPPORTED_INSN:new`, the code L31 already gives the other errors of §5.4.3.1 (`IllegalAccessError` for a class that is not accessible); for an exception class `UNSUPPORTED_TYPE:L<C>;` is as good (the set has no header for a hand-made class: R2 and R1 judge, and the document is pinned when the finding is fixed). The way the lifter has is the scratch loader of L12: link the class of every `new` as `JvmVerifier.require` links a callee's class, with nothing initialized (HotSpot verifies at link time, before initialization, which is what `BadVerify` shows). A `LiftFailure` instead would keep `LoadDup` and `LoadVerify` red (R1): the text's failure is for the methods of the class that cannot be linked, and the entry's class here links and runs. A `new` is the one instruction of M4-T1c that resolves a class the verifier did not load: a `checkcast` that cannot throw needs `T` among the loaded supertypes of a loaded class (a `null` resolves nothing), `getfield` and `putfield` need a loaded receiver class, `athrow` makes the caller's verifier load the class, and a constructor or a static call is a callee whose class is linked.

### Fixtures filed (round 3)

- The finding: `tools/Review1c.java` section 5, `Load` (twelve classes under test, three controls, eighteen entries), `LoadDup` and `LoadVerify` (each alone, since a failure is the document's), built with ASM (`Set5.begin` takes a class file version and lets the caller write frames); their expected documents are written when they are fixed (`FINDINGS` of the tool).
- Pins: `expected/assembler/Itf.ir.json` and `IfaceCast.ir.json` (findings 9 and 10 fixed: the four flagged constructor calls are `UNKNOWN_EXTERNAL` with the entry left uninitialized, `UNSUPPORTED_TYPE` for `F`, `P.<init>` a call with no model; `viaField`, `castSame` and `viaParam` are `UNSUPPORTED_INSN:checkcast`, `toObject` and `viaClass` lifted); `Frames` (`expected/assembler/Frames.ir.json`): L12 at M4 against A12, hand-written frames that name `review/I` for a local, a stack entry and a slot that holds only `null` whose analysis type is `Foo`, which implements nothing, lifted and returning as the JVM does; a cast of the local to `Foo` after the join (no statement); a `Foo` returned through the return type `Lreview/I;`.
- `run.sh` wants 91 `ok` lines; `README.md` has the rows.

### What was tried that did not break it

- **Finding 9's fix** on its four shapes and the controls (`Itf`): the flagged call of a predefined and of an analysed modeled constructor leaves the entry uninitialized (`UNKNOWN_EXTERNAL`, `UNSUPPORTED_INSN:athrow`), the flagged super call makes `F` not modeled (`UNSUPPORTED_TYPE` at the `new`), the flagged `Object.<init>` makes `P.<init>` a call with no model and `objNoop` `UNKNOWN_EXTERNAL` of it; `control` and `O.<init>` as before. The twelve predefined classes declare `()V` and `(Ljava/lang/String;)V`, both public, on the pinned JDK (reflection), so `modeledException`'s early return for a predefined class is right.
- **Finding 10's fix** (`IfaceCast`): the three interface-typed casts refused, the cast to `Object` and the cast of a class-typed value lifted. A merge of two class types is another reference (L30), so no cast after a join sees an interface the analysis made up.
- **L12 against A12** (`Frames`): a frame that names an interface the analysis' class does not implement, for a local, a stack entry and a `null`, is accepted by the lifter's cross-check (`classCompatible` takes any interface) as the verifier accepts it; a frame that names an interface where the analysis has a primitive array is a `VerifyError` on the JVM (an array is assignable to `Object`, `Cloneable` and `Serializable` only) and a failure of the tool: consistent. **A remark on the text:** L12 at M4 says a frame class is "an interface that `c` or one of its superclasses implements"; the code, rightly, takes any interface. One word of L12 for M4-T2a or the text's next pass.
- **Interface-typed values elsewhere** (`make`, `viaField`): a `Foo` returned as `I` or stored into an `I` field is lifted as section 1 says ("a return or a store takes any class type"); section 1's "of the named class or of a subclass of it" is not true of a value of an interface type under A12, which only L34 (e) and L36 read. No consumer of M4-T1c reads the class of such a value; a remark for the text, with L12's.
- **The exception classes that cannot be loaded, thrown:** `new E; dup; invokespecial; athrow` with `E` of the finding's shapes makes the caller's verifier load `E`, so the caller fails to link on the JVM and in the tool alike (not entries: the JVM does not run them).
- **Trivial constructors:** an `ldc` of anything but a `String`, an `aload_1` without the `String` descriptor, a try-catch block, a super call that skips a level (the verifier rejects it), the flag on the super call (`chain`): none is trivial, or none verifies.
- **Casts and the hierarchy:** a `checkcast` to a class whose class file is missing is refused by accessibility first; `assignable` answers `YES` only through loaded supertypes of a loaded class.

### Remarks for the builder (no fixture)

- The fix for finding 11 is one call per `new` (object class and modeled exception class alike) into the scratch loader of `JvmVerifier`, and one sentence in L31 ("`C` can be loaded and linked on the pinned JVM, as §5.4.3.1 resolves it; else `UNSUPPORTED_INSN:new`") and in L35's `new E`; section 6's "the classes it names on the class path" then says what the code does. The `call…` shapes of an object class (a tool failure today) would become refusals by the same check, if the `new` is judged before the closure takes the constructor.
- L12's "an interface that `c` or one of its superclasses implements" and section 1's "of the named class or of a subclass of it" (above).
- The remark on `ClassPath.of` flagging the pinned library by file identity (round 1, question 9) and the nestmates (round 2) stand for M4-T2a or later.

### Gate

`make gate` once on `b91f2a13` with the set as filed (2026-10-06, run detached from the session and waited for in the foreground; host load 9 to 11 at the start; log `build/r3r-gate.txt`, git-ignored): **FAILED at 449.6 s of 600**, exit 1, as a rejected round should: `review fixtures: M4-T1c` is `FAILED (1)` at 25.5 s (5.9 CPU s; the seventeen `FAIL FINDING` lines, 91 `ok`), and the pool stops at the first failure, so `make check-roles` is `cancelled` (the pool's rule, not a failure) and the sets the pool had not started have no row. Every other step that finished is `ok`: lint, build, list, the keyword check, the mutation self-test, check-promise, the Lean build, `gradle build`, `golden IR and Lean of the fixtures`, thirteen review sets (M1-S1, M1-T2, M2-S1, M2-T1c, M2-T6a, M3-D2spike, M3-S1, M3-T12, M3-T1c, M3-T3b, M3-T3c, M3-T6, M4-T3a; factor 1.00 to 1.03), the build of generated code, `conformance --profile quick`, the determinism check, `diff --profile quick`, `evidence --all`, the coverage rule and the licenses check. The gate stays red on this branch until finding 11 is fixed.

| step | result | seconds | cpu |
|---|---|---|---|
| review fixtures: M4-T1c | FAILED (1) | 25.5 | 5.9 |
| golden IR and Lean of the fixtures | ok | 92.7 | 12.3 |
| review fixtures: M1-S1, M1-T2, M2-S1, M2-T1c, M2-T6a, M3-D2spike, M3-S1, M3-T12, M3-T1c, M3-T3b, M3-T3c, M3-T6, M4-T3a | ok | 28.3 to 91.9 | 11.2 to 39.1 |
| build of generated code | ok | 82.4 | 22.0 |
| conformance --profile quick | ok | 16.8 | 6.2 |
| determinism check | ok | 103.8 | 20.5 |
| diff --profile quick, fixtures + generated | ok | 141.7 | 33.4 |
| evidence --all | ok | 140.7 | 27.0 |
| make check-roles | cancelled | - | - |
| total | FAILED | 449.6 | |


## Round 4: finding 11 fixed; review requested

Builder-trusted, 2026-10-06, following the person's instruction after round 3:
finding 11 only, plus the two small text remarks. **Diff range:**
`main...M4-T1c`; the implementation after the merge is `a45724d0..HEAD`.
The merge's only test adjustment increases the exact example and method counts
for main's `m4-leaf`, retaining all byte-for-byte comparisons.

A caller can verify while `new C` throws during loading or linking `C`.
`JvmVerifier.loadable` now loads that class and resolves its inherited final
`getClass()` in the existing scratch loader, forcing verification without
initialization or choosing a constructor. Its startup canary checks a fresh
invalid holder and a valid holder whose initializer must not run. A broken
verifier configuration still fails the tool. A load or link failure instead
adds `UNSUPPORTED_INSN:new` at the allocation's offset and line before analysis
and translation. `Refusal.newClasses` applies it to both accepted allocation
forms: object classes and modeled exception entries, including entries dropped
before or after their constructor. A refused caller contributes no allocation
class record, so duplicate fields produce a valid refusal document rather than
a lifter-validator failure. Earlier allocation refusals keep their reasons.

**Text implemented:** PLAN sections 3.1, 4 (D11), 6.1, 7 and 8;
`docs/ir-spec.md` L31, L35 and section 7's `new` refusal row (loading/linking),
L12 at M4 and section 1 (A12's interface verification semantics). The latter
two are the round-3 text remarks: a frame may name any interface; an
interface-typed value may hold an object of any class. Rule 4's class-set work
remains M4-T2a's, as the plan assigns it.

**Validation:**

- The foreground, unedited `tests/fixtures/review/M4-T1c/run.sh .`:
  **95 ok, 0 FAIL**, 11.463 seconds. All seventeen finding-11 failure lines are
  gone; `LoadDup` and `LoadVerify` each produce one refusal, no class records
  and a valid document. Every existing expected document stays byte-for-byte
  equal. The finding documents are still for the reviewer to pin; no `--write`.
- The acceptance command
  `./gradlew :frontend:lift:test :frontend:structure:test :frontend:lift:deepTest --console=plain`:
  **passed**, 355.121 seconds. Lift 401 fast tests, structure 304, and four
  deep tests passed. The six new `ClassLoadingTest` cases check allocation
  errors against the JVM and check a valid constructor-free class whose
  initializer must remain unrun during lifting.
- Final `make t0`: **passed**, 13.6 seconds after the private-key correction
  and final review/status update.
- `make gate` **once**, foreground: **FAILED at 459.6 seconds of 600**,
  M3-T12's pinned test-literal comparison alone. The new private observation
  key used the `achates.*` namespace. Changed permanently to
  `m4t1c.classloading.good`; the exact failed comparison now passes with its
  pin unedited, and the full Gradle fast suite then passed (49.522 seconds).
  Production code is unchanged since the passing acceptance/review runs.
  The gate was not rerun. The full table, cancelled and unstarted work, and
  the correction are in `docs/notes/lift-m4-class-loading.md`.

No other round-3 remark is addressed. The review set's diff from `9138510a` is
empty. Request **round 4** review of the finding-11 fix and the two text lines;
the branch still reaches main only with M4-T2a.

## Review, round 4

**Reviewer**, 2026-10-06, on `63fc99a5` (`git diff a45724d0..63fc99a5 -- frontend/lift docs/ir-spec.md` for the round; the merge `a45724d0` changes no trusted code but the example counts of `ObjectsExamplesTest`, for main's `m4-leaf`), in the scope the person set after round 3: **the fix of finding 11**, and the two text remarks of round 3. Read against the amended L31, L35 ("`new E`"), section 7's row of `new`, section 6's "The verifier comes first", L12 at M4 and section 1, JVMS §5.3.5, §5.4 (a class's superclass and superinterfaces are linked before it), §5.4.3.1, §5.4.3.2, §6.5 (`new`, `getfield`, `putfield`, `athrow`), and `docs/promise/assumptions.md` section 5, "The classes that linking loads" (with the classes of L12, a `LinkageError` stays inside A). **Status: approved (round 4)** for the fix of finding 11. One new finding, **12, outside the round's scope**, is filed as four `OPEN FINDING` lines (below), for the person to route. `tests/fixtures/review/M4-T1c/run.sh`: **104 `ok`, 0 `FAIL`, 4 `OPEN`** (about 6 CPU s alone; `want=104`).

**The property.** In the dialect of M4, a `new C` that the lifter accepts (an object class, or an exception entry of a modeled exception class, dropped or thrown, before or after its constructor) is one whose class the pinned JVM loads and links at that instruction; when the JVM cannot, the method is refused with `UNSUPPORTED_INSN:new` (L31, L35, section 7), never lifted, and never a failure of the tool. R1 to R5 read it as in round 1.

### The fix of finding 11 (holds)

- **Round 3's sets** (`Load`, `LoadDup`, `LoadVerify`; seventeen `FAIL FINDING` lines in round 3): every entry of a class that cannot be loaded or linked is refused with `UNSUPPORTED_INSN:new` at offset 0, the exception classes dropped before (`pop…`) and after (`call…`) their constructor included; `DupField` is a refusal with no class record and a valid document (no validator stop); `BadVerify` is refused. The controls are as in round 3: `popGood` lifted and returning 1, `popBadFlags` and `popC1` refused. Pinned: `expected/assembler/{Load,LoadDup,LoadVerify}.ir.json` (`--write` rewrote every pin of the set; `git status` showed the new files only).
- **New shapes, `Load4`** (pinned, `expected/assembler/Load4.ir.json`): a `VerifyError` that the JVM raises at the `new` because a *superclass* does not verify, for a modeled exception class (`ExnSub` of `ExnBase`) and for an object class (`ObjSub` of `ObjBase`), and because a *superinterface's default method* does not (`ImplDef` of `IDef`; HotSpot links superinterfaces first); **`throwExnVerify` and `throwExnSub`, thrown with `athrow`**: the caller's verifier loads the class for the `athrow` and does not link it, so the caller verifies and the JVM throws the `VerifyError` of the `new` (round 3's "an `athrow` makes the caller's verifier load the class, so throw shapes fail both sides" holds for errors of loading only: the fix covers the link errors of throw shapes too, which round 3 did not file); a method declared twice (`DupMethod`); one class at two `new`s in two methods, with a load error (`Twice`) and a link error (`TwiceV`), so the scratch loader's state after a failure lets no second `new` through; a `new` in a callee (`inner`, through the entry `outer`). Each is refused with `UNSUPPORTED_INSN:new` (the caller `outer` with `UNKNOWN_EXTERNAL` of `inner`). Controls: `popGood4` and `makeGood4` (with the constructor called) lifted and returning 1.
- **Power.** With the lifter before the fix (`a45724d0`'s `Refusal.java`, `Lifter.java` and `JvmVerifier.java` compiled over the install's jars and put first on the class path; scratch under `build/r4/`), the eleven `Load4` entries are lifted and the JVM ends each with its error (eleven `FAIL FINDING` lines, beside round 3's seventeen); with the branch, none.
- **Text.** L31's new sentence, L35's, and the row of section 7 say what the code does (the check in L12's scratch loader, nothing initialized, both accepted forms, every accepted `new` of a method, before the analysis). L12 at M4 ("or any interface") and section 1 ("an interface type may hold an object of any class") take round 3's two remarks, consistently with the pin `Frames`.

### Finding 12, outside the round's scope (open: four `OPEN FINDING` lines)

12. **A `getfield` or `putfield` of a `null` receiver whose class the JVM cannot load is lifted** (`tools/Review1c.java` section 5, the sets `NullField` and `NullFieldDup`). A field instruction resolves the field, and with it its class, before it tests the receiver: JVMS §6.5 `getfield` lists the linking exceptions of §5.4.3.2 first and `NullPointerException` after them, and HotSpot's interpreter resolves the constant pool entry before its null check. Resolution loads the class (with its superclass and superinterfaces, §5.3.5) and does not link it. So on a `null` receiver the JVM throws the load's error, where L32 writes `check.nonnull` and the model throws `NullPointerException`: `getImplF` and `putImplF` (`ImplF` implements the class `K5`: `IncompatibleClassChangeError`) and `getFutureF` (a 66.0 class file: `UnsupportedClassVersionError`) are lifted and the JVM ends them with an `Error` (R2); `getDupF` (a field declared twice) is the tool stop of round 3 again, through a field place: the lifter writes the record of `DupF` and its validator fails, V-CLS-1, "a bug of the lifter", on a class the JVM runs (R1). Control: `getVerifyF` (a class that loads and does not verify) is lifted and the JVM throws `NullPointerException`, which the model throws (R5): resolution does not link. No instance of such a class can exist, so a `null` receiver is the only one, and it is the receiver that round 3's verdict overlooked: it said "`getfield` and `putfield` need a loaded receiver class", which the builder's fix relied on. The miss is the reviewer's.

    **Why it is not a reason to reject this round.** The person set round 4 to the fix of finding 11, and finding 11 is the `new` (L31, L35); finding 12 is another instruction (L32) with the same root cause. **What the fixture takes:** `UNSUPPORTED_INSN:getfield` and `UNSUPPORTED_INSN:putfield` (L32's code for an instruction that is not linked) when the field's class does not load in L12's scratch loader (a load is enough; refusing a class that loads and does not link, as `loadable` would, is the sound direction too); the document then holds no record of the class. **For the person:** route it to a round 5 of this review or to M4-T2a's step 1, before M4-T2a makes the dialect of M4 the default. Then the two sets move from `OPEN` to `FINDINGS` in the tool (`FAIL FINDING` lines, so the gate fails until the fix), and they are pinned when it is fixed. `run.sh` reports the `OPEN` lines and does not fail on them.

    Nothing else of M4-T1c resolves a class that the caller's verifier did not load: a `checkcast` of `null` resolves nothing (§6.5), a cast that L36 lets through needs `T` among the loaded supertypes of a loaded class, an `athrow` loads the class in the caller's verifier and the `new` before it is now checked, a constructor or a static callee is linked by `JvmVerifier.require`, and `getstatic` and `putstatic` are refused (L38).

### What was tried that did not break the fix

- **Initialization.** `JvmVerifier.loadable` calls `Class.forName(…, false, scratch)` and a `findVirtual` of `getClass` whose handle is never invoked; the builder's `ClassLoadingTest` shows a `<clinit>` that does not run; the canary links a fresh broken holder through the same path. `clinit_ok` stays the checker's.
- **The scratch loader.** Its parent is the platform loader: a user class is never answered by a class of the tool, and a predefined exception comes from the boot loader and is looked up with `publicLookup` (all twelve are public).
- **Where the check runs.** `Refusal.newClasses` runs for every method of the run (entries and callees), before the analysis and before `require`, at every `new` (a dead one too: the sound direction), only for the two forms that step 1 accepts (`newException`, or `instantiable` and `accessible`), and keeps a reason that step 1 gave at the same instruction. In the dialect of M3 it does not run (`world.objects()`), which the gate's golden step confirms.

### Remarks for the builder (no finding)

- **`popGc`, pinned in `Load4`: a refusal where the class loads and links.** `Gc` declares a public static `getClass()Ljava/lang/Class;` (no compiler writes it; HotSpot's check of final overrides skips static methods, and the JVM runs `new Gc`). `loadable`'s `findVirtual(c, "getClass", …)` resolves the static method first and fails, so the `new` is `UNSUPPORTED_INSN:new`. The sound direction, hand-made class files only; a link probe that names no member a class can declare would close it.
- Round 1's remark on `ClassPath.of` (the pinned library by file identity) and round 2's on nestmates stand for M4-T2a or later.

### Gate

`make gate` once on `63fc99a5` with the round-4 set in the tree (2026-10-06, run detached from the session and waited for in the foreground; host load 17 to 20; log `build/review-logs/r4-gate.log`, git-ignored): **FAILED only over budget, 606.9 s of 600**, exit 2, every step that finished `ok`. **`review fixtures: M3-T12` is `ok`** (89.0 s, 16.4 CPU s): the test-literal pin on which the builder's round-4 gate failed holds with the renamed key `m4t1c.classloading.good`. `review fixtures: M4-T1c` is `ok` (23.1 s, 6.1 CPU s, factor 1.00; the four `OPEN` lines do not fail it). Three steps were started on the pool's last slices and cut there (`OVER BUDGET`, not failures): `golden IR and Lean of the fixtures` (4.6 s of a 4.4 s slice), `review fixtures: M4-T16b` and `review fixtures: M4-T1a`. **Each alone, right after, on the same tree: ok** (`bin/achates fixtures golden`: 992 IR documents, 992 manifests and 4,960 Lean modules equal, 6.4 s; `review/M4-T16b/run.sh`: 14 checks ok, 6.3 s; `review/M4-T1a/run.sh`: 30 checks ok, 4.8 s). Not rerun (CLAUDE.md).

| step | result | seconds | cpu |
|---|---|---|---|
| content hash, install, fixtures lint, build, list, keyword check, mutation self-test, check-promise, lake build | ok | 0.0 to 4.6 | 0.0 to 3.9 |
| gradle build | ok | 12.1 | 0.9 |
| golden IR and Lean of the fixtures | OVER BUDGET (alone: ok, 6.4 s) | 4.6 | 1.5 |
| make check-roles | ok | 6.6 | 1.0 |
| review fixtures: M1-S1, M1-T1a, M1-T1d, M1-T2, M1-T6, M2-S1, M2-T1c, M2-T1d, M2-T1e, M2-T2a, M2-T2b, M2-T6a, M3-D2spike, M3-S1, M3-T12, M3-T13a, M3-T18, M3-T1a, M3-T1c, M3-T3a, M3-T3b, M3-T3c, M3-T6, M4-T3a | ok | 0.0 to 133.2 | 0.0 to 60.6 (factor 1.00 to 1.06) |
| review fixtures: M4-T1c | ok | 23.1 | 6.1 |
| review fixtures: M4-T16b, M4-T1a | OVER BUDGET (alone: ok, 6.3 s and 4.8 s) | 11.3, 10.6 | 4.2, 2.7 |
| build of generated code | ok | 94.6 | 40.2 |
| conformance --profile quick | ok | 14.6 | 6.3 |
| determinism check | ok | 213.0 | 84.2 |
| diff --profile quick, fixtures + generated | ok | 32.1 | 16.6 |
| evidence --all | ok | 25.4 | 8.5 |
| coverage rule, licenses | ok | 3.2, 0.9 | 1.4, 0.3 |
| total | FAILED, over budget | 606.9 | |

## Round 5: finding 12 fixed; review requested

A null receiver can reach field resolution without its class having been
loaded by the caller's verifier. The JVM then throws the loading error where
the old model threw NPE; a duplicate field also reached V-CLS-1 and stopped
the tool. Accepted `getfield` and `putfield` owners now pass the same
scratch-loader check as round 4's `new`, before analysis or translation.
Failure produces `UNSUPPORTED_INSN:getfield` or `putfield` at the instruction's
offset and line, with no body and no owner record contributed by that method.
The existing descriptor and access refusal rows keep their precedence.

Builder-trusted, 2026-10-06, scoped by the person's answer of about 07:20:
**finding 12 only**. Main at `e9155353` was merged cleanly first (`df618534`).
**Diff range:** `main...M4-T1c`; this round after that merge is
`df618534..HEAD`. `Refusal.instructionClasses` extends the allocation pass;
`JvmVerifier.loadable`, its scratch loader and its canary are reused without
functional changes. Linking is stricter than the loading that field
resolution needs: the old `getVerifyF` control is also refused, conservatively.
No other review remark is addressed.

**Sections implemented:** PLAN 3.1 (objects), 6.1 (field places and explicit
null checks), 8 (fields); `docs/ir-spec.md` L32, section 7's field refusal row,
and 2.6's class-set contribution from lifted bodies. The L32 text states the
loading/linking condition, its application to null receivers and its
conservative linking requirement. No promise, assumption vocabulary or
same-behavior rule changes.

**Validation:**

- Ten new `NullFieldLoadingTest` cases pass: both instructions with duplicate
  fields, a future version, an invalid superinterface, an owner that loads
  but does not verify, and a valid owner whose initializer is observed in
  both directions. Refusals have exact codes, offsets and lines, valid
  documents and no class records; valid controls retain the JVM's NPE.
- The foreground, **unedited** `tests/fixtures/review/M4-T1c/run.sh .` passes:
  **104 ok, 0 FAIL, 0 OPEN**, 4.845 seconds. `NullField`: four refusals, zero
  class records; `NullFieldDup`: one refusal, zero class records. All earlier
  pins stay equal. The diff of this set from `86a7606c` is empty.
- Exact task acceptance command passes in **322.142 seconds**: lift 411 fast
  tests, structure 304, four deep tests; no failures or errors. Full fast
  integration and CLI install pass in 114.442 seconds. Pre-gate `make t0`
  passes in **25.9 seconds**, with all goldens equal.
  Final `make t0` after the review/status update passes in **15.7 seconds**.
- `make gate` **once**, foreground: **FAILED only over budget, 604.3/600
  seconds**, every completed step passed. Determinism, `M3-T6`, `M3-T3b` and
  `M1-S1` were cut at their remaining slices; `M1-T2` had a zero-second slice.
  The golden step, check-roles, evidence and eighteen review sets were not
  reached (M4-T1c passed separately above). The complete table and list are
  in `docs/notes/lift-m4-field-loading.md`. The budget-only rule counts this
  run; no rerun. The later merge gate must finish every step.

**For the reviewer:** the unchanged tool still classifies `NullField` and
`NullFieldDup` as `OPEN` and has no pins for them. Move them to the round's
findings and pin their refusal documents, retaining all previous pins. Raw
module tests additionally cover `putfield` with duplicate and future owners;
standalone verdict fixtures for those two write shapes are absent.

No builder fixture, golden or governance edit. Review of **round 5** is
requested; the branch reaches main with M4-T2a only and is never
`ops/finish`'d alone.

## Review, round 5

**Reviewer**, 2026-10-06, on `e0187d56` (`git diff df618534..e0187d56 -- frontend/lift docs/ir-spec.md`; `df618534` merges main at `e9155353` and changes no trusted code), in the scope the person set after round 4: **the fix of finding 12**. Read against the amended L32 (*The class must load*), section 7's row of `getfield` and `putfield`, L12's "The verifier comes first", L31, 2.6 (the class set), JVMS §4.5, §4.6, §5.3.5, §5.4.3.1, §5.4.3.2 and §6.5 (`getfield`, `putfield`). **Status: approved (round 5)** for the fix of finding 12. One new finding, **13, outside the round's scope**, is filed as two `OPEN FINDING` lines (below), for the person to route. `tests/fixtures/review/M4-T1c/run.sh`: **120 `ok`, 0 `FAIL`, 2 `OPEN`** (about 6 CPU s alone; `want=120`).

**The property.** In the dialect of M4, a `getfield` or `putfield` that the lifter accepts names an `owner` that the pinned JVM loads when it resolves the field, which it does before it tests the receiver; when the JVM cannot (a load error of the owner, of its superclass or of a superinterface), the method is refused with `UNSUPPORTED_INSN:getfield` or `:putfield` at the instruction, contributes no class record, and is never lifted and never a failure of the tool (a class that declares a field twice included). R1 to R5 read it as in round 1.

### The fix of finding 12 (holds)

- **Round 4's sets** (`NullField`, `NullFieldDup`; four `OPEN FINDING` lines in round 4, `FAIL FINDING` lines once routed): `getImplF`, `putImplF`, `getFutureF` and `getDupF` are refused at offset 1 or 2 with `UNSUPPORTED_INSN:getfield` / `:putfield`, both documents valid with no class record (`DupF` no longer reaches the validator). The control `getVerifyF` is refused too: L32 asks the owner to link as well as load, which the text calls conservative (the JVM throws `NullPointerException`; a refusal is the sound direction). Pinned: `expected/assembler/{NullField,NullFieldDup}.ir.json`.
- **New shapes** (pinned: `expected/assembler/{NullField5,NullPutDup,NullSuperDup,NullCirc}.ir.json`): a `putfield` of a 66.0 class (`putFutureF5`) and of a class that declares its field twice (`putDupF5`, its own set: the builder's request named these two as absent); an inherited field named through an owner that does not load (`getSubFut`: `x` is declared in `BaseF5`, which loads); an owner whose superclass does not load (`getSubOfFut`, 66.0; `getSubOfDup`, a superclass with a field declared twice, its own set, which before the fix reached the validator through rule 2) or whose superinterface does not (`getImplFut`); an interface that declares an instance field (`getItfInst`: an object class to the lifter, `ClassFormatError` to the JVM, JVMS §4.5); the field instruction in a static callee (`inner5`, and `outer5` with `UNKNOWN_EXTERNAL`), in a constructor callee (`CtorF5.<init>`, and `makeCtor5` with `UNKNOWN_EXTERNAL`) and in an instance method as an entry (`VirtF5.m`); one class at a `new` and at a `getfield` (`TwiceF`); a superclass cycle (`NullCirc`: `ClassCircularityError`; the lifter's walks end, and step 1 refused these before the fix too). Each ends on the JVM with its error and is refused with the code and offset that L32 gives, with no record of the owner, of its superclass or of the class declaring the field. Controls lifted with the JVM's outcome: `getGood5`, `putGood5`, `getPkg5` (a class that is not public, in the caller's package: the private lookup in `loadable`), `makeGetGood5` (returns 0), `getClinit5` (`ClinitF5`'s `<clinit>` sets a property and throws; the JVM's `getfield` of a `null` does not initialize, and the tool checks that the property is unset after the JVM run and the lift).
- **Power.** With the lifter before the fix (`df618534`'s `Refusal.java`, `Lifter.java` and `JvmVerifier.java` compiled over the install's jars and put first on the class path; scratch under `build/r5/`), the set gives **fourteen `FAIL FINDING` lines**: round 4's four and ten of round 5 (`putFutureF5`, `getSubFut`, `getSubOfFut`, `getImplFut`, `getItfInst`, `getTwiceF`, `outer5` and `makeCtor5` lifted where the JVM ends each with an `Error`, R2; `putDupF5` and `getSubOfDup` stopping the tool at V-CLS-1, R1). With the branch, none.
- **Text.** L32's new bullet and section 7's row say what `Refusal.instructionClasses` does: only for an instruction that the descriptor and access rows accept (the row's reasons keep their precedence; `fieldRows` is the same function step 1 calls), in L12's scratch loader with the check of L31, before the analysis, for every method of the run, and with no record of a refused method's owner. Its sentence "resolution itself only needs loading" is JVMS §5.4.3.1 and §5.4.3.2, and `getVerifyF` shows it on HotSpot.

### Finding 13, outside the round's scope (open: two `OPEN FINDING` lines)

13. **A class whose record would name one field twice reaches the class set, and the validator stops the tool, where the JVM does not load the class or loads it** (`tools/Review1c.java`, `dupNames5`: the sets `TypeDup` and `TwoX`). The fix of findings 11 and 12 refuses the instructions at which the JVM loads such a class, so no record is written there; 2.6 still asks for a record by other routes, and the lifter writes it with the name twice (V-CLS-1: "in `fields` no `name` is twice"), so the document is invalid, "a bug of the lifter", R1. `TypeDup`: `RefOwner` (which loads) has a field `d` of type `DupT`, and `DupT` declares `x:I` twice; `getTypeDup` reads `d` of a `null`, so the JVM throws `NullPointerException` and never loads `DupT` (field resolution loads the owner, not the field's type); rule 3 of 2.6 puts `DupT` in the set. `TwoX`: `TwoXC` declares `x:I` and `x:J`, which JVMS §4.6 allows (no two fields with the same name *and* descriptor; obfuscators write such classes) and HotSpot loads, links and runs (`makeTwoX` returns 0), so `loadable` lets its `new` through; its record names `x` twice, and the place `field` (3.1) names a field by class and name only, so the IR has no way to tell the two apart. The text is silent: 2.6's *A class that cannot be written* does not list a field name twice, and rules 1 and 3 (and 4, for a subclass) then demand the record. **What the fixture takes:** no failure of the tool; for example, such a class cannot be written (2.6), so the methods that need it are refused by the rows section 7 already has for such a class (`UNSUPPORTED_INSN:new` for `makeTwoX`, `UNSUPPORTED_TYPE:Lreview/DupT;` for `getTypeDup`). **For the person:** route it to a round 6 of this review or to M4-T2a's step 1, before M4-T2a makes the dialect of M4 the default. Then the two sets move from `OPEN` to `FINDINGS` in the tool, and are pinned when it is fixed. `run.sh` reports the `OPEN` lines and does not fail on them.

### What was tried that did not break the fix

- **Initialization.** `ClinitF5` (above); `loadable` is round 4's, unchanged but for its comment.
- **Resolution order.** `World.resolveField` reads the owner, its superinterfaces, then its superclass, with a visited set (`NullCirc` ends); the declaring class is a superclass or superinterface of the owner, so a load of the owner loads it too (§5.3.5), and the check on the owner covers it (`getSubOfFut`, `getSubOfDup`).
- **Order against the verifier.** `instructionClasses` runs before `require`; a failed `loadable` leaves a class loaded and unlinked or not loaded in the scratch loader, which a later `require` of another class links or loads as it would have (round 4's `Twice` and `TwiceV`, here `TwiceF`).

### Remarks for the builder (no finding)

- **`untaken`, pinned in `NullField5`:** a field instruction of a class that does not load, on a branch the run does not take, refuses the method where the JVM returns 1. L32 asks it of every accepted field instruction; the sound direction.
- **A field of the method's own class, in a class that does not verify** (scratch probe, `build/r5/probe`, not a fixture): `SelfBad.get` reads `x` of a `null` of `SelfBad`, and `SelfBad.m` does not verify. Before the fix the tool failed on `SelfBad` (L12); now `get` is `UNSUPPORTED_INSN:getfield`, since `loadable` links `SelfBad` before `require` would. L12 allows it ("a method that this section refuses is refused, with its reasons, whether or not its class verifies"); the same `get` without the field read is still the failure of the tool.
- Round 4's remark on `popGc` (a static `getClass()` refuses a class that links) holds for field owners too; round 1's on `ClassPath.of` and round 2's on nestmates stand for M4-T2a or later.

### Gate

`make gate` once on `e0187d56` with the round-5 set in the tree (2026-10-06, run detached from the session and waited for in the foreground; host load about 1.5 at the start; log `build/review-logs/r5-gate.log`, git-ignored): **ok, 369.2 s of 600**, exit 0, every step `ok`. The probe's factor was 1.00 to 1.02 throughout. Twenty-six review sets were memoized (passed before on this tree's key): twenty-four in the pool and the two timed sets, `M1-T4b` and `M3-T2`.

| step | result | seconds | cpu |
|---|---|---|---|
| content hash, install, fixtures lint, build, list, keyword check, check-promise, lake build | ok | 0.0 to 4.6 | 0.0 to 5.4 |
| mutation runner self-test | ok | 12.5 | 11.8 |
| gradle build | ok | 20.2 | 1.0 |
| golden IR and Lean of the fixtures | ok | 6.4 | 3.0 |
| make check-roles | ok | 4.5 | 1.1 |
| review fixtures: M1-S1, M1-T2, M2-S1, M2-T1c, M2-T6a, M3-D2spike, M3-S1, M3-T12, M3-T18, M3-T1c, M3-T3b, M3-T3c, M3-T6, M4-T16b, M4-T1a, M4-T3a | ok | 0.2 to 112.8 | 0.0 to 37.3 (factor 1.00) |
| review fixtures: M4-T1c | ok | 19.1 | 6.0 |
| review fixtures: the other twenty-four sets of the pool, and the timed `M1-T4b` and `M3-T2` | ok (memoized) | 0.0 | |
| build of generated code | ok | 55.2 | 21.3 |
| conformance --profile quick | ok | 18.3 | 6.2 |
| determinism check | ok | 171.6 | 83.2 |
| diff --profile quick, fixtures + generated | ok | 24.1 | 10.4 |
| evidence --all | ok | 16.8 | 8.6 |
| coverage rule, licenses | ok | 9.4, 2.3 | 4.3, 1.1 |
| total | ok | 369.2 | |

## Set change (M5-T1d reviewer step, 2026-10-09): the static reads of `Statics` and `FieldRules`

L38 (M5-T1d) reads the seven `getstatic` of `Statics#writes`, `#viaCast`, `#notDerived` and `FieldRules#viaStatic` as `MUTABLE_STATIC`: the
fields of `S` and `FieldRules.count` are static and not final (L38.2's first clause; the reviewer's reading `review/M1-S1/tools/Statics5.java`
gives the same). The pins `expected/{javac,ecj}/{Statics,FieldRules}.ir.json` carry those rows (the goldens the builder regenerated, byte for
byte); the headers of `writes` and `viaCast` say `MUTABLE_STATIC, STATIC_ARRAY_WRITE` with their `static-write` witness. The headers of
`notDerived` and `viaStatic` keep `UNSUPPORTED_INSN:getstatic` and `evidence: none`: fixture-format 6.1 gives `MUTABLE_STATIC` the kind
`static-write`, which a method that only reads a static cannot show, and lint refuses `none` for the code (`docs/reviews/M5-T1d.md`, D3:
"Needs a human"). The line counts above the classes are unchanged (the goldens pin the lines). 126 ok.
