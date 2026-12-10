# soundness

**Version 7** (M12-T7, architect, 2026-11-11): the m12 package (PLAN §11.7, `<v>` = `m12`; decision "M12-T7"): v6's meaning, with the trusted base that M12 built (PLAN §13, option G). What changes in this file: section 6 states the trusted base in two cases, without the ownership checker and the emitter for a method whose theorem `<fn>.tv` is validated, with the check that validates it trusted for that method, and as v6 for any other method; 6.1's rows for `frontend/ir` and `AchatesExec` name what M12 added to them, the rows of the checker and the emitter are scoped to the second case, the rows of the kernel and of compiled `bv_decide` name the theorem, and 6.5 reads as done; section 3 states the claim's two links; the page says the same in short. Amended at round 2 (decision "M12-T7", round 2): the first case by the validation check, trusted code that PLAN §13's list names (the person's choice, item 15), and the theorem's whole statement; section 3's first link by the entry that stands for an execution; section 1's launch frame by `evidence-assumptions.md` section 5's. Amended at round 3 (decision "M12-T7", round 3): section 6 names every premise of the theorem and says that it speaks of the read statics' objects after a run that returns; 6.1 and 6.4 name what the validation check reads its inputs through, what runs it and what it calls, and when the kernel checks the library's declarations under a validated theorem. Amended at round 4 (decision "M12-T7", round 4): 6.1 and 6.4 say that the validation check runs as the checkout's build holds it compiled, which `scripts/tv-check.sh` makes first. It is a `DRAFT` until `docs/promise/APPROVED.lock` holds this file's hash, and the promise from then on. Until then v6, which the person approved on 2026-10-29, is the promise. `docs/notes/promise-m12-summary.md` gives each change since v6, old and new, with its reason.

## The promise in a page

This page restates the claim and its conditions in short, from sections 1 to 8 and the files they name, which hold the full reading. It adds nothing to them. Where it and they differ, in what it says or in what it leaves out, they govern.

**The claim** (PLAN §13; section 2). Take any accepted method `m` with manifest assumptions `A`, and any JVM state that satisfies `A`: the arguments are non-null; the arguments' owned footprints are pairwise disjoint and unshared; any statics `m` touches are the extracted constants; the closed-world dispatch assumption holds; no StackOverflowError or OutOfMemoryError occurs. On such a state, JVM execution of `m` and the generated Lean function agree:
- `m` returns normally with result `r` and updated written parameters **if and only if** the Lean function returns `ok (r, …)` with equal abstracted values;
- `m` throws class `C` **if and only if** the Lean function returns `throw C` (post-state unspecified);
- `m` diverges **if and only if** the Lean function returns `div`.

**What it is about** (section 1). An *accepted method* is a method of an IR document, as `achates extract` wrote it from the analysed classes, whose manifest `achates check` wrote from that same document, with the status `ACCEPTED`; the document is one that `achates extract` wrote running on the pinned JDK. *Its assumptions A* are the `assumes` list of that manifest. *The generated Lean function* is the definition that `achates lean` writes for the method, taken in the package as `achates lean` wrote it, built at the package's `lean-toolchain` against the `AchatesExec` of the same Achates revision. The claim is about every method that Achates accepts, at every milestone, and does not change as the subset grows.

**The conditions** (3.1; `assumptions.md` sections 2 and 3). For every JVM state at the entry of `m` on which A's entry conditions hold, and every execution of `m` from that state that the JVMS allows and on which A's run conditions hold, that execution and the generated Lean function agree. A is the words that the manifest lists (`assumptions.md` section 4: `nonnull`, `unshared`, `disjoint`, `in_range`, `clinit_ok`, `extracted_constants`, `closed_world`, `no_stack_overflow`, `no_oom`; `assumptions.md` section 2), and, part of every A without being listed, the three standing conditions of `assumptions.md` section 3 (*The JVM and the classes*; *Code that Achates did not read*; *No other virtual machine error*) and, from M6, the condition of section 5, item 2 on the classes of the pinned Kotlin standard library's packages, for a method whose IR document a run of Achates with that library on its class path wrote. A holds more than PLAN's list says, and in two places less; 3.1 lists each difference. A `bound` narrows nothing.

**Agree** (3.3; `same-behavior.md`). Each side ends in exactly one of three ways. So the three bullets say that the two sides end in the same way, and agree in it. Every other pair disagrees. After a throw, nothing is promised about the arguments.

**No bound** (3.4). The divergence bullet has no bound. Loops and recursion are `partial_fixpoint` definitions (PLAN D2), and `div` means that the computation never ends. A model built in the fuel form is outside the claim.

**An argument's footprint is borrowed whole** (section 2). For the call, `m` owns everything in each argument's footprint. Afterwards, the claim speaks of a footprint only through the argument itself: a caller that keeps a reference into an argument's interior across the call gets no promise about the object it refers to.

**What it does not cover** (section 4): a `REJECTED` method, a method that Achates did not read, a document edited after `achates extract` wrote it, an execution that does not satisfy A, a run that stops without returning or throwing, effects on anything other than the arguments and the result, time, and memory, the compiled program beyond the function that it computes, a package built against another revision of `AchatesExec`.

**Calls** (section 5). The activation includes the methods that `m` calls. An *external* is a method whose code Achates does not read and whose model is a JDK model of `AchatesExec` or a model in `AchatesExec` of a method of the pinned Kotlin standard library; every name in an accepted method's `externals` has such a model, and the model stands for the pinned version's method.

**What it rests on** (section 6). **The claim is not a theorem.** It rests on the trusted base (section 6): PLAN §13's list, ASM, the lifter, the structurer, the ownership checker, the Kotlin metadata reader, with the pinned `kotlin-metadata-jvm` under it (6.1), and the emitter; the IR's records, reader, writer and validator (`frontend/ir`), with Jackson's streaming parser under the reader; `AchatesExec` and the JDK models; JVM reflection, used for constants; the Lean kernel, plus compiled `bv_decide` where it is used; from M12, the check that validates a method's theorem, with the pinned toolchain's library under it and what runs it and what it calls (6.1, 6.4); and, on the path and built as untrusted code or Lean's, the command line, Lean's elaborator and Lean's core library (6.4). For a method whose theorem `<fn>.tv` is validated (section 6), the ownership checker and the emitter are not in it (from M12): the theorem proves that the function agrees with the IR's meaning under A (section 3). For any other method the check is not in it. *Trusted* means that a mistake in it can make the claim false, and that nothing proves it makes none.

**What tests it** (`evidence-assumptions.md`). The evidence of PLAN §13's table (conformance, the differential run, the heap-shape monitor and verdict evidence, mutation analysis, the proof regression suite; from M12 also the IR semantics against the JVM and translation validation), with what each does not show and what no run exercises; the tools of the evidence, not trusted for the claim; and how the harness meets the words of A and compares the outcomes. No test confirms a divergence.

**A counterexample** (section 8) is an accepted method, and an execution of it that satisfies its A, on which the JVM and the function do not agree: a bug of the trusted base, or a gap in the words of `assumptions.md` or in the rules of `same-behavior.md`. A model is never made to pass by narrowing A or by loosening a comparison without a person's approval (PLAN §11.6, §11.7).

**The sections.** 1 what the claim is about; 2 the claim; 3 how it reads (3.1 "satisfies A", 3.2 "execution", 3.3 "agree", 3.4 `div`); 4 what it does not cover; 5 calls and `externals`; 6 the trusted base; 7 and 6.3, moved to `evidence-assumptions.md`; 8 a counterexample.

"Satisfies A" and the words of a manifest are `assumptions.md`'s. "Agree" and "equal" are `same-behavior.md`'s. The statements that the proof regression suite may make about a generated Lean function are `proof-templates.md`'s four templates (from M8), promise text like the rest of the package; a template's theorem is about the function alone and proves nothing of the claim; the theorem `<fn>.tv` that `achates lean` writes is no template's, and section 6 says what it proves (from M12). Terms (activation, entry, execution, reference parameter, footprint, analysed classes, leaf class, the classes that an activation names, node of a closed hierarchy, variant) are those of `assumptions.md` section 1. Any of these is a change to the promise package (PLAN §11.7):
- changing the claim or how a part of it reads;
- adding to the trusted base or removing from it;
- changing what the claim is said to rest on.

**The claim is not a theorem.** It rests on the trusted base (section 6), and the evidence (`evidence-assumptions.md` section 1) tests it. Its second link (section 3), from the IR's meaning to the function, is a theorem for a method whose theorem `<fn>.tv` is validated (section 6; from M12).

## 1. What the claim is about

- **An accepted method.** A method of an IR document, as `achates extract` wrote it from the analysed classes, whose manifest `achates check` wrote from that same document, with the status `ACCEPTED`.
  - A document edited after `achates extract` wrote it, by hand or by a script that merges or rewrites documents, describes other code than the class files that the JVM runs. The claim is not about its methods. The validator checks a document's form, not that `achates extract` wrote it.
  - *The JVM that `achates extract` runs on* (from M6). The document is one that `achates extract` wrote running on the pinned JDK, the one build that `assumptions.md` section 3 names (*The JVM*): the lifter asks that JVM's verifier to link the analysed classes, and its reflection reads the constants (section 6.1), and both are asked of the pinned JVM. The tool's own check of that image is `evidence-assumptions.md` section 5, and so is the frame of its launch (from M8; its check from M12): the tool's JVM ran as `bin/achates` starts it, on the pinned, unmodified JDK, in the environment that `bin/achates` sets (`evidence-assumptions.md` section 5). A document written by a run started otherwise is not one that the claim is about, and nothing in a document shows how its run was started. A document written on another JVM (by a build of Achates from before the tool's own check (`evidence-assumptions.md` section 5), on the pinned release's build for another platform, say) is not one that the claim is about, and nothing in a document shows on which JVM it was written: one written on an image that `jlink` built from the pinned JDK's modules can equal byte for byte one written on the pinned JDK (measured). One that such a build of Achates wrote on a copy of the pinned JDK's files that a user can write, while its files were the pinned ones, was written on the pinned JDK, and the claim is about it: it is the same document, byte for byte, as the one written on the installed image (measured). Nothing in a document shows whether the copy's files were the pinned ones while it was written.
  - A manifest speaks only of the document it was computed from. Paired with a method of the same id in another document (a later extraction of changed code, say), it says nothing, and the model that `achates lean` writes from that pair is not the model of an accepted method.
  - A `REJECTED` method promises nothing (`assumptions.md` section 4).
- **Its assumptions A.** The `assumes` list of that manifest. `assumptions.md` section 4 says which words it holds.
- **The generated Lean function.** The definition that `achates lean` writes for the method (`docs/naming.md`, "The shape of a method"). It is taken in the package as `achates lean` wrote it, built at the package's `lean-toolchain` against the `AchatesExec` of the same Achates revision (the `lean/` directory that the package's `lakefile.toml` names).
  - It means what Lean's kernel takes the definition to mean.
  - It is applied to the abstraction of the arguments at entry (`same-behavior.md` sections 1 and 2).
  - A package built against another revision of `AchatesExec`, or edited after `achates lean` wrote it, means what that revision or that edit says. The claim is not about it.
  - A package records no Achates revision: its `lakefile.toml` names the `lean/` directory by its path, so it builds against whatever `AchatesExec` that directory holds when it is built (`docs/naming.md`). Keeping that directory at the revision that wrote the package is the user's part, and a reader of the package cannot check it.
  - A package that Lean does not build has no function. That is a failure of the tool, which the build reports (for the project's own programs, the gate's build of generated code). It is never a model, and there is nothing to promise about it.
  - The claim is about this function, not about the compiled program that runs it (`evidence-assumptions.md` section 2).
- **Every method that Achates accepts, at every milestone.** The claim does not change as the subset grows.
  - A construct whose model needs a word that `assumptions.md` lacks is refused until the promise has the word (PLAN §11.7).
  - The same holds for a comparison that `same-behavior.md` lacks.

## 2. The claim

PLAN §13, as written:

> **Claim.** Take any accepted method `m` with manifest assumptions `A`, and any JVM state that satisfies `A`: the arguments are non-null; the arguments' owned footprints are pairwise disjoint and unshared; any statics `m` touches are the extracted constants; the closed-world dispatch assumption holds; no StackOverflowError or OutOfMemoryError occurs. On such a state, JVM execution of `m` and the generated Lean function agree:
> - `m` returns normally with result `r` and updated written parameters **if and only if** the Lean function returns `ok (r, …)` with equal abstracted values;
> - `m` throws class `C` **if and only if** the Lean function returns `throw C` (post-state unspecified);
> - `m` diverges **if and only if** the Lean function returns `div`.

Section 3 says how each part reads. Two readings matter most:
- **Per execution.** The JVMS allows more than one execution from one state, and they can differ in what PLAN's list asks: one overflows the stack where another returns. So the claim speaks of each execution that satisfies A. For every entry state on which A's entry conditions hold, and every execution of `m` from it that the JVMS allows and on which A's run conditions hold, that execution and the function agree (3.1, 3.2).
- **No bound.** The divergence bullet has no bound. Loops and recursion are `partial_fixpoint` definitions (PLAN D2), and `div` means that the computation never ends (section 3.4).

**An argument's footprint is borrowed whole.** For the call, `m` owns everything in each argument's footprint. Afterwards, the claim speaks of a footprint only through the argument itself: the updated value of a written parameter, or the unchanged value of an unwritten one, read through the reference that the argument held at entry.
- A caller that keeps a reference into an argument's interior across the call gets no promise about the object it refers to.
- If `m` writes such an object and then replaces it in the footprint, the caller sees the write, and the model says nothing about it. Take `static void h(int[][] a) { a[0][0] = 9; a[0] = new int[1]; }`, called as `int[] row = a[0]; h(a); return row[0];`. The call of `h` agrees: after it, `a` is `[[0]]` on both sides (`same-behavior.md` 3.1). The caller returns 9, read through `row`, which the model does not describe.

## 3. How the claim reads

**Two links** (from M12). An execution of `m` that satisfies A has the outcome that the IR's meaning of `m` gives, which `docs/ir-spec.md` section 4 states and the IR semantics of `AchatesExec` defines (`lean/AchatesExec/Sem/**`): the semantics' run of `m` from the entry that stands for the execution. That entry holds the JVM's arguments at `m`'s start and the objects that they and the read statics (`same-behavior.md` 3.1, item 4) reach; in the slot of each read static it holds, if the execution reads the field, the field's value at its anchor (`assumptions.md` section 1), its objects added where the anchor comes after `m`'s start, and else a fresh copy of the field's extracted constant, which no argument reaches: a field that the execution does not read has no part in its run. On that entry the reading of each word of A holds (`assumptions.md` section 2), the heap is well formed, the arguments have their parameters' types, no object has the class of an abstract node of a closed hierarchy (the JVM makes no object of an abstract class: JVMS §6.5, `new`), and a constructor's receiver holds `null` in each field of array or class type that its class declares (`docs/ir-spec.md` L33, *Early stores*) and is an object apart from the rest (section 6). This link rests on the lifter, the structurer, the validator and the rest of the trusted base that section 6 keeps in both of its cases. The IR's meaning of `m` agrees with the function under A: for a method of section 6's first case this link is the method's theorem `<fn>.tv`, with what section 6 keeps trusted for that case, and for any other method it rests on the whole of section 6. Sections 3.1 to 3.4 read the claim's words for both links.

### 3.1 "Any JVM state that satisfies A"

`assumptions.md` section 3 sorts the conditions of A into two kinds:
- *entry conditions*, on the state at entry;
- *run conditions*, on one execution.

PLAN's list has both: "the arguments are non-null" is about the state, and "no StackOverflowError occurs" is about the run. The claim therefore reads:

> For every JVM state at the entry of `m` on which A's entry conditions hold, and every execution of `m` from that state that the JVMS allows and on which A's run conditions hold, that execution and the generated Lean function agree.

Such an execution *satisfies A*. Another execution from the same state that breaks a run condition (it overflows the stack where the first one returned) does not, and the claim says nothing about it.

The list after PLAN's colon says in PLAN's words what A holds. Each item is one or more words:

| PLAN §13 | Words of `assumptions.md` |
|---|---|
| the arguments are non-null | `nonnull(p)` for every reference parameter |
| the arguments' owned footprints are pairwise disjoint and unshared | `disjoint(p, q)` and `unshared(p)` |
| any statics `m` touches are the extracted constants | `extracted_constants` (from M5) |
| the closed-world dispatch assumption holds | `closed_world` (from M4) |
| no StackOverflowError or OutOfMemoryError occurs | `no_stack_overflow` and `no_oom` |

**Where A is narrower than PLAN's list.** A holds more than PLAN's list says. Each of these excludes states or executions on which a model would be wrong, and `assumptions.md` says why:
- **`nonnull(p)` reaches past p.** No `null` row or field anywhere in what p reaches, where PLAN says only that the arguments are non-null.
- **`unshared(p)` excludes more than sharing between arguments.** No static field that the activation reads may reach the footprint. Every write to it by code outside the activation (threads, finalizers, agents and debuggers) must happen-before the entry or after the activation, in the Java memory model's order. Part 3 of `extracted_constants` asks the same of the constants.
- **`in_range(p)`**, for every parameter of type `boolean`, `byte`, `short` or `char`. The JVMS does not narrow an argument on entry.
- **`closed_world` speaks of more than dispatch** (from M4). PLAN's item is "the closed-world dispatch assumption". The word also excludes every execution in which the activation meets an instance of a class outside the analysed classes that extends, directly or not, a leaf class that the activation names: an object of such a class, or of an analysed class below one (`assumptions.md`, `closed_world`, case 2). A value whose declared type is the leaf class then refers to an object of a subclass, which no model value equals (`same-behavior.md` section 2). From M6 it also excludes every execution in which a class outside the analysed classes, created before or during the activation, extends, directly or not, a node of a closed hierarchy that the activation names, or is the class that the loader of `m`'s class loads under such a node's name (case 3): a class of a later build under a node's name, or below a node, say. A value whose declared type is the node could then refer to an object that no model value equals (`same-behavior.md` section 2).
- **`clinit_ok`.** The model runs no static initializer. So each class that the activation needs initialized must be initialized already, be in initialization by the activation's own thread, or become initialized without error; a class whose initialization failed before the entry is excluded too.
- **The three standing conditions.** The JVM and the classes are the ones the claim is about, the classes that linking loads among them, and — from v4 — each class of the JDK or of the pinned library that the activation depends on, whether its code runs or a step only reads it, is that version's own, as each analysed class is the bytes that Achates read. So a platform class that the JVM uses with other bytes (redefined, transformed, patched, or taken from an archive that holds other bytes, say) is outside A, and the classes that the JDK itself generates, those of its default archive among them, are its own (standing condition 1, *The platform classes*; a correction of v2 for the JDK models, section 5, item 2). The JDK's own Flight Recorder is such a means: a recording retransforms `Throwable`, `Error` and the stream classes through which the JVM reads class files, so on a JVM that records, an activation that depends on one of them after the recording started is outside A; and from v4 every activation during which a recording is on is outside A, whatever it depends on (standing condition 1, *The Flight Recorder*). The JVM is the pinned one. On another JVM (any other: of an earlier or a later version, or another update, vendor or implementation of SE 21), an execution is a run that the JVMS for SE 21 allows, a class's version number aside, and it is in A exactly when A's entry conditions, the run conditions of its words and *The Flight Recorder* hold on it, as on the pinned JVM, and one of two ways holds: the pinned JVM, on arguments with the same abstracted values, has an execution in A that agrees with the same outcomes of the model as this one; or the other standing conditions hold on this execution, read for its JVM: the classes that the activation depends on are the pinned versions' by content, each step means what the JVMS for SE 21 says, and each method that Achates did not read behaves as the pinned version does, a native method in its whole effect (*Another JVM*). Members of code that Achates did not read resolve and behave as in the pinned versions, run with the JVM's default options and system properties but the evidence's own (from v4: an option or a property that makes such a method behave otherwise is outside A, an initializer's calls included; a native method is held to its whole effect); no other virtual machine error occurs.
- **The classes of the standard library's packages** (from M6). For a method whose IR document a run of Achates with the pinned Kotlin standard library on its class path wrote, an execution in which the JVM has defined a class of one of the library's packages from bytes that no element of that class path supplies, before or during the activation, is outside A, whatever the class does (section 5, item 2). A hidden class that the JVM creates for a lambda or a method reference of the library's own code is excepted: section 5, item 2 says exactly which.

So the claim covers fewer executions than PLAN's list alone would. On one that the list allows and A does not, the claim says nothing.

**Where A is wider than PLAN's list.**
- **`nonnull(p)` for a `nullable` p** (from M6). The first part of `nonnull(p)` is waived for a parameter that the IR marks `nullable` (Kotlin `T?`). There the claim also covers a `null` argument, which PLAN's "the arguments are non-null" leaves out.
- **`closed_world` speaks of what the activation meets, in cases 1 and 2** (from M4). Read as a condition on the whole JVM, PLAN's "closed-world dispatch assumption" would exclude every execution in a JVM that holds a class outside the analysed classes that overrides a call's target. Cases 1 and 2 exclude one only where the receiver of a call that class-hierarchy analysis resolved is of such a class or inherits from one, and, for a leaf class, where the activation meets an instance of a class outside the analysed classes that extends it (`assumptions.md`, `closed_world`, cases 1 and 2). Selection reads only the receiver's class and its superclasses and superinterfaces (JVMS §5.4.6), and the model only the objects that the activation meets. So the claim also covers an execution in a JVM that holds a mock or a proxy of a class that the method uses, as long as the method meets none and the class is below no node of a closed hierarchy that the activation names. Case 3 (from M6) is not of this kind. It is a condition on the whole JVM: it excludes an execution in which such a class below a node exists, or in which the loader of `m`'s class has loaded a class outside the analysed classes under the node's name, whether the activation meets an object of it or not (the narrower bullet above).

**A is what the manifest lists.** `assumptions.md` section 4 says which words a manifest lists, no more and no fewer.
- *A word missing.* A manifest that lacks a word it should list is a defect of the checker, which is trusted (section 6). The claim would then cover executions that the word excludes, and could be false on them.
- *A word too many.* One that lists a word it should not is a defect too: it narrows the claim for no reason.

**A `bound` narrows nothing.** A fixture's `bound` limits the inputs its test tries. The claim covers every execution that satisfies A, inside the bound or not (`assumptions.md` section 6).

### 3.2 "JVM execution of `m`"

It is one execution of the activation of `m` (`assumptions.md` section 1), with the methods it calls and the static initializers it starts or waits for.

The claim speaks of each execution that satisfies A. The function has one value, so every execution from one entry state that satisfies A ends as the function does: they all end alike. An execution from that state that breaks a run condition can end otherwise, and is outside the claim.

### 3.3 "Agree" and "equal abstracted values"

They are `same-behavior.md`'s (section 3). For each bullet:
- **Bullet 1.**
  - *"Updated written parameters"* are the parameters in the manifest's `writes`.
    - `writes` lists reference parameters only. A scalar parameter is passed by value, and an assignment to it writes nothing that the caller sees.
    - The manifest's `returns.updated` (PLAN §6.2) lists the same parameters. A manifest in which the two differ is a defect of the checker.
    - A constructor's receiver is never in `writes`: it is the result (`same-behavior.md` 3.4).
  - *`ok (r, …)`* is the tuple of PLAN §6.3: the result first (none for a `void` method), then the updated value of each written parameter, in parameter order.
  - *"Equal abstracted values"* is items 1 and 2 of `same-behavior.md` 3.1.
  - *Two more conditions.* A return agrees only if items 3 and 4 hold too: every unwritten reference parameter is unchanged, and the shape after the call is as item 4 says. Those are facts about the JVM's state after the return. The model states them by its signature, which returns only the written parameters, and by its values, which share nothing.
- **Bullet 2.**
  - *"Throws class `C`"*: an exception whose class is `C` escapes `m`.
  - *"`throw C`"*: the model gives `throw e`, and the class name of `e` is `C` (`same-behavior.md` 3.2; D11).
  - *"Post-state unspecified"*: after a throw, nothing is promised about the arguments.
- **Bullet 3.**
  - *"Diverges"*: the execution never returns or throws, and takes infinitely many steps on the activation's thread. A run that stops short (the JVM exits, the process is killed, the thread is never run again) is not an execution at all (`assumptions.md` section 1, "Execution").
  - *"`div`"*: the bottom of `JResult` (section 3.4).

Each side ends in exactly one of three ways. So the three bullets say that the two sides end in the same way, and agree in it. Every other pair disagrees (`same-behavior.md` 3.5). A disagreement on an execution that satisfies A breaks the claim.

### 3.4 Loops, recursion and `div`

- **The form.** Every loop and every recursive method is a function defined with `partial_fixpoint` over `JResult` (PLAN D2; `docs/naming.md`, "The outcome type").
  - The order is flat, with `div` at the bottom.
  - The function's value is the least fixed point of its definition in that order. That is the result of the computation when it ends, and `div` when it does not.
- **No fuel bound.** No step count is part of the function, so `div` never means "ran out of steps". The function returns `div` exactly when the computation that it defines never ends, and the divergence bullet holds as written.
- **Recursion.** An activation that recurses forever takes a new frame for each call (JVMS §2.6), so it overflows the stack or runs out of memory for it (JVMS §2.5.2). No such execution satisfies A. So the divergence bullet speaks of loops: an execution that satisfies A and never ends runs a loop forever.
- **Fuel is outside the claim.** The emitter has a fuel form, D2's named fallback (`docs/naming.md`, "Fuel (the fallback of D2)").
  - `achates lean` does not offer it.
  - A model built in it is not a generated Lean function in the sense of section 1: its `div` also means "the fuel ran out".
  - Taking the fallback would put a bound into the divergence bullet. That is a change to this file.
- **Sealed operations change nothing.** Every operation of the runtime is a `sealed def` (`docs/naming.md`, "Sealed definitions"). `Java.f` equals its body, `Java.f.real`, by a theorem with no assumption of its own. So the claim about a model that calls `Java.f` is the claim about the body.
- **What the tests see.** The compiled program of a `partial_fixpoint` function that diverges runs forever; it does not print `div`. The tests see a timeout, which is never a pass (`evidence-assumptions.md` section 4). `evidence-assumptions.md` section 1 says what supports the bullet instead.

## 4. What the claim does not cover

- A `REJECTED` method, a method that Achates did not read, a method of an IR document edited after `achates extract` wrote it, and a method paired with a manifest written from another document (section 1).
- An execution that does not satisfy A. The tests never choose an entry state on which an entry condition fails. When an execution turns out to break a run condition, the run is a mismatch to investigate, never a pass (`evidence-assumptions.md` section 3).
- A run that stops after finitely many steps without returning or throwing: the JVM exits, the process is killed, the thread is suspended for good or never run again. It is not an execution (`assumptions.md` section 1).
- A call of `m` whose class fails to initialize: `m` is never entered (`assumptions.md` section 1).
- The arguments after a throw (section 3.3, bullet 2).
- Effects on anything other than the arguments and the result, time, and memory (`same-behavior.md` section 4).
- **What a caller reads, after the call, through a reference it kept into an argument's interior.** The footprint is borrowed whole (section 2). Nor is anything promised about an object that leaves a footprint during the call.
- The compiled program, beyond the function that it computes (`evidence-assumptions.md` section 2).
- A package built against another revision of `AchatesExec`, or edited (section 1).
- A definition that someone writes into `JdkExternal_Template.lean` (section 5).
- A model built in the fuel form (section 3.4).

## 5. Calls and `externals`

**Callees.** The activation includes the methods that `m` calls and the static initializers they start or wait for.
- *The words of A cover them.* `clinit_ok`, `extracted_constants`, `closed_world`, `no_stack_overflow` and `no_oom` speak of the whole activation.
- *A callee's own words are not part of A.* The checker shows that the callee's model describes the call, or refuses the call (`assumptions.md` section 4, "Callees").
- *The callee's function is covered.* The model of `m` calls it, so the claim for `m` covers it on that call.

**Externals.** An *external* is a method whose code Achates does not read and whose model is a JDK model of `AchatesExec` (PLAN §8, "JDK models"; from M5) or, from M6, a model in `AchatesExec` of a method of the pinned Kotlin standard library (`versions.toml`, `[kotlin]`; the rows of `docs/ir-spec.md` 7.2). The manifest's `externals` lists the externals that the activation calls. For the claim:
1. **Only modeled externals.**
   - A method whose activation would call a method that has neither a lifted model nor the model of an external is refused with `UNKNOWN_EXTERNAL` (PLAN §7). The exceptions are the calls that the IR holds as something other than a call: a Kotlin intrinsic that the checker treats as a no-op (PLAN §7; `assumptions.md`, `nonnull(p)`), and a constructor that the lifter drops (`docs/ir-spec.md` L33 and L35; `assumptions.md` section 3, standing condition 2, lists them). So every name in an accepted method's `externals` has a JDK model, or from M6 a model of a method of the standard library.
   - No model of an accepted method calls an entry of `JdkExternal_Template.lean`. The template is outside the promise: a definition that someone writes into it is theirs, not Achates's.
2. **The model stands for the pinned version's method.**
   - On the JVM side, an external runs the JDK's own code, or, for a method of the Kotlin standard library (from M6), the code that the program loads for it. On the model side, it is the external's model, which is in the trusted base (section 6).
   - Standing condition 2 of `assumptions.md` section 3 requires each external to behave as it does in the version that `versions.toml` pins, run with the JVM's default options and system properties but the evidence's own, and a native external, such as `System.arraycopy`, in its whole effect: the JDK of `[java]`, or the standard library of `[kotlin]`. The models are written to those versions, and the conformance cases compare each one with its method in the pinned version.
   - The Java SE API specification is not the reference: it often names an exception class of which the JDK throws a subclass, and classes are compared exactly (`same-behavior.md` section 2).
   - The classes of the JDK are the JVM's own, not class files that Achates read (`assumptions.md` section 3). The classes of the pinned standard library are platform classes, not analysed classes (`assumptions.md` section 1, "Analysed classes"). From M6, in a run of Achates whose class path holds the pinned standard library, no element of that class path but the library's jar, or a copy of it byte for byte, holds a class file in one of its packages (Achates stops the run otherwise: `docs/ir-spec.md` 2.6), and each class that the pinned JVM's class loaders define from that class path, they define from a class file that Achates read (`assumptions.md` section 1, "Analysed classes", *As the JVM's class loaders read it*). So each class of those packages that the JVM defines from bytes that an element of that class path supplies is the pinned standard library's own. For a method whose IR document such a run wrote, a class of one of those packages that the JVM defines in another way, from bytes that no element of that class path supplies (by the program's own code, an agent or a JVM option, or from another version of the library or another class file on the program's JVM's own class path, say), is not the pinned library's code, and an execution in which the JVM has defined such a class, before or during the activation, is outside A. This does not rest on standing condition 2, whose *Behaviour* bullet binds each method that the activation calls on the values it is given: it puts such an execution outside A whatever the class does, and whether the activation runs its code or not. That clause places a class by where the JVM **defines** it. A class whose origin is the pinned jar but that the JVM then **uses** with other bytes — redefined or retransformed before the activation, rewritten by a class-file transformer as the JVM defined it, or taken from a class-data-sharing archive or cache whose bytes are not the jar's (which the pinned JVM does not re-check against the jar: it validates a shared path by the jar's size and modification time) — is outside A by standing condition 1's *The platform classes* (`assumptions.md` section 3; new in v4), which asks that each class of the library that the activation depends on, whether its code runs or a step only reads it, be the pinned library's own. The two together close both routes: a class the JVM defines from other bytes, and a right-origin class the JVM uses with other bytes. So a class the JVM defines from an archive is read here by its bytes — an archive that holds the jar's own bytes runs them, one that holds other bytes is outside A. The JDK's models rest on *The platform classes* too, which v2 left to "the JDK's classes are the JVM's own" alone: a correction of v2 (`docs/notes/promise-v4-summary.md` sections 10 and 11). One kind of class is excepted: a hidden class that the JVM creates for a lambda or a method reference of the library's own code counts as the library's code, and is not such a class. Exactly, it is a hidden class that the JVM creates while it links an `invokedynamic` instruction (JVMS §5.4.3.6) of a class of those packages whose bytes, as the JVM runs them, are those of the pinned standard library's class file of that class's name, when the bootstrap method that the instruction names is a method of the JDK's `java.lang.invoke.LambdaMetafactory`, and that method generates the class for that instruction and defines it with the lookup that the JVM passes it: `kotlin.text.Regex$$Lambda/0x…`, say, which `Regex.findAll` makes. Its code is what the JDK generates, and it calls the method that the instruction's own arguments name. The library's own lambda body may in turn call methods it is passed, program code among them (a comparator given to `ComparisonsKt.then`, say); that is the library's ordinary behaviour, and such a callee is covered as any callee is (the "Callees" paragraph above), so it does not make the hidden class other code. No other class is excepted, whatever its name, package or loader, and whatever lookup defines it: not one that the program's code defines with `MethodHandles.Lookup.defineClass` or `defineHiddenClass`, nor one that `LambdaMetafactory` defines when the program's code calls it, even with a lookup on a class of the library, nor one that is taken from a class-data-sharing archive in place of one generated.
3. **No word.** An external adds no word to A. What it needs is standing condition 2 and a right model, which is a matter of trust and test (sections 6 and 7).
4. **M3.** No accepted M3 method calls an external, so its `externals` is empty. The lifter links only calls into the analysed classes (`docs/ir-spec.md` L19). The Kotlin intrinsics are the one other call, and the checker treats them as no-ops.

## 6. The trusted base

PLAN §13, as written since the person's governance change (`946b110`) and the person's edit of M12 that added the validation check to its list (decision "M12-T7", round 2, item 15):

> **Trusted:** ASM, the lifter, the structurer, the ownership checker, the Kotlin metadata reader and the emitter; the IR's records, reader, writer and validator (`frontend/ir`), with Jackson's streaming parser (`jackson-core`) under the reader; `AchatesExec` and the JDK models; JVM reflection, used for constants; the Lean kernel, plus compiled `bv_decide` where it is used; from M12, the check that validates a method's theorem against the IR semantics (`lean/AchatesProof/TvCheck/`). **On the path, and built as untrusted code or Lean's:** the CLI, Lean's elaborator and Lean's core library (`docs/promise/soundness.md` 6.4).

*Trusted* means that a mistake in it can make the claim false, and that nothing proves it makes none. PLAN's line has two sentences; in this section, *PLAN's list* is the first. PLAN §11 builds the parts of this list as trusted code: by the trusted builder, on a model that the person rates at the strong tier (decision "M0-decide", item 1; PLAN §11.2 calls it mid), and with an adversarial review by the reviewer, on a model that wrote none of it (`agents/models.toml`). `frontend/ir` is built so from the governance change; 6.1 says how its earlier code was built. `lean/AchatesExec/**` holds no `sorry`, `axiom`, `@[implemented_by]` or `unsafe`.

Three more things are trusted in this sense, and PLAN's second sentence names them, apart from its list. Section 6.4 names them, and says how each is built.

**Two cases** (from M12; PLAN §13, option G):
- **A method whose theorem `<fn>.tv` is validated** (from M12). The ownership checker and the emitter are not trusted for it. The theorem is `<fn>.tv : Sem.tv Ir.doc "<id>" <fn> <writes> <words>` in the `Tv` module of the package that `achates lean` wrote (`docs/naming.md`, "The IR semantics"): `<id>` is the method's id, `<fn>` the function that its manifest's `lean` names, `<writes>` and `<words>` its manifest's `writes` and `assumes`, and `Ir.doc` the IR document that `achates lean` read, as `frontend/ir` writes it as a Lean term. It is validated when the validation check (6.1) accepts it with the package, the manifest and the document (`proof-templates.md` section 5): the check builds that statement from the manifest and the document and finds it to be the theorem's type; the instances that interpret the function are the library's and those that the library's `achates_class` and `achates_node` declare in the package; the kernel checks again the theorem and every declaration of the package that it rests on; and the theorem depends on no axiom but Lean's three standard ones (`propext`, `Classical.choice`, `Quot.sound`). The theorem states that its words are those that `assumptions.md` section 4 gives the method (`Sem.expectedWords`), and that on every entry of the method on which the readings of its words hold (`assumptions.md` section 2), whose heap is well formed (`Sem.Heap.typed`), whose arguments have their parameters' types, no object of whose heap has the class of an abstract node of a closed hierarchy, and, for a constructor, whose receiver holds `null` in each field of array or class type that the constructor's class declares (`Sem.argsTyped`) and is an object of that class or of a class below it, whose footprint is a tree, apart from the other arguments and the read statics (`Sem.ctorEntry`), the function has a value, the IR semantics' run of the method and the function agree as `same-behavior.md` says, and the run, when it returns, leaves unchanged each object that a read static reaches and no argument reaches, and each object of an immutable value class but a constructor's receiver (`Sem.keepsReads`); section 3 says why the entry that stands for an execution inside A is such an entry. The rest of PLAN's list, the validation check among it, the three things of 6.4, and what 6.4 says runs the check and what it calls are trusted for it as 6.1 and 6.4 say.
- **Any other method.** PLAN's list (6.1) but the validation check, which validates no theorem of it, and the three things of 6.4.

### 6.1 What each part of PLAN's list is trusted for

| Trusted | Where | Trusted for |
|---|---|---|
| ASM | the pinned 9.x (`versions.toml`) | reading a class file as the JVM reads it |
| The lifter | `frontend/lift` | an IR that means what the bytecode means (`docs/ir-spec.md`, "Faithful"); and, from M4, the class records of `docs/ir-spec.md` 2.6, among them a record for each analysed class whose superclass is a member of kind `class` (rule 4 of the class set), which it finds by reading every analysed class (`assumptions.md` section 1). The checker reads a member that no record names as `super` as one that no analysed class extends (`assumptions.md` section 1, "Leaf class"); and, from M6, the mark of each node of a closed hierarchy in the class records, with its list of subclasses, which it reads from the class files and asks of the pinned JVM (`assumptions.md` section 1, "Node of a closed hierarchy") |
| The structurer | `frontend/structure` | the same control flow, in structured form (`docs/ir-spec.md` section 13) |
| The ownership checker | `frontend/own` (from M3) | for a method of the second case (above): an ACCEPT only where the rules of `docs/ownership.md` hold; a manifest with exactly the words of `assumptions.md` section 4; and `writes`, which fixes the written parameters and bullet 1's tuple (section 3.3) |
| The Kotlin metadata reader | `frontend/kotlin` (M6), through the pinned `kotlin-metadata-jvm` library (`versions.toml`) | the `nullable` and `unsigned` flags of the IR (D12) |
| The emitter | `frontend/emit` | for a method of the second case (above): a Lean function that means what the IR means (`docs/naming.md`) |
| The IR's records, its JSON reader and writer, and its validator; from M12 its Lean-term writer | `frontend/ir` | the IR that each stage hands to the next through it; and `Ir.doc` in a package's `Ir` module, the document that `achates lean` read, as a Lean term (from M12) |
| Jackson's streaming parser | `jackson-core`, the pinned 2.x (`gradle/libs.versions.toml`), under `frontend/ir`'s reader | reading the text of an IR document as `IrWriter` wrote it. It splits the text into tokens for the reader, so every name, number and string that the emitter sees went through it. The writer, `IrWriter`, does not use it |
| `AchatesExec` and the JDK models | `lean/AchatesExec.lean`, `lean/AchatesExec/**` | each operation as the JVMS defines it (PLAN §8); each JDK model as the method behaves on the pinned JDK (from M5; standing condition 2 of `assumptions.md` section 3); each model of a method of the Kotlin standard library as the method behaves in the pinned library (from M6; `[kotlin]`, standing condition 2); and, from M12, the IR semantics (`lean/AchatesExec/Sem/**`): its run of a method as the IR's meaning that `docs/ir-spec.md` section 4 states, each word's reading, and the rest of the premises of `Sem.tv`, as holding on the entry that stands for an execution inside A (section 3; `assumptions.md` section 2), `Sem.expectedWords` as the list of `assumptions.md` section 4, the abstraction as the rows of `same-behavior.md` section 2, and the relation of `Sem.tv` as that file's section 3 |
| JVM reflection | the extraction of constants (M5) | the value of each extracted constant (PLAN §7, "Constants") |
| The Lean kernel | the pinned toolchain (`lean/lean-toolchain`) | the definitions, and the theorems they use: the proofs that `partial_fixpoint` makes, and the theorems of the sealed operations; and, from M12, each validated theorem `<fn>.tv` (above) and every declaration of its package that it rests on, which the validation check has the kernel check again; the declarations of the library that it rests on (`lean/AchatesExec/**`, `lean/AchatesProof/**`) the kernel checks when the library is built, and again in `make proofs` and in each run of the deep tier's `tv` step, not in a user's run of the check |
| Compiled `bv_decide` | where a proof uses it | proofs about models (`AchatesProof`, from M8). No definition of `AchatesExec` uses it, and the validation check refuses a theorem `<fn>.tv` that depends on its axioms (above), so no part of the first case rests on it |
| The validation check (from M12) | `lean/AchatesProof/TvCheck/`, the Lean program that `scripts/tv-check.sh` starts: the pinned toolchain's `lean` elaborates its `Main.lean` and runs it (`lean --run`), with the program's other modules as the checkout's build of the library holds them compiled (6.4) | for a method of the first case (above): that the theorem it accepts has the statement that it builds from the manifest and the document, that the instances that interpret the function are those that the first case names, that the kernel checks again the theorem and every declaration of the package that it rests on, and that the theorem depends on no axiom but Lean's three standard ones |

**Rule 4 rests on the lifter alone** (from M4). A record that it leaves out does not make the IR mean other than the bytecode, so "Faithful" does not cover it; it makes a class a leaf class that is not one, and the checker then accepts on a fact that is false. So the row above trusts the lifter for it, and such a counterexample is a bug of the lifter (section 8), not a gap in the words. The IR validator reads no class file, so it cannot check that the class set is complete. For the project's own programs the golden IR and the verdicts of the fixtures whose build holds a subclass check it; for a user's method nothing does.

**A node rests on the lifter alone** (from M6). The lifter reads from the class files whether a class lists at least one permitted subclass, and whether the pinned JVM loads each of them. The validator checks only the shape of the hierarchy that the records give. A class that the lifter marks as a node and that is not one is a mistake of trusted code, as a record that rule 4 leaves out is: such a counterexample is a bug of the lifter (section 8), not a gap in the words. For the project's own programs the golden IR and the verdicts of the fixtures that hold a closed hierarchy check it; for a user's method nothing does.

A library that a part reads its input through is trusted with that part. PLAN's list names two: ASM for the lifter, and `jackson-core` for the IR's reader. This file names the third and the fourth: `kotlin-metadata-jvm` for the Kotlin metadata reader (above), and, for the validation check, the modules of the pinned toolchain's own library that its program imports (`Lean`): through them it reads the manifest and the document (the JSON parser's primitives), the package's `Types.lean` and the writer's term (Lean's parser and elaborator), the compiled modules of the toolchain and of the library (`importModules`) and the function's instance (instance synthesis), and hands the package's declarations to the kernel (`Lean.Replay`).

**How `frontend/ir` is built.** It became trusted code by the person's governance change (decision "M3-T9d"), which the operator applied right after M3-T1a merged (decision "M3-T9e"; `946b110`, which also wrote PLAN's line above). From the change, a change to `frontend/ir` is built and reviewed as the rest of PLAN's list is (section 6). Its code built before the change, from M0 to M3-T1b, was all built as untrusted code, and no review judged it as trusted code. M3-R2 reviews all of it in full: an adversarial review of the whole of `frontend/ir` by the reviewer, with fixtures, after M3-T1a merges and after the governance change, before M3 closes.

### 6.2 Sealing adds nothing

`AchatesExec` declares each operation with `sealed def` (`docs/naming.md`, "Sealed definitions"). That gives three things:
- an `opaque` holder that has a value, which is not an assumption;
- a theorem `Java.f = Java.f.real`;
- a `@[csimp]` theorem for the compiler.

The theorems are checked by the kernel. `AchatesProof.Sealed` checks that they depend on no assumption that `Java.f.real` does not. So sealing adds no part and no assumption to the trusted base.

### 6.3 Not trusted for the claim: the tools of the evidence

*Moved in v5 (layout only).* This section is `evidence-assumptions.md` section 2, its text unchanged but for its references. A citation of `soundness.md` 6.3 from before v5 reads there.

### 6.4 On the path, and built as untrusted code or Lean's

Three things lie between the class files and the function, and PLAN's second sentence names them, apart from its list:

| On the path | Where | What it does | How it is built |
|---|---|---|---|
| The command line | `frontend/cli` | runs the stages, and pairs each manifest with its method; from M12, runs `frontend/ir`'s Lean-term writer for the validation check | as untrusted code (PLAN §11.1, §11.2) |
| Lean's elaborator | the pinned toolchain | turns the text that the emitter writes into the definitions that the kernel checks | Lean's |
| Lean's core library | the pinned toolchain | the definitions that `AchatesExec` and `partial_fixpoint` use: `BitVec` (D1), `List` (D4), and `Lean.Order`'s `CCPO` and `fix`, which give `div` its meaning (D2) | Lean's |

A mistake in any of them can make the claim false, just as a mistake in PLAN's list can. So they are trusted in the sense of section 6. They are not in PLAN's list, and PLAN's second sentence says how they are built:
- the command line is untrusted code, and gets no review: its mistakes are found only by the checks below;
- the last two are Lean's.

From M12, for a method of section 6's first case, the validation check is on the path as well, and it is a program: beside the library under it (6.1), the pinned toolchain's `lean` elaborates and runs it and the stages that it starts (`proof-templates.md` section 1), and it calls `scripts/lake.sh` and Lake to build what it reconstructs, `sha256sum` for the document's digest and the command line for the document's term (the row above). A mistake in any of them can make the check accept a theorem that is not the method's. What runs is `Main.lean` as the run elaborates it, with the program's other modules and the library's, the statement's definitions among them, as the checkout's build holds them compiled (`lean/.lake/build`): `scripts/tv-check.sh` builds them through `scripts/lake.sh` before it starts the program, and a build that fails ends the run with no verdict. PLAN's two sentences name the check, the command line and Lean's elaborator; they do not name Lean's interpreter or Lake, which are Lean's, `sha256sum`, which is the system's, or the two scripts (`scripts/tv-check.sh`, `scripts/lake.sh`), which are built as untrusted code as the command line is.

What checks the three things of the table, and `frontend/ir` and `jackson-core` of PLAN's list with them (6.1), depends on whose method it is:
- **The project's own programs** (the fixtures, the generated programs, and from M7 the corpora):
  - the IR validator (`docs/ir-spec.md` section 10) and the golden IR and Lean of every fixture check what `frontend/ir` and the command line hand on, and `frontend/ir`'s own tests read every golden IR back, through Jackson's parser, and write it again to the same bytes;
  - the fixpoint check (`docs/naming.md`, "The check on a generated package") checks the one choice of the elaborator that is known to go wrong without an error;
  - conformance tests the core library's `BitVec` and `List` through the operations of `AchatesExec`. Nothing tests `fix`, since no test confirms a divergence (`evidence-assumptions.md` section 1);
  - the differential run tests all five, together with the rest of the path.
- **A user's method.** Only the validator runs: `achates extract` and the emitter run it. It checks the form of the IR, not its meaning. No golden, fixpoint check or differential run sees the user's method. So for the user's code the claim rests on these five as it rests on the rest of PLAN's list, with the evidence of the project's programs behind it. For the command line it rests on that evidence alone, with no review.

### 6.5 Reducing it

Option G of PLAN §13 is M12's, scheduled by PLAN §13's rule at C1. It removed the ownership checker and the emitter from the trusted base for a method of section 6's first case, by the method's theorem against the IR semantics, and added the check that validates the theorem to PLAN's list; for any other method the trusted base is as before.

## 7. The evidence

*Moved in v5 (layout only).* This section is `evidence-assumptions.md` section 1, its text unchanged but for its references and M6-G4's R1 wording of section 1's row for checks 3 and 4 ("every fixture" reads "every verdict fixture with class files, whose verdict is about code that the JVM runs"). A citation of `soundness.md` section 7 from before v5 reads there.

## 8. A counterexample

A counterexample is an accepted method, and an execution of it that satisfies its A, on which the JVM and the function do not agree.
- **What it is.** A bug of the trusted base (section 6, with 6.4). Or a gap in the words of `assumptions.md` or in the rules of `same-behavior.md`, if no model of the method could agree with that execution.
- **What follows.** Triage shrinks and pins it (PLAN §9.6), and `STATUS.md` records it under "Findings".
  - A bug is fixed in the part that has it.
  - A gap is a change to the promise package, which a person approves (PLAN §11.7). Until then the checker refuses the construct (section 1).
- **What never follows.** A model is never made to pass by narrowing A or by loosening a comparison without that approval (PLAN §11.6, §11.7).
