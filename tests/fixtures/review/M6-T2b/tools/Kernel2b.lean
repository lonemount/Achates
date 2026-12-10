import Lean
import AchatesExec

/-!
Review M6-T2b: the JVM's answers, as `tools/Rows2b.java run` printed them, checked by Lean's **kernel** on the `.real` definition
of each model, the definition that a proof reads through its `_def` equation (D3). Check 3 runs the compiled code; this check
asks `Kernel.isDefEq` whether `Jdk.<C>.<f>.real a b` and the JVM's result are one term: `JResult.ok` of the result's bits at its
width, or `JResult.throw` of a `JExn` written from the JVM's printed class and chain (the class first, then each superclass).
The file is `ACHATES_REVIEW_KERNEL` (the first lines of each op: the pair grid of edge values comes first in the cases).
It prints `kernel ok <n> <op>` for each op and `kernel FAILED <case> => <JVM answer>` for each case the kernel does not
equate, then an error when there is one.
-/

open Lean Meta

namespace Kernel6

def model : String → Option (Name × Nat × Nat × Nat)   -- the `.real`, argument count, argument width, result width
  | "jdk_integer_divide_unsigned" => some (`Jdk.Integer.divideUnsigned.real, 2, 32, 32)
  | "jdk_integer_remainder_unsigned" => some (`Jdk.Integer.remainderUnsigned.real, 2, 32, 32)
  | "jdk_integer_compare_unsigned" => some (`Jdk.Integer.compareUnsigned.real, 2, 32, 32)
  | "jdk_integer_to_unsigned_long" => some (`Jdk.Integer.toUnsignedLong.real, 1, 32, 64)
  | "jdk_long_divide_unsigned" => some (`Jdk.Long.divideUnsigned.real, 2, 64, 64)
  | "jdk_long_remainder_unsigned" => some (`Jdk.Long.remainderUnsigned.real, 2, 64, 64)
  | "jdk_long_compare_unsigned" => some (`Jdk.Long.compareUnsigned.real, 2, 64, 32)
  | "kotlin_uint_constructor" => some (`Jdk.Kotlin.uintConstructor.real, 1, 32, 32)
  | "kotlin_ulong_constructor" => some (`Jdk.Kotlin.ulongConstructor.real, 1, 64, 64)
  | "kotlin_ubyte_constructor" => some (`Jdk.Kotlin.ubyteConstructor.real, 1, 8, 8)
  | "kotlin_ushort_constructor" => some (`Jdk.Kotlin.ushortConstructor.real, 1, 16, 16)
  | "kotlin_intrinsics_compare_i" => some (`Jdk.Kotlin.compare_i.real, 2, 32, 32)
  | "kotlin_uint_compare" => some (`Jdk.Kotlin.uintCompare.real, 2, 32, 32)
  | "kotlin_ulong_compare" => some (`Jdk.Kotlin.ulongCompare.real, 2, 64, 32)
  | _ => none

/-- The bits of a signed decimal at width `w`, as the literal `BitVec.ofNat w n`. -/
def bv (w : Nat) (s : String) : Option Expr := do
  let i ← s.toInt?
  let n := (i % (2 ^ w : Int)).toNat
  pure (mkApp2 (mkConst ``BitVec.ofNat) (mkNatLit w) (mkNatLit n))

def strList (l : List String) : Expr :=
  l.foldr (fun s acc => mkApp3 (mkConst ``List.cons [0]) (mkConst ``String) (mkStrLit s) acc)
    (mkApp (mkConst ``List.nil [0]) (mkConst ``String))

/-- The JVM's answer as a term of `JResult (BitVec w)`. -/
def expected (w : Nat) (ans : String) : Option Expr := do
  let ty := mkApp (mkConst ``BitVec) (mkNatLit w)
  match ans.splitOn " " with
  | ["ok", v] => pure (mkApp2 (mkConst ``JResult.ok [0]) ty (← bv w v))
  | "throws" :: rest =>
      let names := (rest.filter (· != "<"))
      match names with
      | cls :: supers =>
          pure (mkApp2 (mkConst ``JResult.throw [0]) ty (mkApp2 (mkConst ``JExn.mk) (mkStrLit cls) (strList supers)))
      | [] => none
  | _ => none

end Kernel6

#eval show MetaM Unit from do
  let some path ← IO.getEnv "ACHATES_REVIEW_KERNEL" | throwError "ACHATES_REVIEW_KERNEL is not set"
  let env ← getEnv
  let mut counts : Std.HashMap String Nat := {}
  let mut failed : Nat := 0
  for line in ← IO.FS.lines path do
    if line.isEmpty then continue
    let [lhs, ans] := line.splitOn " => " | throwError "not an answer line: {line}"
    let op :: args := lhs.splitOn " " | throwError "not a case: {line}"
    let some (real, n, wa, wr) := Kernel6.model op | throwError "no model for {op}"
    unless args.length == n do throwError "not a case of {op}: {line}"
    let some xs := args.mapM (Kernel6.bv wa) | throwError "not a case: {line}"
    let some want := Kernel6.expected wr ans | throwError "not an answer: {line}"
    let got := mkAppN (mkConst real) xs.toArray
    match Kernel.isDefEq env {} got want with
    | .ok true => counts := counts.insert op (counts.getD op 0 + 1)
    | .ok false => IO.println s!"kernel FAILED {line}"; failed := failed + 1
    | .error e => throwError "kernel error on {line}: {e.toMessageData (← getOptions)}"
  for (op, c) in counts.toList.mergeSort (fun a b => a.1 ≤ b.1) do
    IO.println s!"kernel ok {c} {op}"
  unless failed == 0 do throwError "the kernel does not equate {failed} case(s) with the JVM's answer"
