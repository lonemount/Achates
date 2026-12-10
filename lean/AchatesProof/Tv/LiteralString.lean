import AchatesProof.Tv.ClosedMetadata

/-! Literal string membership certificates avoid String.decEq's UTF-8 array
comparison. Unequal literals use Lean's differing-character proof builder. -/
namespace AchatesProof.Tv.LiteralString
open Lean Meta

theorem contains_head (head : String) (tail : List String) :
    (head :: tail).contains head = true := by simp

theorem contains_ne (head key : String) (tail : List String) (b : Bool)
    (different : key ≠ head) (rest : tail.contains key = b) :
    (head :: tail).contains key = b := by
  simp only [List.contains_cons,beq_eq_false_iff_ne.mpr different,Bool.false_or,rest]

private partial def elements (xs : Expr) : MetaM (List Expr) := do
  let xs ← withTransparency .all <| whnf xs
  if xs.isAppOf ``List.nil then return []
  unless xs.isAppOfArity ``List.cons 3 do throwError "expected a literal string list"
  return xs.getAppArgs[1]! :: (← elements xs.getAppArgs[2]!)

/-- Return the Boolean and a standard proof of exactly the original contains
query. The native comparison chooses a proof; it never justifies an equation. -/
private initialize membership : EnvExtension (ClosedMetadata.Cache (Bool × Expr)) ←
  ClosedMetadata.register (Bool × Expr)

def contains (xs key : Expr) : MetaM (Bool × Expr) := do
  let query := mkApp xs key
  if let some result ← ClosedMetadata.find? membership query then return result
  let .lit (.strVal text) := key | throwError "expected a literal string key"
  let rec go (items : List Expr) : MetaM (Bool × Expr) := do
    match items with
    | [] =>
      return (false,← mkEqRefl (mkConst ``Bool.false))
    | head :: tail =>
      let .lit (.strVal name) := head | throwError "expected a literal string member"
      let rest ← mkListLit (mkConst ``String) tail
      if text == name then return (true,mkAppN (mkConst ``contains_head) #[head,rest])
      let (value,proof) ← go tail
      let different ← mkStringLitNeProof text name
      return (value,mkAppN (mkConst ``contains_ne) #[head,key,rest,toExpr value,different,proof])
  let result ← go (← elements xs)
  ClosedMetadata.remember membership query result
  return result

end AchatesProof.Tv.LiteralString
