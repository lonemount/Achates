import AchatesProof.Templates
import AchatesProof.Models.Funs
import ReviewM8T5j.Honest

/-! M8-T5j review: tags that reach a declaration by another route than the commands (`templateAttr.setParam`,
`witnessAttr.setParam`, public, as M8-T5:docs/promise/proof-templates.md section 1 says), left in place: nothing here calls
`verify`, so the module builds and exports the records. Each declaration is a real theorem, and each record breaks exactly one
rule of section 2 or of the recomputation (`m8-t5b-binding.md`, "The check", round 5): the type of each `pN` is built from an
honest statement's type with one constant or one subterm changed, so it is the schema at the record's holes, and only the
rule named in its comment stands between it and an accepted statement. `AchatesProof/ReviewM8T5jImport.lean` imports this
module and requires `verify` to refuse each by that rule. Builds with no message. -/

namespace ReviewM8T5j.Planted
open Lean Meta Elab Command Term
open ReviewM8T5j.Models ReviewM8T5j.Honest

def localModel (x : JInt) : JResult JInt := .ok x
def zeroViaH : JInt := match h 0#32 with | .ok v => v | _ => 1#32
theorem plainThm : True := trivial

-- An honest statement of this module, written by the command, about a two-parameter model.
achates_theorem exnFree e2 (a : JInt) (b : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5j.Models.k) := ⟨a + b, rfl⟩
achates_witness exnFree e2 0#32, 0#32

def record (n : Name) : TermElabM AchatesProof.Templates.Instance := do
  let some i := AchatesProof.Templates.templateAttr.getParam? (← getEnv) n | throwError "no record {n}"
  return i
def term (stx : Term) (ty : Expr) : TermElabM Expr := do
  let e ← elabTermEnsuringType stx ty
  synthesizeSyntheticMVarsNoPostponing
  instantiateMVars e
def declare (name : Name) (ty : Expr) (proof : Term) : TermElabM Unit := do
  let value ← term proof ty
  addDecl (.thmDecl { name, levelParams := [], type := ty, value })
def stmt (name : Name) (inst : AchatesProof.Templates.Instance) : TermElabM Unit := do
  setEnv (← ofExcept (AchatesProof.Templates.templateAttr.setParam (← getEnv) name inst))
def wit (name thm : Name) (inputs : Array Expr) : TermElabM Unit := do
  setEnv (← ofExcept (AchatesProof.Templates.witnessAttr.setParam (← getEnv) name { theoremName := thm, inputs }))
def swap (e : Expr) (a b : Name) : Expr := e.replace fun t => if t.isConstOf a then some (mkConst b) else none
def typeOf (n : Name) : TermElabM Expr := return (← getConstInfo n).type
def jint : Expr := mkConst ``JInt

run_cmd liftTermElabM do
  -- p1, the type rule: f2's record, every hole passing, on a theorem of another type.
  declare `ReviewM8T5j.Planted.p1 (← term (← `(∀ (a b : JInt), True)) (mkSort .zero)) (← `(fun _ _ => trivial))
  stmt `ReviewM8T5j.Planted.p1 (← record ``f2)
  -- p2, the model prefix rule: the model k.loop0 lies under the generated constant k.
  declare `ReviewM8T5j.Planted.p2 (swap (← typeOf ``e2) ``k ``k.loop0) (← `(fun a _ _ => ⟨a, rfl⟩))
  stmt `ReviewM8T5j.Planted.p2 { (← record ``e2) with model := ``k.loop0 }
  -- p3, the model module rule: a model of the statement's own module, not a generated one.
  declare `ReviewM8T5j.Planted.p3 (swap (← typeOf ``e1) ``h ``localModel) (← `(fun x _ => ⟨x, rfl⟩))
  stmt `ReviewM8T5j.Planted.p3 { (← record ``e1) with model := ``localModel }
  -- p4, the binder type rule: `BitVec 32` is JInt unfolded (defeq, not the same expression).
  let bv ← term (← `(BitVec 32)) (mkSort (.succ .zero))
  let .forallE n _ body bi := (← typeOf ``e1) | throwError "shape"
  declare `ReviewM8T5j.Planted.p4 (.forallE n bv body bi) (← `(fun x _ => ⟨x, rfl⟩))
  stmt `ReviewM8T5j.Planted.p4 { (← record ``e1) with binders := #[(`Exists, bv)] }
  -- p5, the reach rule: a pre that reads the model (the statement then follows from hpre).
  let pre ← term (← `(fun x : JInt => h x = JResult.ok 0#32)) (mkForall `x .default jint (mkSort .zero))
  let .forallE n d (.forallE n2 _ b2 bi2) bi := (← typeOf ``e1) | throwError "shape"
  declare `ReviewM8T5j.Planted.p5 (.forallE n d (.forallE n2 pre.bindingBody! b2 bi2) bi) (← `(fun _ hp => ⟨_, hp⟩))
  stmt `ReviewM8T5j.Planted.p5 { (← record ``e1) with pre }
  -- p6, the fn module rule: another model function of the package (it does not reach k).
  declare `ReviewM8T5j.Planted.p6 (swap (← typeOf ``q2) ``mine2 ``k2) (← `(fun _ _ _ => rfl))
  stmt `ReviewM8T5j.Planted.p6 { (← record ``q2) with fn := some (mkConst ``k2) }
  -- p7, the fn module rule: a library's function (AchatesProof's own stand-in).
  declare `ReviewM8T5j.Planted.p7 (swap (← typeOf ``q2) ``mine2 ``AchatesProof.Models.k) (← `(fun _ _ _ => rfl))
  stmt `ReviewM8T5j.Planted.p7 { (← record ``q2) with fn := some (mkConst ``AchatesProof.Models.k) }
  -- p8, the holes rule: loopInv's record with a spec it has no hole for, well typed (JInt → JInt), so only the holes
  -- rule refuses it (the schema would ignore it).
  declare `ReviewM8T5j.Planted.p8 (← typeOf ``l1) (← `(l1))
  stmt `ReviewM8T5j.Planted.p8 { (← record ``l1) with
    spec := some (← term (← `(fun x : JInt => x)) (mkForall `x .default jint jint)) }
  -- p9, the fingerprint: exnFree's record under funCorrect's fingerprint.
  declare `ReviewM8T5j.Planted.p9 (← typeOf ``e1) (← `(e1))
  stmt `ReviewM8T5j.Planted.p9 { (← record ``e1) with fingerprint := "833ae01b89fa4d084862292f8d582fa5efb7e1be00e41272fe6dac8fc6d971de" }
  -- p10, the model module rule read from the statement's module, not the checker's: AchatesProof.Models.h is generated
  -- for a statement rooted at AchatesProof (the importer's root), not for this one, rooted at ReviewM8T5j.
  declare `ReviewM8T5j.Planted.p10 (swap (← typeOf ``e1) ``h ``AchatesProof.Models.h) (← `(fun x _ => ⟨x, rfl⟩))
  stmt `ReviewM8T5j.Planted.p10 { (← record ``e1) with model := ``AchatesProof.Models.h }
  -- w1, a witness input that reaches the model (zeroViaH reads h).
  declare `ReviewM8T5j.Planted.w1 (← term (← `(zeroViaH = 0#32)) (mkSort .zero)) (← `(rfl))
  wit `ReviewM8T5j.Planted.w1 ``e1 #[mkConst ``zeroViaH]
  -- w2, loopInv: an input that is not the statement's own witness (l1 has 1#32).
  declare `ReviewM8T5j.Planted.w2 (mkConst ``True) (← `(trivial))
  wit `ReviewM8T5j.Planted.w2 ``l1 #[← term (← `(2#32)) jint]
  -- w3, the witness type rule: True is not e1's pre at 0#32.
  declare `ReviewM8T5j.Planted.w3 (mkConst ``True) (← `(trivial))
  wit `ReviewM8T5j.Planted.w3 ``e1 #[← term (← `(0#32)) jint]
  -- w4, a witness of a theorem without a statement's tag.
  declare `ReviewM8T5j.Planted.w4 (mkConst ``True) (← `(trivial))
  wit `ReviewM8T5j.Planted.w4 ``plainThm #[← term (← `(0#32)) jint]
  -- w5, the witness arity: no input for a one-parameter model.
  declare `ReviewM8T5j.Planted.w5 (← term (← `(0#32 = 0#32)) (mkSort .zero)) (← `(rfl))
  wit `ReviewM8T5j.Planted.w5 ``e1 #[]
  -- w6, a witness input of another type than the binder's (a JLong for a JInt), for e2, whose pre ignores its inputs: the
  -- type True is that pre at any inputs, so only the inputs' typed rule refuses it.
  declare `ReviewM8T5j.Planted.w6 (mkConst ``True) (← `(trivial))
  wit `ReviewM8T5j.Planted.w6 ``e2 #[← term (← `(0#64)) (mkConst ``JLong), ← term (← `(0#32)) jint]
  -- b1, both tags on one declaration.
  declare `ReviewM8T5j.Planted.b1 (← typeOf ``e1) (← `(e1))
  stmt `ReviewM8T5j.Planted.b1 (← record ``e1)
  wit `ReviewM8T5j.Planted.b1 ``e1 #[← term (← `(0#32)) jint]

end ReviewM8T5j.Planted
