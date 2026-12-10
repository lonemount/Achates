import AchatesExec

/- Stand-in models for the M8-T5j review set. A statement module rooted at ReviewM8T5j reads its models from
ReviewM8T5j.Models.* (M8-T5:docs/promise/proof-templates.md, section 2, the $model row). Not judged. -/
namespace ReviewM8T5j.Models

def g (x : JInt) : JResult JInt := if x = 0#32 then .ok 0#32 else .div
def h (x : JInt) : JResult JInt := .ok x
def k (a b : JInt) : JResult JInt := .ok (a + b)
-- A constant under another generated constant (a loop function's place, docs/naming.md).
def k.loop0 (a _b : JInt) : JResult JInt := .ok a
-- Another model, the same function as k: a model function of the package is never a consumer's fn.
def k2 (a b : JInt) : JResult JInt := .ok (a + b)
def seven : JResult JInt := .ok 7#32

end ReviewM8T5j.Models
