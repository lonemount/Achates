import AchatesExec.Sem
open Sem Sem.Ir

/-!
F1's and F3's repairs (review of M12-T3, round 2), on `F1Vacuous.lean`'s term: the golden's
`spec.StaticTableScalar#b()B` over the record `{"class":"spec.StaticTableScalar","name":"B","type":"B",
"value":"-100"}`. Note section 5, `extracted_constants`: "a scalar equal to `value`"; section 7: "The first
conjunct, decidable data … `achates_tv` closes it by `decide`". Here the first conjunct of `Sem.tv` closes by
`decide`, and the word reads `True` on the JVM's entry (the slot holds the byte −100), so `F1Vacuous`'s
vacuity is gone by a proof, not only by `noEntry` failing. Then ir-spec 2.7's and 3.2's canonical decimal and
2.2's class-name rule on the boundary strings of the new readings (`Sem.decimal`, `Sem.className`), where a
digit, a sign or a segment could slip. Every `#guard` must hold and every proof close; the file must print
nothing.
-/

namespace ReviewM12T3.R2Word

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

def e0 : Entry := { statics := [(⟨"spec.StaticTableScalar", "B", .B⟩, .byte (BitVec.ofInt 8 (-100)))] }

theorem firstConjunct : sigOk doc "spec.StaticTableScalar#b()B" []
    [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] (sigOfFn (JResult JByte)) = true := by
  decide

theorem wordOnJvmEntry : read doc "spec.StaticTableScalar#b()B" .extractedConstants e0 := by
  intro c hc
  simp [doc] at hc
  subst hc
  simp only [readsB]
  intro _
  exact ⟨by decide, .byte (BitVec.ofInt 8 (-100)), by decide, by decide⟩

-- The other carriers at their range ends (ir-spec 2.7), and one past.
#guard evalConst {} .Z "1" == some (.bool true) && evalConst {} .Z "2" == none
#guard evalConst {} .B "-128" == some (.byte (BitVec.ofInt 8 (-128))) && evalConst {} .B "128" == none
#guard evalConst {} .S "-32768" == some (.short (BitVec.ofInt 16 (-32768))) && evalConst {} .S "32768" == none
#guard evalConst {} .C "65535" == some (.char (BitVec.ofInt 16 65535)) && evalConst {} .C "-1" == none
#guard evalConst {} .J "-9223372036854775808" == some (.long (BitVec.ofInt 64 (-9223372036854775808)))
-- Canonical decimal only (3.2): no sign "+", no "-0", no leading zero, no separator or non-ASCII digit.
#guard decimal "0" == some 0 && decimal "-7" == some (-7) && decimal "10" == some 10
#guard ["", "-", "+1", "-0", "00", "01", "1_000", "1 ", "１", "٣", "0x1"].all (decimal · == none)
example : decimal "-2147483648" = some (-2147483648) := by decide
-- The class-name rule (2.2, ownership 3): ASCII segments, none empty, none starting with a digit.
#guard ["p.A", "a.b$C_1", "_", "$"].all className
#guard ["", ".", "p.", ".A", "p..A", "p.1A", "u.Hö", "p/A", "p.A-B"].all (! className ·)

end ReviewM12T3.R2Word
