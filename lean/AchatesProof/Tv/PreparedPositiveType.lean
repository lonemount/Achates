import AchatesProof.Tv.ClassFacts

/-! Nonsealed typing consumes one selected record, its prepared eligibility
and completed class-field dependencies. No caller runs the document fuel. -/
namespace AchatesProof.Tv.PreparedPositiveType
open Lean Meta

def fieldValue (doc : Sem.Ir.Doc) (fuel : Nat) (mode : Bool) (f : Sem.Ir.Field) : Bool :=
  (!mode || f.isFinal) && match f.ty with
  | .I | .J | .Z | .B | .S | .C => true
  | .arr t => !mode && (Sem.Ty.arr t).arrayShape.isSome
  | .cls child => Sem.classTypeAt doc fuel mode child
  | _ => false

def Field (doc : Sem.Ir.Doc) (mode : Bool) (f : Sem.Ir.Field) (steps : Nat) (value : Bool) : Prop :=
  ∀ fuel, steps ≤ fuel → fieldValue doc fuel mode f = value

def Fields (doc : Sem.Ir.Doc) (mode : Bool) (fs : List Sem.Ir.Field) (steps : Nat)
    (value : Bool) : Prop := ∀ fuel, steps ≤ fuel → fs.all (fieldValue doc fuel mode) = value

theorem field_reference (doc : Sem.Ir.Doc) (mode : Bool) (f : Sem.Ir.Field) (child : String)
    (steps : Nat) (guard typed value : Bool) (ty : f.ty = .cls child)
    (localEq : (!mode || f.isFinal) = guard)
    (done : PreparedClassType.Complete doc mode child steps typed)
    (joined : (guard && typed) = value) : Field doc mode f steps value := by
  intro fuel bound
  simp only [fieldValue, ty, localEq, done fuel bound, joined]

theorem fields_nil (doc : Sem.Ir.Doc) (mode : Bool) : Fields doc mode [] 0 true := by
  intro fuel _
  rfl

theorem fields_cons (doc : Sem.Ir.Doc) (mode : Bool) (f : Sem.Ir.Field) (fs : List Sem.Ir.Field)
    (a b : Nat) (head tail value : Bool) (first : Field doc mode f a head)
    (rest : Fields doc mode fs b tail) (joined : (head && tail) = value) :
    Fields doc mode (f :: fs) (max a b) value := by
  intro fuel bound
  rw [List.all_cons, first fuel (by omega), rest fuel (by omega), joined]

theorem complete_plain (doc : Sem.Ir.Doc) (mode : Bool) (name : String) (c : Sem.Ir.Class)
    (steps : Nat) (allowed fieldResult value : Bool)
    (valid : Sem.className name = true) (selected : Sem.findClass doc name = some c)
    (plain : c.sealed = none) (shape : (Sem.plainClass doc c || Sem.variantClass doc c) = allowed)
    (fields : Fields doc mode c.fields steps fieldResult)
    (joined : (allowed && fieldResult) = value) :
    PreparedClassType.Complete doc mode name (steps + 1) value := by
  intro fuel bound
  cases fuel with
  | zero => omega
  | succ n =>
    rw [ClassFacts.class_type_plain doc n mode name c valid selected plain, shape]
    change (allowed && c.fields.all (fieldValue doc n mode)) = value
    rw [fields n (by omega), joined]

theorem complete_bad_name (doc : Sem.Ir.Doc) (mode : Bool) (name : String)
    (bad : Sem.className name = false) : PreparedClassType.Complete doc mode name 0 false := by
  intro fuel _
  cases fuel with
  | zero => rfl
  | succ n => exact ClassFacts.class_type_bad_name doc n mode name bad

theorem complete_missing (doc : Sem.Ir.Doc) (mode : Bool) (name : String)
    (valid : Sem.className name = true) (missing : Sem.findClass doc name = none) :
    PreparedClassType.Complete doc mode name 0 false := by
  intro fuel _
  cases fuel with
  | zero => rfl
  | succ n => exact ClassFacts.class_type_missing doc n mode name valid missing

theorem complete_denied (doc : Sem.Ir.Doc) (mode : Bool) (name : String) (c : Sem.Ir.Class)
    (valid : Sem.className name = true) (selected : Sem.findClass doc name = some c)
    (plain : c.sealed = none) (shape : (Sem.plainClass doc c || Sem.variantClass doc c) = false) :
    PreparedClassType.Complete doc mode name 0 false := by
  intro fuel _
  cases fuel with
  | zero => rfl
  | succ n => rw [ClassFacts.class_type_plain doc n mode name c valid selected plain, shape]; rfl

theorem plain_gate (doc : Sem.Ir.Doc) (c : Sem.Ir.Class)
    (plain : Sem.plainClass doc c = true) :
    (Sem.plainClass doc c || Sem.variantClass doc c) = true := by rw [plain]; rfl

theorem variant_gate (doc : Sem.Ir.Doc) (c : Sem.Ir.Class) (value : Bool)
    (plain : Sem.plainClass doc c = false) (variant : Sem.variantClass doc c = value) :
    (Sem.plainClass doc c || Sem.variantClass doc c) = value := by rw [plain, variant]; rfl

private structure FieldFact where
  steps : Nat
  value : Bool
  complete : Expr

private def field (doc mode f : Expr) : MetaM FieldFact := do
  let guardQuery ← mkAppM ``Bool.or #[← mkAppM ``Bool.not #[mode],
    ← mkAppM ``Sem.Ir.Field.isFinal #[f]]
  let guard ← withTransparency .all <| Meta.reduce guardQuery
  unless guard.isConstOf ``Bool.true || guard.isConstOf ``Bool.false do
    throwError "tv.class.type.field.guard"
  let typedQuery ← mkAppM ``Sem.Ir.Field.ty #[f]
  let ty ← withTransparency .all <| Meta.reduce typedQuery
  if guard.isConstOf ``Bool.true && ty.isAppOfArity ``Sem.Ty.cls 1 then
    let child := ty.appArg!
    let .lit (.strVal _) := child | throwError "tv.class.type.field.name"
    let done ← PreparedClassType.getComplete doc mode child
    let joined ← DocumentFacts.equation (← mkAppM ``Bool.and #[guard, toExpr done.value]) (toExpr done.value)
    let complete ← mkAppM ``field_reference #[doc, mode, f, child, mkNatLit done.steps,
      guard, toExpr done.value, toExpr done.value, ← DocumentFacts.equation typedQuery ty,
      ← DocumentFacts.equation guardQuery guard, done.complete, joined]
    return {steps := done.steps, value := done.value, complete := ← DocumentFacts.proof complete}
  -- Either a locally false guard or a non-class type. Document metadata is
  -- absent from the selected branch; checking its equation does only local work.
  let valueQuery ← mkAppM ``fieldValue #[doc, mkNatLit 0, mode, f]
  let value ← withTransparency .all <| Meta.reduce valueQuery
  unless value.isConstOf ``Bool.true || value.isConstOf ``Bool.false do
    throwError "tv.class.type.field.local"
  let checked ← withLocalDeclD `fuel (mkConst ``Nat) fun fuel => do
    withLocalDeclD `bound (← mkAppM ``LE.le #[mkNatLit 0, fuel]) fun bound => do
      let proof ← DocumentFacts.equation (← mkAppM ``fieldValue #[doc, fuel, mode, f]) value
      mkLambdaFVars #[fuel, bound] proof
  let complete ← DocumentFacts.proof (mkExpectedPropHint checked
    (← mkAppM ``Field #[doc, mode, f, mkNatLit 0, value]))
  return {steps := 0, value := value.isConstOf ``Bool.true, complete}

/-- The field list is this record's own data, never the document's records. -/
private def fields (doc mode source : Expr) : MetaM FieldFact := do
  let literal ← withTransparency .all <| Meta.reduce source
  let mut items := #[]
  let mut tail := literal
  while tail.isAppOfArity ``List.cons 3 do
    items := items.push tail.getAppArgs[1]!
    tail := tail.getAppArgs[2]!
  unless tail.isAppOfArity ``List.nil 1 do throwError "tv.class.type.fields"
  let mut fs ← mkListLit (mkConst ``Sem.Ir.Field) []
  let mut checked ← mkAppM ``fields_nil #[doc, mode]
  let mut steps := 0
  let mut value := true
  for f in items.toList.reverse do
    let first ← field doc mode f
    let next := max first.steps steps
    let result := first.value && value
    let joined ← DocumentFacts.equation (← mkAppM ``Bool.and
      #[toExpr first.value, toExpr value]) (toExpr result)
    let proof ← mkAppM ``fields_cons #[doc, mode, f, fs, mkNatLit first.steps,
      mkNatLit steps, toExpr first.value, toExpr value, toExpr result,
      first.complete, checked, joined]
    fs ← mkAppM ``List.cons #[f, fs]
    checked ← DocumentFacts.proof (mkExpectedPropHint proof
      (← mkAppM ``Fields #[doc, mode, fs, mkNatLit next, toExpr result]))
    steps := next
    value := result
  let complete ← DocumentFacts.proof (mkExpectedPropHint checked
    (← mkAppM ``Fields #[doc, mode, source, mkNatLit steps, toExpr value]))
  return {steps, value, complete}

/-- Prepare one nonsealed first-match record, consuming completed field
dependencies and the prepared plain/variant eligibility. -/
def prepare (doc mode name : Expr) : MetaM PreparedClassType.Fact := do
  if #[doc, mode, name].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.class.type.open"
  unless mode.isConstOf ``Bool.true || mode.isConstOf ``Bool.false do
    throwError "tv.class.type.mode"
  let .lit (.strVal _) := name | throwError "tv.class.type.name"
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  discard <| Source.get source
  let validQuery ← mkAppM ``Sem.className #[name]
  let validValue ← withTransparency .all <| Meta.reduce validQuery
  let valid ← DocumentFacts.equation validQuery validValue
  if validValue.isConstOf ``Bool.false then
    return ← PreparedClassType.publish doc mode name 0 false
      (← mkAppM ``complete_bad_name #[doc, mode, name, valid])
  unless validValue.isConstOf ``Bool.true do throwError "tv.class.type.classname"
  let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
  let found ← DocumentFacts.proof (mkExpectedPropHint selected.equation
    (← mkEq (← mkAppM ``Sem.findClass #[doc, name]) selected.value))
  if selected.value.isAppOfArity ``Option.none 1 then
    return ← PreparedClassType.publish doc mode name 0 false
      (← mkAppM ``complete_missing #[doc, mode, name, valid, found])
  unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.type.missing"
  let c := selected.value.appArg!
  let sealedQuery ← mkAppM ``Sem.Ir.Class.sealed #[c]
  let sealedValue ← withTransparency .all <| whnf sealedQuery
  unless sealedValue.isAppOfArity ``Option.none 1 do throwError "tv.class.type.plain"
  let plain ← DocumentFacts.equation sealedQuery sealedValue
  let (plainValue, plainEq) ← ClassFacts.equation (← mkAppM ``Sem.plainClass #[doc, c])
  let (allowed, shape) ← if plainValue.isConstOf ``Bool.true then
      pure (toExpr true, ← mkAppM ``plain_gate #[doc, c, plainEq])
    else if plainValue.isConstOf ``Bool.false then do
      let variant ← PreparedVariantClass.get doc c
      pure (toExpr variant.value, ← mkAppM ``variant_gate
        #[doc, c, toExpr variant.value, plainEq, variant.equation])
    else throwError "tv.class.type.shape"
  if allowed.isConstOf ``Bool.false then
    return ← PreparedClassType.publish doc mode name 0 false
      (← mkAppM ``complete_denied #[doc, mode, name, c, valid, found, plain, shape])
  let fs ← fields doc mode (← mkAppM ``Sem.Ir.Class.fields #[c])
  let value := allowed.isConstOf ``Bool.true && fs.value
  let joined ← DocumentFacts.equation (← mkAppM ``Bool.and #[allowed, toExpr fs.value]) (toExpr value)
  let proof ← mkAppM ``complete_plain #[doc, mode, name, c, mkNatLit fs.steps,
    allowed, toExpr fs.value, toExpr value, valid, found, plain, shape, fs.complete, joined]
  PreparedClassType.publish doc mode name (fs.steps + 1) value proof

elab "achates_tv_class_type_plain " doc:term:max mode:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let mode ← Elab.Term.elabTermEnsuringType mode (mkConst ``Bool)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (← instantiateMVars mode) (mkStrLit name.getString)

end AchatesProof.Tv.PreparedPositiveType
