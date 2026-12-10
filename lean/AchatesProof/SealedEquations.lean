import Lean
import AchatesExec

/-!
# The equations of the sealed operations

`AchatesExec` declares every operation of the `Java` and `Jdk.<Class>` namespaces with `sealed def`, so that the kernel
cannot unfold it (`AchatesExec/Java/Sealed.lean`). A proof that needs what an operation computes
rewrites with its equation, `Java.iadd_def (a b : JInt) : Java.iadd a b = a + b`, and
`seal_equations` below declares one for every operation: for each constant `Java.f.holder` or `Jdk.<Class>.f.holder` of the
library it adds the theorem `Java.f_def` with the binders of `Java.f.real` and the body of `Java.f.real`
on the right, so the equation is stated as the operation is defined and not typed a second time.

The proof is the holder's own: `Sealed.eq` says `holder.val = f.real`, applied to the binders; the kernel
checks that this has the stated type, which it has by unfolding `Java.f` (to `holder.val`) and `Java.f.real`
(to its body). A new operation of the library gets its equation when this file is built, with no line here.
`AchatesProof/Sealed.lean` checks that every operation has one and which assumptions it uses.
-/

open Lean Elab Command Meta

/-- Declares `f_def` for every Java or JDK model holder of the environment (see the module docstring). -/
elab "seal_equations" : command => liftTermElabM do
  let env ← getEnv
  let holders := env.constants.fold (init := #[]) fun acc n _ =>
    match n with
    | .str f "holder" => if (`Java).isPrefixOf f || (`Jdk).isPrefixOf f then acc.push f else acc
    | _ => acc
  for f in holders.qsort Name.lt do
    let real := Name.mkStr f "real"
    let some (.defnInfo r) := (← getEnv).find? real | throwError "seal_equations: {real} is not a definition"
    unless r.levelParams.isEmpty do throwError "seal_equations: {real} has universe parameters"
    let (type, value) ← forallTelescope r.type fun xs _ => do
      let lhs := mkAppN (mkConst f) xs
      let rhs := r.value.beta xs
      let type ← mkForallFVars xs (← mkEq lhs rhs)
      let mut proof ← mkAppM ``Java.Sealed.eq #[mkConst (Name.mkStr f "holder")]
      for x in xs do
        proof ← mkCongrFun proof x
      pure (type, ← mkLambdaFVars xs proof)
    addDecl (.thmDecl { name := f.appendAfter "_def", levelParams := [], type, value })

seal_equations
