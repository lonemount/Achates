import Lean
import AchatesExec

/-!
# `AchatesExec` depends on Lean core only

The trusted runtime imports `Init`, and `Std` where it needs it, and never the `Lean` package: that
package would link the compiler into every model executable and put a large library into the
trusted base (`docs/decisions.md`, M1-plan item 1). `import AchatesExec` must stay that way when
modules are added, so this file walks the imports of `AchatesExec` and fails the build on a module
outside `Init`, `Std` and `AchatesExec`.

(The file imports `Lean` itself, for `importModules`; that is `AchatesProof`, not `AchatesExec`.)
-/

open Lean

#eval show IO Unit from do
  let env ← importModules #[{module := `AchatesExec}] {} 0
  let bad := env.header.moduleNames.filter fun n =>
    !(`Init).isPrefixOf n && !(`Std).isPrefixOf n && !(`AchatesExec).isPrefixOf n
  unless bad.isEmpty do
    throw (IO.userError s!"AchatesExec imports modules outside Init, Std and AchatesExec: {bad}")
