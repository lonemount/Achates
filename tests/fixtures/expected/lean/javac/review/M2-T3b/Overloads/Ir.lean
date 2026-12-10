import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Overloads#f(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .J }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "t1" (.call "rv.Overloads#f(J)J" [(.conv "i2l" (.load (.local "i")))] none)), (.assign "s" (.binop "iadd" (.load (.local "s")) (.conv "l2i" (.load (.local "t1")))) false), (.ite (.cmp "icmpgt" (.load (.local "s")) (.const .I "50")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Overloads#f(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "r" (.load (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "r")) (.load (.local "b"))) [(.brk 0)] []), (.assign "t1" (.call "rv.Overloads#f(I)I" [(.load (.local "r"))] none)), (.assign "r" (.binop "iadd" (.binop "iadd" (.load (.local "r")) (.const .I "1")) (.load (.local "t1"))) false), (.ite (.cmp "icmpeq" (.load (.local "r")) (.const .I "13")) [(.brk 0)] [])]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Overloads#f(J)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .J }, { name := "i", ty := .J }, { name := "t1", ty := .I }], body := [(.assign "s" (.const .J "1") false), (.assign "i" (.const .J "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "i")) (.load (.local "n"))) (.const .I "0")) [(.brk 1)] []), (.assign "t1" (.call "rv.Overloads#f(II)I" [(.binop "isub" (.conv "l2i" (.load (.local "i"))) (.const .I "2")), (.const .I "1")] none)), (.assign "s" (.binop "ladd" (.binop "lmul" (.load (.local "s")) (.const .J "2")) (.conv "i2l" (.load (.local "t1")))) false), (.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "s")) (.const .J "500")) (.const .I "0")) [(.brk 0)] []), (.assign "i" (.binop "ladd" (.load (.local "i")) (.const .J "1")) false)]), (.ret (some (.load (.local "s"))))]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Overloads#zloop(ZIZ)I", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s", ty := .I }, { name := "i", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.ite (.cmp "icmpne" (.load (.local "a_1")) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)] []), (.block 1 [(.checkDivisor (.const .I "3")), (.switch (.binop "irem" (.load (.local "i")) (.const .I "3")) [(["0"], [(.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "10")) false)] [])]), (["1"], [(.assign "s0" (.load (.local "s")) false), (.ite (.cmp "icmpeq" (.load (.local "a_1")) (.const .I "0")) [(.assign "s1" (.const .I "2") false)] [(.assign "s1" (.const .I "1") false)]), (.assign "s" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) false)])] [(.ite (.cmp "icmpne" (.load (.local "a_1")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "0")) [(.brk 1)] [])] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "-1")) false)]), (.ite (.cmp "icmpgt" (.load (.local "s")) (.const .I "40")) [(.brk 0)] [])]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "s0" (.load (.local "s")) false), (.ite (.cmp "icmpeq" (.load (.local "b_1")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "100") false)]), (.ret (some (.binop "iadd" (.load (.local "s0")) (.load (.local "s1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "rv.Overloads#zret(I)Z", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 1)] []), (.ite (.cmp "icmpgt" (.binop "imul" (.load (.local "i")) (.load (.local "i"))) (.load (.local "n"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ite (.cmp "icmpge" (.load (.local "n")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))]), (.ret (some (.conv "toBool" (.const .I "1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3464dbe388416115d539e5138eb81da299236b0946e26ae69ae1340472b98326"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("rv.Overloads#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Overloads#f(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Overloads#f(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Overloads#zloop(ZIZ)I", [], [(.inRange 0), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("rv.Overloads#zret(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
