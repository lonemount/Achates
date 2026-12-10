import AchatesProof.Tv.Source

/-! Establish a completion bound without reducing the caller's fuel. Only a
literal or the document's exact class-count expression is supported; zero
bounds work for every symbolic fuel. Missing shapes are refused. -/
namespace AchatesProof.Tv.PreparedClassFuel
open Lean Meta

theorem at_document (doc : Sem.Ir.Doc) (count steps : Nat)
    (length : doc.classes.length = count) (bound : steps ≤ count + 1) :
    steps ≤ doc.classes.length + 1 := by rw [length]; exact bound

def bound (doc : Expr) (steps : Nat) (fuel : Expr) : MetaM Expr := do
  if steps == 0 then return ← mkAppM ``Nat.zero_le #[fuel]
  if let some count := (fuel.nat?.orElse fun _ => fuel.rawNatLit?) then
    unless steps ≤ count do throwError "tv.class.fuel.bound"
    return ← mkDecideProof (← mkAppM ``LE.le #[mkNatLit steps, fuel])
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  let count ← Source.getStaged source
  let length ← mkAppM ``List.length #[source]
  let expected ← mkAppM ``HAdd.hAdd #[length, mkNatLit 1]
  unless fuel.consumeMData == expected do throwError "tv.class.fuel.unprepared"
  unless steps ≤ count.size + 1 do throwError "tv.class.fuel.bound"
  let checked ← mkDecideProof (← mkAppM ``LE.le
    #[mkNatLit steps, ← mkAppM ``HAdd.hAdd #[count.length, mkNatLit 1]])
  mkAppM ``at_document #[doc, count.length, mkNatLit steps, count.lengthEquation, checked]

end AchatesProof.Tv.PreparedClassFuel
