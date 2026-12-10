import AchatesProof.Tv.DocumentFacts
import AchatesProof.Tv.KeyCode
import Std.Data.TreeSet.Raw

/-! A checked set of closed names, sharing the immutable subtrees of each update. -/
namespace AchatesProof.Tv.CheckedNameSet
open Lean Meta

abbrev Names := Std.TreeSet.Raw Nat compare
private abbrev Tree := Std.DTreeMap.Internal.Impl Nat (fun _ => Unit)

def empty : Names := ∅
private def getTree (s : Names) : Tree := s.inner.inner.inner
private def putTree (t : Tree) : Names := ⟨⟨⟨t⟩⟩⟩
private def insertKey (s : Names) (key : Nat) : Names := s.insert key

def insert (s : Names) (name : String) : Names := insertKey s (KeyCode.encode name)
def contains (s : Names) (name : String) : Bool := s.contains (KeyCode.encode name)

@[simp] theorem contains_empty (name : String) : contains empty name = false := rfl

theorem contains_insert (before after : Names) (name target : String)
    (wf : before.WF) (update : insert before name = after) :
    contains after target = ((name == target) || contains before target) := by
  rw [← update]
  simp only [contains, insert, insertKey, Std.TreeSet.Raw.contains_insert wf]
  have same : (compare (KeyCode.encode name) (KeyCode.encode target) == .eq) =
      (KeyCode.encode name == KeyCode.encode target) := by
    apply Bool.eq_iff_iff.mpr
    simp only [beq_iff_eq]
    exact ⟨Std.LawfulEqCmp.eq_of_compare, fun h => h ▸ Std.ReflCmp.compare_self⟩
  rw [same, KeyCode.beq]

private theorem empty_wf : empty.WF := Std.TreeSet.Raw.WF.emptyc

private theorem insert_wf (before after : Names) (name : String)
    (wf : before.WF) (update : insert before name = after) : after.WF :=
  update ▸ wf.insert

structure State where
  value : Expr
  wf : Expr

def initial : State := {value := mkConst ``empty, wf := mkConst ``empty_wf}

/-- Leave existing named subtrees as constants so a subsequent update can
unfold just the tree's update path. -/
private partial def compact (tree : Expr) : MetaM Expr := do
  if tree.isConst then return tree
  let tree ← withTransparency .all <| whnf tree
  if tree.isAppOfArity ``Std.DTreeMap.Internal.Impl.leaf 2 then return tree
  unless tree.isAppOfArity ``Std.DTreeMap.Internal.Impl.inner 7 do
    throwError "tv.name.index.tree"
  let args := tree.getAppArgs
  let left ← compact args[5]!
  let right ← compact args[6]!
  let size ← withTransparency .all <| Meta.reduce args[2]!
  DocumentFacts.namedValue
    (mkAppN tree.getAppFn #[args[0]!, args[1]!, size, args[3]!, args[4]!, left, right])

def append (before : State) (name : Expr) : MetaM (State × Expr) := do
  let .lit (.strVal text) ← withTransparency .all <| whnf name
    | throwError "tv.name.index.key"
  let key := mkNatLit (KeyCode.encode text)
  let encoded ← DocumentFacts.equation (mkApp (mkConst ``KeyCode.encode) name) key
  let addKey := mkApp (mkConst ``insertKey) before.value
  let inserted := mkApp addKey key
  let fromName ← mkCongrArg addKey encoded
  let present ← mkAppM ``Std.TreeSet.Raw.contains #[before.value, key]
  if (← withTransparency .all <| whnf present).isConstOf ``Bool.true then
    let unchanged ← DocumentFacts.equation inserted before.value
    return (before, ← DocumentFacts.proof (← mkEqTrans fromName unchanged))
  let tree ← compact (mkApp (mkConst ``getTree) inserted)
  let value ← DocumentFacts.namedValue (mkApp (mkConst ``putTree) tree)
  let reduced ← DocumentFacts.equation inserted value
  let equation ← DocumentFacts.proof (← mkEqTrans fromName reduced)
  let wf ← DocumentFacts.proof (mkAppN (mkConst ``insert_wf)
    #[before.value, value, name, before.wf, equation])
  return ({value, wf}, equation)

def lookup (state : State) (name : Expr) : MetaM (Bool × Expr) := do
  let query := mkApp2 (mkConst ``contains) state.value name
  let result ← withTransparency .all <| whnf query
  unless result.isConstOf ``Bool.true || result.isConstOf ``Bool.false do
    throwError "tv.name.index.result"
  return (result.isConstOf ``Bool.true, ← DocumentFacts.equation query result)

end AchatesProof.Tv.CheckedNameSet
