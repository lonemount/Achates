status: approved

# Review: M5-F3b-f3 — a failure of a trusted component says by its type whether the component decided it (the reviewer step on the diff)

## Round 2: round 1's F1 (2026-10-12)

**Branch** `M5-F3b-f3`, range `main...M5-F3b-f3` at `b8fbd5c8` (base `dd54dd5c`, still `main`). Round 1's repair:
builder-trusted's step 1r, `fd8175f1` to `6d4c82f1`, with its record `fc772e51`; builder step 1b's second refresh of the two loader
patches, `b8fbd5c8`. The step is the plan's step 2r (`git show M5-F3b-f2:plan/M5-tasks.md`, M5-F3b-f3, "Round 1's repair"). Its
decision is "M5-F3b-f3, round 1's F1" (`M5-F3b-f2:docs/decisions.md`); its census is `M5-F3b-f2:docs/notes/m5-f3b-f3.md`, section 7
and section 2's L13 and L15 cells. The operator changed one thing of order: builder-trusted's gate runs after this round. So this
round first re-planted and re-pinned, then ran every review set alone on the head.

**Verdict: approved.** No finding. The verdict is on the diff. Builder-trusted's gate, which has not run on the repair, and the
operator's merge gate must still be green before any merge.

**Plainly.**
- **F1 is repaired, and so is its class at L13.** The `java.foo` input of round 1 now writes the document with
  `CLINIT_SIDE_EFFECT`, as on main, both through `achates extract` and in the lifter's driver. So does a D in the package `java`.
  Each of the five calls' answers that an input reaches refuses, whatever its type:
  - define: the `SecurityException`, a wrong name, a truncated class file;
  - forName: an initializer's exception, a bare `Error`, a `VerifyError`;
  - findStaticGetter: a missing field, an instance field, another type.
  
  A crash of the tool's code around the calls takes the crash form: the loader's construction, the key's name, the getter's type,
  the list, the walk. A VM error comes first, even as forName's answer.
- **Every plant the plan asks for is caught.** The plants: an answer try that encloses a second call (five forms), an `OnlyD` that
  overrides `loadClass` and throws there, define's `SecurityException` as the crash form, L11 through the new loader, and the
  where-check's own plants (W1 to W11). The census test fails on each W.
- **L15's list is complete as the decision says.** Link(T) of a class in a package `java.*`, and of a class whose superclass is
  there, is `NOT_LINKED`, decided. Round 1's "Elsewhere" sentence (`TOOL`) was wrong: I withdraw it. A plant that lets Scratch
  define a `java/` name turns both into `TOOL`, and is caught.
- **All 84 review sets ran alone on this head.** 83 passed. One moved for a stated reason, and was re-pinned: `review/M3-T12`, whose
  pin lists the tests' `"achates.*"` literals, met the three class names of the repair's new module test. Two pins of mine were
  moved before the run: `review/M5-F3b`'s pins of the two refreshed loader patches. Read against their entries, both plant the same
  bugs.
- **Nothing waits for the person.**

### Before the step: what the repair moved

- **`review/M5-F3b-f3`.** Before this round the set failed exactly as step 1r foresaw. Three plants' old text was gone, and
  nothing else moved: L13b and L13c (now re-planted, in the getter's and forName's own tries), and `repair-F1`. `repair-F1` is
  retired: F1 is repaired on the product, and `F1a` plants it again. Its 91 product lines were ok, `F1.java-package` included,
  and check 4 (F1 through the CLI) passed.
- **`review/M5-F3b` and `review/M3-T18`.** M3-T18 failed on the changed lines of the two loader patches, which step 1b refreshed
  again. M5-F3b's `plant.tsv` did not move: each patch still changes what it changed. Read again against
  `mutation/catalog.toml`:
  - `lift-const-d4-loader-defines-classpath`, "the loader of the extraction defines any class of the class path when the verifier
    asks for it, not D alone". The patch adds the whole `loadClass` override, since the source has none to amend. It defines a
    class of the World for every name but D's, and D still comes from `define()`. The same bug. 26 and 3 changed lines in
    `ConstantExtraction.java`, were 22 and 4.
  - `lift-const-d4-loader-reused`, "one loader and thread are reused across the classes D of a run". One shared loader for every
    D, the caller's thread, `define(binary)` guarded by the loaded class, and `loadClass` defining any earlier candidate. The same
    bug. 28 and 2, were 21 and 1.
  
  Both are re-pinned in M5-F3b's `expected/changed-lines.sha256` and `expected/patches.tsv`, with a paragraph in its README.
  M3-T18 passes.
- **The sweep: every review set, alone, on this head, one at a time** (`build/rvf3r2/sweep.sh`: `bash run.sh .` per set, as the
  gate runs them; the four `TIMED_REVIEW_SETS` first). 84 sets, 1,216 s wall, 1,655 CPU s. None was over 45 CPU s of its own:
  the most were M5-T10b 43.6, M5-T1-f1 43.1, M3-T4a 40.2 and M5-F3b-f3 39.7. The host's 1-minute load was 1.0 to 3.1, with a
  builder at low priority beside.
  - 83 passed.
  - **`review/M3-T12`, check 1: one line of its own, moved for a stated reason.** The set pins every `"achates.*"` literal of the
    three modules' tests with its kind. The repair's `ConstantExtractionAnswersTest` adds `"achates.lift."`,
    `"achates.lift.ConstantExtraction"` and `"achates.lift.LiftFailure"`. They are a package prefix and two class names, which the
    test's own class loader compares. No property reads them, and the build file passes none of them. Re-pinned with a new kind,
    `name`, with the reason in the set's README. No key moved, and every other check passed in the same run. 33 CPU s alone.
  - After these edits, I ran alone again M5-F3b-f3, M3-T12, and the twelve sets that read the whole review tree (M1-S1, M2-S1,
    M2-T6a, M3-D2spike, M3-S1, M3-T18, M3-T3c, M3-T6, M4-F4, M5-F3a, M5-T10a, M5-T1d-d3): all pass.
  - **For builder-trusted's gate:** every review set passes alone on `b8fbd5c8` plus this round's set changes. I know of no red
    row ahead of it.

### The property (round 2)

At L13 a throwable is L38.4's answer (`CLINIT_SIDE_EFFECT` for the batch) exactly when it leaves one of the five calls on D:
`loader.define()`, `Class.forName(binary, true, loader)`, `privateLookupIn(c, caller)`, `findStaticGetter(c, name, type)`,
`getter.invoke()`. It does not matter what its type is. Each call is alone in its try. A VM error anywhere in the chain is the
crash form first, and so is every other throwable of the worker. D's loader overrides nothing. L11 uses it the same way, and keeps
its named answers. L15 keeps G5's list, which must be complete for every JDK answer about T that an input reaches. No outcome of
main's moves, except a crash of the tool.

### Fixtures filed (round 2)

`tests/fixtures/review/M5-F3b-f3/`, now 108 checks of the product (17 new, all in the lifter's driver) and 92 broken versions
(12 new, 2 re-planted). Every plant is caught (`expected/caught.txt`). The run takes 20 s wall and 41 CPU s alone.
`scripts/gate.sh --prove-reads M5-F3b-f3` passes with only what the set declares.
- **The answers by call (F1's class at L13).**
  - `F1.java-package` (round 1's input) and `F1.java`: define's `SecurityException` refuses.
  - `L13.define-name`: `NoClassDefFoundError`, the wrong name. `L13.define-format`: `ClassFormatError`, a truncated class file.
  - `L13.getter-instance` (an instance field: findStaticGetter's `IllegalAccessException`) and `L13.getter-type` (another type:
    `NoSuchFieldException`), beside round 1's `L13.getter`, `L13.clinit-runtime`, `L13.clinit-error` and `L13.verify`.
  - `L13.value` and `F1.javax`: the holder, and the same holder in `javax.review`, are read (value 7).
- **The crash form around the calls.** A crash at the entry of `OnlyD.<init>` (the loader's construction), `Ir$FieldKey.name`
  (the key's name), `Ir$Prim.descriptor` (the getter's type), and `ConstantValues$Value.<init>` (the list), each after the
  measurements, so the hook meets D's read. Beside round 1's walk and bookkeeping checks.
- **A VM error first** (`L13.clinit-vm`): D's initializer throws a `StackOverflowError`. JVMS 5.5 leaves an `Error` bare, so it is
  forName's answer. It gives the crash form.
- **L11 through the new loader.** `L11.measured`: the measurement passes. `L11.define-linkage`: a `ClassFormatError` at
  `OnlyD.define` is decided. `L11.define-crash`: a crash there is internal.
- **L15, G5's list.** `L15.java-package`: Link(T) of `java.review.T` is `NOT_LINKED` over Scratch's `ClassNotFoundException`.
  `L15.java-super`: `p.S extends java.review.Base`, both in the run, is `NOT_LINKED` over the VM's `NoClassDefFoundError`.
- **The plants** (`tools/plants.txt`; each caught by the checks named in `expected/caught.txt`):
  - define's answer by type: `F1a`, define's `SecurityException` as the crash form, caught by both F1 lines. `L13k`, every answer
    of define internal, caught by those two and by the wrong name and the truncated file.
  - an answer try that encloses a second call:
    - `L13j`: the loader's construction (`L13.loader-crash`);
    - `L13f`: the key's name (`L13.name-crash`);
    - `L13e`: the getter's type (`L13.type-crash`);
    - `L13g`: the list (`L13.list-crash`);
    - `L13h`: the walk (`L13.walk`).
  - `L13i`: `OnlyD` overrides `loadClass` and throws there. HotSpot asks D's loader for `java.lang.Object` while `defineClass`
    resolves D's superclass, so the throw leaves `define()` and refuses. Caught by `L13.value`, `F1.javax` and the crash-form checks.
  - `L13l`: the answer read before the VM-error check (`L13.clinit-vm`).
  - `L11d`: L11 forgets `define()`, so forName answers `ClassNotFoundException`, and the measurement and every read fail. `L11e`:
    L11's `LinkageError` given the crash form (`L11.define-linkage`).
  - `L15e`: Scratch defines a `java/` name of the run, the premise of G5's complete list. defineClass's `SecurityException` makes
    both L15 lines `TOOL`.
  - L13b and L13c, re-planted in the getter's and forName's own tries, are caught as in round 1, and by the new answer lines.
- **The where-check's own plants** (`tools/review/Census.java`, `WHERE`). Each runs the lift module's own census test on a copy of
  `src/main/java`, and the test fails (`AssertionFailedError`) on each:
  - W1: the getter's type made inside findStaticGetter's try;
  - W2: the walk as a second statement in invoke's try;
  - W3: `OnlyD` overrides `loadClass` and throws;
  - W4: `define`'s body with a second statement;
  - W5: a call as forName's operand;
  - W6: main's chained `findStaticGetter(...).invoke()`;
  - W7: the loader constructed inside define's try;
  - W8: a `finally` on forName's try;
  - W9: `define`'s call with another length;
  - W10: a declaration and an assignment in forName's try;
  - W11: forName's and privateLookupIn's calls swapped, so they are out of the census's order.
- **Through the CLI.** Check 4 (round 1's F1 input, javac, `package java.foo`) writes the document with `CLINIT_SIDE_EFFECT`. On
  three of round 1's crafted inputs, the branch's `achates extract` prints byte for byte what main's lifter printed in round 1:
  an initializer that throws, a static write, and F1's input.

### What did not break (round 2), and notes

- **The five calls' operands.** Each operand on the branch is a local, made and checked non-null before its try (`binary` also
  by `OnlyD`'s constructor). No throwable of the tool's code can leave a call:
  - `define()`'s body is one `defineClass`, pinned by the where-check;
  - forName finds D defined in its own loader's dictionary;
  - the getter's type is a primitive or a primitive array, so making it loads nothing.
- **N6 (privateLookupIn and invoke).** No input reaches their answers:
  - D is in an unnamed module, open to the caller's;
  - `privateLookupIn` gets a class, neither primitive nor array;
  - D is initialized before the getter is invoked.
  
  So no check of the set reads them. The module test reaches them by rewriting the calls
  (`everyThrowableAtEachCallIsAnAnswerButVmErrorsOverride`), and the where-check pins their tries.
- **N7 (the where-check's reach).** The census test reads syntax only, as the decision words it: "names and literals for
  operands". It passes on four changes, probed outside the set:
  - P1: a statically imported field as forName's operand. A name, but not a local, and reading it could initialize a class of
    the tool's.
  - P2: `OnlyD`'s parent made the application loader.
  - P3: forName's non-null check of `binary` dropped.
  - P4: the walk's catch recording the answer.
  
  None is in the decision's list for the test, so none is a finding. P4 is caught by this set (`L13.walk`, as L13d and L13h).
  P3 is harmless, since `OnlyD`'s constructor checks `binary`. P2 is the catalog's `lift-const-d4-loader-defines-classpath` kind,
  outside this diff. P1 has no instance in the source.
- **N8 (round 1's "Elsewhere" sentence, withdrawn).** On main and on the branch, Link(T) of a class in a package `java.*` ends
  with Scratch's `ClassNotFoundException`, because `own` is null for every `java/` name. A supertype there ends with the VM's
  `NoClassDefFoundError`. Both are `NOT_LINKED`. Round 1's sentence came from reading, not from a probe. Nothing rested on it.
- **Nothing else in the repair's diff.** No golden changed, `docs/promise/**` is untouched, no `assumes` word is new, and no text
  of `docs/` or `PLAN.md` changed. The census's five `answer <call>` lines are in source order, with the decision as their reason.

### Runs (round 2)

- `review/M5-F3b-f3` before any edit (`b8fbd5c8`): three plants stale (L13b, L13c, `repair-F1`). Its 91 product lines and check 4
  were ok.
- The sweep: 84 sets, as above. Rerun alone after the last edits: M5-F3b-f3 40.9 CPU s, M3-T12 33.3, and the twelve whole-tree
  sets, all ok.
- `--prove-reads M5-F3b-f3`: passes, 26 s wall.
- No gate: the operator's brief. The commit hook's `make t0` passed at `e6bcc900`.

---

## Round 1

**Branch** `M5-F3b-f3`, range `main...M5-F3b-f3` at `dcca7ecb` (base `dd54dd5c`, still `main`; builder-trusted `92af867c` to `5404c6f2`,
builder step 1b `dcca7ecb`; the stopped gate's record `45c4727d`). Under review: the four failure types' `internal()` and factories,
the 28 sites of class K and the three value sites in `frontend/{lift,structure,own,emit}/src/main`, the five census tests and their
build lines, the module tests, the one sentence of `docs/ir-spec.md` L38.4, and the five refreshed catalog patches. It implements
decision "M5-F3b-f3", item 2, and decision "M5-F3b-f3, the value sites"; `docs/ir-spec.md` CF3, L12, L38.4, L35, L38, 2.6 and 7.1.
The step is the plan's (`git show M5-F3b-f2:plan/M5-tasks.md`, M5-F3b-f3, step 2 and "Amended: the value sites"); the census is
`M5-F3b-f2:docs/notes/m5-f3b-f3.md`, sections 2 and 6. No review request existed: builder-trusted's one gate stopped on F3-F1
(below), and the operator started this step on the diff with the disposition of F3-F1 first.

**Verdict: rejected, on one finding (F1).** The verdict is on the diff. Builder-trusted's gate, rerun after this review's pins
(`7df02292`), and the operator's merge gate must still be green before any merge.

**Plainly.**
- **F3-F1 is a reading of my own probe, not of a text.** The probe prints the class names of the private result's cause chain. The
  decision itself names the new private type, and Link(T)'s outcome and the JVM's answer are unchanged. The pin is moved, with the
  reason in the set's README.
- **The sets the stopped gate did not complete: 76, each run alone.** Four failed, each on a reading of the set's own that the
  change moves for a stated reason: `review/M5-T1-f1` (F3-F1), `review/M5-F3b` and `review/M3-T18` (root readings and two
  refreshed patches), `review/M3-T12` (the census's new declared input). No other line moved. All four pass now, committed in
  `7df02292` before the step on the diff. The builder's next gate should meet no further surprise of this kind.
- **Every site holds both ways, at every one of the 28 sites of K and the three value sites.** A decided failure keeps
  `internal() == false` and its object; a crash gives the crash form with the throwable as its cause and the same message; V1 to
  V3 never give their old values. All 80 broken versions of the set are caught, the census test fails on a new or changed catch in
  every module, and G0's decided problem stays decided. 91 checks; on ten other crafted inputs the CLI prints exactly what main
  prints.
- **F1: one input class moves a verdict.** A constant holder D in a package `java.*`. Main refuses the read
  (`CLINIT_SIDE_EFFECT`); the branch stops the run with a tool failure. The JDK's answer that defining D failed is a bare
  `SecurityException`, and the branch reads it as a crash. That is against the branch's own L38.4 sentence and against "What must
  not move". The smallest repair is one catch (below), and its plant shows it repairs F1 and moves nothing else.
- **Nothing waits for the person.** The repair is within the person's exception for this task ("I want it earlier"), and
  touches no promise file. The census's L13 cell is the architect's to amend.

## Before the step: F3-F1 and the sets the stopped gate did not complete

**F3-F1, disposed: incidental, the pin brought to the new form** (`7df02292`). The finding: `review/M5-T1-f1`, round 2,
`expected/form2.txt` line 89, `r2.Overlong47`'s main line `TOOL (LiftFailure over IllegalArgumentException)`; the branch prints
`TOOL (LiftFailure over Malformed)`.
- The line is `tools/Form2f1.java`'s reading of `JvmVerifier.link`'s private `Result.failure()`. It reaches the result by
  reflection, and prints the simple class names of the cause chain (`Form1f1.chain`).
- No text fixes those names. CF1 and CF3 make the overlong name the reader's stop, "a tool failure under L12", and Link(T)'s
  outcome is `TOOL`. Decision "M5-F3b-f3", item 2, names the change: "`ClassFiles.malformed` returns a private
  `Malformed extends IllegalArgumentException`". Link(T)'s outcome (`TOOL`) and the JVM's answer (`ClassFormatError`) are
  unchanged, and the line's agreement check passes.
- **No CLI line reads that class.** `ClassFiles.reader` builds the `LiftFailure`'s message from the check's message, not from
  its `toString`. The CLI names a root class only for an unwrapped `RuntimeException` (`PipelineFailures.internal`), and
  `Scanner.describe` names a class only for a `RuntimeException`. A `Malformed` never leaves the reader unwrapped: its one
  thrower is `Checks`, called only inside `reader`'s try.
- **Measured.** Over 11 crafted inputs, `achates extract` on main's lifter and on the branch's prints the same, except F1's
  input (below). One of the inputs is a class file the reader cannot read: version 0x7fff.
- The probe meets CF1 inside Link(T) only because it builds the verifier over `ClassPath.ofClasses` without CF3's index. A lifter
  run stops at the index first.

**The sweep.** Every review set the stopped gate did not complete (its table: `docs/notes/m5-f3b-f3-data/gate.table`) was run
alone, as the gate runs them, one at a time: 76 sets, 1,044 s wall, 1,376 CPU s, none over 45 CPU s of its own (M5-T10b 43.6).
With the seven the gate passed, all 83 sets have run on the branch. Four failed, each disposed the same way, pins moved for a
stated reason:
- **`review/M5-T1-f1`**: F3-F1 above; 1 line.
- **`review/M5-F3b`**: `expected/plant.tsv`'s root column, 37 rows; no row's error, message or verdict moved.
  - 36 rows read `achates.lift.ClassFiles$Malformed` where they read `java.lang.IllegalArgumentException` (same frame, same
    message).
  - In `lift-cf2-name-only`'s `cf-nest55` row the deepest cause is now the reader's failure in G4's P (`JvmVerifier.paths`).
    The measurement's failure carries its cause since this change (item 2, "the measurements' origin"); before, the root was the
    `MeasurementFailure` itself.
  - The root column is `Plant6`'s print, no text's.
  - Two of step 1b's five refreshed patches changed their `+`/`-` lines, not only context; read again against their catalog
    entries, they plant the same bugs:
    - `lift-const-d4-loader-defines-classpath` carries its `World` parameter through the new forwarding overload of `read`.
    - `lift-const-d4-all-fields-not-fixed` defers the scan as before, and V2's guard reads the deferred scan's throwable.
  - Re-pinned in `expected/changed-lines.sha256` and `expected/patches.tsv`. `review/M3-T18` reads those pins and passes again.
- **`review/M3-T12`**: every `Test` task of the three modules it judges now declares its module's `src/main/java/` and passes
  `ACHATES_CATCH_SOURCES` in `Test.environment` (R11). Brought to the new form:
  - the new build lines are pinned, and `static-lines.sh` keeps `environment(` lines;
  - a root per task, so lift's `gateTest` and `deepTest` are judged too;
  - a `source` kind: the variable names a declared root, in no JVM argument;
  - the tests' `"ACHATES_*"` literals are the `source` rows;
  - check 4 adds a file that is not `.java` to such a root.
  
  Every key is the same in a copy at another path, so the environment's absolute path is in no key, and each new root moves
  exactly its module's keys. 33.3 CPU s alone. The ir and own modules declare the same root the same way; this set judges its
  three only.

## The property

At every catch of class K a failure is decided only when it comes from one of three sources: a test the component makes on
values, a type only such tests throw, or an answer of the JVM's or the JDK's API that a text names. Such a failure keeps
`internal() == false`, and the same object where the catch passes it on. Anything else the catch receives gives the crash form:
`internal() == true`, the same message, and the throwable as its cause.
- At V1 and V2 a throwable is never a value on the path to accepting a method: the crash form where it is caught (V1), or the
  kept throwable once L12 has linked the class (V2).
- V3 never answers "no pin", and never with an `IOException`.
- No message, reason code or verdict of any other input moves (item 2, "What must not move"). In particular L38.4, as the branch
  words it, makes "the JVM's or JDK's answer that defining, linking, initializing or reading D failed" `CLINIT_SIDE_EFFECT`.

## Fixtures filed

`tests/fixtures/review/M5-F3b-f3/` (`run.sh`, `reads`, `README.md`, `tools/`, `expected/`). It runs four JVMs, one at a time,
in 17 s wall and 35 CPU s alone. On the branch it fails exactly F1's two checks, in each run since the last pin.
`scripts/gate.sh --prove-reads M5-F3b-f3` finds the same two failures, and nothing else, in a copy holding only what the set
declares. An earlier proof had shown one more line move: a JIT-dependent message, now normalized (N4).
- **91 checks of the product** (`tools/review/Judge.java`), each in a fresh child-first loader over the install's components:
  72 of the lifter, 11 of the structurer, 4 of the checker, 4 of the emitter.
  - Each site is read both ways where both exist.
  - Real inputs where they reach the site: ASM's own exceptions on bytes CF accepts, the JVM's `VerifyError`, D's initializer,
    a module descriptor at 0x7fff, a `LineNumberTable` entry inside an instruction, `max_stack` 0, a class at version 50.
  - Elsewhere a crash thrown at the entry of a callee inside the catch's scope (`tools/review/Hooks.java`, put there by
    `Child`; the product's bytes are otherwise the install's). The README lists the 25 callees.
  - Plus three of the seams the builder named: `Lifter.validate`'s `Check`, `ConstantExtraction.read`'s walk, and `KotlinPin`'s
    loader. The static-flow parameter of `Lifter.candidates` is not used: V2's throw is planted in the flow's interpreter.
  - Pinned in `expected/checks.txt`: every line, with the failure's type, `internal()`, message and cause chain.
- **80 broken versions** (`tools/plants.txt`), at least two per site: one forgets the crash form, one marks a check internal. A
  site with no decided form of its own gets, as its second, the decided failure that passes through its wrapper; O2 shares O1's
  method, so O1b is its second.
  - The plan's three: the census plant, the constants worker whose bare `RuntimeException` gives `CLINIT_SIDE_EFFECT` (L13a),
    and E2 dropping the `OwnException`'s `internal()` (E2a).
  - For V1 to V3, each old value: V1a `ran = false`; V2a no guard, V2b the guard before L12's link, V2c a guard by the
    throwable's type, V2d the throwable dropped at its source; V3a, V3b and V3c `Optional.empty()` for no `kotlin.Unit`, no
    code source, any other throwable.
  - And each wrong failure form: V1b decided; V3d an `IOException`.
  - All are compiled once into one copy, each behind its own switch. With no switch on, the copy gives the product's 91 lines.
  - **Each plant moves a line of a check that is ok on the product**: 77 here (`expected/caught.txt`) and 3 in the G0 JVM
    (`expected/g0-caught.txt`).
- **G0's decided problem** (a JVM given `-Dreview.g0=on`): the problem is decided and stays decided through Link(T) and through
  the constants' measurement (L11, L15, L17's decided branches).
- **The census plant** (`tools/review/Census.java`): each module's own `CatchCensusTest` on a copy of its sources. It passes on
  the copy, and fails with `AssertionFailedError` when a catch is added to a class or a caught type is changed, in each of the five
  modules.
- **F1, twice**: `F1.java-package` in the lifter's driver (its pinned line is the text's), and run.sh's check 4 through
  `achates extract`. `repair-F1`, the smallest repair as a plant, repairs both lines of the driver's and moves none of the other
  90.

## Finding F1 — the JDK's answer that defining D failed, when it is a bare `SecurityException`, becomes a tool failure

**The class.** L13's catch names L38.4's answers by type: `Class.forName(D)` records `ReflectiveOperationException | Error` as
the answer, and every other throwable of the worker is the tool's. The census's premise for that is "a bare `RuntimeException`
(no initializer's exception is bare, JVMS 5.5)". That holds for D's initializer, but not for D's definition.
`ClassLoader.defineClass` answers with a bare `SecurityException` when D's name is in a package `java.*` ("Prohibited package
name"; any loader other than the platform loader, JDK 21 `ClassLoader.preDefineClass`). D's loader is such a loader, so that
answer of the JDK takes the crash form.

**The input.** javac compiles both classes, and the first is a constant holder of 2.7, analysed (the image has no
`java/foo/K`):

```java
package java.foo; public class K { public static final int F; static { F = 3; } }
package p; public class R { static int f() { return java.foo.K.F + 1; } }
```

The command is `achates extract --compiler javac --classpath <dir> --entry 'p.R#f()I'`. L12 links `p.R`, since verifying a
`getstatic` of an `int` loads nothing, and D4 then defines `java.foo.K` in D's loader.
- **main** (`dd54dd5c`'s lifter, built from git and run through the same CLI): exit 0; the document, with `p.R#f()I` refused
  `CLINIT_SIDE_EFFECT` at 0, line 3.
- **branch**: exit 2, `achates extract: p.R#f()I: internal error: java.lang.SecurityException: Prohibited package name: java.foo`.
  No document.

**Against the texts.**
- The branch's own sentence of L38.4: "The JVM's or JDK's answer that defining, linking, initializing or reading D failed is
  `CLINIT_SIDE_EFFECT` at all otherwise eligible reads of its constants". main's: "A failure to define, link, initialize or read
  D is `CLINIT_SIDE_EFFECT`".
- Decision "M5-F3b-f3", item 2, "What must not move": no verdict on any input that a correct tool meets. No tool code fails
  here: the JDK refuses the name.
- After step 1r-b the runner would count such an input as a harness error. Today it is the code's refusal.
- No fixture or review set on record reaches it (the sweep; the builder's goldens and evidence).
- Fixtures: `review/M5-F3b-f3`, `F1.java-package` and check 4.

**The smallest repair.** In `ConstantExtraction.read`, at the `Class.forName(binary, true, loader)` call, record a
`SecurityException` as L38.4's answer, as the `ReflectiveOperationException | Error` there are recorded now. `repair-F1` is
exactly that: F1's line passes, and the other 90 lines are the product's.
- The census line of that catch gets its form; a module test reads it both ways.
- The architect amends the census's L13 cell: "the JVM's or the JDK's answer to define D, a `SecurityException` included".
- Nothing else of the texts changes. The branch's L38.4 sentence already says it.

Elsewhere: Link(T) of a class in a package `java.*` also ends with that `SecurityException`, and is `TOOL` on main and on the
branch. G5's text makes every end other than its two answers the tool's, so the crash form there is the text's.
*Withdrawn in round 2 (N8): that Link(T) ends with Scratch's `ClassNotFoundException`, `NOT_LINKED`, decided; the architect's
probe and `L15.java-package` show it.*

## What held (each a check of the set; every one also bites its plants)

- **L1 to L3.** CF2's duplicate is decided; ASM's version exception and a crash in the checks are internal. ASM's accept on an
  annotation the CF walk does not read is internal (L2). The reader's decided failure passes `parse` unchanged. The explicit
  `LineNumberTable` bound is decided (`CutShort`), and any other `IndexOutOfBoundsException` is internal, with today's message.
- **L4 to L8.** A component's decided failure passes each wrapper unchanged: the `LineNumberTable` entry inside an instruction,
  and L12's `VerifyError`, in steps 1 and 2, step 3 and M1. A crash inside each is internal. The validator's returned errors are
  decided, a throwing check is internal, and a solo check that throws makes the culprit's failure internal.
- **L9, L10.** The interpreter's `AnalyzerException` is decided at the end-of-block execute and through ASM's rewrap. ASM's
  `Illegal use of DUP` is decided, and its own `Insufficient maximum stack size` is internal (the census, section 3). A planted
  crash is internal. The world's decided and internal failures keep their objects.
- **L11 to L13.** A crash of the measurement or of its worker is internal; an interrupted wait and a VM error anywhere in the
  chain, suppressed included, are internal. These refuse with `CLINIT_SIDE_EFFECT`: an initializer's `RuntimeException`
  (`ExceptionInInitializerError`), a bare `Error`, a class that does not verify, a missing getter. The walk's crash and a
  bookkeeping `RuntimeException` are internal.
- **L14 to L17.** A VM error in the closure is internal; its decided failure passes; version 50 refuses (`VERIFIER_CHOICE`).
  Link(T): linked; `NOT_LINKED` is decided; `TOOL` is internal. G0's fourth check: `ClassFormatError` passes, no throwable is a
  decided problem, another throwable an internal one. G0's caught throwable is internal, and its argument problem is decided
  (G0 JVM).
- **L18 to L21.** For the module descriptor: CF2 is the class path's `IOException`, decided; ASM's version and a crash are
  internal, with the same message. The constants' reader: decided gives `false`, internal is rethrown, a crash is internal.
  Leaders: decided gives `null`, internal is rethrown. The image's class file: decided gives no answer, internal is rethrown.
- **S1 to S3, O1, O2, E1, E2.** In each worker a decided failure comes back as the same object. A crash, a `StackOverflowError`,
  another checked throwable and an interrupted wait are internal (each interrupt check holds the worker, so the join is
  waiting). An `Error` is rethrown as itself. The validator's errors are decided, a throwing writer internal. E2 is internal
  exactly when the `OwnException` is.
- **V1 to V3.**
  - V1: an exception entry carried across a `goto` gives `UNSUPPORTED_INSN` at the `goto` (and at the `pop`); a crash of the
    walk is internal.
  - V2:
    - a static write gives its row, and a constant's reader is lifted with one run of the flow;
    - the flow's crash on a method L12 links is internal, with the throwable in its chain and no second run;
    - on a method step 1 refuses, the reasons are the same as without the throw;
    - on a method whose class L12 refuses, the decided failure is the same as without the throw;
    - `max_stack` 0 fails at L10 as before.
  - V3: the pin names the install's `lib/kotlin-stdlib-2.4.20.jar`, as `ClassPath.pinnedKotlinStdlib()` does. These each give
    `IllegalStateException` with its cause, never empty and never an `IOException`: no `kotlin.Unit`, no code source, no
    location, an `http` location, a directory, a missing file, a `LinkageError`, a `RuntimeException`.
- **The CLI's lines.** On 10 crafted inputs main's lifter and the branch's print the same: exit status, message and document.
  The inputs are an unsupported version, an annotation payload, a module descriptor at 0x7fff, `max_stack` 0, the static flow
  over `max_stack` 0, an initializer that throws, the exception entry across a `goto`, the mid-instruction `LineNumberTable`
  entry, a class that does not verify, and a static write. A one-time probe under `build/`; main's lifter is built from
  `git archive dd54dd5c`.
- **R7.** The five census lists equal what the JDK's parser finds on the branch, and each fails on a new or changed catch.
- **Nothing else in the diff.** No golden changed, `docs/promise/**` is untouched, no `assumes` word is new. The one
  `docs/ir-spec.md` change is L38.4's sentence, which the decision allows.

## Notes (no finding)

- **N1 (the count).** The architect's census counts 65 clauses (lift 37); the JDK's parser and a grep of `main`'s lift tree,
  which is `7e38beba`'s, both find 36. Nothing is missing: 64 is the count.
- **N2 (a machine failure in G0's measurement, for step 1r-b).** `MeasurementFailure` now carries its problem's cause. The
  CLI's `PipelineFailures.root` makes any `Error` in the chain fatal. So a VM error in G0's measurement, or a non-VM `Error`
  of a broken JVM's canary, now stops the whole command where main wrote one failure per method. This happens only on a
  machine failure or a JVM that fails G0, and it is consistent with decision "M5-F3b-guards". No input of a correct tool on a
  sound JVM reaches it.
- **N3 (R7's reach).** The census lists clauses, not their bodies: a catch whose body moves between the forms keeps its line.
  That is R7 as specified; the module tests and this set's plants judge the bodies.
- **N4 (a JIT-dependent message, main's too).** A message built from an implicit JVM exception's message, such as L2's ASM
  `ArrayIndexOutOfBoundsException`, reads `null` once C2 has compiled ASM's reader (HotSpot's preallocated exceptions). It
  showed in this set after about 80 loads in one JVM. The set normalizes it. The product's message has the same dependence
  on main; the determinism check would see it only in a run where it happens.
- **N5.** Link(T)'s `TOOL` over a decided reader failure is internal. Only a verifier built without CF3's index meets it
  (`review/M5-T1-f1`'s probe).

## Runs

- The sweep: `build/rvf3/sweep.sh` (`bash run.sh .` per set in the checkout, `times` to a file), 76 sets, 1,044 s wall, 1,376
  CPU s, host 1-minute load 0.85 to 3.3, while a builder worked at low priority beside it.
- The four re-pinned sets alone: M5-T1-f1 245 ok, 43.3 CPU s; M5-F3b 39.0; M3-T18 0.3; M3-T12 33.3.
- `review/M5-F3b-f3` alone: 17 s wall, 35 CPU s, each run.
- `--prove-reads M5-F3b-f3`: F1's two failures only.
- The twelve sets whose files name the whole review tree, run alone with the new set beside them (`60fff5e6`): all ok (M1-S1,
  M2-S1, M2-T6a, M3-D2spike, M3-S1, M3-T18, M3-T3c, M3-T6, M4-F4, M5-F3a, M5-T10a, M5-T1d-d3). `achates fixtures lint`
  still counts 1,227 fixtures: no file of the set carries the marker.
- No gate: the operator's brief. The hook's `make t0` passed at `7df02292`.
