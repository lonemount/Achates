import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#addBig(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "100000"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cFive()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "5")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cFolded()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-2147483648")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cFour()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "4")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cHex()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-889275714")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cMax()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "2147483647")))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cMin()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-2147483648")))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cMinus1()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-1")))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cMinus128()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-128")))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cMinus129()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-129")))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cMinus2()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-2")))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cMinus32768()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-32768")))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cMinus32769()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-32769")))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cOne()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "1")))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cPlus127()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "127")))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cPlus128()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "128")))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cPlus32767()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "32767")))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cPlus32768()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "32768")))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cPlus65536()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "65536")))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cSix()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "6")))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cThree()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "3")))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cTwo()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "2")))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#cZero()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "0")))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#mulMinusOne(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "x")) (.const .I "-1"))))], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#subSmall(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "x")) (.const .I "6"))))], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstIntKt#xorMin(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "x")) (.const .I "-2147483648"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "9cc741a93643182cc9e8ec6f84b26e0c59592aa4a499594516d038467b167e5b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ConstIntKt#addBig(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cFive()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cFolded()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cFour()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cHex()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cMax()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cMin()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cMinus1()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cMinus128()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cMinus129()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cMinus2()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cMinus32768()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cMinus32769()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cOne()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cPlus127()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cPlus128()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cPlus32767()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cPlus32768()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cPlus65536()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cSix()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cThree()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cTwo()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#cZero()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#mulMinusOne(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#subSmall(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstIntKt#xorMin(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
