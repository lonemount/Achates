import AchatesExec

/- Stand-in models for the M8-T5i review set. A statement module rooted at ReviewM8T5i reads its models from
ReviewM8T5i.Models.* (M8-T5:docs/promise/proof-templates.md, section 2, the $model row). Not judged. -/
namespace ReviewM8T5i.Models

def g (x : JInt) : JResult JInt := if x = 0#32 then .ok 0#32 else .div
def h (x : JInt) : JResult JInt := .ok x
def k (a b : JInt) : JResult JInt := .ok (a + b)
-- Models without parameters (docs/naming.md, "The shape of a method").
def seven : JResult JInt := .ok 7#32
def stuck : JResult JInt := .div
def tick : JResult Unit := .ok ()

end ReviewM8T5i.Models
