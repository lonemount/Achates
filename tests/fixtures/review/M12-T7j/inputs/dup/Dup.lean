import Lean
open Lean

initialize m12t7jDup : TagAttribute ←
  registerTagAttribute `m12t7j_dup "a tag whose extension takes the admitted name" (ref := `Lean.Elab.Term.elabAsElim)
