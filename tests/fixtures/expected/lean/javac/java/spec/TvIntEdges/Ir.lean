import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#absMin(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "a")) (.const .I "0")) [(.assign "s0" (.load (.local "a")) false)] [(.assign "s0" (.unop "ineg" (.load (.local "a"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#add(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#and(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iand" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#byteSigned(B)I", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.load (.local "b_1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#charMax(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.binop "iadd" (.load (.local "c_1")) (.const .I "1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#charUnsigned(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.load (.local "c_1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#cmpEq(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#cmpGe(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmplt" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#cmpLt(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#div(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#divM1(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "-1")), (.ret (some (.binop "idiv" (.load (.local "a")) (.const .I "-1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#mul(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#neg(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.unop "ineg" (.load (.local "a")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#not(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "a")) (.const .I "-1"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#or(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ior" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#rem(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "irem" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#remM1(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "-1")), (.ret (some (.binop "irem" (.load (.local "a")) (.const .I "-1"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#retByte(I)B", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toByte" (.conv "i2b" (.load (.local "a"))))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#retChar(I)C", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toChar" (.conv "i2c" (.load (.local "a"))))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#retShort(I)S", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toShort" (.conv "i2s" (.load (.local "a"))))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#shl(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "a")) (.load (.local "n")))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#shl32(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "a")) (.const .I "32"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#shr(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "a")) (.load (.local "n")))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#shr33(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "a")) (.const .I "33"))))], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#sub(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#toByte(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2b" (.load (.local "a")))))], outlines := [] })

def «#method26» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#toChar(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2c" (.load (.local "a")))))], outlines := [] })

def «#method27» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#toShort(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2s" (.load (.local "a")))))], outlines := [] })

def «#method28» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#ushr(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "a")) (.load (.local "n")))))], outlines := [] })

def «#method29» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#ushr31(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "a")) (.const .I "31"))))], outlines := [] })

def «#method30» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#ushrNeg(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "a")) (.const .I "-1"))))], outlines := [] })

def «#method31» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvIntEdges#xor(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25», «#method26», «#method27», «#method28», «#method29», «#method30», «#method31»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c5e3e9e623af8cd6d2487cfcbc1243a88170cabe72f39e249db39f055cfb6340"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TvIntEdges#absMin(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#add(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#and(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#byteSigned(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#charMax(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#charUnsigned(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#cmpEq(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#cmpGe(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#cmpLt(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#div(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#divM1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#mul(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#neg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#not(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#or(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#rem(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#remM1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#retByte(I)B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#retChar(I)C", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#retShort(I)S", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#shl(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#shl32(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#shr(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#shr33(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#sub(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#toByte(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#toChar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#toShort(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#ushr(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#ushr31(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#ushrNeg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvIntEdges#xor(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
