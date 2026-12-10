import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionFibBoundedKt#fib(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "n")) (.const .I "2")) [(.assign "t1" (.call "tricky.RecursionFibBoundedKt#fib(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "t2" (.call "tricky.RecursionFibBoundedKt#fib(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "2"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))] []), (.ite (.cmp "icmpge" (.load (.local "n")) (.const .I "0")) [(.assign "s0" (.load (.local "n")) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionFibBoundedKt#fibAcc(IJJ)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.load (.local "a"))))] []), (.assign "t1" (.call "tricky.RecursionFibBoundedKt#fibAcc(IJJ)J" [(.binop "isub" (.load (.local "n")) (.const .I "1")), (.load (.local "b")), (.binop "ladd" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionFibBoundedKt#fibFuel(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "fuel", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "fuel")) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.ite (.cmp "icmpge" (.load (.local "n")) (.const .I "2")) [(.assign "t1" (.call "tricky.RecursionFibBoundedKt#fibFuel(II)I" [(.binop "isub" (.load (.local "n")) (.const .I "1")), (.binop "isub" (.load (.local "fuel")) (.const .I "1"))] none)), (.assign "t2" (.call "tricky.RecursionFibBoundedKt#fibFuel(II)I" [(.binop "isub" (.load (.local "n")) (.const .I "2")), (.binop "isub" (.load (.local "fuel")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))] []), (.ite (.cmp "icmpge" (.load (.local "n")) (.const .I "0")) [(.assign "s0" (.load (.local "n")) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionFibBoundedKt#fibLong(I)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "tricky.RecursionFibBoundedKt#fibAcc(IJJ)J" [(.load (.local "n")), (.const .J "0"), (.const .J "1")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0a71c5c283eb052b40d7e9bda66658f1d29f9eb94e8529da650461ade0b08b40"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.RecursionFibBoundedKt#fib(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionFibBoundedKt#fibAcc(IJJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionFibBoundedKt#fibFuel(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionFibBoundedKt#fibLong(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
