status: approved

# Review: M5-T2d — the closure listing of the JDK models (round 1)

**Branch** `M5-T2d` at `6bc40eb8` (listing-only commit `07298a28`; base `07eef605`). Under review: `git diff main...M5-T2d`
(`frontend/jdkclosure`, `frontend/cli`'s `JdkClosureCommand`, `scripts/gate.sh`'s step and key, `docs/jdk-model-closure.txt`,
`docs/testing.md` §7 row, `docs/notes/m5-jdk-closure.md`, decision "M5-T2d"). Read: `plan/M5-tasks.md` "Task 2: the design"
(E1–E3) and M5-T2d, `plan/M5.md` "Carried from M3-T9d", JVMS SE 21 §§5.1, 5.4.3.3–5.4.3.5, 5.4.5, 5.4.6, 5.5.

**Property.** For each E1 row, the listing names every method that an instruction of the row's closure can invoke on the pinned
JVM, the `<clinit>` of every class whose initialization the closure can start, and every `Throwable` the closure allocates,
marked `Error` or not. Where the program does not follow (a native, a dynamic site), the listing says so (`native`, `opaque`).
So no row whose run can reach code that allocates an `Error` gets a listing without it, which is what E3's admission reads.

**Verdict: rejected.** Five filed findings fail against the branch. Each is witnessed by the pinned JVM: the JVM enters a method
that the listing neither names nor marks. None changes a fact of the committed listing's 11 small roots, and none changes
whether a Math/Arrays row is blocked (see "Effect on the pinned listing"). They are defects of the closure rules, which the gate
re-runs on every future pin and which M5-T2a's text will cite as complete.

## Fixtures filed

`tests/fixtures/review/M5-T2d/` (`run.sh [<repo root>]`, about 4 CPU s, `reads`: `cli`; README.md). `tools/Probe2d.java`
renders each probe root with the branch's `ClosureListing` over a small image: a probe package plus the pinned JDK's class
headers. The pinned JVM runs the same root under JDI and reports every method it enters, with its caller. An entry from the
driver, or from a listed method of the probe package, must be a `method` fact. When the entered method is not code of the
probe package, an `opaque` fact of the caller also answers. The probe images are on the boot class path, as the E1 classes are.

On the branch: **23 ok, 12 FAIL** (want 35). The control (21 JVM entries of ordinary kinds) passes, and so does the power
check (a listing without one entered method is caught).

| # | Case(s) | Rule broken | JVM witness | Branch result |
|---|---|---|---|---|
| F1 | `private-interface-init` | JVMS 5.5: initializing a class initializes "all superinterfaces of C (whether direct or indirect) that declare at least one non-abstract, non-static method". A private instance method is one. `ClosureListing.defaultInitializers` tests `(access & (STATIC\|PRIVATE\|ABSTRACT)) == 0`, so it skips such an interface. | `C.x = 1` enters `I.<clinit>` (`I` has only `private void p()`; its initializer does `new AssertionError`). The control `J` (a default method) passes. | `I#<clinit>`, `initialize I` and the `throwable … AssertionError error=true` fact are missing. |
| F2 | `open-user`, `open-lambda` | E3 bullet 1 dispatch: "every override in the image" cannot name a receiver whose class is not in the image. Examples are a program class stored in a JDK static (`System.setOut`, `System.setProperties`) and a hidden lambda class made by image code outside the closure. The listing marks no `opaque` there. That contradicts the notes ("dynamically created code … is not silently claimed complete"). | `Holder.R.run()` enters `out.User#run()V` and `Setup$$Lambda/0x…#run()V` (each allocates `AssertionError`). | Neither is listed; `Root#run` has no `opaque`. |
| F3 | `ldc-handle`, `ldc-type` | `ldc` of a method handle or method type: the pinned JVM resolves them by calling Java code of the image, `MethodHandleNatives.linkMethodHandleConstant` and `findMethodHandleType`, from the `ldc`'s frame. The rules follow only the handle's target. JVMS 5.4.3.5 names no invocation; the pinned JVM makes one. The rules already follow JVMS 5.1's implicit `String.intern`. | Both up-calls entered from `Root#run`. On that path, `Lookup.linkMethodHandleConstant` has a `new InternalError("unresolved MemberName")` site. | Not listed, no `opaque`. |
| F4 | `private-shadow`, `static-shadow` | JVMS 5.4.6 selection skips a declaration that cannot override (5.4.5: not private; and not static) and goes on to the superclass. The dispatch loop takes `resolve(receiver)`, which stops at the receiver chain's first declaration of any kind. | `invokeinterface I.m` on `B extends A implements I`, where `B.m` is private (or static, in `B2`), enters `A.m` (A does not implement I; `A.m` allocates `AssertionError`). | `A#m` and its `throwable` fact missing. No compiler writes B (javac: weaker access); a class file may. |
| F5 | `class-load` | A class the boot loader did not define resolves a class reference through its loader. The pinned JVM calls the loader's `loadClass` (Java) from the instruction's frame. The rules list no such call. In the pinned image the Math/Arrays closures reach such classes: platform loader `java/sql` (7 classes initialized), `jdk/nio/zipfs` (31); application loader `com/sun/tools/javac` (1,303), `jdk/internal/jshell` (52), `sun/jvm/hotspot` (1,170). | `LazyTarget.touch()` (not loaded before the window) enters `ClassLoader#loadClass(Ljava/lang/String;)` from `Root#run`. | Not listed, no `opaque`. |

**Candidate fixes, checked** (not product code: `tests/fixtures/review/M5-T2d/tools/candidate.sh [F1 … F5]` applies
`candidate.py` to a copy of `ClosureListing` and runs the set with it ahead of the install's jar):

- F1: count private instance methods.
- F2: `opaque open-dispatch` on a non-fixed virtual/interface call whose symbolic owner is not a final class.
- F3: `opaque method-handle-constant` and `method-type-constant` on those `ldc` constants.
- F4: per-receiver selection that skips private and static declarations, then takes the superinterface methods.
- F5: `opaque class-loader` on a method of a class whose JVM loader is not the boot loader.

With all five the set passes 35 of 35, and each fix alone clears only its own cases. The builder may choose other forms (edges
to the up-call methods in place of `opaque`, say). The tool accepts either for F2, F3 and F5 (README, "What a fix must give").

## Effect on the pinned listing

I rendered the real image with all five candidate fixes and compared it with `07298a28`'s listing:

- no `method`, `initialize`, `native` or `throwable` fact changes;
- no fact or summary of the 11 small roots (00–09, 16) changes;
- the Math/Arrays closures gain only `opaque` facts: open-dispatch 188,009, class-loader 41,635, method-handle-constant 12,492,
  method-type-constant 5,090;
- their summaries' `opaque=` goes from 9,692 to 256,918.

So E3's verdicts that M5-T2a's step 0 reads from `07298a28` stand for these findings. A fixed program writes a new listing
commit, and M5-T2a's text must cite the fixed one.

## Notes for M5-T2a and the architect (not filed)

- **N1. The constructors of the exceptions the JVM raises itself are Java code it runs, and their closures are the whole
  image.**
  - Witnessed in scratch: an `idiv` by zero enters `ArithmeticException.<init>(String)` from the dividing frame, and an
    out-of-range `System.arraycopy` enters `ArrayIndexOutOfBoundsException.<init>(String)` from the native's frame.
  - Under the branch's own rules, these closures are each the whole-image closure: 157,082 methods, 1,348 natives, 2,841 Error
    allocation sites, 12,749 `invokedynamic`. The constructors are `ArithmeticException`, `ArrayIndexOutOfBoundsException`,
    `ArrayStoreException` and `NegativeArraySizeException` `(String)`, and `NullPointerException()`. The reason:
    `Throwable(String)` calls the overridable `fillInStackTrace()`.
  - E3's last sentence sets these exceptions aside as outcomes ("are not `Error`s"). It does not say whether the code that
    builds them is in the closure, so I did not file it against the program. Under context-insensitive rules it would make
    every row's listing whole-image.
  - It decides `System.arraycopy` (root 16, three methods), whose native raises `ArrayIndexOutOfBoundsException`,
    `ArrayStoreException` and `NullPointerException`. M5-T2a's reviewed native reason, or the architect, must answer it.
- **N2. E3's admission does not read `athrow`.** An `Error` allocated outside the closure and thrown by an `athrow` inside it
  shows only in the `athrow` count. Examples: a static set elsewhere, or a value from F2's open receiver. The listing reports
  the counts as E3 asks; the rule that admits a row must use them.
- **N3. By reading only:** the CLI's re-exec copies the JVM's input arguments. With `--limit-modules` among them (say, from
  `JAVA_OPTS`), the child still lacks modules and would re-exec itself without bound. The gate passes no such option.

## What I tried that did not break it

- **The control probe** (21 JVM entries, all listed):
  - an inherited static (initializes the declaring class only);
  - an interface field read through a class;
  - `new`, and `invokevirtual` with a `super` call;
  - `invokeinterface` of a default that calls a private interface method, and `Shape.super.name()`;
  - an interface static method;
  - superclass and default-interface initialization;
  - an `ldc` string (the `String#intern` native is listed);
  - a `Throwable` that is no `Error` (`error=false`).
- **By reading:**
  - field resolution order (interfaces before the superclass, 5.4.3.2);
  - `invokespecial` selection from the direct superclass, with constructors exact;
  - interface method resolution through `Object`'s public methods;
  - signature-polymorphic calls resolved to the native varargs declaration (listed `native`);
  - array receivers;
  - `invokedynamic`, condy and bootstrap arguments marked `opaque`;
  - unresolved ordinary edges stop the render.
  - Determinism: the output is a sorted set. The one iteration over an unordered map (`Map.copyOf`) is the
    signature-polymorphic lookup, where each name has one native varargs declaration.
- **The listing:**
  - The committed file's SHA-256 matches the request, and `07298a28` holds only the listing.
  - `bin/achates jdk-closure --check` passes on this host: 2 m 22 s wall at load 15, 32 s user.
  - `LANG=C bin/achates jdk-closure` (through the re-exec child's stdout copy) equals the file byte for byte (`cmp`). The file
    is ASCII only.
  - A wrong `jdk` pin exits 2 (`JDK_CLOSURE_UNRESOLVED`).
- **Each small root, by hand against `javap -c -p`:**
  - `Integer.<clinit>`: `ldc "int"`, `Class.getPrimitiveClass`, `newarray`.
  - `Long.<clinit>`: `ldc "long"`, `getPrimitiveClass`.
  - `Long.numberOfLeadingZeros` and `numberOfTrailingZeros` call Integer's, so Integer is initialized for roots 06/07.
  - `System.<clinit>`: `registerNatives` and null stores.
  - `Class.<clinit>`: `registerNatives` and two `anewarray`.
  - `Object` and `Number` have no `<clinit>`; `AnnotatedElement` and `Type` are initialized (default methods) and have none.
  - The listed natives are exactly these.
- **Math/Arrays:** `Math.<clinit>` calls `Class.desiredAssertionStatus` and `powerOfTwoD`, and
  `throwable … Math#powerOfTwoD(I)D java/lang/AssertionError error=true` is present. 2,841 `error=true` facts.
- **Gate key:**
  - `MEMO_TREE` hashes every file of the checkout (listing, program, `versions.toml`).
  - `jdk_closure_tree` hashes the `lib/modules` of `$JAVA_HOME`, else of `java` on `PATH`, the order in which the install's
    start script picks its JVM.
  - No failure is memoized.

## Gate

Not run for this verdict. The branch is rejected and does not merge. The new set fails on it by design (12 FAIL), and alone it
takes about 4 CPU s. `make t0` runs in the commit hook.

---

## Builder request, round 1 (2026-10-09)

Diff range: `main...M5-T2d`.

Implements `plan/M5-tasks.md`, "Task 2: the design", E1/E3 and M5-T2d;
`plan/M5.md`, task 2 and "Carried from M3-T9d"; PLAN sections 8, 10.3 and
13's evidence distinction. This is the untrusted reviewer step required
by M5-T2d.

The first listing commit is **07298a28**, containing only
`docs/jdk-model-closure.txt`, so M5-T2a can read that artifact independently.
The listing's SHA-256 is
`9563e1e2d2f3a8a4da607c651011b499a04626436a2677abfa332239f801ba39`.

Review scope:

- `frontend/jdkclosure`: the exact 35 roots, full-image index, ordinary
  invocation resolution and dispatch, initialization triggers/default
  interfaces, signature-polymorphic and array calls, implicit string
  intern calls, native/dynamic boundaries, and allocation classification
  by the pinned JVM. Check whether any invocation kind escapes the closure.
- `frontend/cli`'s `jdk-closure` command: pin checking, all-system-module
  execution, complete output flushing, and strict byte comparison.
- Each root's listing, decoded by the root masks, and `scripts/gate.sh`'s
  comparison/key (including `lib/modules` bytes). The format and deliberate
  conservative expansion are documented in `docs/notes/m5-jdk-closure.md`.

The listing reports E3 Error/dynamic blockers for Math/Arrays. The small
Integer/Long closures include Class.getPrimitiveClass, Class.registerNatives
and String.intern; System.arraycopy includes System.registerNatives.
M5-T2a must review native reasons and apply E3. This branch does not admit
models or change the promise, a trusted component or a fixture verdict.

Validation: 13 module tests pass, including a real JDK row that allocates
InternalError and a reordered-render comparison that fails. The final
`bin/achates jdk-closure --check` passes. T0 passes. One gate ended over
budget only, 603.8/600 s, with every finished step ok and no set over cap;
its complete table and cuts are in `docs/runs/M5.md`. It was not rerun.
The operator's merge gate must execute every step and be green.

## Builder request, round 2 (2026-10-09)

F1–F5 repaired: initialization includes private concrete interface methods;
receiver selection skips private/static shadows; open dispatch, handle/type
resolution up-calls and non-boot class-loader up-calls are marked `opaque`
while known edges remain followed. Loader identity comes from each jrt
class's resolved module, checked against the pinned JVM. N3 also terminates
after one all-system-module re-execution. Traversal storage is released
before rendering and UTF-8 is encoded directly, keeping the real-image
test within its original 512 MiB heap.

All 35 unchanged review checks pass, both alone and in the gate. The
14 closure tests and 2 focused CLI tests pass; the full T0-filtered tests
pass. The repaired listing passes strict fresh-byte comparison, including
in the gate. Final `make t0` passes in 8.7/60 s.
Its SHA-256 is
`55fd22159da391b44bf9648bcf5cf5a4207cf5f148198e77ea76c958caeb8e2a`.
All original method/initializer/native/throwable facts and all facts and
summaries of the 11 small roots compare equal. Only Math/Arrays opaque
facts and their summaries grow. M5-T2a should cite the repaired listing;
N1 and N2 remain assigned to its admission rule.

One `make gate`: time-limit failure only, 604.1/600 s; every completed
step passed and no review set exceeded its CPU cap. It cut review/M3-T1a,
M3-T1c, M3-T3a and M4-T2a. Full table and queued steps:
`docs/runs/M5.md`, round-2 repair. Not rerun under the repository rule;
the operator's merge gate must complete and pass. Implementation and
spec notes: `docs/notes/m5-jdk-closure-round2.md`.

---

## Review, round 2 (reviewer, 2026-10-09): rejected

**Range.** The repair `0fddd9b3..d99464b6` (`ClosureListing`, `JdkImage`, `JdkClosureCommand`, their tests, the listing,
the notes), read with the rest of `git diff main...M5-T2d`. Property as in round 1.

**Round 1's findings are closed.** All 35 round-1 checks of `tests/fixtures/review/M5-T2d/` pass on `d99464b6`. Each repair
read against the JVMS:
- F1: an interface counts when it declares a method that is neither static nor abstract, private ones included (JVMS 5.5).
- F4: `select` walks the receiver's superclass chain past private and static declarations, then takes the superinterface
  methods (JVMS 5.4.6). HotSpot's itable lookup skips the same two.
- F2: `open-dispatch` on every caller of a call that is not fixed, through a symbolic class that is not final. It is also
  set when the dispatch cache already holds the call.
- F3: `opaque` on method-type and method-handle constants, bootstrap arguments included.
- F5: each jrt class's loader comes from its module's `Module.getClassLoader()`. A module's classes are all defined by its
  one loader, so this map is the JVM's.
- N3: one re-execution, then exit 2.

**Verdict: rejected.** Two new findings, each witnessed by the pinned JVM, fail against `d99464b6`: **39 ok, 3 FAIL** (want 42).
Both are rule gaps of the kind round 1 found: the JVM enters a method that the listing neither names nor marks.

| # | Case | Rule broken | JVM witness | Branch result |
|---|---|---|---|---|
| F6 | `finalizer` | When `Object.<init>` returns, the pinned JVM registers a new instance of a class with a non-empty `finalize()`. It calls `java.lang.ref.Finalizer.register(Object)`, Java code of the image, from `Object.<init>`'s frame (HotSpot, `RegisterFinalizersAtInit`, on by default). In its class file, `Object.<init>` is a lone `return`, and the rules follow no such call. On the pinned JDK, `register` has a `new InternalError` site (taken when finalization is disabled), so the miss hides an `Error` allocation. Same kind as F3 and F5: an up-call that no instruction names. | `new Fin()` (`Fin.finalize()` not empty) enters `Finalizer#register(Ljava/lang/Object;)V` from `java/lang/Object#<init>()V`. | Not listed, and `Object#<init>` has no `opaque`. |
| F7 | `special-static-shadow` | JVMS 6.5 `invokespecial`: when the symbolic class is a strict superclass of the current class, selection searches from the direct superclass up for "a declaration for an instance method". A static declaration is not one, and HotSpot's `lookup_instance_method_in_klasses` skips it. The rules take `resolve(<direct superclass>.m)`, which stops at the first declaration of any kind. F4's repair changed the dispatch path only. | `X.go` (`X extends B extends A`; `B` declares a static `m`) runs `invokespecial A.m` and enters `A.m`, which allocates `AssertionError`. | `A#m` and its `throwable` fact are missing. No compiler writes `B` (javac: a static method cannot hide an instance one); a class file may. |

Both were within round 1's reach, and I missed them then:
- F7: round 1 lists "`invokespecial` selection from the direct superclass" as read. I did not check that the search skips
  statics.
- F6: round 1's scratch probe gave its class an empty `finalize()`. HotSpot registers only a non-empty one.

**Candidate fixes, checked** (`tools/candidate.sh [F6 F7]` over a copy of `d99464b6`'s `ClosureListing`):
- F6: an edge from `java/lang/Object#<init>()V` to `Finalizer#register`.
- F7: an `invokespecial` search from the direct superclass up that skips static declarations, then the superinterface methods.

With both, the set passes 42 of 42. Each alone clears only its own case. For F6 the builder may write an `opaque` fact on
`Object#<init>` in place of the edge, which the tool accepts.

**Effect on the pinned listing.** I rendered the real image with both candidates (18 s wall) and compared it with
`d99464b6`'s listing:
- F7 changes nothing: no `invokespecial` of the JDK passes a static shadow.
- F6 adds 3 methods to the Math/Arrays closures: `Finalizer#register`, `Finalizer#<init>(Object)` and
  `FinalReference#<init>`. It also adds one `throwable … java/lang/ref/Finalizer#register(Ljava/lang/Object;)V
  java/lang/InternalError error=true` fact.
- Their summaries change: methods +3, error-allocations 2,841 → 2,842, athrow +2, monitorenter +1.
- The 11 small roots (00–09 and 16) are unchanged: `Object#<init>` is in none of their closures (its mask is
  `00000007fffefc00`).

So no verdict that E3 reads from the listing changes, as in round 1.

**The redesign.** Branch `M5-T2a` has decision "M5-T2a redesign" at `1403fd86`. Neither `main` nor this branch has it yet. It
gives M5-T2d a step 2:
- the closure is followed by `invokestatic` alone, under the closed grammar G;
- there is no `new`, no `invokespecial`, no dispatch, no initialization edge and no `Throwable` classification;
- the code that F1 to F7 are about is dropped.

Under G neither F6 nor F7 can arise. This round judged the request as written, against E3 as `main`'s plan has it.

If step 2 comes next, repairing F6 and F7 is wasted work. The set then needs reworking by step 2's reviewer step (README). A
round 3 under the present E3 would be this task's last (PLAN §11.8). Whether step 2's review counts as that round is for the
person or the architect (`STATUS.md`, "Needs a human").

### Fixtures filed (round 2): `tests/fixtures/review/M5-T2d/`

- `probes/p2d/fin/Root.java` (F6). `Probe2d.WITH_CODE` gives its image `java/lang/Object` with code, so `Object`'s listed
  methods are judged as callers.
- `p2d/supsel` (F7): ASM classes written by `Probe2d`.
- `run.sh` wants 42 checks.
- `tools/candidate.py`/`candidate.sh` now carry the round-2 candidates. The round-1 ones are the file at `0fddd9b3`.
- About 4 CPU s alone, `reads` unchanged (`cli`).

### What I tried that did not break it (round 2)

- **`invokevirtual` with package-private methods across packages.** The selected method lies between the receiver and the
  symbolic class, or is the resolved one: classes strictly between the symbolic class and the resolved one declare no such
  method. The declarations of the image's subtypes cover it.
- **`invokeinterface`.** The selection is the chain's first declaration that is neither private nor static, then the
  superinterface methods. That matches the itable for a public `mR`.
- **A final resolved method.** A subclass in another runtime package does not override it, and selection stays on it.
  `fixed` is right.
- **`open-dispatch`.** A final symbolic class has only itself as receiver class. Interface owners are always open. Array
  owners are closed.
- **The pinned JVM's other Java up-calls from bytecode** (by reading HotSpot's paths; `RegisterFinalizersAtInit` is true on
  the pinned JVM, `-XX:+PrintFlagsFinal`):
  - Signature-polymorphic invocation (`linkMethod`, `findMethodHandleType`, the LambdaForm adapter) sits behind the `native`
    fact of the polymorphic method. E3 admits no row with that native without a reviewed reason.
  - `ClassLoader.addClass` (present on the pinned JDK) is called after a definition by a non-boot loader, inside
    `loadClass`, so behind F5's boundary.
  - Indy and condy bootstraps are `opaque`.
  - `ExceptionInInitializerError` and `NoClassDefFoundError` from initialization are `LinkageError`s (standing condition 2).
    Their constructors' closures are N1's question.
  - `Object.clone` of a finalizable object registers it through the native.
  - No `Error` that the JVM raises itself is outside `LinkageError` and `VirtualMachineError`.
- **A signature-polymorphic call through a subclass reference** (`DirectMethodHandle.invokeExact`) stops the render ("cannot
  resolve"). It is not silently dropped.
- **The listing:**
  - The SHA-256 matches the request.
  - `bin/achates jdk-closure --check` passes: 18 s wall at load 2.5.
  - Against `07298a28`: exactly 247,226 `opaque` lines added (open-dispatch 188,009, class-loader 41,635,
    method-handle-constant 12,492, method-type-constant 5,090), and the 24 Math/Arrays summary lines changed. Nothing else
    differs. These are the same counts as my round-1 candidates.
- **Module tests:** 14 pass (`./gradlew :frontend:jdkclosure:test`).

**Notes.** N1 and N2 stand for M5-T2a. N3 is closed.

**Gate.** Not run for this verdict: the branch is rejected. The set fails on it by design (3 FAIL) and takes about 4 CPU s
alone. `make t0` runs in the commit hook.

---

## Builder request, round 3 (2026-10-09)

Repaired F6 with an explicit `Object.<init>` → `Finalizer.register`
edge, and F7 with `invokespecial` selection past static shadows (private
instance declarations remain eligible). All 42 unchanged review checks
and all 16 closure module tests pass. The regenerated listing adds three
methods, one `InternalError` allocation fact and 24 changed Math/Arrays
summaries; all 11 small-root closures remain identical. SHA-256:
`894d2e8324b471e8e513e4440af1c26801b7922690d8894c0a1021fc8af8522c`.

Single gate: budget-only failure, 604.2/600 s, every completed step passed,
no review set over CPU cap. Fresh listing comparison passed; this review
set had no gate result before the cut. Full table and cancelled/unreported
steps: `docs/runs/M5.md`, round-3 repair. Not rerun under the repository
rule; the operator's merge gate must finish green. Spec/API notes:
`docs/notes/m5-jdk-closure-round3.md`. No fixture or trusted path changed.
The separate redesigned step 2 and notes N1/N2 remain with M5-T2a.
Final T0 passes in 8.5/60 s after the filtered Gradle tests passed and
host load fell; the separate role-path check also passes.

---

## Review, round 3 (reviewer, 2026-10-09): approved

**Range.** The repair `62b4a50c..666b9b80`: `ClosureListing` (`special()` and the `Object.<init>` edge), its test, the
listing, the notes and the decision. I read it with the rest of `git diff main...M5-T2d`. The property is round 1's. Since
`62b4a50c` the builder changed no fixture, script, trusted path or promise file.

**Verdict: approved.** No filed fixture fails on `666b9b80`: **58 of 58 checks ok**, the 42 of rounds 1 and 2 and 16 new.
F6 and F7 are closed, and I found nothing new.

**F6 and F7 are closed**, each read against the JVMS and HotSpot:
- **F6.** `scan` gives every `java/lang/Object#<init>()V` node an `invokestatic` edge to `Finalizer.register(Object)`, with
  `Finalizer`'s initialization and the callee's closure.
  - With `RegisterFinalizersAtInit` on, HotSpot registers an object only when `Object.<init>` returns: the interpreter's
    rewritten `return`, or `register_finalizer` in a compiled caller that inlined `Object.<init>`. In both cases the closure
    holds `Object.<init>`.
  - `allocate_instance` registers only when the flag is off.
  - `Object.clone` registers from its native, which has a `native` fact.
  - `Unsafe.allocateInstance` and JNI `AllocObject` run no constructor and register nothing.
- **F7.** `special()` searches up from the caller's direct superclass and takes the first declaration that is not static,
  private ones included. If there is none, it takes the superinterfaces' methods. An empty search stops the render.
  - This is JVMS 6.5's "a declaration for an instance method".
  - It is also HotSpot's `runtime_resolve_special_method`: `lookup_instance_method_in_klasses` with private lookup on, then
    the class's default methods.

### Fixtures filed (round 3): `tests/fixtures/review/M5-T2d/`

These are four controls of the repair, not findings. All pass, and the pinned JVM under JDI witnesses each choice:
- `p2d/suppriv` (`special-private-shadow`): `invokespecial A.m` from `X extends B extends A`, where `B.m` is private. The JVM
  runs `B.m`, as the repair lists it, and not `A.m`.
- `p2d/supdef` (`special-default`): `B.m` is static, and `A` has `m` only as a default of its interface `I`. The JVM runs
  `I.m`, which allocates `AssertionError`; the listing has it.
- `p2d/supnos` (`special-nosuper`): `X` lacks `ACC_SUPER`. The JVM still searches from the superclass and runs `B.m`, since
  SE 8 and later treat the flag as set.
- `probes/p2d/nestpriv` (`nest-private`): javac's `invokevirtual Outer.p` from a nestmate. `p` is private, and the receiver
  is a subclass with its own public `p`. The JVM runs `Outer.p` with no dispatch, and `fixed` lists only that.

Other changes to the set:
- `run.sh` wants 58 checks.
- `tools/candidate.py` and `candidate.sh` now hold three plants of the repair. Each fails only its own cases:
  - `nofin` (no `Finalizer.register` edge): `finalizer`, 1 FAIL;
  - `resolve` (round 2's `invokespecial`): `special-static-shadow` and `special-default`, 4 FAIL;
  - `skipprivate` (the search also skips private declarations): `special-private-shadow`, 2 FAIL. This control is what
    tells the repair's choice from the stricter-looking variant.

  The candidate fixes of rounds 1 and 2 are the file at `0fddd9b3` and `62b4a50c`.
- The set takes about 4 CPU s alone (4.7 in the gate) and reads the same (`cli`).

### What I tried that did not break it (round 3)

- **The JVM's choices for the new search**, witnessed: the four controls above.
- **HotSpot's other Java up-calls from bytecode**, by reading its paths. Each one is followed, or sits behind a `native` or
  `opaque` fact, or is set aside by E3:
  - followed: `<clinit>`;
  - `opaque`: a non-boot loader's `loadClass` (F5), method-type and method-handle constants (F3), indy and condy bootstraps;
  - behind the polymorphic native's fact, as in round 2: signature-polymorphic linkage (`linkMethod`, `findMethodHandleType`);
  - behind the native's own fact: `ClassLoader.findNative`, called when a native that is not in `libjava` is first linked;
  - none on the pinned JVM: `ClassLoader.checkPackageAccess`, which JDK 21 calls only when a security manager is allowed
    (off by default);
  - N1: the constructors of the exceptions the JVM raises;
  - standing condition 2: `ExceptionInInitializerError` and the other `LinkageError`s.
- **`invokespecial` of a signature-polymorphic method through a subclass** now stops the render ("cannot select
  invokespecial"). Round 2's `resolve` took the polymorphic path there. The failure is loud, not silent, and the image's
  closures have no such call.
- **The listing:**
  - The SHA-256 is `894d2e83…8522c`, as requested.
  - `bin/achates jdk-closure --check` passes: 15 s wall at load 5.
  - Against `d99464b6`'s listing, exactly these lines differ: 3 `method` facts (`Finalizer#register`,
    `Finalizer#<init>(Object)`, `FinalReference#<init>`), 1 `throwable` fact (`register` allocates `InternalError`, error=true)
    and the 24 summaries of roots 10–15 and 17–34. That is my round-2 candidate's effect, line for line.
  - The new facts carry `Object#<init>`'s mask (`00000007fffefc00`).
  - The 11 small roots (00–09, 16) are byte-identical, so no E3 verdict changes: their facts are unchanged, and the
    Math/Arrays rows were blocked before (now 2,842 `Error` allocations each).
- **Module tests:** 16 pass (`./gradlew :frontend:jdkclosure:test`).

**Notes.** N1 and N2 stand for M5-T2a. One new note, not filed:
- **N4.** The summaries' `monitorenter` count is the instruction count E3 asks for. A `synchronized` method takes a monitor
  with no such instruction. E3's admission does not read the count. If M5-T2a's text uses it as "takes no monitor", it must
  also read `ACC_SYNCHRONIZED`.

**The redesign.** Decision "M5-T2a redesign" (`1403fd86`, branch `M5-T2a`) still gives M5-T2d a step 2. This approval is of
the program under `main`'s present E3. The set's README already says that step 2's reviewer reworks the set before that
branch merges.

**Gate.** One `make gate` on `99c76738` (this branch with the round-3 set), in the foreground: **ok, 503.1/600 s**, every
step ok, no review set over its cap. Load was about 3 at the start and 12 at the end.
- JDK model closure (35 roots): ok, 55.9 s, 33.7 CPU s.
- review/M5-T2d: ok, 7.9 s, 4.7 CPU s.
- The longest sets: M3-T3c 69.7 s (32.5 CPU s judged), M4-T8e 68.2 s (29.8), M4-T2b 64.3 s (34.6), M3-D2spike 46.9 s
  (36.9).
- Probe factor 1.00–1.12.
- The other steps: build of generated code 64.4 s, determinism check 67.5 s, diff quick 88.6 s, evidence --all 66.2 s,
  conformance quick 8.2 s, near-miss quick 2.1 s, check-roles 1.3 s, coverage 2.2 s, licenses 4.8 s; all ok.

## Step 2 — review requested: redesigned E3 (2026-10-09)

This request is for the separate step 2 ordered by the person, from fresh
`main` at `48453c40`. The earlier three reviews above describe step 1 and
remain historical. Controlling design: `git show M5-T2a:plan/M5-tasks.md`,
“Task 2: the design”, E3/G and “M5-T2d”, “Step 2: the redesigned E3”.
M5-T2a's step-0 round 2 at `35495b7b` reports no finding against that design.

Listing-only commit: **`a03cb7f2`**, `docs/jdk-model-closure.txt` alone.
Implementation: **`df527746`**, `frontend/jdkclosure`, the CLI command and
its tests, the testing row, decision and notes. No trusted path or fixture
changed. The gate step and its `lib/modules` key are unchanged.

Requested reviewer scope:

- Check the program against every G clause, static Methodref resolution
  and access, the primitive-leaf array clone, and the exact named native.
  The whole-image virtual expansion, initialization-code traversal,
  String.intern/finalizer edges and Throwable classification are deleted.
- Check every row's flags, closure, method verdict/first blocked instruction,
  clones, initialization metadata and row verdict. The listing has 229
  facts / 10,189 bytes, 29 admitted rows and six range-fill blocks at
  `Arrays.rangeCheck(III)V`, instruction 4, `new IllegalArgumentException`.
- Check the reader choices raised in step-0 R2-N1 to R2-N4 and R2-N7:
  ASM-normalized wide locals/goto/ldc, one-based instruction ordinals,
  numeric literal tags (including rejection of I/J dynamic constants),
  class/member access, Methodref-to-interface and instance targets,
  reciprocal nests, edges after blockers, and declaring-class initialization
  metadata including superclasses/default interfaces without their code.
- Bring `tests/fixtures/review/M5-T2d/` from step 1's closure/property and
  root-mask fact format to G. The builder left it unchanged. Its standalone
  renderer classpath also needs asm-util for opcode diagnostics. Do not
  preserve assertions that the explicit redesign has superseded.
- Use M5-T2a's `tests/fixtures/review/M5-T2a/tools/Probe2a.java` and the
  architect's `docs/notes/m5-t2a-redesign/GClosure.java` as the planned
  independent second readings. Read their bytes with `git show` on that
  branch; they were not imported into this worktree.

Builder validation: all module/CLI acceptance tests pass (closure module
25 tests); both independent readings agree on all 35 method closures and
method verdicts, and the raw reader also agrees on clones, initialization
classes and row verdicts. `bin/achates jdk-closure --check` passes.
Foreground T0 before the listing commit passed in 12.4/60 s; its hook and
the implementation commit's hook each passed in 7.0/60 s.

**Single gate on `df527746`: only over budget, 607.9/600 s (exit 2).**
Every completed step passed, and no completed review exceeded its CPU cap.
Full Gradle build passed; JDK model closure passed in 6.9 s / 2.0 CPU s.
Cancelled with OVER BUDGET rows: M3-T4a, M3-R2, M4-T8e, quick differential.
M5-T2d's review set has no reported row before the cut; this is not a claim
that the old set passes G. Full table and unreported steps:
`docs/runs/M5.md`, “M5-T2d step 2”. No gate rerun. The operator's merge gate
must be green after the reviewer step.

---

## Review, step 2 (reviewer, 2026-10-09): approved

**Range.** `git diff main...M5-T2d` with `main` at `48453c40`: the listing-only commit `a03cb7f2` and the program `df527746`
(`frontend/jdkclosure`, the CLI's `jdk-closure`, its tests, `docs/testing.md` §7's row, the decision, the notes), with the claim
and request commits `8d8c899d` and `294d953d`. Read against `git show M5-T2a:plan/M5-tasks.md`, "Task 2: the design" (E1, E3, G,
the two natives, "The listing") and "M5-T2d", "Step 2", with M5-T2a's step-0 round 2 (`890d80ff`, notes R2-N1 to R2-N7), and
JVMS SE 21 §§4.4, 5.4.3.3, 5.4.4, 5.5 and chapter 6. The builder's range changes no trusted path, fixture, promise file, gate
script or pin.

**Property.** For each of the 35 rows of E1, the listing gives the row's flags; its closure: the row and every method that an
`invokestatic` of the closure resolves to in the pinned image (JVMS 5.4.3.3, with 5.4.4's access); each method's verdict under G
(`in-G`, `System.arraycopy`, or the first instruction outside G by its one-based ordinal, or the method's own condition); the
primitive-array clones; the classes a call of the row can initialize (JVMS 5.5); and the row's verdict, admitted exactly when every
method of the closure is `in-G` or `System.arraycopy`. An `invokestatic` that does not resolve stops the render. So the pinned
JVM, running an admitted row, enters no code that the listing does not show.

**Verdict: approved.** No filed fixture fails on `294d953d`: the set gives **540 of 540 checks ok** (541 with `--deep`). The
program renders G as the text has it, and the listing's 35 rows agree with an independent reading and with the pinned JVM. I found
no defect that a fixture can hold against the text. Four notes, N1 to N4, and step 1's N1 follow (not filed).

### Fixtures filed (step 2): `tests/fixtures/review/M5-T2d/` (`4ef66953`)

The set is brought from step 1's rules to G, as the request asks. Step 1's probes judged dispatch, initialization code,
`Throwable` classification and the finalizer and loader up-calls, which the redesign took out of the program, so they leave the
set (history: `a9d3a90b`). They were not fitted to the new program. `run.sh [--deep] [<root>]` takes about 6 CPU s alone (`--deep`
about 18) and reads `cli` only. README.md has the table.

- **`tools/Raw2d.java`, a second reading written from the text and the JVMS.** It reads class files raw, with its own
  constant-pool and code parser and no ASM. It resolves each `invokestatic` by 5.4.3.3 with 5.4.4, takes the initialize facts by
  5.5, and prints the branch's listing format, so the two renders are compared byte for byte. Where the text leaves a reading open,
  it takes the builder's stated one:
  - one-based ordinals;
  - a `wide` form and its instruction count as one instruction;
  - the wide forms of G's local instructions, and `goto_w`, are in G;
  - dead code is read;
  - edges are followed through blocked methods.
- **`tools/Probe2d.java`, the judge.**
  1. **The rows.**
     - E1, written out from the text, equals the branch's `ModelRoots`.
     - The branch's render of the 35 rows from `jrt:/` equals `Raw2d`'s byte for byte (229 facts).
     - Each row holds the text's measures: 29 admitted; the six range fills blocked at `Arrays#rangeCheck(III)V`
       `instruction=4 new java/lang/IllegalArgumentException` (offset 5 in `javap`); public final classes and public static
       methods; one to three methods; each `copyOf`'s clone at instruction 6 (offset 7); the row's class initialized.
     - Fourteen other JDK roots are compared byte for byte too: `Math.<clinit>`, `Long.<clinit>`, `Arrays.sort([I)V`,
       `Integer.toString(I)`, `System.nanoTime`, `MethodHandleStatics.newInternalError`, `CRC32.update`, and others.
  2. **85 synthetic images.** Each is rendered by both readers, which must be equal or both stop, and each holds the facts the
     text gives it:
     - `g-all`: every clause of G in one admitted root that the JVM runs to its end.
     - 55 `outside-*` cases: each kind of instruction that the text puts outside G, planted at a known ordinal with an edge after
       it that must still be followed. They include the clone and `checkcast` of other types, a clone with another descriptor or
       through an `InterfaceMethodref` or `invokespecial`, `ldc` of a dynamic constant of type `I` and `J` (R2-N2), `jsr`, `nop`,
       and dead code.
     - 5 `callee-*` cases: a native, a look-alike `arraycopy`, the image's `System.nanoTime`, a `synchronized` method, a handler.
     - `blocked-chain`.
     - 10 `stop-*` cases: missing class, missing method, also after a block; a `Methodref` to an interface; an inaccessible class,
       package member, private member, and protected member of a non-subclass; an invalid and a missing nest host.
     - `access-ok`: a protected static of a superclass in another package; a public static of a package-private superclass
       through a public subclass; a reciprocal nest, host to member and member to member.
     - 7 `static-under-defaults-*` cases, `instance-shadow` and `invokestatic-initializers`.
     - `initialize` and `initialize-interface-root`: JVMS 5.5 with superclasses; a default; a private instance method only; a
       default through an abstract-only interface. A static-only interface and an abstract-only interface are not initialized,
       and an interface root initializes no superinterface.
     - `ordinals`: the wide forms, `ldc_w`, both switches and `ldc2_w` before a wide `fload` at ordinal 10; a `goto_w` over
       34,000 bytes, then the `getstatic` after it at ordinal 34,002. `javap` confirms each encoding.
  3. **The JVM.** The pinned JVM under JDI runs 11 synthetic roots and all 35 rows, with in-range arguments and both `copyOf`
     paths. Ten of the synthetic roots are admitted; the eleventh, `initialize`'s, is in G but calls a blocked method. Every method it enters from the driver, or from a closure method that is `in-G` or
     `System.arraycopy`, must be one of three things:
     - a method of the row's closure;
     - `Object.clone`, from a method with a clone fact;
     - the `<clinit>` of a class in the row's initialize facts.

     Each window names the entries that make it not vacuous. For example, `initialize` must see the `<clinit>` of C, B, A, I,
     J, L, D and M.
  4. **Power.** The judge reports a listing that lacks one of these: an entered method, an initialized interface, a row's
     callee, or a row's clone.
- **`--deep`.** Every static method of every module of the image (31,661) is rendered by both readers, in 534 batches of 63
  roots. The renders are equal, or both stop: 179 roots stop, all at a signature-polymorphic `MethodHandle.linkTo*` (note N2).
  Root flags are compared on their 16 bits (note N1).
- **Plants**, by hand: `tools/plants.sh`. There are 35 plants, each one change to a copy of the branch's `ClosureListing.java`.
  **Every plant gives FAILs, and the unchanged copy gives none:**
  - G's instructions: `getstatic` 9, `nop` 5, `if_acmpeq` 3, `aaload` 3, `fadd` 3, `monitorenter` 3, `jsr` 2.
  - Constants and casts: any `ldc` but String 22, `newarray` float 3, any `checkcast` 12, `invokestatic` of an
    `InterfaceMethodref` 4.
  - The clone: any array 18, any descriptor 3, an `InterfaceMethodref` clone 3.
  - Method conditions and natives: no `synchronized` check 3, no handler check 3, every native as `arraycopy` 10, `arraycopy` by
    name 3.
  - Resolution and access: no interface check 1, no class access 1, no member access 5, any private 3, any protected 1, no
    superclass search 20, the symbolic class as target 20, instance targets as edges 6.
  - Edges, ordinals and the verdict: no edges after a block 118, zero-based ordinals 130, the last outside instruction 10, the
    root's verdict alone 20.
  - The initialize facts: no superclasses 87, no default interfaces 11, private methods not counted 4, direct interfaces only 4,
    an interface root's superinterfaces 3.

### What I tried that did not break it

- **The independent readings the request names.** The builder's comparison reproduces: `Probe2a.java --g` (`35495b7b`) and
  `GClosure.java` agree with the listing on all 35 rows (`Compare.java`). `Raw2d` is a third reading, and its render equals the
  listing byte for byte.
- **The listing.**
  - SHA-256 `87fdaf1f…2d42`, as requested.
  - 229 facts, 10,189 bytes.
  - `a03cb7f2` holds only `docs/jdk-model-closure.txt`.
  - `bin/achates jdk-closure` equals the file byte for byte, and `--check` passes: 1.2 s wall.
- **The module tests:** 25 pass (`./gradlew :frontend:jdkclosure:test`).
- **HotSpot against JVMS 5.4.3.3 in odd shapes**, on the boot and the application class path, by hand. In every case the JVM
  runs the program's target:
  - a static of a superclass below conflicting defaults, abstract interface methods, one default, or a mix, in the named class
    and one class up (seven shapes): HotSpot makes no overpass that hides the static, and runs `S.m`;
  - an instance method between the static and the named class: ICCE on the JVM, `outside-G` in the listing;
  - a private one: `IllegalAccessError`, and the render stops;
  - an `invokestatic` of `<clinit>` and of a static `<init>`: the boot class path's missing format check lets both run, and
    the initializer runs twice. The program lists both as edges, and the JDI run agrees.
- **The reader choices of R2-N1 to R2-N4 and R2-N7, as the request asks:**
  - ASM's normalization gives the same ordinals as a raw count (wide, `ldc_w`, `goto_w`, switches; and over the whole image);
  - only `CONSTANT_Integer` and `CONSTANT_Long` are taken, and a dynamic constant of type `I` or `J` is refused;
  - class access and member access, a `Methodref` to an interface, and instance targets;
  - reciprocal nests;
  - edges after blockers;
  - declaring-class initialization with superclasses and default interfaces. The JVM's `<clinit>` entries are within the facts
    in every window.
- **Notes closed by the redesign:** round 3's N4 (`ACC_SYNCHRONIZED`), since G refuses a `synchronized` method, and step 1's
  N2 (`athrow`), since `athrow` is outside G.

### Notes (not filed)

- **N1. The root flags are ASM's `access`, not the class file's `access_flags`.**
  - `ClassNode.access` and `MethodNode.access` carry ASM's pseudo-flags: `ACC_DEPRECATED` (0x20000), from a `Deprecated`
    attribute, and `ACC_RECORD` (0x10000). So a deprecated row would print `method-flags=0x20009`, which is not a u2.
  - Over the image's statics, 249 root lines differ, for example `Character#isSpace(C)Z`, `System#runFinalization()V` and the
    record classes.
  - No E1 row is deprecated or a record, so the committed listing is right. P1's bits read correctly either way.
  - The builder's gate-tagged `JdkErrorRowTest` (`method-flags=0x0(009|109)`) and this set's E1 check would both fail loudly
    on such a row.
  - A fix is `& 0xFFFF`. The set's `--deep` compares the 16 bits and prints the count.
- **N2. The render stops on a signature-polymorphic `invokestatic`** (`MethodHandle.linkToStatic`, `linkToSpecial` and the
  others).
  - JVMS 5.4.3.3 step 2 resolves such a call to the native declaration, which G then refuses.
  - The program looks the descriptor up exactly, finds nothing, and stops.
  - In the image, 179 static methods reach one, all in generated `java.lang.invoke` holders.
  - This is loud and conservative, and no E1 closure reaches one.
- **N3. An invalid or missing nest host stops the render even for a call to a private static of the caller's own class.** JVMS
  5.4.4 asks no nest for a class's own members, and HotSpot runs the call. This is the builder's stated choice (R2-N4), stricter
  than the JVM, and javac never writes such a class.
- **N4. A blocked row's `initialize` facts are not complete.** They name the declaring classes of the closure's methods. An
  instruction outside G (`new`, a field access) can initialize other classes. For example, `rangeCheck`'s
  `new IllegalArgumentException` initializes that class, and no fact names it. The facts are complete for admitted rows, which
  is what M5-T2a's text reads them for. The text should not cite a dropped row's facts as complete.
- **Step 1's N1 stands for M5-T2a's text.** The JVM builds the exceptions that G's instructions and the two natives raise (claim
  3's list) by running the JDK's constructors (`Throwable(String)` and `fillInStackTrace`). That is JDK code outside every
  listing. It is code of the image, not of the program, and the text's claim 1 ("no code of the program runs inside a row") holds.

### Gate

One `make gate` on `4ef66953` (this branch with the step-2 set), in the foreground, not rerun. It **failed only over budget:
604.5/600 s**, exit 2. Every step that finished passed, and no review set went over its CPU cap. Load was about 3 at the start; the
probe factor was 1.01–1.19.
- JDK model closure (35 roots): ok, 2.5 s, 1.8 CPU s.
- Other steps:
  - build of generated code 65.6 s;
  - determinism check 143.7 s;
  - diff quick 84.7 s;
  - evidence --all 90.6 s;
  - conformance quick 11.5 s;
  - coverage 1.9 s;
  - licenses 4.8 s;
  - check-promise ok.
- The longest sets: M3-T4a 91.4 s (48.3 CPU s judged), M3-R2 87.6 s (47.7), M4-T2b 83.9 s (33.7), M3-T3c 69.2 s (30.6),
  M4-T8e 68.9 s (28.9).
- **Cut at the budget, with OVER BUDGET rows:** M4-T1e, M2-S1, M4-F4, M4-T6.
- **No row (not started before the cut):** these sets: M0-T3b, M0-T4, M0-T6, M1-S2, M1-T1a, M1-T2, M1-T3, M1-T4b, M2-T1a, M2-T1c,
  M2-T2a, M2-T2b, M2-T3a, M2-T3b, M3-T11, M3-T16b, M3-T18, M3-T2, M4-F2, M4, M4-T15a, M4-T15b, M4-T16b, M4-T1a, M4-T1c, M4-T3b,
  M4-T4b and **M5-T2d**. Also no row: the goldens, `make check-roles` and near-miss quick.
- **This set, alone:**
  - `bash tests/fixtures/review/M5-T2d/run.sh .`: 540 ok, 4.8 s wall, 6.0 CPU s.
  - `scripts/gate.sh --prove-reads M5-T2d`: "passes with only what it declares", 540 ok.
  - `run.sh --deep`: 541 ok, 17.7 s wall.
  - `tools/plants.sh`: all 35 plants seen.

The operator's merge gate must be green.
