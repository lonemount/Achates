import AchatesProof.Tv.WordClosure
import AchatesProof.Tv.PreparedWordSearch
import AchatesProof.Tv.PreparedReads

/-! Final expected-word assembly consumes only named roots. This command
does not prepare a missing dependency or run a document/class closure. -/
namespace Sem.Tv.PreparedWords
open Ir

def liftedMethod : Option MethodRecord → Option Method
  | some (.lifted m) => some m
  | _ => none

theorem method_of_lookup (doc : Doc) (id : String) (record : Option MethodRecord)
    (checked : findMethod doc id = record) : method doc id = liftedMethod record := by
  unfold method
  rw [checked]
  cases record with
  | none => rfl
  | some record => cases record <;> rfl

end Sem.Tv.PreparedWords

namespace AchatesProof.Tv.PreparedWords
open Lean Meta

def scanFor (doc id : Expr) : MetaM PreparedWordScan.Fact := do
  let activation ← PreparedActivation.get doc id
  let selectedRows ← SelectedRows.get doc activation.active
  PreparedWordScan.get selectedRows.scans.value

def prepare (doc id : Expr) : MetaM (Expr × Expr) := do
  let key ← mkAppM ``Sem.expectedWords #[doc, id]
  if key.hasFVar || key.hasMVar || key.hasLooseBVars then throwError "tv.words.open"
  if let some fact ← ExpectedWords.equation? doc id then return fact
  let source ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  let selected ← SourceSelect.get source
    (← SourceSelect.predicate (mkConst ``Sem.Ir.MethodRecord) id)
  let selection ← mkAppM ``Sem.Tv.PreparedWords.method_of_lookup
    #[doc, id, selected.value, selected.equation]
  let methodQuery ← mkAppM ``Sem.Tv.PreparedWords.liftedMethod #[selected.value]
  let method ← withTransparency .all <| whnf methodQuery
  let selection ← DocumentFacts.proof (← mkEqTrans selection
    (← DocumentFacts.equation methodQuery method))
  if method.isAppOfArity ``Option.none 1 then
    let value ← mkListLit (mkConst ``Sem.Word) []
    let proof ← mkAppM ``Sem.Tv.ExpectedWords.of_missing #[doc, id, selection]
    ExpectedWords.remember doc id value proof
    return ← ExpectedWords.equation doc id
  unless method.isAppOfArity ``Option.some 2 do throwError "tv.words.method"
  let m := method.appArg!
  let activation ← PreparedActivation.get doc id
  let selectedRows ← SelectedRows.get doc activation.active
  let scan ← PreparedWordScan.get selectedRows.scans.value
  let scanned ← mkEqTrans
    (← mkCongrArg (mkConst ``Sem.wordsMerge) selectedRows.scansEquation) scan.equation
  let scanned ← DocumentFacts.proof scanned
  let reads ← PreparedReads.get doc id
  let (leaf, leafEquation) ← match ← WordClosure.equation? true doc scan.names with
    | some reached => pure reached
    | none => PreparedWordSearch.equation .leaf doc scan.names
  let (node, nodeEquation) ← match ← WordClosure.equation? false doc scan.names with
    | some reached => pure reached
    | none => PreparedWordSearch.equation .node doc scan.names
  let proof ← mkAppM ``Sem.Tv.ActivationFacts.words_of_facts
    #[doc, id, m, activation.active, scan.value, toExpr reads.isEmpty, toExpr leaf, toExpr node,
      selection, activation.equation, scanned, reads.emptyEquation, leafEquation, nodeEquation]
  let boundary := (← inferType proof).getAppArgs[2]!
  -- Only ordinary parameters and the method id are evaluated now. Its code,
  -- the document and the active/class closures are absent from boundary.
  let reduced ← withTransparency .all <| Meta.reduce boundary
  let value ← DocumentFacts.namedValue reduced
  let proof ← mkEqTrans proof (← DocumentFacts.equation boundary value)
  ExpectedWords.remember doc id value proof
  ExpectedWords.equation doc id

elab "achates_tv_words " doc:term:max id:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (mkStrLit id.getString)

end AchatesProof.Tv.PreparedWords
