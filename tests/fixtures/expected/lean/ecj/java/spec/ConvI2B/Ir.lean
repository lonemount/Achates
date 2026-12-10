import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2B#byteThenChar(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2c" (.conv "i2b" (.load (.local "x"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2B#compoundAdd(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }], body := [(.assign "b" (.conv "i2b" (.load (.local "x"))) false), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "b")) (.const .I "100"))) false), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2B#fromLong(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.conv "l2i" (.load (.local "x"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2B#incTwice(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }], body := [(.assign "b" (.conv "i2b" (.load (.local "x"))) false), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "b")) (.const .I "1"))) false), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "b")) (.const .I "1"))) false), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2B#product(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.binop "imul" (.load (.local "x")) (.load (.local "y"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2B#shifted(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.binop "ishl" (.load (.local "x")) (.const .I "5")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2B#toByteInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.load (.local "x")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2B#toByteRet(I)B", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toByte" (.conv "i2b" (.load (.local "x"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2B#toLongFromByte(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.conv "i2b" (.load (.local "x"))))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2B#viaChar(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.conv "i2c" (.load (.local "x"))))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2B#viaShort(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.conv "i2s" (.load (.local "x"))))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2B#wrapMax()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := .I }], body := [(.assign "b" (.const .I "127") false), (.assign "b" (.conv "i2b" (.binop "iadd" (.load (.local "b")) (.const .I "1"))) false), (.ret (some (.load (.local "b"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "cfe17bf2522ce71b913c1f962fe714b572a6563b438a8dbc0280c07f61d502b1"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ConvI2B#byteThenChar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2B#compoundAdd(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2B#fromLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2B#incTwice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2B#product(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2B#shifted(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2B#toByteInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2B#toByteRet(I)B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2B#toLongFromByte(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2B#viaChar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2B#viaShort(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2B#wrapMax()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
