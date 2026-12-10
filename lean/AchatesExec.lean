import AchatesExec.Java.Exn
import AchatesExec.Java.Result
import AchatesExec.Java.Sealed
import AchatesExec.Java.Prim
import AchatesExec.Java.Conv
import AchatesExec.Java.Bool
import AchatesExec.Java.Cmp
import AchatesExec.Java.Array
import AchatesExec.Java.Field
import AchatesExec.Bridge.Json
import AchatesExec.Bridge.Serve
import AchatesExec.Jdk.Arrays
import AchatesExec.Jdk.Integer
import AchatesExec.Jdk.Long
import AchatesExec.Jdk.Kotlin
import AchatesExec.Jdk.Math
import AchatesExec.Jdk.System
import AchatesExec.Sem

/-!
# AchatesExec

The Lean runtime that Achates models run on: Java semantics written over the
Lean-core `BitVec` (PLAN D1), with exact JVMS behavior for the operations in
PLAN §8.

This library is **trusted** (PLAN §1 rule 4, §13). It holds definitions only
(PLAN D7): lemmas, tactics and proofs live in `AchatesProof`, and generated
`Funs`, `Bridge` and `Main` modules import only this library. Its trust comes
from conformance testing against the JVM, so nothing in it may weaken what a
definition means.

Rules for every module in this library (see `CLAUDE.md`):

* It depends on Lean core only: no Mathlib, no Aeneas.
* It contains none of the four keywords that `CLAUDE.md` forbids in
  `lean/AchatesExec.lean` and `lean/AchatesExec/**`, in code or in comments.
  The gate greps for them.
* A performance substitution uses `@[csimp]`, which requires a proof of
  equality with the definition it replaces.

Layout: modules live under `AchatesExec/`. Each module is imported below, so
that `import AchatesExec` gives the whole library. The `globs` entry for this
library in `lakefile.toml` builds every file under `AchatesExec/` whether or
not it is imported here, so `lake build` does not notice a missing import:
`tests/fixtures/review/M0-T3b/RootImportsAllModules.lean` does, in the gate.
A new module is added to the list below in the commit that adds it.

M1 modules (`docs/naming.md`, "Runtime", lists every definition):

* `Java.Exn`: `JExn`, the exception class and its superclass chain (D11), and the
  predefined JDK exception classes.
* `Java.Sealed`: `sealed def`, which declares an operation so that Lean's kernel cannot unfold
  it (and the compiled code still runs its definition). Every operation of the `Java`
  namespace below is a `sealed def` (`docs/naming.md`, "Sealed definitions").
* `Java.Result`: `JResult` (`ok | throw | div`), its `Monad` and `LawfulMonad`
  instances, and the `Lean.Order` instances with `div` at the bottom (D2).
* `Java.Prim`: `JInt`, `JLong` and the `int` and `long` operations (D1).
* `Java.Conv`: `i2l` and `l2i`.
* `Java.Bool`: `ofBool` and `toBool`, the boolean boundary (D10).

M2 modules:

* `Java.Cmp`: `lcmp` and the six signed `int` comparisons `icmpeq` to `icmple`, which an `if` of the
  IR tests (`docs/ir-spec.md` 3.2.1 and 3.2.2).

* `Bridge.Json`: the reader and writer of the value format (`docs/value-format.md`, PLAN D9):
  what crosses between a model executable and the harness. It imports `Init` only.
* `Bridge.Serve`: the command line of a generated model executable (`--list`, or a method id and
  the lines on stdin), written once so that a generated `Main` is only its registry.

M3 modules:

* `Java.Array`: `JArray` (D4), `JArrayRef` (a reference, `none` is `null`), and the array operations
  (`iaload` … `aastore`, `arraylength`, `newarray<T>`, `multianewarray<T>`, the checks `checkNonnull`,
  `checkIndex`, `checkNewsize`, the null tests `isnull`, `notnull`; `docs/naming.md`, "Arrays (M3)").
  `Java.Conv` gains `i2b`, `i2s`, `i2c` and the six conversions at the boundary of a narrow type.
* `Bridge.Json` (M3-T16b) reads and writes the values of M3: `B`, `S`, `C`, arrays of every primitive type
  with up to 30 dimensions (`null` for a null array or row), `void` outcomes and `post` (`docs/value-format.md`
  sections 2 to 4 and 6), with the Java codec's refusals. Its typed layer by format type (`Ty.toType`, `Args`,
  `Comps`, `respondOn`) is what a generated entry calls for methods over those types. An object of *n* members
  is read in time proportional to *n* (`Std.Data.HashSet`).

M4 modules:

* `Java.Field` (M4-T1e): the field operations, `getfield` and `putfield` with a variant for each of the
  narrow types `Z`, `B`, `S`, `C` (`docs/naming.md`, "Fields (M4)"). An object is a structure that the
  emitter declares and a reference to it is `Option C`, so the runtime holds the null test and the
  narrowing of a field access and no class. `Java.Exn` is unchanged: an exception is its class, an
  application exception class is `JExn.sub` of its superclass's value, and no constructor of an
  exception is an operation (`docs/naming.md`, "Exceptions", `docs/ir-spec.md` L35).

M5 modules:

* `Jdk.Arrays`, `Jdk.Integer`, `Jdk.Long`, `Jdk.Math`, `Jdk.System`: the 29
  admitted JDK models of IR 7.2, with the signatures of `docs/naming.md`.
  Each public model is sealed and returns `JResult`; no range fill is modeled.

M6 modules:

* `Jdk.Integer` and `Jdk.Long` gain the seven unsigned rows of IR 7.2.
* `Jdk.Kotlin` holds the seven scalar standard-library models of IR 7.2:
  the four unboxed constructors, signed int comparison and two unsigned comparisons.
  Every model returns `JResult` and is sealed, as the M5 models are.
-/
