import AchatesProof.Tv.Static
import AchatesProof.Tv.ReadBoundary
import AchatesProof.Tv.NestedTyping

/-! IR-spec 2.7: extracted array contents, by value. The certificates below
never require distinct identities, either within one slot or between slots. -/
namespace Sem.Tv
open Ir

inductive ConstantRows {α : Type} (row : ConstantElem → α → Prop) :
    List ConstantElem → List α → Prop
  | nil : ConstantRows row [] []
  | cons {entry model entries models} : row entry model → ConstantRows row entries models →
      ConstantRows row (entry::entries) (model::models)

def ConstantElemAbs {α : Type} [Abs α] (doc : Doc) (heap : Heap)
    (nodes : List ConstantArray) (fuel : Nat) (elem : Ty)
    (entry : ConstantElem) (model : α) : Prop :=
  match entry with
  | .scalar text => ∀ value, evalConst {} elem text = some value →
      Abs.abs doc heap value = some model
  | .ref child => ∀ identity, constantArrayAgrees heap nodes fuel elem child identity →
      Abs.abs doc heap (.ref (some identity)) = some model

theorem constant_element_scalar {α : Type} [Abs α] (doc : Doc) (heap : Heap)
    (nodes : List ConstantArray) (fuel : Nat) (elem : Ty) (text : String)
    (value : Val) (model : α) (evaluated : evalConst {} elem text = some value)
    (row : Abs.abs doc heap value = some model) :
    ConstantElemAbs doc heap nodes fuel elem (.scalar text) model := by
  intro raw actual
  have same := Option.some.inj (actual.symm.trans evaluated)
  subst raw
  exact row

theorem constant_element_ref {α : Type} [Abs α] (doc : Doc) (heap : Heap)
    (nodes : List ConstantArray) (fuel : Nat) (elem : Ty) (child : Nat) (model : α)
    (row : ∀ identity, constantArrayAgrees heap nodes fuel elem child identity →
      Abs.abs doc heap (.ref (some identity)) = some model) :
    ConstantElemAbs doc heap nodes fuel elem (.ref child) model := row

theorem constant_elements_abs {α : Type} [Abs α] (doc : Doc) (heap : Heap)
    (nodes : List ConstantArray) (fuel : Nat) (elem : Ty)
    (elements : List ConstantElem) (models : List α) (values : List Val)
    (rows : ConstantRows (ConstantElemAbs doc heap nodes fuel elem) elements models)
    (length : values.length = elements.length)
    (agrees : ∀ (i : Nat) (x : ConstantElem), elements[i]? = some x → match x with
      | .scalar text => ∃ v, evalConst {} elem text = some v ∧ values[i]? = some v
      | .ref child => ∃ next, values[i]? = some (.ref (some next)) ∧
          constantArrayAgrees heap nodes fuel elem child next) :
    values.mapM (Abs.abs (α := α) doc heap) = some models := by
  induction rows generalizing values with
  | nil =>
    have empty : values = [] := List.length_eq_zero_iff.mp length
    subst values
    rfl
  | @cons entry model elements models row rows ih =>
    cases values with
    | nil => simp at length
    | cons value values =>
      have first : Abs.abs doc heap value = some model := by
        have actual := agrees 0 entry rfl
        cases entry with
        | scalar text =>
          obtain ⟨raw,evaluated,stored⟩ := actual
          have same : value = raw := Option.some.inj stored
          subst value
          exact row raw evaluated
        | ref child =>
          obtain ⟨identity,stored,childRow⟩ := actual
          have same : value = .ref (some identity) := Option.some.inj stored
          subst value
          exact row identity childRow
      have rest := ih values (Nat.succ.inj length) (fun i x found => agrees (i+1) x found)
      simp only [List.mapM_cons,first,rest]
      rfl

/-- The selected record is checked against the entire finite node table.
The semantic witness can reuse any actual heap identity with these values. -/
theorem constant_array_abs {α : Type} [Abs α] (doc : Doc) (heap : Heap)
    (nodes : List ConstantArray) (fuel root : Nat) (elem : Ty)
    (record : ConstantArray) (model : JArray α)
    (selected : nodes.filter (fun c => c.id == root) = [record])
    (carrier : carrierMatches elem (Abs.descr (α := α)).ty = true)
    (rows : ConstantRows (ConstantElemAbs doc heap nodes fuel elem) record.elements model.val) :
    ∀ identity, constantArrayAgrees heap nodes (fuel+1) (.arr elem) root identity →
      Abs.abs doc heap (.ref (some identity)) = some (some model) := by
  intro identity agrees
  obtain ⟨actual,member,named,tag,actualElem,array,shape,stored,typed,length,values⟩ := agrees
  have found : actual ∈ nodes.filter (fun c => c.id == root) :=
    List.mem_filter.mpr ⟨member,beq_iff_eq.mpr named⟩
  rw [selected] at found
  have same : actual = record := List.mem_singleton.mp found
  subst actual
  have sameElem : elem = actualElem := Ty.arr.inj shape
  subst actualElem
  exact abs_array doc heap identity elem array model stored carrier typed
    (constant_elements_abs doc heap nodes fuel elem record.elements model.val array.values rows length values)

theorem constant_array_accepts (doc : Doc) (heap : Heap) (nodes : List ConstantArray)
    (fuel root identity : Nat) (elem : Ty)
    (shape : (Ty.arr elem).arrayShape.isSome = true)
    (agrees : constantArrayAgrees heap nodes (fuel+1) (.arr elem) root identity) :
    accepts doc heap (.arr elem) (.ref (some identity)) = true := by
  obtain ⟨_,_,_,_,actual,array,same,stored,typed,_⟩ := agrees
  have eq := Ty.arr.inj same
  subst actual
  simp only [accepts,stored]
  cases hs : (Ty.arr elem).arrayShape <;> simp_all [ty_beq_self]

theorem constant_array_abstract {α : Type} [Abs α] (doc : Doc) (heap : Heap)
    (identity : Nat) (model : JArrayRef α)
    (row : Abs.abs doc heap (.ref (some identity)) = some model) :
    abstract doc heap false (.ref (some identity)) false = some model := by
  exact row

/-- A constant's contents are already fixed. Inverting its row must retain
that checked model, rather than introduce a new arbitrary content variable. -/
theorem constant_array_view {α : Type} [Abs α] (doc : Doc) (heap : Heap)
    (identity : Nat) (model : JArray α)
    (row : Abs.abs doc heap (.ref (some identity)) = some (some model)) :
    ∃ elem array, ArrayFacts doc heap (.ref (some identity)) (some model) identity elem array model := by
  obtain ⟨actual,elem,array,contents,raw,stored,carrier,typed,pairwise,sameModel⟩ :=
    abs_array_inv doc heap (.ref (some identity)) (some model) row
  have sameIdentity : identity = actual := Option.some.inj (Val.ref.inj raw)
  subst actual
  have sameContents : model = contents := Option.some.inj sameModel
  subst contents
  exact ⟨elem,array,rfl,stored,carrier,typed,pairwise,rfl⟩

end Sem.Tv
