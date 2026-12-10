import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Guards#bothEmpty(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.const .I "0")) [] []), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Guards#breakInThen(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.ite (.cmp "icmpeq" (.load (.local "i")) (.const .I "5")) [(.brk 1)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "100")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Guards#continueInElse(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpeq" (.binop "irem" (.load (.local "i")) (.const .I "2")) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Guards#elseReturn(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.const .I "0")) [(.ret (some (.unop "ineg" (.load (.local "a")))))] []), (.assign "a" (.binop "imul" (.load (.local "a")) (.const .I "2")) false), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Guards#emptyThen(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.const .I "0")) [(.assign "a" (.const .I "1") false)] []), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Guards#equalSizes(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.const .I "0")) [(.ret (some (.binop "isub" (.load (.local "a")) (.const .I "1"))))] []), (.ret (some (.binop "iadd" (.load (.local "a")) (.const .I "1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Guards#guards(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.load (.local "a")) (.const .I "1")) [(.ret (some (.const .I "10")))] []), (.ite (.cmp "icmpeq" (.load (.local "a")) (.const .I "2")) [(.ret (some (.const .I "20")))] []), (.ite (.cmp "icmpne" (.load (.local "a")) (.const .I "3")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "30")))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Guards#nestedElseIf(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "a")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "a")) (.const .I "0")) [(.ite (.cmp "icmpge" (.load (.local "a")) (.const .I "10")) [(.assign "r" (.const .I "2") false)] [(.assign "r" (.const .I "1") false)])] [(.assign "r" (.const .I "0") false)])] [(.assign "r" (.const .I "-1") false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Guards#thenBigger(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.ret (some (.binop "isub" (.load (.local "b")) (.load (.local "a")))))] []), (.assign "t" (.load (.local "a")) false), (.assign "a" (.load (.local "b")) false), (.assign "b" (.load (.local "t")) false), (.ret (some (.binop "isub" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "acb9cd00eec8cfdd0e8836d7bbf26643e78146fa78d1583d06d706fb085bb22a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Guards#bothEmpty(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Guards#breakInThen(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Guards#continueInElse(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Guards#elseReturn(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Guards#emptyThen(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Guards#equalSizes(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Guards#guards(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Guards#nestedElseIf(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Guards#thenBigger(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
