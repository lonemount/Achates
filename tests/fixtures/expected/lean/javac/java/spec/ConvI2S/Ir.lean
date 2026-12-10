import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2S#compoundAdd(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }], body := [(.assign "s" (.conv "i2s" (.load (.local "x"))) false), (.assign "s" (.conv "i2s" (.binop "iadd" (.load (.local "s")) (.const .I "30000"))) false), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2S#compoundMul(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }], body := [(.assign "s" (.conv "i2s" (.load (.local "x"))) false), (.assign "s" (.conv "i2s" (.binop "imul" (.load (.local "s")) (.const .I "7"))) false), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2S#fromLong(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2s" (.conv "l2i" (.load (.local "x"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2S#shiftedDown(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2s" (.binop "ishr" (.load (.local "x")) (.const .I "8")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2S#sumOfTwo(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2s" (.binop "iadd" (.load (.local "x")) (.load (.local "y"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2S#toLongFromShort(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.conv "i2s" (.load (.local "x"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2S#toShortInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2s" (.load (.local "x")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2S#toShortRet(I)S", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toShort" (.conv "i2s" (.load (.local "x"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2S#viaByte(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2s" (.conv "i2b" (.load (.local "x"))))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2S#viaChar(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2s" (.conv "i2c" (.load (.local "x"))))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2S#wrapMax()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }], body := [(.assign "s" (.const .I "32767") false), (.assign "s" (.conv "i2s" (.binop "iadd" (.load (.local "s")) (.const .I "1"))) false), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a36d8792adda3ded8748283d6e189ef7a6ce234e92193df12caa6692113142ed"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ConvI2S#compoundAdd(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2S#compoundMul(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2S#fromLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2S#shiftedDown(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2S#sumOfTwo(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2S#toLongFromShort(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2S#toShortInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2S#toShortRet(I)S", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2S#viaByte(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2S#viaChar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2S#wrapMax()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
