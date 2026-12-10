import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeParams#allTypes(IIIIII)I", params := [{ name := "JByte", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "JShort", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "JChar", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "JBool", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "Unit", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "JExn", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.binop "iadd" (.binop "isub" (.binop "iadd" (.load (.local "JByte")) (.binop "imul" (.const .I "3") (.load (.local "JShort")))) (.binop "ishl" (.load (.local "JChar")) (.const .I "2"))) (.binop "ixor" (.load (.local "JBool")) (.load (.local "Unit")))) (.load (.local "JExn")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeParams#divJava(II)I", params := [{ name := "Java", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "JInt", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "JInt"))), (.ret (some (.binop "idiv" (.load (.local "Java")) (.load (.local "JInt")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeParams#divLong(JJ)J", params := [{ name := "JLong", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "JResult", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "JResult"))), (.ret (some (.binop "ldiv" (.load (.local "JLong")) (.load (.local "JResult")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeParams#localDivision(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "Java", ty := .I }, { name := "JInt", ty := .I }], body := [(.assign "Java" (.binop "iadd" (.load (.local "a")) (.const .I "1")) false), (.assign "JInt" (.binop "isub" (.load (.local "b")) (.const .I "1")) false), (.checkDivisor (.load (.local "JInt"))), (.ret (some (.binop "idiv" (.load (.local "Java")) (.load (.local "JInt")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeParams#localsJava(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "Java", ty := .J }, { name := "Bridge", ty := .J }], body := [(.assign "Java" (.binop "lmul" (.load (.local "a")) (.const .J "31")) false), (.assign "Bridge" (.binop "lsub" (.load (.local "Java")) (.load (.local "b"))) false), (.ret (some (.binop "lxor" (.load (.local "Java")) (.load (.local "Bridge")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeParams#remBridge(II)I", params := [{ name := "Bridge", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "Bool", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "Bool"))), (.ret (some (.binop "irem" (.load (.local "Bridge")) (.load (.local "Bool")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeParams#remLong(JJ)J", params := [{ name := "Unit", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "JExn", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "JExn"))), (.ret (some (.binop "lrem" (.load (.local "Unit")) (.load (.local "JExn")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesRuntimeParams#widen(II)I", params := [{ name := "Bool", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "JResult", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "lmul" (.conv "i2l" (.load (.local "Bool"))) (.conv "i2l" (.load (.local "JResult")))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "28b1353efa90f770c6396500c56896282ae5dd1527a7afb5a5e46151bac809ca"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesRuntimeParams#allTypes(IIIIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesRuntimeParams#divJava(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesRuntimeParams#divLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesRuntimeParams#localDivision(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesRuntimeParams#localsJava(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesRuntimeParams#remBridge(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesRuntimeParams#remLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesRuntimeParams#widen(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
