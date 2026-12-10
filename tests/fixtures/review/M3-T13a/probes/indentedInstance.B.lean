import AchatesExec.Java.Prim

namespace Java

class Seed (α : Type) where
  seed : α

/-- A definition, and under it an instance whose `instance` is indented: Lean reads two commands, and applies the instance everywhere. -/
def anchor : JInt := 0#32
  instance instSeedJInt : Seed JInt := ⟨9#32⟩

def seeded : JInt := (Seed.seed : JInt)

end Java
