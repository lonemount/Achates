import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShiftKt#combo(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "ishl" (.load (.local "r")) (.load (.local "n"))) false), (.assign "r" (.binop "ishr" (.load (.local "r")) (.load (.local "n"))) false), (.assign "r" (.binop "iushr" (.load (.local "r")) (.load (.local "n"))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShiftKt#oneShl(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.const .I "1") false), (.assign "x" (.binop "ishl" (.load (.local "x")) (.load (.local "n"))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShiftKt#shlByLong(IJ)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "ishl" (.load (.local "r")) (.conv "l2i" (.load (.local "n")))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShiftKt#shlConst(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "ishl" (.load (.local "r")) (.const .I "33")) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShiftKt#shlConstLong(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "lshl" (.load (.local "r")) (.const .I "65")) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "lshl" (.load (.local "r")) (.conv "l2i" (.load (.local "n")))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShiftKt#shrN(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "ishr" (.load (.local "r")) (.load (.local "n"))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShiftKt#shrNLong(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "lshr" (.load (.local "r")) (.load (.local "n"))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "lushr" (.load (.local "r")) (.conv "l2i" (.load (.local "n")))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShiftKt#ushrN(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "iushr" (.load (.local "r")) (.load (.local "n"))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShiftKt#ushrNLong(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "lushr" (.load (.local "r")) (.load (.local "n"))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "cefd94e043cd2fae9fe96ecc4c2e7172b24675c812cdcc3d1df89fadc56cad95"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TrickyCompoundShiftKt#combo(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShiftKt#oneShl(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShiftKt#shlByLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShiftKt#shlConst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShiftKt#shlConstLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShiftKt#shlLongByLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShiftKt#shrN(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShiftKt#shrNLong(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShiftKt#ushrByLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShiftKt#ushrN(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShiftKt#ushrNLong(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
