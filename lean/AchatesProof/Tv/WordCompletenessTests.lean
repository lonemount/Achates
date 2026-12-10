import AchatesExec.Sem

namespace Sem.Tv.WordCompletenessTests
open Ir

achates_class "words.Leaf" Leaf

def doc : Doc := {
  classes := [{name := "words.Leaf", kind := "class"}],
  methods := [.lifted {
    id := "words.Entry#read(Lwords/Leaf;)I",
    params := [{name := "x", ty := .cls "words.Leaf"}], ret := {ty := .I},
    body := [.ret (some (.const .I "0"))]}] }

def complete : List Word := [.nonnull 0, .unshared 0, .clinitOk, .closedWorld, .noStackOverflow, .noOom]
def missingClosedWorld : List Word := [.nonnull 0, .unshared 0, .clinitOk, .noStackOverflow, .noOom]

-- Same document, function carrier, writes and every other word. A concrete
-- instance of the reviewer's E2 omission must fail inside the proposition.
example : sigOk doc "words.Entry#read(Lwords/Leaf;)I" [] complete
    (sigOfFn (Option Leaf → JResult JInt)) = true := by decide
example : sigOk doc "words.Entry#read(Lwords/Leaf;)I" [] missingClosedWorld
    (sigOfFn (Option Leaf → JResult JInt)) = false := by decide

end Sem.Tv.WordCompletenessTests
