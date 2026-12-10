# Reviewer fixtures for M2-T1c (`frontend/lift`, the JVM's verifier first)

Filed by the reviewer on 2026-10-01 against branch `M2-T1c`. Verdict in `docs/reviews/M2-T1c.md`.

**Property.** For every method the lifter gives a body, the pinned JVM's verifier has accepted the method's class, linked
from the very bytes the lifter translates, in a scratch loader that sees the JDK and the class path as an application
class loader would; no `<clinit>` and no other code of any class ran. A class the JVM rejects (verification, format,
version, loading) is a `LiftFailure` for each of its methods the scan lets through, never a body and never a refusal; a
refused method keeps its reasons. In a JVM that does not verify, every such method is a failure that says so
(`docs/ir-spec.md` L12 "The verifier comes first", A6; decision "M2-plan" item 3; decision "M2-T1c").

**Run.** `tests/fixtures/review/M2-T1c/run.sh [<repo root>]` (about 20 s; the gate runs it). Needs `java`, `javac` (the
pinned JDK 21) and Gradle (it builds `frontend/lift` and `frontend/ir` and takes the pinned ASM and Jackson jars from a
Gradle dependency cache, as `tests/fixtures/review/M1-T2/run.sh` does). `tools/Drive.java` is the reviewer's driver: it
calls `achates.lift.Lifter` on classes compiled in process by `javac` or assembled with ASM, and asks HotSpot about the
same class another way (define it in a loader of the driver's own, initialize it, call the method). The two must agree:
HotSpot rejects ⇒ the lifter fails; HotSpot accepts ⇒ the lifter gives a body (where `exact`), and the body agrees with
the JVM on the edge values of its parameters (the interpreter of `docs/ir-spec.md` section 4, as in M1-T2's driver).
`achates evidence` does not exist yet (M3).

**Header.** `NoInit.java` starts with the `// achates-fixture` marker and a `docs/fixture-format.md` v2 header
(`source: promoted:review-M2-T1c`, `feature: NoInit`, `milestone: M2`, `compilers: javac`, `verdict: ACCEPT`,
`evidence: diff+monitor`, one `method:` part per judged method). The files under `tools/` carry no marker.
`NoInitBoom#f(I)I` is no part: `tools/Drive.java` lifts it by name, but an ACCEPT part's only evidence runs the method on
the JVM, and `NoInitBoom` never initializes (`ExceptionInInitializerError` on every call), so the harness can produce
none for it. Found by M2-S1 when the fixture became active (`docs/runs/M2.md`); the part was dropped on 2026-10-01, and
the property the file pins (nothing initialized while linking) is Drive's marker check, not the part.

| What | What it pins | On the branch |
|---|---|---|
| `NoInit.java` (`noinit`) | Linking initializes nothing, in every shape that reaches a static initializer: a superclass with `<clinit>`; an interface with a static field initializer and a default method, and two classes that implement it (the JVM initializes such an interface with them); an enum; a record; a static field holding a lambda (`invokedynamic` in `<clinit>`); a nest host and a nest member with a private static method; a `<clinit>` that throws. Nine markers, none set after lifting eight methods in one call; each marker shown to be set when its class is initialized on the JVM; the lifted bodies agree with the JVM. | passes |
| `whole` | A sound `f(I)I` in a class HotSpot does not link, with the fault somewhere else: an instance method the scan would refuse; `<clinit>`; a default method of the lifted interface; the superclass; a superinterface; `max_stack` too small (f itself); `max_locals` smaller than the arguments (`ClassFormatError`); a `final` superclass; a circular superclass chain; a class whose superclass is an interface (`IncompatibleClassChangeError`s). Each is a failure, as the JVM rejects it; the sound control is lifted. | passes |
| `versions` | The JVM's verdict changes with the class file version and the lifter follows it. `FrameTop` at 65: rejected, failure. At 50 HotSpot falls over to the old inference verifier (`FailOverToOldVerifier`), which ignores frames: accepted, lifted, agrees with the JVM. At 49 HotSpot reads no StackMapTable: accepted, lifted, agrees. A lying `long` frame at 50 and at 49: HotSpot accepts, the lifter's own cross-check fails (printed as `note`: the sound side, allowed by L12's second paragraph). A sound method at 45: lifted; a broken one at 45: the old verifier rejects it, failure. The preview bit, version 70 and version 44: `UnsupportedClassVersionError`, failure. | passes |
| `many` | A class whose verification loads 300 classes of the class path (150 `pick(Sub): Base` helper methods beside `f`): lifted, about 0.6 s. `Sub77` missing: failure, `NoClassDefFoundError`. `Sub77` no longer a `Base77`: `VerifyError`, failure, for `f`. | passes |
| `names` | Lifted classes named `sun.misc.Fake`, `jdk.internal.misc.Fake`, `javax.swing.JButton` are verified from their own bytes and lifted (a JVM defines them in a custom loader too); `java.util.Fake` and `java.lang.invoke.Fake` are failures (the JVM refuses the package). A helper method over two platform classes (`javax.sql.DataSource` as a `CommonDataSource`) lifts `f`; a fake `javax.sql.DataSource` on the class path that is not lifted does not shadow the platform's (parent first, as on a JVM); two class-path helpers `P`, `Q` unrelated: failure; `P extends Q`: lifted. `Uses3.g` returns a `javax.swing.JButton` as an `AbstractButton`: alone, lifted (the platform's `JButton`); with a lifted `javax.swing.JButton` (a plain class) in the same call, the verifier sees the lifted one, `VerifyError`, failure for `Uses3#f`, and the JVM agrees in a loader that defines the same two classes; `Uses3` alone with that `JButton` on the class path but not lifted: the platform's wins, lifted. | passes |
| `twice` | One scratch loader per `Lifter.lift` call: a failed call on `t.Bad` leaves nothing for the next call on `t.Good`; two entries of one class in one call are both lifted; `Good` then `Bad` in one call fails and names `t.Bad#f(I)I`. | passes |
| `sealed` | A class the JVM refuses to *load*, not to verify: `Sub extends Base` where `Base` is `sealed` and does not permit it (`IncompatibleClassChangeError`): failure; the open `Base`: lifted. | passes |
| `noverify` | The driver again in a child JVM with `-Xverify:none`, and with `-XX:+UnlockDiagnosticVMOptions -XX:-BytecodeVerificationRemote`: in both, `FrameTop` (which that JVM runs) and a sound class are failures that say "cannot stand for the pinned JVM's verifier". | passes |

**Noted for the promise package (M3).** A class whose `<clinit>` throws has a static method `f` the JVM never returns
from, while its model is the body (`x + 3`). PLAN §7 and `docs/fixture-format.md` section 4 judge a `<clinit>` on a
reader of a static (`CLINIT_SIDE_EFFECT`), and `f` reads none, so as planned `f` is an ACCEPT. The package has to say
either that a class whose initialization fails (or has side effects) is outside the promise, as an assumption word, or
that it is a reason code on every method of the class. The M2 harness reports an error for such a method, which is the
honest outcome at M2 (no checker yet), not a defect: no fixture is filed against the tool for it.

**Tried, not broken (no fixture beyond the above):** a path from `Lifter.lift` to `Translator.lift` that skips
`require` (there is one caller, after the refusal and before the analysis; `liftMethod` catches `RuntimeException` and
`StackOverflowError` only, and `require` has already turned the JVM's errors into a `LiftFailure`); the bytes verified
being other than the bytes translated (`Lifter.lift` passes its `bytes` map; the scratch loader defines a lifted class
from it before asking the parent); `Self` fooled by a JVM that verifies the canaries and not the lifted class (the two
go through one `link` method in one loader kind; the flags that switch the verifier off are per JVM, not per loader or
package, and both are caught above).

## M5-T1-f1, step 1a4 (2026-10-11)

Brought to L12 as M5-T1-f1 wrote it (G2, G6). `names`: a lifted class whose name the pinned image has (`javax.swing.JButton`) is
L12's failure of the tool by name ("A name the pinned image has cannot stand for C's class-path bytes"); the driver's own loader
defines the lifted bytes first, but the program's JVM runs the image's class, so the old exact "lifted" line read the driver, not the
program. With `Uses3` in the same call, `Uses3`'s link sees the platform's `JButton` (the loader answers a name the image has from
the platform loader), as the program's JVM does (judged with `Uses3` from the class path and `JButton` the image's): the run stops
on `JButton`'s id in either order of the entries. `versions`: a class at major 50 (50.0, and 50.1 added) is refused by step 1's
class row with `VERIFIER_CHOICE` and no `at`, whatever HotSpot answers; the two 50.0 lines were notes ("the sound side").
