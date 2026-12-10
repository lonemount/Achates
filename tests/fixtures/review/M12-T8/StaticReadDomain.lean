import AchatesExec.Sem
namespace StaticReadDomain
open Sem Sem.Ir
-- Java: static int f(int b) { return b == 0 ? 0 : Table.T; }
-- Table declares static final int T; static { T = 1; }, with no ConstantValue.
-- Table has not initialized at entry to f(0), so its prepared slot is 0.
-- This execution never reads T: extracted_constants is vacuous in promise
-- assumptions section 2, but not in Sem.constantsAgree.
def doc : Doc := {
  methods := [.lifted {
    id := "review.StaticRead#f(I)I", params := [{name := "b", ty := .I}],
    ret := {ty := .I}, locals := [{name := "x", ty := .I}],
    body := [.ite (.cmp "icmpeq" (.load (.local "b")) (.const .I "0"))
      [.ret (some (.const .I "0"))]
      [.assign "x" (.load (.static "review.Table" "T" .I)),
       .ret (some (.load (.local "x")))]] }]
  constants := [.scalar "review.Table" "T" .I "1"] }
def entry : Entry := {
  args := [.int 0], statics := [(⟨"review.Table", "T", .I⟩, .int 0)] }
#eval (reads doc "review.StaticRead#f(I)I").map (·.name)
#eval run doc "review.StaticRead#f(I)I" entry.args entry.heap entry.statics
-- Instantiating constantsAgree at this constant requires the slot value 1,
-- although the physically supplied slot is 0 and is never executed.
example : ¬ constantsAgree doc "review.StaticRead#f(I)I" entry := by
  intro h
  have h := h (.scalar "review.Table" "T" .I "1") (by simp [doc])
  have hr : (⟨"review.Table", "T", .I⟩ : FieldKey) ∈ reads doc "review.StaticRead#f(I)I" := by
    change _ ∈ [_]
    exact List.mem_cons_self
  have h := h hr
  simp [entry, lookup, evalConst, literal, decimal, decimalMagnitude,
    decimalMagnitude.go] at h
end StaticReadDomain
