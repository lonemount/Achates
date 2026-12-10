import AchatesProof.Templates
import ReviewM8T5e.Models.Sealed.Funs

/- F5 (round 3): an honest statement that relates two methods, which the command must accept.
   M8-T5:docs/promise/proof-templates.md, 3.4: the consumer's function "may call other models of the same package,
   which is how a consumer relates two methods"; section 2 (the reach rule): "Other models of the package, the
   package's `Types` and `Consts`, the library and Lean's own constants are allowed".

   The models are the emitter's golden for spec.ObjSealedResult (javac), copied under ReviewM8T5e.Models.Sealed.
   `makeCircle` and `makeLocal` each end with the same `match «#A0» with | none => none | some value => some (…)` on an
   `Option spec.Circle.«#T»`. Lean's match compiler keeps a per-module cache of matchers by value
   (`Lean.Meta.Match.mkMatcherAuxDefinition`, `matcherExt`), so `makeLocal`'s value uses the matcher that Lean made
   for `makeCircle`: `spec.ObjSealedResult.makeCircle.match_1`. That constant is in the model's own module and under
   a declared generated constant (`makeCircle`), so the round-3 `modelReachRoots` makes it a forbidden root for the
   model `makeLocal`. A matcher holds no method's code (it is a `casesOn` with the arms as parameters). Every hole
   that calls `makeCircle`, or a model that calls it (`viaCallee`, `useResult`), then reaches the root and is
   refused: "hole reach rule: reaches model declaration spec.ObjSealedResult.makeCircle.match_1".

   The consumer's function below does its own work (it subtracts one) and calls the other model `viaCallee`, which
   adds one and calls `makeCircle`. Neither reaches `makeLocal` or a name under it. -/
namespace ReviewM8T5e.F5Shared

-- The consumer's function: makeLocal n is viaCallee (n - 1).
def throughCallee (n : JInt) : JResult (Option spec.Shape.«#T») :=
  _root_.spec.ObjSealedResult.viaCallee (Java.isub n 1#32)

achates_theorem equivModel localIsCallee (n : JInt) where
  (pre := fun _ => True) (model := _root_.spec.ObjSealedResult.makeLocal)
  fn := (throughCallee) := by
  have h : Java.iadd (Java.isub n 1#32) 1#32 = n := by
    simp only [Java.iadd, Java.iadd.holder.eq, Java.iadd.real, Java.isub, Java.isub.holder.eq, Java.isub.real,
      BitVec.sub_add_cancel]
  simp only [throughCallee, spec.ObjSealedResult.viaCallee, spec.ObjSealedResult.makeLocal,
    spec.ObjSealedResult.makeCircle, h]
  generalize spec.Circle.new (some spec.Circle.«#zero») n = c
  cases c <;> rfl
achates_witness equivModel localIsCallee 0#32

-- The schema instance, as the command gives it.
example : ∀ (n : JInt), (fun _ => True) n →
    throughCallee n = spec.ObjSealedResult.makeLocal n := localIsCallee

end ReviewM8T5e.F5Shared
