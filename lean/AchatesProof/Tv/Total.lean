import AchatesProof.Tv.Input
import AchatesProof.Tv.AbsFrame
import AchatesProof.Tv.Typing
import AchatesProof.Tv.ArrayView
import AchatesProof.Tv.Value
import AchatesProof.Tv.ClosedTree

/-! Successful abstraction is an independent obligation: no application
hypothesis is available to prove it. The laws concern the actual library
operations and the IR descriptor, including the short/char carrier alias. -/
namespace Sem.Tv
open Ir

theorem args_typed_at (doc : Doc) (id : String) (m : Method) (e : Entry)
    (selected : method doc id = some m) (typed : argsTyped doc id e)
    (i : Nat) (p : Param) (atParam : (ordinaryParams m)[i]? = some p) :
    ∃ v, e.args[i]? = some v ∧ accepts doc e.heap p.ty v = true := by
  simp only [argsTyped,selected] at typed
  exact typed.2.1 i p atParam

theorem args_typed_length (doc : Doc) (id : String) (m : Method) (e : Entry)
    (selected : method doc id = some m) (typed : argsTyped doc id e) :
    e.args.length = (ordinaryParams m).length := by
  simp only [argsTyped,selected] at typed
  exact typed.1

theorem args_closed (doc : Doc) (id : String) (m : Method) (e : Entry)
    (selected : method doc id = some m) (typed : argsTyped doc id e) : e.heap.closedTags doc := by
  simp only [argsTyped,selected] at typed
  exact typed.2.2.1

theorem args_ctor_fields (doc : Doc) (id : String) (m : Method) (e : Entry)
    (selected : method doc id = some m) (typed : argsTyped doc id e)
    (ctor : isCtor m = true) (v : Val) (atValue : e.args[0]? = some v) :
    ctorFields doc (methodClass m) e.heap v := by
  simp only [argsTyped,selected] at typed
  exact typed.2.2.2 ctor v atValue

theorem total_selected {F : Type} [Fn F] (model : F) (doc : Doc) (id : String)
    (m : Method) (e : Entry) (selected : method doc id = some m)
    (application : ∃ r, Fn.applyAt model doc m e 0 = some r) :
    ∃ r, Fn.apply model doc id e = some r := by
  obtain ⟨r,hr⟩ := application
  exact ⟨r,by simpa only [Fn.apply,selected,Bind.bind,Option.bind] using hr⟩

theorem total_result {R : Type} [AbsRes R] (model : JResult R) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat)
    (arity : e.args.length = (ordinaryParams m).length)
    (done : i = (ordinaryParams m).length) :
    ∃ r, Fn.applyAt model doc m e i = some r := by
  exact ⟨model,by simp [Fn.applyAt,arity,done]⟩

theorem total_step {α F : Type} [Abs α] [Fn F] (model : α → F) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (p : Param) (v : Val)
    (atParam : (ordinaryParams m)[i]? = some p) (atValue : e.args[i]? = some v)
    (accepted : accepts doc e.heap p.ty v = true)
    (decoded : ∃ a : α, abstract doc e.heap p.nullable v (isCtor m && i == 0) = some a)
    (next : ∀ a, ∃ r, Fn.applyAt (model a) doc m e (i+1) = some r) :
    ∃ r, Fn.applyAt model doc m e i = some r := by
  obtain ⟨a,ha⟩ := decoded
  obtain ⟨r,hr⟩ := next a
  exact ⟨r,by simp [Fn.applyAt,atParam,atValue,accepted,ha,hr]⟩

/-- Non-null ordinary decoding; nullable roots are handled separately. -/
def AbsTotal (doc : Doc) (ty : Ty) (α : Type) [Abs α] : Prop :=
  ∀ h v, h.typed doc → h.closedTags doc → accepts doc h ty v = true →
    v ≠ .ref none → nonnullReach doc h v → ∃ a : α, Abs.abs doc h v = some a

theorem absTotal_int (doc : Doc) : AbsTotal doc .I JInt := by
  intro h v _ _ accepted _ _
  cases v <;> simp_all [accepts,Abs.abs]

theorem absTotal_long (doc : Doc) : AbsTotal doc .J JLong := by
  intro h v _ _ accepted _ _
  cases v <;> simp_all [accepts,Abs.abs]

theorem absTotal_bool (doc : Doc) : AbsTotal doc .Z Bool := by
  intro h v _ _ accepted _ _
  cases v <;> simp_all [accepts,Abs.abs]

theorem absTotal_byte (doc : Doc) : AbsTotal doc .B JByte := by
  intro h v _ _ accepted _ _
  cases v <;> simp_all [accepts,Abs.abs]

theorem absTotal_short (doc : Doc) : AbsTotal doc .S JShort := by
  intro h v _ _ accepted _ _
  cases v <;> simp_all [accepts,Abs.abs]

theorem absTotal_char (doc : Doc) : AbsTotal doc .C JChar := by
  intro h v _ _ accepted _ _
  cases v <;> simp_all [accepts,Abs.abs]

/-- A nullable flag only permits the library carrier's null value. -/
theorem abstract_total {α : Type} [Abs α] (doc : Doc) (ty : Ty)
    (total : AbsTotal doc ty α) (h : Heap) (v : Val) (nullable : Bool)
    (nullValue : nullable = true → ∃ a : α, Abs.nul = some a)
    (typed : h.typed doc) (closed : h.closedTags doc) (accepted : accepts doc h ty v = true)
    (nonnull : nullable = true ∨ v ≠ .ref none) (below : nonnullReach doc h v) :
    ∃ a : α, abstract doc h nullable v = some a := by
  by_cases hn : v = .ref none
  · subst v
    have nullable : nullable = true := nonnull.resolve_right (fun h => h rfl)
    obtain ⟨a,ha⟩ := nullValue nullable
    exact ⟨a,by simp only [abstract,show (Val.ref none == Val.ref none) = true from rfl,
      ite_true,nullable,ha]⟩
  · obtain ⟨a,ha⟩ := total h v typed closed accepted hn below
    have check : (v == .ref none) = false := by
      cases v <;> try rfl
      case ref r =>
        cases r with
        | none => exact False.elim (hn rfl)
        | some _ => rfl
    exact ⟨a,by simp [abstract,check,ha]⟩

theorem mapM_total {α β : Type} (f : α → Option β) (xs : List α)
    (total : ∀ x ∈ xs, ∃ y, f x = some y) :
    ∃ ys, xs.mapM f = some ys ∧ ys.length = xs.length := by
  induction xs with
  | nil => exact ⟨[], rfl, rfl⟩
  | cons x xs ih =>
    obtain ⟨y,hy⟩ := total x (by simp)
    obtain ⟨ys,hys,len⟩ := ih (fun z hz => total z (by simp [hz]))
    exact ⟨y::ys,by simp [List.mapM_cons,hy,hys],by simp [len]⟩

theorem array_values_bound (a : Arr) : a.values.length ≤ 2147483647 := by
  cases a with
  | z xs | b xs | s xs | c xs | i xs | j xs | refs xs =>
    simpa only [Arr.values,List.length_map] using xs.property

theorem array_values_nonnull (doc : Doc) (h : Heap) (n : Nat) (elem : Ty) (a : Arr)
    (stored : h.get n = some (.arr elem a))
    (below : nonnullReach doc h (.ref (some n))) (v : Val) (member : v ∈ a.values) :
    v ≠ .ref none := by
  cases a with
  | z a | b a | s a | c a | i a | j a =>
    obtain ⟨x,_,rfl⟩ := List.mem_map.mp member
    simp
  | refs a =>
    obtain ⟨r,hr,rfl⟩ := List.mem_map.mp member
    have row := below n Reach.refl
    simp only [stored] at row
    intro same
    exact row r hr (Val.ref.inj same)

theorem absTotal_array {α : Type} [Abs α] (doc : Doc) (elem : Ty)
    (element : AbsTotal doc elem α)
    (carrier : carrierMatches elem (Abs.descr (α := α)).ty = true) :
    AbsTotal doc (.arr elem) (JArrayRef α) := by
  intro h v typed closed accepted nonnull below
  cases v <;> try (solve | simp [accepts] at accepted)
  case ref r =>
    cases r with
    | none => exact False.elim (nonnull rfl)
    | some n =>
      cases stored : h.get n with
      | none => simp [accepts,stored] at accepted
      | some obj =>
        cases obj with
        | obj cls fs => simp [accepts,stored] at accepted
        | arr actual a =>
          have same := accepted_array_element doc h elem actual (.ref (some n)) n a rfl stored accepted
          subst actual
          have fields := (typed_get doc h n (.arr elem a) typed stored).2
          obtain ⟨xs,hxs,len⟩ := mapM_total (Abs.abs (α := α) doc h) a.values (by
            intro value member
            apply element h value typed closed (fields.2 value member)
            · exact array_values_nonnull doc h n elem a stored below value member
            · intro target reachable
              exact below target (reach_array_value_sub h n elem a value stored member target reachable))
          have bound : xs.length ≤ 2147483647 := len ▸ array_values_bound a
          refine ⟨some ⟨xs,bound⟩,?_⟩
          simp [Abs.abs,stored,carrier,fields.1,hxs,bound]

/-- A finite document check yields an exact dynamic tag, rather than assuming
that the emitter's structure represents every analysed subclass. -/
theorem subclass_exact (doc : Doc) (cls : String)
    (checked : doc.classes.all (fun c =>
      !(subclass doc c.name cls).getD false || c.name == cls) = true)
    (actual : String) (accepted : (subclass doc actual cls).getD false = true) : actual = cls := by
  have selected : subclass doc actual cls = some true := by
    cases result : subclass doc actual cls with
    | none => simp [result] at accepted
    | some b =>
      have positive : b = true := by simpa only [result,Option.getD_some] using accepted
      exact congrArg some positive
  obtain ⟨c,hc⟩ := subclass_actual_record doc actual cls selected
  obtain ⟨inside,name⟩ := findClass_record doc actual c hc
  have row := List.all_eq_true.mp checked c inside
  rw [name,selected] at row
  simpa using row

theorem option_bind_total {α β : Type} (first : Option α) (next : α → Option β)
    (head : ∃ a, first = some a) (tail : ∀ a, ∃ b, next a = some b) :
    ∃ b, first.bind next = some b := by
  obtain ⟨a,ha⟩ := head
  obtain ⟨b,hb⟩ := tail a
  exact ⟨b,by simp [ha,hb]⟩

theorem option_map_total {α β : Type} (first : Option α) (f : α → β)
    (total : ∃ a, first = some a) : ∃ b, first.map f = some b := by
  obtain ⟨a,ha⟩ := total
  exact ⟨f a,by simp [ha]⟩

/-- Move only a value projection through the root reader. This equation
does not unfold any field's abstraction on an unknown stored value. -/
theorem option_bind_map {α β γ : Type} (first : Option α)
    (f : α → Option β) (g : β → γ) :
    (first.bind f).map g = first.bind (fun a => (f a).map g) := by
  cases first <;> rfl

theorem nullValue_false {α : Type} [Abs α] :
    false = true → ∃ a : α, Abs.nul = some a := by
  intro impossible
  cases impossible

theorem nullValue_some {α : Type} [Abs α] (a : α) (row : Abs.nul = some a)
    (nullable : Bool) : nullable = true → ∃ a : α, Abs.nul = some a := by
  intro _
  exact ⟨a,row⟩

theorem field_total {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (n : Nat) (cls name : String) (fs : List (InstanceKey × Val))
    (decls : List (InstanceKey × Field)) (f : Field)
    (total : AbsTotal doc f.ty α)
    (nullValue : f.nullable = true → ∃ a : α, Abs.nul = some a)
    (typed : h.typed doc) (closed : h.closedTags doc) (stored : h.get n = some (.obj cls fs))
    (selected : fieldsOf doc cls = some decls) (member : ((cls,name),f) ∈ decls)
    (below : nonnullReach doc h (.ref (some n))) :
    ∃ a : α, absField doc h fs cls name f.nullable false = some a := by
  obtain ⟨_,fields⟩ := fieldsTyped_complete doc h cls fs decls
    (typed_get doc h n (.obj cls fs) typed stored).2 selected
  obtain ⟨v,slot,accepted⟩ := fields (cls,name) f member
  have nonnull : f.nullable = true ∨ v ≠ .ref none := by
    by_cases nullable : f.nullable = true
    · exact .inl nullable
    · apply Or.inr
      intro isNull
      have flag : f.nullable = false := by cases hn : f.nullable <;> simp_all
      have row := below n Reach.refl
      simp only [stored] at row
      cases kind : f.ty <;> try (solve | simp [kind,isNull,accepts] at accepted)
      all_goals exact row decls (cls,name) f selected member (by simp [kind]) flag (slot.trans (congrArg some isNull))
  have childBelow : nonnullReach doc h v := by
    intro target reachable
    exact below target (reach_field_sub h n cls fs (cls,name) v stored slot target reachable)
  obtain ⟨a,ha⟩ := abstract_total doc f.ty total h v f.nullable nullValue typed closed accepted nonnull childBelow
  exact ⟨a,by simp [absField,slot,ha]⟩

theorem absTotal_object {α : Type} [Abs α] (doc : Doc) (cls : String)
    (notInterface : (findClass doc cls).any (·.kind == "interface") = false)
    (exactTag : ∀ actual, (subclass doc actual cls).getD false = true → actual = cls)
    (reader : Heap → List (InstanceKey × Val) → Option α)
    (equation : ∀ h v, Abs.abs doc h v = (objectFields h cls v).bind (reader h))
    (fieldsTotal : ∀ h n fs, h.typed doc → h.closedTags doc → h.get n = some (.obj cls fs) →
      nonnullReach doc h (.ref (some n)) → ∃ a, reader h fs = some a) :
    AbsTotal doc (.cls cls) α := by
  intro h v typed closed accepted nonnull below
  cases v <;> try (solve | simp [accepts] at accepted)
  case ref r =>
    cases r with
    | none => exact False.elim (nonnull rfl)
    | some n =>
      cases stored : h.get n with
      | none => simp [accepts,stored] at accepted
      | some obj =>
        cases obj with
        | arr elem a => simp [accepts,stored] at accepted
        | obj actual fs =>
          have sub : (subclass doc actual cls).getD false = true := by
            have both : ¬findClass doc cls = none ∧
                (subclass doc actual cls).getD false = true := by
              simpa [accepts,stored,notInterface] using accepted
            exact both.2
          have tag := exactTag actual sub
          subst actual
          obtain ⟨a,ha⟩ := fieldsTotal h n fs typed closed stored below
          exact ⟨a,by rw [equation]; simp [objectFields,stored,ha]⟩

/-- Inspect every recorded subclass, including records outside the marked
tree. No unsupported or unpermitted concrete record is silently excluded. -/
def nodeTags (doc : Doc) (cls : String) (names : List String) : Bool :=
  doc.classes.all fun c => !(subclass doc c.name cls).getD false ||
    (c.kind == "abstract" && c.sealed.isSome) || names.contains c.name

theorem subclass_variant (doc : Doc) (h : Heap) (cls : String) (names : List String)
    (checked : nodeTags doc cls names = true) (closed : h.closedTags doc)
    (n : Nat) (actual : String) (fs : List (InstanceKey × Val))
    (stored : h.get n = some (.obj actual fs))
    (accepted : (subclass doc actual cls).getD false = true) : actual ∈ names := by
  have selected : subclass doc actual cls = some true := by
    cases row : subclass doc actual cls with
    | none => simp [row] at accepted
    | some b =>
      have positive : b = true := by simpa only [row,Option.getD_some] using accepted
      exact congrArg some positive
  obtain ⟨c,found⟩ := subclass_actual_record doc actual cls selected
  obtain ⟨inside,name⟩ := findClass_record doc actual c found
  have row := List.all_eq_true.mp checked c inside
  rw [name,selected] at row
  simp only [Option.getD_some,Bool.not_true,Bool.false_or,Bool.or_eq_true,
    Bool.and_eq_true,beq_iff_eq,List.contains_iff_mem] at row
  rcases row with ⟨abstract,marked⟩ | member
  · have impossible := closed n actual fs c stored found abstract
    rw [marked] at impossible
    cases impossible
  · exact member

def NodeObjectTotal (doc : Doc) (α : Type) [Abs α] (cls : String) : Prop :=
  ∀ h n fs, h.typed doc → h.closedTags doc → h.get n = some (.obj cls fs) →
    nonnullReach doc h (.ref (some n)) → ∃ a : α, Abs.abs doc h (.ref (some n)) = some a

theorem nodeObjects_nil (doc : Doc) (α : Type) [Abs α] :
    ∀ name ∈ ([] : List String), NodeObjectTotal doc α name := by intro _ member; cases member

theorem nodeObjects_cons (doc : Doc) (α : Type) [Abs α] (name : String) (names : List String)
    (head : NodeObjectTotal doc α name)
    (tail : ∀ cls ∈ names, NodeObjectTotal doc α cls) :
    ∀ cls ∈ name::names, NodeObjectTotal doc α cls := by
  intro cls member
  rcases List.mem_cons.mp member with rfl | member
  · exact head
  · exact tail cls member

theorem absTotal_node {α : Type} [Abs α] (doc : Doc) (cls : String) (names : List String)
    (notInterface : (findClass doc cls).any (·.kind == "interface") = false)
    (checked : nodeTags doc cls names = true)
    (branches : ∀ actual ∈ names, NodeObjectTotal doc α actual) : AbsTotal doc (.cls cls) α := by
  intro h v typed closed accepted nonnull below
  cases v <;> try (solve | simp [accepts] at accepted)
  case ref r =>
    cases r with
    | none => exact False.elim (nonnull rfl)
    | some n =>
      cases stored : h.get n with
      | none => simp [accepts,stored] at accepted
      | some obj =>
        cases obj with
        | arr elem a => simp [accepts,stored] at accepted
        | obj actual fs =>
          have sub : (subclass doc actual cls).getD false = true := by
            have both : ¬findClass doc cls = none ∧
                (subclass doc actual cls).getD false = true := by
              simpa [accepts,stored,notInterface] using accepted
            exact both.2
          exact branches actual (subclass_variant doc h cls names checked closed n actual fs stored sub)
            h n fs typed closed stored below

theorem map_some_ne_none {α : Type} (value : Option α) : value.map some ≠ some none := by
  cases value <;> simp

theorem nodeBranch_total {α β : Type} (source : Option (Option β)) (inject : β → α)
    (total : ∃ value, source = some value) (present : source ≠ some none) :
    ∃ value, nodeBranch source inject = some value := by
  obtain ⟨value,row⟩ := total
  cases value with
  | none => exact False.elim (present row)
  | some value => exact ⟨some (inject value),by simp [nodeBranch,row]⟩

theorem option_total_of_eq {α : Type} (first second : Option α) (same : first = second)
    (total : ∃ value, second = some value) : ∃ value, first = some value := by
  rw [same]
  exact total

theorem object_self_accepts (doc : Doc) (h : Heap) (cls : String) (n : Nat)
    (fs : List (InstanceKey × Val)) (declared : (findClass doc cls).isNone = false)
    (self : subclass doc cls cls = some true) (stored : h.get n = some (.obj cls fs)) :
    accepts doc h (.cls cls) (.ref (some n)) = true := by
  simp [accepts,declared,self,stored]

/-- L33 supplies null immediate reference fields at a constructor entry.
Scalar fields need only descriptor typing, since delegation can retain an
already stored scalar. The placeholder uses the ordinary field abstraction. -/
def CtorFieldTotal (ty : Ty) (α : Type) [Abs α] : Prop :=
  ∀ doc h v, h.typed doc → accepts doc h ty v = true →
    (ty.isRef = true → v = .ref none) → ∃ a : α, abstract doc h true v = some a

theorem ctorFieldTotal_int : CtorFieldTotal .I JInt := by
  intro doc h v _ accepted _
  cases v <;> simp_all [accepts,abstract,Abs.abs]

theorem ctorFieldTotal_long : CtorFieldTotal .J JLong := by
  intro doc h v _ accepted _
  cases v <;> simp_all [accepts,abstract,Abs.abs]

theorem ctorFieldTotal_bool : CtorFieldTotal .Z Bool := by
  intro doc h v _ accepted _
  cases v <;> simp_all [accepts,abstract,Abs.abs]

theorem ctorFieldTotal_byte : CtorFieldTotal .B JByte := by
  intro doc h v _ accepted _
  cases v <;> simp_all [accepts,abstract,Abs.abs]

theorem ctorFieldTotal_short : CtorFieldTotal .S JShort := by
  intro doc h v _ accepted _
  cases v <;> simp_all [accepts,abstract,Abs.abs]

theorem ctorFieldTotal_char : CtorFieldTotal .C JChar := by
  intro doc h v _ accepted _
  cases v <;> simp_all [accepts,abstract,Abs.abs]

theorem ctorFieldTotal_ref {α : Type} [Abs α] (ty : Ty) (reference : ty.isRef = true)
    (nullValue : ∃ a : α, Abs.nul = some a) : CtorFieldTotal ty α := by
  intro doc h v _ _ nulls
  rw [nulls reference]
  obtain ⟨a,ha⟩ := nullValue
  exact ⟨a,by change Abs.nul = some a; exact ha⟩

theorem ctor_field_total {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (n : Nat) (cls name : String) (fs : List (InstanceKey × Val))
    (decls : List (InstanceKey × Field)) (f : Field)
    (total : CtorFieldTotal f.ty α)
    (typed : h.typed doc) (stored : h.get n = some (.obj cls fs))
    (selected : fieldsOf doc cls = some decls) (member : ((cls,name),f) ∈ decls)
    (nulls : f.ty.isRef = true → lookup fs (cls,name) = some (.ref none)) :
    ∃ a : α, absField doc h fs cls name f.nullable true = some a := by
  obtain ⟨_,fields⟩ := fieldsTyped_complete doc h cls fs decls
    (typed_get doc h n (.obj cls fs) typed stored).2 selected
  obtain ⟨v,slot,accepted⟩ := fields (cls,name) f member
  obtain ⟨a,ha⟩ := total doc h v typed accepted (by
    intro reference
    exact Option.some.inj (slot.symm.trans (nulls reference)))
  exact ⟨a,by simp [absField,slot,ha]⟩

/-- A constructor's actual reader, under immediate reference placeholders.
There is no non-null-reach premise for its not-yet-initialized fields. -/
def CtorTotal (doc : Doc) (cls : String) (α : Type) [Abs α] : Prop :=
  ∀ h v, h.typed doc → accepts doc h (.cls cls) v = true → v ≠ .ref none →
    ctorFields doc cls h v → ∃ a : α, Abs.ctorAbs doc h v = some a

theorem ctorTotal_object {α : Type} [Abs α] (doc : Doc) (cls : String)
    (notInterface : (findClass doc cls).any (·.kind == "interface") = false)
    (exactTag : ∀ actual, (subclass doc actual cls).getD false = true → actual = cls)
    (reader : Heap → List (InstanceKey × Val) → Option α)
    (equation : ∀ h v, Abs.ctorAbs doc h v = (objectFields h cls v).bind (reader h))
    (fieldsTotal : ∀ h n fs, h.typed doc → h.get n = some (.obj cls fs) →
      ctorFields doc cls h (.ref (some n)) → ∃ a, reader h fs = some a) : CtorTotal doc cls α := by
  intro h v typed accepted nonnull nulls
  cases v <;> try (solve | simp [accepts] at accepted)
  case ref r =>
    cases r with
    | none => exact False.elim (nonnull rfl)
    | some n =>
      cases stored : h.get n with
      | none => simp [accepts,stored] at accepted
      | some obj =>
        cases obj with
        | arr elem a => simp [accepts,stored] at accepted
        | obj actual fs =>
          have sub : (subclass doc actual cls).getD false = true := by
            have both : ¬findClass doc cls = none ∧
                (subclass doc actual cls).getD false = true := by
              simpa [accepts,stored,notInterface] using accepted
            exact both.2
          have tag := exactTag actual sub
          subst actual
          obtain ⟨a,ha⟩ := fieldsTotal h n fs typed stored nulls
          exact ⟨a,by rw [equation]; simp [objectFields,stored,ha]⟩

theorem ctor_fields_at (doc : Doc) (cls : String) (h : Heap) (n : Nat)
    (fs : List (InstanceKey × Val)) (decls : List (InstanceKey × Field))
    (f : Field) (nulls : ctorFields doc cls h (.ref (some n)))
    (stored : h.get n = some (.obj cls fs)) (selected : fieldsOf doc cls = some decls)
    (member : ((cls,f.name),f) ∈ decls) :
    f.ty.isRef = true → lookup fs (cls,f.name) = some (.ref none) :=
  nulls n cls fs decls f rfl stored selected member

end Sem.Tv
