-- Reviewer witness for M12-T9 finding F1 (NOT an achates-fixture: a tool read by run.sh).
-- A package-shaped module: it imports only the admitted root `AchatesProof`
-- (so the source scan's import-root rule does not fire; the kind rule must).
-- At its OWN build time it runs compiled code (`unsafe` + `@[implemented_by]`
-- + `unsafeCast`) to forge the cached metadata word of an expression, and
-- stores it in a *safe* declaration `ForgeP.U`. `U` rests on no unsafe/partial
-- constant (its stored type is a literal `Expr`), so the replay's unsafe-skip
-- guard never fires; yet `U : Type u` is type-in-type and unsound.
--
-- `lake build` accepts this module (an .olean is produced). The pinned
-- toolchain's `Lean.Kernel.Environment.replay` — the kernel's checking entry
-- the M12-T9 design relies on — ACCEPTS `ForgeP.U`, because the kernel trusts
-- the stored cached metadata. The library source scan (AchatesProof.Scan)
-- REFUSES this source on the `unsafe`/`@[implemented_by]` kind rule.
import AchatesProof
open Lean

-- A struct mirroring `Expr`'s constructor layout; `.c3` matches `Expr.sort`
-- (a `Level` field plus the trailing cached-data word).
inductive Fake where
  | c0 (n : Nat) (d : UInt64)
  | c1 (n : Nat) (d : UInt64)
  | c2 (n : Nat) (d : UInt64)
  | c3 (u : Lean.Level) (d : UInt64)

unsafe def mkTyImpl (u : Lean.Level) : Lean.Expr :=
  let honest : UInt64 := (Lean.Expr.sort u).data
  -- clear the "has level param" bit of the cached metadata word
  unsafeCast (Fake.c3 u (honest &&& ~~~((1 : UInt64) <<< 43)))
@[implemented_by mkTyImpl] opaque mkTy (u : Lean.Level) : Lean.Expr

run_cmd Lean.Elab.Command.liftCoreM <| Lean.addDecl (.defnDecl
  { name := `ForgeP.U, levelParams := [`u], type := mkTy (.succ (.param `u)),
    value := .sort (.param `u), hints := .abbrev, safety := .safe })
