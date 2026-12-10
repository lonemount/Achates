import AchatesProof.Tv.Value

/-! Cheap necessary field checks avoid recursive class classification for records
that cannot be immutable. Every alternate query is proved equal to the original. -/
namespace Sem.Tv
open Ir
def valueFieldCandidate (f : Field) : Bool := f.isFinal && match f.ty with
  | .I | .J | .Z | .B | .S | .C | .cls _ => true
  | _ => false

theorem list_all_false_of_guard {α : Type} (xs : List α) (p q : α → Bool)
    (bad : xs.all p = false) (guard : ∀ x, p x = false → q x = false) :
    xs.all q = false := by
  revert bad
  induction xs with
  | nil => intro bad; cases bad
  | cons x xs ih =>
    intro bad
    cases h : p x with
    | false => simp only [List.all_cons,guard x h,Bool.false_and]
    | true =>
      have rest : xs.all p = false := by simpa only [List.all_cons,h,Bool.true_and] using bad
      simp only [List.all_cons,ih rest,Bool.and_false]

theorem valueClass_sealed_false (doc : Doc) (name : String) (c : Class)
    (found : findClass doc name = some c) (notPlain : c.sealed.isNone = false) :
    valueClass doc name = false := by
  unfold valueClass
  rw [found]
  change (classTypeAt doc (doc.classes.length + 1) true name && c.sealed.isNone) = false
  rw [notPlain,Bool.and_false]

theorem valueClass_fields_false (doc : Doc) (name : String) (c : Class)
    (found : findClass doc name = some c) (unsealed : c.sealed = none)
    (bad : c.fields.all valueFieldCandidate = false) : valueClass doc name = false := by
  have first : classTypeAt doc (doc.classes.length + 1) true name = false := by
    rw [classTypeAt]
    split
    · rfl
    · rw [found]
      dsimp only
      rw [unsealed]
      refine (congrArg (fun b : Bool => (plainClass doc c || variantClass doc c) && b) ?_).trans (Bool.and_false _)
      apply list_all_false_of_guard c.fields valueFieldCandidate _ bad
      intro f hf
      cases ht : f.ty <;> simp_all [valueFieldCandidate]
  unfold valueClass
  rw [first]
  rfl

def valueClassGuarded (doc : Doc) (name : String) : Bool :=
  match findClass doc name with
  | none => false
  | some c => if c.sealed.isNone && c.fields.all valueFieldCandidate then valueClass doc name else false

theorem valueClassGuarded_eq (doc : Doc) (name : String) :
    valueClassGuarded doc name = valueClass doc name := by
  unfold valueClassGuarded
  cases hc : findClass doc name with
  | none => simp [hc,valueClass]
  | some c =>
    cases hs : c.sealed with
    | some children =>
      have hv := valueClass_sealed_false doc name c hc (by simp [hs])
      simp [hv]
    | none =>
      cases hf : c.fields.all valueFieldCandidate with
      | false =>
        have hv := valueClass_fields_false doc name c hc hs hf
        simp [hv]
      | true => simp only [hs,Option.isNone_none,hf,Bool.true_and,ite_true]

/-- The empty value-object scope uses the same class classifier as layout
checking, including its proved early negative cases. -/
def noValueRow (doc : Doc) (c : Class) : Bool := !valueClassGuarded doc c.name

def noValueClassesGuarded (doc : Doc) : Bool :=
  doc.classes.all fun c => !valueClassGuarded doc c.name

theorem noValueClassesGuarded_eq (doc : Doc) :
    noValueClassesGuarded doc = doc.classes.all (fun c => !valueClass doc c.name) := by
  simp only [noValueClassesGuarded,valueClassGuarded_eq]

def fieldTargetRow (doc : Doc) (name : String) (c : Class) : Bool :=
  !(subclass doc c.name name).getD false || valueClassGuarded doc c.name

def valueFieldClosedGuarded (doc : Doc) : Ty → Bool
  | .I | .J | .Z | .B | .S | .C => true
  | .cls name => !(findClass doc name).any (·.kind == "interface") && doc.classes.all fun c =>
      !(subclass doc c.name name).getD false || valueClassGuarded doc c.name
  | _ => false

theorem valueFieldClosedGuarded_eq (doc : Doc) (ty : Ty) :
    valueFieldClosedGuarded doc ty = valueFieldClosed doc ty := by
  cases ty <;> simp [valueFieldClosedGuarded,valueFieldClosed,valueClassGuarded_eq]

def closedFieldRow (doc : Doc) (kf : InstanceKey × Field) : Bool :=
  valueFieldClosedGuarded doc kf.2.ty

def layoutRow (doc : Doc) (c : Class) : Bool :=
  !valueClassGuarded doc c.name || match fieldsOf doc c.name with
    | none => false
    | some fields => fields.all (closedFieldRow doc)

def valueLayoutGuarded (doc : Doc) : Bool :=
  doc.classes.all fun c => !valueClassGuarded doc c.name || match fieldsOf doc c.name with
    | none => false
    | some fields => fields.all fun kf => valueFieldClosedGuarded doc kf.2.ty

theorem valueLayoutGuarded_eq (doc : Doc) : valueLayoutGuarded doc = valueLayout doc := by
  simp only [valueLayoutGuarded,valueLayout,valueClassGuarded_eq,valueFieldClosedGuarded_eq]
  rfl

theorem field_closed_selected (doc : Doc) (name : String) (found : Option Class) (closed : Bool)
    (selected : findClass doc name = found)
    (checked : doc.classes.all (fieldTargetRow doc name) = closed) :
    valueFieldClosedGuarded doc (.cls name) =
      (!(found.any (·.kind == "interface")) && closed) := by
  change (!(findClass doc name).any (·.kind == "interface") &&
    doc.classes.all (fieldTargetRow doc name)) = _
  rw [selected, checked]
end Sem.Tv
