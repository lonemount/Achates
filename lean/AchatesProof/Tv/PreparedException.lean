import AchatesProof.Tv.PreparedClassFuel
import AchatesProof.Tv.SourceSelect
import AchatesExec.Sem.State

/-! A thrown class follows the interpreter's exact predefined cases
and the first-match superclass edges of its writer records. -/
namespace AchatesProof.Tv.PreparedException
open Lean Meta

def predefined (name : String) : Option JExn :=
  Sem.exnOf.go {} 1 name

theorem step (doc : Sem.Ir.Doc) (n : Nat) (name : String) :
    Sem.exnOf.go doc (n + 1) name = (match predefined name with
    | some exn => some exn
    | none => do
      let c ← Sem.findClass doc name
      let parent ← Sem.exnOf.go doc n c.super
      pure (JExn.sub name parent)) := by
  simp only [predefined, Sem.exnOf.go]
  split <;> rfl

def Complete (doc : Sem.Ir.Doc) (name : String) (steps : Nat) (exn : JExn) : Prop :=
  ∀ fuel, steps ≤ fuel → Sem.exnOf.go doc fuel name = some exn

theorem complete_predefined (doc : Sem.Ir.Doc) (name : String) (exn : JExn)
    (known : predefined name = some exn) : Complete doc name 1 exn := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ n => rw [step, known]

theorem complete_child (doc : Sem.Ir.Doc) (name : String) (c : Sem.Ir.Class)
    (steps : Nat) (parent : JExn) (localCase : predefined name = none)
    (selected : Sem.findClass doc name = some c)
    (done : Complete doc c.super steps parent) :
    Complete doc name (steps + 1) (JExn.sub name parent) := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ n =>
    rw [step, localCase, selected]
    change (do let exn ← Sem.exnOf.go doc n c.super; pure (JExn.sub name exn)) = _
    rw [done n (by omega)]
    rfl

structure Fact where
  steps : Nat
  exn : Expr
  complete : Expr
  equation : Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

def get (doc name : Expr) : MetaM Fact := do
  let some fact ← ClosedMetadata.find? facts (← mkAppM ``Sem.exnOf #[doc, name])
    | throwError "tv.exception.unprepared"
  return fact

def prepare (doc name : Expr) : MetaM Unit := do
  let query ← mkAppM ``Sem.exnOf #[doc, name]
  if (← ClosedMetadata.find? facts query).isSome then return
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  discard <| Source.get source
  let localQuery ← mkAppM ``predefined #[name]
  let localCase ← withTransparency .all <| whnf localQuery
  let localEq ← DocumentFacts.equation localQuery localCase
  let (steps, exn, complete) ← if localCase.isAppOfArity ``Option.some 2 then
      let exn := localCase.appArg!
      pure (1, exn, ← mkAppM ``complete_predefined #[doc, name, exn, localEq])
    else do
      let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
      unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.exception.class"
      let c := selected.value.appArg!
      let super ← mkAppM ``Sem.Ir.Class.super #[c]
      let parent ← get doc (← withTransparency .all <| whnf super)
      let found ← DocumentFacts.proof (mkExpectedPropHint selected.equation
        (← mkEq (← mkAppM ``Sem.findClass #[doc, name]) selected.value))
      let exn ← DocumentFacts.namedValue (← mkAppM ``JExn.sub #[name, parent.exn])
      let proof ← mkAppM ``complete_child #[doc, name, c, mkNatLit parent.steps,
        parent.exn, localEq, found, parent.complete]
      pure (parent.steps + 1, exn, proof)
  let complete ← DocumentFacts.proof (mkExpectedPropHint complete
    (← mkAppM ``Complete #[doc, name, mkNatLit steps, exn]))
  let fuel ← mkAppM ``HAdd.hAdd #[← mkAppM ``List.length #[source], mkNatLit 1]
  let bound ← PreparedClassFuel.bound doc steps fuel
  let result ← mkAppM ``Option.some #[exn]
  let equation ← DocumentFacts.proof
    (mkExpectedPropHint (mkAppN complete #[fuel, bound]) (← mkEq query result))
  ClosedMetadata.remember facts query {steps, exn, complete, equation}

elab "achates_tv_exception " doc:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepare (← instantiateMVars doc) (mkStrLit name.getString)

end AchatesProof.Tv.PreparedException
