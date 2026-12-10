import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2BKt#byteThenChar(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2c" (.conv "i2b" (.load (.local "x"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2BKt#compoundAdd(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }], body := [(.assign "b" (.conv "i2b" (.load (.local "x"))) false), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "b")) (.const .I "100"))) false), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2BKt#fromLong(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.conv "l2i" (.load (.local "x"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2BKt#incTwice(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }, { name := "l2", ty := .I }], body := [(.assign "b" (.conv "i2b" (.load (.local "x"))) false), (.assign "l2" (.load (.local "b")) false), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "l2")) (.const .I "1"))) false), (.assign "l2" (.load (.local "b")) false), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "l2")) (.const .I "1"))) false), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2BKt#product(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.binop "imul" (.load (.local "x")) (.load (.local "y"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2BKt#shifted(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.binop "ishl" (.load (.local "x")) (.const .I "5")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2BKt#toByteInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.load (.local "x")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2BKt#toByteRet(I)B", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toByte" (.conv "i2b" (.load (.local "x"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2BKt#toLongFromByte(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.conv "i2b" (.load (.local "x"))))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2BKt#viaChar(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.conv "i2c" (.load (.local "x"))))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2BKt#viaShort(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.conv "i2s" (.load (.local "x"))))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2BKt#wrapMax()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }, { name := "l1", ty := .I }], body := [(.assign "b" (.const .I "127") false), (.assign "l1" (.load (.local "b")) false), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "l1")) (.const .I "1"))) false), (.ret (some (.load (.local "b"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5d1573288d09498843cc53543d64d1bf6a4a421d330d08425d5492cdf89cbfce"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ConvI2BKt#byteThenChar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2BKt#compoundAdd(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2BKt#fromLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2BKt#incTwice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2BKt#product(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2BKt#shifted(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2BKt#toByteInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2BKt#toByteRet(I)B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2BKt#toLongFromByte(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2BKt#viaChar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2BKt#viaShort(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2BKt#wrapMax()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
