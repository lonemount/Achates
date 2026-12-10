import AchatesProof.Tv.ExpectedWords

/-! Certificates for the unchanged expected-word searches. The negative
certificate is a successor-closed set of non-hits. The positive certificate
is a path to a hit. The fuel proof accounts for queue entries even when a
record lists the same successor many times. -/
namespace Sem.Tv.WordReach
open Ir

inductive Search where
  | leaf
  | node

def Search.go (s : Search) (doc : Doc) : Nat → List String → List String → Bool :=
  match s with
  | .leaf => wordsNamesLeaf.go doc
  | .node => wordsNamesNode.go doc

def Search.hit (s : Search) (doc : Doc) (name : String) : Bool :=
  match s with
  | .leaf => wordsIsLeaf doc name
  | .node => (findClass doc name).any (·.sealed.isSome)

def Search.edges (s : Search) (c : Class) : List String :=
  let fields := c.fields.flatMap (wordsTypeNames ·.ty)
  match s with
  | .leaf => c.sealed.getD [] ++ fields
  | .node => fields

def Search.next (s : Search) (doc : Doc) (name : String) : List String :=
  ((findClass doc name).map s.edges).getD []

private theorem zero (s : Search) (doc : Doc) (queue seen : List String) :
    s.go doc 0 queue seen = false := by
  cases s <;> simp [Search.go, wordsNamesLeaf.go, wordsNamesNode.go]

private theorem step (s : Search) (doc : Doc) (fuel : Nat) (name : String)
    (rest seen : List String) :
    s.go doc (fuel + 1) (name :: rest) seen =
      if seen.contains name then s.go doc fuel rest seen
      else if s.hit doc name then true
      else s.go doc fuel (rest ++ s.next doc name) (name :: seen) := by
  cases s <;> cases found : findClass doc name <;>
    simp [Search.go, wordsNamesLeaf.go, wordsNamesNode.go, Search.hit, Search.edges,
      Search.next, found]

/-- A closed set of names certifies either search negatively at any fuel. -/
theorem go_false (s : Search) (doc : Doc) (Z : String → Prop)
    (noHit : ∀ n, Z n → s.hit doc n = false)
    (closed : ∀ n, Z n → ∀ a ∈ s.next doc n, Z a)
    (fuel : Nat) (queue seen : List String) (initial : ∀ n ∈ queue, Z n) :
    s.go doc fuel queue seen = false := by
  induction fuel generalizing queue seen with
  | zero => exact zero s doc queue seen
  | succ fuel ih =>
    cases queue with
    | nil => cases s <;> rfl
    | cons name rest =>
      have hn := initial name (List.mem_cons_self ..)
      have hr : ∀ n ∈ rest, Z n := fun n hm => initial n (List.mem_cons_of_mem _ hm)
      rw [step, noHit name hn]
      split
      · exact ih rest seen hr
      · simp only [Bool.false_eq_true, ↓reduceIte]
        apply ih
        intro n member
        rcases List.mem_append.mp member with hm | hm
        · exact hr n hm
        · exact closed name hn n hm

inductive Reaches (s : Search) (doc : Doc) : String → Prop where
  | hit {name} (checked : s.hit doc name = true) : Reaches s doc name
  | next {name child} (edge : child ∈ s.next doc name)
      (path : Reaches s doc child) : Reaches s doc name

private theorem not_reaches (s : Search) (doc : Doc) (Z : String → Prop)
    (noHit : ∀ n, Z n → s.hit doc n = false)
    (closed : ∀ n, Z n → ∀ a ∈ s.next doc n, Z a)
    {name : String} (path : Reaches s doc name) : ¬ Z name := by
  induction path with
  | @hit atName yes => intro present; rw [noHit atName present] at yes; contradiction
  | @next atName child edge _ ih => exact fun seen => ih (closed atName seen child edge)

private def weight (c : Class) : Nat := c.fields.length + (c.sealed.getD []).length

private def remaining : List Class → List String → Nat
  | [], _ => 0
  | c :: cs, seen => (if seen.contains c.name then 0 else weight c) + remaining cs seen

private theorem remaining_cons (classes : List Class) (seen : List String) (name : String) :
    remaining classes (name :: seen) ≤ remaining classes seen := by
  induction classes with
  | nil => simp [remaining]
  | cons c rest ih =>
    cases fresh : seen.contains c.name <;> cases same : (c.name == name) <;>
      simp only [remaining, List.contains_cons, same, fresh, Bool.or_self, Bool.false_or,
        Bool.true_or, Bool.false_eq_true, ↓reduceIte] <;> omega

private theorem remaining_charge (classes : List Class) (seen : List String)
    (c : Class) (member : c ∈ classes) (fresh : seen.contains c.name = false) :
    remaining classes (c.name :: seen) + weight c ≤ remaining classes seen := by
  induction classes with
  | nil => cases member
  | cons head tail ih =>
    rcases List.mem_cons.mp member with rfl | hm
    · have bounded := remaining_cons tail seen c.name
      simp only [remaining, List.contains_cons, beq_self_eq_true, Bool.true_or, fresh,
        Bool.false_eq_true, ↓reduceIte]
      omega
    · specialize ih hm
      cases visited : seen.contains head.name <;> cases same : (head.name == c.name) <;>
        simp only [remaining, List.contains_cons, same, visited, Bool.or_self, Bool.false_or,
          Bool.true_or, Bool.false_eq_true, ↓reduceIte] <;> omega

private theorem field_names_length (fields : List Field) :
    (fields.flatMap (wordsTypeNames ·.ty)).length ≤ fields.length := by
  induction fields with
  | nil => simp
  | cons f fs ih =>
    have atMostOne : (wordsTypeNames f.ty).length ≤ 1 := by
      cases f.ty <;> simp [wordsTypeNames]
    rw [List.flatMap_cons, List.length_append, List.length_cons]
    omega

private theorem edges_length (s : Search) (c : Class) :
    (s.edges c).length ≤ weight c := by
  have h := field_names_length c.fields
  cases s <;> simp only [Search.edges, weight, List.length_append] <;> omega

private theorem enqueue_bound (s : Search) (doc : Doc) (name : String) (seen : List String)
    (fresh : seen.contains name = false) :
    remaining doc.classes (name :: seen) + (s.next doc name).length ≤
      remaining doc.classes seen := by
  cases found : findClass doc name with
  | none => simpa [Search.next, found] using remaining_cons doc.classes seen name
  | some c =>
    have picked : doc.classes.find? (fun row => row.name == name) = some c := found
    have hit : (c.name == name) = true :=
      List.find?_some (p := fun row : Class => row.name == name) (a := c) picked
    have same : c.name = name := eq_of_beq hit
    have freshRecord : seen.contains c.name = false := by simpa only [same] using fresh
    have bound := remaining_charge doc.classes seen c (List.mem_of_find?_eq_some picked) freshRecord
    have edges := edges_length s c
    rw [same] at bound
    simp [Search.next, found]
    omega

private def Frontier (s : Search) (doc : Doc) (queue seen : List String) : Prop :=
  ∀ n ∈ seen, s.hit doc n = false ∧ ∀ a ∈ s.next doc n, a ∈ seen ∨ a ∈ queue

private theorem reaches_go (s : Search) (doc : Doc) (fuel : Nat) (queue seen : List String)
    (within : queue.length + remaining doc.classes seen < fuel)
    (frontier : Frontier s doc queue seen)
    (existsPath : ∃ n, (n ∈ queue ∨ n ∈ seen) ∧ Reaches s doc n) :
    s.go doc fuel queue seen = true := by
  induction fuel generalizing queue seen with
  | zero => omega
  | succ fuel ih =>
    cases queue with
    | nil =>
      obtain ⟨n, atUnion, path⟩ := existsPath
      have atSeen : n ∈ seen := by simpa using atUnion
      have noHit : ∀ a ∈ seen, s.hit doc a = false := fun a m => (frontier a m).1
      have closed : ∀ a ∈ seen, ∀ b ∈ s.next doc a, b ∈ seen := by
        intro a ma b mb
        simpa using (frontier a ma).2 b mb
      exact False.elim (not_reaches s doc (· ∈ seen) noHit closed path atSeen)
    | cons name rest =>
      rw [step]
      cases visited : seen.contains name with
      | true =>
        have nameSeen : name ∈ seen := List.contains_iff_mem.mp visited
        simp only [↓reduceIte]
        apply ih
        · simp only [List.length_cons] at within
          omega
        · intro a ma
          refine ⟨(frontier a ma).1, fun b mb => ?_⟩
          rcases (frontier a ma).2 b mb with hs | hq
          · exact Or.inl hs
          · rcases List.mem_cons.mp hq with rfl | hm
            · exact Or.inl nameSeen
            · exact Or.inr hm
        · obtain ⟨n, atUnion, path⟩ := existsPath
          exact ⟨n, by
            rcases atUnion with hq | hs
            · rcases List.mem_cons.mp hq with rfl | hm
              · exact Or.inr nameSeen
              · exact Or.inl hm
            · exact Or.inr hs, path⟩
      | false =>
        simp only [Bool.false_eq_true, ↓reduceIte]
        cases yes : s.hit doc name with
        | true => rfl
        | false =>
          simp only [Bool.false_eq_true, ↓reduceIte]
          apply ih
          · have charge := enqueue_bound s doc name seen visited
            simp only [List.length_cons] at within
            simp only [List.length_append]
            omega
          · intro a ma
            rcases List.mem_cons.mp ma with rfl | ma
            · exact ⟨yes, fun b mb => Or.inr (List.mem_append_right _ mb)⟩
            · refine ⟨(frontier a ma).1, fun b mb => ?_⟩
              rcases (frontier a ma).2 b mb with hs | hq
              · exact Or.inl (List.mem_cons_of_mem _ hs)
              · rcases List.mem_cons.mp hq with rfl | hm
                · exact Or.inl (List.mem_cons_self ..)
                · exact Or.inr (List.mem_append_left _ hm)
          · obtain ⟨n, atUnion, path⟩ := existsPath
            exact ⟨n, by
              rcases atUnion with hq | hs
              · rcases List.mem_cons.mp hq with rfl | hm
                · exact Or.inr (List.mem_cons_self ..)
                · exact Or.inl (List.mem_append_left _ hm)
              · exact Or.inr (List.mem_cons_of_mem _ hs), path⟩

/-- A seed with a path to a hit suffices at the actual kernel search fuel.
The result holds for all documents, including repeated keys or successors. -/
theorem go_true (s : Search) (doc : Doc) (seeds : List String) (name : String)
    (seed : name ∈ seeds) (path : Reaches s doc name) :
    s.go doc (wordsClosureFuel doc seeds) seeds [] = true := by
  have total : ∀ classes, remaining classes [] = ExpectedWords.classWeight classes := by
    intro classes
    induction classes with
    | nil => rfl
    | cons c cs ih =>
      simpa only [remaining, List.contains_nil, Bool.false_eq_true, ↓reduceIte,
        ExpectedWords.classWeight, List.map_cons, List.sum_cons, weight] using
        congrArg (weight c + ·) ih
  apply reaches_go
  · rw [total doc.classes, ExpectedWords.fuel_of_facts doc seeds doc.classes.length
      (ExpectedWords.classWeight doc.classes) rfl rfl]
    omega
  · simp [Frontier]
  · exact ⟨name, Or.inl seed, path⟩

end Sem.Tv.WordReach
