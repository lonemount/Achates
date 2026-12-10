import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongInt#addIntToLong(JI)J", params := [{ name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.assign "l" (.binop "ladd" (.load (.local "l")) (.conv "i2l" (.load (.local "i")))) false), (.ret (some (.load (.local "l"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongInt#addLongToInt(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "i" (.conv "l2i" (.binop "ladd" (.conv "i2l" (.load (.local "i"))) (.load (.local "l")))) false), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongInt#andLong(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "i" (.conv "l2i" (.binop "land" (.conv "i2l" (.load (.local "i"))) (.load (.local "l")))) false), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongInt#chain(IJI)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "i" (.conv "l2i" (.binop "ladd" (.conv "i2l" (.load (.local "i"))) (.binop "ladd" (.load (.local "l")) (.conv "i2l" (.load (.local "j")))))) false), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongInt#divByLong(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "l"))), (.assign "i" (.conv "l2i" (.binop "ldiv" (.conv "i2l" (.load (.local "i"))) (.load (.local "l")))) false), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J", params := [{ name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.assign "l" (.binop "ladd" (.load (.local "l")) (.conv "i2l" (.binop "imul" (.load (.local "a")) (.load (.local "b"))))) false), (.ret (some (.load (.local "l"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongInt#longMulInt(JI)J", params := [{ name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.assign "l" (.binop "lmul" (.load (.local "l")) (.conv "i2l" (.load (.local "i")))) false), (.ret (some (.load (.local "l"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongInt#longXorInt(JI)J", params := [{ name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.assign "l" (.binop "lxor" (.load (.local "l")) (.conv "i2l" (.load (.local "i")))) false), (.ret (some (.load (.local "l"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongInt#mulByLong(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "i" (.conv "l2i" (.binop "lmul" (.conv "i2l" (.load (.local "i"))) (.load (.local "l")))) false), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongInt#orLong(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "i" (.conv "l2i" (.binop "lor" (.conv "i2l" (.load (.local "i"))) (.load (.local "l")))) false), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongInt#remByLong(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "l"))), (.assign "i" (.conv "l2i" (.binop "lrem" (.conv "i2l" (.load (.local "i"))) (.load (.local "l")))) false), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "i" (.conv "l2i" (.binop "lsub" (.conv "i2l" (.load (.local "i"))) (.load (.local "l")))) false), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongInt#xorLong(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "i" (.conv "l2i" (.binop "lxor" (.conv "i2l" (.load (.local "i"))) (.load (.local "l")))) false), (.ret (some (.load (.local "i"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "684511f0343a4b9373ad5fbba0ba6237ed98e03acc773d9600cf88e2597b9ae9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TrickyCompoundLongInt#addIntToLong(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongInt#addLongToInt(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongInt#andLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongInt#chain(IJI)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongInt#divByLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongInt#intOperandsWiden(JII)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongInt#longMulInt(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongInt#longXorInt(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongInt#mulByLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongInt#orLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongInt#remByLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongInt#subLongFromInt(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongInt#xorLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
