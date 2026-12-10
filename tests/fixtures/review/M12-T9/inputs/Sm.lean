import Lean
def rvs.lv.{u} : Sort (u+1) := PUnit.{u+1}
def rvs.big : Nat := 1208925819614629174706176
theorem rvs.t : ∀ (n : Nat), n = n := fun n => rfl
