import AchatesProof.Tv.JdkArrayRead
import Lean

/-! A proposal index; the exact row theorem and evaluated operand positions
are checked again by the external-node certificate. Lifted records take
precedence in the graph and at the actual executor boundary. -/
namespace AchatesProof.Tv.JdkArrayRegistry
open Lean Meta

structure Row where
  proof : Expr
  positions : Array Nat

def lookup (target : String) : Option Row :=
  match target with
  | "java.util.Arrays#fill([II)V" => some ⟨mkConst ``Sem.Tv.jdk_array_effect_fill_i,#[0]⟩
  | "java.util.Arrays#copyOf([II)[I" => some ⟨mkConst ``Sem.Tv.jdk_array_effect_copyOf_i,#[]⟩
  | "java.util.Arrays#fill([JJ)V" => some ⟨mkConst ``Sem.Tv.jdk_array_effect_fill_j,#[0]⟩
  | "java.util.Arrays#copyOf([JI)[J" => some ⟨mkConst ``Sem.Tv.jdk_array_effect_copyOf_j,#[]⟩
  | "java.util.Arrays#fill([ZZ)V" => some ⟨mkConst ``Sem.Tv.jdk_array_effect_fill_z,#[0]⟩
  | "java.util.Arrays#copyOf([ZI)[Z" => some ⟨mkConst ``Sem.Tv.jdk_array_effect_copyOf_z,#[]⟩
  | "java.util.Arrays#fill([BB)V" => some ⟨mkConst ``Sem.Tv.jdk_array_effect_fill_b,#[0]⟩
  | "java.util.Arrays#copyOf([BI)[B" => some ⟨mkConst ``Sem.Tv.jdk_array_effect_copyOf_b,#[]⟩
  | "java.util.Arrays#fill([SS)V" => some ⟨mkConst ``Sem.Tv.jdk_array_effect_fill_s,#[0]⟩
  | "java.util.Arrays#copyOf([SI)[S" => some ⟨mkConst ``Sem.Tv.jdk_array_effect_copyOf_s,#[]⟩
  | "java.util.Arrays#fill([CC)V" => some ⟨mkConst ``Sem.Tv.jdk_array_effect_fill_c,#[0]⟩
  | "java.util.Arrays#copyOf([CI)[C" => some ⟨mkConst ``Sem.Tv.jdk_array_effect_copyOf_c,#[]⟩
  | "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" => some ⟨mkConst ``Sem.Tv.jdk_array_effect_arraycopy,#[2]⟩
  | _ => none

def argument (args : Expr) (position : Nat) : MetaM Expr := do
  let mut rest := args
  for _ in [:position] do
    rest ← withTransparency .all <| whnf rest
    unless rest.isAppOfArity ``List.cons 3 do throwError "missing JDK write argument"
    rest := rest.getAppArgs[2]!
  rest ← withTransparency .all <| whnf rest
  unless rest.isAppOfArity ``List.cons 3 do throwError "missing JDK write argument"
  return rest.getAppArgs[1]!

end AchatesProof.Tv.JdkArrayRegistry
