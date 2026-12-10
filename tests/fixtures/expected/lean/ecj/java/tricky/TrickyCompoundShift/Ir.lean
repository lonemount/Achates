import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShift#combo(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "ishl" (.load (.local "x")) (.load (.local "n"))) false), (.assign "x" (.binop "ishr" (.load (.local "x")) (.load (.local "n"))) false), (.assign "x" (.binop "iushr" (.load (.local "x")) (.load (.local "n"))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShift#oneShl(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.const .I "1") false), (.assign "x" (.binop "ishl" (.load (.local "x")) (.load (.local "n"))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShift#shlByLong(IJ)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "ishl" (.load (.local "x")) (.conv "l2i" (.load (.local "n")))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShift#shlConst(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "ishl" (.load (.local "x")) (.const .I "33")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShift#shlConstLong(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "lshl" (.load (.local "x")) (.const .I "65")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShift#shlLongByLong(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "lshl" (.load (.local "x")) (.conv "l2i" (.load (.local "n")))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShift#shrN(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "ishr" (.load (.local "x")) (.load (.local "n"))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShift#shrNLong(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "lshr" (.load (.local "x")) (.load (.local "n"))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShift#ushrByLong(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "lushr" (.load (.local "x")) (.conv "l2i" (.load (.local "n")))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShift#ushrN(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iushr" (.load (.local "x")) (.load (.local "n"))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundShift#ushrNLong(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "lushr" (.load (.local "x")) (.load (.local "n"))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3ab23fb2782adc7aac705c5411e1ec9fc0c104a86a95048ae7cdf1267eeb1f48"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TrickyCompoundShift#combo(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShift#oneShl(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShift#shlByLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShift#shlConst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShift#shlConstLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShift#shlLongByLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShift#shrN(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShift#shrNLong(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShift#ushrByLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShift#ushrN(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundShift#ushrNLong(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
