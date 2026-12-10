import AchatesProof.Tv.ClassView
import AchatesProof.Tv.Value

/-! Closed-tree tags are observations of the actual library reader. They
retain the raw identity and its stored class; no variant creates an object.
The generic reader below is definitionally the achates_node reader's outer
spine. Its finite decoder is checked separately from the method walk. -/
namespace Sem.Tv
open Ir

def nodeRead {α : Type} (h : Heap) (raw : Val) (decode : String → Option α) : Option α := do
  let .ref (some n) := raw | none
  let .obj actual _ ← h.get n | none
  decode actual

def nodeBranch {α β : Type} (source : Option (Option β)) (inject : β → α) : Option (Option α) := do
  let some payload ← source | none
  some (some (inject payload))

theorem nodeRead_frame {α : Type} (h h' : Heap) (raw : Val)
    (before after : String → Option α) (hf : HeapFrame h h' (reach h raw))
    (same : ∀ actual, after actual = before actual) :
    nodeRead h' raw after = nodeRead h raw before := by
  cases raw <;> try rfl
  case ref r =>
    cases r with
    | none => rfl
    | some n =>
      simp only [nodeRead,hf n Reach.refl]
      cases h.get n with
      | none => rfl
      | some obj =>
        cases obj with
        | arr _ _ => rfl
        | obj actual _ => exact same actual

theorem nodeRead_object {α : Type} (h : Heap) (raw : Val) (cls : String)
    (n : Nat) (fields : List (InstanceKey × Val)) (decode : String → Option α)
    (view : ObjectFacts h raw cls n fields) : nodeRead h raw decode = decode cls := by
  rw [view.raw]
  simp [nodeRead,view.stored]

/-- The tag of a nullable model determines whether the same raw reference is
null, or names an object of that exact class. -/
def Tagged (h : Heap) (raw : Val) : Option String → Prop
  | none => raw = .ref none
  | some cls => ∃ n fields, ObjectFacts h raw cls n fields

/-- Two observations of one actual reference at one heap select the same
tag. Their model payloads need not agree. -/
theorem Tagged.unique {h : Heap} {raw : Val} {a b : Option String}
    (left : Tagged h raw a) (right : Tagged h raw b) : a = b := by
  cases a with
  | none =>
    cases b with
    | none => rfl
    | some cls =>
      obtain ⟨n,fs,view⟩ := right
      rw [view.raw] at left
      cases left
  | some cls =>
    obtain ⟨n,fs,view⟩ := left
    cases b with
    | none =>
      rw [view.raw] at right
      cases right
    | some other =>
      obtain ⟨n',fs',otherView⟩ := right
      have hn : n = n' := Option.some.inj (Val.ref.inj (view.raw.symm.trans otherView.raw))
      subst n'
      have stored := Option.some.inj (view.stored.symm.trans otherView.stored)
      exact congrArg some (Obj.obj.inj stored).1

theorem ObjectFacts.tagged {h : Heap} {raw : Val} {cls : String} {n : Nat}
    {fields : List (InstanceKey × Val)} (view : ObjectFacts h raw cls n fields) :
    Tagged h raw (some cls) := ⟨n,fields,view⟩

/-- Recover the decoder at the actual stored tag, retaining its raw identity. -/
theorem Tagged.decode {α : Type} {h : Heap} {raw : Val} {cls : String}
    (view : Tagged h raw (some cls)) (decode : String → Option α) (model : α)
    (row : nodeRead h raw decode = some model) : decode cls = some model := by
  rcases view with ⟨n,fields,view⟩
  rw [nodeRead_object h raw cls n fields decode view] at row
  exact row

theorem Tagged.abstract_read {α : Type} [Abs α] {h : Heap} {raw : Val} {cls : String}
    (view : Tagged h raw (some cls)) (doc : Doc) (nullable ctor : Bool) (model : α)
    (row : abstract doc h nullable raw ctor = some model) :
    (if ctor then Abs.ctorAbs doc h raw else Abs.abs doc h raw) = some model := by
  rcases view with ⟨n,fields,view⟩
  rw [view.raw] at row ⊢
  exact row

theorem Tagged.abstract_of_read {α : Type} [Abs α] {h : Heap} {raw : Val} {cls : String}
    (view : Tagged h raw (some cls)) (doc : Doc) (model : α)
    (row : Abs.abs doc h raw = some model) : abstract doc h false raw = some model := by
  rcases view with ⟨n,fields,view⟩
  rw [view.raw] at row ⊢
  exact row

/-- Payload inversion uses the constructor's left inverse, never its tag alone. -/
theorem nodeBranch_payload {α β : Type} (source : Option (Option β)) (inject : β → α)
    (project : α → Option β) (leftInverse : ∀ x, project (inject x) = some x)
    (payload : β) (row : nodeBranch source inject = some (some (inject payload))) :
    source = some (some payload) := by
  cases source with
  | none => cases row
  | some value =>
    cases value with
    | none => cases row
    | some value =>
      have same : inject value = inject payload := Option.some.inj (Option.some.inj row)
      have same : value = payload := Option.some.inj (by simpa only [leftInverse] using congrArg project same)
      cases same
      rfl

/-- Descriptor acceptance uses the actual object's tag. Every possible
variant must belong to the requested class; null needs its declared record. -/
theorem Tagged.return_accepts {h : Heap} {raw : Val} {tag : Option String}
    (view : Tagged h raw tag) (doc : Doc) (expected : String)
    (declared : (findClass doc expected).isNone = false)
    (_chain : (classChain doc expected).isSome = true)
    (valid : tag.all (fun actual => (subclass doc actual expected).getD false) = true) :
    accepts doc h (.cls expected) raw = true := by
  cases tag with
  | none =>
    change raw = .ref none at view
    rw [view]
    simp [accepts,declared]
  | some cls =>
    obtain ⟨n,fields,view⟩ := view
    have sub : (subclass doc cls expected).getD false = true := valid
    rw [view.raw]
    simp [accepts,declared,view.stored,sub]

/-- A tag can supply the root's immutable class, while heap typing and the
unchanged layout check justify all of its reachable children. -/
theorem Tagged.immutableReach {h : Heap} {raw : Val} {tag : Option String}
    (view : Tagged h raw tag) (doc : Doc) (typed : h.typed doc)
    (layout : valueLayout doc = true)
    (valid : tag.all (valueClass doc) = true) : ImmutableReach doc h raw := by
  cases tag with
  | none =>
    change raw = .ref none at view
    subst raw
    intro n reached
    cases reached
  | some cls =>
    obtain ⟨n,fields,view⟩ := view
    have value : valueClass doc cls = true := valid
    rw [view.raw]
    exact immutableReach_of_typed doc h n cls fields typed layout view.stored value

theorem Tagged.raw_eq {h : Heap} {raw next : Val} {tag : Option String}
    (view : Tagged h raw tag) (same : raw = next) : Tagged h next tag := same ▸ view

theorem Tagged.reference {h : Heap} {raw : Val} {tag : Option String}
    (view : Tagged h raw tag) : ∃ identity, raw = .ref identity := by
  cases tag with
  | none => exact ⟨none,view⟩
  | some _ =>
    obtain ⟨n,_,view⟩ := view
    exact ⟨some n,view.raw⟩

/-- Nullness of the actual reference agrees with the node's optional model.
This observes no payload and remains valid at an earlier heap. -/
theorem node_check_nonnull {α : Type} (h : Heap) (identity : Option Nat)
    (model : Option α) (classify : α → String)
    (view : Tagged h (.ref identity) (model.map classify)) :
    Java.checkNonnull identity = Java.checkNonnull model := by
  cases model with
  | none =>
    change Val.ref identity = .ref none at view
    have same : identity = none := Val.ref.inj view
    subst identity
    simp [Java.checkNonnull_def]
  | some value =>
    obtain ⟨n,fields,view⟩ := view
    have same : identity = some n := Val.ref.inj view.raw
    subst identity
    simp [Java.checkNonnull_def]

theorem Tagged.located {h : Heap} {raw : Val} {tag : Option String}
    (view : Tagged h raw tag) (doc : Doc) (typed : h.typed doc) : Located h raw := by
  cases tag with
  | none =>
    change raw = .ref none at view
    subst raw
    intro n reached
    cases reached
  | some cls =>
    obtain ⟨n,fields,view⟩ := view
    rw [view.raw]
    exact located_of_stored doc h n (.obj cls fields) typed view.stored

theorem Tagged.strict_reference {α : Type} [Abs α] (doc : Doc) (h : Heap) (raw : Val)
    (tag : Option String) (ctor : Bool) (model : α)
    (view : Tagged h raw tag) (row : abstract doc h false raw ctor = some model) :
    ∃ n, raw = .ref (some n) := by
  obtain ⟨identity,same⟩ := view.reference
  cases identity with
  | none => subst raw; cases row
  | some n => exact ⟨n,same⟩

/-- A strict successful node row cannot have the null optional model. -/
theorem Tagged.strict_model_nonnull {α : Type} [Abs (Option α)] (doc : Doc) (h : Heap)
    (raw : Val) (ctor : Bool) (model : Option α) (classify : α → String)
    (view : Tagged h raw (model.map classify))
    (row : abstract doc h false raw ctor = some model) : model ≠ none := by
  intro empty
  subst model
  change raw = .ref none at view
  subst raw
  cases row

theorem node_null_tag {α : Type} (tag : Option α → Option String)
    (law : tag none = none) (model : Option α) (row : some none = some model) : tag model = none := by
  cases row
  exact law

theorem nodeBranch_tag {α β : Type} (source : Option (Option β)) (inject : β → α)
    (tag : Option α → Option String) (cls : String)
    (law : ∀ payload, tag (some (inject payload)) = some cls) (model : Option α)
    (row : nodeBranch source inject = some model) : tag model = some cls := by
  cases source with
  | none => cases row
  | some payload =>
    cases payload with
    | none => cases row
    | some payload =>
      cases row
      exact law payload

theorem node_tag_none {α : Type} (tag : α → Option String) (actual : String)
    (model : α) (row : (none : Option α) = some model) : tag model = some actual := by
  cases row

theorem node_tag_if {α : Type} (actual cls : String) (left right : Option α)
    (tag : α → Option String)
    (hl : ∀ model, left = some model → tag model = some cls)
    (hr : ∀ model, right = some model → tag model = some actual)
    (model : α) (row : (if actual == cls then left else right) = some model) :
    tag model = some actual := by
  split at row
  · have same : actual = cls := by simpa only [beq_iff_eq] using ‹(actual == cls) = true›
    subst actual
    exact hl model row
  · exact hr model row

theorem nodeRead_tagged {α : Type} (h : Heap) (raw : Val)
    (decode : String → Option α) (tag : α → Option String)
    (law : ∀ actual model, decode actual = some model → tag model = some actual)
    (model : α) (row : nodeRead h raw decode = some model) : Tagged h raw (tag model) := by
  cases raw with
  | ref r =>
    cases r with
    | none => cases row
    | some n =>
      cases stored : h.get n with
      | none => simp [nodeRead,stored] at row
      | some object =>
        cases object with
        | arr elem values => simp [nodeRead,stored] at row
        | obj actual fields =>
          have decoded : decode actual = some model := by simpa [nodeRead,stored] using row
          rw [law actual model decoded]
          exact ⟨n,fields,rfl,stored⟩
  | int _ | long _ | bool _ | byte _ | short _ | char _ => cases row

theorem abstract_tagged {α : Type} [Abs α] (doc : Doc) (h : Heap) (raw : Val)
    (nullable ctor : Bool) (tag : α → Option String)
    (nullTag : ∀ model, Abs.nul = some model → tag model = none)
    (readTag : ∀ model, (if ctor then Abs.ctorAbs doc h raw else Abs.abs doc h raw) = some model →
      Tagged h raw (tag model))
    (model : α) (row : abstract doc h nullable raw ctor = some model) : Tagged h raw (tag model) := by
  unfold abstract at row
  split at row
  · have same : raw = .ref none := by
      cases raw with
      | ref identity =>
        cases identity with
        | none => rfl
        | some n => exact False.elim (Bool.false_ne_true (show false = true from ‹(Val.ref (some n) == .ref none) = true›))
      | int _ | long _ | bool _ | byte _ | short _ | char _ => contradiction
    split at row
    · rw [nullTag model row]
      exact same
    · cases row
  · exact readTag model row

def tagTest (doc : Doc) (target : String) : Option String → Option Val
  | none => some (.int 0)
  | some actual => (subclass doc actual target).map (fun yes => .int (Java.ofBool yes))

theorem tagTest_known (doc : Doc) (target actual : String) (yes : Bool)
    (relation : subclass doc actual target = some yes) :
    tagTest doc target (some actual) = some (.int (if yes then 1#32 else 0#32)) := by
  simp only [tagTest,relation,Option.map_some,Java.ofBool_def]

/-- One expression node, including null and every variant, with the operand
certificate separate from the tag observation. -/
theorem expr_test_tagged (doc : Doc) (state : St) (target : String) (record : Class)
    (arg : Ir.Expr) (raw : Val) (tag : Option String)
    (present : findClass doc target = some record)
    (operand : evalE doc state arg = some raw) (view : Tagged state.heap raw tag) :
    evalE doc state (.test target arg) = tagTest doc target tag := by
  cases tag with
  | none =>
    change raw = .ref none at view
    simp [evalE,present,operand,view,tagTest]
  | some actual =>
    obtain ⟨n,fields,view⟩ := view
    simp [evalE,present,operand,view.raw,view.stored,tagTest]
    <;> cases subclass doc actual target <;> rfl

theorem Tagged.domain {h h' : Heap} {raw : Val} {tag : Option String}
    (view : Tagged h raw tag) (domain : DomainExtends h h') : Tagged h' raw tag := by
  cases tag with
  | none => exact view
  | some cls =>
    obtain ⟨n,fields,view⟩ := view
    obtain ⟨object,stored,same⟩ := domain n (.obj cls fields) view.stored
    cases object with
    | arr _ _ => cases same
    | obj actual fields =>
      change cls = actual at same
      subst actual
      exact ⟨n,fields,view.raw,stored⟩

theorem Tagged.node_read_at {α : Type} {h : Heap} {raw : Val} {cls : String}
    (view : Tagged h raw (some cls)) (decode : String → Option α) :
    nodeRead h raw decode = decode cls := by
  rcases view with ⟨n,fields,view⟩
  exact nodeRead_object h raw cls n fields decode view

theorem abstract_nullable_of_strict {α : Type} [Abs α] (doc : Sem.Ir.Doc) (h : Heap)
    (raw : Val) (nullable : Bool) (model : α)
    (row : abstract doc h false raw = some model) :
    abstract doc h nullable raw = some model := by
  unfold abstract at row ⊢
  split at row
  · simp at row
  · simpa only [ite_eq_right_iff.mpr fun test => False.elim (‹¬ (raw == Val.ref none) = true› test)] using row


end Sem.Tv
