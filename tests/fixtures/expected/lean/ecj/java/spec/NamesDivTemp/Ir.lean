import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDivTemp#laterLocal(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "q1", ty := .I }, { name := "q2", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "r" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.assign "q1" (.binop "isub" (.load (.local "a")) (.load (.local "b"))) false), (.assign "q2" (.binop "imul" (.load (.local "q1")) (.const .I "2")) false), (.ret (some (.binop "iadd" (.load (.local "r")) (.load (.local "q2")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDivTemp#localQ(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "q1", ty := .I }, { name := "r1", ty := .I }], body := [(.assign "q1" (.binop "iadd" (.load (.local "a")) (.const .I "1")) false), (.assign "r1" (.binop "isub" (.load (.local "b")) (.const .I "1")) false), (.checkDivisor (.load (.local "r1"))), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "iadd" (.binop "idiv" (.load (.local "q1")) (.load (.local "r1"))) (.binop "idiv" (.load (.local "a")) (.load (.local "b"))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDivTemp#longQ(JJ)J", params := [{ name := "q1", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "r1", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "r1"))), (.checkDivisor (.load (.local "r1"))), (.ret (some (.binop "ladd" (.binop "ldiv" (.load (.local "q1")) (.load (.local "r1"))) (.binop "lrem" (.load (.local "q1")) (.load (.local "r1"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDivTemp#mixed(IIII)I", params := [{ name := "q1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "r1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "isub" (.binop "iadd" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.binop "imul" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) (.load (.local "q1")))) (.load (.local "r1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDivTemp#nested(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "c"))), (.ret (some (.binop "idiv" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.load (.local "c")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDivTemp#quotQ1(II)I", params := [{ name := "q1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "r1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "r1"))), (.ret (some (.binop "idiv" (.load (.local "q1")) (.load (.local "r1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDivTemp#remNested(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "c"))), (.checkDivisor (.load (.local "c"))), (.checkDivisor (.binop "irem" (.load (.local "b")) (.load (.local "c")))), (.ret (some (.binop "iadd" (.binop "irem" (.binop "irem" (.load (.local "a")) (.load (.local "b"))) (.load (.local "c"))) (.binop "idiv" (.load (.local "a")) (.binop "irem" (.load (.local "b")) (.load (.local "c")))))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDivTemp#remR1(II)I", params := [{ name := "r1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "r1"))), (.ret (some (.binop "irem" (.load (.local "a")) (.load (.local "r1")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDivTemp#sameTwice(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "b"))), (.ret (some (.binop "iadd" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.binop "idiv" (.load (.local "a")) (.load (.local "b"))))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDivTemp#skipsTaken(IIIII)I", params := [{ name := "q1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "q2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "q3", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "isub" (.binop "isub" (.binop "isub" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.load (.local "q1"))) (.load (.local "q2"))) (.load (.local "q3")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesDivTemp#twoDivs(IIII)I", params := [{ name := "q1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "q2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.checkDivisor (.load (.local "q1"))), (.ret (some (.binop "iadd" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.binop "idiv" (.load (.local "q2")) (.load (.local "q1"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "6b48ac7a4c17bc42eda0d8164d4b1e84d29a12cb3c951365607a4450a15cee63"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesDivTemp#laterLocal(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDivTemp#localQ(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDivTemp#longQ(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDivTemp#mixed(IIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDivTemp#nested(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDivTemp#quotQ1(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDivTemp#remNested(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDivTemp#remR1(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDivTemp#sameTwice(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDivTemp#skipsTaken(IIIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesDivTemp#twoDivs(IIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
