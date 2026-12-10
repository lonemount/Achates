import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2CKt#byteToChar(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2c" (.conv "i2b" (.load (.local "x"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2CKt#compoundAdd(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }], body := [(.assign "c" (.conv "i2c" (.load (.local "x"))) false), (.assign "c" (.conv "i2c" (.binop "iadd" (.load (.local "c")) (.const .I "1"))) false), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2CKt#decZero()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "l1", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "l1" (.load (.local "c")) false), (.assign "c" (.conv "i2c" (.binop "iadd" (.load (.local "l1")) (.const .I "-1"))) false), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2CKt#fromLong(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2c" (.conv "l2i" (.load (.local "x"))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2CKt#incMax()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "l1", ty := .I }], body := [(.assign "c" (.const .I "65535") false), (.assign "l1" (.load (.local "c")) false), (.assign "c" (.conv "i2c" (.binop "iadd" (.load (.local "l1")) (.const .I "1"))) false), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2CKt#minusOne()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "65535")))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2CKt#shortToChar(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2c" (.conv "i2s" (.load (.local "x"))))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2CKt#sumNoNarrow(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.conv "i2c" (.load (.local "x"))) (.conv "i2c" (.load (.local "y"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2CKt#toCharInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2c" (.load (.local "x")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2CKt#toCharRet(I)C", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toChar" (.conv "i2c" (.load (.local "x"))))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ConvI2CKt#toLongFromChar(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.conv "i2c" (.load (.local "x"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "40f03bb813298fd907b1f0ff971561f0013406d74f2cb6145c55f990c8c64b29"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ConvI2CKt#byteToChar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2CKt#compoundAdd(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2CKt#decZero()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2CKt#fromLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2CKt#incMax()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2CKt#minusOne()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2CKt#shortToChar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2CKt#sumNoNarrow(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2CKt#toCharInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2CKt#toCharRet(I)C", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ConvI2CKt#toLongFromChar(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
