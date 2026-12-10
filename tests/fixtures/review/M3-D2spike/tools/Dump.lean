import Lean
import AchatesProof.Compare
import AchatesProof.Runtime
import AchatesProof.Fixpoint
import AchatesProof.Result
import AchatesProof.Bridge
import AchatesProof.Array
import AchatesProof.Field
import AchatesProof.Exn
import AchatesProof.Jdk

/-!
Review M3-D2spike: a pin of the statements and of the assumptions of `AchatesProof`.

Prints, one per line and sorted: `stmt <theorem> : <statement>` for every theorem of the `AchatesProof` modules above (`Array`, the
arrays and narrow types of M3-T2, since that review; `Field` and `Exn`, the fields and the exceptions of M4-T1e, since that review;
`Jdk`, the range and length theorems of the JDK models of M5-T2b, since that review step)
(the `_simp_<n>_<m>` and `_proof_<n>` lemmas Lean makes are left out: their names follow the proofs), and `axioms <constant> : [..]` for
every theorem of those modules, for every constant directly under `Java` and, since M5-T2b, for every constant directly in one of the
namespaces `Jdk.<Class>` (the 29 JDK models: `collectAxioms`; since M6-T2b's reviewer step the 43, `Jdk.Kotlin`'s seven included, 546
lists: each of the 14 new models and its `_def` on `[]` or `[propext]`). `AchatesProof.Unsigned` (M6-T2b) is not imported here: its
statements are round 1's to read, and a pin follows an approval. `run.sh` requires every line
of `expected/statements.txt` and of `expected/axioms.txt` in the output: a statement that changes or disappears, or a
theorem that comes to rest on an assumption it did not use, fails here; a new theorem or a new operation adds lines and
passes (the author's `dump_statements.lean` compares two runs; this one pins the run that was reviewed).
-/

open Lean Meta

#eval show MetaM Unit from do
  let env ← getEnv
  let mut out : Array String := #[]
  for (n, ci) in env.constants.fold (init := #[]) (fun acc n ci => acc.push (n, ci)) do
    -- a name Lean made (`_simp_<n>_<m>`, `_proof_<n>`) follows the proof's text and is not pinned
    let made := n.components.any (fun c => c.toString.startsWith "_")
    let isProof := (`AchatesProof).isPrefixOf n && !made && ci matches .thmInfo _
    let isJava := match n with
      | .str (.str .anonymous "Java") _ => true
      | .str (.str (.str .anonymous "Jdk") _) _ => true
      | _ => false
    if isProof then
      let s := (← ppExpr ci.type).pretty (width := 100000)
      -- one line: newlines become spaces and runs of spaces one space (a `do` block prints on several lines)
      let mut s := s.replace "\n" " "
      for _ in [0:12] do s := s.replace "  " " "
      out := out.push s!"stmt {n} : {s}"
    if isProof || isJava then
      let axs ← collectAxioms n
      out := out.push s!"axioms {n} : {(axs.qsort Name.lt).toList}"
  for l in out.qsort (· < ·) do IO.println l
