import AchatesExec.Sem

namespace SemTest.Constants
open Sem Sem.Ir

-- IR §2.7: descriptor ranges are checked before constructing their exact carriers.
example : evalConst {} .Z "0" = some (.bool false) := by decide
example : evalConst {} .Z "1" = some (.bool true) := by decide
example : evalConst {} .B "-128" = some (.byte 128) := by decide
example : evalConst {} .B "127" = some (.byte 127) := by decide
example : evalConst {} .S "-32768" = some (.short 32768) := by decide
example : evalConst {} .S "32767" = some (.short 32767) := by decide
example : evalConst {} .C "0" = some (.char 0) := by decide
example : evalConst {} .C "65535" = some (.char 65535) := by decide
-- The same narrow carriers are not const expression descriptors (IR §3.2, V-CONST-1).
example : ([Ty.Z, .B, .S, .C].all (fun t => (evalE {} {} (.const t "1")).isNone)) = true := by decide
example : ([(Ty.Z, "-1"), (.Z, "2"), (.B, "-129"), (.B, "128"), (.S, "-32769"),
    (.S, "32768"), (.C, "-1"), (.C, "65536"), (.B, "-0"), (.S, "01"), (.C, "+1")].all
    (fun (t, s) => (evalConst {} t s).isNone)) = true := by decide

private def scalarM : Method := {
  id := "p.A#b()B", ret := ⟨.B, false, false⟩, locals := [⟨"v", .I⟩]
  body := [.assign "v" (.load (.static "p.A" "B" .B)),
    .ret (some (.conv "toByte" (.load (.local "v"))))] }
private def scalarDoc : Doc := {
  methods := [.lifted scalarM], constants := [.scalar "p.A" "B" .B "-100"] }
private def scalarEntry : Entry := ⟨[], {}, [(⟨"p.A", "B", .B⟩, .byte 156)]⟩

-- The word holds on the actual descriptor-valued JVM slot; it is no empty domain.
example : read scalarDoc scalarM.id .extractedConstants scalarEntry := by
  intro c hc
  have same : c = Constant.scalar "p.A" "B" .B "-100" := by simpa [scalarDoc] using hc
  subst c
  dsimp only
  intro _
  exact ⟨by decide, .byte 156, by decide, rfl⟩
example : ((constantSlots scalarDoc).run {}).map Prod.fst = some scalarEntry.statics := by decide

private def node : ConstantArray := ⟨0, .arr .B, [.scalar "-100"]⟩
private def arrayM : Method := {
  id := "p.A#at()I", ret := ⟨.I, false, false⟩, locals := [⟨"a", .arr .B⟩, ⟨"v", .I⟩]
  body := [.assign "a" (.load (.static "p.A" "TABLE" (.arr .B))),
    .assign "v" (.load (.elem (.local "a") (.const .I "0"))), .ret (some (.load (.local "v")))] }
private def arrayDoc : Doc := {
  methods := [.lifted arrayM], constants := [.array "p.A" "TABLE" (.arr .B) 0 [node]] }
private def arrayEntry : Entry := ⟨[], ⟨1, [(0, .arr .B (.b ⟨[156], by decide⟩))]⟩,
  [(⟨"p.A", "TABLE", .arr .B⟩, .ref (some 0))]⟩

example : read arrayDoc arrayM.id .extractedConstants arrayEntry := by
  intro c hc
  have same : c = Constant.array "p.A" "TABLE" (.arr .B) 0 [node] := by simpa [arrayDoc] using hc
  subst c
  dsimp only
  intro _
  refine ⟨by decide, 0, rfl, ?_⟩
  refine ⟨node, by simp, rfl, rfl, .B, .b ⟨[156], by decide⟩, rfl, rfl, rfl, rfl, ?_⟩
  intro i x hx
  cases i with
  | zero =>
    have eq : x = ConstantElem.scalar "-100" := by simpa [node] using hx.symm
    subst x
    exact ⟨.byte 156, by decide, rfl⟩
  | succ i => simp [node] at hx

#guard ((constantSlots arrayDoc).run {}).map (fun (slots, h) => (slots, h.objs)) ==
  some (arrayEntry.statics, arrayEntry.heap.objs)
private def noArgs : String := "{\"v\":\"achates-value/0.1\",\"args\":[]}"
#guard (entry scalarDoc scalarM.id [] noArgs).toOption == some (Bridge.encodeOutcome (.ok (some (.byte 156)) []))
#guard (entry arrayDoc arrayM.id [] noArgs).toOption == some (Bridge.encodeOutcome (.ok (some (.int (BitVec.ofInt 32 (-100)))) []))

end SemTest.Constants
