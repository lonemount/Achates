import AchatesExec.Sem
namespace NormalizedStaticEntry
open Sem Sem.Ir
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

-- The new first-link entry uses the extracted value in the unread slot.
def normalized : Entry := {entry with statics := [(⟨"review.Table", "T", .I⟩, .int 1)]}
#eval run doc "review.StaticRead#f(I)I" entry.args entry.heap entry.statics
#eval run doc "review.StaticRead#f(I)I" normalized.args normalized.heap normalized.statics
example : constantsAgree doc "review.StaticRead#f(I)I" normalized := by
  intro c hc
  simp only [doc, List.mem_cons, List.not_mem_nil, or_false] at hc
  subst c
  dsimp only
  intro _
  constructor
  · decide
  · exact ⟨.int 1, by decide, by decide⟩
end NormalizedStaticEntry
