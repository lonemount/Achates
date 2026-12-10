import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadNarrowKt#callAll(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }, { name := "t6", ty := .I }], body := [(.assign "t1" (.call "spec.NamesOverloadNarrowKt#f(B)I" [(.conv "i2b" (.load (.local "x")))] none)), (.assign "t2" (.call "spec.NamesOverloadNarrowKt#f(S)I" [(.conv "i2s" (.load (.local "x")))] none)), (.assign "t3" (.call "spec.NamesOverloadNarrowKt#f(C)I" [(.conv "i2c" (.load (.local "x")))] none)), (.assign "t4" (.call "spec.NamesOverloadNarrowKt#f(I)I" [(.load (.local "x"))] none)), (.assign "t5" (.call "spec.NamesOverloadNarrowKt#f(J)I" [(.conv "i2l" (.load (.local "x")))] none)), (.assign "s0" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3"))) (.load (.local "t4"))) (.load (.local "t5"))) false), (.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.assign "t6" (.call "spec.NamesOverloadNarrowKt#f(Z)I" [(.load (.local "s1"))] none)), (.ret (some (.binop "iadd" (.load (.local "s0")) (.load (.local "t6")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadNarrowKt#callG(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.NamesOverloadNarrowKt#g(BI)I" [(.conv "i2b" (.load (.local "x"))), (.load (.local "x"))] none)), (.assign "t2" (.call "spec.NamesOverloadNarrowKt#g(IB)I" [(.load (.local "x")), (.conv "i2b" (.load (.local "x")))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadNarrowKt#callPack(BSC)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "c_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "t1" (.call "spec.NamesOverloadNarrowKt#pack(B)B" [(.load (.local "a_1"))] none)), (.assign "t2" (.call "spec.NamesOverloadNarrowKt#pack(S)S" [(.load (.local "b_1"))] none)), (.assign "t3" (.call "spec.NamesOverloadNarrowKt#pack(C)C" [(.load (.local "c_1"))] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadNarrowKt#f(B)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.ret (some (.binop "iadd" (.load (.local "a_1")) (.const .I "1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadNarrowKt#f(C)I", params := [{ name := "a", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofChar" (.load (.local "a"))) false), (.ret (some (.binop "iadd" (.load (.local "a_1")) (.const .I "3"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadNarrowKt#f(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.const .I "4"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadNarrowKt#f(J)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.conv "l2i" (.load (.local "a"))) (.const .I "5"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadNarrowKt#f(S)I", params := [{ name := "a", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.ret (some (.binop "iadd" (.load (.local "a_1")) (.const .I "2"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadNarrowKt#f(Z)I", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.ite (.cmp "icmpeq" (.load (.local "a_1")) (.const .I "0")) [(.assign "s0" (.const .I "7") false)] [(.assign "s0" (.const .I "6") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadNarrowKt#g(BI)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.ret (some (.binop "imul" (.load (.local "a_1")) (.load (.local "b")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadNarrowKt#g(IB)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.binop "isub" (.load (.local "a")) (.load (.local "b_1")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadNarrowKt#pack(B)B", params := [{ name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.binop "iadd" (.load (.local "a_1")) (.const .I "1"))))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadNarrowKt#pack(C)C", params := [{ name := "a", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofChar" (.load (.local "a"))) false), (.ret (some (.conv "toChar" (.conv "i2c" (.binop "iadd" (.load (.local "a_1")) (.const .I "1"))))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesOverloadNarrowKt#pack(S)S", params := [{ name := "a", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.ret (some (.conv "toShort" (.conv "i2s" (.binop "iadd" (.load (.local "a_1")) (.const .I "1"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2a1d72cf8595827b9eea907b9a413637664c82f17cf2453e11f23de589aea09e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesOverloadNarrowKt#callAll(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadNarrowKt#callG(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadNarrowKt#callPack(BSC)I", [], [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadNarrowKt#f(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadNarrowKt#f(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadNarrowKt#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadNarrowKt#f(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadNarrowKt#f(S)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadNarrowKt#f(Z)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadNarrowKt#g(BI)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadNarrowKt#g(IB)I", [], [(.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadNarrowKt#pack(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadNarrowKt#pack(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.NamesOverloadNarrowKt#pack(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
