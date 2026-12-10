-- Reviewer module for M2-T3a: shapes `partial_fixpoint` makes that the root-shape rule must accept
-- (`AchatesProof.FixpointCheck.shapeOf`, decision "M2-T3a" item 5). Not an `achates fixtures` fixture
-- (no marker); run.sh compiles it to an olean and runs CheckShapes.lean on it.
import AchatesExec
set_option linter.unusedVariables false

/-!
Every definition here has `div` as its bottom (the result type is `JResult _`, no instance is in
scope but ours) and must pass the scan of an imported module, so that a correct generated package is
not rejected (question 4b of the review request). Also here: one `partial_fixpoint` line that gives
*no* function (`u1`: a member of a `mutual` block that is not itself in the recursive cycle; Lean
drops the keyword with the warning "unused `partial_fixpoint`, function is not recursive" and makes
a plain `def`), so that the module has 20 `partial_fixpoint` lines and 19 functions. The counts are
pinned in CheckShapes.lean.
-/

namespace p.A

/-- pattern-matching parameter -/
def pm : JInt → JResult JInt
  | i => pm (Java.iadd i 1#32)
partial_fixpoint

/-- all parameters fixed: a value-level fix -/
def allFixed (n : JInt) : JResult JInt := allFixed n
partial_fixpoint

/-- the fixed parameter is not a prefix: Lean reorders into `notPrefix.mutual` -/
def notPrefix (i n : JInt) : JResult JInt := if Java.icmplt i n then notPrefix (Java.iadd i 1#32) n else .ok i
partial_fixpoint

/-- private loop -/
private def privLoop (i : JInt) : JResult JInt := privLoop (Java.iadd i 1#32)
partial_fixpoint

/-- protected loop -/
protected def protLoop (i : JInt) : JResult JInt := p.A.protLoop (Java.iadd i 1#32)
partial_fixpoint

/-- irreducible -/
@[irreducible] def irr (i : JInt) : JResult JInt := irr (Java.iadd i 1#32)
partial_fixpoint

/-- do-notation with a bind on a throwing step and on the recursive call -/
def doLoop (n i acc : JInt) : JResult (JInt × JInt) := do
  if Java.icmplt i n then
    let q ← Java.idiv acc 2#32
    let r ← doLoop n (Java.iadd i 1#32) (Java.iadd q i)
    .ok r
  else
    .ok (acc, i)
partial_fixpoint

-- a private mutual block in a namespace
mutual
private def pEven (n : JInt) : JResult JInt :=
  if Java.icmpeq n 0#32 then .ok 1#32 else pOdd (Java.isub n 1#32)
partial_fixpoint
private def pOdd (n : JInt) : JResult JInt :=
  if Java.icmpeq n 0#32 then .ok 0#32 else pEven (Java.isub n 1#32)
partial_fixpoint
end

-- a mutual block of three with different fixed prefixes and arities
mutual
def t1 (k : JInt) (i : JInt) : JResult JInt := if Java.icmplt i k then t2 k (Java.iadd i 1#32) 0#32 else .ok i
partial_fixpoint
def t2 (k : JInt) (i j : JInt) : JResult JInt := if Java.icmpeq j 0#32 then t3 i else t1 k i
partial_fixpoint
def t3 (i : JInt) : JResult JInt := t1 i i
partial_fixpoint
end

-- a mutual block where only the second function is in the recursive cycle: `u1`'s
-- `partial_fixpoint` is dropped by Lean (warning), `u1` is a plain `def`, and `u2` is a root
mutual
def u1 (i : JInt) : JResult JInt := u2 i
partial_fixpoint
def u2 (i : JInt) : JResult JInt := u2 (Java.iadd i 1#32)
partial_fixpoint
end

/-- a `where` helper that is the loop -/
def withWhere (n : JInt) : JResult JInt := go n 0#32
where
  go (n i : JInt) : JResult JInt := if Java.icmplt i n then go n (Java.iadd i 1#32) else .ok i
  partial_fixpoint

/-- a `let rec` that is the loop -/
def withLetRec (n : JInt) : JResult JInt :=
  let rec go (i : JInt) : JResult JInt := if Java.icmplt i n then go (Java.iadd i 1#32) else .ok i
    partial_fixpoint
  go 0#32

/-- the plainest loop, for the count -/
def withMono (i : JInt) : JResult JInt := withMono (Java.iadd i 1#32)
partial_fixpoint

/-- a match on a non-recursive value in the body -/
def withMatch (i : JInt) : JResult JInt :=
  match Java.idiv i 2#32 with
  | .ok q => withMatch q
  | .throw e => .throw e
  | .div => .div
partial_fixpoint

/-- a loop with an instance-implicit parameter -/
def withInst [Inhabited JInt] (i : JInt) : JResult JInt := withInst (Java.iadd i 1#32)
partial_fixpoint

/-- a loop with an implicit parameter -/
def withImplicit {k : JInt} (i : JInt) : JResult JInt := withImplicit (k := k) (Java.iadd i k)
partial_fixpoint

end p.A
