import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J", params := [{ name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }], body := [(.assign "r" (.load (.local "l")) false), (.assign "r" (.binop "ladd" (.load (.local "r")) (.conv "i2l" (.load (.local "i")))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "ladd" (.conv "i2l" (.load (.local "i"))) (.load (.local "l"))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongIntKt#andLong(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "land" (.conv "i2l" (.load (.local "i"))) (.load (.local "l"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongIntKt#chain(IJI)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "ladd" (.conv "i2l" (.load (.local "i"))) (.binop "ladd" (.load (.local "l")) (.conv "i2l" (.load (.local "j"))))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongIntKt#divByLong(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "l"))), (.ret (some (.conv "l2i" (.binop "ldiv" (.conv "i2l" (.load (.local "i"))) (.load (.local "l"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J", params := [{ name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }], body := [(.assign "r" (.load (.local "l")) false), (.assign "r" (.binop "ladd" (.load (.local "r")) (.conv "i2l" (.binop "imul" (.load (.local "a")) (.load (.local "b"))))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongIntKt#longMulInt(JI)J", params := [{ name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }], body := [(.assign "r" (.load (.local "l")) false), (.assign "r" (.binop "lmul" (.load (.local "r")) (.conv "i2l" (.load (.local "i")))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongIntKt#longXorInt(JI)J", params := [{ name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lxor" (.load (.local "l")) (.conv "i2l" (.load (.local "i"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "lmul" (.conv "i2l" (.load (.local "i"))) (.load (.local "l"))))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongIntKt#orLong(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "lor" (.conv "i2l" (.load (.local "i"))) (.load (.local "l"))))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongIntKt#remByLong(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "l"))), (.ret (some (.conv "l2i" (.binop "lrem" (.conv "i2l" (.load (.local "i"))) (.load (.local "l"))))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "lsub" (.conv "i2l" (.load (.local "i"))) (.load (.local "l"))))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCompoundLongIntKt#xorLong(IJ)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "lxor" (.conv "i2l" (.load (.local "i"))) (.load (.local "l"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3fb71e381abfa19d6c3e502e3c9ea856f1e59bfeac5d844f08ffe41e708605d3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TrickyCompoundLongIntKt#addIntToLong(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongIntKt#addLongToInt(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongIntKt#andLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongIntKt#chain(IJI)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongIntKt#divByLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongIntKt#intOperandsWiden(JII)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongIntKt#longMulInt(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongIntKt#longXorInt(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongIntKt#mulByLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongIntKt#orLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongIntKt#remByLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongIntKt#subLongFromInt(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCompoundLongIntKt#xorLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
