import Tv

/-! M12-T7a review, round 2: what the five theorems of `src/q` rest on (run.sh judges the names in the output).
Their totality proofs go through the shared ancestry table and the shared certificates of F2's repair: a final class, a
record, a leaf class, a node and a variant. Only `propext`, `Classical.choice` and `Quot.sound` may appear. -/
#print axioms q.M.fin.tv
#print axioms q.M.leaf.tv
#print axioms q.M.rec.tv
#print axioms q.M.t.tv
#print axioms q.M.t1.tv
