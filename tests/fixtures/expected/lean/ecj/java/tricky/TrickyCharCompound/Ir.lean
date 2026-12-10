import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#addInt(CI)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "c_1" (.conv "i2c" (.binop "iadd" (.load (.local "c_1")) (.load (.local "x")))) false), (.ret (some (.conv "toChar" (.load (.local "c_1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#addLong(CJ)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "c_1" (.conv "i2c" (.conv "l2i" (.binop "ladd" (.conv "i2l" (.load (.local "c_1"))) (.load (.local "x"))))) false), (.ret (some (.conv "toChar" (.load (.local "c_1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#addOne(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "c_1" (.conv "i2c" (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "c_1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#decr(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "c_1" (.conv "i2c" (.binop "isub" (.load (.local "c_1")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "c_1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#incAsInt(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "c_1" (.conv "i2c" (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))) false), (.ret (some (.load (.local "c_1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#incr(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "c_1" (.conv "i2c" (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "c_1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#mulTwo(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "c_1" (.conv "i2c" (.binop "imul" (.load (.local "c_1")) (.const .I "2"))) false), (.ret (some (.conv "toChar" (.load (.local "c_1")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#postIncValue(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "t1" (.load (.local "c_1")) false), (.assign "c_1" (.conv "i2c" (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "t1")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#preIncValue(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "t1" (.conv "i2c" (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))) false), (.assign "c_1" (.conv "i2c" (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "t1")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#shiftUpAll([CI)V", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.conv "i2c" (.binop "iadd" (.load (.local "t1")) (.load (.local "d"))))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#shl1(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "c_1" (.conv "i2c" (.binop "ishl" (.load (.local "c_1")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "c_1")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#shr1(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "c_1" (.conv "i2c" (.binop "ishr" (.load (.local "c_1")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "c_1")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#subOne(C)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "c_1" (.conv "i2c" (.binop "isub" (.load (.local "c_1")) (.const .I "1"))) false), (.ret (some (.conv "toChar" (.load (.local "c_1")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#sumChars([C)C", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "t" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t" (.conv "i2c" (.binop "iadd" (.load (.local "t")) (.load (.local "t1")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.conv "toChar" (.load (.local "t")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyCharCompound#xorMask(CI)C", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "c_1" (.conv "i2c" (.binop "ixor" (.load (.local "c_1")) (.load (.local "m")))) false), (.ret (some (.conv "toChar" (.load (.local "c_1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "84c4ee186147049e336cc8546e27db6884889f46ed3d11cb436afff839b8b4c5"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TrickyCharCompound#addInt(CI)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCharCompound#addLong(CJ)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCharCompound#addOne(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCharCompound#decr(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCharCompound#incAsInt(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCharCompound#incr(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCharCompound#mulTwo(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCharCompound#postIncValue(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCharCompound#preIncValue(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCharCompound#shiftUpAll([CI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCharCompound#shl1(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCharCompound#shr1(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCharCompound#subOne(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCharCompound#sumChars([C)C", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyCharCompound#xorMask(CI)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
