import AchatesExec.Sem
open Sem Sem.Ir

/-!
F1, the statement's side (review of M12-T3, round 1). This module must NOT elaborate: `run.sh` requires
Lean to fail, and every error to lie between the lines `-- BEGIN noEntry` and `-- END noEntry`.

`spec.StaticTableScalar#b()B` (golden `tests/fixtures/expected/ir/javac/java/spec/StaticTableScalar.ir.json`)
is ACCEPTED with `assumes = [clinit_ok, extracted_constants, no_stack_overflow, no_oom]`; on the JVM
`b()` returns −100. On the branch `Sem.read … .extractedConstants` is `False` on every entry
(`Sem.constantsAgree` asks `∃ v, evalConst doc .B "-100" = some v`, and `Sem.evalConst` has no `B` arm),
so `Sem.tv` holds for a model that returns 7: a `Sem.tv` a model satisfies while the JVM's behavior
differs (design note section 5's reading: "a scalar equal to `value`"; ir-spec 2.7's `B` range). A
repaired reading makes `noEntry` false, so its proof fails, and nothing else in this module does.
`native_decide` is used only for the first conjunct, which `decide` does not close on the branch (F3).
-/

namespace ReviewM12T3.F1V

def bM : Method := {
  id := "spec.StaticTableScalar#b()B"
  ret := ⟨.B, false, false⟩
  locals := [⟨"t1", .I⟩]
  body := [.assign "t1" (.load (.static "spec.StaticTableScalar" "B" .B)),
           .ret (some (.conv "toByte" (.load (.local "t1"))))] }

def doc : Doc := {
  methods := [.lifted bM]
  constants := [.scalar "spec.StaticTableScalar" "B" .B "-100"] }

theorem readsB : reads doc "spec.StaticTableScalar#b()B" = [⟨"spec.StaticTableScalar", "B", .B⟩] := by
  decide +kernel

-- BEGIN noEntry
theorem noEntry (e : Entry) : ¬ read doc "spec.StaticTableScalar#b()B" .extractedConstants e := by
  intro h
  have h1 := h (.scalar "spec.StaticTableScalar" "B" .B "-100") (by simp [doc])
  simp only [readsB] at h1
  have h2 := (h1 (by simp)).2
  simp [evalConst] at h2
-- END noEntry

/-- The JVM returns −100; this model returns 7. -/
def wrong : JResult JByte := .ok 7

theorem wrongTv : Sem.tv doc "spec.StaticTableScalar#b()B" wrong []
    [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  refine ⟨by native_decide, ?_⟩
  intro e hA _ _
  exact absurd (hA .extractedConstants (by simp)) (noEntry e)

end ReviewM12T3.F1V
