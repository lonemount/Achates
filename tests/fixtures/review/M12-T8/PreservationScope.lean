import AchatesExec.Sem
namespace PreservationScope
open Sem Sem.Ir
-- The preservation conjunct has no post-state condition on a throw.
example (doc : Doc) (id : String) (e : Entry) :
    keepsReads doc id e (.throw JExn.arithmeticException) := by trivial
-- Nor does it constrain a diverging run.
example (doc : Doc) (id : String) (e : Entry) :
    keepsReads doc id e .div := by trivial
end PreservationScope
