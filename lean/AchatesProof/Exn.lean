import AchatesExec

/-!
# Exceptions in the M4 runtime (D11, decision "M4-T1e")

`AchatesExec/Java/Exn.lean` holds the class and its chain (`JExn`), the twelve predefined classes and
`JExn.sub`; the chains of the twelve against the JDK are in `AchatesProof/Runtime.lean`, section 0. What
M4 adds is how an *application* exception class is a value: `JExn.sub` of its superclass's value
(`docs/naming.md`, "Exceptions"). This file states the two properties that the rest of the pipeline
relies on:

* **A chain is the parent's** (`sub_cls`, `sub_supers`), so a chain built by `sub` from a predefined
  constant ends in `java.lang.Object` and contains every class between the class and the constant
  (`sub_ends_in_object`): a class cannot be a subclass of one that its parent is not a subclass of.
* **No model throws an `Error`** (`docs/promise/assumptions.md` section 5, decision "M3-T9c"): none of
  the twelve is `java.lang.Error` or has it in its chain, and `sub` keeps that unless the name it is
  given is `java.lang.Error` (`noError_sub`). The lifter gives `sub` an analysed class name only, and an
  analysed class has `Error` in its chain only through a class that reaches no predefined constant, which
  it refuses (`docs/ir-spec.md` 2.6 and L35), so every `sub` the emitter writes starts from a constant.
-/

namespace AchatesProof.Exn

/-- `true` when the class is not `java.lang.Error` and has no such class among its superclasses. -/
def noError (e : JExn) : Bool :=
  e.cls != "java.lang.Error" && !e.supers.contains "java.lang.Error"

theorem sub_cls (c : String) (p : JExn) : (JExn.sub c p).cls = c := rfl

theorem sub_supers (c : String) (p : JExn) : (JExn.sub c p).supers = p.cls :: p.supers := rfl

/-- A chain built by `sub` ends where the parent's does: `java.lang.Object`. -/
theorem sub_ends_in_object (c : String) (p : JExn) (h : p.supers.getLast? = some "java.lang.Object") :
    (JExn.sub c p).supers.getLast? = some "java.lang.Object" := by
  cases hs : p.supers with
  | nil => simp [hs] at h
  | cons x xs => simp [JExn.sub, hs, List.getLast?_cons_cons] at h ⊢; exact h

/-- `sub` gives a class with no `Error` in its chain exactly when the name is not `java.lang.Error` and
the parent has none. -/
theorem noError_sub (c : String) (p : JExn) :
    noError (JExn.sub c p) = true ↔ c ≠ "java.lang.Error" ∧ noError p = true := by
  simp only [noError, JExn.sub, Bool.and_eq_true, bne_iff_ne, ne_eq, Bool.not_eq_true', List.contains_cons,
    Bool.or_eq_false_iff, beq_eq_false_iff_ne]
  constructor
  · rintro ⟨h1, h2, h3⟩; exact ⟨h1, fun h => h2 h.symm, h3⟩
  · rintro ⟨h1, h2, h3⟩; exact ⟨h1, fun h => h2 h.symm, h3⟩

/-- The twelve predefined classes of D11. -/
def predefined : List JExn :=
  [JExn.throwable, JExn.exception, JExn.runtimeException, JExn.nullPointerException,
    JExn.arithmeticException, JExn.indexOutOfBoundsException, JExn.arrayIndexOutOfBoundsException,
    JExn.negativeArraySizeException, JExn.arrayStoreException, JExn.illegalArgumentException,
    JExn.illegalStateException, JExn.unsupportedOperationException]

#guard predefined.length = 12
#guard predefined.all noError
#guard predefined.all (fun e => e.supers.getLast? == some "java.lang.Object")
-- Throwable is the top: every class has it in its chain, and it has only Object.
#guard predefined.all (fun e => e.cls == "java.lang.Throwable" || e.supers.contains "java.lang.Throwable")
#guard JExn.throwable.supers == ["java.lang.Object"]

/-- No predefined class has `Error` in its chain. -/
theorem noError_predefined : predefined.all noError = true := by decide

-- An application class under a predefined one, and one under that: the chain is the parent's, first the parent.
#guard (JExn.sub "p.A$MyExn" JExn.runtimeException).supers ==
  ["java.lang.RuntimeException", "java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]
#guard (JExn.sub "p.B" (JExn.sub "p.A$MyExn" JExn.illegalStateException)).supers ==
  ["p.A$MyExn", "java.lang.IllegalStateException", "java.lang.RuntimeException", "java.lang.Exception",
    "java.lang.Throwable", "java.lang.Object"]
#guard noError (JExn.sub "p.B" (JExn.sub "p.A$MyExn" JExn.illegalStateException))
#guard !noError (JExn.sub "java.lang.Error" JExn.throwable)
#guard !noError (JExn.sub "p.E" (JExn.sub "java.lang.Error" JExn.throwable))

end AchatesProof.Exn
