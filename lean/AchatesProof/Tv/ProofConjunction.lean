import AchatesProof.Tv.Induction

/-! Ordered, balanced conjunctions of contextual targets. A node reads two
child types; proof construction and projection do not infer an aggregate
to rediscover its children. The kernel still checks every resulting term. -/
namespace AchatesProof.Tv.ProofConjunction
open Lean Meta

inductive Tree where
  | leaf (type : Expr)
  | branch (size : Nat) (type : Expr) (left right : Tree)
  deriving Inhabited

def Tree.type : Tree → Expr
  | .leaf type | .branch _ type _ _ => type

def Tree.size : Tree → Nat
  | .leaf _ => 1
  | .branch size _ _ _ => size

private partial def buildRange (types : Array Expr) (start count : Nat) : Tree :=
  if count == 1 then .leaf types[start]!
  else
    let leftCount := count / 2
    let left := buildRange types start leftCount
    let right := buildRange types (start + leftCount) (count - leftCount)
    .branch count (mkApp2 (mkConst ``And) left.type right.type) left right

def build (types : Array Expr) : MetaM Tree := do
  if types.isEmpty then throwError "empty semantic method induction"
  for type in types do
    unless ← isProp type do throwError "semantic method induction target is not a proposition"
  return buildRange types 0 types.size

private def Tree.proofAt (tree : Tree) (proofs : Array Expr) (start : Nat) : MetaM (Expr × Expr) := do
  match tree with
  | .leaf _ => return (← inferType proofs[start]!, proofs[start]!)
  | .branch _ _ left right =>
    let (leftType,leftProof) ← left.proofAt proofs start
    let (rightType,rightProof) ← right.proofAt proofs (start + left.size)
    return (mkApp2 (mkConst ``And) leftType rightType,
      mkApp4 (mkConst ``And.intro) leftType rightType leftProof rightProof)

/-- Use this tree's shape, with the supplied proofs' own leaf types. An
induction step observes the functional at its approximant; its conclusion
therefore has different leaf types from the induction hypothesis. -/
def Tree.proof (tree : Tree) (proofs : Array Expr) : MetaM Expr := do
  unless proofs.size == tree.size do throwError "semantic method induction proof count differs"
  return (← tree.proofAt proofs 0).2

private def Tree.projectAt (tree : Tree) (proof : Expr) (index : Nat) : Expr :=
  match tree with
  | .leaf _ => proof
  | .branch _ _ left right =>
    if index < left.size then left.projectAt (.proj ``And 0 proof) index
    else right.projectAt (.proj ``And 1 proof) (index - left.size)

def Tree.project (tree : Tree) (proof : Expr) (index : Nat) : MetaM Expr := do
  unless index < tree.size do throwError "semantic method induction projection index"
  return tree.projectAt proof index

private def Tree.projectAll (tree : Tree) (proof : Expr) (out : Array Expr) : Array Expr :=
  match tree with
  | .leaf _ => out.push proof
  | .branch _ _ left right =>
    right.projectAll (.proj ``And 1 proof) (left.projectAll (.proj ``And 0 proof) out)

def Tree.projections (tree : Tree) (proof : Expr) : Array Expr :=
  tree.projectAll proof #[]

/-- Each leaf is checked independently against the ordinary function order.
At a join, only the two child certificates are combined. -/
def Tree.admissible (tree : Tree) (approx : Expr)
    (prepared : Nat → Option Expr := fun _ => none) (start : Nat := 0) : MetaM Expr := do
  match tree with
  | .leaf type =>
    if let some proof := prepared start then return proof
    Induction.admissible (← mkLambdaFVars #[approx] type)
  | .branch _ _ left right =>
    let leftMotive ← mkLambdaFVars #[approx] left.type
    let rightMotive ← mkLambdaFVars #[approx] right.type
    mkAppM ``Lean.Order.admissible_and
      #[leftMotive, rightMotive, ← left.admissible approx prepared start,
        ← right.admissible approx prepared (start + left.size)]

private def Tree.splitInto (tree : Tree) (goal : MVarId) (out : Array MVarId) : MetaM (Array MVarId) := do
  match tree with
  | .leaf _ => return out.push goal
  | .branch _ _ left right =>
    let [leftGoal, rightGoal] ← goal.apply (mkConst ``And.intro)
      | throwError "recursive forward step expected a conjunction"
    right.splitInto rightGoal (← left.splitInto leftGoal out)

/-- Return all leaf goals in the same order as the target and projections. -/
def Tree.split (tree : Tree) (goal : MVarId) : MetaM (Array MVarId) :=
  tree.splitInto goal #[]

end AchatesProof.Tv.ProofConjunction
