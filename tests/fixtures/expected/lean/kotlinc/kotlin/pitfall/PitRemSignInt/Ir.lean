import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemSignIntKt#divRemIdentity(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "iadd" (.binop "imul" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.load (.local "b"))) (.binop "irem" (.load (.local "a")) (.load (.local "b"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemSignIntKt#floorMod(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "irem" (.binop "iadd" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) (.load (.local "b"))) (.load (.local "b")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemSignIntKt#rem(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "irem" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemSignIntKt#remByNegThree(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "-3")), (.ret (some (.binop "irem" (.load (.local "a")) (.const .I "-3"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemSignIntKt#remByThree(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "3")), (.ret (some (.binop "irem" (.load (.local "a")) (.const .I "3"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemSignIntKt#remNegSevenBy(I)I", params := [{ name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "irem" (.const .I "-7") (.load (.local "b")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitRemSignIntKt#remSevenBy(I)I", params := [{ name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "irem" (.const .I "7") (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5a25efc84801546d6ab111cc38174b0ee4407fe92fec8c9ec8460b43f9676105"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitRemSignIntKt#divRemIdentity(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemSignIntKt#floorMod(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemSignIntKt#rem(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemSignIntKt#remByNegThree(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemSignIntKt#remByThree(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemSignIntKt#remNegSevenBy(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitRemSignIntKt#remSevenBy(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
