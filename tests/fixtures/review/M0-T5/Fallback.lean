-- achates-fixture
-- source: review:M0-T5
-- feature: D2 `partial_fixpoint` bottom selection (the missing-instance trap)
-- verdict: ACCEPT             (this file must elaborate without error or warning)
-- evidence: lean              (run.sh compiles lean/Spikes/D2.lean and runs this file against it)
-- compilers: lean v4.34.1
import Lean
import D2
open D2 Lean.Order
set_option warningAsError true

/-!
Property: every `partial_fixpoint` definition the emitter writes must be elaborated with
`D2.JResult.instCCPO`, so that its bottom is `div`.  `partial_fixpoint` does not fail when
it cannot find a `CCPO` instance for the result type: it uses `Classical.ofNonempty` as the
bottom (`Lean.Elab.PreDefinition.PartialFixpoint.Main`, v4.34.1).  This file pins which
result-type spellings select the `JResult` instance and which fall through, so that the
rule for the emitter is exact: the result type must be `JResult _` up to reducible
unfolding.  "Every emitted loop must return `JResult _`" (D2, "What follows") is not
enough: a `def` synonym for `JResult _` and a product of `JResult`s are both accepted with
the fallback bottom.
-/

open Lean Meta in
/-- Does the value of `c`, or of an auxiliary definition under `c`'s name that it uses (the
packed `f.mutual` of a `mutual` block), mention the constant `i`? -/
partial def valueUses (c i : Name) : MetaM Bool := do
  let some v := (← getConstInfo c).value? | return false
  if (v.find? fun s => s.isConstOf i).isSome then return true
  for d in v.getUsedConstants do
    -- `f.mutual` of a `mutual` block sits under the first function's name; the others project it
    if (c.isPrefixOf d && d != c) || d.getString! == "mutual" then
      if ← valueUses d i then return true
  return false

open Lean Meta Elab Command in
/-- `#assert_uses f c` fails unless the value of `f` mentions the constant `c`.  The value of
a `partial_fixpoint` definition is `Lean.Order.fix F proof` with the `CCPO` instance as an
implicit argument, so this sees which instance the elaborator chose. -/
elab "#assert_uses " n:ident inst:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let i ← realizeGlobalConstNoOverloadWithInfo inst
  unless (← valueUses c i) do
    throwError "{c}: value does not use {i}"

open Lean Meta Elab Command in
/-- `#assert_not_uses f c`: the opposite. -/
elab "#assert_not_uses " n:ident inst:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo n
  let i ← realizeGlobalConstNoOverloadWithInfo inst
  if (← valueUses c i) then
    throwError "{c}: value uses {i}"

/-! ### The spike's loops use the `JResult` instance and not the fallback. -/
#assert_uses spin D2.JResult.instCCPO
#assert_not_uses spin Classical.ofNonempty
#assert_uses Limbs.norm.loop0 D2.JResult.instCCPO
#assert_not_uses Limbs.norm.loop0 Classical.ofNonempty
#assert_uses Search.loop0 D2.JResult.instCCPO
#assert_uses fib D2.JResult.instCCPO
#assert_uses isEven D2.JResult.instCCPO
#assert_uses isOdd D2.JResult.instCCPO

/-! ### Spellings that select the instance. -/

/-- `abbrev` is reducible: the instance is found. -/
abbrev ResAbbrev := JResult JInt
def spinAbbrev (i : JInt) : ResAbbrev := spinAbbrev (Java.iadd i 1#32)
partial_fixpoint
#assert_uses spinAbbrev D2.JResult.instCCPO
#assert_not_uses spinAbbrev Classical.ofNonempty

/-- A nested `JResult`: the outer `div` is the bottom, and it is provable. -/
def spinNested (i : JInt) : JResult (JResult JInt) := spinNested (Java.iadd i 1#32)
partial_fixpoint
#assert_uses spinNested D2.JResult.instCCPO
theorem spinNested_div : ∀ i, spinNested i = .div := by
  refine spinNested.fixpoint_induct (fun f => ∀ i, f i = .div) ?_ ?_
  · exact admissible_pi_apply _ fun _ => JResult.admissible_eq_div
  · intro f ih i; exact ih _

/-- `JResult Unit`, no parameters (`static void m() { while (true) {} }`). -/
def spinUnit : JResult Unit := spinUnit
partial_fixpoint
#assert_uses spinUnit D2.JResult.instCCPO
theorem spinUnit_div : spinUnit = .div := by
  refine spinUnit.fixpoint_induct (fun r => r = .div) ?_ ?_
  · exact JResult.admissible_eq_div
  · intro r ih; exact ih

/-! ### Spellings that are accepted with the fallback bottom (the trap). -/

/-- A `def` synonym is not reducible for instance search: accepted, with `Classical.ofNonempty`
as the bottom.  Nothing about `spinDef` is provable, and `spinDef i = .div` is false or
unknowable. -/
def ResDef := JResult JInt
def spinDef (i : JInt) : ResDef := spinDef (Java.iadd i 1#32)
partial_fixpoint
#assert_uses spinDef Classical.ofNonempty
#assert_not_uses spinDef D2.JResult.instCCPO

/-- A product of results (a method that returned two `JResult`s instead of one `JResult` of a
pair): no `CCPO` for `Prod`, accepted with the fallback. -/
def spinPair (i : JInt) : JResult JInt × JResult JInt := spinPair (Java.iadd i 1#32)
partial_fixpoint
#assert_uses spinPair Classical.ofNonempty
#assert_not_uses spinPair D2.JResult.instCCPO

/-- A plain scalar result (a loop the emitter forgot to wrap): accepted with the fallback. -/
def spinInt (i : JInt) : JInt := spinInt (Java.iadd i 1#32)
partial_fixpoint
#assert_uses spinInt Classical.ofNonempty

/-! ### A local instance with another bottom is picked over the `JResult` one, and the
`spin_div` proof pattern rejects it (the check D2 relies on is discriminating). -/
section
local instance otherBottom : CCPO (JResult JInt) :=
  inferInstanceAs (CCPO (FlatOrder (JResult.ok 0#32)))
def spinOther (i : JInt) : JResult JInt := spinOther (Java.iadd i 1#32)
partial_fixpoint
end
#assert_uses spinOther otherBottom
#assert_not_uses spinOther D2.JResult.instCCPO
/-- Under the shadowing instance the loop that never ends is `ok 0`, provably: the meaning
changed with the instance.  (`D2.spin_div` would not be provable for this definition.) -/
theorem spinOther_ok : ∀ i, spinOther i = .ok 0#32 := by
  refine spinOther.fixpoint_induct (fun f => ∀ i, f i = .ok 0#32) ?_ ?_
  · exact admissible_pi_apply _ fun _ =>
      (admissible_flatOrder (b := JResult.ok 0#32) (fun x => x = .mk _ (.ok 0#32)) rfl)
  · intro f ih i; exact ih _

/-- info: 'spinNested_div' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms spinNested_div
/-- info: 'spinOther_ok' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms spinOther_ok
