import AchatesProof.Tv.Subtree

/-! Immutable reach is a property of the typed heap, not of a model value.
The finite record check below supplies the field-type closure used by that
proof. It is checked on the document, never assumed from an ownership hint. -/
namespace Sem.Tv
open Ir

/-- All dynamic classes accepted by this field row must be value classes.
Primitive rows have no reference edges; arrays are deliberately excluded. -/
def valueFieldClosed (doc : Doc) : Ty → Bool
  | .I | .J | .Z | .B | .S | .C => true
  | .cls name => !(findClass doc name).any (·.kind == "interface") && doc.classes.all fun c =>
      !(subclass doc c.name name).getD false || valueClass doc c.name
  | _ => false

/-- A finite, kernel-checkable record certificate. This is not a new premise
of `Sem.tv`: its use requires proving this check on the actual document. -/
def valueLayout (doc : Doc) : Bool :=
  doc.classes.all fun c => !valueClass doc c.name || match fieldsOf doc c.name with
    | none => false
    | some fields => fields.all fun kf => valueFieldClosed doc kf.2.ty

theorem findClass_record (doc : Doc) (name : String) (c : Class)
    (hc : findClass doc name = some c) : c ∈ doc.classes ∧ c.name = name :=
  ⟨List.mem_of_find?_eq_some hc, by simpa only [beq_iff_eq] using List.find?_some hc⟩

theorem subclass_actual_record (doc : Doc) (actual expected : String)
    (hs : subclass doc actual expected = some true) :
    ∃ c, findClass doc actual = some c := by
  cases ha : findClass doc actual with
  | some c => exact ⟨c,rfl⟩
  | none =>
    unfold subclass at hs
    cases he : findClass doc expected with
    | none => simp [he] at hs
    | some c =>
      by_cases same : actual = expected
      · subst actual
        rw [he] at ha
        cases ha
      · have different : (actual == expected) = false := by simp [same]
        simp only [he,Bind.bind,Option.bind] at hs
        unfold classChain at hs
        simp only [classChain.go] at hs
        split at hs
        · simp_all
        · simp [ha,subclassPrefix,different] at hs

theorem valueLayout_field (doc : Doc) (cls : String) (decls : List (InstanceKey × Field))
    (check : valueLayout doc = true) (hv : valueClass doc cls = true)
    (hd : fieldsOf doc cls = some decls) (key : InstanceKey) (f : Field)
    (hf : (key,f) ∈ decls) : valueFieldClosed doc f.ty = true := by
  have existsClass : ∃ c, findClass doc cls = some c := by
    cases hc : findClass doc cls with
    | none => simp [valueClass,hc] at hv
    | some c => exact ⟨c,rfl⟩
  obtain ⟨c,hc⟩ := existsClass
  obtain ⟨hm,hn⟩ := findClass_record doc cls c hc
  have row := List.all_eq_true.mp check c hm
  simp only [hn,hv,Bool.not_true,Bool.false_or,hd] at row
  exact List.all_eq_true.mp row (key,f) hf

theorem accepts_valueField (doc : Doc) (h : Heap) (ty : Ty) (n : Nat)
    (closed : valueFieldClosed doc ty = true)
    (ha : accepts doc h ty (.ref (some n)) = true) :
    ∃ cls fs, h.get n = some (.obj cls fs) ∧ valueClass doc cls = true := by
  cases ty <;> simp only [valueFieldClosed,accepts] at closed ha
  all_goals try contradiction
  case cls expected =>
    simp only [Bool.and_eq_true_iff] at closed
    obtain ⟨notInterface, closed⟩ := closed
    split at ha
    · contradiction
    · cases ho : h.get n with
      | none => simp [ho] at ha
      | some obj =>
        cases obj with
        | arr elem a => simp [ho] at ha
        | obj actual fs =>
          have hs : subclass doc actual expected = some true := by
            cases hs : subclass doc actual expected <;> simp_all
          obtain ⟨c,hc⟩ := subclass_actual_record doc actual expected hs
          obtain ⟨hm,hn⟩ := findClass_record doc actual c hc
          have row := List.all_eq_true.mp closed c hm
          exact ⟨actual,fs,rfl,by simpa only [hn,hs,Option.getD_some,Bool.not_true,Bool.false_or] using row⟩

theorem typed_value_edge (doc : Doc) (h : Heap) (a b : Nat) (slot : Slot)
    (ht : h.typed doc) (check : valueLayout doc = true)
    (cls : String) (fs : List (InstanceKey × Val))
    (ho : h.get a = some (.obj cls fs)) (hv : valueClass doc cls = true)
    (he : Edge h a slot b) :
    ∃ child fields, h.get b = some (.obj child fields) ∧ valueClass doc child = true := by
  cases slot with
  | elem _ => simp only [Edge,ho] at he
  | field key =>
    simp only [Edge,ho] at he
    have present : ∃ decls, fieldsOf doc cls = some decls := by
      obtain ⟨c,hc⟩ : ∃ c, findClass doc cls = some c := by
        cases hc : findClass doc cls with
        | none => simp [valueClass,hc] at hv
        | some c => exact ⟨c,rfl⟩
      obtain ⟨member,name⟩ := findClass_record doc cls c hc
      have row := List.all_eq_true.mp check c member
      cases hd : fieldsOf doc cls with
      | some decls => exact ⟨decls,rfl⟩
      | none => simp [name,hv,hd] at row
    obtain ⟨decls,hd⟩ := present
    obtain ⟨hkeys,hfields⟩ := fieldsTyped_complete doc h cls fs decls
      (typed_get doc h a _ ht ho).2 hd
    have hk : key ∈ decls.map Prod.fst := by
      rw [← hkeys]
      exact List.mem_map.mpr ⟨(key,.ref (some b)),lookup_mem fs key _ he,rfl⟩
    obtain ⟨⟨k,f⟩,hm,hk⟩ := List.mem_map.mp hk
    change k = key at hk
    subst k
    obtain ⟨v,hl,ha⟩ := hfields key f hm
    have eq : v = .ref (some b) := Option.some.inj (hl.symm.trans he)
    subst v
    exact accepts_valueField doc h f.ty b (valueLayout_field doc cls decls check hv hd key f hm) ha

/-- Every reached identity is an actual immutable object. This is stronger
than an empty footprint in a heap that might contain dangling references. -/
def ImmutableReach (doc : Doc) (h : Heap) (v : Val) : Prop :=
  ∀ n, reach h v n → ∃ cls fs, h.get n = some (.obj cls fs) ∧ valueClass doc cls = true

theorem immutableReach_of_typed (doc : Doc) (h : Heap) (root : Nat)
    (cls : String) (fs : List (InstanceKey × Val))
    (ht : h.typed doc) (check : valueLayout doc = true)
    (ho : h.get root = some (.obj cls fs)) (hv : valueClass doc cls = true) :
    ImmutableReach doc h (.ref (some root)) := by
  intro n hn
  induction hn with
  | refl => exact ⟨cls,fs,ho,hv⟩
  | @step a b prior slot edge ih =>
    obtain ⟨child,fields,hchild,hvalue⟩ := ih
    exact typed_value_edge doc h a b slot ht check child fields hchild hvalue edge

theorem ImmutableReach.no_fp {doc : Doc} {h : Heap} {v : Val}
    (hi : ImmutableReach doc h v) (n : Nat) : ¬ fp doc h v n := by
  intro hf
  obtain ⟨cls,fs,ho,hv⟩ := hi n hf.1
  simp only [fp,ho,hv,Bool.true_eq_false,and_false] at hf

theorem ImmutableReach.located {doc : Doc} {h : Heap} {v : Val}
    (hi : ImmutableReach doc h v) : Located h v := by
  intro n hn
  obtain ⟨cls,fs,ho,_⟩ := hi n hn
  exact ⟨.obj cls fs,ho⟩

theorem ImmutableReach.frame {doc : Doc} {h h' : Heap} {v : Val}
    (hi : ImmutableReach doc h v) (hf : HeapFrame h h' (reach h v)) :
    ImmutableReach doc h' v := by
  intro n hn
  have old := (val_reach_of_frame h h' v hf n).mp hn
  obtain ⟨cls,fs,ho,hv⟩ := hi n old
  exact ⟨cls,fs,(hf n old).trans ho,hv⟩

end Sem.Tv
