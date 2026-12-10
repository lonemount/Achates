import AchatesProof.Templates
import ReviewM8T1b.Models.Shadow

/-! M8-T1b review, F1 (a): a witness command names a theorem; its attribute must store that theorem.

`rv1b_t` (root) has a satisfiable precondition; `ReviewM8T1b.rv1b_t` has the precondition `False`,
under which its `funCorrect` claim (the model returns `0#32` on every input) is vacuous. Inside
`namespace ReviewM8T1b`, the witness names `_root_.rv1b_t` explicitly; `decide` checks *its*
precondition at `7#32`. The tag written after that check must name `rv1b_t`, not the namespace's
`ReviewM8T1b.rv1b_t`, whose precondition nothing checked. The model, `ReviewM8T1b.model`, is in the
imported model module `ReviewM8T1b.Models.Shadow`, a generated module of this one's (under
`ReviewM8T1b.Models`, `ReviewM8T1b` the first component of this module's name). -/

achates_theorem funCorrect rv1b_t (a : JInt) where
  (pre := fun a => a = 7#32) (model := _root_.ReviewM8T1b.model) spec := (fun a => a) := by rfl
achates_witness funCorrect rv1b_t 7#32

namespace ReviewM8T1b

achates_theorem funCorrect rv1b_t (a : JInt) where
  (pre := fun _ => False) (model := _root_.ReviewM8T1b.model) spec := (fun _ => 0#32) := by
  exact hpre.elim

-- The prover names the root theorem; this witness is checked against rv1b_t's precondition.
achates_witness funCorrect _root_.rv1b_t 7#32

-- Controls: a witness of the namespace's own theorem cannot be written (its precondition is False).
/-- error: Tactic `decide` proved that the proposition
  False
is false -/
#guard_msgs (error, drop warning, drop info) in
achates_witness funCorrect rv1b_t 7#32

end ReviewM8T1b
