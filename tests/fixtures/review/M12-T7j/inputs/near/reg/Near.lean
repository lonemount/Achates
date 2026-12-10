import Lean
open Lean

initialize m12t7jNear : TagAttribute ←
  registerTagAttribute `m12t7j_near "a tag whose extension is named beside the admitted one" (ref := `Lean.Elab.Term.elabAsElim')

initialize m12t7jFlat : TagAttribute ←
  registerTagAttribute `m12t7j_flat "a tag whose extension prints as the admitted one" (ref := Name.mkSimple "Lean.Elab.Term.elabAsElim")
