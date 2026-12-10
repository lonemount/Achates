import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#addBig(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.load (.local "x")) (.const .J "4294967296"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#addOne(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.load (.local "x")) (.const .J "1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#cFive()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "5")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#cHex()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "-3819410108451629448")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#cIntMaxPlus1()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "2147483648")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#cMax()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "9223372036854775807")))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#cMin()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "-9223372036854775808")))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#cMinus1()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "-1")))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#cOne()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "1")))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#cPow32()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "4294967296")))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#cShifted()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "1099511627776")))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#cTwo()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "2")))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#cWidenedInt()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "7")))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#cZero()J", params := [], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .J "0")))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#mulMinusOne(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.load (.local "x")) (.const .J "-1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConstLong#xorMin(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lxor" (.load (.local "x")) (.const .J "-9223372036854775808"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "834f1796f73a797f158b1023a7359665541d73268ad60271dde272692aa083e3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ConstLong#addBig(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#addOne(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#cFive()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#cHex()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#cIntMaxPlus1()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#cMax()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#cMin()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#cMinus1()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#cOne()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#cPow32()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#cShifted()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#cTwo()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#cWidenedInt()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#cZero()J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#mulMinusOne(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConstLong#xorMin(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
