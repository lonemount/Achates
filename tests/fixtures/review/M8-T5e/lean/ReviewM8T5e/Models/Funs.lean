import AchatesExec

/- Stand-in generated models for the statement modules ReviewM8T5e.*: the command takes a $model only from a
   module under <root>.Models, <root> the first component of the statement's module (here ReviewM8T5e). -/
namespace ReviewM8T5e.Models

/-- Throws (here `.div`) when the divisor is zero, else returns the dividend. -/
def quot (a b : JInt) : JResult JInt := if b = 0#32 then .div else .ok a

/-- Returns its second input. -/
def second (_a b : JInt) : JResult JInt := .ok b

-- Two methods that call each other: one block, as the emitter writes it (docs/naming.md, "Control flow",
-- "Recursion and the order of definitions"). Lean packs it as `A.even.mutual`, named after the first
-- function; `A.odd` is `A.even.mutual.2`.
mutual
def A.even (x : JInt) : JResult Bool :=
  if x == 0#32 then .ok true else A.odd (x - 1#32)
partial_fixpoint
def A.odd (x : JInt) : JResult Bool :=
  if x == 0#32 then .ok false else A.even (x - 1#32)
partial_fixpoint
end

end ReviewM8T5e.Models
