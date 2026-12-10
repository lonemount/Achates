import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemMinLongKt#minRemBy(J)J", params := [{ name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "lrem" (.const .J "-9223372036854775808") (.load (.local "b")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemMinLongKt#rem(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "lrem" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemMinLongKt#remByNegOne(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "-1")), (.ret (some (.binop "lrem" (.load (.local "a")) (.const .J "-1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "069f8a5a363277b7d766b9be7a95af15dc0672833ad9f177512b176cba32fd2e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitRemMinLongKt#minRemBy(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemMinLongKt#rem(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemMinLongKt#remByNegOne(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
