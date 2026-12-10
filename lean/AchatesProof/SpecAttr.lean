import AchatesProof.Spec

/-! The scoped specification registry must be imported before using `@[jspec]`.
Candidates are ordered by priority (descending), key specificity (descending),
then full declaration name (ascending). Explicit tactic arguments and local
hypotheses precede this registry. Import order never breaks a tie. -/

namespace AchatesProof.JStep
open Lean Meta

structure Parts where
  fn : Expr
  args : Array Expr

def Parts.x (p : Parts) : Expr := p.args[1]!

def parseSpec? (t : Expr) : Option Parts :=
  let t := t.consumeMData
  if t.isAppOfArity ``Spec 4 then some ⟨t.getAppFn, t.getAppArgs⟩ else none

def isSpecType (t : Expr) : Bool := t.getForallBody.isAppOfArity ``Spec 4

structure Entry where
  keys : Array DiscrTree.Key
  name : Name
  priority : Nat
  specificity : Nat
  deriving Inhabited, BEq

initialize ext : SimpleScopedEnvExtension Entry (DiscrTree Entry) ←
  registerSimpleScopedEnvExtension {
    addEntry := fun d e => d.insertKeyValue e.keys e
    initial := {}
  }

syntax (name := jspec) "jspec" (num)? : attr

initialize registerBuiltinAttribute {
  name := `jspec
  descr := "a total JResult specification for jstep (optional numeric priority)"
  add := fun declName stx attrKind => do
    let (keys, specificity) ← (do
      let info ← getConstInfo declName
      unless info.isTheorem do throwError "@[jspec]: expected a theorem"
      let (_, _, concl) ← forallMetaTelescopeReducing info.type
      let some p := parseSpec? concl
        | throwError "@[jspec]: {declName} does not conclude with Spec x P Q"
      let keys ← DiscrTree.mkPath p.x
      let specificity := keys.foldl (fun n k => match k with | .star => n | _ => n + 1) 0
      pure (keys, specificity) : MetaM _).run'
    let priority := if stx[1].isNone then 1000 else (⟨stx[1][0]⟩ : TSyntax `num).getNat
    ext.add { keys, name := declName, priority, specificity } attrKind
}

def declaredSpecs (m : Expr) : MetaM (Array Name) := do
  let entries ← (ext.getState (← getEnv)).getMatch m
  return (entries.qsort fun a b =>
    if a.priority != b.priority then a.priority > b.priority
    else if a.specificity != b.specificity then a.specificity > b.specificity
    else Name.lt a.name b.name).map (·.name)

initialize bvSimpExt : SimpExtension ← registerSimpAttr `java_bv "proved normalization equations for sealed Java and JDK operations"

end AchatesProof.JStep
