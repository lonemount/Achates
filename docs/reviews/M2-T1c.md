status: approved

# Review request: M2-T1c — the pinned JVM's verifier first (open item A6, `FrameTop`)

**Author:** builder-trusted, 2026-10-01. **Diff range:** `main...M2-T1c`. Trusted path changed: `frontend/lift/**`. Also changed: `docs/ir-spec.md` (L12's paragraph on the analysis and open item A6, nothing else), `docs/decisions.md` (entry "M2-T1c"), `docs/notes/lift.md` (section "The JVM's verifier first"), `STATUS.md`.

## What changed

| File | Content |
|---|---|
| `frontend/lift/src/main/java/achates/lift/JvmVerifier.java` (new) | `require(id, class, method, descriptor)`: defines the class in a scratch class loader (parent: the platform loader) and links it with `Lookup.findStatic` on the method being lifted; nothing is initialized. Any failure to link is a `LiftFailure` with the JVM's error as its cause. `Self` measures once per JVM, with two classes it makes itself, that a class which does not verify is rejected with a `VerifyError`, that a sound class links, and that no static initializer ran; if not, every `require` fails (this is what `-Xverify:none` would otherwise defeat). |
| `.../Lifter.java` | One call: after `Refusal.reasons` found nothing and before `TypeAnalysis`, `verifier.require(...)`. The verifier gets the class bytes the lifter read (so what is verified is what is translated) and the class path (for the classes the verifier loads). A refused method never reaches it. |
| `.../LiftFailure.java`, `.../TypeAnalysis.java` | Comments only. `TypeAnalysis.crossCheck` is unchanged, as the task says. |
| `frontend/lift/src/test/java/achates/lift/VerifierTest.java`, `VerifierChild.java` (new) | 12 tests, about 1.5 s (below). `VerifierChild` is the main class of the child JVM that runs with `-Xverify:none`. |
| `docs/ir-spec.md` | L12: "The verifier comes first" and the paragraph on the second reading; A6 states the decision (no reason code, PLAN §7 unchanged). No rule, example, patch or canonical byte changed. |
| `docs/notes/lift.md`, `docs/decisions.md` | The measurements (which reflective call links, which initializes), the choices, what the tests cover, what the later tasks must do. |

No existing test changed; the goldens of every fixture are unchanged (`achates fixtures golden`: 68 IR documents and 340 Lean modules equal).

## Spec sections implemented

`docs/ir-spec.md` L1, L12, A6; decision "M2-plan" item 3; `plan/M2-tasks.md` M2-T1c; JVMS §4.10.1 (the type-checking verifier, StackMapTable frames, §4.10.1.6 for the frame as the state of the code after it), §5.4 (linking: verification, preparation, resolution) and §5.5 (initialization), which are separate steps.

## The reviewer's questions

1. **Can a class that HotSpot rejects still be lifted?** For a method the scan lets through, only if `findStatic` returns normally for a class HotSpot would reject. `Self` is the argument that it does not on this JVM; the argument for "any JVM" is that a JVM that does is detected before the first use. What would fool `Self`? (A verifier that is on for the classes `Self` makes and off for others, say by loader name, package or class file version; the canaries are version 21 classes in the packages `achates.lift.canary`.)
2. **Can a method be given a body when its class does not verify?** `Translator.lift` has one caller (`Lifter.liftMethod`), after `require`. Is there an entry that skips it, a path that catches the `LiftFailure`, or a class whose bytes differ from what was verified (the verifier is given `Lifter.lift`'s `bytes` map; a class on the class path that is loaded for the comparison of types is another matter: it is defined from `ClassPath.find`, and a class path that changes between calls could give the verifier another class than the one a later run uses)?
3. **Can linking run code of the class?** `findStatic` does not initialize; `Self` checks that on the JVM with a `<clinit>` that sets a property. Is there a member or class shape for which resolving the method initializes (an interface with a default method whose interface has a static field initializer, a class whose superclass's `<clinit>` is reached, a nest host, a record, an enum)? `VerifierTest` has a superclass with a `<clinit>`, an interface with a static method, a private and a package-private method.

Also: a class that the scan lets through but that cannot be linked only because the class path lacks a class (not a verifier rejection) is a failure here (decisions entry, item 3). Is that the side you want, and does it break a fixture class path of M2 (the `kotlin-stdlib` of M2-T4 is on the path of `extract` for Kotlin fixtures, per that task)?

## What the tests cover, and the mutants

`VerifierTest` (`./gradlew :frontend:lift:test`): the reviewer's `FrameTop` and eleven other frame cases in straight-line code, each with HotSpot's verdict taken from an independent definition and initialization of the class (rejected: `FrameTop`, an `int` for an unassigned local, `long` for the `int` parameter, a stack one taller or shorter, more locals than `max_locals`, `int` or `TOP` where a `long` was stored; accepted: the consistent frame, `TOP` for a local not read afterwards, trailing locals omitted, a `long` in two slots), a refused method of a class that does not verify, the two static initializers that are not run, a missing superclass, a `Sub` that is not a `Base`, interface/private/package-private static methods, a lifted class named like a platform class, a `java.*` class, the self-check in the test JVM and in a child JVM with `-Xverify:none`. Six mutants of `JvmVerifier` and `Lifter` (no `require`, no self-check, initializing, swallowing the error, parent-first for the lifted class, no `findStatic`) are all killed (`docs/notes/lift.md`). The run of `tests/fixtures/review/M1-T2/run.sh` on a copy of the commit whose milestone line says M2 prints `ok   FrameTop: the JVM says VerifyError; the lifter says failure`.

## Where to push

Shapes that I did not think of: a class file the scan accepts and HotSpot accepts but that leaves `Self`'s assumptions (a different class file version, a class in a named package of the JDK, a very large method, a class with many classes to load). Put the fixtures in `tests/fixtures/review/M2-T1c/` as the plan says.

## Verdict: approved (round 1)

**Reviewer:** 2026-10-01, on `main...M2-T1c` (`d158dfe`, `ce31b8c`), the paths of the request. Fixtures:
`tests/fixtures/review/M2-T1c/` (`run.sh`, `NoInit.java`, `tools/Drive.java`, `README.md`), 78 checks, all pass on the
branch; `./gradlew :frontend:lift:test` green.

**Property.** For every method the lifter gives a body, the pinned JVM's verifier has accepted the method's class, linked
from the bytes the lifter translates, in a scratch loader that sees the JDK and the class path as an application class
loader would, and no code of any class ran. A class the JVM rejects, for any reason, is a `LiftFailure` for each of its
methods the scan lets through, never a body and never a refusal; a refused method keeps its reasons; in a JVM that does
not verify, every such method is a failure that says so (L12, A6).

**The three questions.**
1. *Can a class HotSpot rejects still be lifted?* Not found. Tried: the fault outside the lifted method (an instance
   method the scan refuses, `<clinit>`, a default method, the superclass, a superinterface), the fault in `f` itself
   (`max_stack`, `max_locals`), and rejections that are not the verifier's (a final superclass, a circular chain, a
   class extending an interface, a sealed base that does not permit the class, `java.*` names, class file versions 70,
   44 and the preview bit). All failures. Class file versions change HotSpot's verdict and the lifter follows it:
   `FrameTop` at version 50 is accepted by the fail-over to the old verifier and at 49 the JVM reads no StackMapTable;
   the lifter lifts both and the bodies agree with the JVM. A lying `long` frame at 50 and 49 is accepted by HotSpot and
   fails the lifter's cross-check: the sound side, allowed by L12's second paragraph (printed as `note`).
2. *Can a method be given a body when its class does not verify?* Not found. `Translator.lift` has one caller, after
   `require`; the catch in `liftMethod` wraps only `RuntimeException`/`StackOverflowError`, after `require` has already
   made a `LiftFailure`. The bytes verified are the bytes translated: a lifted class named like a platform class
   (`javax.swing.JButton`) is verified from its own bytes, also when another lifted class of the same call names it in a
   helper method (then `VerifyError` for that class, as on a JVM that defines the same two classes); a class on the class
   path that is not lifted is parent-first, as on a JVM. One loader per call: a failed call leaves nothing behind.
3. *Can linking run code of the class?* Not found. Nine static initializers in the shapes that reach one (superclass,
   interface with a static field initializer and a default method and its implementers, enum, record, lambda in
   `<clinit>`, nest host and member, a `<clinit>` that throws): none ran; each marker shown to fire on initialization.
   The verifier loading 300 class-path classes runs no code (0.6 s).

**`Self`.** Both ways to switch HotSpot's verifier off for a scratch loader (`-Xverify:none`,
`-XX:+UnlockDiagnosticVMOptions -XX:-BytecodeVerificationRemote`) make every method a failure that names the cause. The
flags are per JVM, not per loader, package or class file version, and the canaries go through the same `link` as the
lifted classes; I found no way for `Self` to pass while a lifted class is not verified.

**The side question (an incomplete class path is a failure).** That is the sound side and consistent with the spec as
rewritten; a complete class path lifts the same methods. For M2-T4's Kotlin fixtures the verifier needs only the classes
the *verifier* loads (assignability checks of reference-typed helper methods), so `kotlin-stdlib` on `extract`'s path
suffices; not a matter for this diff.

**Noted, not a finding.** A lifted class named like a platform class outside `java.*` is lifted from its own bytes
(decision "M2-T1c" item 4), while an application class loader given that class path would run the platform's class
instead. The model is of the bytes at hand, which is what the IR document claims; the promise package (M3) should say
that the class path element the entry came from is what is modeled, not what a JVM would load for that name.

**Goldens** unchanged, no `docs/promise/**` change, no new `assumes` word.
