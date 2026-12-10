import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DivKept#byOrHigh(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.binop "lor" (.load (.local "y")) (.const .J "4294967296"))), (.ret (some (.binop "ldiv" (.load (.local "x")) (.binop "lor" (.load (.local "y")) (.const .J "4294967296")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DivKept#byShiftedHigh(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.binop "lshl" (.load (.local "y")) (.const .I "32"))), (.ret (some (.binop "ldiv" (.load (.local "x")) (.binop "lshl" (.load (.local "y")) (.const .I "32")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DivKept#byTwoPow32(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "4294967296")), (.ret (some (.binop "ldiv" (.load (.local "x")) (.const .J "4294967296"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DivKept#byWidenedHigh(IJ)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.binop "lshl" (.load (.local "y")) (.const .I "32"))), (.ret (some (.conv "l2i" (.binop "ldiv" (.conv "i2l" (.load (.local "x"))) (.binop "lshl" (.load (.local "y")) (.const .I "32"))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DivKept#chainDiv(JJI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.conv "i2l" (.load (.local "c")))), (.ret (some (.binop "ldiv" (.binop "ldiv" (.load (.local "a")) (.load (.local "b"))) (.conv "i2l" (.load (.local "c"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DivKept#deadAfterLive(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "q", ty := .I }, { name := "dead", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "q" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.checkDivisor (.load (.local "c"))), (.assign "dead" (.binop "idiv" (.load (.local "q")) (.load (.local "c"))) false), (.ret (some (.load (.local "q"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DivKept#remShiftedHigh(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.binop "lshl" (.load (.local "y")) (.const .I "32"))), (.ret (some (.binop "lrem" (.load (.local "x")) (.binop "lshl" (.load (.local "y")) (.const .I "32")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DivKept#remTwoPow32(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "4294967296")), (.ret (some (.binop "lrem" (.load (.local "x")) (.const .J "4294967296"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DivKept#sameTwice(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "iadd" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.binop "irem" (.load (.local "a")) (.load (.local "b"))))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DivKept#twoDead(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .I }, { name := "u", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "t" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.checkDivisor (.load (.local "c"))), (.assign "u" (.binop "irem" (.load (.local "a")) (.load (.local "c"))) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DivKept#unusedQuotient(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "t" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.DivKept#unusedRemainder(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .J }], body := [(.checkDivisor (.load (.local "b"))), (.assign "t" (.binop "lrem" (.load (.local "a")) (.load (.local "b"))) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9fea513c8c80a8b2459dd1937942b7f309aa870bcb352640e62c496a6e9e5064"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.DivKept#byOrHigh(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DivKept#byShiftedHigh(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DivKept#byTwoPow32(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DivKept#byWidenedHigh(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DivKept#chainDiv(JJI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DivKept#deadAfterLive(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DivKept#remShiftedHigh(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DivKept#remTwoPow32(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DivKept#sameTwice(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DivKept#twoDead(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DivKept#unusedQuotient(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.DivKept#unusedRemainder(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
