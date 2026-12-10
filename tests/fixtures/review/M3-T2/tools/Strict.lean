import AchatesExec

/-!
Review M3-T2: a `multianewarray` whose count above a huge count is zero. JVMS 6.5 `multianewarray`: "If any of the count values is
zero, no subsequent dimensions are allocated", so `new int[0][Integer.MAX_VALUE]` is an empty array on the JVM at no cost (tools/
Probe.java, `zeroOuter 0 2147483647 => 0`), and the IR says the same (`docs/ir-spec.md` 3.2: "a count below a dimension of length 0 is
checked and builds nothing"). The model's value is right (`List.replicate 0 x = []`), and this file asks the compiled code for it:
run.sh gives it a few seconds and a memory limit, within which `JArray.allocDims` must answer. Each `#eval` prints the outer length.
-/

open Java

def outer2 (n m : JInt) : String :=
  match (show JResult (JArray (JArrayRef JInt)) from multianewarrayI n [m]) with
  | .ok a => s!"{a.nElems}"
  | .throw e => s!"throws {e.cls}"
  | .div => "div"

def outer3 (n m k : JInt) : String :=
  match (show JResult (JArray (JArrayRef (JArrayRef JLong))) from multianewarrayJ n [m, k]) with
  | .ok a => s!"{a.nElems}"
  | .throw e => s!"throws {e.cls}"
  | .div => "div"

#eval IO.println s!"new int[0][2147483647].length = {outer2 0#32 2147483647#32}"
#eval IO.println s!"new long[3][0][2147483647].length = {outer3 3#32 0#32 2147483647#32}"
#eval IO.println s!"new long[0][2147483647][2147483647].length = {outer3 0#32 2147483647#32 2147483647#32}"
#eval IO.println s!"new int[0][-1].length = {outer2 0#32 (-1#32)}"

-- round 2: the zero at the third of four dimensions, and a zero in the middle of an int array (the fix is in `allocDims`'s
-- second equation at every depth, not in the operation)
def outer4 (n m k l : JInt) : String :=
  match (show JResult (JArray (JArrayRef (JArrayRef (JArrayRef JInt)))) from multianewarrayI n [m, k, l]) with
  | .ok a => s!"{a.nElems}"
  | .throw e => s!"throws {e.cls}"
  | .div => "div"

#eval IO.println s!"new int[1][1][0][2147483647].length = {outer4 1#32 1#32 0#32 2147483647#32}"
#eval IO.println s!"new int[2][0][2147483647][2147483647].length = {outer4 2#32 0#32 2147483647#32 2147483647#32}"
#eval IO.println s!"new int[1][0][2147483647][-1].length = {outer4 1#32 0#32 2147483647#32 (-1#32)}"
#eval IO.println "M3-T2 Strict: done"
