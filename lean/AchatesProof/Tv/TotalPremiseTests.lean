import AchatesProof.Tv.Value
import AchatesProof.Tv.Step

/-! A rejected premise design. The candidate statement is deliberately local:
production Sem.tv must not acquire this vacuous domain as its repair. -/
namespace Sem.Tv.TotalPremiseTests
open Ir

/-- JVMS §6.5 new forbids allocating an abstract class or interface.
This necessary physical fact is insufficient for domain adequacy. -/
def concrete (doc : Doc) (h : Heap) : Prop :=
  ∀ n cls fs c, h.get n = some (.obj cls fs) → findClass doc cls = some c →
    (c.kind == "class" || c.kind == "final") = true

theorem concrete_closedTags (doc : Doc) (h : Heap) (physical : concrete doc h) :
    h.closedTags doc := by
  intro n actual fs c stored found abstract
  have impossible := physical n actual fs c stored found
  rw [abstract] at impossible
  change false = true at impossible
  cases impossible

def candidateArgsTyped (doc : Doc) (id : String) (e : Entry) : Prop :=
  argsTyped doc id e ∧ concrete doc e.heap

def candidateTv {F : Type} [Fn F] (doc : Doc) (id : String) (fn : F)
    (writes : List Nat) (ws : List Word) : Prop :=
  sigOk doc id writes ws (sigOfFn F) = true ∧
  ∀ e : Entry, A doc id ws e → ctorEntry doc id e → e.heap.typed doc →
    candidateArgsTyped doc id e →
    keepsReads doc id e (run doc id e.args e.heap e.statics) ∧
    (∃ r, Fn.apply fn doc id e = some r) ∧
    ∀ r, Fn.apply fn doc id e = some r →
      Agree (F := F) doc id writes e (run doc id e.args e.heap e.statics) r

achates_class "probe.Abstract" Abstract

def id : String := "probe.AbstractInputs#f(Lprobe/Abstract;)I"
def base : Class := {name := "probe.Abstract",kind := "abstract"}
def meth : Method := {
  id, params := [{name := "p0",ty := .cls base.name}],ret := {ty := .I},
  body := [.ret (some (.const .I "0"))] }
def doc : Doc := {classes := [base],methods := [.lifted meth]}
def wrong (_ : Option Abstract) : JResult JInt := .ok 42#32
def words : List Word := expectedWords doc id

example : words.contains .closedWorld = false := by decide

-- Excluding abstract dynamic tags makes this document's non-null argument
-- domain empty, though a JVM call with an unanalysed concrete subclass is
-- legal. Merely adding that physical fact therefore needs a separate
-- adequacy argument; totality of the now-empty domain does not provide one.
theorem domain_empty (e : Entry) (assumed : A doc id words e)
    (typed : candidateArgsTyped doc id e) : False := by
  change (e.args.length = 1 ∧ _) ∧ _ at typed
  obtain ⟨v,atValue,accepted⟩ := typed.1.2.1 0 {name := "p0",ty := .cls base.name} rfl
  obtain ⟨m,v',p,selected,atValue',atParam,nonnull,below⟩ := assumed (.nonnull 0) (by
    change Word.nonnull 0 ∈ [.nonnull 0,.unshared 0,.clinitOk,.noStackOverflow,.noOom]
    exact List.mem_cons_self)
  have methodSame : m = meth := Option.some.inj selected.symm
  subst m
  have valueSame : v' = v := Option.some.inj (atValue'.symm.trans atValue)
  subst v'
  have paramSame : p = {name := "p0",ty := .cls base.name} := Option.some.inj atParam.symm
  subst p
  have notNull : v ≠ .ref none := nonnull.resolve_left (by decide)
  cases v <;> try (solve | simp [accepts] at accepted)
  case ref r =>
    cases r with
    | none => exact notNull rfl
    | some n =>
      cases stored : e.heap.get n with
      | none => simp [accepts,stored] at accepted
      | some obj =>
        cases obj with
        | arr _ _ => simp [accepts,stored] at accepted
        | obj actual fs =>
          have sub : (subclass doc actual base.name).getD false = true := by
            simpa [accepts,stored,doc,base,findClass] using accepted
          have selected : subclass doc actual base.name = some true := by
            cases row : subclass doc actual base.name with
            | none => simp [row] at sub
            | some b =>
              have positive : b = true := by simpa only [row,Option.getD_some] using sub
              exact congrArg some positive
          obtain ⟨c,found⟩ := subclass_actual_record doc actual base.name selected
          obtain ⟨inside,name⟩ := findClass_record doc actual c found
          have same : c = base := by simpa [doc] using inside
          subst c
          have concrete := typed.2 n actual fs base stored found
          change false = true at concrete
          cases concrete

-- The physical-domain counterexample above still demonstrates emptiness;
-- the production signature guard now refuses this abstract exact carrier.
theorem wrong_validates_candidate : sigOk doc id [] words (sigOfFn (Option Abstract → JResult JInt)) = false := by
  decide

#print axioms wrong_validates_candidate

-- A closed-tree-only fact retains the unmarked abstract entry. Unlike
-- `concrete`, it therefore cannot discharge a wrong theorem by emptiness.
def abstractEntry : Entry := {
  args := [.ref (some 0)], heap := {next := 1,objs := [(0,.obj base.name [])]} }

theorem abstract_entry_closed : abstractEntry.heap.closedTags doc := by
  intro n actual fs c stored found _
  obtain ⟨inside,_⟩ := findClass_record doc actual c found
  have same : c = base := by simpa [doc] using inside
  subst c
  rfl

theorem abstract_entry_typed : argsTyped doc id abstractEntry := by
  refine ⟨rfl,?_,abstract_entry_closed,(by intro impossible; cases impossible)⟩
  intro i p selected
  change ([{name := "p0",ty := .cls base.name}] : List Param)[i]? = some p at selected
  cases i with
  | zero =>
    have same : p = {name := "p0",ty := .cls base.name} := Option.some.inj selected.symm
    subst p
    exact ⟨.ref (some 0),rfl,by decide⟩
  | succ i => simp at selected

theorem abstract_entry_heap : abstractEntry.heap.typed doc := by
  refine ⟨by decide,?_⟩
  intro n obj member
  change (n,obj) ∈ [(0,Obj.obj base.name [])] at member
  simp only [List.mem_singleton,Prod.mk.injEq] at member
  obtain ⟨rfl,rfl⟩ := member
  refine ⟨by decide,Or.inl ⟨[],rfl,rfl,?_⟩⟩
  intro _ _ member
  cases member

theorem abstract_entry_assumed : A doc id words abstractEntry := by
  intro word member
  change word ∈ [.nonnull 0,.unshared 0,.clinitOk,.noStackOverflow,.noOom] at member
  simp only [List.mem_cons,List.not_mem_nil,or_false] at member
  rcases member with rfl | rfl | rfl | rfl | rfl
  · refine ⟨meth,.ref (some 0),{name := "p0",ty := .cls base.name},rfl,rfl,rfl,
      Or.inr (by decide),?_⟩
    intro n reached
    cases n with
    | zero =>
      change ∀ decls k f, fieldsOf doc base.name = some decls → (k,f) ∈ decls → _
      intro decls k f selected member
      have same : decls = [] := Option.some.inj selected.symm
      subst decls
      cases member
    | succ n => trivial
  · refine ⟨.ref (some 0),rfl,?_,?_⟩
    · have noEdge : ∀ a s b, ¬Edge abstractEntry.heap a s b := by
        intro a s b
        cases a <;> cases s <;> simp [Edge,abstractEntry,Heap.get,lookup]
      exact ⟨fun _ _ _ s _ _ _ _ edge _ => False.elim (noEdge _ s _ edge),
        fun _ s _ _ _ => noEdge _ s _⟩
    · intro n _
      simp [slotReach,abstractEntry,lookup]
  all_goals trivial

theorem wrong_entry_disagrees : ¬Agree (F := Option Abstract → JResult JInt)
    doc id [] abstractEntry (run doc id abstractEntry.args abstractEntry.heap abstractEntry.statics)
      (.ok 42#32) := by
  intro agreed
  have zero : run doc id abstractEntry.args abstractEntry.heap abstractEntry.statics =
      .ok (.fine (abstractEntry.heap,[],some (.int 0#32))) := by
    change runMethod doc {locals := [("p0",.ref (some 0))],heap := abstractEntry.heap} meth = _
    rw [runMethod.eq_1]
    simp only [meth]
    rw [runStmts.eq_2,runStmt.eq_def]
    rfl
  rw [zero] at agreed
  rcases agreed with ⟨m,cs,selected,components,agrees,_,_⟩
  have same : m = meth := Option.some.inj selected.symm
  subst m
  have same : cs = [(.I,false,.int 0#32)] := Option.some.inj components.symm
  subst cs
  rcases agrees with ⟨ty,nullable,v,components,_,value⟩
  cases components
  change some (0#32 : JInt) = some 42#32 at value
  have impossible : (0#32 : JInt) = 42#32 := Option.some.inj value
  contradiction

-- Keep the independent retained-entry refutation as well as the signature refusal.
theorem wrong_not_tv : ¬tv doc id wrong [] words := by
  intro checked
  exact wrong_entry_disagrees
    ((checked.2 abstractEntry abstract_entry_assumed (by trivial) abstract_entry_heap abstract_entry_typed).2.2 _ rfl)

/-- A local candidate for the stronger statement, with closed-tree tags
instead of the rejected global concreteness restriction. Not production tv. -/
def closedCandidateTv {F : Type} [Fn F] (doc : Doc) (id : String) (fn : F)
    (writes : List Nat) (ws : List Word) : Prop :=
  sigOk doc id writes ws (sigOfFn F) = true ∧
  ∀ e : Entry, A doc id ws e → ctorEntry doc id e → e.heap.typed doc →
    argsTyped doc id e → e.heap.closedTags doc →
    keepsReads doc id e (run doc id e.args e.heap e.statics) ∧
    (∃ r, Fn.apply fn doc id e = some r) ∧
    ∀ r, Fn.apply fn doc id e = some r →
      Agree (F := F) doc id writes e (run doc id e.args e.heap e.statics) r

theorem wrong_not_closed_candidate : ¬closedCandidateTv doc id wrong [] words := by
  intro checked
  have result := checked.2 abstractEntry abstract_entry_assumed (by trivial)
    abstract_entry_heap abstract_entry_typed abstract_entry_closed
  exact wrong_entry_disagrees (result.2.2 _ rfl)

#print axioms wrong_not_closed_candidate

namespace EmptyApplication

def id : String := "review.Domain#value()I"
def meth : Method := {id,ret := {ty := .I},body := [.ret (some (.const .I "0"))]}
def doc : Doc := {methods := [.lifted meth]}
def wrong (_ : Unit) : JResult JInt := .ok 1#32
abbrev empty : Fn (Unit → JResult JInt) where
  Result := JInt
  resultAbs := inferInstance
  params := []
  applyAt _ _ _ _ _ := none
  unchangedAt _ _ _ _ _ _ := True

-- The second opinion's ApplicationDomain operation still has the expected
-- metadata. The new conclusion, rather than an instance name test, refuses it.
example : sigOk doc id [] [.clinitOk,.noStackOverflow,.noOom]
    (@sigOfFn (Unit → JResult JInt) empty) = true := by decide

theorem refuses_empty_application :
    ¬@tv (Unit → JResult JInt) doc id empty wrong []
      [.clinitOk,.noStackOverflow,.noOom] := by
  intro checked
  have assumed : A doc id [.clinitOk,.noStackOverflow,.noOom] {} := by
    intro word member
    simp only [List.mem_cons,List.not_mem_nil,or_false] at member
    rcases member with rfl | rfl | rfl <;> trivial
  have typed : argsTyped doc id {} := by
    refine ⟨rfl,?_,?_,?_⟩
    · intro i p selected
      change ([] : List Param)[i]? = some p at selected
      simp at selected
    · intro n actual fs c stored
      change none = some (Obj.obj actual fs) at stored
      cases stored
    · intro impossible
      cases impossible
  obtain ⟨r,row⟩ := (checked.2 {} assumed (by trivial)
    (by simp [Heap.typed]) typed).2.1
  change none = some r at row
  cases row

#print axioms refuses_empty_application
end EmptyApplication
end Sem.Tv.TotalPremiseTests
