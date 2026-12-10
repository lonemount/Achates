import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivision#dropByConstant(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.checkDivisor (.const .I "0")), (.assign "x" (.binop "idiv" (.load (.local "a")) (.const .I "0")) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivision#dropDivisionInExpression(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "x" (.binop "imul" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) false), (.ret (some (.binop "iadd" (.load (.local "a")) (.load (.local "x")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivision#dropLocal(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "unused", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "unused" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivision#dropLocalLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "unused", ty := .J }], body := [(.checkDivisor (.load (.local "b"))), (.assign "unused" (.binop "ldiv" (.load (.local "a")) (.load (.local "b"))) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivision#dropRem(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "unused", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "unused" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) false), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivision#dropRemLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "unused", ty := .J }], body := [(.checkDivisor (.load (.local "b"))), (.assign "unused" (.binop "lrem" (.load (.local "a")) (.load (.local "b"))) false), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivision#dropThenUse(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "x" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDropDivision#dropTwice(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "y", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "x" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.checkDivisor (.load (.local "c"))), (.assign "y" (.binop "irem" (.load (.local "a")) (.load (.local "c"))) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0f8f6a39caf5515cdab28fe32811b4ff9c9073ff8388e0bec299839c34000958"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesDropDivision#dropByConstant(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDropDivision#dropDivisionInExpression(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDropDivision#dropLocal(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDropDivision#dropLocalLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDropDivision#dropRem(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDropDivision#dropRemLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDropDivision#dropThenUse(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDropDivision#dropTwice(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
