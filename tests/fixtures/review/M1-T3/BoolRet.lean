-- achates-fixture
-- source: review:M1-T3
-- feature: D10 boolean boundary: Java.toBool against HotSpot's ireturn narrowing (Lean side)
-- verdict: ACCEPT             (its "ret" lines must equal BoolRet.java's byte for byte)
-- evidence: diff              (run.sh: `lake env lean --run BoolRet.lean`, cmp against the JDK)
-- compilers: lean v4.34.1
import AchatesExec

/-!
`f` returns an int as a `Z`: the model is `Java.toBool x`. `g` receives what `f` returned, as an
int: the model is `Java.ofBool (Java.toBool x)`, which `AchatesProof.Runtime.ofBool_toBool` proves
is `x &&& 1`. The ints are those of `BoolRet.java`, in its order.
-/

def xs : List Int := [0, 1, 2, 3, -1, -2, 256, 257, 65536, 65537, 2147483647, -2147483648, -2147483647]

def main : IO Unit := do
  for x in xs do
    let v : JInt := BitVec.ofInt 32 x
    IO.println s!"ret x={x} f={Java.toBool v} g={(Java.ofBool (Java.toBool v)).toInt}"
