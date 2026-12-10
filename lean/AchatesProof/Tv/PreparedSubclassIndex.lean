import AchatesProof.Tv.PreparedClassChain
import AchatesProof.Tv.PreparedClassFuel
import AchatesProof.Tv.CheckedNameSet

/-! A superclass prefix index checked one edge at a time. Incomplete
chains have useful prefixes, including the names on a closed cycle. -/
namespace AchatesProof.Tv.PreparedSubclassIndex
open Lean Meta Sem
open Sem.Ir (Doc Class)
open CheckedNameSet (Names contains insert)

private def Indexed (doc : Doc) (name : String) (names : Names)
    (hit miss : Nat) (otherwise : Option Bool) : Prop :=
  ∀ target fuel,
    (hit ≤ fuel → contains names target = true → subclassPrefix doc target fuel name = some true) ∧
    (miss ≤ fuel → contains names target = false → subclassPrefix doc target fuel name = otherwise)

private theorem root_index (doc : Doc) (name : String) (names : Names)
    (root : (name == "java.lang.Object" || name == "java.lang.Record") = true)
    (updated : insert CheckedNameSet.empty name = names) :
    Indexed doc name names 1 1 (some false) := by
  intro target fuel
  have eq := CheckedNameSet.contains_insert CheckedNameSet.empty names name target
    Std.TreeSet.Raw.WF.emptyc updated
  simp only [CheckedNameSet.contains_empty, Bool.or_false] at eq
  cases fuel with
  | zero => simp
  | succ fuel => simp [subclassPrefix, root, eq]

private theorem missing_index (doc : Doc) (name : String) (names : Names)
    (root : (name == "java.lang.Object" || name == "java.lang.Record") = false)
    (found : findClass doc name = none) (updated : insert CheckedNameSet.empty name = names) :
    Indexed doc name names 1 1 none := by
  intro target fuel
  have eq := CheckedNameSet.contains_insert CheckedNameSet.empty names name target
    Std.TreeSet.Raw.WF.emptyc updated
  simp only [CheckedNameSet.contains_empty, Bool.or_false] at eq
  cases fuel with
  | zero => simp
  | succ fuel => simp [subclassPrefix, root, found, eq]

private theorem edge_index (doc : Doc) (name : String) (c : Class)
    (before after : Names) (hit miss : Nat) (otherwise : Option Bool)
    (root : (name == "java.lang.Object" || name == "java.lang.Record") = false)
    (found : findClass doc name = some c) (prior : Indexed doc c.super before hit miss otherwise)
    (wf : before.WF) (updated : insert before name = after) :
    Indexed doc name after (hit + 1) (miss + 1) otherwise := by
  intro target fuel
  rw [CheckedNameSet.contains_insert _ _ name target wf updated]
  cases fuel with
  | zero => simp
  | succ fuel =>
    cases same : name == target
    · constructor
      · intro enough yes
        simpa [subclassPrefix, same, root, found] using (prior target fuel).1 (by omega) yes
      · intro enough no
        simpa [subclassPrefix, same, root, found] using (prior target fuel).2 (by omega) no
    · simp [subclassPrefix, same]

inductive Walk (doc : Doc) : String → List String → String → Prop where
  | nil (name : String) : Walk doc name [] name
  | cons {name : String} {c : Class} {names : List String} {finish : String}
      (root : (name == "java.lang.Object" || name == "java.lang.Record") = false)
      (found : findClass doc name = some c) (tail : Walk doc c.super names finish) :
      Walk doc name (name :: names) finish

private theorem walk_join (doc : Doc) {first middle last : String} {left right : List String}
    (start : Walk doc first left middle) (finish : Walk doc middle right last) :
    Walk doc first (left ++ right) last := by
  induction start with
  | nil => exact finish
  | cons root found tail ih => exact .cons root found (ih finish)

private theorem walk_cut (doc : Doc) {first last : String} (left right : List String)
    (checked : Walk doc first (left ++ right) last) :
    ∃ middle, Walk doc first left middle ∧ Walk doc middle right last := by
  induction left generalizing first with
  | nil => exact ⟨first, .nil _, checked⟩
  | cons name left ih =>
    cases checked with
    | cons root found tail =>
      obtain ⟨middle, a, b⟩ := ih tail
      exact ⟨middle, .cons root found a, b⟩

private theorem walk_contains (doc : Doc) {first last : String} {names : List String}
    (checked : Walk doc first names last) (target : String)
    (found : target ∈ names) (fuel : Nat) (enough : names.length ≤ fuel) :
    subclassPrefix doc target fuel first = some true := by
  induction checked generalizing fuel with
  | nil => simp at found
  | @cons name c names finish root lookup tail ih =>
    cases fuel with
    | zero => simp at enough
    | succ fuel =>
      by_cases same : target = name
      · subst target
        simp [subclassPrefix]
      · have targetInTail : target ∈ names := by
          simpa [same] using found
        have enoughTail : names.length ≤ fuel := by simpa using enough
        have different : (name == target) = false := beq_eq_false_iff_ne.mpr (Ne.symm same)
        simpa [subclassPrefix, different, root, lookup] using ih targetInTail fuel enoughTail

private theorem ring_hit (doc : Doc) {root name target : String} {names : List String}
    (ring : Walk doc root names root) (start : name ∈ names) (hit : target ∈ names)
    (fuel : Nat) (enough : names.length ≤ fuel) :
    subclassPrefix doc target fuel name = some true := by
  obtain ⟨before, after, rfl⟩ := List.mem_iff_append.mp start
  obtain ⟨middle, left, right⟩ := walk_cut doc before (name :: after) ring
  cases right with
  | cons rootProof lookup tail =>
    have suffix := Walk.cons rootProof lookup tail
    have rotated := walk_join doc suffix left
    apply walk_contains doc rotated target
    · simpa only [List.mem_append, or_comm] using hit
    · simp only [List.length_append, List.length_cons] at enough ⊢
      omega


private theorem walk_next (doc : Doc) {first last : String} {names : List String}
    (walk : Walk doc first names last) {name : String} (mem : name ∈ names) :
    ∃ c, (name == "java.lang.Object" || name == "java.lang.Record") = false ∧
      findClass doc name = some c ∧ (c.super ∈ names ∨ c.super = last) := by
  induction walk with
  | nil => simp at mem
  | @cons first c names last root found tail ih =>
    rcases List.mem_cons.mp mem with rfl | mem
    · refine ⟨c, root, found, ?_⟩
      cases tail with
      | nil => exact Or.inr rfl
      | cons => exact Or.inl (List.mem_cons_of_mem _ (List.mem_cons_self ..))
    · obtain ⟨row, notRoot, selected, next⟩ := ih mem
      exact ⟨row, notRoot, selected, next.imp (List.mem_cons_of_mem _) id⟩

private theorem ring_miss (doc : Doc) (root target : String) (names : List String)
    (ring : Walk doc root names root) (rootIn : root ∈ names) (outside : target ∉ names)
    (fuel : Nat) (name : String) (inside : name ∈ names) :
    subclassPrefix doc target fuel name = none := by
  induction fuel generalizing name with
  | zero => rfl
  | succ fuel ih =>
    obtain ⟨c, notRoot, found, next⟩ := walk_next doc ring inside
    have nextIn : c.super ∈ names := next.elim id (fun h => h ▸ rootIn)
    have different : (name == target) = false := beq_eq_false_iff_ne.mpr fun same =>
      outside (same ▸ inside)
    simpa [subclassPrefix, different, notRoot, found] using ih c.super nextIn

private def Members (names : List String) (set : Names) : Prop :=
  ∀ name, contains set name = names.contains name

private theorem empty_members : Members [] CheckedNameSet.empty := by
  intro name
  rfl

private theorem cons_members (name : String) (names : List String) (before after : Names)
    (prior : Members names before) (wf : before.WF) (updated : insert before name = after) :
    Members (name :: names) after := by
  intro target
  rw [CheckedNameSet.contains_insert _ _ name target wf updated, prior]
  simp only [List.contains_cons]
  rw [BEq.comm (a := target) (b := name), Bool.or_comm]

private theorem ring_index (doc : Doc) (root name : String) (names : List String)
    (set : Names) (size : Nat) (walk : Walk doc root names root)
    (members : Members names set) (length : names.length = size)
    (rootIn : contains set root = true) (nameIn : contains set name = true) :
    Indexed doc name set size 0 none := by
  have rootIn : root ∈ names := List.contains_iff_mem.mp ((members root).symm.trans rootIn)
  have nameIn : name ∈ names := List.contains_iff_mem.mp ((members name).symm.trans nameIn)
  intro target fuel
  constructor
  · intro enough yes
    exact ring_hit doc walk nameIn (List.contains_iff_mem.mp ((members target).symm.trans yes))
      fuel (length ▸ enough)
  · intro _ no
    apply ring_miss doc root target names walk rootIn _ fuel name nameIn
    intro h
    rw [members, List.contains_iff_mem.mpr h] at no
    cases no

private structure Index where
  names : CheckedNameSet.State
  hit : Nat
  miss : Nat
  otherwise : Expr
  proof : Expr

private initialize indexes : EnvExtension (ClosedMetadata.Cache Index) ←
  ClosedMetadata.register Index

private structure Suffix where
  names : Expr
  set : CheckedNameSet.State
  size : Nat
  length : Expr
  members : Expr
  walk : Expr

private initialize suffixes : EnvExtension (ClosedMetadata.Cache Suffix) ←
  ClosedMetadata.register Suffix

private def nameKey (doc name : Expr) : MetaM Expr := mkAppM ``Sem.classChain #[doc, name]

private def walkKey (doc name finish : Expr) : MetaM Expr := do
  mkAppM ``Prod.mk #[← nameKey doc name, finish]

private def root? (name : Expr) : MetaM (Bool × Expr) := do
  let .lit (.strVal text) := name | throwError "tv.subclass.index.name"
  let root := text == "java.lang.Object" || text == "java.lang.Record"
  let query ← mkAppM ``Bool.or #[← mkAppM ``BEq.beq #[name, mkStrLit "java.lang.Object"],
    ← mkAppM ``BEq.beq #[name, mkStrLit "java.lang.Record"]]
  return (root, ← DocumentFacts.equation query (toExpr root))

private def selection (doc name : Expr) : MetaM (Expr × Expr) := do
  let source ← mkAppM ``Doc.classes #[doc]
  let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Class) name)
  let found ← DocumentFacts.proof (mkExpectedPropHint selected.equation
    (← mkEq (← mkAppM ``findClass #[doc, name]) selected.value))
  return (selected.value, found)

private def parent (record : Expr) : MetaM Expr := do
  let result ← withTransparency .all <| whnf (mkApp (mkConst ``Class.super) record)
  let .lit (.strVal _) := result | throwError "tv.subclass.index.parent"
  return result

private def absent : MetaM Expr := mkAppOptM ``Option.none #[some (mkConst ``Bool)]

private def save (doc name : Expr) (index : Index) : MetaM Unit := do
  let proof ← DocumentFacts.proof index.proof
  ClosedMetadata.remember indexes (← nameKey doc name) {index with proof}

def prepare (doc name : Expr) : MetaM Unit := do
  if (← ClosedMetadata.find? indexes (← nameKey doc name)).isSome then return
  let (isRoot, root) ← root? name
  let empty := CheckedNameSet.initial
  if isRoot then
    let (names, updated) ← CheckedNameSet.append empty name
    let otherwise ← mkAppM ``Option.some #[toExpr false]
    let proof ← mkAppM ``root_index #[doc, name, names.value, root, updated]
    return ← save doc name {names, hit := 1, miss := 1, otherwise, proof}
  let (selected, found) ← selection doc name
  if selected.isAppOfArity ``Option.none 1 then
    let (names, updated) ← CheckedNameSet.append empty name
    let proof ← mkAppM ``missing_index #[doc, name, names.value, root, found, updated]
    return ← save doc name {names, hit := 1, miss := 1, otherwise := ← absent, proof}
  unless selected.isAppOfArity ``Option.some 2 do throwError "tv.subclass.index.lookup"
  let record := selected.appArg!
  let parentName ← parent record
  let some prior ← ClosedMetadata.find? indexes (← nameKey doc parentName)
    | throwError "tv.subclass.index.parent.unprepared"
  let (names, updated) ← CheckedNameSet.append prior.names name
  let proof ← mkAppM ``edge_index #[doc, name, record, prior.names.value, names.value,
    mkNatLit prior.hit, mkNatLit prior.miss, prior.otherwise, root, found,
    prior.proof, prior.names.wf, updated]
  save doc name {names, hit := prior.hit + 1, miss := prior.miss + 1, otherwise := prior.otherwise, proof}

private theorem cons_length (name : String) (tail : List String) (size : Nat)
    (length : tail.length = size) : (name :: tail).length = size + 1 := by
  simp [length]

def prepareEdge (doc name finish : Expr) : MetaM Unit := do
  let key ← walkKey doc name finish
  if (← ClosedMetadata.find? suffixes key).isSome then return
  let (_, root) ← root? name
  let (selected, found) ← selection doc name
  unless selected.isAppOfArity ``Option.some 2 do throwError "tv.subclass.ring.lookup"
  let record := selected.appArg!
  let next ← parent record
  let tail : Suffix ← if next == finish then do
      let names ← mkListLit (mkConst ``String) []
      let length ← DocumentFacts.equation (← mkAppM ``List.length #[names]) (mkNatLit 0)
      let walk ← mkAppOptM ``Walk.nil #[some doc, some finish]
      pure ⟨names, CheckedNameSet.initial, 0, length, mkConst ``empty_members, walk⟩
    else do
      let some tail ← ClosedMetadata.find? suffixes (← walkKey doc next finish)
        | throwError "tv.subclass.ring.edge.unprepared"
      pure tail
  let names ← DocumentFacts.namedValue (← mkAppM ``List.cons #[name, tail.names])
  let (set, updated) ← CheckedNameSet.append tail.set name
  let length ← DocumentFacts.proof (← mkAppM ``cons_length #[name, tail.names, mkNatLit tail.size, tail.length])
  let members ← DocumentFacts.proof (← mkAppM ``cons_members
    #[name, tail.names, tail.set.value, set.value, tail.members, tail.set.wf, updated])
  let walk ← DocumentFacts.proof (← mkAppM ``Walk.cons
    #[root, found, tail.walk])
  ClosedMetadata.remember suffixes key {names, set, size := tail.size + 1, length, members, walk}

def prepareRing (doc name root : Expr) : MetaM Unit := do
  if (← ClosedMetadata.find? indexes (← nameKey doc name)).isSome then return
  let some ring ← ClosedMetadata.find? suffixes (← walkKey doc root root)
    | throwError "tv.subclass.ring.unprepared"
  let (_, rootIn) ← CheckedNameSet.lookup ring.set root
  let (_, nameIn) ← CheckedNameSet.lookup ring.set name
  let proof ← mkAppM ``ring_index #[doc, root, name, ring.names, ring.set.value, mkNatLit ring.size,
    ring.walk, ring.members, ring.length, rootIn, nameIn]
  save doc name {names := ring.set, hit := ring.size, miss := 0, otherwise := ← absent, proof}

def equationAt? (doc expected fuel actual : Expr) : MetaM (Option (Expr × Expr)) := do
  let some index ← ClosedMetadata.find? indexes (← nameKey doc actual) | return none
  let (member, checked) ← CheckedNameSet.lookup index.names expected
  let cases := mkApp2 index.proof expected fuel
  let choose ← mkAppM (if member then ``And.left else ``And.right) #[cases]
  let bound ← PreparedClassFuel.bound doc (if member then index.hit else index.miss) fuel
  let value ← if member then mkAppM ``Option.some #[toExpr true] else pure index.otherwise
  return some (value, ← DocumentFacts.proof (mkApp2 choose bound checked))

private def elaborate (doc : Syntax) (act : Expr → MetaM Unit) : Elab.Command.CommandElabM Unit :=
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    act (← instantiateMVars doc)

elab "achates_tv_subclass_index " doc:term:max name:str : command =>
  elaborate doc fun d => prepare d (mkStrLit name.getString)

elab "achates_tv_subclass_ring_edge " doc:term:max name:str root:str : command =>
  elaborate doc fun d => prepareEdge d (mkStrLit name.getString) (mkStrLit root.getString)

elab "achates_tv_subclass_ring_index " doc:term:max name:str root:str : command =>
  elaborate doc fun d => prepareRing d (mkStrLit name.getString) (mkStrLit root.getString)

end AchatesProof.Tv.PreparedSubclassIndex
