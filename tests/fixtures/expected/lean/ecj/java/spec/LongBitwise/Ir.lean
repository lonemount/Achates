import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongBitwise#and(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongBitwise#andInt(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.load (.local "a")) (.conv "i2l" (.load (.local "b"))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongBitwise#andNot(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.load (.local "a")) (.binop "lxor" (.load (.local "b")) (.const .J "-1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongBitwise#maskHigh32(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.load (.local "a")) (.const .J "-4294967296"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongBitwise#maskLow32(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.load (.local "a")) (.const .J "4294967295"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongBitwise#mixed(JJJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lor" (.binop "land" (.load (.local "a")) (.load (.local "b"))) (.binop "lxor" (.binop "land" (.binop "lxor" (.load (.local "a")) (.const .J "-1")) (.load (.local "c"))) (.binop "lor" (.load (.local "b")) (.load (.local "c")))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongBitwise#not(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lxor" (.load (.local "a")) (.const .J "-1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongBitwise#or(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lor" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongBitwise#orInt(IJ)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lor" (.conv "i2l" (.load (.local "a"))) (.load (.local "b")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongBitwise#setSign(J)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lor" (.load (.local "a")) (.const .J "-9223372036854775808"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongBitwise#xor(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lxor" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongBitwise#xorInt(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lxor" (.load (.local "a")) (.conv "i2l" (.load (.local "b"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1c69f0924512db05bb298b94cab58903b025d7c33b1a5cde6591afe9b3696f0b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LongBitwise#and(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongBitwise#andInt(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongBitwise#andNot(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongBitwise#maskHigh32(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongBitwise#maskLow32(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongBitwise#mixed(JJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongBitwise#not(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongBitwise#or(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongBitwise#orInt(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongBitwise#setSign(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongBitwise#xor(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongBitwise#xorInt(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
