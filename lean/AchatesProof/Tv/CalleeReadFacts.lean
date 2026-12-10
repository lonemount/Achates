import AchatesProof.Tv.ReachedRows
import AchatesProof.Tv.PreparedStatic

/-! A call component has one ordered summary of the read-bearing records it
reaches. Each proof takes the member rows and its immediate child summaries.
Both the activation fuel and the writer's order are checked by generic
lemmas, so a helper does not need a separate traversal of its closure. -/

namespace Sem.Tv.ActivationFacts
open Ir

private def Closed (doc : Doc) (active : List String) : Prop :=
  ∀ caller callee, caller ∈ active → Calls doc caller callee → callee ∈ active

private def exposed (doc : Doc) (active : List String) : List (String × List String) :=
  (callIndex doc).filter fun row => active.contains row.1

private theorem mem_next {key : String} (edges : List (String × List String)) (active : List String) :
    key ∈ activationStep edges active ↔
      key ∈ active ∨ ∃ row ∈ edges, row.1 ∈ active ∧ key ∈ row.2 := by
  simp only [activationStep, List.mem_eraseDups, List.mem_append, List.mem_flatMap,
    List.mem_filter, List.contains_iff_mem, and_assoc]

private theorem exposed_subset (doc : Doc) (left right : List String) (sub : left ⊆ right) :
    List.Sublist (exposed doc left) (exposed doc right) := by
  have reduced : (exposed doc right).filter (fun row => left.contains row.1) = exposed doc left := by
    unfold exposed
    rw [List.filter_filter]
    apply List.filter_congr
    intro row _
    cases keep : left.contains row.1
    · simp only [Bool.false_and]
    · have kept := List.contains_iff_mem.mpr (sub (List.contains_iff_mem.mp keep))
      simp only [kept, Bool.and_self]
  rw [← reduced]
  exact List.filter_sublist

private theorem closed_next (doc : Doc) (active : List String)
    (equal : exposed doc active = exposed doc (activationStep (callIndex doc) active)) :
    Closed doc (activationStep (callIndex doc) active) := by
  intro caller callee newMember edge
  rcases edge with ⟨targets, indexed, found⟩
  have newRow : (caller, targets) ∈ exposed doc (activationStep (callIndex doc) active) :=
    List.mem_filter.mpr ⟨indexed, List.contains_iff_mem.mpr newMember⟩
  rw [← equal] at newRow
  exact (mem_next _ _).mpr (Or.inr ⟨(caller, targets), indexed,
    List.contains_iff_mem.mp (List.mem_filter.mp newRow).2, found⟩)

private theorem exposed_of_closed (doc : Doc) (active : List String) (closed : Closed doc active) :
    exposed doc active = exposed doc (activationStep (callIndex doc) active) := by
  apply List.filter_congr
  intro row indexed
  apply Bool.eq_iff_iff.mpr
  simp only [List.contains_iff_mem, mem_next]
  refine ⟨Or.inl, ?_⟩
  rintro (member | ⟨parent, parentRow, seen, into⟩)
  · exact member
  · exact closed parent.1 row.1 seen ⟨parent.2, parentRow, into⟩

private theorem exposed_nonempty (doc : Doc) (active : List String) (open_ : ¬Closed doc active) :
    0 < (exposed doc active).length := by
  apply Classical.byContradiction
  intro empty
  apply open_
  intro caller callee seen edge
  rcases edge with ⟨targets, indexed, _⟩
  have row : (caller,targets) ∈ exposed doc active :=
    List.mem_filter.mpr ⟨indexed, List.contains_iff_mem.mpr seen⟩
  have eq : exposed doc active = [] := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero (Nat.not_lt.mp empty))
  simp [eq] at row

private theorem exposed_count (doc : Doc) (root : String) (round : Nat)
    (open_ : ¬Closed doc (activationAt (callIndex doc) root round)) :
    round < (exposed doc (activationAt (callIndex doc) root round)).length := by
  induction round with
  | zero => exact exposed_nonempty doc _ open_
  | succ round ih =>
    let active := activationAt (callIndex doc) root round
    let next := activationStep (callIndex doc) active
    change ¬Closed doc next at open_
    have prior : ¬Closed doc active :=
      fun closed => open_ (closed_next doc active (exposed_of_closed doc active closed))
    have growing : (exposed doc active).length < (exposed doc next).length := by
      have sub := exposed_subset doc active next (fun _ member => (mem_next _ _).mpr (Or.inl member))
      apply Classical.byContradiction
      intro le
      exact open_ (closed_next doc active (sub.eq_of_length_le (Nat.not_lt.mp le)))
    exact Nat.lt_of_le_of_lt (Nat.succ_le_of_lt (ih prior)) growing

theorem closed_at_document_length (doc : Doc) (root : String) : Closed doc (activation doc root) := by
  apply Classical.byContradiction
  intro open_
  have long := exposed_count doc root doc.methods.length open_
  have filtered : (exposed doc (activation doc root)).length ≤ (callIndex doc).length :=
    List.filter_sublist.length_le
  have rows : (callIndex doc).length ≤ doc.methods.length := List.length_filterMap_le _ _
  exact (Nat.not_lt_of_ge (Nat.le_trans filtered rows)) long

theorem root_mem (doc : Doc) (root : String) : root ∈ activation doc root :=
  reached_final doc root root doc.methods.length 0 rfl (Nat.zero_le _) (activation_root doc root)

private theorem within_closed (doc : Doc) (root : String) (scope : List String)
    (start : root ∈ scope) (closed : Closed doc scope) : activation doc root ⊆ scope := by
  have all (round : Nat) : activationAt (callIndex doc) root round ⊆ scope := by
    induction round with
    | zero =>
      intro name member
      change name ∈ [root] at member
      rwa [List.mem_singleton.mp member]
    | succ round ih =>
      intro name member
      rcases (mem_next _ _).mp member with here | ⟨row, indexed, seen, inRow⟩
      · exact ih here
      · exact closed row.1 name (ih seen) ⟨row.2, indexed, inRow⟩
  exact all doc.methods.length

/-- Component membership and its outside edges suffice for an exact activation.
The two routes through `representative` let a scheduler share path certificates
across a block without preparing one path for each pair of its members. -/
theorem activation_of_component (doc : Doc) (root representative : String)
    (members children : List String) (start : root ∈ members)
    (toRep : ∀ member ∈ members, representative ∈ activation doc member)
    (fromRep : members ⊆ activation doc representative)
    (edgeOut : ∀ caller ∈ members, ∀ callee, Calls doc caller callee →
      callee ∈ members ∨ callee ∈ children)
    (edgeIn : ∀ child ∈ children, ∃ caller ∈ members, Calls doc caller child) :
    Same (activation doc root) (members ++ children.flatMap (activation doc)) := by
  let scope := members ++ children.flatMap (activation doc)
  have closed : Closed doc scope := by
    intro caller callee callerIn edge
    change caller ∈ members ++ children.flatMap (activation doc) at callerIn
    rcases List.mem_append.mp callerIn with own | prior
    · rcases edgeOut caller own callee edge with own | child
      · exact List.mem_append.mpr (Or.inl own)
      · exact List.mem_append.mpr (Or.inr (List.mem_flatMap.mpr ⟨callee, child, root_mem doc callee⟩))
    · rcases List.mem_flatMap.mp prior with ⟨child, childIn, member⟩
      exact List.mem_append.mpr (Or.inr (List.mem_flatMap.mpr
        ⟨child, childIn, closed_at_document_length doc child caller callee member edge⟩))
  apply same_of_subsets _ _ (within_closed doc root scope (List.mem_append.mpr (Or.inl start)) closed)
  have stable := closed_at_document_length doc root
  have own : members ⊆ activation doc root :=
    fromRep.trans (within_closed doc representative _ (toRep root start) stable)
  intro key member
  rcases List.mem_append.mp member with member | prior
  · exact own member
  · rcases List.mem_flatMap.mp prior with ⟨child, childIn, keyIn⟩
    rcases edgeIn child childIn with ⟨caller, inComponent, edge⟩
    exact within_closed doc child _ (stable caller child (own inComponent) edge) stable keyIn

end Sem.Tv.ActivationFacts

namespace Sem.Tv.ActivationFacts
open Ir
open AchatesProof.Tv.SourceOrder (Key Ordered singleKey)
variable {α : Type}

/-- Merge subsets of one ordered source. An equal rank selects the same source
row from both inputs, so this operation needs no equality test on read values. -/
def mergeReadRows (rank : α → Key) : List α → List α → List α
  | [], right => right
  | left, [] => left
  | a :: left, b :: right =>
    if rank a < rank b then a :: mergeReadRows rank left (b :: right)
    else if rank b < rank a then b :: mergeReadRows rank (a :: left) right
    else a :: mergeReadRows rank left right
  termination_by left right => left.length + right.length

private theorem mergeReadRows_nil (rank : α → Key) (left : List α) :
    mergeReadRows rank left [] = left := by cases left <;> simp [mergeReadRows]

/-- Joining two child read scopes preserves the document's record order even
when both children reach the same original record. -/
theorem mergeReadRows_filter (rank : α → Key) (rows : List α) (p q : α → Bool)
    (ordered : rows.Pairwise fun left right => rank left < rank right) :
    mergeReadRows rank (rows.filter p) (rows.filter q) = rows.filter (fun row => p row || q row) := by
  induction rows with
  | nil => simp [mergeReadRows]
  | cons row rows ih =>
    rcases List.pairwise_cons.mp ordered with ⟨earlier, restOrdered⟩
    specialize ih restOrdered
    cases first : p row <;> cases second : q row
    · simpa only [List.filter_cons, first, second, Bool.false_or, Bool.false_eq_true, ite_false] using ih
    · simp only [List.filter_cons, first, second, Bool.false_or, Bool.false_eq_true, ite_false, ite_true]
      generalize leftEq : List.filter p rows = left at ih ⊢
      cases left with
      | nil => simpa only [mergeReadRows] using congrArg (row :: ·) ih
      | cons left rest =>
        have member : left ∈ List.filter p rows := by rw [leftEq]; exact List.mem_cons_self
        have smaller := earlier left (List.mem_filter.mp member).1
        rw [mergeReadRows]
        simp only [show ¬rank left < rank row from fun larger => List.lt_irrefl _ (List.lt_trans smaller larger), smaller, ite_false, ite_true]
        exact congrArg (row :: ·) ih
    · simp only [List.filter_cons, first, second, Bool.true_or, Bool.false_eq_true, ite_false, ite_true]
      generalize rightEq : List.filter q rows = right at ih ⊢
      cases right with
      | nil => simpa only [mergeReadRows_nil] using congrArg (row :: ·) ih
      | cons right rest =>
        have member : right ∈ List.filter q rows := by rw [rightEq]; exact List.mem_cons_self
        have smaller := earlier right (List.mem_filter.mp member).1
        rw [mergeReadRows]
        simp only [smaller, ite_true]
        exact congrArg (row :: ·) ih
    · simp only [List.filter_cons, first, second, Bool.true_or, ite_true]
      rw [mergeReadRows]
      simp only [List.lt_irrefl, ite_false, ih]

theorem fold_mergeReadRows_filter (rank : α → Key) (rows : List α)
    (p : α → Bool) (tests : List (α → Bool))
    (ordered : rows.Pairwise fun left right => rank left < rank right) :
    (tests.map rows.filter).foldl (mergeReadRows rank) (rows.filter p) =
      rows.filter (fun row => p row || tests.any (· row)) := by
  induction tests generalizing p with
  | nil => simp
  | cons head tail ih =>
    simp only [List.map_cons, List.foldl_cons, mergeReadRows_filter rank rows p head ordered, ih,
      List.any_cons, Bool.or_assoc]

def nonemptyReadIndex (doc : Doc) : List (String × List FieldKey) :=
  (readIndex doc).filter (fun row => !row.2.isEmpty)

theorem ordered_nonemptyReadIndex (doc : Doc)
    (ordered : Ordered (singleKey MethodRecord.id) doc.methods) :
    Ordered (singleKey Prod.fst) (nonemptyReadIndex doc) := by
  unfold nonemptyReadIndex readIndex
  apply List.Pairwise.filter _
  apply ordered.filterMap
  intro left right rel a foundA b foundB
  cases left <;> cases right <;> simp only [Option.some.injEq, reduceCtorEq] at foundA foundB
  subst a
  subst b
  exact rel

theorem reads_of_ordered_scope (doc : Doc) (root : String)
    (selected : List (String × List FieldKey))
    (records : (nonemptyReadIndex doc).filter (fun row => (activation doc root).contains row.1) = selected) :
    reads doc root = (selected.flatMap Prod.snd).eraseDups := by
  rw [reads_index doc root _ _ rfl rfl, selectRows_nonempty]
  change (((nonemptyReadIndex doc).filter _).flatMap Prod.snd).eraseDups = _
  rw [records]

theorem scope_of_component (doc : Doc) (root : String) (members children : List String)
    (direct : List (String × List FieldKey)) (scopes : List (List (String × List FieldKey)))
    (ordered : Ordered (singleKey MethodRecord.id) doc.methods)
    (active : Same (activation doc root) (members ++ children.flatMap (activation doc)))
    (own : (nonemptyReadIndex doc).filter (fun row => members.contains row.1) = direct)
    (ready : children.map (fun child => (nonemptyReadIndex doc).filter
      (fun row => (activation doc child).contains row.1)) = scopes) :
    (nonemptyReadIndex doc).filter (fun row => (activation doc root).contains row.1) =
      scopes.foldl (mergeReadRows (singleKey Prod.fst)) direct := by
  rw [← own, ← ready]
  let tests : List ((String × List FieldKey) → Bool) :=
    children.map (fun child row => (activation doc child).contains row.1)
  have testsEq : tests.map (nonemptyReadIndex doc).filter = children.map
      (fun child => (nonemptyReadIndex doc).filter (fun row => (activation doc child).contains row.1)) := by
    simp only [tests, List.map_map, Function.comp_def]
  rw [← testsEq]
  rw [fold_mergeReadRows_filter _ _ _ _ (ordered_nonemptyReadIndex doc ordered)]
  apply List.filter_congr
  intro row _
  apply Bool.eq_iff_iff.mpr
  simp only [List.contains_iff_mem, active row.1, List.mem_append, List.mem_flatMap,
    Bool.or_eq_true, tests, List.any_map, Function.comp_apply, List.any_eq_true]

theorem own_nonempty_rows (doc : Doc) (members : List String) (rows : List (String × List FieldKey))
    (selected : doc.methods.flatMap (SelectedRows.selected members PreparedRows.readRow) = rows) :
    (nonemptyReadIndex doc).filter (fun row => members.contains row.1) =
      rows.filter (fun row => !row.2.isEmpty) := by
  unfold nonemptyReadIndex
  rw [PreparedRows.readIndex_of_rows doc _ rfl]
  let own := fun (row : String × List FieldKey) => members.contains row.1
  let active := fun (row : String × List FieldKey) => !row.2.isEmpty
  change ((doc.methods.flatMap PreparedRows.readRow).filter active).filter own = rows.filter active
  have swap : ((doc.methods.flatMap PreparedRows.readRow).filter active).filter own =
      ((doc.methods.flatMap PreparedRows.readRow).filter own).filter active := by
    simp only [List.filter_filter, Bool.and_comm]
  rw [swap, List.filter_flatMap, ← selected]
  congr 1
  apply congrArg (List.flatMap · doc.methods)
  funext record
  cases record with
  | refused => simp [PreparedRows.readRow, SelectedRows.selected]
  | lifted method =>
    change ([_] : List (String × List FieldKey)).filter own =
      if members.contains method.id then [_] else []
    simp only [List.filter_cons, List.filter_nil, own]

end Sem.Tv.ActivationFacts

namespace Sem.Tv.ActivationFacts
open Ir
open AchatesProof.Tv.SourceOrder (Ordered singleKey)

theorem calls_eq_row (doc : Doc) (id : String) (record : MethodRecord) (children : List String)
    (ordered : Ordered (singleKey MethodRecord.id) doc.methods)
    (lookup : findMethod doc id = some record)
    (row : SelectedRows.callRow record = children) :
    ∀ child, Calls doc id child ↔ child ∈ children := by
  have hit : record.id = id := eq_of_beq (List.find?_some (p := fun r : MethodRecord => r.id == id) lookup)
  intro child
  constructor
  · rintro ⟨targets, indexed, found⟩
    rcases List.mem_filterMap.mp indexed with ⟨candidate, inDoc, equation⟩
    cases candidate with
    | refused => cases equation
    | lifted other =>
      have pair : (other.id, SelectedRows.callRow (.lifted other)) = (id, targets) :=
        Option.some.inj equation
      obtain ⟨i, atLeft⟩ := List.mem_iff_getElem?.mp (List.mem_of_find?_eq_some lookup)
      obtain ⟨j, atRight⟩ := List.mem_iff_getElem?.mp inDoc
      have sameKey : singleKey MethodRecord.id record = singleKey MethodRecord.id (.lifted other) := by
        change [record.id] = [other.id]
        rw [hit, (Prod.mk.inj pair).1]
      have same := AchatesProof.Tv.SourceOrder.unique_at ordered atLeft atRight sameKey
      rw [← (Prod.mk.inj pair).2, ← same, row] at found
      exact found
  · intro present
    cases record with
    | refused => rw [← row] at present; cases present
    | lifted method =>
      exact calls_of_lookup doc id child method children lookup hit row (List.contains_iff_mem.mpr present)

theorem calls_empty_of_missing (doc : Doc) (id : String)
    (missing : findMethod doc id = none) : ∀ child, ¬Calls doc id child := by
  intro child ⟨targets, indexed, _⟩
  rcases List.mem_filterMap.mp indexed with ⟨candidate, inDoc, equation⟩
  cases candidate with
  | refused => cases equation
  | lifted method =>
    have pair : (method.id, SelectedRows.callRow (.lifted method)) = (id, targets) :=
      Option.some.inj equation
    have miss := List.find?_eq_none.mp missing (.lifted method) inDoc
    change ¬(method.id == id) = true at miss
    exact miss (by rw [(Prod.mk.inj pair).1, beq_self_eq_true])

end Sem.Tv.ActivationFacts

namespace Sem.Tv.ActivationFacts
open Ir

/-- Direct call rows in the same order as their component's method IDs. -/
inductive DirectRows (doc : Doc) : List String → List (List String) → Prop where
  | nil : DirectRows doc [] []
  | cons {id : String} {ids : List String} {row : List String} {rows : List (List String)}
      (head : ∀ child, Calls doc id child ↔ child ∈ row) (tail : DirectRows doc ids rows) :
      DirectRows doc (id :: ids) (row :: rows)

theorem DirectRows.member {doc : Doc} {ids : List String} {rows : List (List String)}
    (checked : DirectRows doc ids rows) (child : String) :
    child ∈ rows.flatten ↔ ∃ caller ∈ ids, Calls doc caller child := by
  induction checked with
  | nil => simp
  | @cons id ids row rows head tail ih =>
    simp only [List.flatten_cons, List.mem_append, ← head child, ih, List.mem_cons]
    constructor
    · rintro (one | ⟨caller, member, edge⟩)
      · exact ⟨id, Or.inl rfl, one⟩
      · exact ⟨caller, Or.inr member, edge⟩
    · rintro ⟨caller, h | member, edge⟩
      · subst caller
        exact Or.inl edge
      · exact Or.inr ⟨caller, member, edge⟩

def outsideCalls (members : List String) (rows : List (List String)) : List String :=
  (rows.flatten.filter fun child => !members.contains child).eraseDups

theorem DirectRows.outside {doc : Doc} {ids : List String} {rows : List (List String)}
    (checked : DirectRows doc ids rows) (caller : String) (member : caller ∈ ids)
    (child : String) (edge : Calls doc caller child) : child ∈ ids ∨ child ∈ outsideCalls ids rows := by
  by_cases own : child ∈ ids
  · exact Or.inl own
  · right
    rw [outsideCalls, List.mem_eraseDups, List.mem_filter]
    refine ⟨(checked.member child).mpr ⟨caller, member, edge⟩, ?_⟩
    rw [Bool.not_eq_true', Bool.eq_false_iff]
    intro hit
    exact own (List.contains_iff_mem.mp hit)

theorem DirectRows.origin {doc : Doc} {ids : List String} {rows : List (List String)}
    (checked : DirectRows doc ids rows) (child : String) (member : child ∈ outsideCalls ids rows) :
    ∃ caller ∈ ids, Calls doc caller child := by
  rw [outsideCalls, List.mem_eraseDups, List.mem_filter] at member
  exact (checked.member child).mp member.1

theorem reached_by_call (doc : Doc) (root caller child : String)
    (prior : caller ∈ activation doc root) (edge : Calls doc caller child) :
    child ∈ activation doc root :=
  closed_at_document_length doc root caller child prior edge

theorem reaches_through_call (doc : Doc) (caller child target : String)
    (edge : Calls doc caller child) (prior : target ∈ activation doc child) :
    target ∈ activation doc caller :=
  within_closed doc child (activation doc caller)
    (reached_by_call doc caller caller child (root_mem doc caller) edge)
    (closed_at_document_length doc caller) prior

end Sem.Tv.ActivationFacts

namespace Sem.Tv.ActivationFacts
open Ir

variable {α β : Type}

def orderedReadScope (doc : Doc) (id : String) : List (String × List FieldKey) :=
  (nonemptyReadIndex doc).filter fun row => (activation doc id).contains row.1

theorem read_row_of_raw (method : Method) (keys : List FieldKey)
    (row : PreparedRows.rawReadRow (.lifted method) = keys) :
    PreparedRows.readRow (.lifted method) = [(method.id, keys)] :=
  congrArg (fun values => [(method.id, values)]) row

theorem calls_missing_row (doc : Doc) (id : String) (missing : findMethod doc id = none) :
    ∀ child, Calls doc id child ↔ child ∈ ([] : List String) := by
  intro child
  constructor
  · exact fun edge => False.elim (calls_empty_of_missing doc id missing child edge)
  · intro h
    cases h

theorem scope_map_cons (f : α → β) (head : α) (tail : List α) (value : β) (rest : List β)
    (first : f head = value) (later : tail.map f = rest) :
    (head :: tail).map f = value :: rest := by simp only [List.map_cons, first, later]

theorem read_index_cons (row : α → List β) (head : α) (tail : List α)
    (first : List β) (rest : List β) (checked : row head = first) (later : tail.flatMap row = rest) :
    (head :: tail).flatMap row = first ++ rest := by simp only [List.flatMap_cons, checked, later]

theorem list_member (items : List String) (item : String) (checked : items.contains item = true) :
    item ∈ items := List.contains_iff_mem.mp checked

theorem forall_member_nil (p : α → Prop) : ∀ a ∈ ([] : List α), p a := by simp

theorem forall_member_cons (p : α → Prop) (head : α) (tail : List α)
    (first : p head) (later : ∀ a ∈ tail, p a) : ∀ a ∈ head :: tail, p a :=
  List.forall_mem_cons.mpr ⟨first, later⟩

end Sem.Tv.ActivationFacts

namespace Sem.Tv.ActivationFacts
variable {α : Type}
open AchatesProof.Tv.SourceOrder (Key)

theorem all_cons_of (p : α → Bool) (head : α) (tail : List α)
    (first : p head = true) (rest : tail.all p = true) : (head :: tail).all p = true := by
  simp only [List.all_cons, first, rest, Bool.and_self]

private theorem merge_member (rank : α → Key) (left right : List α) (item : α)
    (member : item ∈ mergeReadRows rank left right) : item ∈ left ∨ item ∈ right := by
  cases left with
  | nil => exact Or.inr (by simpa only [mergeReadRows] using member)
  | cons a left =>
    cases right with
    | nil => exact Or.inl (by simpa only [mergeReadRows] using member)
    | cons b right =>
      rw [mergeReadRows] at member
      by_cases ab : rank a < rank b
      · simp only [ab, ite_true] at member
        rcases List.mem_cons.mp member with rfl | rest
        · exact Or.inl List.mem_cons_self
        · exact (merge_member rank left (b :: right) item rest).imp (List.mem_cons_of_mem _) id
      · simp only [ab, ite_false] at member
        by_cases ba : rank b < rank a
        · simp only [ba, ite_true] at member
          rcases List.mem_cons.mp member with rfl | rest
          · exact Or.inr List.mem_cons_self
          · exact (merge_member rank (a :: left) right item rest).imp id (List.mem_cons_of_mem _)
        · simp only [ba, ite_false] at member
          rcases List.mem_cons.mp member with rfl | rest
          · exact Or.inl List.mem_cons_self
          · exact (merge_member rank left right item rest).imp (List.mem_cons_of_mem _) (List.mem_cons_of_mem _)
termination_by left.length + right.length

theorem all_mergeReadRows_fold (rank : α → Key) (p : α → Bool) (initial : List α)
    (nodes : List (List α)) (first : initial.all p = true)
    (children : nodes.all (fun node => node.all p) = true) :
    (nodes.foldl (mergeReadRows rank) initial).all p = true := by
  induction nodes generalizing initial with
  | nil => exact first
  | cons head tail ih =>
    rw [List.foldl_cons]
    apply ih
    · apply List.all_eq_true.mpr
      intro item member
      rcases merge_member rank initial head item member with l | r
      · exact List.all_eq_true.mp first item l
      · exact List.all_eq_true.mp (List.all_eq_true.mp children head List.mem_cons_self) item r
    · exact List.all_eq_true.mpr (fun child h => List.all_eq_true.mp children child (List.mem_cons_of_mem _ h))

def rowCovered (doc : Ir.Doc) (row : String × List FieldKey) : Bool := row.2.all (staticReadRow doc)

theorem all_append_of (p : α → Bool) (left right : List α)
    (first : left.all p = true) (second : right.all p = true) : (left ++ right).all p = true := by
  simp only [List.all_append, first, second, Bool.and_self]

theorem row_covered (doc : Ir.Doc) (id : String) (reads : List FieldKey)
    (covered : reads.all (staticReadRow doc) = true) :
    [(id, reads)].all (rowCovered doc) = true := by simp [rowCovered, covered]

theorem coverage_filter (doc : Ir.Doc) (rows : List (String × List FieldKey))
    (covered : rows.all (rowCovered doc) = true) :
    (rows.filter (fun row => !row.2.isEmpty)).all (rowCovered doc) = true :=
  List.all_eq_true.mpr (fun row h => List.all_eq_true.mp covered row (List.mem_filter.mp h).1)

theorem constants_cover_of_rows (doc : Ir.Doc) (id : String) (rows : List (String × List FieldKey))
    (readsEq : reads doc id = (rows.flatMap Prod.snd).eraseDups)
    (covered : rows.all (rowCovered doc) = true) : constantsCoverReads doc id = true := by
  apply constantsCoverReads_raw doc id _ _ readsEq
  apply List.all_eq_true.mpr
  intro key member
  rcases List.mem_flatMap.mp member with ⟨row, present, read⟩
  exact List.all_eq_true.mp (List.all_eq_true.mp covered row present) key read

end Sem.Tv.ActivationFacts
