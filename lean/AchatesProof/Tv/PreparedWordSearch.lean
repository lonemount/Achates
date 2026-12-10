import AchatesProof.Tv.PreparedClassWords
import AchatesProof.Tv.SourceContains
import AchatesProof.Tv.SourceUncons

/-! Explicit, one-class search steps and separately composed completion
proofs. No command executes a closure loop. A false result is admitted only
at an empty queue, never at exhausted fuel. -/
namespace Sem.Tv.PreparedWordSearch
open Ir ExpectedWords

theorem leaf_transport (doc : Doc) (todo next seen nextSeen : List String)
    (steps : Nat) (result : Bool) (queue : todo = next) (visited : seen = nextSeen)
    (checked : LeafResult doc next nextSeen steps result) :
    LeafResult doc todo seen steps result := by rw [queue, visited]; exact checked

theorem node_transport (doc : Doc) (todo next seen nextSeen : List String)
    (steps : Nat) (result : Bool) (queue : todo = next) (visited : seen = nextSeen)
    (checked : NodeResult doc next nextSeen steps result) :
    NodeResult doc todo seen steps result := by rw [queue, visited]; exact checked

theorem seen_join (single seen joined : List String) (name : String)
    (head : single = [name]) (join : joined = [single, seen].flatten) :
    joined = name :: seen := by rw [join, head]; simp

def fields (c : Class) : List String := c.fields.flatMap (wordsTypeNames ·.ty)
def children (c : Class) : List String := c.sealed.getD []

theorem leaf_queue (c : Class) (rest childNames fields joined : List String)
    (sealedEq : children c = childNames) (fieldsEq : PreparedWordSearch.fields c = fields)
    (join : joined = [rest, childNames, fields].flatten) :
    joined = rest ++ c.sealed.getD [] ++ c.fields.flatMap (wordsTypeNames ·.ty) := by
  rw [join, ← sealedEq, ← fieldsEq]
  simp [children, PreparedWordSearch.fields, List.append_assoc]

theorem node_queue (c : Class) (rest fields joined : List String)
    (fieldsEq : PreparedWordSearch.fields c = fields)
    (join : joined = [rest, fields].flatten) :
    joined = rest ++ c.fields.flatMap (wordsTypeNames ·.ty) := by
  rw [join, ← fieldsEq]
  simp [PreparedWordSearch.fields]

theorem bound (steps fuel size : Nat) (checked : fuel = size) (enough : steps ≤ size) :
    steps ≤ fuel := by rw [checked]; exact enough

end Sem.Tv.PreparedWordSearch

namespace AchatesProof.Tv.PreparedWordSearch
open Lean Meta

inductive Kind where
  | leaf | node
  deriving BEq

private def resultName : Kind → Name
  | .leaf => ``Sem.Tv.ExpectedWords.LeafResult
  | .node => ``Sem.Tv.ExpectedWords.NodeResult

private def lemma (kind : Kind) (leaf node : Name) : Name :=
  if kind == .leaf then leaf else node

private def query (kind : Kind) (doc todo seen : Expr) : Expr :=
  mkAppN (mkConst (resultName kind)) #[doc, todo, seen]

private def ensureClosed (key : Expr) : MetaM Unit := do
  if key.hasFVar || key.hasMVar || key.hasLooseBVars then throwError "tv.words.search.open"

structure Completion where
  steps : Nat
  result : Bool
  proof : Expr

structure Transition where
  todo : Expr
  seen : Expr
  /-- For all completed suffixes, consume precisely this one step. -/
  advance : Expr

private initialize completed : EnvExtension (ClosedMetadata.Cache Completion) ←
  ClosedMetadata.register Completion
private initialize transitions : EnvExtension (ClosedMetadata.Cache Transition) ←
  ClosedMetadata.register Transition
private initialize equations : EnvExtension (ClosedMetadata.Cache (Bool × Expr)) ←
  ClosedMetadata.register (Bool × Expr)

def get (kind : Kind) (doc todo seen : Expr) : CoreM Completion := do
  let some fact ← ClosedMetadata.find? completed (query kind doc todo seen)
    | throwError "tv.words.search.incomplete"
  return fact

def isComplete (kind : Kind) (doc todo seen : Expr) : CoreM Bool :=
  return (← ClosedMetadata.find? completed (query kind doc todo seen)).isSome

def next (kind : Kind) (doc todo seen : Expr) : CoreM Transition := do
  let some fact ← ClosedMetadata.find? transitions (query kind doc todo seen)
    | throwError "tv.words.search.step.unprepared"
  return fact

private def transport (kind : Kind) (doc todo next seen nextSeen steps result queue visited
    proof : Expr) : MetaM Expr :=
  mkAppM (lemma kind ``Sem.Tv.PreparedWordSearch.leaf_transport
    ``Sem.Tv.PreparedWordSearch.node_transport)
    #[doc, todo, next, seen, nextSeen, steps, result, queue, visited, proof]

private def joined (parts : Array Expr) : MetaM (Expr × Expr) := do
  let listType := mkApp (mkConst ``List [Level.zero]) (mkConst ``String)
  let body ← mkAppM ``List.flatten #[← mkListLit listType parts.toList]
  let value ← DocumentFacts.namedValue body
  discard <| Source.prepare value
  return (value, ← DocumentFacts.equation value body)

private def remember (kind : Kind) (doc todo seen : Expr) (steps : Nat) (result : Bool)
    (proof : Expr) : MetaM Unit := do
  let type := mkAppN (query kind doc todo seen) #[mkNatLit steps, toExpr result]
  let proof ← DocumentFacts.proof (mkExpectedPropHint proof type)
  ClosedMetadata.remember completed (query kind doc todo seen) {steps, result, proof}

/-- One step reads a prepared queue head, exact membership, and at most one
selected class. Newly named lists are that class's fields/children, a singleton,
or a join of at most three already named lists. -/
def step (kind : Kind) (doc todo seen : Expr) : MetaM Unit := do
  let key := query kind doc todo seen
  ensureClosed key
  if (← ClosedMetadata.find? completed key).isSome ||
      (← ClosedMetadata.find? transitions key).isSome then return
  let head ← SourceUncons.get todo
  let nil ← mkListLit (mkConst ``String) []
  let some (name, rest) := head.headTail | do
    let proof ← mkAppM (lemma kind ``Sem.Tv.ExpectedWords.leaf_done
      ``Sem.Tv.ExpectedWords.node_done) #[doc, seen]
    let proof ← transport kind doc todo nil seen seen (mkNatLit 0) (toExpr false)
      head.equation (← mkEqRefl seen) proof
    remember kind doc todo seen 0 false proof
    return
  let membership ← SourceContains.get seen name
  let found ← if membership.value then pure none else some <$> PreparedClassWords.getClass doc name
  let hit := found.any fun c => kind == .leaf && c.isLeaf
  if hit then
    let proof ← mkAppM ``Sem.Tv.ExpectedWords.leaf_hit
      #[doc, name, rest, seen, membership.equation, found.get!.leafEquation]
    let proof ← transport kind doc todo (← mkAppM ``List.cons #[name, rest]) seen seen
      (mkNatLit 1) (toExpr true) head.equation (← mkEqRefl seen) proof
    remember kind doc todo seen 1 true proof
    return
  let selected := found.map (·.selected)
  let c := selected.bind fun f => if f.value.isAppOfArity ``Option.some 2
    then some f.value.appArg! else none
  let isNode ← if kind == .node && c.isSome then do
      let value ← withTransparency .all <| Meta.reduce
        (← mkAppM ``Option.isSome #[← mkAppM ``Sem.Ir.Class.sealed #[c.get!]])
      unless value.isConstOf ``Bool.true || value.isConstOf ``Bool.false do
        throwError "tv.words.search.node"
      pure (value.isConstOf ``Bool.true)
    else pure false
  if isNode then
    let nodeProof ← DocumentFacts.equation
      (← mkAppM ``Option.isSome #[← mkAppM ``Sem.Ir.Class.sealed #[c.get!]]) (toExpr true)
    let proof ← mkAppM ``Sem.Tv.ExpectedWords.node_hit
      #[doc, name, rest, seen, c.get!, membership.equation, selected.get!.equation, nodeProof]
    let proof ← transport kind doc todo (← mkAppM ``List.cons #[name, rest]) seen seen
      (mkNatLit 1) (toExpr true) head.equation (← mkEqRefl seen) proof
    remember kind doc todo seen 1 true proof
    return
  let (nextSeen, seenEquation) ← if membership.value then pure (seen, ← mkEqRefl seen) else do
    let single ← DocumentFacts.namedValue (← mkListLit (mkConst ``String) [name])
    discard <| Source.prepare single
    let (value, join) ← joined #[single, seen]
    let proof ← DocumentFacts.proof (← mkAppM ``Sem.Tv.PreparedWordSearch.seen_join
      #[single, seen, value, name, ← DocumentFacts.equation single
        (← mkListLit (mkConst ``String) [name]), join])
    pure (value, proof)
  let (nextTodo, todoEquation) ← if let some c := c then do
      discard <| SourceRows.prepareRecord c (mkConst ``Sem.Tv.PreparedWordSearch.fields)
      let fields ← SourceRows.record c (mkConst ``Sem.Tv.PreparedWordSearch.fields)
      if kind == .leaf then
        discard <| SourceRows.prepareRecord c (mkConst ``Sem.Tv.PreparedWordSearch.children)
        let children ← SourceRows.record c (mkConst ``Sem.Tv.PreparedWordSearch.children)
        let (value, join) ← joined #[rest, children.value, fields.value]
        let proof ← DocumentFacts.proof (← mkAppM ``Sem.Tv.PreparedWordSearch.leaf_queue
          #[c, rest, children.value, fields.value, value, children.equation, fields.equation, join])
        pure (value, proof)
      else
        let (value, join) ← joined #[rest, fields.value]
        let proof ← DocumentFacts.proof (← mkAppM ``Sem.Tv.PreparedWordSearch.node_queue
          #[c, rest, fields.value, value, fields.equation, join])
        pure (value, proof)
    else pure (rest, ← mkEqRefl rest)
  let advance ← withLocalDeclD `steps (mkConst ``Nat) fun steps => do
    withLocalDeclD `result (mkConst ``Bool) fun result => do
      let tailType := mkAppN (query kind doc nextTodo nextSeen) #[steps, result]
      withLocalDeclD `tail tailType fun tailHyp => do
        let expectedTodo := (← inferType todoEquation).getAppArgs[2]!
        let expectedSeen := (← inferType seenEquation).getAppArgs[2]!
        let tail ← transport kind doc expectedTodo nextTodo expectedSeen nextSeen steps result
          (← mkEqSymm todoEquation) (← mkEqSymm seenEquation) tailHyp
        let args := #[doc, name, rest, seen]
        let proof ← if membership.value then
            mkAppM (lemma kind ``Sem.Tv.ExpectedWords.leaf_seen ``Sem.Tv.ExpectedWords.node_seen)
              (args ++ #[steps, result, membership.equation, tail])
          else if c.isNone then do
            if kind == .leaf then
              mkAppM ``Sem.Tv.ExpectedWords.leaf_missing
                (args ++ #[steps, result, membership.equation, found.get!.leafEquation,
                  selected.get!.equation, tail])
            else
              mkAppM ``Sem.Tv.ExpectedWords.node_missing
                (args ++ #[steps, result, membership.equation, selected.get!.equation, tail])
          else if kind == .leaf then
            mkAppM ``Sem.Tv.ExpectedWords.leaf_class
              (args ++ #[c.get!, steps, result, membership.equation, found.get!.leafEquation,
                selected.get!.equation, tail])
          else do
            let nodeProof ← DocumentFacts.equation
              (← mkAppM ``Option.isSome #[← mkAppM ``Sem.Ir.Class.sealed #[c.get!]]) (toExpr false)
            mkAppM ``Sem.Tv.ExpectedWords.node_class
              (args ++ #[c.get!, steps, result, membership.equation,
                selected.get!.equation, nodeProof, tail])
        let proof ← transport kind doc todo (← mkAppM ``List.cons #[name, rest]) seen seen
          (← mkAppM ``Nat.add #[steps, mkNatLit 1]) result head.equation (← mkEqRefl seen) proof
        mkLambdaFVars #[steps, result, tailHyp] proof
  -- The lambda is named once; closing a search step never rechecks its class.
  let advance ← DocumentFacts.proof advance
  ClosedMetadata.remember transitions key {todo := nextTodo, seen := nextSeen, advance}

/-- Compose exactly one previously prepared transition and its completed
suffix. The emitter closes the path in reverse order with separate commands. -/
def close (kind : Kind) (doc todo seen : Expr) : MetaM Completion := do
  let key := query kind doc todo seen
  ensureClosed key
  if let some fact ← ClosedMetadata.find? completed key then return fact
  let transition ← next kind doc todo seen
  let tail ← get kind doc transition.todo transition.seen
  let proof := mkAppN transition.advance #[mkNatLit tail.steps, toExpr tail.result, tail.proof]
  remember kind doc todo seen (tail.steps + 1) tail.result proof
  get kind doc todo seen

private def finalQuery (kind : Kind) (doc seeds : Expr) : MetaM Expr :=
  mkAppM (lemma kind ``Sem.wordsNamesLeaf ``Sem.wordsNamesNode) #[doc, seeds]

def equation (kind : Kind) (doc seeds : Expr) : MetaM (Bool × Expr) := do
  let some fact ← ClosedMetadata.find? equations (← finalQuery kind doc seeds)
    | throwError "tv.words.search.unprepared"
  return fact

def finish (kind : Kind) (doc seeds seen : Expr) : MetaM (Bool × Expr) := do
  let key ← finalQuery kind doc seeds
  ensureClosed key
  if let some fact ← ClosedMetadata.find? equations key then return fact
  let nil ← mkListLit (mkConst ``String) []
  let completed ← get kind doc seeds seen
  let seenSource ← Source.get seen
  unless seenSource.size == 0 do throwError "tv.words.search.initial.seen"
  let zero ← DocumentFacts.proof (mkExpectedPropHint seenSource.lengthEquation
    (← mkEq (← mkAppM ``List.length #[seen]) (mkNatLit 0)))
  let empty ← mkAppM ``List.eq_nil_of_length_eq_zero #[zero]
  let proof ← transport kind doc seeds seeds nil seen (mkNatLit completed.steps)
    (toExpr completed.result) (← mkEqRefl seeds) (← mkEqSymm empty) completed.proof
  let completed := {completed with proof := ← DocumentFacts.proof proof}
  let (fuel, fuelEq) ← PreparedClassWords.fuel doc seeds
  unless completed.steps ≤ fuel do throwError "tv.words.search.fuel"
  let sufficient ← mkDecideProof (← mkAppM ``LE.le #[mkNatLit completed.steps, mkNatLit fuel])
  let bound ← mkAppM ``Sem.Tv.PreparedWordSearch.bound
    #[mkNatLit completed.steps, ← mkAppM ``Sem.wordsClosureFuel #[doc, seeds],
      mkNatLit fuel, fuelEq, sufficient]
  let proof ← DocumentFacts.proof (← mkAppM
    (lemma kind ``Sem.Tv.ExpectedWords.leaf_of_result ``Sem.Tv.ExpectedWords.node_of_result)
    #[doc, seeds, mkNatLit completed.steps, toExpr completed.result, completed.proof, bound])
  let fact := (completed.result, proof)
  ClosedMetadata.remember equations key fact
  return fact

def parseKind (kind : String) : MetaM Kind := do
  if kind == "leaf" then return .leaf
  if kind == "node" then return .node
  throwError "tv.words.search.kind"

elab "achates_tv_word_search_step " kind:str doc:term:max todo:term:max seen:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let kind ← parseKind kind.getString
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let todo ← Elab.Term.elabTerm todo none
    let seen ← Elab.Term.elabTerm seen none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    step kind (← instantiateMVars doc) (← instantiateMVars todo) (← instantiateMVars seen)

elab "achates_tv_word_search_close " kind:str doc:term:max todo:term:max seen:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let kind ← parseKind kind.getString
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let todo ← Elab.Term.elabTerm todo none
    let seen ← Elab.Term.elabTerm seen none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| close kind (← instantiateMVars doc) (← instantiateMVars todo) (← instantiateMVars seen)

elab "achates_tv_word_search_finish " kind:str doc:term:max seeds:term:max seen:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let kind ← parseKind kind.getString
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let seeds ← Elab.Term.elabTerm seeds none
    let seen ← Elab.Term.elabTerm seen none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| finish kind (← instantiateMVars doc) (← instantiateMVars seeds) (← instantiateMVars seen)

end AchatesProof.Tv.PreparedWordSearch
