import AchatesExec.Sem

/-! Pure read/activation bridges, independent of the meta readers and their
preparation commands. Keeping these statements here lets both depend on them
without an import cycle. -/
namespace Sem.Tv
open Ir

def callIndex (doc : Doc) : List (String × List String) :=
  doc.methods.filterMap fun
    | .refused _ _ => none
    | .lifted m => some (m.id, ((m.body ++ m.outlines.flatMap (·.body)).map stmtRefs).flatMap Prod.snd)

def readIndex (doc : Doc) : List (String × List FieldKey) :=
  doc.methods.filterMap fun
    | .refused _ _ => none
    | .lifted m => some (m.id, ((m.body ++ m.outlines.flatMap (·.body)).map stmtRefs).flatMap Prod.fst)

def selectRows {α : Type} (rows : List (String × List α)) (active : List String) : List α :=
  (rows.filter (fun e => active.contains e.1)).flatMap Prod.snd

theorem selectRows_flatMap {α : Type} (rows : List (String × List α)) (active : List String) :
    selectRows rows active = rows.flatMap (fun e => if active.contains e.1 then e.2 else []) := by
  induction rows with
  | nil => rfl
  | cons row rest ih =>
    simp only [selectRows,List.filter_cons,List.flatMap_cons] at *
    split <;> simp_all

theorem selectRows_hit {α : Type} (id : String) (values : List α)
    (rows : List (String × List α)) (active : List String) (tail : List α)
    (member : active.contains id = true) (rest : selectRows rows active = tail) :
    selectRows ((id,values) :: rows) active = values ++ tail := by
  simp only [selectRows,List.filter_cons,member,ite_true,List.flatMap_cons] at *
  rw [rest]

theorem selectRows_miss {α : Type} (id : String) (values : List α)
    (rows : List (String × List α)) (active : List String) (tail : List α)
    (member : active.contains id = false) (rest : selectRows rows active = tail) :
    selectRows ((id,values) :: rows) active = tail := by
  simp only [selectRows,List.filter_cons,member] at *
  exact rest

theorem selectRows_nonempty {α : Type} (rows : List (String × List α)) (active : List String) :
    selectRows rows active = selectRows (rows.filter (fun e => !e.2.isEmpty)) active := by
  induction rows with
  | nil => rfl
  | cons row rest ih =>
    rcases row with ⟨id, values⟩
    cases values with
    | nil => simp [selectRows, List.filter_cons] at ih ⊢; split <;> simpa using ih
    | cons value values =>
      simp only [List.filter_cons, List.isEmpty_cons, Bool.not_false, ite_true]
      simp only [selectRows, List.filter_cons] at ih ⊢
      split <;> simp_all

/-- The rows whose character-list key is active: the rows the String test keeps. -/
def pickRows {α : Type} : List (String × List α) → List (List Char) → List (List Char) → List (String × List α)
  | row :: rows, key :: keys, chars =>
    if chars.contains key then row :: pickRows rows keys chars else pickRows rows keys chars
  | _, _, _ => []

theorem contains_ofList (chars : List (List Char)) (key : List Char) :
    (chars.map String.ofList).contains (String.ofList key) = chars.contains key := by
  induction chars with
  | nil => rfl
  | cons head tail ih =>
    simp only [List.map_cons, List.contains_cons, ih]
    congr 1
    apply Bool.eq_iff_iff.mpr
    simp only [beq_iff_eq]
    exact ⟨fun same => String.ofList_injective same, fun same => congrArg String.ofList same⟩

theorem filter_keys {α : Type} (rows : List (String × List α)) (keys chars : List (List Char))
    (active : List String) (indexed : rows.map Prod.fst = keys.map String.ofList)
    (encoding : active = chars.map String.ofList) :
    rows.filter (fun e => active.contains e.1) = pickRows rows keys chars := by
  subst encoding
  induction rows generalizing keys with
  | nil => cases keys <;> rfl
  | cons row rows ih =>
    cases keys with
    | nil => simp at indexed
    | cons key keys =>
      simp only [List.map_cons, List.cons.injEq] at indexed
      simp only [List.filter_cons, pickRows, indexed.1, contains_ofList, ih keys indexed.2]

/-- One selection: the non-empty rows and their ids as character lists are
named once for the document; the active ids are compared as character lists,
never as Strings, and no term carries a copy of the rows. -/
theorem selectRows_keys {α : Type} (rows relevant : List (String × List α))
    (keys chars : List (List Char)) (active : List String) (filtered : List (String × List α))
    (nonempty : rows.filter (fun e => !e.2.isEmpty) = relevant)
    (indexed : relevant.map Prod.fst = keys.map String.ofList)
    (encoding : active = chars.map String.ofList)
    (picked : pickRows relevant keys chars = filtered) :
    selectRows rows active = filtered.flatMap Prod.snd := by
  rw [selectRows_nonempty, nonempty]
  unfold selectRows
  rw [filter_keys relevant keys chars active indexed encoding, picked]

def activationStep (edges : List (String × List String)) (active : List String) : List String :=
  (active ++ (edges.filter (fun e => active.contains e.1)).flatMap Prod.snd).eraseDups

def activationAt (edges : List (String × List String)) (id : String) (n : Nat) : List String :=
  Nat.rec [id] (fun _ active => activationStep edges active) n

theorem activationAt_next (edges : List (String × List String)) (id : String)
    (k : Nat) (active next : List String) (reached : activationAt edges id k = active)
    (step : activationStep edges active = next) : activationAt edges id (k+1) = next := by
  change activationStep edges (activationAt edges id k) = next
  rw [reached,step]

theorem activationStep_selected (edges : List (String × List String))
    (active calls : List String) (selected : selectRows edges active = calls) :
    activationStep edges active = (active ++ calls).eraseDups := by
  change (active ++ selectRows edges active).eraseDups = _
  rw [selected]

theorem activationAt_fixed (edges : List (String × List String)) (id : String)
    (k n : Nat) (active : List String) (reached : activationAt edges id k = active)
    (fixed : activationStep edges active = active) (bound : k ≤ n) :
    activationAt edges id n = active := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le bound
  clear bound
  induction j with
  | zero => exact reached
  | succ j ih =>
    change activationStep edges (activationAt edges id (k + j)) = active
    rw [ih]
    exact fixed

theorem activation_index (doc : Doc) (id : String) (edges : List (String × List String))
    (n k : Nat) (active : List String) (indexed : callIndex doc = edges)
    (length : doc.methods.length = n) (reached : activationAt edges id k = active)
    (fixed : activationStep edges active = active) (bound : k ≤ n) :
    activation doc id = active := by
  change activationAt (callIndex doc) id doc.methods.length = active
  rw [indexed,length]
  exact activationAt_fixed edges id k n active reached fixed bound

theorem reads_index (doc : Doc) (id : String) (index : List (String × List FieldKey))
    (active : List String) (indexed : readIndex doc = index) (activated : activation doc id = active) :
    reads doc id = (selectRows index active).eraseDups := by
  unfold reads
  rw [activated,← indexed,selectRows_flatMap]
  apply congrArg List.eraseDups
  unfold readIndex
  generalize doc.methods = methods
  induction methods with
  | nil => rfl
  | cons record rest ih =>
    cases record <;> simp_all [List.flatMap_cons]

theorem read_mem_index (doc : Doc) (id : String) (keys : List FieldKey) (key : FieldKey)
    (indexed : reads doc id = keys) (member : key ∈ keys) : key ∈ reads doc id := by
  rw [indexed]
  exact member

theorem read_subset_self (doc : Doc) (id : String) :
    ∀ key ∈ reads doc id, key ∈ reads doc id := fun _ member => member

theorem read_subset_index (doc : Doc) (id caller : String)
    (keys callerKeys : List FieldKey) (indexed : reads doc id = keys)
    (callerIndexed : reads doc caller = callerKeys)
    (subset : ∀ key ∈ keys, key ∈ callerKeys) :
    ∀ key ∈ reads doc id, key ∈ reads doc caller := by
  rw [indexed,callerIndexed]
  exact subset

end Sem.Tv

namespace Sem.Tv
open Ir

/-- The static field references of every method body of a document. -/
def docReads (doc : Doc) : List FieldKey :=
  doc.methods.flatMap fun
    | .refused _ _ => []
    | .lifted m => ((m.body ++ m.outlines.flatMap (·.body)).map stmtRefs).flatMap Prod.fst

theorem reads_nil_of_docReads (doc : Doc) (id : String) (none : docReads doc = []) :
    reads doc id = [] := by
  have each := List.flatMap_eq_nil_iff.mp none
  unfold reads
  simp only []
  rw [List.flatMap_eq_nil_iff.mpr]
  · rfl
  · intro r hr
    have h := each r hr
    cases r with
    | refused _ _ => rfl
    | lifted m =>
      simp only at h ⊢
      split
      · exact h
      · rfl

theorem read_subset_of_nil (doc : Doc) (id caller : String)
    (empty : reads doc id = []) : ∀ key ∈ reads doc id, key ∈ reads doc caller := by
  rw [empty]
  intro key member
  cases member

end Sem.Tv
