import AchatesProof.Tv.Static
import AchatesProof.Tv.ReadIndex
import AchatesProof.Tv.PreparedConstants

/-! The fixed static-slot context contains only document data. Entry heaps,
assumptions and mutable views are supplied separately at each use. -/
namespace Sem.Tv

theorem constantsCoverReads_index (doc : Ir.Doc) (id : String) (keys : List FieldKey)
    (indexed : reads doc id = keys)
    (covered : keys.all (fun key => doc.constants.any fun c => decide (constantKey c = key)) = true) :
    constantsCoverReads doc id = true := by
  unfold constantsCoverReads
  rw [indexed]
  exact covered

end Sem.Tv

namespace AchatesProof.Tv.StaticFacts
open Lean Meta

private initialize covers : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

def coverage (doc id : Expr) : MetaM Expr := do
  let id ← withTransparency .all <| whnf id
  if let some fact ← PreparedStatic.find? doc id then
    unless fact.value do throwError "tv.static.coverage.false"
    return fact.equation
  if (← Source.find? (← mkAppM ``Sem.Ir.Doc.methods #[doc])).isSome then
    throwError "tv.static.coverage.unprepared"
  let query ← mkAppM ``Sem.Tv.constantsCoverReads #[doc,id]
  if let some proof ← ClosedMetadata.find? covers query then return proof
  let (keys,indexed) ← ReadIndex.equation doc id
  let prepared ← mkAppM ``Sem.Tv.constantsCoverReads_index #[doc,id,keys,indexed]
  let premise := (← inferType prepared).bindingDomain!
  let check := premise.getAppArgs[1]!
  let covered ← DocumentFacts.equation check (mkConst ``Bool.true)
  let proof ← DocumentFacts.proof (mkApp prepared covered)
  ClosedMetadata.remember covers query proof
  return proof

end AchatesProof.Tv.StaticFacts
