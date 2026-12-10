import AchatesExec.Sem
open Sem Sem.Ir

/-!
F3 (review of M12-T3, round 1). Design note m12-t1 section 7: the first conjunct is "decidable data …
`achates_tv` closes it by `decide`"; section 9: "`decide` the first conjunct; … at each point apply the
step lemma of the node (the term is concrete data: `simp only`/`decide` on `Ir.doc`'s members select
the arm)". The library reads the term's strings with core `String.contains` (`Sem.isCtor`, so
`Sem.resultTy` and `Sem.sigOk` of every method), `String.splitOn` (`Sem.methodClass`,
`Sem.descriptorArity` and so `Sem.isInstance` at every call's entry, `Bridge.isClassName` and so
`Sem.valueClass`) and `String.toInt?` (`Sem.literal`: every `const` and every `switch` key). On
v4.34.1 none of these reduces under `decide`, `decide +kernel` or `rfl`, and `simp` makes no progress on
`"5".toInt?` or `"p.A#f(I)I".splitOn "("`; the module's own tests close such facts by `native_decide`,
whose added `Lean.ofReduceBool` M12-T6a's audit refuses. Each example below is a fact the first conjunct or a node's step
must compute on concrete data; each must be closed by `decide`, and the file must print nothing.
The `#guard`s are controls: the facts are true (compiled evaluation), and hold on the branch.

M12-T7a (item 2: `sigOkMethod` requires the theorem's words to equal `Sem.expectedWords`, the list
`docs/promise/assumptions.md` section 4 gives the method, "no more and no fewer", in `docs/ownership.md`
section 8's order). The four `sigOk` facts were written with an empty word list, which M12-T3's check took
(it asked only that each word be well-kinded); section 4 lists `clinit_ok`, `no_stack_overflow` and `no_oom`
"always", so the empty list is no method's. They now carry each method's complete list, read
from section 4: `p.A#b()B` has no parameter, reads no static field, has no call and names no class;
`p.P#<init>(I)V` has the receiver, which "is not a reference parameter" (section 1), and an `int`, reads no
static field, has no call and names `p.P` alone, whose record's kind is `final` (no leaf class, no node).
Beside each, the same call is refused, by `#guard` and by `decide`, with the empty list, with a list one
always-listed word short, and with a list one word over: `extracted_constants` for the method that reads no
static field, and `nonnull(this)`, `unshared(this)` for the constructor's receiver (well-kinded words, so only
the comparison with the expected list refuses them).
-/

namespace ReviewM12T3.F3

achates_class "p.P" P ("x" : JInt)

def bM : Method := {
  id := "p.A#b()B"
  ret := ⟨.B, false, false⟩
  body := [.ret (some (.conv "toByte" (.const .I "1")))] }

def ctor : Method := {
  id := "p.P#<init>(I)V"
  params := [⟨"this", .cls "p.P", false, false, .ordinary⟩, ⟨"x", .I, false, false, .ordinary⟩]
  body := [.store (.field (.local "this") "p.P" "x") (.load (.local "x")), .ret none] }

def fM : Method := {
  id := "p.A#f(I)I"
  params := [⟨"x", .I, false, false, .ordinary⟩]
  ret := ⟨.I, false, false⟩
  body := [.ret (some (.load (.local "x")))] }

def doc : Doc := {
  methods := [.lifted bM, .lifted fM, .lifted ctor]
  classes := [{ name := "p.P", fields := [⟨"x", .I, true, false, false⟩] }] }

-- Controls. Section 4's list for `p.A#b()B` and for `p.P#<init>(I)V`: the three words listed always.
#guard sigOk doc "p.A#b()B" [] [.clinitOk, .noStackOverflow, .noOom] (sigOfFn (JResult JByte))
#guard sigOk doc "p.P#<init>(I)V" [] [.clinitOk, .noStackOverflow, .noOom]
  (sigOfFn (Option P → JInt → JResult (Option P)))
-- Negative controls (M12-T7a): the same calls with empty, incomplete and overfull words are refused.
#guard !sigOk doc "p.A#b()B" [] [] (sigOfFn (JResult JByte))
#guard !sigOk doc "p.A#b()B" [] [.clinitOk, .noStackOverflow] (sigOfFn (JResult JByte))
#guard !sigOk doc "p.A#b()B" [] [.clinitOk, .noOom] (sigOfFn (JResult JByte))
#guard !sigOk doc "p.A#b()B" [] [.noStackOverflow, .noOom] (sigOfFn (JResult JByte))
#guard !sigOk doc "p.A#b()B" [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] (sigOfFn (JResult JByte))
#guard !sigOk doc "p.P#<init>(I)V" [] [] (sigOfFn (Option P → JInt → JResult (Option P)))
#guard !sigOk doc "p.P#<init>(I)V" [] [.clinitOk, .noStackOverflow] (sigOfFn (Option P → JInt → JResult (Option P)))
#guard !sigOk doc "p.P#<init>(I)V" [] [.clinitOk, .noOom] (sigOfFn (Option P → JInt → JResult (Option P)))
#guard !sigOk doc "p.P#<init>(I)V" [] [.noStackOverflow, .noOom] (sigOfFn (Option P → JInt → JResult (Option P)))
#guard !sigOk doc "p.P#<init>(I)V" [] [.nonnull 0, .unshared 0, .clinitOk, .noStackOverflow, .noOom]
  (sigOfFn (Option P → JInt → JResult (Option P)))
#guard evalE doc {} (.const .I "5") == some (.int 5)
#guard isInstance fM == some false
#guard isInstance ctor == some true
#guard (selectCase 5 [] [(["5"], [.brk 0])]).isSome
#guard valueClass doc "p.P"
#guard methodClass ctor == "p.P"

-- Section 7's first conjunct, for a static method and for a constructor.
example : sigOk doc "p.A#b()B" [] [.clinitOk, .noStackOverflow, .noOom] (sigOfFn (JResult JByte)) = true := by decide
example : sigOk doc "p.P#<init>(I)V" [] [.clinitOk, .noStackOverflow, .noOom]
    (sigOfFn (Option P → JInt → JResult (Option P))) = true := by decide
-- The same conjunct is refused, by `decide`, on empty, incomplete and overfull words (M12-T7a).
example : sigOk doc "p.A#b()B" [] [] (sigOfFn (JResult JByte)) = false := by decide
example : sigOk doc "p.A#b()B" [] [.clinitOk, .noStackOverflow] (sigOfFn (JResult JByte)) = false := by decide
example : sigOk doc "p.A#b()B" [] [.clinitOk, .noOom] (sigOfFn (JResult JByte)) = false := by decide
example : sigOk doc "p.A#b()B" [] [.noStackOverflow, .noOom] (sigOfFn (JResult JByte)) = false := by decide
example : sigOk doc "p.A#b()B" [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom]
    (sigOfFn (JResult JByte)) = false := by decide
example : sigOk doc "p.P#<init>(I)V" [] [] (sigOfFn (Option P → JInt → JResult (Option P))) = false := by decide
example : sigOk doc "p.P#<init>(I)V" [] [.clinitOk, .noStackOverflow]
    (sigOfFn (Option P → JInt → JResult (Option P))) = false := by decide
example : sigOk doc "p.P#<init>(I)V" [] [.clinitOk, .noOom]
    (sigOfFn (Option P → JInt → JResult (Option P))) = false := by decide
example : sigOk doc "p.P#<init>(I)V" [] [.noStackOverflow, .noOom]
    (sigOfFn (Option P → JInt → JResult (Option P))) = false := by decide
example : sigOk doc "p.P#<init>(I)V" [] [.nonnull 0, .unshared 0, .clinitOk, .noStackOverflow, .noOom]
    (sigOfFn (Option P → JInt → JResult (Option P))) = false := by decide

-- A `const`'s value (3.2), a call's entry (3.3: the receiver is `args[0]` exactly for an instance
-- callee), a `switch` key (3.3), the constructor's class (3.4's result row), a value class (fp).
example : evalE doc {} (.const .I "5") = some (.int 5) := by decide
example : isInstance fM = some false := by decide
example : isInstance ctor = some true := by decide
example : (selectCase 5 [] [(["5"], [.brk 0])]).isSome = true := by decide
example : methodClass ctor = "p.P" := by decide
example : valueClass doc "p.P" = true := by decide

end ReviewM12T3.F3
