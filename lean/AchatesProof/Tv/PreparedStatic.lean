import AchatesProof.Tv.Static
import AchatesProof.Tv.PreparedReads
import AchatesProof.Tv.SourcePredicate
import AchatesProof.Tv.SourceAny

/-! Static coverage is a predicate over the raw read source, composed from
per-key predicates over the constant source. Duplicate removal is transported
by membership; no command or reader enumerates the erased result. -/
namespace Sem.Tv

-- Local proof instances for the unchanged executable Boolean equality.
private theorem ty_refl (ty : Ty) : (ty == ty) = true := by
  induction ty <;> change instBEqTy.beq _ _ = true
  all_goals rw [instBEqTy.beq.eq_1]; dsimp [Ty.ctorIdx]
  all_goals first | rfl | assumption | exact beq_self_eq_true _
private theorem ty_eq {a b : Ty} (h : (a == b) = true) : a = b := by
  induction a generalizing b <;> cases b
  all_goals change instBEqTy.beq _ _ = true at h
  all_goals rw [instBEqTy.beq.eq_1] at h
  all_goals dsimp [Ty.ctorIdx] at h
  all_goals first | rfl | contradiction | exact congrArg _ (eq_of_beq h) | skip
  case arr.arr elem ih other => exact congrArg Ty.arr (ih h)
private instance : LawfulBEq Ty where
  rfl := ty_refl _
  eq_of_beq := ty_eq
private instance : LawfulBEq FieldKey where
  rfl := by
    intro a
    cases a with | mk cls name ty =>
      change (cls == cls && (name == name && ty == ty)) = true
      simp only [beq_self_eq_true, Bool.and_self]
  eq_of_beq := by
    intro a b h
    cases a with | mk ac an aty =>
      cases b with | mk bc bn bt =>
        change (ac == bc && (an == bn && aty == bt)) = true at h
        have parts : ac = bc ∧ an = bn ∧ aty = bt := by
          simpa only [Bool.and_eq_true, beq_iff_eq] using h
        rcases parts with ⟨rfl, rfl, rfl⟩
        rfl


def constantMatches (key : FieldKey) (c : Ir.Constant) : Bool :=
  decide (constantKey c = key)

def staticReadRow (doc : Ir.Doc) (key : FieldKey) : Bool :=
  doc.constants.any (constantMatches key)

theorem all_eraseDups {α : Type} [BEq α] [LawfulBEq α]
    (items : List α) (predicate : α → Bool) :
    items.eraseDups.all predicate = items.all predicate := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.all_eq_true, List.mem_eraseDups]

theorem constantsCoverReads_raw (doc : Ir.Doc) (id : String)
    (raw : List FieldKey) (result : Bool)
    (indexed : reads doc id = raw.eraseDups)
    (covered : raw.all (staticReadRow doc) = result) :
    constantsCoverReads doc id = result := by
  unfold constantsCoverReads
  rw [indexed, all_eraseDups]
  exact covered

theorem constantsCoverReads_nil (doc : Ir.Doc) (id : String) (empty : reads doc id = []) :
    constantsCoverReads doc id = true := by simp [constantsCoverReads, empty]

def readKeyMatches (key candidate : FieldKey) : Bool := decide (candidate = key)

def readInventoryRow (keys : List FieldKey) (key : FieldKey) : Bool :=
  keys.any (readKeyMatches key)

def readInventoryCovers (doc : Ir.Doc) (id : String) (keys : List FieldKey) : Bool :=
  (reads doc id).all (readInventoryRow keys)

theorem read_mem_raw (doc : Ir.Doc) (id : String) (raw : List FieldKey) (key : FieldKey)
    (indexed : reads doc id = raw.eraseDups)
    (found : raw.any (readKeyMatches key) = true) : key ∈ reads doc id := by
  rw [indexed, List.mem_eraseDups]
  rcases List.any_eq_true.mp found with ⟨candidate, member, same⟩
  have same : candidate = key := of_decide_eq_true same
  rwa [← same]

theorem read_mem_record (doc : Ir.Doc) (id : String) (m : Ir.Method)
    (raw : List FieldKey) (key : FieldKey)
    (selected : findMethod doc m.id = some (.lifted m))
    (active : (activation doc id).contains m.id = true)
    (equation : PreparedRows.rawReadRow (.lifted m) = raw)
    (found : raw.any (readKeyMatches key) = true) : key ∈ reads doc id := by
  rw [reads, List.mem_eraseDups, List.mem_flatMap]
  refine ⟨.lifted m, List.mem_of_find?_eq_some selected, ?_⟩
  change key ∈ (if (activation doc id).contains m.id then
    PreparedRows.rawReadRow (.lifted m) else [])
  rw [ite_eq_left active, equation]
  rcases List.any_eq_true.mp found with ⟨candidate, member, same⟩
  have same : candidate = key := of_decide_eq_true same
  rwa [← same]

theorem readInventoryCovers_raw (doc : Ir.Doc) (id : String)
    (raw keys : List FieldKey) (indexed : reads doc id = raw.eraseDups)
    (covered : raw.all (readInventoryRow keys) = true) :
    readInventoryCovers doc id keys = true := by
  unfold readInventoryCovers
  rw [indexed, all_eraseDups]
  exact covered

theorem readInventoryCovers_nil (doc : Ir.Doc) (id : String) (empty : reads doc id = []) :
    readInventoryCovers doc id [] = true := by simp [readInventoryCovers, empty]

end Sem.Tv

namespace AchatesProof.Tv.PreparedStatic
open Lean Meta

structure Fact where
  value : Bool
  equation : Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

def find? (doc id : Expr) : MetaM (Option Fact) :=
  do ClosedMetadata.find? facts (← mkAppM ``Sem.Tv.constantsCoverReads #[doc, id])

def get (doc id : Expr) : MetaM Fact := do
  let some fact ← find? doc id
    | throwError "tv.static.coverage.unprepared"
  return fact

/-- One raw-read source node. Every leaf row consumes an exact named any
fact for the complete constants source; a miss never prepares that fact. -/
def prepareReads (doc source : Expr) : MetaM Unit := do
  if #[doc, source].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.static.reads.open"
  let constants ← mkAppM ``Sem.Ir.Doc.constants #[doc]
  discard <| Source.getStaged constants
  let predicate ← mkAppM ``Sem.Tv.staticReadRow #[doc]
  discard <| SourcePredicate.prepare source predicate fun row => do
    let key := row.appArg!
    let fact ← SourceAny.get constants (← mkAppM ``Sem.Tv.constantMatches #[key])
    return (toExpr fact.value, fact.equation)

/-- Fixed number of named premises. Even an empty read set requires its
raw predicate to have been prepared explicitly. -/
def prepare (doc id : Expr) : MetaM Fact := do
  let query ← mkAppM ``Sem.Tv.constantsCoverReads #[doc, id]
  if query.hasFVar || query.hasMVar || query.hasLooseBVars then
    throwError "tv.static.coverage.open"
  if let some fact ← ClosedMetadata.find? facts query then return fact
  let reads ← PreparedReads.get doc id
  let covered ← SourcePredicate.get reads.raw.value (← mkAppM ``Sem.Tv.staticReadRow #[doc])
  let equation ← DocumentFacts.proof (← mkAppM ``Sem.Tv.constantsCoverReads_raw
    #[doc, id, reads.raw.value, toExpr covered.all, reads.rawEquation, covered.allEquation])
  let fact := {value := covered.all, equation}
  ClosedMetadata.remember facts query fact
  return fact

def prepareEmpty (doc id : Expr) : MetaM Unit := do
  let reads ← PreparedReads.get doc id
  unless reads.isEmpty do throwError "tv.static.reads.nonempty"
  let query ← mkAppM ``Sem.Tv.constantsCoverReads #[doc, id]
  let equation ← DocumentFacts.proof (← mkAppM ``Sem.Tv.constantsCoverReads_nil
    #[doc, id, reads.equation])
  ClosedMetadata.remember facts query {value := true, equation}

def certifyCallee (doc id proof : Expr) : MetaM Unit := do
  let query ← mkAppM ``Sem.Tv.constantsCoverReads #[doc, id]
  let equation ← DocumentFacts.proof (mkExpectedPropHint proof (← mkEq query (toExpr true)))
  ClosedMetadata.remember facts query {value := true, equation}

elab "achates_tv_static_reads " doc:term:max source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``Sem.FieldKey))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareReads (← instantiateMVars doc) (← instantiateMVars source)

elab "achates_tv_static_coverage " doc:term:max id:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (mkStrLit id.getString)

end AchatesProof.Tv.PreparedStatic
