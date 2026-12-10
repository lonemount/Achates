import AchatesProof.Tv.ReadFacts
import AchatesProof.Tv.ExpectedWords

/-! Activation is observed by membership, not by the order of the active-id
list. Named bidirectional subset facts can therefore certify a round without
computing a whole component's eraseDups. Scans still retain source order and
duplicates; no equality of method-record lists is inferred from membership. -/
namespace Sem.Tv.ActivationFacts
open Ir

def Same (left right : List String) : Prop := ∀ key, key ∈ left ↔ key ∈ right

theorem same_refl (items : List String) : Same items items := fun _ => Iff.rfl

theorem same_trans (left middle right : List String) (first : Same left middle)
    (second : Same middle right) : Same left right := fun key => (first key).trans (second key)

theorem same_of_subsets (left right : List String) (forward : left ⊆ right)
    (backward : right ⊆ left) : Same left right := fun _ => ⟨fun member => forward member, fun member => backward member⟩

theorem start (edges : List (String × List String)) (id : String) (active : List String)
    (checked : active = [id]) : Same (activationAt edges id 0) active := by
  rw [checked]
  exact same_refl [id]

theorem combined_eq (combined left right : List String)
    (checked : combined = [left, right].flatten) : combined = left ++ right := by
  simpa only [List.flatten_cons, List.flatten_nil, List.append_nil] using checked

theorem same_contains (left right : List String) (checked : Same left right) (key : String) :
    left.contains key = right.contains key := by
  apply Bool.eq_iff_iff.mpr
  simpa only [List.contains_iff_mem] using checked key

theorem selectRows_same {α : Type} (rows : List (String × List α))
    (left right : List String) (checked : Same left right) :
    selectRows rows left = selectRows rows right := by
  unfold selectRows
  have predicate : (fun row : String × List α => left.contains row.1) =
      (fun row => right.contains row.1) := by
    funext row
    exact same_contains left right checked row.1
  rw [predicate]

theorem step_same (edges : List (String × List String))
    (left right : List String) (checked : Same left right) :
    Same (activationStep edges left) (activationStep edges right) := by
  intro key
  change key ∈ (left ++ selectRows edges left).eraseDups ↔
    key ∈ (right ++ selectRows edges right).eraseDups
  simp only [List.mem_eraseDups, List.mem_append, checked key,
    selectRows_same edges left right checked]

theorem step_of_selected (edges : List (String × List String))
    (active calls next : List String) (selected : selectRows edges active = calls)
    (forward : active ++ calls ⊆ next) (backward : next ⊆ active ++ calls) :
    Same (activationStep edges active) next := by
  rw [activationStep_selected edges active calls selected]
  intro key
  rw [List.mem_eraseDups]
  exact same_of_subsets (active ++ calls) next forward backward key

theorem step_of_combined (edges : List (String × List String))
    (active calls combined next : List String)
    (selected : activationStep edges active = (active ++ calls).eraseDups)
    (joined : combined = active ++ calls)
    (forward : combined ⊆ next) (backward : next ⊆ combined) :
    Same (activationStep edges active) next := by
  rw [selected, ← joined]
  intro key
  rw [List.mem_eraseDups]
  exact same_of_subsets combined next forward backward key

theorem next (edges : List (String × List String)) (id : String) (k : Nat)
    (active result : List String) (reached : Same (activationAt edges id k) active)
    (step : Same (activationStep edges active) result) :
    Same (activationAt edges id (k + 1)) result :=
  same_trans _ _ _ (step_same edges _ _ reached) step

theorem fixed (edges : List (String × List String)) (id : String) (k n : Nat)
    (active : List String) (reached : Same (activationAt edges id k) active)
    (stable : Same (activationStep edges active) active) (bound : k ≤ n) :
    Same (activationAt edges id n) active := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le bound
  clear bound
  induction j with
  | zero => exact reached
  | succ j ih => exact next edges id (k + j) active active ih stable

theorem of_facts (doc : Doc) (id : String) (n k : Nat) (active : List String)
    (length : doc.methods.length = n)
    (reached : Same (activationAt (callIndex doc) id k) active)
    (stable : Same (activationStep (callIndex doc) active) active) (bound : k ≤ n) :
    Same (activation doc id) active := by
  change Same (activationAt (callIndex doc) id doc.methods.length) active
  rw [length]
  exact fixed (callIndex doc) id k n active reached stable bound

theorem readRows_same (records : List MethodRecord) (left right : List String)
    (checked : Same left right) :
    ExpectedWords.readRows records left = ExpectedWords.readRows records right := by
  unfold ExpectedWords.readRows
  apply congrArg (fun row : MethodRecord → List FieldKey => records.flatMap row)
  funext record
  cases record with
  | refused => rfl
  | lifted m => simp only [same_contains left right checked m.id]

theorem scans_same (records : List MethodRecord) (left right : List String)
    (checked : Same left right) :
    ExpectedWords.scans records left = ExpectedWords.scans records right := by
  unfold ExpectedWords.scans
  apply congrArg (fun row : MethodRecord → Option WordScan => records.filterMap row)
  funext record
  cases record with
  | refused => rfl
  | lifted m => simp only [same_contains left right checked m.id]

theorem reads_of_rows (doc : Doc) (id : String) (active : List String)
    (rows : List FieldKey) (activated : Same (activation doc id) active)
    (selected : ExpectedWords.readRows doc.methods active = rows) :
    reads doc id = rows.eraseDups := by
  change (ExpectedWords.readRows doc.methods (activation doc id)).eraseDups = _
  rw [readRows_same doc.methods _ _ activated, selected]

theorem words_of_facts (doc : Doc) (id : String) (m : Method)
    (active : List String) (scan : WordScan) (empty leaf node : Bool)
    (selected : method doc id = some m)
    (activated : Same (activation doc id) active)
    (scanned : wordsMerge (ExpectedWords.scans doc.methods active) = scan)
    (readEmpty : (reads doc id).isEmpty = empty)
    (leafResult : wordsNamesLeaf doc scan.names = leaf)
    (nodeResult : wordsNamesNode doc scan.names = node) :
    expectedWords doc id = ExpectedWords.boundary m empty (scan.cha || leaf || node) := by
  simp only [expectedWords, selected]
  change ExpectedWords.boundary m (reads doc id).isEmpty
    ((wordsMerge (ExpectedWords.scans doc.methods (activation doc id))).cha ||
      wordsNamesLeaf doc (wordsMerge (ExpectedWords.scans doc.methods (activation doc id))).names ||
      wordsNamesNode doc (wordsMerge (ExpectedWords.scans doc.methods (activation doc id))).names) = _
  rw [scans_same doc.methods _ _ activated, scanned, readEmpty, leafResult, nodeResult]

end Sem.Tv.ActivationFacts
