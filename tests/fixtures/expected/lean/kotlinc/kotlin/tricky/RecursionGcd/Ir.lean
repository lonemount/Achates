import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionGcdKt#gcd(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "b")) (.const .I "0")) [(.ret (some (.load (.local "a"))))] []), (.checkDivisor (.load (.local "b"))), (.assign "t1" (.call "tricky.RecursionGcdKt#gcd(II)I" [(.load (.local "b")), (.binop "irem" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionGcdKt#gcdAbs(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "y", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "x" (.load (.local "a")) false), (.assign "y" (.load (.local "b")) false), (.ite (.cmp "icmplt" (.load (.local "x")) (.const .I "0")) [(.assign "x" (.unop "ineg" (.load (.local "x"))) false)] []), (.ite (.cmp "icmplt" (.load (.local "y")) (.const .I "0")) [(.assign "y" (.unop "ineg" (.load (.local "y"))) false)] []), (.assign "t1" (.call "tricky.RecursionGcdKt#gcd(II)I" [(.load (.local "x")), (.load (.local "y"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionGcdKt#gcdLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "b")) (.const .J "0")) (.const .I "0")) [(.ret (some (.load (.local "a"))))] []), (.checkDivisor (.load (.local "b"))), (.assign "t1" (.call "tricky.RecursionGcdKt#gcdLong(JJ)J" [(.load (.local "b")), (.binop "lrem" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionGcdKt#lcm(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "g", ty := .I }], body := [(.assign "t1" (.call "tricky.RecursionGcdKt#gcd(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.assign "g" (.load (.local "t1")) false), (.ite (.cmp "icmpeq" (.load (.local "g")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.checkDivisor (.load (.local "g"))), (.ret (some (.binop "imul" (.binop "idiv" (.load (.local "a")) (.load (.local "g"))) (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a09379d5c6849a967ecf656a118ba53c3bdc221ed5bc33806a99adc168f905a4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.RecursionGcdKt#gcd(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionGcdKt#gcdAbs(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionGcdKt#gcdLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionGcdKt#lcm(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
