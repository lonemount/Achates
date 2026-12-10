import AchatesProof.CommonSpecs
import AchatesProof.BV
import AchatesProof.Templates
import AchatesProof.Scan
import AchatesProof.Tv.Tactic

/-!
# AchatesProof

Proofs about `AchatesExec` and about emitted models. This library is off the
executable path (D7): `lake build` builds `AchatesExec` only; `make proofs`
builds this library. Import this module for specifications, `jstep`,
`java_bv`, `java_bv_decide`, `achates_tv`, and the locked theorem/witness commands.
Checks live in separate modules picked up by the lakefile's glob.
-/
