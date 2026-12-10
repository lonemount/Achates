# M5-F3b-f3: the catch census and the deep keys (architect, 2026-10-11)

The evidence for decision "M5-F3b-f3". Read on branch `M5-F3b-f2` at `b8e37961`. Every trusted tree there is `verified/trusted.toml`'s (`7e38beba`, checked with the line in section 4). No probe ran except `javap` on the pinned ASM jar (section 3).

## 1. The search

Every `catch` clause of the five Java components, by the source's own text, then each clause read in its method:

```
for c in ir lift structure own emit; do grep -rn --include=*.java -E 'catch\s*\(' frontend/$c/src/main; done
grep -rn --include=*.java -E 'catch\s*$' frontend/{ir,lift,structure,own,emit}/src/main      # no catch split over lines: none
grep -rn --include=*.java -E 'new Thread\(|UncaughtExceptionHandler|exceptionally|ExecutionException' frontend/{ir,lift,structure,own,emit}/src/main   # throwables handed across threads
grep -rn --include=*.java -E 'throw new (IllegalStateException|IllegalArgumentException|AssertionError|UnsupportedOperationException|IndexOutOfBoundsException|RuntimeException)' frontend/{lift,structure}/src/main   # deliberate unchecked throws inside a wrapper's scope
```

Counts: ir 7 clauses, lift 37, structure 5, own 7, emit 9. The four failure types are checked and final: `LiftFailure`, `StructureFailure`, `OwnException`, `EmitException` (and `IrException`, `EntryException`). Two private unchecked types carry a decision or a failure: `MethodAnalysis.LimitException` (own) and `TypeAnalysis.WorldFailure` (lift). `structure` has no deliberate unchecked throw. `lift` has eight: `ClassFiles` 234 (`malformed`, the CF checks), `Code` 303 (an `IndexOutOfBoundsException` that is a check: "attribute of length … runs past the end of the class file"), `ConstantExtraction` 59 (the measurement's test of its value), and five assertions of the tool's own state (`ExtractedConstants` 140, `Refusal` 58, `JvmVerifier` 320, `ClassPath` 72, `Closure` 66 and 109).

## 2. The census

Class K: a catch that turns a throwable no rule of the texts decided into a failure of the four types, a refusal, or a value that becomes one. "Decided" and "crash form" are defined in the decision, item 2. Line numbers are at `7e38beba`.

| # | site | what the catch receives | decided form | crash form |
|---|---|---|---|---|
| **lift** | | | | |
| L1 | `ClassFiles.reader` 21 | `RuntimeException`: the CF1 to CF4 and structure checks (`malformed`), ASM's `ClassReader` | the checks, by a private type of their own (`Malformed`, a subclass of `IllegalArgumentException`) | every other throwable, ASM's included |
| L2 | `ClassFiles.parse` 32 | `RuntimeException` of ASM's `accept` | none | all |
| L3 | `Code.read` 99 | `IndexOutOfBoundsException` | `Code` 303's check, and a read that can pass the end of bytes CF1 to CF4 accepted, each by an explicit test with a type of its own and today's message | every other one |
| L4 to L6 | `Lifter` 268, 378, 497 | `RuntimeException \| StackOverflowError` (steps 1 and 2; step 3; M1's lift) | none (a check inside throws `LiftFailure` and passes through) | all |
| L7 | `Lifter.validate` 521 | the IR writer's or validator's throwable | the validator's errors (no catch: unchanged) | the throwable |
| L8 | `Lifter.culprit` 541 | a throwable while checking one method alone | none | the failure built with the id it picked |
| L9 | `TypeRows` 161 | `AnalyzerException \| RuntimeException \| AssertionError` of `Frame.execute` | `AnalyzerException` (the tool's interpreter throws it; `Frame.execute` does not wrap) | the rest |
| L10 | `TypeAnalysis.analyze` 314 | the same, from `Analyzer.analyze` | an `AnalyzerException` whose cause chain holds only `AnalyzerException`s; a `WorldFailure` gives its `LiftFailure` unchanged | any other throwable in the chain (ASM wraps the interpreter's `RuntimeException`s, section 3) |
| L11 | `ConstantExtraction.requireMeasurements` 68, 76 | `Throwable` of the measurement; `problem != null` | line 59's test on the value; the JVM's `LinkageError` defining or linking the generated class; a problem string that a test decided | any other caught throwable, a VM error, an interruption |
| L12 | `ConstantExtraction.thread` 121, 128, 131; `vmFailure` | the worker's `Throwable`; `InterruptedException`; `VirtualMachineError` | (handed to L11 or L13) | interruption and VM error, as today |
| L13 | `ConstantExtraction.read` 99 | the worker's throwable → `CLINIT_SIDE_EFFECT` for the batch | **by where it is thrown** (amended at round 1's F1, section 7): every throwable that leaves one of the five JDK calls on D, whatever its type: `OnlyD.define()` (one `defineClass`), `Class.forName(D, true, loader)`, `privateLookupIn`, `findStaticGetter`, the getter's `invoke`, each alone in its try. A `SecurityException` for a name in `java.*` is one | a VM error anywhere in the chain; every throwable of the tool's code around the five calls (the loader's construction, the caller's lookup, the getter's type, the list, `ConstantValues.walk`): a tool failure, never the refusal |
| L14 | `Refusal.classReason` 472 | `VirtualMachineError` | none | all |
| L15 | `JvmVerifier.link` 130, `execute` 186 and 194, `fail` 160 | `Throwable` of a link | G5's two answers (`LINKED`, `NOT_LINKED`); `CHOICE` at L12 (165, a test) | `TOOL` (a VM error, an answer outside G5's form, the tool's own throwable); a `MeasurementFailure` by its problem's origin; G5's list is complete for every JDK answer about T (section 7) |
| L16 | `JvmVerifier.measureLinkName` 252 | `Throwable` of G0's fourth check | `ClassFormatError` without a VM error (passes); no throwable (the premise fails) | any other throwable |
| L17 | `JvmVerifier.Self.problem` 333 | `Throwable` of G0's measurement | the problems `measure()` returns | the caught throwable |
| L18 | `ClassPath` 125 (`moduleDescriptor`) | `LiftFailure \| RuntimeException` → `IOException`, which `World` 103 makes "the class path cannot be read" | a decided `LiftFailure`: the `IOException`, as today | an internal `LiftFailure` or a `RuntimeException`: leaves the lifter as the crash form with today's message, never as that `IOException` |
| L19 | `ConstantGrammar.permits` 50 | `LiftFailure \| RuntimeException` → `false` (refuses the reads) | a decided `LiftFailure`: `false` | an internal one: rethrown; a `RuntimeException`: the crash form |
| L20 | `Refusal.textBlocks` 233 | `LiftFailure` → `null` | decided: `null` | internal: rethrown |
| L21 | `World.jdkFile` 274 | `IOException \| LiftFailure` → no answer (CF3) | `IOException`, a decided `LiftFailure` | internal: rethrown |
| **structure** | | | | |
| S1 | `Structurer.structure` 87 | `RuntimeException \| StackOverflowError` | none (the checks throw `StructureFailure`) | all |
| S2 | `Structurer.onLargeStack` 100 → 123 to 133; 115 | the worker's throwable; `InterruptedException` | a `StructureFailure` from the worker, as it is | `RuntimeException`, `StackOverflowError`, another checked throwable, the interruption; an `Error` is rethrown as today |
| S3 | `Structurer.validate` 143 | the IR writer's or validator's throwable | the validator's errors | the throwable |
| **own** | | | | |
| O1 | `OwnChecker.onBigStack` 364 | `StackOverflowError` → "nests … more deeply than the checker follows" | none: no text bounds it (the limits of `docs/ownership.md` section 1 are `LimitException`, 146) | all |
| O2 | `OwnChecker.onBigStack` 383 | `InterruptedException` | none | all |
| **emit** | | | | |
| E1 | `LeanEmitter.onBigStack` 228 | `StackOverflowError` → "nests or chains more deeply than the emitter follows" | none | all |
| E2 | `LeanEmitter` 125, 127 | `IrException`, `OwnException` → `EmitException` | `IrException`, a decided `OwnException` | an internal `OwnException`: the `EmitException`'s crash form |

Kept as they are, each read:
- **Preserve the object:** `Exceptions` 151 and 199 (stored, rethrown as the same object), `TypeAnalysis` 169 (`WorldFailure`, unwrapped at L10).
- **Decided into unchecked, the conservative way:** `Refusal` 57 and `JvmVerifier` 318 (a `LiftFailure` into `IllegalStateException`, which L4 to L6 or L15's `TOOL` then give the crash form), `ObjectTypes` 73 (an `EmitException` into `IllegalArgumentException`, unwrapped), `OwnChecker` 343, `FunctionNames` 58, `LeanNames` 95 (a checked exception into `IllegalStateException`).
- **Rethrown unwrapped:** `OwnChecker` 366 and `LeanEmitter` 230 (a `RuntimeException` or an `Error` as it is), `LeanEmitter` 247 (an interruption into `IllegalStateException`). The CLI writes them as `internal-error` (decision "M5-F3b-guards", R2).
- **Decided by a type of the component's own or a closed form:** `OwnChecker` 146 (`LimitException`); the IR's seven (`SyntaxException`; the JDK decoder's `CharacterCodingException`; Jackson's `JsonProcessingException` and `IOException` on a string; one `new BigInteger(s)`'s `NumberFormatException`, twice).
- **Decides nothing about a method:** `Lifter` 541 is L8; `Structurer` 109, `OwnChecker` 375, `LeanEmitter` 239 (no thread of that stack: run on the caller's); `ClassPath` 88 (unwraps an `UncheckedIOException`); `Emitted` 57 (a file that exists).
- **Checked I/O of the class path:** `World` 103, 204, 230. An `IOException` is no unexpected exception of the code. M5-mutdeep-f2's form (round 6, item 4 (c)) makes an `IOException` in a failure's cause chain the machine's in the CLI.
- **A crash turned into a value on the acceptance path, no failure and no refusal** (a finding, not f3's class): `Exceptions` 89 (`ran = false` skips the stack-entry check), `Statics.writes` 56 (an empty list), `ClassPath.pinnedKotlinStdlib` 181 (no pinned library: every element analysed). A tool bug there can change a verdict silently, which the oracles then read.

Per component: **ir** has no site of K. **lift** has L1 to L21. **structure** has S1 to S3. **own** has O1 and O2. **emit** has E1 and E2. The Lean runtime and the JDK models throw nothing. `frontend/kotlin` does not exist.

## 3. ASM's `Analyzer` (the pinned 9.10.1)

`javap -c -p -classpath frontend/cli/build/install/achates/lib/asm-analysis-9.10.1.jar org.objectweb.asm.tree.analysis.Analyzer`, method `analyze`:
- exception table `229 249 252 RuntimeException`: `computeInitialFrame`, the first `merge` and `init`. The handler throws `new AnalyzerException(insn 0, "…" + e.getMessage(), e)`.
- `334 1304 1307 AnalyzerException` and `334 1304 1334 RuntimeException`: the main loop. The first rewraps an interpreter's `AnalyzerException` with it as the cause; the second wraps a `RuntimeException` with it as the cause.
- No handler for `Error`.

So an `AnalyzerException` from `Analyzer.analyze` has a non-`AnalyzerException` in its chain exactly when a `RuntimeException` was thrown inside the analysis. ASM's `Frame` checks its bounds by `IndexOutOfBoundsException` ("Insufficient maximum stack size"), which this rule reads as a crash. L10 runs where the JVM has verified the class or will fail it (ir-spec, L12): a failure of the tool either way. Only `internal()` differs, the conservative way.

## 4. What the deep tier's keys hold

- **The differential** (`frontend/diff/.../Diff.java`, key `diff-result/5`): `tool` is `Hashes.code(Diff, Verdict, ValueCodec, JvmRunner, HeapMonitor, InputGenerator)`, the jars of `frontend/diff`, `value`, `jvmrun` and `verify` by their entries. Then the method, the manifest's writes, the shape, the class path's hash, the unit's emitted Lean package, the runtime, the Lean and JDK ids, profile, seed, limits, pins, the input bounds, and the generated inputs of object parameters. **No byte of `frontend/lift`, `structure`, `own` or `emit` is in it.** They reach it only through the emitted text and the manifest.
- **Conformance** (`frontend/conformance/.../Hashes.java`): the case, the runtime (`RuntimeKey`), the runner's `.lean` files, and the harness's code. No trusted Java component.
- **The extraction memo** (`frontend/cli/.../ExtractionMemo.codeHash`) holds the pipeline's code. A change of a trusted component recomputes the extractions. A change that writes the same documents moves none of the keys above.
- **The affected route** (`frontend/affected/.../Affected.java`, `GENERATION`): any change under `frontend/lift/`, `structure/`, `ir/`, `own/` or `emit/` affects every generated method. A fixture's method is affected only if its Lean differs from the golden. So `AFFECTED=1 make deep` after such a change runs `deep_generated_affected` true: the generator at scale, 9,999 programs from a fresh seed, with nothing to reuse (about 7 h 45 min at M4-genrun2). Its other steps are the gate portion (`GATE_FRESH=1`), the deep tests of the affected modules and the near-miss suite.
- The check that every trusted tree is the tag's:

  ```
  awk -F'"' '/^path = /{p=$2} /^tree = /{print p, $2}' verified/trusted.toml | while read -r p t; do [ "$(git rev-parse "HEAD:$p")" = "$t" ] || echo "moved: $p"; done
  ```

## 5. The CLI's readers of the four types (for step 1r-b; `main` at `dd54dd5c`)

```
git grep -n -E 'catch \(.*(LiftFailure|StructureFailure|OwnException|EmitException)' main -- frontend/cli/src/main
```

`CheckCommand` 66, `DiffUnits` 482, `ExtractCommand` 92, `GoldenIr` 216, 219 and 222, `LeanCommand` 112, `Manifests` 104, `PackagePlan` 206, `Scanner` 283, 302, 325 and 336. `Scanner` 369 constructs a decided `LiftFailure` (its own check of a document). No other untrusted code constructs one of the four.

The `java-patch` files that touch a file f3 is likely to change: `lift-cf1-*`, `lift-cf2-*`, `lift-cf3-checks-used-classes-only`, `lift-cf4-*` (`ClassFiles`, `World`), `lift-const-d4-all-fields-not-fixed` (`Lifter` 264 to 291, the wrapper at 268), `lift-const-d4-loader-defines-classpath` and `lift-const-d4-loader-reused` (`ConstantExtraction` 41 to 130).

## 6. The value sites (decision "M5-F3b-f3, the value sites")

Read at `429fc922` on branch `M5-F3b-f2` (the trusted trees are `7e38beba`'s, line numbers too). No probe. Each of the 65 clauses of section 1 was read again for one question: does a throwable that no rule decided become a **value** that an analysis, a check or the emitter then reads, rather than a failure or a refusal? Where it does, the value, its reader and its lean:

| # | site | value | who reads it | leans |
|---|---|---|---|---|
| V1 | `Exceptions.rows` 89 | `ran = false`; the rest of the block is not walked | `rows`: the end-of-block check (an exception entry on the stack where a block ends, `UNSUPPORTED_INSN`, L35) and the L35 rows of the later instructions. Then `TypeRows` 127 → `Lifter` 299: a method with no reason goes on to L12 (303) and a body | accepting |
| V2 | `Statics.writes` 56 | an empty list | `Refusal.staticArrayWrites` 443, from `Refusal` 115 (step 1, `Subset.BLOCKS`, the world of objects; the M1 path does not run it): no `STATIC_ARRAY_WRITE` (L38) | accepting |
| V3 | `ClassPath.pinnedKotlinStdlib` 181 | `Optional.empty()` | `ClassPath.of` 54: no element is a platform element. Then `World.adopt` and `classFile` give the library's classes `Origin.ANALYSED`, and `World.platform` 295 is false: under 7.1's "The platform" a library method becomes a callee of R with a record; L34 step 3 (`Dispatch` 61) gives its resolution a model; L29 (`Calls` 69) no longer makes `Intrinsics` a `check.nonnull`. Also the CLI's `GoldenIr` 603 | accepting: the library's code read and modeled, which no promise text covers (`docs/promise/assumptions.md` section 5) |
| L19 | `ConstantGrammar.permits` 50 | `false` | the reads of D's constants are refused | refusing (f3's K) |
| L20 | `Refusal.textBlocks` 233 | `null` | `Refusal` 105: no `ldc` is a text entry (L29), so `UNSUPPORTED_INSN:ldc` | refusing (f3's K) |
| L21 | `World.jdkFile` 274 | no class file of the image | the questions about its supers and fields go unanswered | refusing (f3's K) |
| — | `IrValidator` 1734, 1748 | `false` | the validator's JDK mask and range rows: the call is not admitted, so the document is invalid | refusing; decided (one `BigInteger` parse) |
| — | `Structurer` 109, `OwnChecker` 375, `LeanEmitter` 239 | `started = false` | the same job runs on the caller's stack | neither: the same result, or a `StackOverflowError`, which S1, O1 or E1 make the crash form |
| — | `Emitted` 57 | the user's file is kept | no check: the external template is the user's | neither; decided (the exact type of `CREATE_NEW`'s answer) |
| — | `Exceptions` 151, 199; `TypeAnalysis` 169 | `false` or a plain tag, until the same failure is rethrown | — | neither (preserved) |
| — | `Lifter.culprit` 541 (L8); `JvmVerifier`'s `TOOL` results and problems (L15 to L17); `ConstantExtraction`'s `thrown` and `problem` (L11 to L13) | an id, an outcome, a string | each always becomes a failure or a refusal | f3's K |

Every other clause gives a failure, a preserved object, or nothing about a method. `ClassPath` 125 (L18) gives an `IOException` that `World` 103 turns into a failure, so it is no value. **So the class has three members: V1, V2 and V3.** All three lean toward accepting.

Facts that the decision's forms rest on:
- **V1.** `Exceptions.rows` is reached only from `TypeRows` 127, and `TypeRows.reasons` only from `Lifter` 299. That is after `TypeAnalysis.analyze` and `crossCheck` have completed on the same method (297 and 298). The walk runs ASM's same `Frame.execute` from each block's entry frame of that analysis, with the same sizes, `mn.maxStack` and `mn.maxLocals`. Its interpreter calls `BasicInterpreter` with `INT_VALUE`, and the analysis's `Verifier` extends that interpreter. So no throw of ASM's frame or interpreter there can be one that the analysis did not already meet, and no rule decides a throwable of the walk.
- **V2.** `docs/ir-spec.md`, section 6, the paragraph before L12 (line 598): L38's flow runs "at step 1, on every method that has a `getstatic`, whether or not the method is refused", and "what it gives on code that does not verify are M5-T2-f1's, not changed here". M5-T2-f1's J6 (`plan/M5-tasks.md`) moves the flow to step 3, "after the analysis and its check": "a failure there is a disagreement of two readings of the same bytes", and "a method that a reason of step 1 or 2 refuses no longer lists `STATIC_ARRAY_WRITE`. No verdict moves". On code that does not verify, ASM's bound checks (`Frame.push`, `pop`, `setLocal`) throw `IndexOutOfBoundsException`, wrapped by `Analyzer` (section 3). By f3's rule that type takes the crash form. At step 1, the crash form would turn a refused method with a `getstatic` and a bad `max_stack` into a failure of the whole extraction (`Lifter` 268 ends the run). `verifier.require` (`Lifter` 303) runs before any method gets a body or a shape on the path where the flow ran.
- **V3.** Every JVM that runs the lifter carries the pin. The CLI's install has `lib/kotlin-stdlib-2.4.20.jar`. The modules whose code or tests lift (`lift`, `structure`, `emit`, `cli`) have `frontend:fixture` or `frontend:cli` on their test runtime, by their build files, and `frontend:fixture` holds `libs.kotlin.stdlib`, the version `gradle/libs.versions.toml` pins. `ClassPath.of` declares `IOException`, which `World` and the CLI read as "the class path cannot be read". `GoldenIr` 603 (untrusted) calls `pinnedKotlinStdlib()` and reads its `Optional`.
- **Inputs on record that could reach a site.** `tests/fixtures/regression` and `corpora` do not exist. The fixtures, the review sets and the evidence's stored results are the gate's.

## 7. Round 1's F1: the JDK's answer by where it is thrown (decision "M5-F3b-f3, round 1's F1")

Read on 2026-10-12 at `M5-F3b-f3` `c9a88d42` and at `main` `dd54dd5c`, whose lift tree is `7e38beba`'s. The JDK's behaviour comes from JDK 21's javadoc of each call, and from HotSpot where named. One probe, which took seconds (end of section).

**The class.** It holds the sites of K decided by "an answer of the JVM's or the JDK's API that a text names" (decision "M5-F3b-f3", item 2 (c)). F1 is the first member found. At L13 the branch names L38.4's answers by type, and `defineClass` answers a name in `java.*` with a bare `SecurityException` that the list does not have. Section 2 has five such sites:

| site | the JDK calls | their subject |
|---|---|---|
| L13 | D defined, linked and initialized (`Class.forName(D, true, OnlyD)`), then read (`privateLookupIn`, `findStaticGetter`, `invoke`) | D, the code's class |
| L15 | Link(T): `Class.forName(T, false, Scratch)`, then `findStatic(T, "achates;link", ()V)` | T, the code's class |
| L11 | the constants' measurement: `MaximumFrame` defined, linked, initialized and read | a class the tool generates |
| L16 | G0's fourth check: `defineClass` of `ForbiddenName` | the tool's canary |
| L17 | G0's measurement: Link(T) of `Broken` and `Sound` | the tool's canaries |

These are outside the class:
- the IR's `BigInteger` parse, a closed form and no site of K;
- `Emitted` 57, which decides nothing about a method;
- the checked `IOException`s of L18, L21 and `World` 103, 204 and 230. They come from reads of files, and the compiler confines a checked exception to the calls that declare it.

**What a call on the code's class can throw** (JDK 21):
- **`ClassLoader.defineClass(String, byte[], int, int)`.**
  - `ClassFormatError`, and its subclass `UnsupportedClassVersionError`.
  - `NoClassDefFoundError`: the name is not the bytes' own, or is not a binary name.
  - `SecurityException`: a name in `java.*` defined by any loader but the platform's (`preDefineClass`); or signers that differ from those of the package's other classes.
  - `IndexOutOfBoundsException`: an offset or length outside the array.
  - The VM's resolution of the supertypes adds `NoClassDefFoundError`, `ClassCircularityError` and `IncompatibleClassChangeError`.
- **`Class.forName(String, boolean, ClassLoader)`.** `LinkageError`, `ExceptionInInitializerError`, `ClassNotFoundException`, and whatever the loader's `loadClass` throws, unchanged. With `initialize` true, D's initializer's own `Error`s come out bare: JVMS 5.5, step 11 wraps every other throwable in an `ExceptionInInitializerError`.
- **`MethodHandles.privateLookupIn`.** `IllegalAccessException`; `IllegalArgumentException` for a primitive or array class; `SecurityException` under a security manager; `NullPointerException`.
- **`Lookup.findStaticGetter` and `Lookup.findStatic`.** `NoSuchFieldException` or `NoSuchMethodException`, and `IllegalAccessException`, each with the resolution's `LinkageError` as cause; `SecurityException` under a security manager; `NullPointerException`.
- **`MethodHandle.invoke` of a static getter.** Whatever initializing the field's class throws. D is already initialized and declares the field itself (`ExtractedConstants` 41 and 85), so only a VM error is left.

A list of types holds until someone reads one more path; F1's `SecurityException` was in the javadoc all along. So L13's rule is by where the throwable is thrown, not by its type.

**The rule at L13.**
- **The answer.** A throwable is L38.4's answer exactly when it leaves one of five calls on D, whatever its type:
  - `loader.define()`, the loader's one method, whose body is the single call `defineClass(binary, bytes, 0, bytes.length)`;
  - `Class.forName(binary, true, loader)`;
  - `MethodHandles.privateLookupIn(c, caller)`;
  - `lookup.findStaticGetter(c, name, type)`;
  - `getter.invoke()`.
- **The where.** Each call stands alone in its try: one statement, that one call, and every operand a local name or a literal. Each operand is made, and checked non-null, before the try.
- **VM errors.** A VM error anywhere in the chain, or among the suppressed, is the crash form first, as on main.
- **The rest.** Everything else in the worker is the tool's code. Its throwable reaches the worker's end unrecorded and gives the crash form.
- **D's loader changes shape.**
  - On main and on the branch, `OnlyD` overrides `loadClass` and defines D inside `forName`, so the tool's code runs inside the classified call.
  - Now it overrides nothing. D is defined by its own call, before the load. `forName` then runs the JDK's own `loadClass`, which finds D defined. For every other name it asks the platform parent, and otherwise answers `ClassNotFoundException`, as L38.4 says.
  - The same JDK methods run with the same arguments, in the same order, so every input gives main's outcome.

**Why it is sound.**
- **A crash of the tool is never a refusal with a reason code.** A throwable is recorded only when it leaves one of the five calls, and none of them runs the tool's code:
  - their operands are made before the try;
  - D's loader overrides nothing;
  - D's initializer reaches no class of the tool's. L38.3's grammar admits no invoke and only D's own fields, and D extends `Object` with no interfaces (`ExtractedConstants` 55).
  
  A VM error, which can arise anywhere, is the crash form wherever it arises.
- **A JDK refusal of the code's class is never a crash.** Every throwable of the five calls is the answer, whatever its type, so no list has to be complete.
- **Main's outcome stays unless it was the tool's crash.**
  - Main refused (`CLINIT_SIDE_EFFECT`) on every throwable of the worker that has no VM error in it. The rule refuses on every such throwable of the five calls.
  - The crash form goes only to the tool's code around them: the loader's construction, `MethodHandles.lookup()`, the getter's type, the list of values, and `ConstantValues.walk`.
  - The getter's type comes from a 2.7 descriptor (`ConstantGrammar.type`: a primitive or a primitive array). It names no class and loads nothing (L38.4's second paragraph).
  - The inputs of that code are the tool's own values, so no input of the code reaches a JDK answer through it.
- **The census test checks the where (R7).** A line whose form is `answer <call>` names its one call. The test, with the JDK's parser, fails in two cases:
  - that catch's try block is not one statement whose only method call is the named one, with names and literals for operands;
  - `OnlyD` declares anything besides its fields, its constructor and `define`, or `define`'s body is not that one `defineClass` call.

**The other sites of the class, read on main.**
- **L15, Link(T), cannot be cut by where.**
  - Scratch is the tool's loader (G2, G4). It runs inside the load and inside the link's verification, and by design it answers in the JDK's own types:
    - `ClassNotFoundException`: not one of the run's classes, or W exceeded at T;
    - `NoClassDefFoundError`: W exceeded at a supertype;
    - `ClassCircularityError`: P's cycle check;
    - `IllegalStateException` over a reader failure, its crash.
  - So G5's form stays, and its list is complete:
    - load: `ClassNotFoundException` or a `LinkageError` gives NOT_LINKED. The JDK's come from `forName`, `defineClass` and the VM's resolution of supertypes; Scratch's come from its tests;
    - link: `NoSuchMethodException` over `NoSuchMethodError` gives LINKED, and `IllegalAccessException` over a `LinkageError` gives NOT_LINKED (decision "M5-T1-f1, G5's form by class");
    - every other end gives TOOL.
  - The JDK's documented ends outside that list are reachable on no input:
    - `defineClass`'s `SecurityException`. Scratch never defines a `java/` name: `own` is null there, so Scratch answers `ClassNotFoundException` (measured below). Every class it defines is unsigned, so no signers differ;
    - its `IndexOutOfBoundsException`: the offset is 0 and the length the array's;
    - `privateLookupIn`'s `IllegalArgumentException`: T is a class, neither primitive nor array;
    - the `SecurityException` of a security manager. JDK 21 installs none without `-Djava.security.manager`, a JVM argument outside L38.4's list, which G0 refuses;
    - `NullPointerException`: no operand is null;
    - `ExceptionInInitializerError`: the link initializes nothing.
  - The branch leaves `classify` as main has it, so every input keeps its outcome. Only `internal()` of TOOL is new.
- **L11, L16 and L17 ask about the tool's own classes.**
  - Their answers decide a premise about the JVM, never a verdict. A decided problem and the crash form are both a `LiftFailure` of every lift, with no reason code. So neither half of F1's class can arise there.
  - The named answers stay (decision "M5-F3b-f3", item 2): at L11 the test on the value and the JVM's `LinkageError`; at L16 `ClassFormatError`, and "no throwable"; at L17 the tests on G5's outcomes. An end they do not name is the crash form, the conservative side.
  - On main, every input gives the same pass or the same problem message. Only `internal()` of a problem moves.
  - L11's loader follows `OnlyD`'s new shape (`define`, then `forName`), and its form does not change.

**So the rule changes one site, L13.** L11 changes only in how it uses the loader.

**The probe.** This worktree's install, whose lift tree is `main`'s; javac 21; `achates extract --compiler javac --classpath cp --entry <id> --out out.json`:

| entry | classes | main |
|---|---|---|
| `p.R#f()I` | `java.foo.K` (`static final int F`, set in `<clinit>`); `p.R` reads `K.F` | exit 0; `p.R#f()I` refused `CLINIT_SIDE_EFFECT` (the review's F1 input) |
| `java.foo.K#g()I` | the same `K` | exit 2: "the class java.foo.K cannot be linked … java.lang.ClassNotFoundException: java.foo.K" (Scratch's answer: NOT_LINKED) |
| `p.S#h(I)I` | `p.S extends java.foo.Base` | exit 2: "the class p.S cannot be linked … java.lang.NoClassDefFoundError: java/foo/Base" (NOT_LINKED) |

So Link(T) of a class in a package `java.*` ends with Scratch's `ClassNotFoundException`, not with the `SecurityException`. That answer is decided on main and on the branch. The review's "Elsewhere" sentence (TOOL) does not hold, and nothing rests on it.
