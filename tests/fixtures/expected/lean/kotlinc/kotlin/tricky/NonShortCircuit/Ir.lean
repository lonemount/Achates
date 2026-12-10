import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NonShortCircuitKt#and(ZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "iand" (.load (.local "a_1")) (.load (.local "b_1"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NonShortCircuitKt#andAssign(ZI)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "r", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "r" (.load (.local "a_1")) false), (.assign "s0" (.load (.local "r")) false), (.ite (.cmp "icmple" (.load (.local "x")) (.const .I "3")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.assign "r" (.binop "iand" (.load (.local "s0")) (.load (.local "s1"))) false), (.assign "s0" (.load (.local "r")) false), (.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "-3")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.assign "r" (.binop "ior" (.load (.local "s0")) (.load (.local "s1"))) false), (.ret (some (.conv "toBool" (.load (.local "r")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NonShortCircuitKt#anyNegative(II)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ite (.cmp "icmpge" (.load (.local "y")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.binop "ior" (.load (.local "s0")) (.load (.local "s1"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NonShortCircuitKt#bothPositive(II)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ite (.cmp "icmple" (.load (.local "y")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.binop "iand" (.load (.local "s0")) (.load (.local "s1"))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NonShortCircuitKt#effectAnd(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "s0", ty := .I }, { name := "t2", ty := .I }, { name := "s1", ty := .I }, { name := "r", ty := .I }], body := [(.assign "i" (.load (.local "x")) false), (.assign "t1" (.load (.local "i")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.ite (.cmp "icmple" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.assign "t2" (.load (.local "i")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.ite (.cmp "icmple" (.load (.local "t2")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.assign "r" (.binop "iand" (.load (.local "s0")) (.load (.local "s1"))) false), (.ite (.cmp "icmpeq" (.load (.local "r")) (.const .I "0")) [(.assign "s0" (.unop "ineg" (.load (.local "i"))) false)] [(.assign "s0" (.load (.local "i")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NonShortCircuitKt#effectOr(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "s0", ty := .I }, { name := "t2", ty := .I }, { name := "s1", ty := .I }, { name := "r", ty := .I }], body := [(.assign "i" (.load (.local "x")) false), (.assign "t1" (.load (.local "i")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.ite (.cmp "icmple" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.assign "t2" (.load (.local "i")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.ite (.cmp "icmple" (.load (.local "t2")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.assign "r" (.binop "ior" (.load (.local "s0")) (.load (.local "s1"))) false), (.ite (.cmp "icmpeq" (.load (.local "r")) (.const .I "0")) [(.assign "s0" (.unop "ineg" (.load (.local "i"))) false)] [(.assign "s0" (.load (.local "i")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NonShortCircuitKt#or(ZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "ior" (.load (.local "a_1")) (.load (.local "b_1"))))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NonShortCircuitKt#xor(ZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ret (some (.conv "toBool" (.binop "ixor" (.load (.local "a_1")) (.load (.local "b_1"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a9627ad9a5fb448a1dbd19291ee1d14041dbebbadc01678f6144c5d83d9cdcec"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.NonShortCircuitKt#and(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NonShortCircuitKt#andAssign(ZI)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NonShortCircuitKt#anyNegative(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NonShortCircuitKt#bothPositive(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NonShortCircuitKt#effectAnd(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NonShortCircuitKt#effectOr(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NonShortCircuitKt#or(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NonShortCircuitKt#xor(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
