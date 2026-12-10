import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfZeroKt#classify(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false)] []), (.ite (.cmp "icmpne" (.load (.local "x")) (.const .I "0")) [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "2")) false)] []), (.ite (.cmp "icmplt" (.load (.local "x")) (.const .I "0")) [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "4")) false)] []), (.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "8")) false)] []), (.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "0")) [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "16")) false)] []), (.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "32")) false)] []), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfZeroKt#elseArm(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "r" (.const .I "6") false)] [(.assign "r" (.const .I "5") false)]), (.ret (some (.binop "iadd" (.load (.local "r")) (.load (.local "x")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfZeroKt#eqZero(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.load (.local "x")) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfZeroKt#geZero(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.load (.local "x")) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfZeroKt#gtZero(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfZeroKt#leZero(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfZeroKt#ltZero(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfZeroKt#modTest(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "2")), (.ite (.cmp "icmpeq" (.binop "irem" (.load (.local "x")) (.const .I "2")) (.const .I "0")) [(.ret (some (.const .I "1")))] []), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpge" (.binop "irem" (.load (.local "x")) (.const .I "2")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "-1")))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfZeroKt#neZero(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfZeroKt#signum3(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "0")) [(.ret (some (.const .I "1")))] []), (.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "-1")))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IfZeroKt#zeroOfExpr(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.binop "isub" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "7b8b6ff3011f611336b85693d50b9dfeabdfde85e8f039eaa441c7e130293b0f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.IfZeroKt#classify(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfZeroKt#elseArm(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfZeroKt#eqZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfZeroKt#geZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfZeroKt#gtZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfZeroKt#leZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfZeroKt#ltZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfZeroKt#modTest(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfZeroKt#neZero(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfZeroKt#signum3(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IfZeroKt#zeroOfExpr(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
