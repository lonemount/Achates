import AchatesProof.Tv.Step
open Sem

/-! Reviewer check for M12-S7 (round 1): `Sem.setLocal`, the update in place that `St.bind` is since M12-S7, has exactly the
observations of the binding `main` made (a new head), for every raw environment, hidden duplicates included: proved here on
its own, beside the task's `Sem.lookup_setLocal`, whose statement is pinned below. Two length facts say what the repair is
for: an assignment adds at most one binding, and none for a name that is bound. ../run.sh reads the `#print axioms` lines. -/

namespace RvS7

/-- `St.bind` as `main` has it (d95cafe33): every assignment is a new head. -/
def oldLocals (name : String) (value : Val) (ls : Locals) : Locals := (name, value) :: ls

/-- The law, proved here on its own for every raw environment, hidden duplicates included. -/
theorem law (name : String) (value : Val) (ls : Locals) (key : String) :
    lookup (setLocal name value ls) key = lookup (oldLocals name value ls) key := by
  unfold oldLocals
  induction ls with
  | nil => rfl
  | cons p rest ih =>
    obtain ⟨k, v⟩ := p
    by_cases h : (k == name) = true
    · have hk : k = name := by simpa using h
      subst hk
      by_cases hq : (k == key) = true <;> simp [setLocal, lookup, hq]
    · have h' : (k == name) = false := by simpa using h
      have hne : ¬ k = name := by simpa using h
      by_cases hq : (k == key) = true
      · have hkq : k = key := by simpa using hq
        have hn : (name == key) = false := by
          simp only [beq_eq_false_iff_ne, ne_eq]
          intro e; exact hne (hkq.trans e.symm)
        simp [setLocal, lookup, h', hq, hn]
      · have hq' : (k == key) = false := by simpa using hq
        simp only [lookup] at ih
        simp only [setLocal, h', lookup, List.find?_cons, hq', Bool.false_eq_true, ite_false]
        simpa [List.find?_cons] using ih

theorem bind_fields (s : St) (name : String) (value : Val) :
    (s.bind name value).heap = s.heap ∧ (s.bind name value).statics = s.statics ∧
    ∀ key, lookup (s.bind name value).locals key = lookup (oldLocals name value s.locals) key :=
  ⟨rfl, rfl, law name value s.locals⟩

/-- An assignment never makes the environment longer than one new name. -/
theorem length_le (name : String) (value : Val) (ls : Locals) :
    (setLocal name value ls).length ≤ ls.length + 1 := by
  induction ls with
  | nil => simp [setLocal]
  | cons p rest ih =>
    obtain ⟨k, v⟩ := p
    simp only [setLocal]
    split <;> simp_all

/-- A bound name is replaced where it stands: the length is kept. -/
theorem length_bound (name : String) (value : Val) (ls : Locals)
    (h : (lookup ls name).isSome) : (setLocal name value ls).length = ls.length := by
  induction ls with
  | nil => simp [lookup] at h
  | cons p rest ih =>
    obtain ⟨k, v⟩ := p
    simp only [setLocal]
    by_cases hk : (k == name) = true
    · simp [hk]
    · simp only [hk]
      simp only [lookup, List.find?, hk] at h
      simpa using ih (by simpa [lookup] using h)

/-- The task's lemma says the same, in these words. -/
example : ∀ (name : String) (value : Val) (locals : Locals) (key : String),
    lookup (setLocal name value locals) key = lookup ((name, value) :: locals) key := Sem.lookup_setLocal

example : ∀ (s : St) (name : String) (value : Val) (key : String),
    lookup (s.bind name value).locals key = lookup ((name, value) :: s.locals) key := Sem.lookup_bind

#print axioms law
#print axioms bind_fields
#print axioms length_le
#print axioms length_bound
#print axioms Sem.lookup_setLocal
#print axioms Sem.lookup_bind

end RvS7
