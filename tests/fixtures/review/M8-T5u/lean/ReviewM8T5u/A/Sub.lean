import ReviewM8T5u.A

/-! M8-T5u review: a module whose name extends the statement module's (`ReviewM8T5u.A.Sub` under `ReviewM8T5u.A`): another
module. Its witnesses are in a namespace of their own: the generated names (`achatesWitness_<n>`) are numbered by each
module's environment, so in `ReviewM8T5u.A` they would repeat `ReviewM8T5u.B`'s, and Lean's import merges two theorems of
one name and one type (the first module's tags stay; `Lean.Environment`, `subsumesInfo`). -/
namespace ReviewM8T5u.A.inSub
achates_witness exnFree ReviewM8T5u.A.s 2#32
achates_witness exnFree ReviewM8T5u.A.onlyB 2#32
end ReviewM8T5u.A.inSub
