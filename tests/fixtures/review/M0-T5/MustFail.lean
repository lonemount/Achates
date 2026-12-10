-- achates-fixture
-- source: review:M0-T5
-- feature: D2 shapes `partial_fixpoint` must reject: inspecting the result of a recursive call
-- verdict: ACCEPT             (this file must elaborate without error: each rejection is pinned with `#guard_msgs`)
-- evidence: lean              (run.sh compiles lean/Spikes/D2.lean and runs this file against it)
-- compilers: lean v4.34.1
import D2
open D2 Lean.Order
set_option warningAsError true

/-!
Property: a definition that inspects the result of its own recursive call (a `catch`, or a test
for `div`) is not monotone in the flat order, and `partial_fixpoint` must refuse it rather than
give it a meaning.  If a later Lean version accepted one of these, the message here changes and
the fixture fails, which is the point: the emitter never writes these shapes (handlers are
rejected in v0.1), and an accepted one would be a soundness question for D2.  The messages are
those of v4.34.1 and will need re-pinning when the toolchain moves.
-/

/--
error: Could not prove 'catchAll' to be monotone in its recursive calls:
  Cannot eliminate recursive call `catchAll (Java.iadd i 1#32)` enclosed in
    match catchAll (Java.iadd i 1#32) with
    | JResult.ok a => JResult.ok a
    | JResult.throw e => JResult.ok 0#32
    | JResult.div => JResult.ok 1#32
-/
#guard_msgs in
def catchAll (i : JInt) : JResult JInt :=
  match catchAll (Java.iadd i 1#32) with
  | .ok a => .ok a
  | .throw _ => .ok 0#32
  | .div => .ok 1#32
partial_fixpoint

/--
error: Could not prove 'swallow' to be monotone in its recursive calls:
  Cannot eliminate recursive call `swallow (Java.iadd i 1#32)` enclosed in
    match swallow (Java.iadd i 1#32) with
    | JResult.throw e => JResult.ok 0#32
    | r => r
-/
#guard_msgs in
def swallow (i : JInt) : JResult JInt :=
  match swallow (Java.iadd i 1#32) with
  | .throw _ => .ok 0#32
  | r => r
partial_fixpoint

/--
error: Could not prove 'peek' to be monotone in its recursive calls:
  Cannot eliminate recursive call `peek (Java.iadd i 1#32)` enclosed in
    if peek (Java.iadd i 1#32) = JResult.div then JResult.ok 0#32 else JResult.ok 1#32
  Tried to apply 'monotone_ite', but failed.
  Possible cause: A missing `MonoBind` instance.
  Use `set_option trace.Elab.Tactic.monotonicity true` to debug.
-/
#guard_msgs in
def peek (i : JInt) : JResult JInt :=
  if peek (Java.iadd i 1#32) = .div then .ok 0#32 else .ok 1#32
partial_fixpoint

/-- A result type with no `CCPO` instance and no `Nonempty` instance is a hard error (unlike a
`def` synonym or a product of `JResult`s, see `Fallback.lean`). -/
structure Wrap where
  r : JResult JInt

/--
error: failed to compile definition 'spinWrap' using `partial_fixpoint`, could not prove that the type
  JInt → Wrap
is nonempty.

This process uses multiple strategies:
- It looks for a parameter that matches the return type.
- It tries synthesizing 'Inhabited' and 'Nonempty' instances for the return type, while making every parameter into a local 'Inhabited' instance.
- It tries unfolding the return type.

If the return type is defined using the 'structure' or 'inductive' command, you can try adding a 'deriving Nonempty' clause to it.
-/
#guard_msgs in
def spinWrap (i : JInt) : Wrap := spinWrap (Java.iadd i 1#32)
partial_fixpoint
