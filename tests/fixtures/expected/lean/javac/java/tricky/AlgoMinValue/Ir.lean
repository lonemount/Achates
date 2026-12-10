import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#absInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#abs(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#absIsNegative(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#abs(I)I" [(.load (.local "x"))] none)), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#absIsNegativeLong(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#abs(J)J" [(.load (.local "x"))] none)), (.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "t1")) (.const .J "0")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#absLong(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Math#abs(J)J" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#absManual(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.load (.local "x")) false)] [(.assign "s0" (.unop "ineg" (.load (.local "x"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#div(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "y"))), (.ret (some (.binop "idiv" (.load (.local "x")) (.load (.local "y")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#divLong(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "y"))), (.ret (some (.binop "ldiv" (.load (.local "x")) (.load (.local "y")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#divMinusOne(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "-1")), (.ret (some (.binop "idiv" (.load (.local "x")) (.const .I "-1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#divMinusOneLong(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .J "-1")), (.ret (some (.binop "ldiv" (.load (.local "x")) (.const .J "-1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#divRemCheck(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "y"))), (.checkDivisor (.load (.local "y"))), (.ret (some (.binop "iadd" (.binop "imul" (.binop "idiv" (.load (.local "x")) (.load (.local "y"))) (.load (.local "y"))) (.binop "irem" (.load (.local "x")) (.load (.local "y"))))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#negInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.unop "ineg" (.load (.local "x")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#negLong(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.unop "lneg" (.load (.local "x")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#negNegSame(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.unop "ineg" (.unop "ineg" (.load (.local "x")))) (.load (.local "x"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#rem(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "y"))), (.ret (some (.binop "irem" (.load (.local "x")) (.load (.local "y")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#remLong(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "y"))), (.ret (some (.binop "lrem" (.load (.local "x")) (.load (.local "y")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#shl(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#shlByLong(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.conv "l2i" (.load (.local "n"))))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#shlLong(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#shlWide(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.const .I "32"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#shr(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#shrLong(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#ushr(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#ushrLong(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.AlgoMinValue#ushrWide(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.const .I "64"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "f4c986ca96e77803ef247b17d9439bc5f59ba7279b58fcd456b63ca8d60f66f2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.AlgoMinValue#absInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#absIsNegative(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#absIsNegativeLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#absLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#absManual(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#div(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#divLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#divMinusOne(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#divMinusOneLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#divRemCheck(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#negInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#negLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#negNegSame(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#rem(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#remLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#shl(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#shlByLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#shlLong(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#shlWide(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#shr(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#shrLong(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#ushr(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#ushrLong(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.AlgoMinValue#ushrWide(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
