import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#addBig(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.load (.local "x")) (.const .J "4294967296"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#addOne(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.load (.local "x")) (.const .J "1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#cFive()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "5")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#cHex()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "-3819410108451629448")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#cIntMaxPlus1()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "2147483648")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#cMax()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "9223372036854775807")))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#cMin()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "-9223372036854775808")))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#cMinus1()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "-1")))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#cOne()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "1")))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#cPow32()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "4294967296")))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#cShifted()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "1099511627776")))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#cTwo()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "2")))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#cWidenedInt()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "7")))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#cZero()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "0")))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#mulMinusOne(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.load (.local "x")) (.const .J "-1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLongKt#xorMin(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lxor" (.load (.local "x")) (.const .J "-9223372036854775808"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2dac9cc3abdd2711105c0bf7bf2d3193ed4dd10465c29842109dafe2790f3271"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ConstLongKt#addBig(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#addOne(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#cFive()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#cHex()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#cIntMaxPlus1()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#cMax()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#cMin()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#cMinus1()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#cOne()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#cPow32()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#cShifted()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#cTwo()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#cWidenedInt()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#cZero()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#mulMinusOne(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLongKt#xorMin(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
