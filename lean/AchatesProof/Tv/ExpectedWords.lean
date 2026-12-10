import AchatesProof.Tv.DocumentFacts
import AchatesExec.Sem

/-! Compositional certificates for the unchanged word computation. These
theorems take document facts as premises; none computes an activation or a
class search by reducing the document. The preparation commands must supply
the premises from bounded source parts, before the first method theorem. -/
namespace Sem.Tv.ExpectedWords
open Ir

/-- Preserve every active lifted record, in source order, including duplicate
ids. In particular, this is not a map keyed by the method id. -/
def scans (records : List MethodRecord) (active : List String) : List WordScan :=
  records.filterMap fun
    | .lifted m => if active.contains m.id then some (wordsMethodScan m) else none
    | .refused _ _ => none

def readRows (records : List MethodRecord) (active : List String) : List FieldKey :=
  records.flatMap fun
    | .refused _ _ => []
    | .lifted m => if active.contains m.id then
        ((m.body ++ m.outlines.flatMap (·.body)).map stmtRefs).flatMap Prod.fst else []

theorem scans_append (left right : List MethodRecord) (active : List String) :
    scans (left ++ right) active = scans left active ++ scans right active := by
  simp only [scans, List.filterMap_append]

theorem scans_flatten (parts : List (List MethodRecord)) (active : List String) :
    scans parts.flatten active = (parts.map (scans · active)).flatten := by
  induction parts with
  | nil => rfl
  | cons head tail ih => simpa only [List.flatten_cons, List.map_cons, scans_append] using congrArg (scans head active ++ ·) ih

theorem readRows_append (left right : List MethodRecord) (active : List String) :
    readRows (left ++ right) active = readRows left active ++ readRows right active := by
  simp only [readRows, List.flatMap_append]

theorem readRows_flatten (parts : List (List MethodRecord)) (active : List String) :
    readRows parts.flatten active = (parts.map (readRows · active)).flatten := by
  induction parts with
  | nil => rfl
  | cons head tail ih => simpa only [List.flatten_cons, List.map_cons, readRows_append] using congrArg (readRows head active ++ ·) ih

theorem reads_of_rows (doc : Doc) (id : String) (active : List String)
    (rows : List FieldKey) (activated : activation doc id = active)
    (selected : readRows doc.methods active = rows) :
    reads doc id = rows.eraseDups := by
  change (readRows doc.methods (activation doc id)).eraseDups = _
  rw [activated, selected]

/-- The unchanged semantics returns no words for an absent or refused
method. The selection proof, rather than document reduction, decides this. -/
theorem of_missing (doc : Doc) (id : String) (selected : method doc id = none) :
    expectedWords doc id = [] := by
  simp only [expectedWords, selected]

theorem merge_assoc (a b c : WordScan) :
    (a.merge b).merge c = a.merge (b.merge c) := by
  cases a; cases b; cases c
  simp [WordScan.merge, Bool.or_assoc, List.append_assoc]

theorem merge_nil_left (scan : WordScan) : ({} : WordScan).merge scan = scan := by
  cases scan
  simp [WordScan.merge]

theorem merge_nil_right (scan : WordScan) : scan.merge {} = scan := by
  cases scan
  simp [WordScan.merge]

theorem fold_merge (items : List WordScan) (initial : WordScan) :
    items.foldl WordScan.merge initial = initial.merge (wordsMerge items) := by
  induction items generalizing initial with
  | nil => exact (merge_nil_right initial).symm
  | cons head tail ih =>
    change tail.foldl WordScan.merge (initial.merge head) = _
    rw [ih]
    rw [merge_assoc]
    have rest := ih head
    simpa only [wordsMerge, List.foldl_cons, merge_nil_left] using
      congrArg (initial.merge ·) rest.symm

theorem wordsMerge_append (left right : List WordScan) :
    wordsMerge (left ++ right) = (wordsMerge left).merge (wordsMerge right) := by
  unfold wordsMerge
  rw [List.foldl_append]
  exact fold_merge right _

theorem wordsMerge_flatten (parts : List (List WordScan)) :
    wordsMerge parts.flatten = wordsMerge (parts.map wordsMerge) := by
  induction parts with
  | nil => rfl
  | cons head tail ih =>
    simp only [List.flatten_cons, wordsMerge_append, List.map_cons]
    change _ = (tail.map wordsMerge).foldl WordScan.merge (wordsMerge head)
    rw [fold_merge, ih]

/-- The document-independent boundary calculation, in manifest order. -/
def boundary (m : Method) (empty closed : Bool) : List Word :=
      let ps := ordinaryParams m
      let refs := (List.range ps.length).filter fun i =>
        (ps[i]?).any fun p => wordsRefTy p.ty && !(isCtor m && i == 0)
      let narrow := (List.range ps.length).filter fun i =>
        (ps[i]?).any fun p => wordsNarrowTy p.ty
      refs.map .nonnull ++ refs.map .unshared ++ wordsDisjointWords refs ++
        narrow.map .inRange ++ ([.clinitOk] ++
          (if empty then [] else [.extractedConstants]) ++
          (if closed then [.closedWorld] else []) ++
          [.noStackOverflow, .noOom])

/-- Assemble words after all shared facts have been certified. The only
remaining computation is the method's own boundary parameters and literals. -/
theorem of_facts (doc : Doc) (id : String) (m : Method)
    (active : List String) (scan : WordScan) (empty leaf node : Bool)
    (selected : method doc id = some m)
    (activated : activation doc id = active)
    (scanned : wordsMerge (scans doc.methods active) = scan)
    (readEmpty : (reads doc id).isEmpty = empty)
    (leafResult : wordsNamesLeaf doc scan.names = leaf)
    (nodeResult : wordsNamesNode doc scan.names = node) :
    expectedWords doc id = boundary m empty (scan.cha || leaf || node) := by
  simp only [expectedWords, selected]
  change boundary m (reads doc id).isEmpty
    ((wordsMerge (scans doc.methods (activation doc id))).cha ||
      wordsNamesLeaf doc (wordsMerge (scans doc.methods (activation doc id))).names ||
      wordsNamesNode doc (wordsMerge (scans doc.methods (activation doc id))).names) = _
  rw [activated, scanned, readEmpty, leafResult, nodeResult]

/-- A completed search is stable at every sufficient fuel. A calculation
returning false merely because fuel reached zero does not inhabit this type. -/
def LeafResult (doc : Doc) (todo seen : List String) (steps : Nat) (result : Bool) : Prop :=
  ∀ fuel, steps ≤ fuel → wordsNamesLeaf.go doc fuel todo seen = result

def NodeResult (doc : Doc) (todo seen : List String) (steps : Nat) (result : Bool) : Prop :=
  ∀ fuel, steps ≤ fuel → wordsNamesNode.go doc fuel todo seen = result

theorem leaf_done (doc : Doc) (seen : List String) : LeafResult doc [] seen 0 false := by
  intro fuel _
  cases fuel <;> rfl

theorem node_done (doc : Doc) (seen : List String) : NodeResult doc [] seen 0 false := by
  intro fuel _
  cases fuel <;> rfl

theorem leaf_seen (doc : Doc) (name : String) (rest seen : List String)
    (steps : Nat) (result : Bool) (member : seen.contains name = true)
    (tail : LeafResult doc rest seen steps result) :
    LeafResult doc (name :: rest) seen (steps + 1) result := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ fuel =>
    simp only [wordsNamesLeaf.go, member, ↓reduceIte]
    exact tail fuel (by omega)

theorem node_seen (doc : Doc) (name : String) (rest seen : List String)
    (steps : Nat) (result : Bool) (member : seen.contains name = true)
    (tail : NodeResult doc rest seen steps result) :
    NodeResult doc (name :: rest) seen (steps + 1) result := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ fuel =>
    simp only [wordsNamesNode.go, member, ↓reduceIte]
    exact tail fuel (by omega)

theorem leaf_hit (doc : Doc) (name : String) (rest seen : List String)
    (fresh : seen.contains name = false) (leaf : wordsIsLeaf doc name = true) :
    LeafResult doc (name :: rest) seen 1 true := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ fuel => simp only [wordsNamesLeaf.go, fresh, leaf, Bool.false_eq_true, ↓reduceIte]

theorem leaf_missing (doc : Doc) (name : String) (rest seen : List String)
    (steps : Nat) (result : Bool) (fresh : seen.contains name = false)
    (leaf : wordsIsLeaf doc name = false) (missing : findClass doc name = none)
    (tail : LeafResult doc rest (name :: seen) steps result) :
    LeafResult doc (name :: rest) seen (steps + 1) result := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ fuel =>
    simp only [wordsNamesLeaf.go, fresh, leaf, Bool.false_eq_true, ↓reduceIte, missing]
    exact tail fuel (by omega)

theorem leaf_class (doc : Doc) (name : String) (rest seen : List String)
    (c : Class) (steps : Nat) (result : Bool) (fresh : seen.contains name = false)
    (leaf : wordsIsLeaf doc name = false) (found : findClass doc name = some c)
    (tail : LeafResult doc (rest ++ c.sealed.getD [] ++ c.fields.flatMap (wordsTypeNames ·.ty))
      (name :: seen) steps result) :
    LeafResult doc (name :: rest) seen (steps + 1) result := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ fuel =>
    simp only [wordsNamesLeaf.go, fresh, leaf, Bool.false_eq_true, ↓reduceIte, found]
    exact tail fuel (by omega)

theorem node_missing (doc : Doc) (name : String) (rest seen : List String)
    (steps : Nat) (result : Bool) (fresh : seen.contains name = false)
    (missing : findClass doc name = none)
    (tail : NodeResult doc rest (name :: seen) steps result) :
    NodeResult doc (name :: rest) seen (steps + 1) result := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ fuel =>
    simp only [wordsNamesNode.go, fresh, Bool.false_eq_true, ↓reduceIte, missing]
    exact tail fuel (by omega)

theorem node_hit (doc : Doc) (name : String) (rest seen : List String)
    (c : Class) (fresh : seen.contains name = false)
    (found : findClass doc name = some c) (node : c.sealed.isSome = true) :
    NodeResult doc (name :: rest) seen 1 true := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ fuel =>
    simp only [wordsNamesNode.go, fresh, Bool.false_eq_true, ↓reduceIte, found, node]

theorem node_class (doc : Doc) (name : String) (rest seen : List String)
    (c : Class) (steps : Nat) (result : Bool) (fresh : seen.contains name = false)
    (found : findClass doc name = some c) (node : c.sealed.isSome = false)
    (tail : NodeResult doc (rest ++ c.fields.flatMap (wordsTypeNames ·.ty))
      (name :: seen) steps result) :
    NodeResult doc (name :: rest) seen (steps + 1) result := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ fuel =>
    simp only [wordsNamesNode.go, fresh, Bool.false_eq_true, ↓reduceIte, found, node]
    exact tail fuel (by omega)

theorem leaf_of_result (doc : Doc) (seeds : List String) (steps : Nat) (result : Bool)
    (completed : LeafResult doc seeds [] steps result)
    (bound : steps ≤ wordsClosureFuel doc seeds) : wordsNamesLeaf doc seeds = result := by
  exact completed _ bound

theorem node_of_result (doc : Doc) (seeds : List String) (steps : Nat) (result : Bool)
    (completed : NodeResult doc seeds [] steps result)
    (bound : steps ≤ wordsClosureFuel doc seeds) : wordsNamesNode doc seeds = result := by
  exact completed _ bound

theorem isLeaf_of_class (doc : Doc) (name : String) (c : Class) (children : Bool)
    (found : findClass doc name = some c)
    (hasChildren : doc.classes.any (·.super == name) = children) :
    wordsIsLeaf doc name = (c.kind == "class" && c.super == "java.lang.Object" && !children) := by
  simp only [wordsIsLeaf, found, Option.any_some, hasChildren]

theorem isLeaf_missing (doc : Doc) (name : String) (missing : findClass doc name = none) :
    wordsIsLeaf doc name = false := by
  simp only [wordsIsLeaf, missing, Option.any_none]

/-- The additive part of the unchanged search fuel, summarized per class.
The initial one belongs to the document root, not to every source part. -/
def classWeight (records : List Class) : Nat :=
  (records.map fun c => c.fields.length + (c.sealed.getD []).length).sum

theorem classWeight_append (left right : List Class) :
    classWeight (left ++ right) = classWeight left + classWeight right := by
  simp only [classWeight, List.map_append, List.sum_append]

theorem classWeight_flatten (parts : List (List Class)) :
    classWeight parts.flatten = (parts.map classWeight).sum := by
  induction parts with
  | nil => rfl
  | cons head tail ih =>
    simp only [List.flatten_cons, classWeight_append, List.map_cons, List.sum_cons, ih]

theorem fuel_fold (records : List Class) (initial : Nat) :
    records.foldl (fun n c => n + c.fields.length + (c.sealed.getD []).length) initial =
      initial + classWeight records := by
  induction records generalizing initial with
  | nil => simp [classWeight]
  | cons head tail ih =>
    simp only [List.foldl_cons, ih, classWeight, List.map_cons, List.sum_cons]
    omega

theorem fuel_of_facts (doc : Doc) (seeds : List String) (count weight : Nat)
    (counted : doc.classes.length = count) (weighed : classWeight doc.classes = weight) :
    wordsClosureFuel doc seeds = seeds.length + count + (1 + weight) := by
  unfold wordsClosureFuel
  rw [counted, fuel_fold, weighed]

end Sem.Tv.ExpectedWords

namespace AchatesProof.Tv.ExpectedWords
open Lean Meta

private initialize certificates : EnvExtension (ClosedMetadata.Cache (Expr × Expr)) ←
  ClosedMetadata.register (Expr × Expr)

private def closed (e : Expr) : Bool :=
  !e.hasFVar && !e.hasMVar && !e.hasLooseBVars

private def query (doc id : Expr) : MetaM Expr := do
  mkAppM ``Sem.expectedWords #[doc, ← withTransparency .all <| whnf id]

/-- Record a completed, exact word certificate. The preparation command
supplies the proof; recording never computes the expected words. Only closed
queries and closed checked data/proofs may cross command boundaries. -/
def remember (doc id value proof : Expr) : MetaM Unit := do
  let key ← query doc id
  unless #[key, value, proof].all closed do throwError "tv.words.open"
  let expected ← mkEq key value
  let actual ← inferType proof
  unless closed actual do throwError "tv.words.open"
  unless ← isDefEq actual expected do throwError "tv.words.certificate"
  if let some (oldValue, _) ← ClosedMetadata.find? certificates key then
    unless ← isDefEq oldValue value do throwError "tv.words.conflict"
    return
  let proof ← DocumentFacts.proof proof
  ClosedMetadata.remember certificates key (value, proof)

/-- Read a prepared certificate by its complete document/id query. A miss
does no activation, class search, or document scan. -/
def equation? (doc id : Expr) : MetaM (Option (Expr × Expr)) := do
  ClosedMetadata.find? certificates (← query doc id)

def equation (doc id : Expr) : MetaM (Expr × Expr) := do
  let some result ← equation? doc id | throwError "tv.words.unprepared"
  return result

end AchatesProof.Tv.ExpectedWords
