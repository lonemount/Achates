import AchatesExec

/-! M8-T5u review: the stand-in model of the statements below. `achates_theorem` takes a `$model` only from a module under
`<root>.Models`, `<root>` the first component of the statement's module (`ReviewM8T5u`). -/
namespace ReviewM8T5u.Models
def h (x : JInt) : JResult JInt := .ok x
end ReviewM8T5u.Models
